## Maintenance Optimization and Spare Parts Planning


### Introduction and Scope

In a Cyber-Physical System (CPS), condition monitoring and prognostics produce information: health indicators, risk scores, and Remaining Useful Life (RUL) forecasts. Maintenance optimization turns that information into decisions: what to maintain, when, with which crew, and with which parts. Spare parts planning ensures the physical resources needed for those decisions are available at the right place and time without tying up excessive capital.

Two refreshers on concepts used throughout:

- **Remaining Useful Life (RUL):** the time from the present until an asset reaches End of Life (EOL), $\text{RUL}(t)=T-t$, represented as a probability distribution conditioned on observed data and an assumed future load.
- **Health Indicator (HI):** a scalar or low-dimensional quantity derived from sensor data that tracks progression from healthy operation toward failure.

Maintenance decisions trade off three competing costs: the cost of *unused life* (replacing too early), the cost of *failure* (replacing too late, with downtime, damage, and safety consequences), and the cost of *maintenance resources* (labor, parts, tooling, access). Spare parts planning adds a fourth: the cost of *holding inventory* versus the cost of *stockouts*.

**Key Points**

- Maintenance strategies form a spectrum: corrective, preventive (time- or usage-based), condition-based (CBM), predictive (PdM), and prescriptive. Each suits different failure behaviors and cost structures.
- Optimal decisions are usually *quantiles or risk thresholds* of a predictive distribution, not point estimates. The critical ratio $c_e/(c_e+c_l)$ links cost asymmetry to the quantile of RUL at which to act.
- Prognostic output drives spare demand. Failure forecasts per part number, with uncertainty, convert into stocking levels through inventory models.
- Maintenance and spares must be optimized jointly: policies that are optimal under unlimited parts can be infeasible or expensive when lead times and stock constraints are binding.
- Models are only as good as their cost, lead-time, and failure-data inputs. Sensitivity analysis and continuous feedback from outcomes are part of the design.

### Position in the CPS and Industry 4.0 Architecture

ISO 13374 and MIMOSA OSA-CBM define a layered processing chain whose last block, Advisory Generation, is where maintenance optimization operates. In an Industry 4.0 plant the advisory layer connects to the Computerized Maintenance Management System (CMMS) or Enterprise Asset Management (EAM) system, Manufacturing Execution System (MES), Enterprise Resource Planning (ERP) for inventory and procurement, and often the digital twin for what-if analysis.

```mermaid
flowchart LR
    A["Sensors and edge analytics: HI, anomalies"] --> B["Prognostics: RUL distributions, failure risk"]
    B --> C["Maintenance optimizer: timing, grouping, resource-constrained scheduling"]
    B --> D["Spare parts planner: demand forecast per part"]
    C --> E["Work orders in CMMS/EAM"]
    D --> F["Inventory policy: reorder points, order quantities, pooling"]
    F --> G["ERP: procurement, suppliers, warehouses"]
    E --> H["MES: production schedule and downtime windows"]
    G --> C
    H --> C
    E --> I["Execution and outcome logging: failures, repairs, parts used"]
    I --> B
    I --> D
```

| Layer | Maintenance and spares role |
| --- | --- |
| Edge | Local risk triggers, safe-state actions (derating, protective stop) |
| Fog / plant server | Per-asset RUL, plant-level schedule optimization, digital-twin what-if runs |
| Cloud | Fleet-level failure forecasting, multi-site inventory optimization, policy learning |
| Enterprise (CMMS, ERP, MES) | Work-order lifecycle, purchasing, warehouse transactions, production-window coordination |

### Maintenance Strategies

| Strategy | Trigger | Strengths | Weaknesses | Best fit |
| --- | --- | --- | --- | --- |
| Corrective (run-to-failure) | Failure | No monitoring cost, zero unused life | Unplanned downtime, secondary damage, safety risk | Low-consequence, cheap, redundant items |
| Preventive, time-based | Fixed calendar or age | Simple, plannable | Early replacement, doesn't catch early failures | Increasing hazard with predictable wear-out |
| Preventive, usage-based | Hours, cycles, distance | Tracks the real wear driver | Ignores unit-to-unit variability | Usage-driven wear |
| Condition-based (CBM) | Measured condition crosses a threshold | Acts on actual state | Needs sensing, threshold design | Detectable degradation |
| Predictive (PdM) | Forecast of RUL or failure risk | Optimizes timing and parts lead time | Needs validated prognostics | Assets with informative signals and costly failure |
| Prescriptive | Optimization over forecasts, resources, constraints | Recommends actions, not just alerts | Complex, depends on all upstream models | Fleets with shared crews, parts, and downtime windows |
| Opportunistic | Another stop or failure provides a window | Reduces setup and downtime costs | Needs coordination logic | Multi-component systems with high access costs |
| Reliability-Centered Maintenance (RCM) | Failure-mode analysis (FMEA/FMECA) selects the strategy per mode | Matches strategy to consequence | Analysis effort | Safety-critical and complex systems |

Selection logic: for failure modes with a constant hazard, age-based preventive maintenance does not pay (replacement does not reduce failure probability), so inspection, redundancy, or corrective maintenance applies. For increasing-hazard modes with detectable precursors, CBM or PdM is typically most economical. For hidden failures (protective devices that fail silently), the failure-finding interval is the lever.

```mermaid
flowchart TD
    A["Failure mode identified (FMEA)"] --> B{"Safety or environmental consequence?"}
    B -- Yes --> C["Eliminate, redesign, or enforce preventive and monitored controls"]
    B -- No --> D{"Hidden failure?"}
    D -- Yes --> E["Failure-finding inspection interval"]
    D -- No --> F{"Increasing hazard?"}
    F -- No --> G["Corrective or inspection-based"]
    F -- Yes --> H{"Detectable precursor with adequate warning time?"}
    H -- Yes --> I["CBM or PdM with RUL-based triggers"]
    H -- No --> J["Age or usage-based preventive replacement"]
```

### Cost Structure and Decision Quantities

A defensible optimization starts with an explicit cost model.

| Cost element | Examples |
| --- | --- |
| Preventive action cost $c_p$ | Planned labor, parts, planned downtime |
| Failure (corrective) cost $c_f$ | Unplanned downtime, scrap, secondary damage, expedited parts, safety or environmental consequences |
| Inspection cost $c_i$ | Technician time, shutdown for access |
| Downtime cost rate $c_d$ | Lost throughput, penalties, restart losses |
| Holding cost $h$ | Capital, storage, obsolescence, insurance, per part per unit time |
| Ordering cost $K$ | Administrative and shipping cost per order |
| Shortage (stockout) cost $\pi$ | Extended downtime waiting for a part, expedite premium |
| Setup / access cost | Shared cost recoverable when several tasks are combined |

Typically $c_f\gg c_p$, and the ratio $c_f/c_p$ drives how early to act. Failure costs may be nonlinear (a failure during a peak production period costs far more than during a scheduled stop), so downtime cost should be modeled as a function of time.

**Expected cost under an RUL distribution.** Let $R$ be the true remaining life with predictive CDF $F_R$, and let $\tau$ be the planned time until intervention. With earliness cost $c_e$ per unit of unused life and lateness cost $c_l$ per unit of time beyond failure:

$$J(\tau)=c_e\,\mathbb{E}\left[(R-\tau)^{+}\right]+c_l\,\mathbb{E}\left[(\tau-R)^{+}\right]$$

Setting $dJ/d\tau=0$ gives the critical-ratio (newsvendor) rule:

$$F_R(\tau^{*})=\frac{c_e}{c_e+c_l}$$

so the optimal intervention time is a **quantile** of the RUL distribution. If lateness is far more expensive than earliness, $\tau^{*}$ falls in the lower tail (for example the 5th percentile). The rule requires a calibrated forecast: a miscalibrated distribution yields systematically poor decisions even under a correct cost model.

**Risk-threshold form.** When a lead time $\tau_{lead}$ is needed to mobilize parts and crew:

$$\text{intervene when}\quad P(\text{RUL}\le\tau_{lead}\mid\text{data})\ge p^{*},\qquad p^{*}\approx\frac{c_p}{c_f}\ \ \text{(one-period approximation)}$$

### Classical Preventive Maintenance Optimization

#### Age Replacement

Replace at age $\tau$ (preventively) or at failure, whichever occurs first. With lifetime reliability function $S(t)$ and CDF $F(t)$, the long-run cost rate is

$$C(\tau)=\frac{c_p\,S(\tau)+c_f\,F(\tau)}{\int_0^{\tau}S(t)\,dt}$$

A finite optimum $\tau^{*}$ exists when the hazard rate is sufficiently increasing. For a Weibull lifetime this requires shape $\beta>1$. For $\beta\le1$, preventive age-based replacement does not reduce cost.

#### Block Replacement

Replace at fixed calendar intervals $T_b$ regardless of age, plus at failures in between:

$$C(T_b)=\frac{c_p+c_f\,M(T_b)}{T_b}$$

where $M(T_b)$ is the renewal function. It is administratively simple and suited to groups of identical items (for example lamps, filters), but it replaces young items wastefully.

#### Periodic Inspection and Failure-Finding

For a failure mode that can be detected by inspection at interval $\Delta$, with a detectable-defect delay-time distribution, the cost rate balances inspection cost against the cost of undetected failures. The **delay-time model** treats the failure process as two stages: defect initiation (time $u$ after installation) and failure after a delay $h$. The choice of $\Delta$ trades inspection cost against the probability that a defect progresses to failure before the next inspection. For hidden failures with constant failure rate $\lambda$ and test interval $\Delta$ (short interval, perfect test), the average unavailability is approximately $\lambda\Delta/2$, which is the basis for failure-finding intervals in protection systems. Safety standards (for example IEC 61508 and IEC 61511 for functional safety) prescribe their own calculation procedures and requirements for such devices.

#### Imperfect Maintenance

When repair restores a unit only partially, the virtual-age (Kijima) models represent post-repair age as $v_k=v_{k-1}+q\,x_k$ (Type I) with rejuvenation parameter $q\in[0,1]$: $q=0$ is perfect repair and $q=1$ is minimal repair ("as bad as old"). Optimal policies then involve a limited number of repairs before replacement.

**Example**

```python
import numpy as np
from scipy.optimize import minimize_scalar
from scipy.integrate import quad
from math import lgamma, exp

def weibull_S(t, eta, beta):
    return np.exp(-(t / eta) ** beta)

def age_replacement_rate(tau, eta, beta, cp, cf):
    denom, _ = quad(weibull_S, 0.0, tau, args=(eta, beta))
    S = weibull_S(tau, eta, beta)
    return (cp * S + cf * (1.0 - S)) / denom

def optimal_age(eta, beta, cp, cf, upper_mult=5.0):
    res = minimize_scalar(lambda t: age_replacement_rate(t, eta, beta, cp, cf),
                          bounds=(1e-3 * eta, upper_mult * eta), method="bounded")
    return res.x, res.fun

def run_to_failure_rate(eta, beta, cf):
    mttf = eta * exp(lgamma(1.0 + 1.0 / beta))
    return cf / mttf

eta, cp, cf = 1000.0, 1.0, 10.0
for beta in (1.0, 1.5, 2.5, 4.0):
    tau, rate = optimal_age(eta, beta, cp, cf)
    rtf = run_to_failure_rate(eta, beta, cf)
    print(f"beta={beta}: tau*={tau:7.0f} h, PM rate={rate:.5f}, run-to-failure rate={rtf:.5f}")
```

**Output**

For $\beta=1$ the optimum drifts to the upper search bound and the preventive rate is no better than run-to-failure, confirming that age replacement does not pay under constant hazard. As $\beta$ increases, the optimal age moves below the characteristic life and the savings relative to run-to-failure grow. Exact numbers depend on the optimizer and are illustrative.

### Condition-Based and Predictive Maintenance Optimization

#### Threshold-Based CBM Policy

Define a degradation process $X(t)$ with preventive threshold $\xi$ and failure threshold $w$ ($\xi<w$). Inspect at interval $\Delta$, replace if $X>\xi$, and the policy parameters $(\xi,\Delta)$ are optimized to minimize long-run cost rate:

$$\min_{\xi,\Delta}\ \ C(\xi,\Delta)=\frac{\mathbb{E}[\text{cost per renewal cycle}]}{\mathbb{E}[\text{cycle length}]}$$

With a Gamma or Wiener degradation process the cycle quantities can be derived analytically or estimated by simulation. A lower $\xi$ wastes life but reduces failure risk, and a shorter $\Delta$ costs more inspection but gives tighter control. The optimum depends on the degradation rate, noise, and the cost ratio, and results are sensitive to the process model assumptions.

#### Predictive Maintenance with RUL Distributions

For an asset with posterior RUL distribution from a prognostic model, the decision at each update is to *act now*, *defer to a later window*, or *keep monitoring*. The decision combines:

1. The critical-ratio quantile $F_R^{-1}\!\left(\frac{c_e}{c_e+c_l}\right)$.
2. The earliest feasible execution time (parts availability, crew, production window), $t_{feas}$.
3. The next available maintenance window $t_{win}$.

Schedule at the window $t_{win}\ge t_{feas}$ that minimizes expected cost, and escalate to an earlier or emergency action when the quantile falls before $t_{feas}$. If $t_{feas}$ exceeds the lower RUL quantile, the shortfall is a signal that either inventory or crew availability is the binding constraint.

#### Markov Decision Process Formulation

Condition-based maintenance can be framed as an MDP with states $s$ (discretized health, age, possibly parts availability), actions $a\in\{\text{do nothing},\text{inspect},\text{repair},\text{replace}\}$, transition probabilities $P(s'\mid s,a)$ estimated from degradation models, and costs $c(s,a)$. The optimal value function satisfies the Bellman equation

$$V(s)=\min_{a}\left\{c(s,a)+\gamma\sum_{s'}P(s'\mid s,a)\,V(s')\right\}$$

for discount factor $\gamma\in(0,1)$ (or an average-cost version). Under monotone transitions and costs, optimal policies are often of control-limit (threshold) type, which is convenient to implement and explain [Inference]. Partial observability (health measured with noise) leads to POMDPs, and large fleets are commonly addressed with approximate dynamic programming or reinforcement learning, with the caution that learned policies must be validated in simulation (ideally with a digital twin) before deployment.

**Example**

```python
import numpy as np

def solve_cbm_mdp(n_states=8, p_deg=0.25, c_pm=1.0, c_fail=12.0, c_ins=0.1,
                  gamma=0.97, iters=2000):
    """
    States 0..n-1 = health levels (n-1 = failed). Actions: 0=wait, 1=replace (resets to 0).
    Degradation moves one level up with probability p_deg per period.
    Cost: waiting costs c_ins (monitoring) and c_fail on entering failed state; replace costs c_pm.
    """
    n = n_states
    P = np.zeros((2, n, n))
    for s in range(n):
        up = min(s + 1, n - 1)
        P[0, s, s] += 1.0 - p_deg
        P[0, s, up] += p_deg
        P[1, s, 0] = 1.0
    P[0, n - 1, :] = 0.0
    P[0, n - 1, n - 1] = 1.0                       # failed state absorbs until replaced
    C = np.zeros((2, n))
    C[0, :] = c_ins
    C[0, n - 1] = c_fail                           # downtime cost each period when failed
    C[1, :] = c_pm
    C[1, n - 1] = c_pm + c_fail                    # corrective replacement costs more
    V = np.zeros(n)
    for _ in range(iters):
        Q = C + gamma * (P @ V)                    # shape (2, n)
        V_new = Q.min(axis=0)
        if np.max(np.abs(V_new - V)) < 1e-10:
            V = V_new
            break
        V = V_new
    policy = (C + gamma * (P @ V)).argmin(axis=0)
    return V, policy

V, pol = solve_cbm_mdp()
print("Policy (0=wait, 1=replace) by health level:", pol)
```

**Output**

The computed policy is of control-limit type: wait at low degradation levels and replace once the health level reaches a threshold below the failed state. The threshold level moves earlier when the failure cost or degradation probability increases. Values depend on the illustrative cost and transition parameters.

### Multi-Component and Fleet Maintenance Optimization

#### Economic and Structural Dependence

| Dependence | Description | Optimization consequence |
| --- | --- | --- |
| Economic | Shared setup, access, or downtime cost when tasks are combined | Group tasks, opportunistic maintenance |
| Structural | Components physically coupled, so one cannot be serviced without disassembling another | Replace together |
| Stochastic | Failure of one affects degradation or failure of others | Joint degradation models, load-sharing |
| Resource | Shared crews, tools, parts, and cranes | Resource-constrained scheduling |

#### Maintenance Grouping

For tasks $i$ with individually optimal execution times $t_i^{*}$, setup cost $S$ saved per grouped execution, and a penalty $\phi_i(t-t_i^{*})$ for deviating from the optimum (early use wastes life, late use increases risk), choose group execution times $\{g_k\}$ to minimize total cost:

$$\min\ \sum_k S+\sum_i\phi_i\big(g_{k(i)}-t_i^{*}\big)$$

The deviation penalty can be derived from the cost-rate curve of each task around its optimum, and in practice it is often quadratic near $t_i^{*}$. Grouping is solved with dynamic programming over sorted tasks (when the groups are intervals on the time line) or mixed-integer programming for larger instances. Predictive information moves the $t_i^{*}$ dynamically, so a **rolling-horizon** approach re-solves the grouping at each prognostic update.

#### Scheduling with Resource Constraints

Let $x_{it}\in\{0,1\}$ indicate that task $i$ starts at period $t$. A typical mixed-integer program:

$$\min\ \sum_{i,t}\left[\text{cost}_i(t)\right]x_{it}+\sum_{t}c_d\,\text{down}_t$$

subject to:

- each task scheduled once: $\sum_t x_{it}=1$,
- crew capacity: $\sum_i\sum_{s=t-d_i+1}^{t}r_{i}\,x_{is}\le\text{Crew}_t$,
- production windows: tasks needing a stop only scheduled in allowed periods,
- parts availability: $x_{it}=0$ before the part's expected arrival,
- precedence and safety constraints.

The cost function $\text{cost}_i(t)$ is derived from the RUL distribution, for example $c_e\,\mathbb{E}[(R_i-t)^+]+c_l\,\mathbb{E}[(t-R_i)^+]$ evaluated at each candidate period.

**Example**

```python
import numpy as np
from scipy.optimize import linprog

def schedule_tasks(rul_samples, c_e, c_l, durations, crew_cap, horizon, allowed=None):
    """
    Assign each task one start period minimizing expected earliness/lateness cost under
    crew capacity per period. Binary program solved with scipy MILP (integrality).
    rul_samples: list of arrays (Monte Carlo RUL in periods) per task.
    """
    from scipy.optimize import milp, LinearConstraint, Bounds
    n = len(rul_samples)
    T = horizon
    cost = np.zeros((n, T))
    for i, r in enumerate(rul_samples):
        for t in range(T):
            cost[i, t] = c_e * np.mean(np.maximum(r - t, 0.0)) + c_l * np.mean(np.maximum(t - r, 0.0))
    if allowed is not None:
        cost[~allowed] = 1e9                                # forbid periods outside windows
    c = cost.ravel()
    A_assign = np.zeros((n, n * T))
    for i in range(n):
        A_assign[i, i * T:(i + 1) * T] = 1.0
    A_cap = np.zeros((T, n * T))
    for t in range(T):
        for i in range(n):
            for s in range(max(0, t - durations[i] + 1), t + 1):
                A_cap[t, i * T + s] = 1.0
    cons = [LinearConstraint(A_assign, 1.0, 1.0),
            LinearConstraint(A_cap, 0.0, crew_cap)]
    res = milp(c, constraints=cons, integrality=np.ones(n * T), bounds=Bounds(0, 1))
    x = res.x.reshape(n, T).round().astype(int)
    return x.argmax(axis=1), res.fun

rng = np.random.default_rng(4)
ruls = [rng.gamma(shape=9.0, scale=s, size=2000) for s in (1.2, 1.5, 2.0, 1.0)]  # RUL samples in periods
start, total = schedule_tasks(ruls, c_e=1.0, c_l=8.0, durations=[2, 2, 3, 1],
                              crew_cap=2, horizon=20)
print("Start periods per task:", start, " expected cost:", round(total, 2))
```

The program shows the structure rather than a production solver. Real deployments use dedicated solvers (for example CP-SAT, Gurobi, or HiGHS) and add the production, parts, and safety constraints listed above. Runtime scales with tasks times periods, so decomposition or rolling horizons are used for large fleets.

### Spare Parts Planning

#### Spare Parts Demand Characteristics

Spare parts demand differs from ordinary inventory demand. It is often *intermittent* (many periods with zero demand), *lumpy*, driven by the installed base and failure behavior, and linked to maintenance policy. Classification helps select forecasting and stocking methods.

| Demand class (Syntetos–Boylan) | ADI (average inter-demand interval) | $CV^2$ (squared coefficient of variation of demand size) | Typical method |
| --- | --- | --- | --- |
| Smooth | $<1.32$ | $<0.49$ | Exponential smoothing |
| Erratic | $<1.32$ | $\ge0.49$ | Smoothing with variance buffers |
| Intermittent | $\ge1.32$ | $<0.49$ | Croston/SBA |
| Lumpy | $\ge1.32$ | $\ge0.49$ | Bootstrap, empirical distributions, installed-base methods |

Parts can also be classified by criticality (VED: vital, essential, desirable), value (ABC), and demand frequency (FSN: fast, slow, non-moving). VED and ABC combined drive policy: vital, expensive, slow-moving parts often justify pooling, repair loops, or supplier-managed stock, while cheap, fast-moving parts follow standard reorder policies.

#### Demand Forecasting Methods

| Method | Principle | Notes |
| --- | --- | --- |
| Croston | Separately smooth demand size and inter-demand interval | Biased upward, Syntetos–Boylan Approximation (SBA) corrects with factor $(1-\alpha/2)$ |
| TSB (Teunter–Syntetos–Babai) | Smooth demand *probability* each period, so it can decay for obsolete parts | Better for items with declining demand |
| Bootstrap / empirical lead-time demand | Resample historical demand over lead time | Distribution-free |
| Installed-base / failure-driven | Demand = $\sum_i$ failure probability of unit $i$ over the horizon | Uses survival or RUL models |
| Prognostics-driven | Demand derived from per-asset RUL distributions and planned replacements | Largest benefit where RUL forecasts are calibrated |

**Failure-driven demand.** If unit $i$ of age $a_i$ has conditional cumulative hazard increment $H_i(a_i+\tau)-H_i(a_i)$ over a lead time $\tau$, the expected number of replacements is $\Lambda=\sum_i\left[H_i(a_i+\tau)-H_i(a_i)\right]$. The count is approximately Poisson if failures are rare and independent. Using the Poisson-binomial distribution (sum of independent Bernoulli failures with different probabilities) is more exact for a small number of units. When failures cluster (shared environment or common cause), the Poisson assumption is optimistic and a negative-binomial or scenario model is safer.

With prognostics, demand has two components: *predicted preventive replacements* (timing from RUL quantiles, quite predictable) and *residual unpredicted failures* (modeled statistically). Mixing them improves stock accuracy and shifts purchases from emergency to planned.

#### Inventory Policies

| Policy | Rule | Typical use |
| --- | --- | --- |
| $(s,Q)$ continuous review | Order $Q$ when inventory position reaches reorder point $s$ | Moderate-demand parts |
| $(S-1,S)$ base stock | Order one replacement for every part consumed | Slow-moving, expensive, critical parts |
| $(R,S)$ periodic review | Every $R$ periods order up to $S$ | Coordinated ordering across many items |
| $(s,S)$ | Order up to $S$ when position falls to $s$ | Lumpy demand |
| Min-max with safety stock | Maintain stock between bounds | Simple operations |

**Inventory position** $=$ on hand $+$ on order $-$ backorders.

**Economic Order Quantity (EOQ)** for steady demand rate $D$, ordering cost $K$, and holding cost $h$ per unit per year:

$$Q^{*}=\sqrt{\frac{2KD}{h}}$$

EOQ is rarely the main driver for slow-moving spares, where the order quantity is often 1 and the question is the base-stock level.

**Reorder point with safety stock.** With lead-time demand mean $\mu_L$ and standard deviation $\sigma_L$:

$$s=\mu_L+z\,\sigma_L,\qquad z=\Phi^{-1}(\text{service level})$$

The normal approximation fails for low-volume parts, so use Poisson or compound-Poisson distributions for lead-time demand.

**Base-stock level for slow-moving parts.** With Poisson lead-time demand of mean $\Lambda$, the fill rate (probability a demand is met from stock) for base stock $S$ is approximately $P(\text{Poisson}(\Lambda)\le S-1)$ (PASTA property, one-for-one replenishment), and the cycle service level (probability of no stockout during lead time) is $P(\text{Poisson}(\Lambda)\le S)$. Backorder cost minimization gives the critical-ratio condition

$$P\left(D_L\le S^{*}\right)\ge\frac{\pi}{\pi+h\,T_c}$$

where $T_c$ is the reference period over which $h$ is charged, and the exact form depends on how shortage and holding costs are defined. Define the cost basis explicitly before applying any formula.

**Example**

```python
import numpy as np
from scipy.stats import poisson, norm
from scipy.optimize import minimize_scalar

def base_stock_for_service(lam, target):
    """Smallest S with P(Poisson(lam) <= S) >= target (cycle service level)."""
    return int(poisson.ppf(target, lam))

def expected_backorders(S, lam):
    """E[(D - S)^+] for Poisson lead-time demand."""
    k = np.arange(S + 1, int(lam + 12 * np.sqrt(lam + 1)) + 20)
    return float(np.sum((k - S) * poisson.pmf(k, lam)))

def expected_on_hand(S, lam):
    """E[(S - D)^+]."""
    k = np.arange(0, S + 1)
    return float(np.sum((S - k) * poisson.pmf(k, lam)))

def optimal_base_stock(lam, h, pi, s_max=200):
    """Minimize h*E[on hand] + pi*E[backorders] per reference period."""
    best = min(range(s_max), key=lambda S: h * expected_on_hand(S, lam) + pi * expected_backorders(S, lam))
    return best

def eoq(D, K, h):
    return float(np.sqrt(2.0 * K * D / h))

def reorder_point_normal(mu_L, sigma_L, service):
    return mu_L + norm.ppf(service) * sigma_L

# Failure-driven demand from conditional Weibull hazard increments over a lead time
def installed_base_demand(ages, eta, beta, lead):
    H = lambda t: (t / eta) ** beta
    return float(np.sum([H(a + lead) - H(a) for a in ages]))

ages = np.random.default_rng(2).uniform(200, 900, 40)       # operating hours of 40 installed units
lam = installed_base_demand(ages, eta=1000.0, beta=2.5, lead=100.0)
print(f"Expected failures in lead time: {lam:.2f}")
print("Base stock for 95% cycle service:", base_stock_for_service(lam, 0.95))
print("Cost-optimal base stock (h=1, pi=40):", optimal_base_stock(lam, h=1.0, pi=40.0))
print("EOQ example:", round(eoq(D=1200, K=50, h=4), 1))
```

**Output**

The expected number of failures during the lead time is of order a few units for this fleet, and the Poisson quantile yields a small integer base stock. The cost-optimal level rises as the shortage-to-holding cost ratio increases. Values depend on the random ages and are illustrative.

#### Intermittent Demand Forecasting

**Example**

```python
import numpy as np

def croston(demand, alpha=0.1, sba=True):
    """Croston / SBA forecast of demand per period for intermittent series."""
    d = np.asarray(demand, float)
    nz = np.flatnonzero(d > 0)
    if len(nz) == 0:
        return 0.0
    z = d[nz[0]]                      # smoothed size
    p = float(nz[0] + 1)              # smoothed interval
    q = 1
    for t in range(nz[0] + 1, len(d)):
        if d[t] > 0:
            z = z + alpha * (d[t] - z)
            p = p + alpha * (q - p)
            q = 1
        else:
            q += 1
    f = z / p
    return f * (1 - alpha / 2.0) if sba else f

def tsb(demand, alpha=0.1, beta=0.1):
    """Teunter-Syntetos-Babai: probability and size updated separately; probability decays on zero periods."""
    d = np.asarray(demand, float)
    prob = float((d > 0).mean())
    size = d[d > 0].mean() if (d > 0).any() else 0.0
    for x in d:
        prob = prob + beta * ((x > 0) - prob)
        if x > 0:
            size = size + alpha * (x - size)
    return prob * size
```

Forecast accuracy for intermittent items should be measured with metrics that handle zeros (for example scaled errors such as MASE or RMSSE, or pinball and CRPS for probabilistic forecasts), because percentage errors are undefined or misleading when actuals are zero.

### Joint Optimization of Maintenance and Spares

Maintenance policy and inventory interact: a replacement age policy generates the demand process, and stock availability delays maintenance, increasing failure risk. Ignoring the coupling can give an *infeasible* or *costly* schedule.

**Key interaction effects**

| Interaction | Effect |
| --- | --- |
| Lead time versus RUL quantile | If the parts lead time exceeds the lower RUL quantile, the part must be stocked or expedited, otherwise failure is likely before replacement |
| Predictive maintenance reduces demand uncertainty | Planned replacements allow just-in-time delivery, lowering required safety stock |
| Stockout delays maintenance | The effective replacement time becomes $\tau+\text{delay}$, raising failure probability |
| Part cannibalization and repair loops | Repairable parts return to stock after a turnaround time, so stock depends on repair capacity |
| Shared parts across assets | Pooling stock reduces total inventory for the same service level |

**Joint cost-rate sketch (age policy with finite stock).** For replacement age $\tau$, expected failures per period $\lambda(\tau)$ from the renewal process, base stock $S$, and stockout probability $B(S,\lambda(\tau)L)$ for lead time $L$, one minimizes total cost per time over $(\tau,S)$:

$$C(\tau,S)=C_{maint}(\tau)+h\,\mathbb{E}[\text{on hand}\mid S,\lambda(\tau)]+\pi\,\mathbb{E}[\text{backorders}\mid S,\lambda(\tau)]+c_d\,\mathbb{E}[\text{extra downtime due to stockouts}]$$

The coupling makes the optimal $\tau$ later when stock is scarce (replacing earlier creates more demand on scarce stock) and earlier when parts are plentiful. In practice, the problem is solved by simulation-based optimization or by a two-stage sequential approach with iteration between the maintenance and inventory models.

### Multi-Echelon, Pooling, and Repairable Spares

**Multi-echelon systems** hold stock at several levels (central depot, regional warehouses, on-site cribs). METRIC-type models (Multi-Echelon Technique for Recoverable Item Control), used widely in military and aerospace logistics, optimize the allocation of repairable spares across echelons to minimize expected backorders subject to budget. The core idea is to approximate depot and base pipelines as Poisson (or Palm's theorem for $M/G/\infty$ queues): with demand rate $\lambda$ and mean repair turnaround time $\text{TAT}$, the number of units in the repair pipeline is Poisson with mean $\lambda\cdot\text{TAT}$, so a stock of $S$ units covers demand with probability $P(\text{Poisson}(\lambda\cdot\text{TAT})\le S-1)$ for one-for-one replenishment.

**Pooling.** Pooling the stock of $m$ sites with equal independent demand reduces required safety stock roughly in proportion to $\sqrt{m}$ for the normal approximation (risk pooling), at the price of longer transport times when a site must draw from a distant location. Lateral transshipments between sites provide part of the pooling benefit at lower cost.

**Repairable parts.** Rotable parts (gearboxes, drives, pumps) are removed, repaired, and returned. The relevant parameters are condemnation rate (fraction that cannot be repaired), repair turnaround time, and repair capacity. Stock levels need to cover the repair pipeline and the condemned fraction, which must be replaced by new purchases.

**Consignment and supplier-managed inventory.** Vendors hold stock at the customer site and invoice on use. This shifts holding cost, and contracts typically include service-level penalties. Performance-based and availability-based contracts (power-by-the-hour style) make the supplier responsible for reliability and parts, creating an incentive to share condition data in the Industry 4.0 data space.

**Additive manufacturing of spares.** On-demand 3D-printed spare parts can replace stocking for selected geometries and materials, lowering inventory at the cost of qualification effort, per-unit cost, and quality assurance. Whether it is economical depends on part, material, certification requirements, and lead time, so each case needs its own validation.

### Handling Uncertainty and Robustness

| Uncertainty source | Treatment |
| --- | --- |
| RUL forecast error | Use full distributions, check coverage and calibration on held-out units |
| Cost parameters (especially failure and downtime costs) | Sensitivity analysis, scenario sets, robust optimization |
| Lead-time variability | Model lead time as a distribution, use safety lead-time buffers |
| Demand intermittency | Bootstrap or compound distributions rather than normal approximation |
| Supplier reliability and disruptions | Multi-sourcing, safety stock for critical parts, dual-supplier policies |
| Model-form error | Ensembles of degradation models, stress-test policies against alternative models |
| Data errors in CMMS and ERP | Data reconciliation, audit samples |

**Stochastic programming and robust methods.** Two-stage stochastic programs decide the here-and-now stock level (first stage) before observing failures, then schedule recourse actions (expedite, cannibalize, emergency repair) after the failures are revealed (second stage). Chance constraints enforce $P(\text{stockout})\le\epsilon$. Distributionally robust formulations hedge against misspecification of the demand distribution. Their price is conservatism, and the level should be set from the consequence of the failure.

**Value of information.** The benefit of prognostics can be quantified by comparing expected cost with and without the forecast: $\text{VoI}=C_{no\ forecast}-C_{forecast}$. This provides the economic justification for sensors, analytics, and integration effort, and it saturates when forecast quality is already good relative to decision granularity.

### Performance Measures and KPIs

| KPI | Definition | Notes |
| --- | --- | --- |
| Overall Equipment Effectiveness (OEE) | Availability × Performance × Quality | Maintenance affects availability mainly |
| Availability | $A=\dfrac{\text{uptime}}{\text{uptime}+\text{downtime}}$ | Inherent versus operational variants |
| MTBF, MTTR | Mean time between failures, mean time to repair | MTBF is meaningful only for non-trending processes |
| Planned maintenance percentage (PMP) | Planned work hours / total maintenance hours | Indicator of reactive versus proactive balance |
| Schedule compliance | Planned tasks completed as scheduled | Execution discipline |
| Unused life ratio | Remaining life at replacement / expected life | Cost of early replacement |
| Prediction hit rate / lead time | Proportion of failures preceded by a timely alert, and warning time | Prognostics quality in operation |
| False alarm rate | Alerts without confirmed degradation | Drives crew trust and wasted work |
| Fill rate | Fraction of part demands met from stock | Parts availability |
| Cycle service level | Probability of no stockout in a replenishment cycle | Differs from fill rate |
| Inventory turnover | Annual consumption / average inventory value | Slow-moving spares naturally have low turnover |
| Stockout downtime | Downtime hours caused by waiting for parts | Direct link between inventory and production |
| Total cost of maintenance | Labor, parts, downtime, inventory holding | Compare strategies on the same cost basis |
| Maintenance cost as share of asset replacement value | Cost / replacement value | Benchmarked across sectors, with values varying widely by industry |

Mix leading indicators (compliance, planned share) with lagging ones (downtime, cost). Targets should follow from the optimization, not the other way round, and benchmark numbers from other sites need careful comparison of definitions.

### Deployment in Industry 4.0 Systems

**Data integration**

| Source | Content | Used for |
| --- | --- | --- |
| CMMS/EAM | Work orders, failure codes, labor hours, parts used | Failure and cost data, closed-loop feedback |
| ERP | Stock levels, lead times, suppliers, prices, purchase orders | Inventory models, procurement |
| MES / production planning | Schedules, downtime windows, order priorities | Maintenance windows, downtime cost |
| SCADA / historians | Usage and operating profiles | Wear drivers, load scenarios |
| Edge analytics / digital twin | HI, RUL, risk | Triggers and forecasts |
| Supplier portals | Lead time, availability, pricing | Replenishment decisions |

**Interoperability.** Risk and RUL quantiles, recommended actions, and parts requirements can be published through OPC UA variables, MQTT topics with a stable schema, or an Asset Administration Shell submodel, so that CMMS, ERP, and MES systems consume them uniformly. Product and part identification should align between engineering (bill of materials), maintenance, and procurement, since mismatched part numbers are a frequent integration failure.

```json
{
  "assetId": "gearmotor-114",
  "timestamp": "2026-10-24T08:15:00Z",
  "advisory": {
    "action": "replace-gearbox",
    "recommendedWindow": {"start": "2026-11-02T22:00:00Z", "end": "2026-11-03T06:00:00Z"},
    "rationale": {"rulP05Hours": 410.0, "rulP50Hours": 2350.0, "decisionQuantile": 0.11,
                  "partLeadTimeHours": 336.0},
    "riskIfDeferredToNextWindow": 0.19
  },
  "parts": [
    {"partNo": "GBX-7742", "qty": 1, "inStock": true, "reserved": true, "location": "plant-2/crib-A"}
  ],
  "modelVersion": "mx-opt-2.1.0",
  "quality": "GOOD"
}
```

| Deployment concern | Practice |
| --- | --- |
| Human-in-the-loop | Present recommendations with rationale and uncertainty. Allow planners to accept, modify, or reject, and log the reason |
| Alert fatigue | Calibrate thresholds to a tolerable false alarm rate, group alerts per asset |
| Maintenance resets | Detect interventions from CMMS and treat renewals as new lives and partial repairs as state updates |
| Closed-loop learning | Log actual failure, repair findings, and parts consumption to refit survival, degradation, and demand models |
| Digital twin what-if | Evaluate alternative policies (derating, deferral, resequencing) before committing |
| Model governance | Version policies, cost parameters, and assumptions. Keep audit trails |
| Security and integrity | Authenticated, encrypted transport, signed artifacts, access control on cost and supplier data |
| Safety and regulation | Regulated sectors (aviation, rail, nuclear, process safety) have mandated maintenance programs and approval processes that limit how far an optimizer may deviate from the approved plan. Requirements vary by regulator and sector |
| Cybersecurity of the supply chain | Verify authenticity of spare parts (counterfeit risk) and firmware provenance |

### End-to-End Workflow Example

**Example**

Scenario: a plant with 40 conveyor gearmotors. A gateway computes a vibration HI per unit and a prognostic service returns RUL distributions. Gearboxes are rotable spares with a 14-day supplier lead time and a 7-day internal repair loop.

1. **Define costs and constraints:** $c_p$ (planned gearbox swap), $c_f$ (unplanned stop including expedite), downtime cost per hour by shift, crew capacity per night, allowed production windows, and holding cost.
2. **Forecast failures:** per-unit RUL distributions from the prognostic model, plus fleet-level survival model for units without sufficient condition data.
3. **Derive decision times:** for each unit compute the decision quantile $F_R^{-1}\!\left(c_e/(c_e+c_l)\right)$ and the risk $P(\text{RUL}\le\tau_{lead})$, then flag units whose quantile is earlier than the next window.
4. **Group and schedule:** solve the rolling-horizon scheduling problem with crew, window, and parts constraints, merging tasks that share access cost.
5. **Plan spares:** compute expected demand per part over the lead time (planned replacements plus residual unplanned failures), set a base-stock level from a cost-optimal or service-level target, and reserve parts for scheduled tasks.
6. **Check feasibility:** if the part lead time exceeds the lower RUL quantile for any unit, expedite, borrow from another site, or apply derating while waiting, and record the decision.
7. **Publish:** send advisories and part reservations to the CMMS and ERP with the assumptions and model versions.
8. **Execute and learn:** log failure findings and parts consumption, compare predicted and actual outcomes, check forecast calibration and demand-model accuracy, and refit.
9. **Review:** monitor KPIs (unplanned downtime, unused life ratio, stockout downtime, fill rate), run sensitivity analyses on cost parameters, and update policies.

**Output**

A planning dashboard shows the ranked list of units by risk, a Gantt-style maintenance plan aligned with production windows and crew capacity, the projected stock position of each critical part against forecast demand, and advisories such as "reserve one GBX-7742 and schedule replacement for unit GM-114 in the night window of 2 November" when the decision quantile falls before the following window.

### Common Pitfalls and Best Practices

- **Optimizing against an uncalibrated forecast:** quantile and threshold rules assume honest probabilities. Verify interval coverage on held-out units first.
- **Using the mean instead of a quantile:** with asymmetric costs the optimal action time lies in the tail of the RUL distribution.
- **Ignoring lead time and feasibility:** a recommended action earlier than parts and crew allow cannot be executed. Include $t_{feas}$ in the decision.
- **Treating spare demand as normal and stationary:** intermittent, lumpy demand needs Poisson-type, bootstrap, or failure-driven models.
- **Using MTBF as a plan for individual assets:** MTBF is a population statistic and is meaningless under a trend.
- **Applying age replacement to constant-hazard modes:** it increases cost without reducing failures.
- **Optimizing components in isolation:** economic, structural, and resource dependence make grouped and opportunistic maintenance cheaper than the sum of individual optima.
- **Neglecting hidden failures:** protective devices need failure-finding tests, and their intervals follow from the target unavailability.
- **Underestimating failure cost:** downtime cost rate, secondary damage, quality loss, and safety consequences are often understated, which biases decisions toward late action. Run sensitivity analysis.
- **Static policies in dynamic fleets:** degradation rates, loads, and suppliers change. Use rolling-horizon re-optimization and monitor drift.
- **Ignoring data governance:** inconsistent part numbers, failure codes, and timestamps between CMMS, ERP, and edge systems undermine every downstream model.
- **Chasing zero stockouts:** service levels have rising marginal cost. Set targets from criticality and consequence.
- **Over-trusting black-box policies:** validate learned or optimized policies in simulation or a digital twin, and keep human review for high-consequence actions.

Statements about typical parameter ranges, policy structures, and recommended settings are general patterns. Actual behavior varies with asset design, failure mechanism, cost structure, supply chain, and regulation, and every model and policy should be validated for the target asset class and site.

**Conclusion**

Maintenance optimization and spare parts planning convert prognostic information into economic decisions. Cost-aware rules (critical-ratio quantiles, risk thresholds, age and block replacement, CBM threshold policies, MDPs) set the timing of interventions. Grouping, resource-constrained scheduling, and rolling-horizon re-optimization coordinate many assets, crews, and production windows. Failure-driven demand forecasting, inventory policies for slow-moving and repairable parts, and multi-echelon pooling ensure that parts are available when the schedule needs them. The two problems are coupled through lead times and stock availability, so a joint view yields feasible and economical plans. Reliable results depend on calibrated forecasts, explicit cost models, sensitivity analysis, integration of CMMS, ERP, MES, and edge analytics, and a closed feedback loop that continuously improves the models from actual outcomes.

**Related Topics**

- Remaining Useful Life estimation and prognostic metrics
- Survival analysis and reliability statistics
- Reliability-Centered Maintenance (RCM), FMEA/FMECA, and Risk-Based Inspection
- Delay-time and imperfect-maintenance models
- Markov decision processes, POMDPs, and reinforcement learning for maintenance
- Mixed-integer and constraint programming for maintenance scheduling
- Multi-echelon inventory (METRIC) and repairable-item logistics
- Intermittent demand forecasting and probabilistic demand models
- Digital twin-based what-if analysis and policy validation
- Prescriptive analytics and decision support systems
- Total Productive Maintenance (TPM) and OEE improvement
- Supply chain resilience and additive manufacturing of spare parts
- Standards: ISO 55000 (asset management), EN 13306 (maintenance terminology), ISO 14224 (reliability and maintenance data), IEC 60300 (dependability management), IEC 61508/61511 (functional safety), ISO 13374
- OPC UA information models and Asset Administration Shell for maintenance and parts data exchange