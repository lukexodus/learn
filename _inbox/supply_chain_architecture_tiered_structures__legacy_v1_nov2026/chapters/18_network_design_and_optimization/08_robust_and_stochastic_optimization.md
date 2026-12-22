## Robust and Stochastic Optimization


### Introduction and Scope

Network design decisions in a tiered supply chain (opening plants and distribution centers, qualifying suppliers at Tier-1, Tier-2 and deeper, reserving capacity, and sizing buffers) are made years ahead of the demand, cost, and disruption conditions they must survive. A deterministic model that plugs in forecast averages typically produces a network that is cost-optimal for one imagined future and fragile in all others.

Two families of methods address this:

- **Stochastic optimization** models uncertainty with probability distributions (usually as a finite set of scenarios) and optimizes expected cost, often with risk measures or probabilistic service constraints.
- **Robust optimization** models uncertainty with bounded sets of plausible outcomes and optimizes performance against the worst case within the set, requiring no probability distribution.
- **Distributionally robust optimization** sits between the two: the distribution is unknown but is assumed to lie in an ambiguity set, and the design hedges against the worst distribution in that set.

**Key Points**

- Both approaches are usually formulated as **two-stage** problems: first-stage ("here-and-now") design decisions are fixed before uncertainty is revealed, and second-stage ("wait-and-see" or recourse) operational decisions adapt afterwards.
- Stochastic methods need credible probabilities. Robust methods need credible uncertainty sets. Neither is universally better.
- In tiered networks, uncertainty is structural: failures propagate through bill-of-materials dependencies and shared sub-tier suppliers, so scenarios must be correlated rather than independent.

### Sources of Uncertainty in Tiered Supply Chains

| Category | Examples | Typical modeling treatment |
| --- | --- | --- |
| Demand | Forecast error, promotions, demand shocks | Continuous distributions, scenario trees, interval or budget sets |
| Supply/lead time | Supplier yield loss, transit variability, port congestion | Distributions on lead time, interval sets |
| Cost | Freight rates, commodity prices, FX, tariffs | Scenarios, ellipsoidal or interval sets |
| Disruption | Plant fire, flood, strike, sanctions, cyber incident | Low-probability, high-impact discrete scenarios |
| Structural/hidden | Shared Tier-3 supplier, single-source component, regional clustering | Correlated scenarios, network-based failure propagation |

Two distinctions matter for method choice:

- **Operational uncertainty** (frequent, small, statistically well characterized) suits stochastic models with fitted distributions.
- **Disruption uncertainty** (rare, severe, data-poor) often suits robust or scenario-based models, because there is too little data to estimate probabilities reliably.

### Deterministic Baseline Model

The reference model is the capacitated fixed-charge facility location problem, where $y_j\in\{0,1\}$ indicates that facility $j$ is open, $x_{ij}$ is the fraction of customer $i$'s demand $d_i$ served by $j$, $f_j$ is the fixed cost, $c_{ij}$ is the unit shipping cost, and $K_j$ is the capacity:

$$\min_{x,y}\; \sum_{j} f_j\, y_j + \sum_{i}\sum_{j} c_{ij}\, d_i\, x_{ij}$$

subject to

$$\sum_{j} x_{ij} = 1 \;\; \forall i, \qquad x_{ij} \le y_j \;\; \forall i,j, \qquad \sum_{i} d_i\, x_{ij} \le K_j\, y_j \;\; \forall j.$$

Every parameter here ($d_i$, $c_{ij}$, $K_j$) is treated as known. The following sections replace that assumption.

### Stochastic Optimization

#### Two-Stage Stochastic Programming with Recourse

Let $y$ be the first-stage design, $\xi$ a random vector (demands, available capacities, costs), and $Q(y,\xi)$ the optimal second-stage cost once $\xi$ is observed:

$$\min_{y\in Y}\; f^\top y + \mathbb{E}_{\xi}\big[Q(y,\xi)\big]$$



$$Q(y,\xi)=\min_{x\ge 0}\;\{\, q^\top x \;:\; Wx = h(\xi) - T(\xi)\,y \,\}$$

For network design, $Q$ is the cost of routing flows, expediting, spot-buying, or paying a shortage penalty $\pi_i$ per unit of unmet demand $u_i$, given the opened facilities and the realized scenario:

$$Q(y,\xi^s)=\min \sum_{i,j} c_{ij}\,x^s_{ij} + \sum_i \pi_i u^s_i \quad \text{s.t.}\quad \sum_j x^s_{ij}+u^s_i=d^s_i,\;\; \sum_i x^s_{ij}\le K_j\,a^s_j\,y_j$$

where $a^s_j\in[0,1]$ is the fraction of facility $j$'s capacity available in scenario $s$ (0 means fully disrupted). The shortage variable $u$ gives the model **relatively complete recourse**, so every first-stage design has a feasible second stage.

#### Scenario Generation and Sample Average Approximation

When $\xi$ is continuous or has too many outcomes, **Sample Average Approximation (SAA)** replaces the expectation with an average over $N$ sampled or constructed scenarios, each with probability $p_s = 1/N$:

$$\min_{y\in Y}\; f^\top y + \frac{1}{N}\sum_{s=1}^{N} Q(y,\xi^s)$$

Scenario generation approaches:

- Monte Carlo sampling from fitted distributions (for example, lognormal demand multipliers).
- Historical or bootstrap resampling.
- Copulas or factor models for correlated demand across regions.
- Expert-defined disruption scenarios with assigned probabilities.
- Scenario reduction (clustering, moment matching) to keep the model tractable.

Sample-size adequacy should be validated empirically rather than assumed. Standard practice is to solve with several independent sample sets and evaluate the candidate design on a large independent test set to estimate bias and the optimality gap. A good first-stage design in-sample can look optimistic out-of-sample, because the optimizer exploits sampling noise.

#### Value Metrics

Let $RP$ be the optimal objective of the stochastic problem (the recourse problem), $WS$ the expected value of solving each scenario separately with perfect foresight (wait-and-see), and $EEV$ the expected cost of using the design obtained by solving the problem at mean parameter values.

$$\text{EVPI} = RP - WS \qquad\qquad \text{VSS} = EEV - RP$$

- **EVPI (expected value of perfect information)** is the most that better forecasting or visibility could be worth.
- **VSS (value of the stochastic solution)** is the benefit of modeling uncertainty at all, compared with planning on averages. A VSS near zero suggests a deterministic model is adequate.

#### Chance Constraints

A chance (probabilistic) constraint requires a service target to hold with probability at least $1-\epsilon$:

$$\Pr\{\text{demand served}\ge \text{demand}\}\ge 1-\epsilon$$

For a single capacity constraint with normally distributed demand $D\sim\mathcal N(\mu,\sigma^2)$, the deterministic equivalent is

$$K \ge \mu + z_{1-\epsilon}\,\sigma$$

where $z_{1-\epsilon}$ is the standard normal quantile. This is the classical safety-stock logic. For general discrete scenarios, chance constraints become MILPs with a binary indicator per scenario, which is considerably harder to solve.

#### Risk Measures

Minimizing expected cost is risk-neutral and can hide catastrophic tails. **Conditional Value-at-Risk (CVaR)** at level $\alpha$ is the expected cost in the worst $(1-\alpha)$ fraction of outcomes, and it admits a linear-programming-friendly form:

$$\text{CVaR}_\alpha(Z)=\min_{\eta\in\mathbb R}\Big\{\eta+\frac{1}{1-\alpha}\,\mathbb E\big[(Z-\eta)^+\big]\Big\}$$

A common design objective is a weighted blend, $\min\; (1-\lambda)\,\mathbb E[Z] + \lambda\,\text{CVaR}_\alpha(Z)$, with $\lambda\in[0,1]$ tuning risk aversion.

#### Multi-Stage Problems

When decisions unfold over time (for example, capacity expansions across years as demand evolves), a scenario tree represents the information structure, and nonanticipativity constraints force decisions to depend only on information available at that node. Size grows exponentially with stages, so practical models use few stages, scenario reduction, or approximations (stochastic dual dynamic programming, rolling horizon).

#### Solution Methods

- **Extensive (deterministic equivalent) form:** all scenarios in one large MILP. Simple to build, but size grows linearly with $N$.
- **Benders decomposition / L-shaped method:** the master problem holds $y$ and an approximation $\theta$ of expected recourse cost. Optimality cuts derived from second-stage dual solutions are added iteratively. It exploits the fact that each second-stage problem is an independent LP when $y$ is fixed.
- **Progressive hedging:** scenario-wise decomposition with penalty terms driving first-stage consensus. It is heuristic for integer problems.

### Robust Optimization

#### Core Idea

Robust optimization replaces probability distributions with an **uncertainty set** $\mathcal U$ and requires feasibility for every realization in the set, while optimizing worst-case performance:

$$\min_{x}\; \max_{\xi\in\mathcal U}\; c(\xi)^\top x \quad \text{s.t.}\quad A(\xi)\,x\le b \;\;\forall \xi\in\mathcal U$$

#### Uncertainty Sets

| Set | Definition | Robust counterpart | Character |
| --- | --- | --- | --- |
| Box (interval) | $\xi_i\in[\bar\xi_i-\hat\xi_i,\ \bar\xi_i+\hat\xi_i]$ | Linear | Very conservative: all parameters hit worst case together |
| Budgeted (Bertsimas–Sim) | Box plus $\sum_i \lvert\zeta_i\rvert\le\Gamma$ | Linear | Tunable conservatism through $\Gamma$ |
| Ellipsoidal | $\lVert\Sigma^{-1/2}(\xi-\bar\xi)\rVert_2\le\Omega$ | Second-order cone | Smooth, uses correlation structure |
| Discrete scenarios | $\xi\in\{\xi^1,\dots,\xi^S\}$ | Constraint per scenario | Common for disruption sets (for example, any $k$ sites fail) |

#### Budgeted Uncertainty and the Price of Robustness

In the budgeted set, each uncertain coefficient is $a_j=\bar a_j+\hat a_j\,\zeta_j$ with $\lvert\zeta_j\rvert\le 1$, and at most $\Gamma$ coefficients (in the sense $\sum_j\lvert\zeta_j\rvert\le\Gamma$) deviate to their extremes. For the constraint $\sum_j a_j x_j \le b$, the robust counterpart is the linear system below, with auxiliary variables $z,\ p_j,\ y_j$:

$$\sum_j \bar a_j x_j + \Gamma z + \sum_j p_j \le b, \qquad z + p_j \ge \hat a_j\, y_j, \qquad -y_j\le x_j\le y_j, \qquad z,\,p_j\ge 0$$

The parameter $\Gamma$ controls the **price of robustness**: $\Gamma=0$ recovers the nominal model, and $\Gamma$ equal to the number of uncertain coefficients recovers the fully conservative box model. Under assumptions of independent, symmetric, bounded deviations, probabilistic bounds on constraint violation as a function of $\Gamma$ are known from the original literature; they depend on those assumptions and should not be taken as guarantees for correlated supply chain data.

**Example**

Three independent demand lanes each have nominal demand 100 and maximum deviation 20. The worst-case total demand under budget $\Gamma$ is the nominal sum plus the $\Gamma$ largest deviations:

| $\Gamma$ | Worst-case total demand |
| --- | --- |
| 0 | 300 |
| 1 | 320 |
| 2 | 340 |
| 3 | 360 |

Choosing $\Gamma=1$ or $2$ protects against "some lanes spike" without assuming all do simultaneously.

#### Adjustable (Two-Stage) Robust Optimization

Static robust models force all decisions before uncertainty resolves, which is overly conservative for networks that can reroute and expedite after the fact. **Adjustable robust optimization** lets second-stage decisions depend on the realized uncertainty:

$$\min_{y\in Y}\; f^\top y + \max_{\xi\in\mathcal U}\;\min_{x\in X(y,\xi)}\; q^\top x$$

This min-max-min structure is generally hard. The standard exact approach is **column-and-constraint generation (CCG)**:

1. Solve a **master problem** over $y$ using a finite set of worst-case scenarios found so far (with a copy of the recourse variables and constraints per scenario). This gives a lower bound.
2. Solve a **subproblem** that, for the current $y$, finds the worst-case $\xi\in\mathcal U$ (a bilinear problem, often reformulated as a MILP via LP duality and big-M constraints for budgeted sets). This gives an upper bound.
3. Add the new worst-case scenario to the master problem and repeat until the bound gap falls below a tolerance.

For small discrete failure sets (for example, "up to $\Gamma$ facilities fail"), CCG is unnecessary: enumerate every failure combination, give each its own recourse variables, and minimize an epigraph variable $z$ that bounds the operating cost from above in every combination.

#### Minimax Regret

Instead of minimizing worst-case cost, **minimax regret** minimizes the worst-case gap between the chosen design's cost and the best cost achievable if the scenario had been known:

$$\min_{x}\max_{s}\;\big[\,\text{cost}(x,s)-\text{cost}^*(s)\,\big]$$

It is less conservative than pure worst-case cost because scenarios in which every design performs badly contribute little regret. It is popular when managers must justify decisions to stakeholders after the fact.

### Distributionally Robust Optimization

When some distributional information exists but is not fully trusted, DRO optimizes against the worst distribution $P$ in an ambiguity set $\mathcal P$:

$$\min_{y\in Y}\; f^\top y + \sup_{P\in\mathcal P}\;\mathbb E_{P}\big[Q(y,\xi)\big]$$

Common ambiguity sets:

- **Moment-based:** all distributions with given mean and covariance (or bounds on them) and a given support.
- **Wasserstein ball:** $\mathcal P_\epsilon=\{P: W_1(P,\hat P_N)\le\epsilon\}$, all distributions within transport distance $\epsilon$ of the empirical distribution $\hat P_N$ built from $N$ data points. For suitable loss functions (such as piecewise linear), tractable convex reformulations exist.
- **$\phi$-divergence balls:** distributions near a nominal distribution in a statistical divergence such as KL.

As $\epsilon\to 0$ the model reduces to SAA, and as $\epsilon$ grows it approaches worst-case robust behavior. This makes the radius a natural, data-driven conservatism dial. How best to calibrate $\epsilon$ in practice is an active research question.

### Comparison

| Aspect | Stochastic | Robust | Distributionally robust |
| --- | --- | --- | --- |
| Uncertainty input | Distribution or scenarios with probabilities | Set of plausible values | Ambiguity set of distributions |
| Objective | Expected cost, optionally CVaR | Worst-case cost or regret | Worst-case expected cost |
| Data needs | High (probabilities) | Low (ranges) | Medium (samples, moments) |
| Conservatism | Low, risk-neutral by default | High, tunable by set size | Tunable by radius |
| Best for | Frequent operational variability | Rare disruptions, sparse data | Moderate data, distrust of fitted model |
| Main difficulty | Scenario count, calibrating probabilities | Choosing the set, bilevel structure | Reformulation, radius calibration |
| Common solver technique | Benders, extensive form | CCG, duality-based reformulation | Duality-based convex reformulation |

```mermaid
flowchart TD
    A["Identify uncertain parameters"] --> B{"Reliable probability data?"}
    B -->|"Yes"| C{"Risk-neutral objective acceptable?"}
    B -->|"Sparse or none"| D{"Bounded plausible ranges?"}
    C -->|"Yes"| E["Two-stage stochastic programming with SAA"]
    C -->|"No"| F["Stochastic model with CVaR or chance constraints"]
    D -->|"Yes"| G["Robust optimization with budgeted or discrete set"]
    D -->|"Partial distribution info"| H["Distributionally robust optimization"]
    E --> I["Out-of-sample validation and sensitivity analysis"]
    F --> I
    G --> I
    H --> I
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 230" width="760" height="230" role="img">
<title>Two-Stage Decision Timeline (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Two-Stage Decision Timeline (svg_diagram)</text>
<rect x="20" y="50" width="210" height="130" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="125" y="75" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Stage 1: Here-and-now</text>
<text x="125" y="105" text-anchor="middle" font-size="12" fill="currentColor">Open or qualify facilities</text>
<text x="125" y="127" text-anchor="middle" font-size="12" fill="currentColor">Reserve capacity</text>
<text x="125" y="149" text-anchor="middle" font-size="12" fill="currentColor">Select Tier-2 sources</text>
<rect x="275" y="70" width="210" height="90" rx="8" fill="none" stroke="currentColor" stroke-width="2" stroke-dasharray="6 4" />
<text x="380" y="98" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Uncertainty revealed</text>
<text x="380" y="124" text-anchor="middle" font-size="12" fill="currentColor">Demand, lead time, disruption (ξ)</text>
<rect x="530" y="50" width="210" height="130" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="635" y="75" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Stage 2: Recourse</text>
<text x="635" y="105" text-anchor="middle" font-size="12" fill="currentColor">Reroute flows</text>
<text x="635" y="127" text-anchor="middle" font-size="12" fill="currentColor">Expedite or spot-buy</text>
<text x="635" y="149" text-anchor="middle" font-size="12" fill="currentColor">Draw down inventory</text>
<line x1="230" y1="115" x2="272" y2="115" stroke="currentColor" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="485" y1="115" x2="527" y2="115" stroke="currentColor" stroke-width="2" marker-end="url(#arrowhead)" />
<text x="380" y="210" text-anchor="middle" font-size="12" fill="currentColor">Objective: first-stage cost + expected (stochastic) or worst-case (robust) second-stage cost</text>
</svg>

### Modeling Tiered Structures

#### Disruption Propagation Through the Bill of Materials

A Tier-1 plant produces only if it receives every required component, and each component may be dual- or multi-sourced from Tier-2 suppliers. Let $A_k\in\{0,1\}$ indicate that supplier $k$ is available, $\text{BOM}(j)$ be the set of components needed by plant $j$, and $S_c$ be the set of Tier-2 suppliers able to provide component $c$. Plant availability is an AND over components of an OR over suppliers:

$$A_j=\prod_{c\in \text{BOM}(j)}\Big(1-\prod_{k\in S_c}(1-A_k)\Big)$$

The scenario's capacity multiplier for plant $j$ is then $a_j^s = A_j^s$ (or a fractional value if partial yield is modeled), which feeds directly into the second-stage capacity constraint.

#### Correlated Failure

Independent failure probabilities understate network risk. Common mechanisms to represent in scenarios:

- **Regional shocks:** a single event (earthquake, flood, port closure) disables every supplier in a region simultaneously.
- **Shared sub-tier suppliers:** two apparently independent Tier-1 suppliers depend on the same Tier-3 source, so one hidden failure disables both.
- **Systemic events:** pandemics or sanctions affect many nodes at once.

A simple generator draws a Bernoulli regional shock first, then idiosyncratic Bernoulli failures conditional on it, as in the implementation below. Multi-tier visibility (knowing who your suppliers' suppliers are) directly determines how well these dependencies can be captured; with limited visibility, a robust discrete failure set is often more defensible than fitted probabilities.

#### Time-to-Survive and Time-to-Recover

Disruption models frequently compare two durations: **time-to-recover (TTR)**, how long a node takes to return to normal output, and **time-to-survive (TTS)**, how long the network can keep meeting demand through inventory, backup sources, and alternate routing. Loss occurs when TTR exceeds TTS. In an optimization model, TTS is determined by first-stage buffer and sourcing decisions, while TTR enters as the disruption duration in the scenario set.

#### Reliability-Oriented Network Design

A well-known extension of fixed-charge location models is the **reliability fixed-charge location problem**, in which facilities fail with some probability and customers are reassigned to backup facilities at higher cost. This is a stochastic two-stage structure in which the first stage chooses locations and the second stage assigns customers to the nearest operating facility, with an unmet-demand penalty as the last-resort backup.

### Capacity Reservation Case

**Example**

A manufacturer reserves capacity $x$ units at a Tier-1 supplier at a cost of $c=4$ per unit. Any demand above the reservation is met by emergency spot purchasing at $q=10$ per unit. Demand is uncertain, with three scenarios:

| Scenario | Demand $d$ | Probability |
| --- | --- | --- |
| Low | 80 | 0.3 |
| Medium | 100 | 0.5 |
| High | 140 | 0.2 |

Cost in scenario $d$ for reservation $x$ is $c\,x + q\,(d-x)^+$.

**Stochastic solution.** The optimality condition is $\Pr\{D>x\}=c/q=0.4$, so we need the smallest $x$ with $F(x)\ge 0.6$. The cumulative distribution is $F(80)=0.3$ and $F(100)=0.8$, so $x^*=100$ and $RP=4(100)+10(0.2\times 40)=480$.

**Value metrics.**

- Wait-and-see: reserve exactly $d$ in each scenario, so $WS=4\times E[D]=4\times 102=408$, giving $EVPI=480-408=72$.
- Mean-value design: $x=E[D]=102$, with expected cost $408+10(0.2\times 38)=484$, giving $VSS=484-480=4$.

**Robust solution (box set $[80,140]$).** Worst-case cost is $4x+10(140-x)^+$, minimized at $x=140$ with cost 560. The expected-cost penalty relative to the stochastic design is $560-480=80$ (the price of robustness).

**Minimax regret solution.** Regret at $d=80$ is $4x-320$ and at $d=140$ is $840-6x$. Equating them gives $x=116$ with maximum regret 144.

Comparison of candidate reservations:

| $x$ | Expected cost | Worst-case cost | Maximum regret |
| --- | --- | --- | --- |
| 80 | 540.0 | 920.0 | 360.0 |
| 100 | 480.0 | 800.0 | 240.0 |
| 116 | 512.0 | 704.0 | 144.0 |
| 120 | 520.0 | 680.0 | 160.0 |
| 140 | 560.0 | 560.0 | 240.0 |

Verification script:

```python
import numpy as np

d = np.array([80, 100, 140])
p = np.array([0.3, 0.5, 0.2])
c, q = 4.0, 10.0

def cost(x):
    return c * x + q * np.maximum(d - x, 0)

print(f"{'x':>5} {'expected':>10} {'worst':>10} {'max_regret':>10}")
for x in [80, 100, 116, 120, 140]:
    cx = cost(x)
    print(f"{x:>5} {p @ cx:>10.1f} {cx.max():>10.1f} {(cx - c * d).max():>10.1f}")

rp = min(p @ cost(x) for x in d)        # optimum lies at a demand breakpoint
ws = p @ (c * d)                        # perfect foresight
eev = p @ cost(p @ d)                   # design from mean demand
print(f"RP={rp:.1f} WS={ws:.1f} EEV={eev:.1f} EVPI={rp - ws:.1f} VSS={eev - rp:.1f}")
```

**Output**

```text
    x   expected      worst max_regret
   80      540.0      920.0      360.0
  100      480.0      800.0      240.0
  116      512.0      704.0      144.0
  120      520.0      680.0      160.0
  140      560.0      560.0      240.0
RP=480.0 WS=408.0 EEV=484.0 EVPI=72.0 VSS=4.0
```

The three criteria select three different designs (100, 140, and 116), which illustrates that the choice of criterion is a managerial decision about risk appetite, not a purely mathematical one.

### Implementation of Network Design in Python

The script below implements a two-stage SAA model with correlated regional disruption, a robust "up to $\Gamma$ facility failures" model built by enumerating failure sets, and an out-of-sample evaluator. It uses PuLP with the bundled CBC solver. Solver behavior, runtime, and exact solutions can vary by solver, version, and random seed.

```python
import itertools
import random
import pulp

random.seed(11)

facilities = ["F1", "F2", "F3", "F4"]
customers = ["C1", "C2", "C3", "C4", "C5"]
fixed_cost = {"F1": 900, "F2": 800, "F3": 750, "F4": 700}
capacity = {"F1": 150, "F2": 140, "F3": 130, "F4": 120}
nominal_demand = {"C1": 40, "C2": 55, "C3": 35, "C4": 50, "C5": 45}
unit_ship = {
    (j, i): 1 + abs(a - b)
    for a, j in enumerate(facilities)
    for b, i in enumerate(customers)
}
penalty = 25.0  # cost per unit of unmet demand


def sample_scenario():
    """Correlated disruption: a regional shock hits F1 and F2 together."""
    regional_shock = random.random() < 0.08
    avail = {}
    for j in facilities:
        hit = (regional_shock and j in ("F1", "F2")) or (random.random() < 0.05)
        avail[j] = 0.0 if hit else 1.0
    demand = {i: nominal_demand[i] * random.lognormvariate(0.0, 0.2) for i in customers}
    return demand, avail


def solve_saa(scenarios):
    n = len(scenarios)
    m = pulp.LpProblem("SAA_Network_Design", pulp.LpMinimize)
    y = pulp.LpVariable.dicts("open", facilities, cat="Binary")
    x = pulp.LpVariable.dicts("flow", (range(n), facilities, customers), lowBound=0)
    u = pulp.LpVariable.dicts("unmet", (range(n), customers), lowBound=0)

    m += pulp.lpSum(fixed_cost[j] * y[j] for j in facilities) + pulp.lpSum(
        (1.0 / n)
        * (
            pulp.lpSum(unit_ship[j, i] * x[s][j][i] for j in facilities for i in customers)
            + pulp.lpSum(penalty * u[s][i] for i in customers)
        )
        for s in range(n)
    )
    for s, (demand, avail) in enumerate(scenarios):
        for i in customers:
            m += pulp.lpSum(x[s][j][i] for j in facilities) + u[s][i] == demand[i]
        for j in facilities:
            m += pulp.lpSum(x[s][j][i] for i in customers) <= capacity[j] * avail[j] * y[j]
    m.solve(pulp.PULP_CBC_CMD(msg=False))
    design = {j for j in facilities if y[j].value() > 0.5}
    return design, pulp.value(m.objective)


def solve_robust(gamma, uplift=1.15):
    """Design that minimizes fixed cost + worst operating cost over all
    failure sets with at most `gamma` simultaneous facility failures."""
    failure_sets = [
        set(c) for r in range(gamma + 1) for c in itertools.combinations(facilities, r)
    ]
    m = pulp.LpProblem("Robust_Network_Design", pulp.LpMinimize)
    y = pulp.LpVariable.dicts("open", facilities, cat="Binary")
    z = pulp.LpVariable("worst_operating_cost", lowBound=0)
    ks = range(len(failure_sets))
    x = pulp.LpVariable.dicts("flow", (ks, facilities, customers), lowBound=0)
    u = pulp.LpVariable.dicts("unmet", (ks, customers), lowBound=0)

    m += pulp.lpSum(fixed_cost[j] * y[j] for j in facilities) + z
    for k, failed in enumerate(failure_sets):
        m += z >= (
            pulp.lpSum(unit_ship[j, i] * x[k][j][i] for j in facilities for i in customers)
            + pulp.lpSum(penalty * u[k][i] for i in customers)
        )
        for i in customers:
            m += pulp.lpSum(x[k][j][i] for j in facilities) + u[k][i] == uplift * nominal_demand[i]
        for j in facilities:
            avail = 0.0 if j in failed else 1.0
            m += pulp.lpSum(x[k][j][i] for i in customers) <= capacity[j] * avail * y[j]
    m.solve(pulp.PULP_CBC_CMD(msg=False))
    return {j for j in facilities if y[j].value() > 0.5}, pulp.value(m.objective)


def recourse_cost(open_set, demand, avail):
    m = pulp.LpProblem("Recourse", pulp.LpMinimize)
    x = pulp.LpVariable.dicts("x", (facilities, customers), lowBound=0)
    u = pulp.LpVariable.dicts("u", customers, lowBound=0)
    m += pulp.lpSum(unit_ship[j, i] * x[j][i] for j in facilities for i in customers) + pulp.lpSum(
        penalty * u[i] for i in customers
    )
    for i in customers:
        m += pulp.lpSum(x[j][i] for j in facilities) + u[i] == demand[i]
    for j in facilities:
        cap = capacity[j] * avail[j] if j in open_set else 0.0
        m += pulp.lpSum(x[j][i] for i in customers) <= cap
    m.solve(pulp.PULP_CBC_CMD(msg=False))
    return pulp.value(m.objective)


def evaluate(open_set, test_scenarios, alpha=0.9):
    fixed = sum(fixed_cost[j] for j in open_set)
    totals = sorted(fixed + recourse_cost(open_set, d, a) for d, a in test_scenarios)
    mean = sum(totals) / len(totals)
    tail = totals[int(alpha * len(totals)):]
    return mean, sum(tail) / len(tail)  # expected cost, empirical CVaR


train = [sample_scenario() for _ in range(60)]
test = [sample_scenario() for _ in range(300)]

saa_design, saa_obj = solve_saa(train)
rob_design, rob_obj = solve_robust(gamma=1)

for name, design in [("SAA", saa_design), ("Robust (gamma=1)", rob_design)]:
    mean, cvar = evaluate(design, test)
    print(name, sorted(design), f"out-of-sample mean={mean:.1f} CVaR90={cvar:.1f}")
```

Points to note when adapting this code:

- The robust model here treats demand as a fixed uplift over nominal and uncertainty only in facility failures. Adding budgeted demand uncertainty requires the dualization shown earlier or CCG.
- The out-of-sample evaluator solves one small LP per scenario with the first-stage design fixed. This is the correct way to compare designs from different methods on equal terms.
- For larger instances, the extensive form grows with the number of scenarios, and Benders decomposition or a commercial solver is usually required.

### Implementation Workflow and Validation

1. **Define decisions and timing.** Separate first-stage design decisions (irreversible or slow) from second-stage recourse (reroute, expedite, spot-buy, shortage).
2. **Characterize uncertainty.** Identify which parameters are uncertain, whether data supports probability estimates, and which dependencies exist across tiers.
3. **Choose the paradigm.** Use the decision flow shown earlier; frequently, a hybrid (stochastic for operational variability plus a discrete robust set for disruptions) fits best.
4. **Generate scenarios or sets.** Build correlated scenarios, reduce them, or define budgets and failure sets with stakeholders.
5. **Solve and decompose.** Start with the extensive form on a small instance to verify correctness, then scale with decomposition.
6. **Validate out-of-sample.** Evaluate every candidate design on independent test scenarios, not the training scenarios.
7. **Report decision-relevant metrics.** Expected cost, CVaR, worst-case cost, regret, service level, VSS, EVPI, and the price of robustness.
8. **Run sensitivity analysis.** Vary scenario probabilities, $\Gamma$, ambiguity radius, shortage penalty, and disruption duration, and look for designs that are stable across assumptions.
9. **Operationalize.** Re-solve on a rolling basis as new information arrives, and track realized performance against model predictions.

### Common Pitfalls

- **Penalty miscalibration:** the unmet-demand penalty $\pi$ implicitly sets the risk-versus-cost tradeoff. A penalty set too low makes the model accept stockouts as cheap, and one set too high makes it over-invest in redundancy.
- **Overfitting to sampled scenarios:** a design optimized on a small scenario set can fail on unseen ones. Always test out-of-sample.
- **Assuming independence:** independent failure probabilities understate tail risk when suppliers share sub-tier dependencies.
- **Over-conservative sets:** a box set that assumes every parameter is worst-case simultaneously often yields designs no one would fund. Use budgets or correlated sets.
- **Ignoring recourse realism:** second-stage flexibility (rerouting, expediting) that is not actually available in practice makes the design look better than it is. Capture real constraints such as lead times to activate backup suppliers and minimum order quantities.
- **Treating the model output as a guarantee:** results are conditional on the scenarios, sets, and costs assumed. Present them as decision support, not predictions.

**Key Points**

- Stochastic programming optimizes expected (and optionally tail-risk-adjusted) cost over probabilistic scenarios; robust optimization optimizes worst-case or regret over uncertainty sets; DRO hedges against the worst distribution in an ambiguity set.
- Two-stage structures separate irreversible design decisions from adaptive operational recourse, and this separation is what makes network design under uncertainty tractable.
- EVPI and VSS quantify the value of information and of modeling uncertainty; the price of robustness quantifies the cost of protection.
- In tiered supply chains, correlated failures, shared sub-tier suppliers, and bill-of-materials dependencies are central to scenario construction and often matter more than the choice of solver.
- Out-of-sample validation, sensitivity analysis, and explicit reporting of risk metrics are essential parts of any credible application.

**Conclusion**

Robust and stochastic optimization turn network design from a single-forecast exercise into a deliberate treatment of risk. Stochastic models fit well when probabilities can be estimated and expected performance matters, robust models fit when ranges are known but probabilities are not, and distributionally robust models bridge the two. The capacity reservation case shows that the same problem yields different designs under expected-cost, worst-case, and regret criteria, so the modeling choice is ultimately a statement about organizational risk tolerance. Applied to tiered structures, the most valuable step is usually representing correlated, multi-tier failure realistically, and then validating the resulting design against scenarios it was not trained on.

**Related Topics**

- Benders decomposition and the L-shaped method for large-scale scenario models
- Scenario tree construction, scenario reduction, and stability analysis
- Chance-constrained programming and service-level optimization
- Stochastic dual dynamic programming for multi-stage capacity planning
- Wasserstein distributionally robust optimization and ambiguity radius calibration
- Multi-echelon inventory optimization under uncertainty
- Supply chain resilience metrics (time-to-survive, time-to-recover, risk exposure index)
- Multi-tier visibility, supplier mapping, and network dependency graphs
- Dual sourcing and supplier diversification models
- Digital twins and simulation-optimization for network stress testing