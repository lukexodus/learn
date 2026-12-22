## Scenario Planning and Sensitivity Analysis


### Introduction and Scope

Supply chain network design commits capital, contracts, and organizational attention for years, yet the inputs that drive the "optimal" design (demand, cost, lead time, tariffs, supplier reliability) are forecasts. Two complementary disciplines address this gap:

- **Scenario planning** constructs a small set of internally consistent, plausible futures and tests candidate network designs against each one. It answers: *"Which design performs acceptably across the futures we can imagine?"*
- **Sensitivity analysis** measures how the output of a model (optimal cost, chosen design, service level) changes when inputs change. It answers: *"Which assumptions actually matter, and how wrong can they be before the decision flips?"*

Used together, they convert a single-point network design into a defensible decision with known failure modes. They are also practical entry points to risk-aware design: they require far less data and mathematical machinery than full stochastic or robust optimization, and they produce outputs (named futures, tornado charts, break-even thresholds) that executives can interpret directly.

**Key Points**

- Scenarios are **narratives with numbers**: each is a coherent combination of parameter values, not a random draw.
- Sensitivity analysis is **quantitative and local or global**: it ranks inputs by influence on outputs.
- Both operate on the same underlying **network design model** (typically a capacitated facility location or multi-echelon flow MILP), re-solved or re-evaluated under varied inputs.
- In tiered networks, parameters are correlated across tiers, so scenarios must change multiple inputs together rather than one at a time.

### Foundations: The Network Model as a Function

Treat the design model as a function that maps parameters $\theta$ to a decision and an objective. Let $y$ be the strategic design (open/closed sites, supplier qualification, capacity reservations) and $x$ the operational flows:

$$z^*(\theta)=\min_{y\in Y,\;x\in X(y,\theta)} \; f(\theta)^\top y + c(\theta)^\top x$$

where $\theta$ collects the uncertain parameters, such as demand $d$, unit transport costs $c$, capacities $K$, tariff rates, and supplier availability. Three related quantities are used throughout:

- **Optimal value function** $z^*(\theta)$: the best achievable cost for a given parameter vector.
- **Optimal design** $y^*(\theta)$: the argmin design, which may change discontinuously as $\theta$ changes (a site opens or closes).
- **Design evaluation** $z(y,\theta)$: the cost of a *fixed* design $y$ when parameters turn out to be $\theta$, with flows re-optimized. This is the quantity used to stress-test a candidate design.

The distinction between $z^*(\theta)$ (re-optimize the design for each future) and $z(y,\theta)$ (hold the design fixed) is the central idea of scenario-based design evaluation, because real networks cannot be rebuilt every time conditions change.

### Scenario Planning

#### What a Scenario Is and Is Not

| Property | Scenario | Forecast | Random sample |
| --- | --- | --- | --- |
| Purpose | Explore distinct plausible futures | Predict the most likely future | Approximate a distribution |
| Construction | Narrative-driven, internally consistent | Statistical or judgmental point estimate | Drawn from a fitted distribution |
| Number | Typically 3 to 8 | One (plus interval) | Hundreds or thousands |
| Probabilities | Often none assigned | Implicit | Required |
| Output use | Stress test and compare designs | Baseline plan | Expected-value optimization |

A scenario is not a prediction and not an extreme worst case. It is a coherent story that is plausible enough to take seriously and different enough from the others to change the decision.

#### Scenario Planning Process

1. **Define the decision and horizon.** For example, "Select a distribution footprint for 2027 to 2035."
2. **Identify driving forces.** Demand growth, trade policy, energy and freight cost, labor availability, climate and disruption frequency, technology (automation, nearshoring economics), regulation.
3. **Rank forces by impact and uncertainty.** Forces with high impact and high uncertainty become the *scenario axes*. Forces with high impact but low uncertainty (for example, demographic trends) become shared assumptions across all scenarios.
4. **Build the scenario matrix.** Two axes give four quadrants; each quadrant is developed into a narrative.
5. **Translate narratives to parameters.** Convert each story into model inputs: demand by region, lane costs, tariff schedules, capacity availability, disruption events.
6. **Evaluate candidate designs.** Run each candidate network against each scenario.
7. **Assess robustness and identify signposts.** Choose designs that perform acceptably across scenarios and define leading indicators that reveal which scenario is unfolding.

#### The 2x2 Scenario Matrix

A common construction uses two critical uncertainties as axes. Example axes for a manufacturer with a tiered electronics supply chain: **trade regime** (open vs. fragmented) and **demand pattern** (steady vs. volatile).

```mermaid
quadrantChart
    title Scenario axes for network design
    x-axis "Open trade" --> "Fragmented trade"
    y-axis "Steady demand" --> "Volatile demand"
    quadrant-1 "Fortress regions"
    quadrant-2 "Turbulent globalization"
    quadrant-3 "Stable globalization"
    quadrant-4 "Regional blocs, steady"
```

| Scenario | Narrative | Key parameter shifts |
| --- | --- | --- |
| **A. Stable globalization** | Open trade, predictable demand | Low tariffs, stable ocean freight, demand near forecast |
| **B. Turbulent globalization** | Open trade, volatile demand | Low tariffs, demand multiplier variance high, frequent expediting |
| **C. Regional blocs** | Fragmented trade, steady demand | Cross-bloc tariffs high, intra-bloc lanes cheaper, longer cross-bloc lead times |
| **D. Fortress regions** | Fragmented trade, volatile demand | High tariffs, volatile demand, localized sourcing mandatory |

#### Translating Narratives to Parameters

Each scenario defines a full parameter vector $\theta^s$. Cross-tier coherence is essential: a "regional blocs" scenario should simultaneously raise cross-border Tier-1 landed costs, restrict Tier-2 sourcing options, and lengthen lead times, not merely change one cost line.

**Example** (illustrative values, not benchmarks)

| Parameter | A: Stable | B: Turbulent | C: Blocs | D: Fortress |
| --- | --- | --- | --- | --- |
| Demand multiplier (Asia / Europe / N. America) | 1.00 / 1.00 / 1.00 | 1.10 / 0.85 / 1.20 | 1.05 / 0.95 / 1.00 | 0.90 / 0.80 / 1.15 |
| Cross-region tariff (% of landed cost) | 2 | 3 | 18 | 25 |
| Ocean freight multiplier | 1.00 | 1.40 | 1.15 | 1.60 |
| Cross-region lead time (days) | 30 | 40 | 45 | 55 |
| Tier-2 single-region sourcing share | 20% | 20% | 55% | 80% |

#### Evaluating Designs Against Scenarios: The Payoff Matrix

Define candidate designs $y_1,\dots,y_m$ (for example, "centralized hub", "two regional hubs", "three regional hubs plus nearshore"). Evaluate every design under every scenario by fixing $y_k$ and re-optimizing flows:

$$z_{ks}=z(y_k,\theta^s)$$

The resulting matrix supports several decision criteria. Let $z_s^*=z^*(\theta^s)$ be the best cost achievable if scenario $s$ were known with certainty.

| Criterion | Formula | Interpretation |
| --- | --- | --- |
| Expected cost (if probabilities $p_s$ assigned) | $\sum_s p_s\, z_{ks}$ | Average performance |
| Worst case (minimax) | $\max_s z_{ks}$ | Protects against the worst scenario |
| Minimax regret | $\max_s\,(z_{ks}-z_s^*)$ | Limits how much worse than hindsight-optimal |
| Satisficing | $\#\{s: z_{ks}\le \tau\}$ | Count of scenarios meeting a cost threshold $\tau$ |

**Example**

Illustrative total annual cost (in millions, produced by re-optimizing flows for each fixed design):

| Design | A | B | C | D | Expected (equal $p$) | Worst case | Max regret |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Centralized hub | 100 | 128 | 150 | 190 | 142.0 | 190 | 40 |
| Two regional hubs | 108 | 124 | 128 | 165 | 131.3 | 165 | 15 |
| Three hubs + nearshore | 118 | 130 | 126 | 150 | 131.0 | 150 | 18 |
| Hindsight best $z_s^*$ | 100 | 124 | 126 | 150 |  |  |  |

Maximum regret for "Two regional hubs" is $\max(8,0,2,15)=15$, and for "Three hubs + nearshore" it is $\max(18,6,0,0)=18$. The centralized hub is cheapest in the scenario it was built for (A) but has the worst downside (190 in D). The two regional hubs minimize regret, the three-hub design minimizes worst case, and expected cost is nearly tied between them. Which one is "best" depends on risk appetite, which is exactly the managerial question the matrix is meant to expose.

#### Disruption Scenarios in Tiered Structures

Strategic scenarios (trade, demand) should be supplemented with **disruption scenarios** targeting structural vulnerabilities in the tiered network:

- **Node loss:** a single Tier-1 plant, Tier-2 supplier, or port is unavailable for a duration $T$.
- **Regional event:** all nodes in a geography fail simultaneously (earthquake, flood, conflict, export ban).
- **Hidden dependency:** a Tier-3 supplier shared by otherwise independent Tier-1 suppliers fails, disabling several apparently diversified paths at once.
- **Lane/chokepoint loss:** a canal, strait, or border crossing is closed, forcing rerouting at higher cost and longer lead time.

For each, the model records the unmet demand (or shortage cost), expediting and rerouting cost, and recovery trajectory. Two durations are central: **time-to-recover (TTR)**, how long the affected node takes to return to normal output, and **time-to-survive (TTS)**, how long the rest of the network can meet demand through inventory, backup sources, and rerouting. Loss occurs when TTR exceeds TTS, so design levers (buffer stock, dual sourcing, pre-qualified alternates) are evaluated by how much they extend TTS.

#### Scenario Planning Versus Stochastic Programming

| Aspect | Scenario planning | Stochastic programming |
| --- | --- | --- |
| Scenario count | Few, hand-crafted | Many, sampled or reduced |
| Probabilities | Optional, judgmental | Required |
| Role of the optimizer | Evaluates fixed candidate designs (or solves per-scenario) | Chooses a single design hedged across all scenarios |
| Transparency | High: stakeholders understand each story | Lower: design emerges from large model |
| Best for | Strategic, data-poor, stakeholder-driven decisions | Data-rich, quantifiable variability |

They are complementary: stakeholder-built scenarios can be fed into a stochastic or robust model as its scenario set, combining narrative credibility with formal hedging.

### Sensitivity Analysis

#### Purpose

Sensitivity analysis quantifies how model outputs respond to input changes. In network design it answers three practical questions:

1. **Which inputs drive cost and design choice?** (prioritize data-collection effort)
2. **How far can an input move before the optimal design changes?** (break-even thresholds)
3. **How stable is the recommendation?** (confidence in the decision)

#### Local (One-at-a-Time) Sensitivity

Vary one parameter at a time around the baseline $\theta_0$ while holding the others fixed.

**Elasticity** of the optimal cost with respect to parameter $\theta_i$ is the percentage change in cost per percentage change in the parameter:

$$E_i=\frac{\partial z^*}{\partial \theta_i}\cdot\frac{\theta_{i}}{z^*}\approx\frac{\Delta z^*/z^*}{\Delta\theta_i/\theta_i}$$

An elasticity of $0.4$ means a 10% increase in the parameter raises optimal cost by roughly 4%.

A **tornado chart** ranks parameters by the swing in the output when each is moved across its plausible range (low to high), with the widest bars at the top. It is the standard communication device for local sensitivity.

**Example**

Baseline cost of 120 (millions). Each parameter is varied across a plausible range with others fixed:

| Parameter | Low case | High case | Cost at low | Cost at high | Swing |
| --- | --- | --- | --- | --- | --- |
| Ocean freight rate | -20% | +40% | 116 | 131 | 15 |
| Cross-region tariff | 2% | 25% | 119 | 134 | 15 |
| Demand level | -10% | +15% | 112 | 130 | 18 |
| Facility fixed cost | -15% | +15% | 117 | 123 | 6 |
| Labor cost | -10% | +10% | 118 | 122 | 4 |

Reading: demand level, freight, and tariff dominate; fixed and labor cost matter little within these ranges. Data-collection and negotiation effort should be directed accordingly.

#### Break-Even (Threshold) Analysis

Local sensitivity on the *cost* misses the more decision-relevant event: the **design flips**. A break-even value $\theta_i^\dagger$ is the parameter value at which two designs have equal cost:

$$z(y_A,\theta_i^\dagger)=z(y_B,\theta_i^\dagger)$$

If the baseline parameter is far from $\theta_i^\dagger$ relative to its forecast uncertainty, the decision is robust to that parameter. If it is near, the decision is fragile.

**Example**

Compare a "single hub" design A against a "regional hubs" design B as the cross-region tariff rate $t$ varies. Suppose, from the model, cost is approximately linear in $t$ over the range:

$$z(y_A,t)=100+3.0\,t \qquad z(y_B,t)=112+1.2\,t$$

Setting equal: $100+3.0\,t^\dagger=112+1.2\,t^\dagger \Rightarrow 1.8\,t^\dagger=12 \Rightarrow t^\dagger\approx 6.7\%$.

Below about 6.7% tariff, the single hub is cheaper, and above it the regional design wins. If the realistic forecast range is 2% to 5%, the single hub is robustly preferred. If trade policy could push tariffs to 15% or more, the decision hinges on the policy outlook, and the question becomes whether to buy insurance (the regional design) or to monitor and wait. Linearity here is an assumption for illustration; real cost curves are piecewise linear in $t$ and can change slope when flows reroute.

#### LP Duality-Based Sensitivity

When the operational flow problem is a linear program with fixed design, the solver provides sensitivity information directly:

- **Shadow prices (dual values)** of capacity constraints give the marginal value of one extra unit of capacity at a node or lane. A large dual on a plant capacity constraint signals a bottleneck worth debottlenecking.
- **Reduced costs** of non-basic flow variables show how much a currently unused lane's cost must fall before it enters the optimal solution.
- **Allowable ranges** (RHS ranging and objective ranging) report how far a right-hand side (for example, demand) or an objective coefficient (for example, unit shipping cost) can change before the *current basis* is no longer optimal.

These quantities are valid only within the range where the optimal basis stays the same, and they apply to the LP with the design fixed. They say nothing about when binary design variables would change, which requires re-solving the MILP (or break-even analysis).

#### Global Sensitivity Analysis

Local methods vary one input at a time and miss interactions (for example, high tariffs *and* high freight together). **Global sensitivity analysis** varies all inputs simultaneously across their ranges.

Typical workflow:

1. Assign each uncertain input a distribution or range.
2. Draw a space-filling sample (Latin hypercube sampling or Sobol sequences).
3. Evaluate the model (re-solve or evaluate a fixed design) for each sample.
4. Estimate each input's contribution to output variance.

**Variance-based (Sobol) indices** decompose output variance. The first-order index measures the share of variance explained by input $i$ alone, and the total-effect index includes all interactions involving $i$:

$$S_i=\frac{\operatorname{Var}\big(\mathbb E[Z\mid\theta_i]\big)}{\operatorname{Var}(Z)} \qquad\qquad S_{T_i}=1-\frac{\operatorname{Var}\big(\mathbb E[Z\mid\theta_{\sim i}]\big)}{\operatorname{Var}(Z)}$$

A large gap between $S_{T_i}$ and $S_i$ indicates that input $i$ matters mainly through interactions. Cheaper screening alternatives include the **Morris method** (elementary effects) for models with many inputs, and **regression-based measures** such as standardized regression coefficients or rank correlation on the Monte Carlo sample.

**Design-flip frequency** is a decision-focused global metric: the fraction of sampled futures in which a given design is optimal (or within a tolerance of optimal). It directly measures how robust a recommendation is.

#### Sensitivity of the Design Versus the Cost

Two outputs should be tracked separately:

| Output | Meaning | Typical behavior |
| --- | --- | --- |
| Optimal cost $z^*(\theta)$ | Value of the objective | Smooth, piecewise linear/concave in many parameters |
| Optimal design $y^*(\theta)$ | Which sites/suppliers are selected | Piecewise constant with abrupt jumps |

A decision can be insensitive in cost terms (flat objective near the optimum, many near-optimal designs) while highly sensitive in design terms (different designs are nearly tied). In that case, the practical recommendation is to choose among the near-tied designs using secondary criteria such as flexibility, risk, strategic fit, or implementation effort. This is sometimes called the **flat-optimum** property.

#### Multi-Parameter and Two-Way Analysis

Two-way analysis varies a pair of parameters on a grid and records which design is best in each cell, producing a **decision map**.

**Example**

Optimal design as a function of tariff rate (columns) and ocean freight multiplier (rows), from a grid of re-solved models (illustrative):

| Freight multiplier \ Tariff | 2% | 8% | 15% | 25% |
| --- | --- | --- | --- | --- |
| 0.8 | Hub | Hub | Regional | Regional |
| 1.0 | Hub | Regional | Regional | Regional |
| 1.3 | Regional | Regional | Regional | Nearshore |
| 1.6 | Regional | Regional | Nearshore | Nearshore |

The diagonal frontier shows that tariffs and freight substitute for each other as drivers of regionalization. A tariff level that is harmless under cheap freight can flip the decision when freight is expensive.

### Combining Scenario Planning and Sensitivity Analysis

```mermaid
flowchart TD
    A["Define decision, horizon, candidate designs"] --> B["Identify driving forces and uncertainties"]
    B --> C["Build scenarios: narratives mapped to parameter sets"]
    C --> D["Evaluate each fixed design under each scenario"]
    D --> E["Payoff matrix: expected, worst case, regret"]
    E --> F["Sensitivity analysis on leading designs"]
    F --> G["Tornado, break-even, global indices, decision map"]
    G --> H{"Decision stable across scenarios and inputs?"}
    H -->|"Yes"| I["Commit; define signposts and review triggers"]
    H -->|"No"| J["Add flexibility options or stage the decision"]
    J --> C
    I --> K["Monitor leading indicators; re-run periodically"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" role="img">
<title>Tornado Chart of Cost Sensitivity (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Tornado Chart of Cost Sensitivity (svg_diagram)</text>
<text x="380" y="46" text-anchor="middle" font-size="12" fill="currentColor">Baseline total cost = 120 (millions); bars show cost at low and high parameter values</text>
<line x1="400" y1="60" x2="400" y2="260" stroke="currentColor" stroke-width="2" />
<text x="400" y="278" text-anchor="middle" font-size="12" fill="currentColor">120 (baseline)</text>
<text x="40" y="95" font-size="13" fill="currentColor">Demand level</text>
<rect x="328" y="80" width="72" height="22" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="400" y="80" width="120" height="22" fill="currentColor" fill-opacity="0.35" stroke="currentColor" stroke-width="2" />
<text x="322" y="96" text-anchor="end" font-size="11" fill="currentColor">112</text>
<text x="526" y="96" font-size="11" fill="currentColor">130</text>
<text x="40" y="135" font-size="13" fill="currentColor">Cross-region tariff</text>
<rect x="376" y="120" width="24" height="22" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="400" y="120" width="93" height="22" fill="currentColor" fill-opacity="0.35" stroke="currentColor" stroke-width="2" />
<text x="370" y="136" text-anchor="end" font-size="11" fill="currentColor">119</text>
<text x="499" y="136" font-size="11" fill="currentColor">134</text>
<text x="40" y="175" font-size="13" fill="currentColor">Ocean freight rate</text>
<rect x="352" y="160" width="48" height="22" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="400" y="160" width="72" height="22" fill="currentColor" fill-opacity="0.35" stroke="currentColor" stroke-width="2" />
<text x="346" y="176" text-anchor="end" font-size="11" fill="currentColor">116</text>
<text x="478" y="176" font-size="11" fill="currentColor">131</text>
<text x="40" y="215" font-size="13" fill="currentColor">Facility fixed cost</text>
<rect x="376" y="200" width="24" height="22" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="400" y="200" width="24" height="22" fill="currentColor" fill-opacity="0.35" stroke="currentColor" stroke-width="2" />
<text x="370" y="216" text-anchor="end" font-size="11" fill="currentColor">117</text>
<text x="430" y="216" font-size="11" fill="currentColor">123</text>
<text x="40" y="250" font-size="13" fill="currentColor">Labor cost</text>
<rect x="388" y="238" width="12" height="18" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="400" y="238" width="12" height="18" fill="currentColor" fill-opacity="0.35" stroke="currentColor" stroke-width="2" />
<text x="382" y="251" text-anchor="end" font-size="11" fill="currentColor">118</text>
<text x="418" y="251" font-size="11" fill="currentColor">122</text>
</svg>

Interpretation of the combined workflow:

- Scenarios define **which futures to test**, built from narratives and expert input.
- Sensitivity analysis defines **how much each assumption matters** and **where decisions flip**.
- Scenario results identify designs that deserve deeper sensitivity study. Sensitivity results feed back by revealing which parameters should define the scenario axes, because the most influential uncertainties are the best candidates for axes.

### Implementation in Python

The script below builds a small three-tier flow model (suppliers to plants to customers) with PuLP, evaluates fixed candidate designs across hand-built scenarios, computes regret, runs one-at-a-time sensitivity, finds a tariff break-even by scanning, and estimates design-flip frequency with a Monte Carlo sample. Values are illustrative. Exact results can vary by solver, version, and platform.

```python
import random
import pulp

random.seed(7)

suppliers = ["S1", "S2"]
plants = ["P_asia", "P_eu", "P_na"]
markets = ["M_asia", "M_eu", "M_na"]
region = {"S1": "asia", "S2": "eu", "P_asia": "asia", "P_eu": "eu", "P_na": "na",
          "M_asia": "asia", "M_eu": "eu", "M_na": "na"}

plant_fixed = {"P_asia": 30.0, "P_eu": 34.0, "P_na": 36.0}
plant_cap = {"P_asia": 220.0, "P_eu": 200.0, "P_na": 200.0}
supplier_cap = {"S1": 400.0, "S2": 300.0}
base_demand = {"M_asia": 120.0, "M_eu": 100.0, "M_na": 110.0}
PENALTY = 60.0  # cost per unit of unmet demand


def landed(a, b, freight, tariff):
    """Unit cost between two nodes: 1.0 base within region; freight + tariff across regions."""
    if region[a] == region[b]:
        return 1.0
    return 1.0 + 2.0 * freight + 3.0 * tariff


def evaluate(open_plants, p):
    """Cost of a FIXED design under parameters p; flows are re-optimized (LP)."""
    m = pulp.LpProblem("flow", pulp.LpMinimize)
    sp = pulp.LpVariable.dicts("sp", (suppliers, plants), lowBound=0)
    pm = pulp.LpVariable.dicts("pm", (plants, markets), lowBound=0)
    un = pulp.LpVariable.dicts("un", markets, lowBound=0)
    m += (
        pulp.lpSum(landed(s, q, p["freight"], p["tariff"]) * sp[s][q] for s in suppliers for q in plants)
        + pulp.lpSum(landed(q, k, p["freight"], p["tariff"]) * pm[q][k] for q in plants for k in markets)
        + pulp.lpSum(PENALTY * un[k] for k in markets)
    )
    for k in markets:
        m += pulp.lpSum(pm[q][k] for q in plants) + un[k] == base_demand[k] * p["demand"][k]
    for q in plants:
        cap = plant_cap[q] if q in open_plants else 0.0
        m += pulp.lpSum(pm[q][k] for k in markets) <= cap
        m += pulp.lpSum(sp[s][q] for s in suppliers) == pulp.lpSum(pm[q][k] for k in markets)
    for s in suppliers:
        m += pulp.lpSum(sp[s][q] for q in plants) <= supplier_cap[s]
    m.solve(pulp.PULP_CBC_CMD(msg=False))
    return sum(plant_fixed[q] for q in open_plants) + pulp.value(m.objective)


designs = {
    "Hub (Asia only)": {"P_asia"},
    "Two regional": {"P_asia", "P_eu"},
    "Three regional": {"P_asia", "P_eu", "P_na"},
}

scenarios = {
    "A Stable": {"freight": 1.0, "tariff": 0.02, "demand": {"M_asia": 1.00, "M_eu": 1.00, "M_na": 1.00}},
    "B Turbulent": {"freight": 1.4, "tariff": 0.03, "demand": {"M_asia": 1.10, "M_eu": 0.85, "M_na": 1.20}},
    "C Blocs": {"freight": 1.15, "tariff": 0.18, "demand": {"M_asia": 1.05, "M_eu": 0.95, "M_na": 1.00}},
    "D Fortress": {"freight": 1.6, "tariff": 0.25, "demand": {"M_asia": 0.90, "M_eu": 0.80, "M_na": 1.15}},
}

# 1) Payoff matrix and regret
table = {d: {s: evaluate(o, p) for s, p in scenarios.items()} for d, o in designs.items()}
best = {s: min(table[d][s] for d in designs) for s in scenarios}
print(f"{'design':<18}" + "".join(f"{s:>13}" for s in scenarios) + f"{'worst':>9}{'max regret':>12}")
for d in designs:
    row = table[d]
    worst = max(row.values())
    regret = max(row[s] - best[s] for s in scenarios)
    print(f"{d:<18}" + "".join(f"{row[s]:>13.1f}" for s in scenarios) + f"{worst:>9.1f}{regret:>12.1f}")

# 2) One-at-a-time sensitivity on the best expected design (tornado data)
baseline = scenarios["A Stable"]
ranges = {
    "freight": (0.8, 1.4),
    "tariff": (0.02, 0.25),
    "demand_scale": (0.9, 1.15),
}


def with_param(p, name, value):
    q = {"freight": p["freight"], "tariff": p["tariff"], "demand": dict(p["demand"])}
    if name == "demand_scale":
        q["demand"] = {k: v * value for k, v in p["demand"].items()}
    else:
        q[name] = value
    return q


focus = designs["Two regional"]
base_cost = evaluate(focus, baseline)
print(f"\nBaseline cost (Two regional): {base_cost:.1f}")
for name, (lo, hi) in ranges.items():
    c_lo = evaluate(focus, with_param(baseline, name, lo))
    c_hi = evaluate(focus, with_param(baseline, name, hi))
    print(f"{name:<14} low={c_lo:7.1f} high={c_hi:7.1f} swing={abs(c_hi - c_lo):6.1f}")

# 3) Break-even tariff between two designs (scan)
prev = None
for i in range(0, 31):
    t = i / 100.0
    p = with_param(baseline, "tariff", t)
    diff = evaluate(designs["Hub (Asia only)"], p) - evaluate(designs["Two regional"], p)
    if prev is not None and prev <= 0 < diff:
        print(f"\nHub vs Two regional break-even tariff near {t:.2f}")
        break
    prev = diff

# 4) Global sensitivity: design-flip frequency with random draws
wins = {d: 0 for d in designs}
N = 100
for _ in range(N):
    p = {
        "freight": random.uniform(0.8, 1.6),
        "tariff": random.uniform(0.02, 0.25),
        "demand": {k: random.uniform(0.85, 1.2) for k in markets},
    }
    costs = {d: evaluate(o, p) for d, o in designs.items()}
    wins[min(costs, key=costs.get)] += 1
print("\nShare of sampled futures in which each design is cheapest:")
for d, w in wins.items():
    print(f"  {d:<18}{w / N:6.0%}")
```

Notes for adapting the script:

- `evaluate` holds the design fixed and re-solves flows, which is the correct way to compare designs across futures. To compute true hindsight-optimal values $z_s^*$ when the candidate list is not exhaustive, enumerate all binary design combinations or solve the full MILP for each scenario.
- The break-even scan reports only the first sign change of the cost difference, and finer grids give more precise thresholds.
- Replace uniform draws with calibrated distributions and correlations (for example, tariff and freight jointly) when data exists. Independent draws understate joint extremes.
- For global variance decomposition (Sobol indices), libraries such as SALib can be used with the same `evaluate` function.

### Quantifying Scenario Results

#### Regret and Robustness Metrics

Given a payoff matrix, the following metrics are standard:

$$R_{ks}=z_{ks}-z_s^* \qquad\qquad R_k^{\max}=\max_s R_{ks} \qquad\qquad R_k^{\text{avg}}=\sum_s p_s R_{ks}$$

A design with low maximum regret is a "no-regrets" candidate. If its expected cost is also near the best, it is typically the safe recommendation.

#### Option Value and Staged Commitment

Scenario analysis often reveals that the best action is not the cheapest design today but the one that **preserves future options**. Examples include leasing rather than buying a facility, signing capacity reservations with expansion clauses, pre-qualifying (but not yet ordering from) alternate suppliers, or designing a site with modular expansion. The value of flexibility can be estimated as:

$$\text{Option value}=\mathbb E\big[\text{cost without option}\big]-\mathbb E\big[\text{cost with option}\big]-\text{option premium}$$

A positive value justifies paying for flexibility. Scenario-tree and real-options models formalize this, and staged decisions (commit now to what is common across scenarios, defer what differs) are the core of multi-stage design.

#### Signposts and Triggers

For each scenario, define **leading indicators** that reveal which future is materializing, and **trigger thresholds** that activate pre-planned responses.

| Signpost | Indicates | Possible trigger action |
| --- | --- | --- |
| Tariff announcements or trade-agreement status | Move toward blocs/fortress scenarios | Activate nearshore supplier qualification |
| Freight index sustained above threshold | Turbulent or fortress scenario | Shift volume to regional lanes, increase buffer |
| Share of demand from a region above threshold | Demand pattern shift | Trigger regional capacity expansion |
| Supplier financial distress or sub-tier concentration alerts | Elevated disruption risk | Qualify alternate source, raise safety stock |

### Practical Guidance and Pitfalls

#### Scenario Design Guidance

- **Keep the count small.** Three to eight scenarios are cognitively manageable. More than that is better handled by sampling and stochastic methods.
- **Make scenarios distinct and decision-relevant.** If two scenarios lead to the same design choice, merge them. A scenario that never changes any decision adds no insight.
- **Maintain internal consistency.** Parameters within a scenario must be mutually plausible across tiers.
- **Include at least one uncomfortable scenario.** Avoid a set consisting of "base, slightly better, slightly worse."
- **Avoid assigning false-precision probabilities.** If probabilities are not credible, use regret or satisficing criteria rather than expected value.

#### Sensitivity Analysis Guidance

- **Use realistic ranges.** Ranges that are too narrow understate risk, and ranges that are arbitrary (for example, a uniform $\pm 10\%$ on every input) misrank parameters by uncertainty rather than by influence. Base ranges on historical volatility and expert judgment.
- **Test the design, not only the cost.** Track when the chosen design changes, not just how the objective moves.
- **Account for interactions.** Pair one-at-a-time results with at least a two-way or global analysis.
- **Interpret dual values carefully.** They are valid only inside the allowable range and only for the fixed design.
- **Check model structure sensitivity.** Results may depend more on modeling choices (service-level rule, shortage penalty, recourse realism) than on parameter values. Test alternative formulations where feasible.

#### Common Pitfalls

- **Scenario anchoring:** teams over-weight the base case, and the "optimistic" and "pessimistic" cases are then just symmetric perturbations.
- **Independent perturbation of correlated inputs:** varying freight and fuel cost independently, or Tier-1 and shared Tier-3 availability independently, understates joint risk.
- **Treating scenario results as forecasts:** scenarios bound the thinking, and they do not predict.
- **Ignoring implementation lag:** a design that wins on paper may be infeasible within the time window in which a scenario unfolds. Include build and qualification lead times.
- **Re-optimizing the design per scenario and calling it robust:** $z_s^*$ assumes perfect foresight. Real performance is $z(y,\theta^s)$ for the design actually committed.
- **Reporting results without caveats:** outcomes depend on assumed scenarios, parameter ranges, and cost structures, and they should be presented as decision support rather than guarantees.

### Reporting Outputs

A decision-ready report typically includes:

1. The decision, horizon, and candidate designs considered.
2. Scenario narratives with their parameter tables and the rationale for each.
3. The payoff matrix with expected, worst-case, and regret columns.
4. A tornado chart or equivalent ranking of influential inputs.
5. Break-even thresholds and decision maps for the top two or three drivers.
6. Design-flip frequencies or Sobol indices from global analysis.
7. The recommended design, the conditions under which it should be revisited, and the signposts and triggers to monitor.
8. Explicit statement of limitations and unmodeled factors.

**Key Points**

- Scenario planning evaluates fixed candidate designs against a handful of coherent, narrative-driven futures. The central object is the payoff matrix $z_{ks}=z(y_k,\theta^s)$ with expected, worst-case, and regret criteria.
- Sensitivity analysis ranks inputs by influence (tornado charts, elasticities, dual values, Sobol indices) and identifies break-even thresholds where the optimal design flips.
- Local methods are cheap but miss interactions. Global methods and two-way decision maps capture them at higher computational cost.
- Track the sensitivity of the **design** as well as the **cost**; near-tied designs call for secondary criteria such as flexibility and strategic fit.
- In tiered structures, scenarios must change correlated parameters across tiers together, and disruption scenarios should target hidden dependencies and chokepoints.
- Results are conditional on assumed scenarios and ranges; present them with explicit limitations, signposts, and review triggers.

**Conclusion**

Scenario planning and sensitivity analysis make network design decisions explicit about what they assume and how much those assumptions matter. Scenarios supply the breadth, forcing the organization to consider futures that differ structurally from the forecast. Sensitivity analysis supplies the depth, identifying the few inputs that genuinely drive cost and design choice and the thresholds at which the recommendation changes. Together they typically lead to one of three outcomes: a design that is robust across the futures considered, a staged or flexible design that preserves options where the futures diverge, or a clear set of signposts that tell the organization when to switch course. Because both techniques reuse the same optimization model, they can be layered onto an existing network design workflow with modest additional effort, and they provide a natural bridge to formal stochastic and robust optimization when the scenario set grows or probabilities become credible.

**Related Topics**

- Stochastic, robust, and distributionally robust network optimization
- Scenario tree construction, scenario reduction, and clustering
- Latin hypercube sampling, Sobol sequences, and variance-based sensitivity (SALib)
- Parametric linear programming and basis stability analysis
- Real options and staged capacity investment
- Supply chain stress testing and digital twin simulation
- Multi-tier visibility, supplier mapping, and hidden dependency analysis
- Resilience metrics: time-to-survive, time-to-recover, risk exposure index
- Total landed cost and tariff scenario modeling
- Decision-making under deep uncertainty (robust decision making, adaptive pathways)