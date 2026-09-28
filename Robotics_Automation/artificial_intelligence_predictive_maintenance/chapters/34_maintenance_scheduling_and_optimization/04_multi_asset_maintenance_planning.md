## Multi Asset Maintenance Planning

### Overview

Multi-asset maintenance planning addresses the scheduling of maintenance activities across an entire fleet or system of interdependent assets, rather than treating each asset's maintenance decision in isolation. This extension is necessary because in most industrial settings, assets share constrained resources (maintenance crews, spare parts inventory, specialized tools), operate as functionally interdependent systems (where one asset's downtime affects others), and offer economic opportunities for coordinated maintenance (grouping multiple maintenance actions into shared downtime windows to reduce total disruption cost). Multi-asset planning builds directly on the single-asset maintenance scheduling formulation and condition-based maintenance policies, adding the combinatorial coupling between assets that single-asset treatments abstract away.

### Key Points

- The defining characteristic of multi-asset planning, relative to single-asset scheduling, is the presence of **coupling constraints**: shared resources, precedence relationships, or economic dependencies that link the optimal maintenance timing of one asset to another.
- **Maintenance grouping** (also called opportunistic maintenance) — combining multiple assets' maintenance into a shared downtime window — is often the single largest source of cost savings in multi-asset planning, since fixed costs of a maintenance shutdown (production loss, crew mobilization, system restart) are amortized across multiple simultaneous maintenance actions.
- [Inference] The economic benefit of grouping must be weighed against the "opportunity cost" of performing maintenance earlier than an asset's own optimal individual timing would suggest — grouping decisions inherently trade off individual-asset optimality against system-level cost reduction, a tension that is the central analytical challenge of this topic.
- Structural dependencies between assets (economic, stochastic, or structural) determine which grouping and coordination strategies are viable; the three dependency types require substantially different modeling treatment.
- Multi-asset problems inherit the NP-hardness of single-asset scheduling formulations, compounded further by the combinatorial explosion of possible groupings across a fleet, making solution method choice (from the optimization algorithms) especially consequential at fleet scale.

### Types of Inter-Asset Dependence

```mermaid
flowchart TD
    A[Inter-Asset Dependence] --> B[Economic Dependence]
    A --> C[Structural Dependence]
    A --> D[Stochastic Dependence]
    B --> B1[Shared setup/mobilization cost across grouped maintenance actions]
    C --> C1[Physical/functional coupling: one asset's failure affects another]
    D --> D1[Correlated degradation: shared operating environment or load]
```

**Economic dependence**

Arises when performing maintenance on multiple assets simultaneously reduces total cost relative to performing them separately, due to shared fixed costs (crew mobilization, production shutdown, specialized equipment rental). This is the primary driver of maintenance grouping/opportunistic maintenance strategies.

**Structural dependence**

Arises when assets are physically or functionally connected such that one asset's condition or downtime directly affects another — e.g., a shared pump feeding multiple downstream units, or a series-configured production line where any single machine's failure halts the entire line.

**Stochastic dependence**

Arises when assets' degradation processes are statistically correlated, typically due to shared operating environment, load profile, or manufacturing batch — e.g., multiple bearings in the same environment experiencing correlated wear due to common ambient temperature or vibration exposure, which has direct implications for how predictive model uncertainty should be treated jointly across such assets.

### Maintenance Grouping Formulation

Extending the single-asset scheduling formulation, grouping introduces a **shared setup cost** structure. Let $z_t \in \{0,1\}$ indicate whether a maintenance shutdown/opportunity occurs at period $t$, with fixed setup cost $S$ incurred whenever $z_t = 1$, independent of how many assets are grouped into it:

$$\min \sum_{t=1}^{T} S \cdot z_t + \sum_{i=1}^{N}\sum_{t=1}^{T} c_{PM} \cdot x_{i,t} + c_{CM} \cdot P(\text{failure}_{i,t} \mid x_{i,t}=0)$$

subject to the linking constraint ensuring maintenance can only occur during an active shutdown opportunity:

$$x_{i,t} \leq z_t \quad \forall i, t$$

This structure directly incentivizes the optimizer to concentrate multiple assets' maintenance actions ($x_{i,t}=1$) onto a smaller number of shutdown opportunities ($z_t=1$), since each additional shutdown period incurs the full fixed cost $S$ regardless of how many assets are grouped into it.

### Illustration: Individual vs. Grouped Maintenance Scheduling (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 320">
<text x="340" y="20" text-anchor="middle" font-size="14" font-weight="bold" font-family="sans-serif">Individual vs. Grouped Maintenance Windows (svg_diagram)</text>

<text x="30" y="55" font-size="11" font-weight="bold" font-family="sans-serif">Individual scheduling (4 shutdowns)</text>

<text x="40" y="85" font-size="10" font-family="sans-serif">Asset A</text>

<line x1="90" y1="80" x2="600" y2="80" stroke="`#e2e8f0`" stroke-width="4" />

<rect x="120" y="72" width="30" height="16" fill="`#f87171`" />

<text x="40" y="115" font-size="10" font-family="sans-serif">Asset B</text>

<line x1="90" y1="110" x2="600" y2="110" stroke="`#e2e8f0`" stroke-width="4" />

<rect x="220" y="102" width="30" height="16" fill="`#f87171`" />

<text x="40" y="145" font-size="10" font-family="sans-serif">Asset C</text>

<line x1="90" y1="140" x2="600" y2="140" stroke="`#e2e8f0`" stroke-width="4" />

<rect x="340" y="132" width="30" height="16" fill="`#f87171`" />

<text x="40" y="175" font-size="10" font-family="sans-serif">Asset D</text>

<line x1="90" y1="170" x2="600" y2="170" stroke="`#e2e8f0`" stroke-width="4" />

<rect x="480" y="162" width="30" height="16" fill="`#f87171`" />

<text x="300" y="200" text-anchor="middle" font-size="10" font-family="sans-serif" fill="`#7f1d1d`">4 separate setup costs incurred</text>

<text x="30" y="240" font-size="11" font-weight="bold" font-family="sans-serif">Grouped scheduling (1 shutdown)</text>

<text x="40" y="270" font-size="10" font-family="sans-serif">Asset A</text>

<line x1="90" y1="265" x2="600" y2="265" stroke="`#e2e8f0`" stroke-width="4" />

<rect x="300" y="257" width="30" height="16" fill="`#4ade80`" />

<text x="40" y="295" font-size="10" font-family="sans-serif">Assets B,C,D</text>

<line x1="90" y1="290" x2="600" y2="290" stroke="`#e2e8f0`" stroke-width="4" />

<rect x="300" y="282" width="30" height="16" fill="`#4ade80`" />

<text x="470" y="270" font-size="10" font-family="sans-serif" fill="`#14532d`">1 setup cost, shared window</text>

</svg>

### Resource-Constrained Multi-Asset Scheduling

Beyond grouping economics, most multi-asset problems must respect shared, finite resources — crew-hours, specialized tools, spare parts inventory:

$$\sum_{i=1}^{N} x_{i,t} \cdot r_i \leq R_t \quad \forall t$$

This directly generalizes to a form closely resembling the classical **Resource-Constrained Project Scheduling Problem (RCPSP)**, where maintenance "jobs" (asset maintenance actions) compete for shared "resources" (crews, tools) over a horizon, subject to precedence and timing constraints — a well-studied combinatorial optimization problem whose solution methods (priority-rule heuristics, exact branch-and-bound formulations, metaheuristics) transfer directly to multi-asset maintenance planning.

```python
import pulp

N, T = 5, 20  # 5 assets, 20-period horizon
S = 2000       # fixed shutdown setup cost
c_PM = 500
c_CM = 6000
p = {(i, t): 0.01 + 0.008 * t for i in range(N) for t in range(T)}
crew_capacity = 3

prob = pulp.LpProblem("MultiAssetGroupedScheduling", pulp.LpMinimize)
x = pulp.LpVariable.dicts("x", [(i, t) for i in range(N) for t in range(T)], cat="Binary")
z = pulp.LpVariable.dicts("z", range(T), cat="Binary")

prob += (
    pulp.lpSum(S * z[t] for t in range(T)) +
    pulp.lpSum(c_PM * x[i, t] + c_CM * p[i, t] * (1 - x[i, t])
               for i in range(N) for t in range(T))
)

for i in range(N):
    for t in range(T):
        prob += x[i, t] <= z[t]  # maintenance only during an open shutdown

for t in range(T):
    prob += pulp.lpSum(x[i, t] for i in range(N)) <= crew_capacity

for i in range(N):
    prob += pulp.lpSum(x[i, t] for t in range(T)) >= 1

prob.solve()
```

### Rolling-Horizon Multi-Asset Replanning

Since predictive model outputs (RUL estimates, failure probabilities) update continuously as new sensor data arrives, multi-asset plans are rarely solved once and fixed; instead, a rolling-horizon approach re-solves the schedule periodically over a moving window:

```mermaid
flowchart LR
    A[Current period: updated predictive model outputs for all assets] --> B[Re-solve multi-asset schedule over rolling horizon window]
    B --> C[Implement near-term decisions: current period actions]
    C --> D[Advance to next period]
    D --> A
    B --> E[Longer-horizon decisions remain tentative, subject to revision]
```

[Inference] Rolling-horizon replanning trades a degree of long-term plan stability for responsiveness to updated information; frequent replanning can produce "schedule nervousness" (frequent changes to near-term plans as forecasts update), which can itself carry a coordination cost with maintenance crews and logistics that is worth explicitly modeling or dampening (e.g., via plan-change penalty terms) rather than assuming costless.

### Structural Dependency Modeling

When assets are structurally coupled (e.g., a series production line), multi-asset planning must incorporate system-level availability rather than treating each asset's uptime independently:

$$\text{System Availability} = f(A_1, A_2, \dots, A_N)$$

For a series system (any single asset's downtime halts the whole system):

$$A_{system} = \prod_{i=1}^{N} A_i$$

For a parallel/redundant system (system operates as long as at least one asset is up):

$$A_{system} = 1 - \prod_{i=1}^{N}(1 - A_i)$$

This reliability-block-diagram framing directly informs which assets warrant more conservative (earlier) maintenance thresholds within a coordinated CBM policy — in a series configuration, the least-reliable asset disproportionately drives system-level risk, motivating asymmetric maintenance prioritization even among nominally similar assets.

### Stochastic Dependency and Joint Uncertainty

When asset degradation is correlated (stochastic dependence), treating each asset's predictive model output as independent understates joint risk — e.g., the probability that *two or more* correlated assets fail within the same period is higher than the product of their marginal failure probabilities would suggest. This connects directly to multivariate extensions of the uncertainty quantification methods, where a copula or joint distribution model captures cross-asset correlation rather than assuming independence:

$$P(\text{Asset}_i \text{ and Asset}_j \text{ both fail in period } t) \neq P(\text{Asset}_i \text{ fails}) \times P(\text{Asset}_j \text{ fails}) \quad \text{under correlation}$$

### Comparison of Multi-Asset Coordination Strategies

| Strategy | Coordination Mechanism | Best Suited For |
| --- | --- | --- |
| Independent (no coordination) | None; each asset scheduled separately | Low shared-cost, low structural coupling scenarios |
| Opportunistic grouping | Shared setup cost incentivizes temporal clustering | High fixed shutdown/mobilization costs |
| Resource-constrained joint scheduling | Shared crew/tool/parts capacity constraints | Limited maintenance workforce or specialized equipment |
| System-availability-driven | Explicit reliability block diagram of asset interdependence | Series/parallel production systems, safety-critical configurations |
| Correlated-risk joint scheduling | Joint/copula-based failure probability modeling | Assets sharing environment, load, or manufacturing batch |

### Limitations and Caveats

- [Inference] Grouping/opportunistic maintenance formulations that use a single fixed setup cost $S$ per shutdown are a simplification; real shutdown costs often scale non-linearly with the number and type of assets grouped (e.g., diminishing marginal setup savings beyond a certain group size), and production formulations may need more nuanced cost structures than the illustrative model presented here.
- Structural dependency modeling via reliability block diagrams assumes a known, static system topology; dynamically reconfigurable production systems (where routing or redundancy changes over time) require more adaptive availability modeling than the static series/parallel formulas shown.
- Joint/correlated failure modeling for stochastically dependent assets is data-intensive, requiring sufficient historical co-occurrence data to estimate cross-asset correlation reliably — a requirement that may not be met for newer asset fleets or rare joint-failure events.
- Rolling-horizon replanning frequency is itself a design parameter requiring empirical tuning against the specific deployment's forecast volatility and plan-change cost tolerance; no universal replanning interval is appropriate across all fleet types.

**Related Topics**

- Maintenance Scheduling Problem Formulation
- Condition Based Maintenance Policies
- Optimization Algorithms for Scheduling
- Resource-Constrained Project Scheduling Problem (RCPSP)
- Reliability Block Diagrams and System Availability Modeling
- Copula-Based Joint Failure Probability Modeling
- Rolling-Horizon and Model Predictive Control Approaches to Scheduling