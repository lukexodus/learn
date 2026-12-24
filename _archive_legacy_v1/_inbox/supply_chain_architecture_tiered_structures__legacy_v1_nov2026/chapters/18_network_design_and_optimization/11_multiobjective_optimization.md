## Multiobjective Optimization


### Introduction and Scope

Supply chain network design rarely has a single goal. A tiered network (Tier-3 raw material sources, Tier-2 component suppliers, Tier-1 assembly plants, distribution centers, customers) is judged simultaneously on cost, service level, resilience to disruption, carbon emissions, and sometimes social or regulatory criteria. These goals conflict: the cheapest network concentrates activity in a few low-cost locations, which raises disruption exposure and lengthens delivery times, while the most resilient and responsive network carries redundant capacity and inventory that cost more.

**Multiobjective optimization (MOO)** treats these goals explicitly as a vector of objectives rather than collapsing them into one number up front. Instead of a single optimal design, it produces a set of **efficient (Pareto-optimal) designs** that expose the tradeoffs, so decision-makers choose among them with full knowledge of what each improvement costs.

**Key Points**

- A multiobjective model has a vector objective $F(x)=(f_1(x),\dots,f_k(x))$ and no universal definition of "best"; optimality is replaced by **Pareto efficiency**.
- The output is a **Pareto frontier**, a curve (two objectives), surface (three), or higher-dimensional set of non-dominated designs.
- Methods differ in when preferences enter: before solving (scalarization), after solving (generate the frontier, then choose), or interactively.
- In tiered network design, MOO is typically layered on a capacitated facility location or multi-echelon flow MILP, with objectives such as total cost, service coverage, risk exposure, and emissions.

### Problem Formulation

A general multiobjective network design problem is

$$\min_{x\in\mathcal X}\; F(x)=\big(f_1(x),\,f_2(x),\,\dots,\,f_k(x)\big)$$

where $\mathcal X$ is the feasible set defined by the network constraints (demand satisfaction, capacity, flow conservation, binary open/closed variables). All objectives are written as minimizations; a maximization objective such as service coverage is converted by negation or by minimizing its complement.

#### Typical Objectives in Tiered Network Design

| Objective | Typical expression | Direction |
| --- | --- | --- |
| Total landed cost | Fixed + transport + handling + inventory + duties | Minimize |
| Service | Demand-weighted average delivery time, or unmet demand | Minimize |
| Coverage | Share of demand within a target lead time | Maximize |
| Resilience / risk | Worst-case or expected unmet demand under disruption scenarios; CVaR of cost | Minimize |
| Emissions | Transport and facility CO2e | Minimize |
| Concentration | Maximum share of volume at any one site, region, or supplier | Minimize |
| Responsiveness | Longest end-to-end lead time across tiers | Minimize |

#### Example Base Model

Let $y_j\in\{0,1\}$ indicate that site $j$ is open, $x_{ij}\ge0$ the flow from site $j$ to customer $i$, $d_i$ demand, $K_j$ capacity, $F_j$ fixed cost, $c_{ij}$ unit cost, $t_{ij}$ delivery time, and $e_{ij}$ unit emissions. A three-objective model is

$$\min\;\; f_1=\sum_j F_j y_j+\sum_{i,j}c_{ij}x_{ij},\qquad f_2=\frac{1}{\sum_i d_i}\sum_{i,j}t_{ij}x_{ij},\qquad f_3=\sum_{i,j}e_{ij}x_{ij}+\sum_j E_j y_j$$

subject to

$$\sum_j x_{ij}=d_i\;\;\forall i,\qquad \sum_i x_{ij}\le K_j\,y_j\;\;\forall j,\qquad x_{ij}\ge 0,\;\; y_j\in\{0,1\}.$$

Here $E_j$ is the facility-level emissions of operating site $j$. Cost, average delivery time, and emissions pull in different directions: opening more sites raises $f_1$ and $f_3$ (through $E_j$) but lowers $f_2$.

### Pareto Optimality Concepts

#### Dominance and Efficiency

A solution $x^a$ **dominates** $x^b$ if it is no worse in every objective and strictly better in at least one:

$$f_m(x^a)\le f_m(x^b)\;\;\forall m,\qquad \exists\, m':\; f_{m'}(x^a)<f_{m'}(x^b)$$

A solution $x^*\in\mathcal X$ is **Pareto optimal (efficient)** if no feasible solution dominates it. Its image $F(x^*)$ is a **non-dominated point**. The set of all efficient solutions is the **Pareto set**, and the set of their images is the **Pareto frontier** (or Pareto front).

A solution is **weakly Pareto optimal** if no feasible solution is strictly better in all objectives simultaneously. Every Pareto-optimal solution is weakly Pareto optimal, but not the reverse, and some scalarization methods can return weakly efficient points unless constructed carefully.

#### Special Reference Points

| Point | Definition | Role |
| --- | --- | --- |
| **Ideal point** $z^{I}$ | $z^I_m=\min_{x\in\mathcal X} f_m(x)$ | Best achievable value of each objective alone; usually infeasible as a vector |
| **Nadir point** $z^{N}$ | Worst value of each objective over the Pareto set | Bounds the frontier; used for normalization |
| **Utopia point** | A point slightly better than the ideal point in each coordinate | Avoids degeneracy in distance-based methods |

The nadir point is easy to compute for two objectives (it comes from the two single-objective optima) but is difficult to compute exactly for three or more objectives. In practice it is often approximated, for example from a payoff table.

#### Payoff Table

A **payoff table** records the values of all objectives at the optimal solution of each single-objective problem. The diagonal gives the ideal point, and the column maxima give a (possibly over-optimistic or pessimistic) estimate of the nadir.

| Solution optimal for | $f_1$ (cost) | $f_2$ (delivery time) | $f_3$ (emissions) |
| --- | --- | --- | --- |
| Min cost | **100** | 3.4 | 62 |
| Min delivery time | 138 | **1.3** | 70 |
| Min emissions | 126 | 2.6 | **48** |

Reading: the ideal point is $(100,\,1.3,\,48)$ and the payoff-table estimate of the nadir is $(138,\,3.4,\,70)$ (values illustrative).

#### Convex Versus Nonconvex Frontiers and Supported Solutions

When the feasible objective set is convex (for example, a pure LP), every Pareto point can be found by minimizing a weighted sum of objectives. Network design models contain binary variables, so the feasible set in objective space is generally nonconvex. This produces:

- **Supported efficient solutions:** lie on the convex hull of the frontier and can be found by weighted sums.
- **Unsupported efficient solutions:** Pareto optimal but lying in "dents" of the frontier. No weighting finds them, and they require other methods such as the $\varepsilon$-constraint approach.

Unsupported points are common in facility location problems and are often attractive compromise designs, so relying only on weighted sums can miss them.

### Solution Approaches

```mermaid
flowchart TD
    A["Multiobjective network design problem"] --> B{"When are preferences known?"}
    B -->|"Before solving"| C["A priori methods: weighted sum, goal programming, lexicographic"]
    B -->|"After solving"| D["A posteriori methods: epsilon-constraint, NSGA-II, MILP frontier enumeration"]
    B -->|"During solving"| E["Interactive methods: reference-point, NIMBUS, trade-off dialogue"]
    C --> F["Single compromise design"]
    D --> G["Pareto frontier approximation"]
    E --> H["Progressively refined design"]
    G --> I["Decision-maker selection: knee point, MCDM ranking, TOPSIS"]
    F --> J["Sensitivity and scenario testing"]
    H --> J
    I --> J
```

#### A Priori Methods: Preferences First

**Weighted sum.** Collapse the objectives with nonnegative weights $w_m$ that sum to 1:

$$\min_{x\in\mathcal X}\;\sum_{m=1}^{k} w_m\,\tilde f_m(x)$$

where $\tilde f_m$ is a **normalized** objective, for example

$$\tilde f_m(x)=\frac{f_m(x)-z^I_m}{z^N_m-z^I_m}.$$

Normalization is essential. Without it, an objective measured in millions of dollars swamps one measured in days, and the weights lose their meaning. Advantages are simplicity and the ability to use any single-objective solver. Limitations are that it cannot find unsupported Pareto points, and that small changes in weights can cause large jumps in the solution.

**Goal programming.** The decision-maker sets targets $g_m$ for each objective, and the model minimizes deviations from those targets with deviation variables $s_m^+$ (overachievement) and $s_m^-$ (underachievement):

$$f_m(x)+s_m^- - s_m^+=g_m,\qquad \min\;\sum_m \big(\alpha_m s_m^- + \beta_m s_m^+\big)$$

For a minimization objective, only the overshoot $s_m^+$ (cost above target) is penalized. A weakness is that if the targets are all attainable, goal programming can return a solution that is not Pareto optimal, since it stops at meeting the goals rather than pushing beyond them.

**Lexicographic (hierarchical) optimization.** Rank objectives by priority. Optimize the first, then constrain it to its optimal value (or a tolerance of it), and optimize the second, and so on. It is simple and matches strict priority structures such as "meet regulatory emissions caps first, then minimize cost," but a small tolerance on the top objective can lead to very different lower-priority outcomes, and lower-priority objectives are often effectively ignored.

#### A Posteriori Methods: Frontier First

**$\varepsilon$-constraint method.** Select one objective to minimize and convert the others to constraints with upper bounds $\varepsilon_m$:

$$\min_{x\in\mathcal X} f_1(x)\quad\text{s.t.}\quad f_m(x)\le\varepsilon_m,\;\; m=2,\dots,k$$

Varying the vector $\varepsilon$ across the range between the ideal and nadir values of each constrained objective traces the frontier. It finds unsupported points and works with MILPs. Practical refinements:

- Use the **augmented $\varepsilon$-constraint (AUGMECON)** form, adding slack variables $s_m\ge0$ with $f_m(x)+s_m=\varepsilon_m$ and a small term in the objective, $\min f_1(x)-\delta\sum_m s_m/r_m$, where $r_m$ is the range of objective $m$. This ensures that returned solutions are Pareto optimal rather than only weakly so.
- Choose $\varepsilon$ values on an evenly spaced grid over $[z^I_m, z^N_m]$ so that the frontier is sampled uniformly. The number of solves grows exponentially with the number of constrained objectives ($g^{k-1}$ for $g$ grid points).

**Pareto frontier enumeration for two objectives.** For two objectives, an adaptive approach repeatedly solves single-objective problems and inserts points where gaps remain, usually using the $\varepsilon$-constraint with $\varepsilon$ set to just below the previously found value of the constrained objective. For integer-valued objectives this can enumerate all non-dominated points exactly.

**Evolutionary algorithms.** Population-based metaheuristics such as **NSGA-II** and **MOEA/D** evolve a set of designs toward the frontier. NSGA-II ranks solutions by non-dominated sorting and breaks ties using **crowding distance** (a measure of how isolated a solution is, favoring diversity). They scale to large, nonlinear, or simulation-based problems but give no optimality guarantee and require tuning (population size, mutation, repair for feasibility). Encoding for network design is typically a binary string for open/closed sites plus an LP or heuristic that assigns flows given the design, which keeps decisions feasible.

#### Interactive Methods

Interactive methods alternate between computation and decision-maker feedback. In **reference-point methods**, the decision-maker specifies aspiration levels $\bar z_m$ for each objective, and the model returns the efficient solution closest to them using an **achievement scalarizing function**:

$$\min_{x\in\mathcal X}\;\max_{m}\Big\{ w_m\big(f_m(x)-\bar z_m\big)\Big\}+\rho\sum_m w_m\big(f_m(x)-\bar z_m\big)$$

with small $\rho>0$ to avoid weak efficiency. The decision-maker sees the result, adjusts aspirations, and repeats, which is useful when preferences are not known at the outset and are discovered by seeing tradeoffs.

#### Comparison of Methods

| Method | Preferences enter | Finds unsupported points | Output | Best for |
| --- | --- | --- | --- | --- |
| Weighted sum | Before | No | One design per weight vector | Quick screening, convex or near-convex cases |
| Goal programming | Before | Not guaranteed Pareto | One design near targets | Clear target levels from policy |
| Lexicographic | Before | Yes (as a chain) | One design | Strict priority ordering |
| $\varepsilon$-constraint (AUGMECON) | After | Yes | Frontier approximation | MILP network design, 2 to 4 objectives |
| NSGA-II / MOEA/D | After | Heuristically | Population approximating frontier | Large, nonlinear, or simulation-based models |
| Reference-point / interactive | During | Yes | Progressively refined design | Preferences unclear, small set of stakeholders |

### Tradeoff Analysis and Decision Support

#### Reading the Frontier

Once a frontier is generated, the analysis shifts to selecting a design.

- **Marginal rate of substitution (tradeoff rate):** between two adjacent frontier points, $\Delta f_1/\Delta f_2$ states how much of one objective must be given up to gain one unit of another. For example, if going from design B to design C lowers delivery time by 0.5 days at an added cost of 12, the marginal cost of a half-day is 12.
- **Knee points:** regions where the frontier bends sharply, so a small sacrifice in one objective buys a large gain in the other (and beyond which gains become expensive). Knee designs are often natural recommendations.
- **Flat regions:** wide ranges of the frontier where one objective barely changes. These indicate that the objective can be improved nearly for free and that the choice can be made on other criteria.

#### Illustrative Frontier

Cost versus average delivery time, for designs with 2 to 6 distribution centers (values illustrative, produced by the $\varepsilon$-constraint method):

| Design | Open DCs | Cost (millions) | Avg. delivery time (days) | Cost of next improvement |
| --- | --- | --- | --- | --- |
| A | 2 | 100 | 3.4 | n/a |
| B | 3 | 108 | 2.5 | 8.9 per day saved |
| C | 4 | 121 | 1.9 | 21.7 per day saved |
| D | 5 | 138 | 1.6 | 56.7 per day saved |
| E | 6 | 160 | 1.4 | 110 per day saved |

Moving from A to B costs about 8.9 per day of delivery time saved, while D to E costs about 110 per day. The curve flattens beyond C, so B or C is the likely knee region.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" role="img">
<title>Pareto Frontier of Cost versus Delivery Time (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Pareto Frontier of Cost versus Delivery Time (svg_diagram)</text>
<line x1="90" y1="50" x2="90" y2="300" stroke="currentColor" stroke-width="2" />
<line x1="90" y1="300" x2="700" y2="300" stroke="currentColor" stroke-width="2" />
<text x="395" y="340" text-anchor="middle" font-size="13" fill="currentColor">Total cost (millions)</text>
<text x="30" y="175" text-anchor="middle" font-size="13" fill="currentColor" transform="rotate(-90 30 175)">Avg. delivery time (days)</text>
<polyline points="150,80 270,140 390,190 540,222 650,236" fill="none" stroke="currentColor" stroke-width="2" />
<circle cx="150" cy="80" r="6" fill="currentColor" />
<circle cx="270" cy="140" r="6" fill="currentColor" />
<circle cx="390" cy="190" r="6" fill="currentColor" />
<circle cx="540" cy="222" r="6" fill="currentColor" />
<circle cx="650" cy="236" r="6" fill="currentColor" />
<text x="150" y="68" text-anchor="middle" font-size="12" fill="currentColor">A (100, 3.4)</text>
<text x="270" y="128" text-anchor="middle" font-size="12" fill="currentColor">B (108, 2.5)</text>
<text x="400" y="178" text-anchor="middle" font-size="12" fill="currentColor">C (121, 1.9)</text>
<text x="540" y="210" text-anchor="middle" font-size="12" fill="currentColor">D (138, 1.6)</text>
<text x="650" y="224" text-anchor="middle" font-size="12" fill="currentColor">E (160, 1.4)</text>
<circle cx="480" cy="110" r="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="480" y="98" text-anchor="middle" font-size="12" fill="currentColor">dominated design</text>
<ellipse cx="330" cy="165" rx="70" ry="38" fill="none" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5 4" />
<text x="330" y="232" text-anchor="middle" font-size="12" fill="currentColor">knee region</text>
</svg>

#### Multi-Criteria Decision-Making After Generating the Frontier

When the frontier has many points or more than two objectives, formal selection methods help:

- **TOPSIS** ranks designs by closeness to the ideal point and distance from the nadir point (using normalized, weighted objectives).
- **Compromise programming** picks the point minimizing a distance $\big(\sum_m w_m|\tilde f_m|^p\big)^{1/p}$ to the ideal point (with $p=1$ resembling the weighted sum, $p=2$ Euclidean, $p=\infty$ Chebyshev/minimax).
- **Analytic Hierarchy Process (AHP)** and related pairwise-comparison methods elicit weights from stakeholders. Consistency checks are recommended because elicited weights can be unstable.
- **Data Envelopment Analysis (DEA)** and **outranking methods** (PROMETHEE, ELECTRE) rank alternatives without a single aggregation formula.

Ranking results depend on the normalization and weights chosen, so presenting a sensitivity analysis of the ranking is good practice.

#### Quality Indicators for Frontier Approximations

When a frontier is approximated (especially by evolutionary algorithms), quality is judged on convergence and diversity.

| Indicator | Measures | Notes |
| --- | --- | --- |
| **Hypervolume** | Volume of objective space dominated by the set, relative to a reference point | Captures convergence and spread together; depends on the chosen reference point |
| **Generational distance** | Average distance from the approximation to a reference frontier | Convergence only; needs a reference frontier |
| **Spread / spacing** | Uniformity of point distribution | Diversity only |
| **Coverage (C-metric)** | Fraction of one set dominated by another | Pairwise comparison of algorithms |

### Implementation in Python

The script below builds a small capacitated facility location model with three objectives (cost, average delivery time, and emissions), computes the payoff table, then generates the Pareto frontier with the augmented $\varepsilon$-constraint method using PuLP and the bundled CBC solver. It then applies a weighted-sum scan for comparison, normalizes the results, and selects a compromise design. Values are illustrative, and solver behavior, run time, and exact solutions can vary by solver, version, and platform.

```python
import itertools
import pulp

# --- Data (illustrative) ---------------------------------------------------
customers = {"C1": 60, "C2": 80, "C3": 50, "C4": 90, "C5": 70, "C6": 55}  # demand
sites = {  # fixed cost, capacity, facility emissions
    "S1": {"F": 22.0, "K": 220, "E": 9.0},
    "S2": {"F": 20.0, "K": 200, "E": 8.0},
    "S3": {"F": 24.0, "K": 240, "E": 12.0},
    "S4": {"F": 18.0, "K": 200, "E": 7.0},
    "S5": {"F": 21.0, "K": 230, "E": 10.0},
}
ship_cost = {  # unit transport cost
    "S1": {"C1": 1.0, "C2": 2.0, "C3": 3.0, "C4": 4.0, "C5": 5.0, "C6": 4.5},
    "S2": {"C1": 3.0, "C2": 1.0, "C3": 2.0, "C4": 3.0, "C5": 4.0, "C6": 3.5},
    "S3": {"C1": 5.0, "C2": 3.5, "C3": 1.0, "C4": 2.0, "C5": 3.0, "C6": 2.5},
    "S4": {"C1": 4.5, "C2": 3.0, "C3": 2.5, "C4": 1.0, "C5": 1.5, "C6": 2.0},
    "S5": {"C1": 2.0, "C2": 1.5, "C3": 3.5, "C4": 4.5, "C5": 1.0, "C6": 1.5},
}
# delivery time (days) and unit emissions scale with the same geography
time_days = {s: {c: 0.6 * v + 0.4 for c, v in row.items()} for s, row in ship_cost.items()}
unit_emis = {s: {c: 0.05 * v for c, v in row.items()} for s, row in ship_cost.items()}
SHIP_SCALE = 0.1
TOTAL_DEMAND = sum(customers.values())


def build(objective, caps=None, aug=None):
    """
    objective: 'cost' | 'time' | 'emis'  -> primary objective to minimize
    caps: dict objective -> epsilon upper bound (constraints)
    aug: dict objective -> (range, delta) for the AUGMECON slack term
    """
    m = pulp.LpProblem("moo_network", pulp.LpMinimize)
    y = pulp.LpVariable.dicts("open", sites, cat="Binary")
    x = pulp.LpVariable.dicts("x", (sites, customers), lowBound=0)

    expr = {
        "cost": pulp.lpSum(sites[s]["F"] * y[s] for s in sites)
        + SHIP_SCALE * pulp.lpSum(ship_cost[s][c] * x[s][c] for s in sites for c in customers),
        "time": pulp.lpSum(time_days[s][c] * x[s][c] for s in sites for c in customers) / TOTAL_DEMAND,
        "emis": pulp.lpSum(sites[s]["E"] * y[s] for s in sites)
        + pulp.lpSum(unit_emis[s][c] * x[s][c] for s in sites for c in customers),
    }
    for c, d in customers.items():
        m += pulp.lpSum(x[s][c] for s in sites) == d
    for s in sites:
        m += pulp.lpSum(x[s][c] for c in customers) <= sites[s]["K"] * y[s]

    obj = expr[objective]
    slacks = {}
    for name, eps in (caps or {}).items():
        slack = pulp.LpVariable(f"slack_{name}", lowBound=0)
        m += expr[name] + slack == eps
        slacks[name] = slack
    if aug:
        for name, (rng, delta) in aug.items():
            obj = obj - delta * slacks[name] / rng
    m += obj
    return m, y, expr


def solve(objective, caps=None, aug=None):
    m, y, expr = build(objective, caps, aug)
    status = m.solve(pulp.PULP_CBC_CMD(msg=False))
    if pulp.LpStatus[status] != "Optimal":
        return None
    vals = {k: pulp.value(v) for k, v in expr.items()}
    design = tuple(sorted(s for s in sites if y[s].value() > 0.5))
    return design, vals


# 1) Payoff table -> ideal and nadir estimates
payoff = {}
for obj in ["cost", "time", "emis"]:
    payoff[obj] = solve(obj)[1]
ideal = {o: payoff[o][o] for o in payoff}
nadir = {o: max(payoff[p][o] for p in payoff) for o in payoff}
print("Payoff table (row = optimized objective):")
for o, v in payoff.items():
    print(f"  {o:<5} cost={v['cost']:7.2f} time={v['time']:5.2f} emis={v['emis']:6.2f}")
print("ideal:", {k: round(v, 2) for k, v in ideal.items()})
print("nadir:", {k: round(v, 2) for k, v in nadir.items()})

# 2) Augmented epsilon-constraint: minimize cost, constrain time and emissions on a grid
G = 5
grid = {
    o: [ideal[o] + (nadir[o] - ideal[o]) * g / (G - 1) for g in range(G)]
    for o in ["time", "emis"]
}
rng = {o: max(nadir[o] - ideal[o], 1e-6) for o in ["time", "emis"]}
front = {}
for e_time, e_emis in itertools.product(grid["time"], grid["emis"]):
    res = solve(
        "cost",
        caps={"time": e_time, "emis": e_emis},
        aug={"time": (rng["time"], 1e-3), "emis": (rng["emis"], 1e-3)},
    )
    if res:
        design, v = res
        front[(round(v["cost"], 3), round(v["time"], 3), round(v["emis"], 3))] = design


# 3) Filter to non-dominated points (guards against any residual dominance)
def dominated(a, b):
    return all(bi <= ai for ai, bi in zip(a, b)) and any(bi < ai for ai, bi in zip(a, b))


points = list(front)
pareto = [p for p in points if not any(dominated(p, q) for q in points if q != p)]
pareto.sort()
print(f"\n{len(pareto)} non-dominated designs (cost, time, emis):")
for p in pareto:
    print(f"  {p}  sites={front[p]}")

# 4) Compromise selection: normalized distance to the ideal point (Chebyshev, equal weights)
def norm(p):
    c, t, e = p
    return (
        (c - ideal["cost"]) / (nadir["cost"] - ideal["cost"]),
        (t - ideal["time"]) / (nadir["time"] - ideal["time"]),
        (e - ideal["emis"]) / (nadir["emis"] - ideal["emis"]),
    )


best = min(pareto, key=lambda p: max(norm(p)))
print("\nCompromise (min-max normalized distance):", best, "sites=", front[best])

# 5) Weighted-sum scan for comparison (finds supported points only)
print("\nWeighted-sum scan (normalized objectives):")
seen = {}
for w1 in [i / 4 for i in range(5)]:
    for w2 in [j / 4 for j in range(5)]:
        w3 = 1 - w1 - w2
        if w3 < -1e-9:
            continue
        m, y, expr = build("cost")
        m.setObjective(
            w1 * (expr["cost"] - ideal["cost"]) / (nadir["cost"] - ideal["cost"])
            + w2 * (expr["time"] - ideal["time"]) / (nadir["time"] - ideal["time"])
            + w3 * (expr["emis"] - ideal["emis"]) / (nadir["emis"] - ideal["emis"])
        )
        m.solve(pulp.PULP_CBC_CMD(msg=False))
        design = tuple(sorted(s for s in sites if y[s].value() > 0.5))
        seen[design] = seen.get(design, 0) + 1
for d, n in seen.items():
    print(f"  design {d} chosen by {n} weight vectors")
```

Notes for adapting the script:

- The payoff-table nadir estimate can understate the true nadir when there are three or more objectives, because a single-objective optimum may not be unique. Alternatives include lexicographic payoff tables and dedicated nadir-computation algorithms.
- The grid size $G$ controls resolution. With two constrained objectives the number of solves is $G^2$, which grows quickly with more objectives, so adaptive or bisection-based schemes are used for larger studies.
- The final dominance filter is a safeguard. Using the augmented form already removes most weakly efficient solutions, but a numerical tolerance (here, rounding) can leave near-duplicates.
- The weighted-sum scan typically returns fewer distinct designs than the $\varepsilon$-constraint run, which illustrates that weighted sums can skip unsupported frontier points.
- For large networks, replace the extensive CBC model with a commercial solver, use warm starts between neighboring $\varepsilon$ values, or switch to a metaheuristic such as NSGA-II with an LP assignment step.

### Multiobjective Optimization in Tiered Structures

#### Objectives Specific to Multi-Tier Networks

| Objective | Why it matters in tiered structures | Modeling note |
| --- | --- | --- |
| Tier-1 and sub-tier cost | Landed cost spans several echelons; optimizing one tier can shift cost to another | Include flow-conservation and cost at every echelon |
| Supplier concentration | Single-source Tier-2 or Tier-3 inputs create hidden single points of failure | Maximum share per supplier or region, or a Herfindahl-style concentration index |
| Time-to-survive | How long the network can meet demand if a node fails | Computed from inventory and backup sourcing under disruption scenarios |
| Lead-time length | End-to-end time through all tiers drives inventory and responsiveness | Sum or maximum of tier lead times along each path |
| Multi-tier emissions | Scope 3 emissions are largely embedded in upstream tiers | Emission factors per supplier, lane, and node |
| Qualification burden | Switching suppliers requires validation lead time | Transition cost or delay in multi-period models |

#### Resilience as an Objective Versus a Constraint

Resilience can enter the model in two ways:

- **As an objective**, for example minimizing expected unmet demand or CVaR across disruption scenarios. This exposes the price of resilience as a frontier.
- **As a constraint**, for example requiring dual sourcing for critical components or a maximum 40% share of volume from any one region. This is simpler to solve but fixes the tradeoff in advance.

Producing the frontier first and then converting a chosen point into a constraint (for example, a cap on risk exposure) is a common hybrid.

#### Combining MOO with Uncertainty

Objective values are themselves uncertain. Common combinations:

- **Scenario-based MOO:** evaluate each objective as an expectation, worst case, or CVaR over scenarios, so the frontier is in the space of (expected cost, CVaR of cost, emissions).
- **Robust Pareto analysis:** test each Pareto design under scenarios and discard designs that are efficient only under the base forecast.
- **Stability of the frontier:** check whether the same designs appear as efficient when key parameters (demand, freight, tariffs) change. A design that stays near the frontier across scenarios is a more reliable recommendation.

### Practical Workflow

1. **Define stakeholders and objectives.** Identify who cares about cost, service, risk, and emissions, and agree on precise, measurable definitions of each.
2. **Build and validate the single-objective model.** Calibrate against actual network cost and flows before adding objectives.
3. **Compute the payoff table.** Obtain the ideal point and a nadir estimate, and confirm the objectives truly conflict. If two objectives are nearly aligned, merge or drop one.
4. **Normalize objectives.** Use ideal and nadir values so that comparisons and weights are meaningful.
5. **Choose a method.** Use $\varepsilon$-constraint (AUGMECON) for MILP network models with up to about four objectives, metaheuristics for large or simulation-based models, and interactive methods when preferences are still forming.
6. **Generate and filter the frontier.** Remove dominated points, and cluster near-duplicates to give a short list of distinct designs.
7. **Analyze tradeoffs.** Compute marginal rates of substitution, identify knee points and flat regions, and present the frontier visually.
8. **Stress test candidate designs.** Evaluate leading designs under scenarios and sensitivity ranges.
9. **Select with stakeholders.** Use TOPSIS, compromise programming, or structured workshops, and document the rationale.
10. **Implement and monitor.** Track realized performance on all objectives, and re-run as conditions change.

### Common Pitfalls

- **Skipping normalization.** Weighted sums or distance metrics on raw objectives are dominated by whichever objective has the largest numeric scale.
- **Assuming weighted sums reach every efficient design.** With binary variables, the frontier is generally nonconvex, and weighted sums will miss unsupported points.
- **Treating equal weights as neutral.** Equal weights on normalized objectives still encode a judgment that depends on the ideal and nadir values chosen.
- **Inaccurate nadir estimates.** A poor nadir distorts normalization and the $\varepsilon$ grid range, which can leave parts of the frontier unexplored.
- **Too many objectives.** Beyond four or five, the frontier is hard to visualize and nearly all solutions become non-dominated. Consolidate correlated objectives, or move some to constraints.
- **Double-counting.** Including both a cost objective and an emissions objective when emissions already carry a carbon price in the cost objective counts the same effect twice.
- **Ignoring uncertainty.** A frontier computed from a single forecast may rank designs differently under other futures.
- **Treating metaheuristic fronts as exact.** Approximations should be assessed with quality indicators and, where possible, compared with an exact method on a small instance.
- **Presenting the frontier without a decision process.** The frontier narrows choices but does not make the decision. Preferences, risk appetite, and strategic context must still be applied.

**Key Points**

- Multiobjective optimization replaces a single "optimal" network with a **Pareto frontier** of non-dominated designs that make tradeoffs among cost, service, resilience, and emissions explicit.
- Because network design models include binary decisions, the frontier is generally nonconvex, so the **$\varepsilon$-constraint** method (preferably augmented) is more reliable than weighted sums for finding all efficient designs.
- Normalization by ideal and nadir points is essential for weights, distances, and grid construction to be meaningful.
- Selection from the frontier uses knee-point analysis, marginal rates of substitution, and MCDM methods such as TOPSIS or compromise programming, with sensitivity analysis on the weights.
- In tiered structures, objectives such as supplier concentration, time-to-survive, multi-tier emissions, and qualification burden should be included explicitly, and the frontier should be stress-tested under scenarios.
- Metaheuristics (NSGA-II, MOEA/D) extend the approach to large or simulation-based models but provide approximations whose quality should be measured with indicators such as hypervolume.

**Conclusion**

Multiobjective optimization recognizes that supply chain network design is a negotiation among legitimate, competing goals. By generating a frontier of efficient designs instead of one weighted answer, it separates two questions that single-objective models blur: what is technically achievable, and which tradeoff the organization prefers. The technical work (payoff tables, normalization, augmented $\varepsilon$-constraint solving, dominance filtering) produces the menu, and the managerial work (knee-point analysis, stakeholder weighting, scenario stress tests) chooses from it. In tiered networks, adding resilience, concentration, lead-time, and multi-tier emissions objectives surfaces vulnerabilities and costs that a cost-only model hides, and testing frontier designs against uncertain futures keeps the final recommendation defensible.

**Related Topics**

- Pareto frontier visualization for three or more objectives (parallel coordinates, scatter matrices)
- NSGA-II, NSGA-III, and MOEA/D for large-scale network design
- Goal programming and preference elicitation (AHP, swing weighting)
- TOPSIS, PROMETHEE, and ELECTRE for ranking designs
- Carbon-constrained and sustainability-aware network design
- Resilience objectives: time-to-survive, CVaR, and risk exposure indices
- Robust and stochastic optimization combined with multiobjective formulations
- Scenario planning and sensitivity analysis of Pareto designs
- Multi-period transformation planning with competing objectives
- Quality indicators for Pareto approximations (hypervolume, spacing, coverage)