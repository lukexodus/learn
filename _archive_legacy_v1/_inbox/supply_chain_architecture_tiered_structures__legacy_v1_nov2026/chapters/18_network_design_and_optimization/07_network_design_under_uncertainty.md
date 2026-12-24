## Network Design Under Uncertainty


### Introduction and Scope

Network design decisions (which facilities to open, how much capacity to build, which suppliers to contract) are long-lived and made before demand, costs, and disruptions are known. A design that is optimal for one forecast can be expensive or even infeasible under another. Network design under uncertainty replaces a single forecast with a set of possible futures and evaluates each candidate design against all of them.

This topic covers the main sources of uncertainty, the modeling approaches (scenario analysis, two-stage stochastic programming, risk measures, robust optimization, chance constraints), the metrics that measure the value of modeling uncertainty, and resilience strategies. A worked two-stage example with verified numbers compares designs under demand swings and facility outages.

**Key Points**

- Strategic network decisions are fixed before uncertainty resolves, so each design must be evaluated across many futures.
- Expected-cost optimization, robust optimization, and risk measures answer different questions. Compare designs under several criteria before choosing.
- The value of the stochastic solution (VSS) and the expected value of perfect information (EVPI) quantify what modeling uncertainty and better information are worth.
- Rare, high-impact disruptions can barely move expected cost but dominate the tail, so examine worst-case and tail metrics.
- Flexibility (spare capacity, multi-sourcing, staged commitments) is a design variable, not an afterthought.

### Types and Sources of Uncertainty

| Type | Examples | Nature | Typical modeling approach |
| --- | --- | --- | --- |
| Demand | Forecast error, seasonality, new products | Frequent, statistical | Scenarios, stochastic programming, safety capacity |
| Cost and price | Fuel, freight rates, exchange rates, wages | Volatile, often trending | Scenarios, sensitivity analysis, robust models |
| Lead time and yield | Transit variability, quality problems | Statistical | Safety stock, chance constraints |
| Supply and operational disruption | Supplier failure, port closure, fire, cyber event | Rare, high-impact, often correlated | Outage scenarios, resilience design |
| Policy and structural | Tariffs, regulation, carbon pricing, market shifts | Deep uncertainty, no reliable probabilities | Scenario planning, robust or regret criteria |

Variability (frequent, well-characterized fluctuations) and disruption (rare, severe, poorly characterized events) call for different tools. Treating a disruption as just another point on a demand distribution usually understates its impact.

### Modeling Approaches

| Approach | Idea | Needs | Main limitation |
| --- | --- | --- | --- |
| Scenario analysis | Evaluate each design under a small set of plausible futures | Scenario definitions | No automatic optimization across scenarios |
| Two-stage stochastic programming | Choose design now, recourse actions after the scenario is revealed, minimize expected cost | Scenarios with probabilities | Probabilities are hard to estimate; size grows with scenarios |
| Risk-averse stochastic programming (CVaR) | Optimize expected cost plus a tail-risk measure | Scenarios with probabilities | Choice of risk level is subjective |
| Robust optimization | Minimize worst-case cost over an uncertainty set | Set definition, not probabilities | Can be conservative; protection only inside the set |
| Min-max regret | Minimize worst-case gap to the best design in each scenario | Scenario set | Requires solving each scenario to optimality |
| Chance constraints | Require a constraint to hold with a stated probability | Distribution or samples | Joint chance constraints are hard to solve exactly |
| Simulation | Evaluate a fixed design against random draws | Stochastic model | Evaluates designs but does not choose them |
| Distributionally robust optimization | Worst case over a family of distributions | Ambiguity set | More complex to formulate and solve |

[Inference] In practice a combination works best: optimize with a stochastic or robust model, then test the shortlisted designs with simulation and stress scenarios.

### Scenario-Based Planning

- **Scenario generation.** Combine historical data, expert judgment, and stress tests. Include correlated events as joint scenarios, for example a demand surge that coincides with a facility outage.
- **Probabilities.** These are usually the weakest input. Report results across a range of probabilities rather than a single set.
- **Number of scenarios.** A handful of scenarios suffices for illustration. Large models use sampling (see sample average approximation below) and scenario reduction to keep the problem solvable.
- **Out-of-sample testing.** Evaluate the chosen design on scenarios not used in optimization to check that it does not just fit the training set.

### Two-Stage Stochastic Programming

**Structure.** First-stage (here-and-now) decisions $z$ (open facilities, capacity levels) are made before uncertainty resolves. Second-stage (recourse) decisions (shipment flows, shortages, expediting) adapt to each scenario $s$ with probability $p_s$:

$$\min_{z}\; f^\top z + \sum_{s\in S} p_s\,Q(z,\xi_s)$$

For a facility network with facility availability $a_{ds}\in\{0,1\}$, demand $q_{cs}$, flows $y_{dcs}$, and unmet demand $u_{cs}$ penalized at $\pi$ per unit:

$$Q(z,\xi_s)=\min_{y,u\ge 0}\; \sum_{d,c} c_{dc}\,y_{dcs} + \pi\sum_c u_{cs}$$



$$\text{s.t.}\quad \sum_d y_{dcs}+u_{cs}=q_{cs}\;\;\forall c, \qquad \sum_c y_{dcs}\le K_d\,a_{ds}\,z_d\;\;\forall d$$

Because $Q$ is a linear program for fixed $z$, the full problem (the extensive form) is a MIP with one set of second-stage variables per scenario.

**Value metrics** (for a minimization problem):

| Metric | Definition |
| --- | --- |
| RP (recourse problem) | Optimal expected cost of the two-stage model |
| WS (wait-and-see) | $\sum_s p_s \min_z\{f^\top z+Q(z,\xi_s)\}$, the expected cost if the scenario were known before designing |
| EEV | Expected cost when the design is chosen using expected (mean) inputs, then evaluated across all scenarios |
| EVPI | $RP - WS$, the most one should pay for perfect information |
| VSS | $EEV - RP$, the gain from modeling uncertainty instead of using mean inputs |

These satisfy $WS \le RP \le EEV$. A VSS of zero means the mean-input design was already optimal for that data.

**Solution methods**

- **Extensive form.** Solve directly when the number of scenarios is moderate.
- **Benders decomposition (L-shaped method).** Because the second stage is a linear program, its dual values generate optimality cuts for a master problem over $z$, which suits many scenarios.
- **Sample average approximation (SAA).** Replace the true distribution with $N$ sampled scenarios. The expected optimal value of the sampled problem is an optimistic estimate of the true optimum, while the true cost of the SAA design, estimated on independent samples, is a pessimistic one. Replications and larger $N$ narrow the gap.

### Risk-Averse Extensions

Expected cost treats a rare 17,000 outcome and a frequent 17,000 outcome alike if their probability-weighted sums match. Risk measures expose the tail.

**Conditional value at risk.** For confidence level $\alpha$ (for example 0.8), CVaR is the average cost over the worst $1-\alpha$ share of probability:

$$\text{CVaR}_\alpha(C)=\min_{\eta}\Big\{\eta+\frac{1}{1-\alpha}\sum_s p_s\,(C_s-\eta)^+\Big\}$$

This is linear in the scenario variables (introduce $\eta$ and $w_s \ge C_s-\eta$, $w_s\ge 0$), so it can be added to a MIP. A common objective is $(1-\lambda)\,E[C]+\lambda\,\text{CVaR}_\alpha(C)$ with weight $\lambda\in[0,1]$.

**Worst-case and regret criteria**

$$\text{worst-case cost}(z)=\max_s C_s(z), \qquad \text{regret}_s(z)=C_s(z)-C_s^*, \qquad \text{max regret}(z)=\max_s \text{regret}_s(z)$$

Here $C_s^*$ is the best achievable cost in scenario $s$ (the wait-and-see value). Min-max cost protects against the single worst outcome. Min-max regret protects against the largest opportunity loss.

### Robust Optimization

Robust optimization replaces probabilities with an uncertainty set $\mathcal{U}$ and minimizes the worst case over it:

$$\min_{z}\; \max_{\xi\in\mathcal{U}}\; \text{cost}(z,\xi)$$

A common choice is a budgeted set (Bertsimas and Sim) for demand:

$$q_c=\bar q_c+\hat q_c\,\xi_c, \qquad \lvert\xi_c\rvert\le 1, \qquad \sum_c \lvert\xi_c\rvert \le \Gamma$$

Here $\bar q_c$ is nominal demand, $\hat q_c$ the maximum deviation, and the budget $\Gamma$ limits how many demands can be at their extreme at once. A small $\Gamma$ is close to the nominal model, and a large $\Gamma$ is the most conservative. For polyhedral sets, the robust counterpart of a linear program is itself a linear program (by dualization). With binary design variables it remains a MIP. Adjustable robust models let recourse decisions depend on the realized uncertainty, often through affine decision rules. Protection holds only inside the chosen set, so a realization outside it carries no guarantee.

### Chance Constraints

A chance constraint requires a condition to hold with probability at least $1-\epsilon$. For capacity $K$ that must cover normally distributed demand with mean $\mu$ and standard deviation $\sigma$:

$$P(\text{demand}\le K)\ge 1-\epsilon \;\Longleftrightarrow\; K\ge \mu+z_{1-\epsilon}\,\sigma$$

This is the capacity analogue of safety stock. Joint chance constraints over several nodes or periods rarely have a closed form and are often handled with sampled scenarios in a MIP.

### Resilience and Disruption Design

| Strategy | What it does | Cost | Protects against |
| --- | --- | --- | --- |
| Redundant facilities or capacity | Backup nodes take over flow | Fixed cost and idle capacity | Facility outage |
| Dual or multi-sourcing | Multiple suppliers per input | Higher unit cost, split volumes | Supplier failure |
| Inventory buffers | Stock covers short outages | Holding cost | Short disruptions |
| Flexible capacity or postponement | Shift volume across nodes or products | Process and equipment investment | Demand shifts and partial outages |
| Fortification | Harden critical nodes | Capital cost | Targeted threats |
| Fast recovery | Shorten restoration time | Planning and contracts | Prolonged outages |

Two time concepts help size the response. Time to recover is how long a node takes to return to function after a disruption. Time to survive is how long the network can keep meeting demand without it. A design is resilient when the second exceeds the first.

### Worked Example

A firm chooses which of four candidate distribution centers (DCs) to open, then ships to five customers. Costs are per period in currency units.

| DC | Fixed cost | Capacity |
| --- | --- | --- |
| D1 | 3,000 | 500 |
| D2 | 2,800 | 450 |
| D3 | 3,200 | 500 |
| D4 | 2,500 | 350 |

| Unit transport cost | C1 | C2 | C3 | C4 | C5 |
| --- | --- | --- | --- | --- | --- |
| D1 | 2 | 4 | 6 | 7 | 5 |
| D2 | 5 | 2 | 3 | 6 | 7 |
| D3 | 7 | 5 | 2 | 3 | 4 |
| D4 | 4 | 6 | 5 | 2 | 3 |

Base demand is 120, 160, 90, 140, and 110 for C1 to C5 (total 620). Each unmet unit costs $\pi = 40$.

| Scenario | Probability | Demand multiplier | DC availability |
| --- | --- | --- | --- |
| Base | 0.40 | 1.0 | all available |
| High demand | 0.15 | 1.3 | all available |
| Low demand | 0.15 | 0.8 | all available |
| D1 outage | 0.10 | 1.0 | D1 unavailable |
| D3 outage | 0.10 | 1.0 | D3 unavailable |
| Surge plus D2 outage | 0.10 | 1.3 | D2 unavailable |

**Example**

```python
import itertools, numpy as np
from scipy.optimize import linprog, milp, LinearConstraint, Bounds

f  = np.array([3000, 2800, 3200, 2500.]); K = np.array([500, 450, 500, 350.])
q0 = np.array([120, 160, 90, 140, 110.]);  pi = 40.0
c  = np.array([[2,4,6,7,5],[5,2,3,6,7],[7,5,2,3,4],[4,6,5,2,3]], float)
nD, nC = 4, 5
scen = [("Base",0.40,1.0,[1,1,1,1]), ("HighDemand",0.15,1.3,[1,1,1,1]),
        ("LowDemand",0.15,0.8,[1,1,1,1]), ("D1down",0.10,1.0,[0,1,1,1]),
        ("D3down",0.10,1.0,[1,1,0,1]), ("Surge+D2down",0.10,1.3,[1,0,1,1])]
P = np.array([s[1] for s in scen])

def recourse(z, q, avail, pi=pi):
    """Second-stage LP: ship from open, available DCs; unmet demand is penalized."""
    n = nD*nC + nC
    cost = np.concatenate([c.flatten(), np.full(nC, pi)])
    A_eq = np.zeros((nC, n))
    for j in range(nC):
        for d in range(nD): A_eq[j, d*nC + j] = 1
        A_eq[j, nD*nC + j] = 1
    A_ub = np.zeros((nD, n)); b_ub = np.zeros(nD)
    for d in range(nD):
        A_ub[d, d*nC:(d+1)*nC] = 1
        b_ub[d] = K[d] * avail[d] * z[d]
    return linprog(cost, A_ub=A_ub, b_ub=b_ub, A_eq=A_eq, b_eq=q,
                   bounds=(0, None), method="highs").fun

designs = [z for z in itertools.product([0, 1], repeat=nD) if sum(z) > 0]
fixed = lambda z: float(np.dot(f, z))
cost = {z: [fixed(z) + recourse(z, q0*m, a) for _, _, m, a in scen] for z in designs}

def cvar(costs, alpha=0.8):                    # average of the worst (1-alpha) probability mass
    order = np.argsort(costs)[::-1]; rem = 1 - alpha; acc = 0.0
    for i in order:
        take = min(P[i], rem); acc += take * costs[i]; rem -= take
        if rem <= 1e-12: break
    return acc / (1 - alpha)

ws       = [min(cost[z][k] for z in designs) for k in range(len(scen))]  # perfect foresight
WS       = float(np.dot(P, ws))
exp_cost = {z: float(np.dot(P, cost[z])) for z in designs}
z_rp     = min(exp_cost, key=exp_cost.get); RP = exp_cost[z_rp]
worst    = {z: max(cost[z]) for z in designs}
regret   = {z: max(cost[z][k] - ws[k] for k in range(len(scen))) for z in designs}
tail     = {z: cvar(np.array(cost[z])) for z in designs}

q_bar = sum(P[k] * q0 * scen[k][2] for k in range(len(scen)))   # expected demand
z_mv  = min(designs, key=lambda z: fixed(z) + recourse(z, q_bar, [1,1,1,1]))
EEV, VSS, EVPI = exp_cost[z_mv], exp_cost[z_mv] - RP, RP - WS

# Extensive-form MIP: one first-stage design, recourse variables per scenario
nS = len(scen); ny = nS*nD*nC; nu = nS*nC; N = nD + ny + nu
yi = lambda s, d, j: nD + s*nD*nC + d*nC + j
ui = lambda s, j: nD + ny + s*nC + j
obj = np.zeros(N); obj[:nD] = f
for s in range(nS):
    for d in range(nD):
        for j in range(nC): obj[yi(s, d, j)] = P[s] * c[d, j]
    for j in range(nC): obj[ui(s, j)] = P[s] * pi
rows, lb, ub = [], [], []
for s, (_, _, m, a) in enumerate(scen):
    for j in range(nC):                                   # demand balance
        r = np.zeros(N)
        for d in range(nD): r[yi(s, d, j)] = 1
        r[ui(s, j)] = 1
        rows.append(r); lb.append(q0[j]*m); ub.append(q0[j]*m)
    for d in range(nD):                                   # capacity linked to design
        r = np.zeros(N)
        for j in range(nC): r[yi(s, d, j)] = 1
        r[d] = -K[d] * a[d]
        rows.append(r); lb.append(-np.inf); ub.append(0)
integ = np.zeros(N); integ[:nD] = 1
bnd = Bounds(np.zeros(N), np.concatenate([np.ones(nD), np.full(N - nD, np.inf)]))
res = milp(obj, constraints=LinearConstraint(np.array(rows), lb, ub),
           integrality=integ, bounds=bnd)
```

**Output**

Perfect-foresight (wait-and-see) design and total cost per scenario, fixed cost included:

| Scenario | Probability | Best design | Cost |
| --- | --- | --- | --- |
| Base | 0.40 | {D2, D4} | 7,000 |
| High demand | 0.15 | {D2, D4} | 7,825 |
| Low demand | 0.15 | {D3} | 5,344 |
| D1 outage | 0.10 | {D2, D4} | 7,000 |
| D3 outage | 0.10 | {D2, D4} | 7,000 |
| Surge plus D2 outage | 0.10 | {D1, D4} | 8,114 |

Value metrics:

| Metric | Value |
| --- | --- |
| WS (wait-and-see) | 6,986.75 |
| RP (stochastic optimum, design {D1, D4}) | 8,537.30 |
| EEV (mean-value design {D2, D4}) | 8,813.65 |
| EVPI = RP − WS | 1,550.55 |
| VSS = EEV − RP | 276.35 |

The extensive-form MIP returns the same optimum (8,537.30) and opens D1 and D4, matching the enumeration. The mean-value design came from solving a deterministic model with expected demand (about 647.9 units in total) and no outages, which gave {D2, D4} at a deterministic cost of 7,092.25.

All 15 designs under four criteria:

| Design | Fixed | Expected cost | Worst case | Max regret | CVaR (80%) |
| --- | --- | --- | --- | --- | --- |
| {D1, D4} | 5,500 | **8,537.3** | 17,310 | 10,310 | 12,712 |
| {D2, D4} | 5,300 | 8,813.6 | 24,433 | 16,319 | 16,129 |
| {D3, D4} | 5,700 | 8,879.9 | 17,510 | 10,510 | 13,016 |
| {D1, D3} | 6,200 | 9,177.4 | 13,110 | 6,110 | 12,975 |
| {D2, D3} | 6,000 | 9,832.6 | 19,882 | 11,768 | 17,176 |
| {D1, D2} | 5,800 | 9,871.2 | 19,864 | 11,750 | 17,067 |
| {D1, D2, D4} | 8,300 | 9,905.0 | 10,914 | **4,108** | **10,543** |
| {D2, D3, D4} | 8,500 | 10,277.7 | 11,322 | 4,428 | 11,010 |
| {D1, D3, D4} | 8,700 | 10,514.1 | **10,871** | 4,692 | 10,871 |
| {D1, D2, D3} | 9,000 | 10,811.6 | 11,496 | 4,936 | 11,358 |
| {D3} | 3,200 | 12,792.1 | 28,000 | 21,000 | 22,541 |
| {D1} | 3,000 | 12,805.0 | 27,800 | 20,800 | 22,432 |
| {D1, D2, D3, D4} | 11,500 | 12,987.4 | 13,671 | 7,236 | 13,463 |
| {D2} | 2,800 | 14,014.5 | 35,040 | 26,926 | 26,736 |
| {D4} | 2,500 | 15,416.5 | 21,633 | 13,808 | 21,633 |

Which design each criterion selects:

| Criterion | Selected design | Value |
| --- | --- | --- |
| Minimum expected cost (stochastic) | {D1, D4} | 8,537.3 |
| Minimum cost at mean inputs (deterministic) | {D2, D4} | 7,092.25 at mean demand, 8,813.65 expected |
| Minimum worst-case cost | {D1, D3, D4} | 10,871 |
| Minimum max regret | {D1, D2, D4} | 4,108 |
| Minimum CVaR (80%) | {D1, D2, D4} | 10,543 |

Scenario costs for selected designs (fixed cost included):

| Design | Base | High demand | Low demand | D1 outage | D3 outage | Surge + D2 outage | Expected |
| --- | --- | --- | --- | --- | --- | --- | --- |
| {D1, D4} (stochastic optimum) | 7,440 | 8,114 | 7,052 | 17,310 | 7,440 | 8,114 | 8,537.3 |
| {D2, D4} (mean-value design) | 7,000 | 7,825 | 6,644 | 7,000 | 7,000 | 24,433 | 8,813.6 |
| {D1, D2, D4} (min regret, CVaR) | 9,740 | 10,172 | 9,452 | 10,000 | 9,740 | 10,914 | 9,905.0 |
| {D1, D3, D4} (min-max cost) | 10,370 | 10,871 | 10,036 | 10,790 | 10,640 | 10,871 | 10,514.1 |
| All four DCs | 12,850 | 13,255 | 12,580 | 13,110 | 12,940 | 13,671 | 12,987.4 |

(svg_diagram) below compares the first, second, and third designs scenario by scenario.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 420" width="700" height="420" font-family="Arial, Helvetica, sans-serif">
<rect width="700" height="420" fill="#ffffff" />
<text x="350" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#222222">Scenario Cost by Network Design (svg_diagram)</text>
<g stroke="#dddddd" stroke-width="1">
<line x1="90" y1="304.4" x2="650" y2="304.4" />
<line x1="90" y1="248.9" x2="650" y2="248.9" />
<line x1="90" y1="193.3" x2="650" y2="193.3" />
<line x1="90" y1="137.8" x2="650" y2="137.8" />
<line x1="90" y1="82.2" x2="650" y2="82.2" />
</g>
<line x1="90" y1="360" x2="650" y2="360" stroke="#444444" stroke-width="1.5" />
<line x1="90" y1="360" x2="90" y2="60" stroke="#444444" stroke-width="1.5" />
<g font-size="11" fill="#444444" text-anchor="end">
<text x="82" y="364">0</text>
<text x="82" y="308">5,000</text>
<text x="82" y="253">10,000</text>
<text x="82" y="197">15,000</text>
<text x="82" y="142">20,000</text>
<text x="82" y="86">25,000</text>
</g>
<text x="20" y="210" text-anchor="middle" font-size="12" fill="#444444" transform="rotate(-90 20 210)">Total cost including fixed (currency units)</text>
<g fill="#3182bd">
<rect x="100" y="277.3" width="22" height="82.7" />
<rect x="191.7" y="269.8" width="22" height="90.2" />
<rect x="283.3" y="281.6" width="22" height="78.4" />
<rect x="375" y="167.7" width="22" height="192.3" />
<rect x="466.7" y="277.3" width="22" height="82.7" />
<rect x="558.3" y="269.8" width="22" height="90.2" />
</g>
<g fill="#e6550d">
<rect x="124" y="282.2" width="22" height="77.8" />
<rect x="215.7" y="273.1" width="22" height="86.9" />
<rect x="307.3" y="286.2" width="22" height="73.8" />
<rect x="399" y="282.2" width="22" height="77.8" />
<rect x="490.7" y="282.2" width="22" height="77.8" />
<rect x="582.3" y="88.5" width="22" height="271.5" />
</g>
<g fill="#31a354">
<rect x="148" y="251.8" width="22" height="108.2" />
<rect x="239.7" y="247.0" width="22" height="113.0" />
<rect x="331.3" y="255.0" width="22" height="105.0" />
<rect x="423" y="248.9" width="22" height="111.1" />
<rect x="514.7" y="251.8" width="22" height="108.2" />
<rect x="606.3" y="238.7" width="22" height="121.3" />
</g>
<g font-size="10" font-weight="bold" fill="#222222" text-anchor="middle">
<text x="386" y="163">17,310</text>
<text x="593.3" y="84">24,433</text>
</g>
<g font-size="11" fill="#222222" text-anchor="middle">
<text x="135" y="376">Base</text>
<text x="226.7" y="376">High</text>
<text x="226.7" y="388">demand</text>
<text x="318.3" y="376">Low</text>
<text x="318.3" y="388">demand</text>
<text x="410" y="376">D1</text>
<text x="410" y="388">outage</text>
<text x="501.7" y="376">D3</text>
<text x="501.7" y="388">outage</text>
<text x="593.3" y="376">Surge +</text>
<text x="593.3" y="388">D2 outage</text>
</g>
<g font-size="10" fill="#555555" text-anchor="middle">
<text x="135" y="404">p = 0.40</text>
<text x="226.7" y="404">p = 0.15</text>
<text x="318.3" y="404">p = 0.15</text>
<text x="410" y="404">p = 0.10</text>
<text x="501.7" y="404">p = 0.10</text>
<text x="593.3" y="404">p = 0.10</text>
</g>
<rect x="94" y="58" width="222" height="62" fill="#ffffff" stroke="#cccccc" />
<rect x="102" y="64" width="12" height="12" fill="#3182bd" />
<text x="120" y="74" font-size="11" fill="#222222">{D1,D4}: minimum expected cost</text>
<rect x="102" y="82" width="12" height="12" fill="#e6550d" />
<text x="120" y="92" font-size="11" fill="#222222">{D2,D4}: mean-value design</text>
<rect x="102" y="100" width="12" height="12" fill="#31a354" />
<text x="120" y="110" font-size="11" fill="#222222">{D1,D2,D4}: min regret and CVaR</text>
</svg>

**Interpreting the results**

- **The mean-value design is fragile.** {D2, D4} is cheapest at mean inputs (fixed cost 5,300) and cheapest in five of six scenarios. When D2 fails during a demand surge, only D4 (capacity 350) remains for 806 units of demand. That leaves 456 units unmet and a cost of 24,433, about 3.5 times its base cost of 7,000.
- **Modeling uncertainty has value, with a limit.** The stochastic optimum {D1, D4} has an expected cost 3.1% lower than the mean-value design (VSS about 276). It still has a weak point: a D1 outage leaves only D4, with 270 units unmet and a cost of 17,310.
- **Redundancy trades expected cost for tail protection.** {D1, D2, D4} costs about 16% more in expectation than the stochastic optimum, but its worst case (10,914) is about 37% lower than that of {D1, D4} and about 55% lower than that of {D2, D4}. Both min-max regret and CVaR select it.
- **Min-max cost can overpay.** {D1, D3, D4} has the lowest worst case (10,871), but only 43 below that of {D1, D2, D4} (about 0.4%), while its expected cost is about 6% higher (10,514.1 against 9,905.0).
- **More is not always better.** Opening all four DCs has the highest worst-case-adjusted cost among the multi-DC designs (expected 12,987.4, max regret 7,236). Added fixed cost outweighs the extra protection.
- **EVPI is a ceiling on information value.** At about 1,550, EVPI is roughly 18% of the stochastic optimum's expected cost, so perfect knowledge of which scenario will occur is worth at most that much.

**Sensitivity to the shortage penalty.** The stochastic optimum and VSS depend on how costly unmet demand is (all other data unchanged):

| Penalty $\pi$ | Stochastic optimum design | Expected cost | Mean-value design | VSS | EVPI |
| --- | --- | --- | --- | --- | --- |
| 8 | {D4} | 5,883.8 | {D4} | 0.0 | 0.1 |
| 15 | {D2, D4} | 7,651.2 | {D2, D4} | 0.0 | 775.9 |
| 25 | {D2, D4} | 8,116.2 | {D2, D4} | 0.0 | 1,142.9 |
| 40 | {D1, D4} | 8,537.3 | {D2, D4} | 276.4 | 1,550.5 |
| 60 | {D1, D4} | 9,077.3 | {D2, D4} | 666.4 | 2,072.5 |
| 100 | {D1, D2, D4} | 9,905.0 | {D2, D4} | 1,698.6 | 2,874.9 |

At low penalties the deterministic design is already optimal (VSS is zero), and VSS grows as shortages become costly.

**Sensitivity to disruption probability** (at $\pi = 40$, shifting probability mass between the base scenario and the three outage-related scenarios in proportion):

| Combined probability of the three outage-related scenarios | Stochastic optimum design | Expected cost |
| --- | --- | --- |
| 0% | {D2, D4} | 7,070.4 |
| 15% | {D2, D4} | 7,942.0 |
| 30% (base case) | {D1, D4} | 8,537.3 |
| 60% | {D1, D4} | 9,591.7 |

Under these data the preferred design switches somewhere between 15% and 30%, so the decision is sensitive to a probability that is hard to estimate. [Inference] Testing a range of probabilities and identifying the switching point is more informative than relying on a single estimate.

### Choosing an Approach

```mermaid
flowchart TD
    A["Identify uncertain parameters and decisions made before they resolve"] --> B{"Reliable probability estimates available?"}
    B -->|"Yes"| C["Build scenarios or sample from distributions"]
    B -->|"No"| D["Define uncertainty sets or plausible scenario ranges"]
    C --> E["Two-stage stochastic program: minimize expected cost"]
    E --> F{"Tail risk or rare disruptions matter?"}
    F -->|"Yes"| G["Add CVaR or regret criteria"]
    F -->|"No"| H["Keep expected-cost design"]
    D --> I["Robust optimization or min-max regret"]
    G --> J["Compare candidate designs across scenarios"]
    H --> J
    I --> J
    J --> K["Test out-of-sample and run sensitivity analysis"]
    K --> L["Select design and define triggers for contingency actions"]
```

### Tiered Supply Chain Considerations

- **Correlated disruptions.** Nodes in different tiers can share a hidden dependency (a common sub-tier supplier, a port, a region). Model such events as joint scenarios, as in the surge-plus-outage scenario above, instead of independent failures.
- **Tier mapping.** Redundancy at Tier-1 does not help if all Tier-1 suppliers depend on the same Tier-2 source. Map dependencies before counting backup options.
- **Demand amplification.** Demand uncertainty typically grows toward upstream tiers, so upstream capacity and inventory buffers must absorb more variability than final-tier forecast error suggests.
- **Contingent flexibility.** Pre-negotiated backup suppliers, surge capacity clauses, and transshipment lanes act as second-stage options and can be valued in the recourse model.
- **Visibility limits.** Tier-2 and Tier-3 risk data are often incomplete. Treat these as wide-range inputs and test sensitivity.

### Practical Guidance

- **Staged commitments.** Where possible, defer or phase decisions (leased space, modular capacity, options on suppliers). Flexibility reduces the cost of being wrong.
- **Use several criteria.** Compare designs on expected cost, worst case, regret, and tail measures, and report the trade-offs, as the table above does.
- **Report the price of robustness.** State how much expected cost a more resilient design adds, and how much tail loss it removes.
- **Validate.** Test shortlisted designs with simulation and stress scenarios outside the optimization set.
- **Set triggers.** Define the observable signals (a supplier's financial warning, a demand run-rate) that would activate contingency actions.

### Common Pitfalls

| Pitfall | Consequence and remedy |
| --- | --- |
| Planning on mean values only | Fragile designs; evaluate across scenarios and compute VSS |
| Too few or unrepresentative scenarios | Overfitting; add out-of-sample tests |
| Treating probabilities as precise | Hidden sensitivity; run ranges and find switching points |
| Ignoring correlation between events | Understated tail risk; model joint scenarios |
| Optimizing expected cost alone | Ignores rare severe events; add CVaR or regret criteria |
| Over-conservative robust sets | Expensive designs; calibrate the budget $\Gamma$ and report the price of robustness |
| Unrealistic shortage or penalty cost | Distorted results; test a range |
| Modeling recourse that is not actually possible | Overstated resilience; confirm that second-stage actions exist in practice |
| Forgetting the size of the model | Intractable MIPs; use decomposition, sampling, or scenario reduction |

**Conclusion**

Network design under uncertainty replaces a single forecast with a set of futures and evaluates each design across all of them. In the worked example, the cheapest design at mean inputs failed badly under one combined event, the stochastic optimum improved expected cost but kept a different weakness, and the more redundant design gave up about 16% of expected cost to cut the worst case by roughly 37% to 55%. No single criterion decides the choice. The practical approach is to compare designs under expected cost, worst-case, regret, and tail measures, test sensitivity to the least certain inputs, and treat flexibility as part of the design.

**Related Topics**

- Stochastic programming decomposition (Benders and L-shaped methods)
- Sample average approximation and scenario reduction techniques
- Conditional value at risk and risk-averse optimization
- Robust and adjustable robust optimization
- Supply chain resilience metrics (time to recover, time to survive)
- Supplier diversification and dual-sourcing strategy
- Real options and staged capacity investment
- Multi-echelon inventory under demand and lead-time uncertainty