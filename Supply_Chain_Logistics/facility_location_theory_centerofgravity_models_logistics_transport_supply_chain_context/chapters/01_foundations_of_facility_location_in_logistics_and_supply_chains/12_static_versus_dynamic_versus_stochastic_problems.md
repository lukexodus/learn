## Static Versus Dynamic Versus Stochastic Problems


### Overview

Facility location models are classified along two largely independent axes: how they treat **time** (single decision epoch vs. multiple epochs) and how they treat **data certainty** (known parameters vs. random parameters). Three labels dominate practice:

- **Static**: one decision epoch, with parameters (demand, costs, distances) fixed at representative values.
- **Dynamic**: several planning periods, with parameters and decisions evolving over time.
- **Stochastic**: some parameters are random variables with a known or estimated distribution, and the decision must perform well across the possible realizations.

These labels are not mutually exclusive. A model can be dynamic and stochastic at once, and a static model can be deterministic or stochastic. Choosing the wrong class is a common cause of network designs that are optimal on paper but fragile or obsolete in operation.

**Key Points**

- Static models answer "where, given a single snapshot?"
- Dynamic models answer "where and when, given evolving data?"
- Stochastic models answer "where, given uncertain data and the chance to react later?"
- The classes form a hierarchy of modeling richness: each extension adds realism but also data requirements and computational cost.
- Terminology varies between communities. In location science, "dynamic" usually means multi-period. In stochastic programming, "multi-stage" means decisions are revised as uncertainty unfolds.

### Taxonomy

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 440" width="720" height="440" font-family="Arial, Helvetica, sans-serif">
<title>Taxonomy of Facility Location Problem Classes (svg_diagram)</title>
<rect x="0" y="0" width="720" height="440" fill="#ffffff" />
<text x="360" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Taxonomy of Facility Location Problem Classes (svg_diagram)</text>
<text x="395" y="62" text-anchor="middle" font-size="13" fill="#333333">Time Dimension</text>
<text x="270" y="86" text-anchor="middle" font-size="13" font-weight="bold" fill="#333333">Single Period</text>
<text x="530" y="86" text-anchor="middle" font-size="13" font-weight="bold" fill="#333333">Multi-Period</text>
<text x="30" y="260" text-anchor="middle" font-size="13" fill="#333333" transform="rotate(-90 30 260)">Data Certainty</text>
<text x="105" y="190" text-anchor="middle" font-size="13" font-weight="bold" fill="#333333">Deterministic</text>
<text x="105" y="345" text-anchor="middle" font-size="13" font-weight="bold" fill="#333333">Uncertain</text>
<rect x="150" y="100" width="240" height="140" fill="#e8f1fb" stroke="#4a78b5" stroke-width="1.5" />
<text x="270" y="128" text-anchor="middle" font-size="14" font-weight="bold" fill="#1d3c66">Static-Deterministic</text>
<text x="270" y="156" text-anchor="middle" font-size="12" fill="#222222">Center of gravity, Weber</text>
<text x="270" y="176" text-anchor="middle" font-size="12" fill="#222222">p-median, p-center</text>
<text x="270" y="196" text-anchor="middle" font-size="12" fill="#222222">Uncapacitated and capacitated</text>
<text x="270" y="216" text-anchor="middle" font-size="12" fill="#222222">fixed-charge location</text>
<rect x="400" y="100" width="260" height="140" fill="#eaf6ea" stroke="#4f9a4f" stroke-width="1.5" />
<text x="530" y="128" text-anchor="middle" font-size="14" font-weight="bold" fill="#1f5a1f">Dynamic-Deterministic</text>
<text x="530" y="156" text-anchor="middle" font-size="12" fill="#222222">Multi-period location</text>
<text x="530" y="176" text-anchor="middle" font-size="12" fill="#222222">Phased opening and closing</text>
<text x="530" y="196" text-anchor="middle" font-size="12" fill="#222222">Capacity expansion schedules</text>
<text x="530" y="216" text-anchor="middle" font-size="12" fill="#222222">Relocation with switching costs</text>
<rect x="150" y="250" width="240" height="140" fill="#fdf1e3" stroke="#c98a3a" stroke-width="1.5" />
<text x="270" y="278" text-anchor="middle" font-size="14" font-weight="bold" fill="#6b4410">Static-Stochastic</text>
<text x="270" y="306" text-anchor="middle" font-size="12" fill="#222222">Two-stage scenario models</text>
<text x="270" y="326" text-anchor="middle" font-size="12" fill="#222222">Chance-constrained location</text>
<text x="270" y="346" text-anchor="middle" font-size="12" fill="#222222">Robust and minimax-regret</text>
<text x="270" y="366" text-anchor="middle" font-size="12" fill="#222222">Reliability under disruption</text>
<rect x="400" y="250" width="260" height="140" fill="#f6e9f6" stroke="#9a4f9a" stroke-width="1.5" />
<text x="530" y="278" text-anchor="middle" font-size="14" font-weight="bold" fill="#5a1f5a">Dynamic-Stochastic</text>
<text x="530" y="306" text-anchor="middle" font-size="12" fill="#222222">Multi-stage scenario trees</text>
<text x="530" y="326" text-anchor="middle" font-size="12" fill="#222222">Real-options / flexible expansion</text>
<text x="530" y="346" text-anchor="middle" font-size="12" fill="#222222">Rolling horizon with</text>
<text x="530" y="366" text-anchor="middle" font-size="12" fill="#222222">forecast updates</text>
<text x="360" y="420" text-anchor="middle" font-size="12" fill="#555555">Richer models (toward lower right) need more data and computation.</text>
</svg>

### Static Problems

#### Definition

A **static** facility location problem makes all location decisions once, against a single set of parameters. Demand weights, costs, and distances are treated as constants representing a typical or aggregate planning period, such as an annual average.

#### Canonical Models

**Center of Gravity (continuous, single facility).** Given $n$ demand points at coordinates $(a_i, b_i)$ with weights $w_i$ (for example, annual shipment volume times a per-unit-distance rate), the center of gravity is the weighted mean:

$$X^* = \frac{\sum_{i=1}^{n} w_i a_i}{\sum_{i=1}^{n} w_i}, \qquad Y^* = \frac{\sum_{i=1}^{n} w_i b_i}{\sum_{i=1}^{n} w_i}$$

This is the exact minimizer of the weighted *squared* Euclidean distance $\sum_i w_i \lVert X - P_i \rVert^2$. For the true transport-cost objective, the **Weber problem** minimizes the weighted *unsquared* Euclidean distance:

$$\min_{X} \sum_{i=1}^{n} w_i \lVert X - P_i \rVert$$

It has no closed form in general and is solved iteratively with the **Weiszfeld algorithm**:

$$X^{k+1} = \frac{\sum_i \dfrac{w_i P_i}{\lVert X^k - P_i \rVert}}{\sum_i \dfrac{w_i}{\lVert X^k - P_i \rVert}}$$

The center of gravity is commonly used as the starting point for this iteration. The Weiszfeld update is undefined if an iterate coincides exactly with a demand point, so implementations need a guard for that case.

**Uncapacitated Fixed-Charge Facility Location (UFLP, discrete).** Given candidate sites $J$, customers $I$, fixed opening cost $f_j$, demand $h_i$, and unit service cost $c_{ij}$:

$$\min \sum_{j \in J} f_j y_j + \sum_{i \in I}\sum_{j \in J} h_i c_{ij} x_{ij}$$

subject to

$$\sum_{j} x_{ij} = 1 \;\; \forall i, \qquad x_{ij} \le y_j \;\; \forall i,j, \qquad y_j \in \{0,1\}, \;\; x_{ij} \ge 0$$

**p-Median.** Remove the fixed costs and add the cardinality constraint $\sum_j y_j = p$. This minimizes total (demand-weighted) distance.

**p-Center.** Minimize the *maximum* customer-to-facility distance, which is a worst-case service-radius criterion.

**Capacitated variants (CFLP).** Add $\sum_i h_i x_{ij} \le K_j y_j$ for each site $j$.

#### Strengths and Limitations

| Aspect | Static models |
| --- | --- |
| Data needs | Low: one parameter set |
| Computation | Smallest; many instances solve to optimality quickly, though capacitated and p-center variants can be harder |
| Interpretability | High |
| Main weakness | Ignores demand growth, cost drift, switching costs, and uncertainty |
| Typical use | Greenfield strategic screening, first-pass network design, benchmarking |

**Example: Static Center of Gravity**

Three customers are located at $(0,0)$, $(10,0)$, and $(0,10)$ with weights $10$, $20$, and $30$.

$$X^* = \frac{10\cdot 0 + 20 \cdot 10 + 30 \cdot 0}{60} = 3.33, \qquad Y^* = \frac{10\cdot 0 + 20\cdot 0 + 30\cdot 10}{60} = 5.00$$

**Output**

The single facility is placed at approximately $(3.33,\ 5.00)$, pulled toward the heaviest customer at $(0,10)$.

### Dynamic Problems

#### Definition

A **dynamic** (multi-period) facility location problem explicitly models a planning horizon of $T$ periods. Parameters such as demand $h_{it}$, costs $c_{ijt}$, and fixed costs $f_{jt}$ may change over time, and the decisions are time-indexed: which facilities to open, close, or expand, and when.

#### Why Static Models Fall Short

- **Demand migration:** market growth or decline shifts the optimal center of mass over time.
- **Irreversibility and switching costs:** opening, closing, and relocating facilities are costly, so decisions in different periods are coupled.
- **Capital budgeting:** investment is typically spread across periods under budget limits.
- **Lead times and lifecycles:** leases, construction durations, and contract terms create temporal structure.

#### Multi-Period Fixed-Charge Formulation

Let $y_{jt} = 1$ if facility $j$ is open in period $t$, $u_{jt} = 1$ if it is newly opened at the start of period $t$, and $x_{ijt}$ the fraction of customer $i$'s period-$t$ demand served by $j$. With discount factor $\beta = 1/(1+r)$ and opening cost $g_{jt}$:

$$\min \sum_{t=1}^{T} \beta^{t-1} \left[ \sum_{j} f_{jt} y_{jt} + \sum_{j} g_{jt} u_{jt} + \sum_{i}\sum_{j} h_{it} c_{ijt} x_{ijt} \right]$$

subject to

$$\sum_j x_{ijt} = 1, \quad x_{ijt} \le y_{jt}, \quad u_{jt} \ge y_{jt} - y_{j,t-1}, \quad y_{j0} \text{ given}, \quad \sum_j g_{jt}u_{jt} \le B_t$$

Closure can be modeled analogously with variables $v_{jt} \ge y_{j,t-1} - y_{jt}$ and closure costs. A "no reopening" or "no closing" rule can be imposed as $y_{jt} \ge y_{j,t-1}$ or its reverse.

#### Solution Approaches

| Approach | Idea | Notes |
| --- | --- | --- |
| Direct MILP | Solve the full time-expanded model | Size grows roughly linearly in $T$; exact for moderate sizes |
| Lagrangian relaxation / Benders | Decompose by period or by facility | Useful when $T$ and $\lvert J\rvert$ are large |
| Dynamic programming | State is the open-facility set | Suffers the curse of dimensionality for many sites |
| Rolling horizon | Solve a window of length $H$, implement the first decision, shift forward | Handles changing forecasts; may be myopic near the window end |
| Heuristics / metaheuristics | Greedy, local search, genetic algorithms | Used for very large networks |

**Key Points**

- Always define **end-of-horizon treatment** (salvage value, continuing cost). Without it, the model tends to under-invest in the last periods.
- Time-aggregating the data and solving a static problem can badly misjudge the best design when demand trends exist.
- Discounting matters whenever periods span multiple years.

**Example: Phased Opening Beats Any Static Choice**

A single facility must serve demand in each of two periods. Site A already exists, so using it incurs no opening cost. Site B costs 50 to open. Discounting is ignored for clarity.

| Plan (period 1, period 2) | Transport cost P1 | Transport cost P2 | Opening cost | Total |
| --- | --- | --- | --- | --- |
| A, A | 100 | 200 | 0 | 300 |
| A, B | 100 | 120 | 50 | 270 |
| B, B | 150 | 120 | 50 | 320 |
| B, A | 150 | 200 | 50 | 400 |

**Output**

- A static model on period-1 data selects A and implements A, A at a total of 300.
- A static model on period-2 data or on time-averaged data (A averages 150, B averages 135) selects B and implements B, B at a total of 320.
- The dynamic optimum is A, B at 270, which is 30 (10%) better than the best static implementation. It uses the existing site while it is competitive and transitions when the cost advantage justifies the opening cost.

**Example: Time-Varying Center of Gravity**

Reusing the three customers at $(0,0)$, $(10,0)$, $(0,10)$:

| Period | Weights | Center of gravity |
| --- | --- | --- |
| 1 | (10, 20, 30) | (3.33, 5.00) |
| 2 | (30, 20, 10) | (3.33, 1.67) |
| Averaged weights | (20, 20, 20) | (3.33, 3.33) |

The averaged location is not optimal for either period individually. Whether it is acceptable depends on relocation cost: if moving is cheap, a dynamic plan can track the shifting center, and if moving is prohibitive, the averaged location (or a robust variant) may be the right compromise.

### Stochastic Problems

#### Definition

A **stochastic** facility location problem treats some inputs as random variables $\xi$, such as demand $h_i(\xi)$, transport cost $c_{ij}(\xi)$, capacity $K_j(\xi)$, or facility availability. The decision-maker must commit to some decisions before the uncertainty is resolved.

#### Sources of Uncertainty in Logistics

- **Demand:** forecast error, seasonality, market volatility.
- **Costs:** fuel prices, labor rates, tariffs, exchange rates.
- **Supply and capacity:** supplier failures, labor disruptions, capacity variability.
- **Disruptions:** natural disasters, strikes, cyber incidents, facility outages.
- **Lead times and congestion:** variability in transit times and queueing at facilities.

#### Two-Stage Stochastic Programming with Recourse

Strategic (location) decisions $y$ are **first-stage** and made here-and-now. Operational (assignment/flow) decisions are **second-stage recourse** actions taken after $\xi$ is observed:

$$\min_{y \in \{0,1\}^{|J|}} \; \sum_{j} f_j y_j + \mathbb{E}_{\xi}\big[ Q(y, \xi) \big]$$



$$Q(y,\xi) = \min_{x,u} \sum_{i,j} h_i(\xi)\, c_{ij}(\xi)\, x_{ij} + \pi \sum_i h_i(\xi)\, u_i$$

subject to

$$\sum_j x_{ij} + u_i = 1, \quad x_{ij} \le y_j, \quad \sum_i h_i(\xi)\, x_{ij} \le K_j(\xi)\, y_j$$

Here $u_i$ is the unserved (outsourced or lost-sales) fraction, penalized at rate $\pi$. With a finite scenario set $s = 1,\dots,S$ and probabilities $p_s$, the **extensive form** replaces the expectation with $\sum_s p_s Q(y,\xi_s)$ and creates copies $x_{ijs}, u_{is}$ per scenario. This is a large but standard MILP.

#### Alternative Uncertainty Paradigms

| Paradigm | Objective / constraint | When appropriate |
| --- | --- | --- |
| Expected cost (risk-neutral) | $\min \mathbb{E}[\text{cost}]$ | Many repeated decisions; reliable distributions |
| Risk-averse (e.g., CVaR) | Penalize the tail of the cost distribution | Rare, severe losses matter |
| Chance-constrained | $\Pr(\text{service level met}) \ge \alpha$ | Service guarantees; reliability targets |
| Robust optimization | $\min_y \max_{\xi \in \mathcal{U}} \text{cost}(y,\xi)$ | Distributions unknown; bounded uncertainty sets |
| Minimax regret | $\min_y \max_s \big[\text{cost}(y,s) - \text{cost}^*(s)\big]$ | Scenario-based, with no probabilities |
| Reliability / disruption models | Expected cost including facility failure probability | Supply-chain disruption risk |

**Reliability location (disruption model).** If facility $j$ fails independently with probability $q_j$, and customer $i$ is assigned to an ordered list of facilities $j_1, j_2, \dots$ by level, the expected service cost is

$$\sum_{r} c_{i j_r}\,(1 - q_{j_r}) \prod_{k<r} q_{j_k}$$

plus an emergency-cost term if all assigned facilities fail. The independence assumption is a modeling simplification. Correlated failures, such as a regional disaster, require scenario-based treatment.

#### Value Metrics for Stochastic Models

For a minimization problem, define:

- **RP** (recourse problem): the optimal value of the stochastic model.
- **WS** (wait-and-see): $\mathbb{E}_\xi[\min_y \text{cost}(y,\xi)]$, where the decision is chosen with perfect foresight in each scenario.
- **EEV** (expected result of the mean-value solution): the expected cost of using the solution that is optimal for mean parameter values.

$$\text{EVPI} = \text{RP} - \text{WS}, \qquad \text{VSS} = \text{EEV} - \text{RP}, \qquad \text{WS} \le \text{RP} \le \text{EEV}$$

EVPI is the most one would pay for perfect information. VSS measures the benefit of modeling uncertainty explicitly rather than planning with averages.

**Example: Capacity Sizing Under Demand Uncertainty**

A facility's capacity $K$ costs 1 per unit. Demand is 100 or 200 with equal probability. Any shortfall is served by costly outsourcing at 3 per unit.

$$\text{cost}(K, D) = K + 3\max(D - K, 0)$$

- **Mean-value solution:** mean demand is 150, so $K = 150$. Expected cost is $0.5\cdot 150 + 0.5 \cdot (150 + 3\cdot 50) = 225$ (EEV).
- **Stochastic solution:** for $K \in [100, 200]$ the expected cost is $300 - 0.5K$, which decreases in $K$, so $K = 200$ with expected cost $200$ (RP).
- **Wait-and-see:** $K = 100$ when demand is 100 (cost 100) and $K = 200$ when demand is 200 (cost 200), so WS $= 150$.

**Output**

$$\text{EVPI} = 200 - 150 = 50, \qquad \text{VSS} = 225 - 200 = 25$$

Planning with average demand underbuilds because the shortfall penalty (3) exceeds the unit capacity cost (1). This is the "flaw of averages": by Jensen's inequality, $\mathbb{E}[f(D)] \ne f(\mathbb{E}[D])$ whenever $f$ is nonlinear, and the shortfall term is convex.

```python
import numpy as np

demand = np.array([100.0, 200.0])
prob = np.array([0.5, 0.5])
c_cap, penalty = 1.0, 3.0

def cost(K, d):
    return c_cap * K + penalty * np.maximum(d - K, 0.0)

def expected(K):
    return float(prob @ cost(K, demand))

grid = np.arange(0.0, 301.0, 1.0)

# Recourse problem (stochastic solution)
rp_vals = np.array([expected(K) for K in grid])
K_rp, RP = grid[rp_vals.argmin()], rp_vals.min()

# Mean-value solution evaluated under uncertainty
K_mv = float(prob @ demand)
EEV = expected(K_mv)

# Wait-and-see
WS = float(prob @ np.array([min(cost(K, d) for K in grid) for d in demand]))

print(f"K_rp={K_rp} RP={RP} | K_mv={K_mv} EEV={EEV} | WS={WS}")
print(f"EVPI={RP - WS} VSS={EEV - RP}")
```

Expected printed output (hand-verified from the formulas above):



```
K_rp=200.0 RP=200.0 | K_mv=150.0 EEV=225.0 | WS=150.0
EVPI=50.0 VSS=25.0
```

**Example: When Averages Are Enough (VSS = 0)**

For a single-facility Weber problem where only the weights $w_i(\xi)$ are random and distance does not depend on $\xi$, the expected cost is linear in the weights:

$$\mathbb{E}\Big[\sum_i w_i(\xi)\,\lVert X - P_i \rVert\Big] = \sum_i \mathbb{E}[w_i]\,\lVert X - P_i \rVert$$

Solving the deterministic problem with expected weights is then exactly optimal, and VSS is zero. Value from stochastic modeling arises from nonlinearity: capacities, penalties, service-level constraints, discrete opening decisions interacting with recourse, or random distances and costs correlated with demand.

#### Scenario Generation and Solution Methods

- **Scenario generation:** sampling, moment matching, historical-data clustering, scenario reduction.
- **Sample Average Approximation (SAA):** approximate $\mathbb{E}[Q]$ by a sample mean over $N$ draws, solve, and repeat with independent samples to estimate optimality gaps.
- **L-shaped (Benders) decomposition:** exploits the two-stage structure, solving a master problem over $y$ and per-scenario subproblems.
- **Progressive hedging:** scenario decomposition with penalty-based consensus on first-stage variables.

Solution quality depends on how well the scenarios represent the true uncertainty. Too few scenarios can cause overfitting to the sample, a form of optimizer's curse. [Inference] Out-of-sample testing on scenarios not used in optimization is a prudent safeguard.

### Combining Dynamics and Uncertainty

Real networks are both dynamic and uncertain. In a **multi-stage stochastic** model, information is revealed progressively and decisions at each stage can adapt to what has been observed, subject to **non-anticipativity** (a decision cannot depend on information not yet available).

A scenario tree with branching factor $B$ over $T$ stages has $B^{T-1}$ leaf scenarios, so size grows exponentially in horizon length.

```mermaid
flowchart LR
    R["Stage 1: root decision<br/>(open or defer)"] --> L["Stage 2: low-demand node"]
    R --> H["Stage 2: high-demand node"]
    L --> LL["Stage 3: low-low"]
    L --> LH["Stage 3: low-high"]
    H --> HL["Stage 3: high-low"]
    H --> HH["Stage 3: high-high"]
```

Practical strategies for keeping this tractable:

- **Rolling horizon with two-stage lookahead:** re-solve periodically as forecasts update.
- **Scenario-tree reduction and bundling.**
- **Flexibility via real options:** modular capacity, leased facilities, and staged commitment add value precisely because information arrives over time.
- **Decision rules:** restrict recourse to simple policies (for example, linear in observed demand) to reduce model size.

### Comparison

| Criterion | Static | Dynamic | Stochastic |
| --- | --- | --- | --- |
| Time structure | Single period | $T$ periods | Single or multiple stages |
| Data | Point estimates | Time series / forecasts | Distributions, scenarios, or uncertainty sets |
| Decisions | Where | Where and when | Where, with hedging and recourse |
| Captures trends | No | Yes | Only if combined with dynamics |
| Captures variability | No | No (deterministic) | Yes |
| Size and complexity | Lowest | Moderate (about $T\times$) | High (about $S\times$ scenarios) |
| Typical outputs | Single network design | Opening/closing timetable | Robust or hedged design plus value metrics |
| Key failure mode | Obsolete or brittle design | Overfit to one forecast | Poor scenarios, intractability |

### Selecting a Model Class

```mermaid
flowchart TD
    A["Define decision context"] --> B{"Do parameters change<br/>materially over the horizon?"}
    B -- "No" --> C{"Is uncertainty material<br/>to the decision?"}
    B -- "Yes" --> D{"Is uncertainty material<br/>to the decision?"}
    C -- "No" --> E["Static deterministic<br/>(COG, p-median, UFLP)"]
    C -- "Yes" --> F["Static stochastic<br/>(two-stage, robust, reliability)"]
    D -- "No" --> G["Dynamic deterministic<br/>(multi-period MILP)"]
    D -- "Yes" --> H["Dynamic stochastic<br/>(multi-stage or rolling horizon)"]
    E --> I["Test: sensitivity analysis"]
    F --> I
    G --> I
    H --> I
    I --> J{"Does the design change<br/>under perturbation?"}
    J -- "Yes" --> K["Move to a richer class"]
    J -- "No" --> L["Adopt the model class"]
```

**Practical heuristics:**

- Start static to understand the structure, then use **sensitivity analysis** to see whether time or uncertainty changes the answer. Add model complexity only when it does.
- If switching costs are small, a sequence of static solves may approximate a dynamic plan. If they are large, a true multi-period model is warranted.
- If second-stage costs are convex or capacity-constrained, expect VSS to be positive, so stochastic modeling is likely to pay off.
- Report both a recommended design and the **regret** of alternatives across scenarios to support executive decisions.

### Common Pitfalls

- **Treating averages as certainties:** the flaw of averages produces underbuilt or misplaced capacity when costs are nonlinear.
- **Ignoring end effects:** finite horizons distort late-period decisions without salvage or continuation terms.
- **Confusing "dynamic" with "stochastic":** a model with changing but known parameters is dynamic and deterministic.
- **Overconfident probabilities:** when distributions are poorly known, robust or regret-based criteria can be safer. [Inference] Which criterion works better depends on the data available and the decision-maker's risk attitude.
- **Ignoring correlation:** treating demand across regions, or facility failures, as independent understates joint risk.
- **Scenario overfitting:** evaluating a solution only on the scenarios used to optimize it.

Computational behavior of the solution methods above varies with instance structure, solver, and implementation, so benchmark on representative data before committing to an approach.

**Conclusion**

Static, dynamic, and stochastic formulations are complementary lenses on the same location decision. Static models give a transparent baseline, dynamic models capture the timing and sequencing of investments, and stochastic models capture how the design performs under uncertainty. The choice should be driven by whether time-variation and randomness actually change the optimal decision, which sensitivity analysis and the value metrics EVPI and VSS help determine.

**Related Topics**

- Weiszfeld algorithm convergence and extensions
- Capacitated facility location and Lagrangian relaxation
- Robust optimization and uncertainty sets for network design
- Minimax regret location
- Sample Average Approximation and scenario reduction
- Multi-stage stochastic programming and scenario trees
- Reliability and disruption-aware supply chain design
- Real options and flexible capacity expansion
- Rolling-horizon planning and model predictive control in logistics
- Conditional Value-at-Risk (CVaR) in network design