## Maintenance Scheduling Problem Formulation


### Overview

Maintenance scheduling problem formulation refers to the mathematical and computational framing of maintenance decision-making as a formal optimization problem: given a set of assets with degradation or failure characteristics, available maintenance resources, and operational constraints, determine when and how to perform maintenance actions to optimize an objective such as total cost, system availability, or reliability. This formulation step is foundational to applying operations research and AI-based optimization techniques (covered separately) to predictive maintenance, translating raw model outputs (RUL estimates, failure probabilities) into a well-posed decision problem with defined variables, constraints, and objectives.

### Key Points

- A maintenance scheduling problem is defined by four core components: decision variables (what can be chosen), an objective function (what is being optimized), constraints (what limits are imposed), and a planning horizon (over what time period decisions apply).
- Problem formulations vary substantially depending on whether maintenance policy is **time-based**, **condition-based**, or **predictive** (i.e., driven by RUL/failure-probability estimates from a predictive maintenance model) — predictive formulations are distinguished by treating failure timing as a random variable characterized by a model-derived distribution rather than a fixed interval.
- Most realistic formulations are combinatorial and NP-hard, since they resemble generalizations of classical scheduling and resource allocation problems (e.g., job-shop scheduling, vehicle routing) with the addition of stochastic asset health states.
- [Inference] The choice of formulation (deterministic vs. stochastic, single-asset vs. multi-asset, single-objective vs. multi-objective) is typically driven less by theoretical preference and more by what data and computational budget are available in a given industrial deployment — a well-specified but computationally intractable formulation is of limited practical value.
- Formulation choices directly determine which solution methods (exact optimization, heuristics, reinforcement learning, as covered in related topics) are even applicable, making this a prerequisite step rather than a peripheral one.

### Core Formulation Components

```mermaid
flowchart TD
    A[Maintenance Scheduling Problem] --> B[Decision Variables]
    A --> C[Objective Function]
    A --> D[Constraints]
    A --> E[Planning Horizon]
    B --> B1[When to maintain each asset]
    B --> B2[Which maintenance action/resource to assign]
    C --> C1[Minimize total cost: maintenance + failure + downtime]
    C --> C2[Maximize availability / reliability]
    C --> C3[Multi-objective combinations]
    D --> D1[Resource capacity: crew, spare parts, tools]
    D --> D2[Precedence and grouping constraints]
    D --> D3[Time windows and operational constraints]
    E --> E1[Finite horizon vs. rolling horizon]
```

### Decision Variables

The canonical decision variable in maintenance scheduling is a binary indicator of whether asset $i$ receives a maintenance action at time period $t$:

$$x_{i,t} \in \{0, 1\}, \quad i \in \{1,\dots,N\}, \; t \in \{1,\dots,T\}$$

Extended formulations introduce additional variable dimensions:

- **Action type**: $x_{i,t,k} \in \{0,1\}$ where $k$ indexes a discrete set of maintenance actions (e.g., inspection, minor repair, full overhaul, replacement), each with distinct cost and effect on asset health.
- **Resource assignment**: $y_{i,t,r} \in \{0,1\}$ indicating whether resource/crew $r$ is assigned to asset $i$'s maintenance at time $t$, needed whenever crew capacity is a binding constraint.
- **Continuous timing variables**: in formulations where maintenance can occur at any continuous time rather than a discrete period, $\tau_i \in \mathbb{R}^+$ represents the scheduled maintenance time for asset $i$.

### Objective Function Formulations

**Cost minimization (most common)**

$$\min \sum_{i=1}^{N}\sum_{t=1}^{T} \Big[ c_{PM} \cdot x_{i,t} + c_{CM} \cdot P(\text{failure}_{i,t} \mid x_{i,t}=0) + c_{downtime} \cdot d_{i,t} \Big]$$

where $c_{PM}$ is the cost of a preventive maintenance action, $c_{CM}$ is the (typically much larger) cost of corrective maintenance following an unplanned failure, $P(\text{failure}_{i,t})$ is supplied by the predictive model, and $c_{downtime} \cdot d_{i,t}$ captures production loss from asset unavailability.

**Availability maximization**

$$\max \frac{1}{N}\sum_{i=1}^{N} \frac{\text{Uptime}_i}{\text{Uptime}_i + \text{Downtime}_i}$$

commonly used when production continuity is prioritized over minimizing direct maintenance spend, such as in continuous-process industries.

**Multi-objective formulations**

Real deployments frequently require balancing competing objectives simultaneously, formulated either as a weighted sum:

$$\min \; w_1 \cdot \text{TotalCost} + w_2 \cdot (1 - \text{Availability}) + w_3 \cdot \text{RiskExposure}$$

or, more rigorously, via Pareto-optimal frontier methods that avoid the need to pre-specify weights $w_1, w_2, w_3$ (an approach elaborated in dedicated multi-objective optimization treatments).

### Constraint Types

**Resource capacity constraints**

$$\sum_{i=1}^{N} x_{i,t} \cdot r_i \leq R_t \quad \forall t$$

ensuring the total resource demand (crew-hours, spare parts, specialized tools) $r_i$ required across all assets scheduled at time $t$ does not exceed available capacity $R_t$.

**Precedence and grouping constraints**

Common in industrial settings where maintaining one asset requires an associated system to also be offline, or where grouping multiple maintenance actions during a single planned shutdown reduces total downtime cost:

$$x_{i,t} \leq x_{j,t} \quad \text{(asset } i \text{ can only be maintained if asset } j \text{ is also down at } t\text{)}$$

**Time window constraints**

$$x_{i,t} = 0 \quad \forall t \notin [T_{i}^{min}, T_{i}^{max}]$$

restricting feasible maintenance timing to windows dictated by production schedules, regulatory inspection intervals, or the asset's estimated failure window from RUL predictions.

**Risk/reliability constraints**

$$P(\text{failure}_{i,t}) \leq \theta_{risk} \quad \forall i, t$$

imposing a hard ceiling on acceptable failure probability, common when safety regulations (see explainability/regulatory considerations) mandate maintenance before risk exceeds a defined threshold, rather than leaving this purely as a cost trade-off.

### Formulation Taxonomy

| Dimension | Variants |
| --- | --- |
| Time representation | Discrete-time (period-indexed) vs. continuous-time |
| Asset scope | Single-asset vs. multi-asset (fleet-level) |
| Uncertainty treatment | Deterministic vs. stochastic (chance-constrained, robust, or scenario-based) |
| Maintenance policy basis | Time-based, condition-based, or predictive (RUL/probability-driven) |
| Objective structure | Single-objective vs. multi-objective |
| Horizon structure | Fixed finite horizon vs. rolling/receding horizon |
| Resource interaction | Independent assets vs. shared-resource-constrained assets |

### Incorporating Predictive Model Outputs

The defining feature that distinguishes AI-driven predictive maintenance scheduling from classical preventive maintenance scheduling is that failure probability or RUL is not a fixed parameter but an asset- and time-specific output of an upstream predictive model, itself subject to the uncertainty quantification and calibration considerations. This is typically incorporated via:

**Chance-constrained formulation**

$$P\big(\text{Asset } i \text{ fails before its next scheduled maintenance}\big) \leq \alpha$$

using the calibrated failure probability distribution from the predictive model, ensuring scheduled maintenance timing respects a bounded risk tolerance $\alpha$.

**Expected-cost formulation using RUL distributions**

Rather than treating RUL as a point estimate, the objective integrates over the full predicted RUL distribution $f_i(\tau)$ for asset $i$:

$$\mathbb{E}[\text{Cost}_i] = \int_0^{\infty} \Big[ c_{CM} \cdot \mathbb{1}(\tau < t_{maint,i}) + c_{PM} \cdot \mathbb{1}(\tau \geq t_{maint,i}) \Big] f_i(\tau) \, d\tau$$

directly connecting the scheduling formulation to the uncertainty-aware RUL outputs discussed in prior uncertainty quantification content.

### Illustration: Scheduling Decision Timeline (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 260">
<text x="340" y="20" text-anchor="middle" font-size="14" font-weight="bold" font-family="sans-serif">Predictive Scheduling Window per Asset (svg_diagram)</text>

<text x="40" y="60" font-size="11" font-family="sans-serif">Asset 1</text>

<line x1="90" y1="55" x2="620" y2="55" stroke="`#cbd5e1`" stroke-width="6" />

<rect x="380" y="47" width="90" height="16" fill="`#93c5fd`" />

<text x="425" y="40" text-anchor="middle" font-size="9" font-family="sans-serif">feasible window</text>

<line x1="440" y1="47" x2="440" y2="63" stroke="`#1e3a8a`" stroke-width="2" />

<text x="40" y="110" font-size="11" font-family="sans-serif">Asset 2</text>

<line x1="90" y1="105" x2="620" y2="105" stroke="`#cbd5e1`" stroke-width="6" />

<rect x="200" y="97" width="70" height="16" fill="`#fca5a5`" />

<text x="235" y="93" text-anchor="middle" font-size="9" font-family="sans-serif">tight window</text>

<line x1="230" y1="97" x2="230" y2="113" stroke="`#7f1d1d`" stroke-width="2" />

<text x="40" y="160" font-size="11" font-family="sans-serif">Asset 3</text>

<line x1="90" y1="155" x2="620" y2="155" stroke="`#cbd5e1`" stroke-width="6" />

<rect x="300" y="147" width="180" height="16" fill="`#bbf7d0`" />

<text x="390" y="143" text-anchor="middle" font-size="9" font-family="sans-serif">wide window</text>

<line x1="380" y1="147" x2="380" y2="163" stroke="`#14532d`" stroke-width="2" />

<line x1="90" y1="200" x2="620" y2="200" stroke="#333" stroke-width="1" />
<text x="90" y="220" font-size="10" font-family="sans-serif">t=0</text>
<text x="600" y="220" text-anchor="end" font-size="10" font-family="sans-serif">horizon end</text>
<text x="340" y="240" text-anchor="middle" font-size="10" font-family="sans-serif">shared crew resource shown constrains simultaneous scheduling</text>
</svg>

### Worked Example: Simple Formulation

Consider a small fleet of $N=3$ pumps, discrete weekly periods over a $T=12$-week horizon, one maintenance crew (capacity 1 asset/week), preventive cost $c_{PM}=500$, corrective cost $c_{CM}=5000$, and predictive model-supplied weekly failure probabilities $p_{i,t}$:

```python
import pulp

N, T = 3, 12
c_PM, c_CM = 500, 5000
# p[i][t]: model-supplied failure probability for asset i in period t
p = {(i, t): 0.02 + 0.01 * t for i in range(N) for t in range(T)}

prob = pulp.LpProblem("MaintenanceScheduling", pulp.LpMinimize)
x = pulp.LpVariable.dicts("x", [(i, t) for i in range(N) for t in range(T)],
                          cat="Binary")

# Objective: preventive cost + expected corrective cost when not maintained
prob += pulp.lpSum(
    c_PM * x[i, t] + c_CM * p[i, t] * (1 - x[i, t])
    for i in range(N) for t in range(T)
)

# Crew capacity: at most 1 asset maintained per week
for t in range(T):
    prob += pulp.lpSum(x[i, t] for i in range(N)) <= 1

# Each asset maintained at least once in the horizon
for i in range(N):
    prob += pulp.lpSum(x[i, t] for t in range(T)) >= 1

prob.solve()
```

This minimal formulation demonstrates the coupling between predictive model output ($p_{i,t}$) and classical resource-constrained scheduling structure; production formulations extend this with the additional variable types, constraints, and stochastic treatments described above.

### Limitations and Caveats

- [Inference] Formulations that treat model-supplied failure probabilities as exact, fixed parameters implicitly assume perfect calibration; poorly calibrated inputs (see calibration content) propagate directly into scheduling error, potentially in a difficult-to-detect way since the optimization itself will run without error even on miscalibrated inputs.
- Deterministic formulations that use point-estimate RUL values discard the uncertainty information a well-designed predictive model provides; stochastic or chance-constrained formulations better preserve this information but at increased computational and modeling complexity.
- Real-world constraint sets (regulatory windows, spare parts logistics, contractor availability, multi-site coordination) are typically far richer than the illustrative constraints presented here, and formulation completeness for a specific deployment requires direct elicitation from domain/operations stakeholders.
- NP-hardness of realistic formulations means exact solution methods become computationally infeasible at fleet scale, motivating the heuristic, metaheuristic, and reinforcement-learning solution approaches addressed separately.

**Related Topics**

- Exact and Heuristic Optimization Methods for Maintenance Scheduling
- Reinforcement Learning for Dynamic Maintenance Policy
- Multi-Objective Optimization and Pareto Frontier Methods
- Resource-Constrained Project Scheduling Problem (RCPSP) Foundations
- Chance-Constrained and Robust Optimization under Predictive Uncertainty
- Integrating RUL Distributions into Decision-Theoretic Maintenance Policies
- Fleet-Level Maintenance Planning and Multi-Asset Coordination