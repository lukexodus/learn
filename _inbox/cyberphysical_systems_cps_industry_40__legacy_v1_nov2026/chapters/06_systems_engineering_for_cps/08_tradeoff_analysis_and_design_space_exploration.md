## Trade-Off Analysis and Design Space Exploration


### Overview

A **Cyber-Physical System (CPS)** couples computation, networking, and physical processes. In Industry 4.0 settings (smart factories, robotic cells, AGVs, predictive-maintenance platforms, digital-twin-driven lines), designers face competing goals: faster control loops consume more power and compute, stronger security adds latency, redundancy improves availability but raises cost, and higher safety integrity reduces flexibility. No design optimizes everything at once.

Two closely related disciplines address this:

- **Trade-Off Analysis (TOA):** the structured comparison of alternative designs or decisions against multiple, often conflicting, criteria, so that the choice and its rationale are explicit, justified, and traceable.
- **Design Space Exploration (DSE):** the systematic generation, evaluation, and filtering of many candidate designs across a space of design decisions (component choices, allocations, parameters, architectures) to find those that satisfy constraints and offer good trade-offs.

TOA is typically the **decision** activity; DSE is the **search and evaluation** activity that feeds it.

**Key Points**

- CPS trade-offs cut across cyber and physical domains (timing, energy, safety, security, cost, reliability, flexibility), and many are coupled through the plant dynamics.
- A **design space** is defined by decision variables, constraints, and objectives; DSE explores it using enumeration, optimization, simulation, and analysis.
- Multi-objective problems rarely have a single optimum; the result is a **Pareto front** of non-dominated designs from which stakeholders choose.
- Evaluation fidelity, uncertainty, and model validity strongly influence conclusions; results are only as trustworthy as the models behind them.
- Decisions, criteria, weights, and rationale must be recorded and traced to requirements and architecture views.

---

### Why Trade-Offs Are Intrinsic to CPS

| Conflict | Explanation |
| --- | --- |
| Security vs. real-time performance | Encryption and authentication add latency, jitter, and CPU load |
| Safety vs. availability | Conservative safe-state triggering causes spurious stops |
| Control performance vs. compute/energy | Higher sampling rates and richer controllers cost power and CPU |
| Redundancy vs. cost/complexity | Extra channels raise reliability but add cost, weight, and failure modes of their own |
| Flexibility vs. certifiability | Reconfigurable software is harder to certify for safety |
| Openness vs. security | Open interfaces improve interoperability but widen the attack surface |
| Centralized vs. distributed control | Centralization simplifies coordination; distribution improves resilience and latency locality |
| Edge vs. cloud analytics | Cloud offers scale; edge offers latency, privacy, and offline resilience |
| ML accuracy vs. explainability/resources | Larger models are more accurate but heavier and less interpretable |
| Time-to-market vs. verification depth | Speed reduces assurance effort |
| Sensor accuracy vs. cost | Higher-grade sensors reduce estimation error but increase bill of materials |

---

### Foundational Concepts

#### Design Space Formalization

A design space can be formalized as:

- **Decision variables** $x = (x_1, \dots, x_n)$, which may be discrete (choice of PLC model, network protocol, redundancy scheme), integer (number of nodes), or continuous (sampling period, controller gain, buffer size).
- **Design space** $X = X_1 \times X_2 \times \dots \times X_n$.
- **Constraints** $g_j(x) \le 0$ and $h_k(x) = 0$ (e.g., end-to-end latency at most 20 ms, utilization at most a bound).
- **Objectives** $f(x) = (f_1(x), \dots, f_m(x))$ to be minimized or maximized (cost, energy, latency, failure probability, and so on).

A multi-objective optimization problem is then:

$$\min_{x \in X} \; f(x) = \big(f_1(x), \dots, f_m(x)\big) \quad \text{subject to} \quad g_j(x) \le 0,\; h_k(x) = 0$$

The **feasible set** is $X_f = \{x \in X \mid g_j(x) \le 0,\ h_k(x) = 0\}$.

The size of a purely discrete space grows combinatorially: with $n$ variables each having $k_i$ options, $|X| = \prod_{i=1}^{n} k_i$. This **combinatorial explosion** motivates pruning, heuristics, and surrogate models.

#### Pareto Dominance and the Pareto Front

A design $a$ **dominates** design $b$ (for minimization) if

$$\forall i:\ f_i(a) \le f_i(b) \quad \text{and} \quad \exists j:\ f_j(a) < f_j(b)$$

The **Pareto-optimal set** contains feasible designs not dominated by any other feasible design; its image in objective space is the **Pareto front**. Moving along the front improves one objective only at the expense of another, which is precisely the trade-off.

#### Objectives, Constraints, and Criteria

| Term | Meaning | CPS Example |
| --- | --- | --- |
| Hard constraint | Must hold, or the design is infeasible | Safe-stop latency at most 20 ms; SIL/PL target met |
| Soft constraint | Preferably satisfied, penalized if violated | Preferred vendor, preferred programming language |
| Objective | Quantity to optimize | Minimize cost, energy; maximize availability |
| Criterion (in MCDA) | Attribute used to rank alternatives | Maintainability, interoperability |
| Preference | Stakeholder priority between criteria | Safety dominates cost |

A useful discipline is to convert as many requirements as possible into **constraints** (must-haves) and reserve **objectives** for genuine "more is better" qualities.

---

### The Trade-Off Analysis Process

```mermaid
flowchart TD
    A[Frame Decision and Scope] --> B[Identify Stakeholders and Concerns]
    B --> C[Define Criteria, Constraints, Objectives]
    C --> D[Generate Alternatives / Define Design Space]
    D --> E[Build or Select Evaluation Models]
    E --> F[Evaluate Alternatives]
    F --> G[Filter Infeasible, Identify Pareto Set]
    G --> H[Sensitivity and Uncertainty Analysis]
    H --> I[Apply Stakeholder Preferences]
    I --> J[Decide and Record Rationale]
    J --> K[Trace to Requirements and Architecture]
    K --> L{Assumptions Still Valid?}
    L -- No --> C
    L -- Yes --> M[Monitor Through Lifecycle]
```

#### Step-by-Step Description

1. **Frame the decision.** State the question, scope, and timeline (e.g., "Select the controller platform and network for the pick cell").
2. **Identify stakeholders and concerns.** Include operators, safety officers, controls engineers, security engineers, maintenance, and management.
3. **Define criteria and constraints.** Derive them from requirements (functional and non-functional). Give each criterion a unit, measurement method, and acceptable range.
4. **Generate alternatives.** Use morphological analysis, reference architectures, catalogs, and creative sessions. Include a "do minimum" baseline.
5. **Select evaluation methods.** Analytical formulas, simulation, prototyping, benchmarks, vendor data, or expert judgment, matched to the fidelity and cost the decision warrants.
6. **Evaluate.** Score or compute each alternative's criteria values with uncertainty ranges.
7. **Filter and rank.** Remove infeasible alternatives; find the Pareto set; apply a decision method.
8. **Analyze sensitivity and uncertainty.** Test how robust the choice is to weight changes, model errors, and parameter variation.
9. **Decide and document.** Record the decision, alternatives considered, criteria, evidence, and rationale (an Architecture Decision Record works well).
10. **Trace and monitor.** Link the decision to requirements, views, and tests, and revisit it if assumptions change.

---

### Structuring the Design Space

#### Morphological Matrix

A **morphological matrix** lists functions or subsystems as rows and the candidate solutions for each as columns. A candidate design is one selection per row.

| Design Dimension | Option 1 | Option 2 | Option 3 |
| --- | --- | --- | --- |
| Safety controller | Dedicated safety PLC | Safety-capable standard PLC | Safety relay network |
| Fieldbus | PROFINET | EtherCAT | TSN-based Ethernet |
| Edge compute | Industrial PC | ARM gateway | Programmable controller with compute module |
| Redundancy | None | Hot standby | 2oo3 voting |
| Vision processing | On-camera | Edge GPU | Cloud offload |
| Time sync | NTP | PTP (IEEE 1588) | gPTP (IEEE 802.1AS) |

The number of raw combinations here is $3^6 = 729$, though many are infeasible or incompatible. **Compatibility constraints** (for example, "a safety relay network cannot support 2oo3 software voting") prune the space.

#### Feature Models and Variability

For product lines, a **feature model** expresses mandatory, optional, alternative, and excluding relationships. DSE then explores valid feature configurations only.

#### Parameter Spaces

Continuous and integer parameters (sampling period, buffer sizes, task priorities, TSN gate schedules, controller gains) are explored using sampling, gradient-free optimizers, or analytical solutions.

#### Levels of Design Space

| Level | Example Decisions |
| --- | --- |
| Architecture | Centralized vs. distributed control; edge-cloud partitioning |
| Component selection | Controller, sensor, and network hardware |
| Allocation/mapping | Which function runs on which node; which message on which network slot |
| Parameterization | Sampling periods, priorities, gains, thresholds |
| Configuration/deployment | Redundancy groups, security zones, update strategy |

---

### Evaluation Approaches

The choice of evaluation model determines the credibility of the trade-off.

| Approach | Strengths | Limitations | CPS Use |
| --- | --- | --- | --- |
| **Analytical models** (closed form) | Fast, transparent, good for pruning | Need simplifying assumptions | Utilization bounds, reliability formulas, latency sums |
| **Simulation** (discrete-event, continuous, hybrid) | Captures dynamics and interactions | Costly at scale; validity depends on model fidelity | Control loop performance, network behavior |
| **Co-simulation** (FMI/FMU, HLA) | Combines domain simulators | Integration and synchronization complexity | Plant + controller + network |
| **Emulation / HIL** | Real hardware timing | Expensive, slower to iterate | Verifying shortlisted designs |
| **Prototyping / benchmarking** | Real evidence | Limited breadth | Final candidates |
| **Formal analysis** (model checking, schedulability, timed automata) | Proofs for specified properties | State-space limits; requires formal models | Safety interlocks, timing |
| **Expert judgment** | Handles missing data | Subjective, prone to bias | Early screening |
| **Surrogate models** (regression, Gaussian processes, neural nets) | Cheap approximations of expensive simulators | Accuracy depends on training samples | Large-scale DSE |

A common strategy is **multi-fidelity evaluation**: cheap analytical models prune the space, medium-fidelity simulation ranks the survivors, and high-fidelity HIL or prototypes confirm the finalists.

#### Typical CPS Evaluation Models

**Timing (rate-monotonic utilization bound, sufficient not necessary):**

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i} \le n\left(2^{1/n} - 1\right)$$

where $C_i$ is the worst-case execution time and $T_i$ the period. Exact response-time analysis can accept higher utilization.

**End-to-end latency budget:**

$$L_{e2e} = L_{sense} + L_{compute} + L_{network} + L_{actuate} \le D$$

**Reliability (constant failure rate $\lambda$):**

$$R(t) = e^{-\lambda t}, \qquad A = \frac{\text{MTBF}}{\text{MTBF} + \text{MTTR}}$$

Series and parallel structures:

$$R_{series} = \prod_i R_i, \qquad R_{parallel} = 1 - \prod_i (1 - R_i)$$

**Dynamic power (CMOS approximation):**

$$P_{dyn} \approx \alpha C V^2 f$$

where $\alpha$ is the activity factor, $C$ the switched capacitance, $V$ the supply voltage, and $f$ the clock frequency. This drives trade-offs between frequency scaling, latency, and energy. [Inference] Real platforms also have static leakage and thermal effects that this simple model omits.

**Control performance vs. delay.** For a sampled-data loop, larger sampling period $T_s$ or delay $\tau$ reduces phase margin and can degrade or destabilize control, while smaller $T_s$ raises compute and network load. Cost functions such as the integral of squared error are often used:

$$J = \int_0^{T} e(t)^2 \, dt$$

This is one place where **co-design** of control and scheduling is necessary: control quality depends on timing, and timing depends on the implementation platform.

**Total cost of ownership (TCO):**

$$\text{TCO} = C_{dev} + C_{hw} + C_{integration} + C_{cert} + \sum_{t=1}^{T} \frac{C_{op}(t) + C_{maint}(t)}{(1+r)^t}$$

where $r$ is the discount rate. Include certification, spares, downtime, and update costs, not just purchase price.

---

### Multi-Criteria Decision Analysis (MCDA) Methods

When alternatives are few (typically fewer than about 20) and criteria mixed (quantitative and qualitative), MCDA methods structure the choice.

#### Weighted Sum Model (WSM)

$$S(a) = \sum_{j=1}^{m} w_j \, \tilde{s}_j(a), \qquad \sum_j w_j = 1$$

where $\tilde{s}_j(a)$ is the normalized score of alternative $a$ on criterion $j$. Normalization (for example, min-max) is required so that units are comparable:

$$\tilde{s}_j(a) = \frac{s_j(a) - \min_a s_j}{\max_a s_j - \min_a s_j} \quad \text{(benefit criterion)}$$

For cost criteria (lower is better), invert: $1 - \tilde{s}_j(a)$.

**Caveat:** WSM assumes compensatory trade-offs (a very poor score on one criterion can be offset by others). For safety-critical constraints, use **hard constraints** (pass/fail gates) before scoring so that a design cannot "buy back" an unacceptable safety score with cost savings.

#### Analytic Hierarchy Process (AHP)

Pairwise comparisons derive weights. Given a pairwise comparison matrix $A$ with entries $a_{ij}$ (importance of criterion $i$ over $j$ on a 1-9 scale, $a_{ji} = 1/a_{ij}$), the weight vector is the principal eigenvector: $A w = \lambda_{max} w$. Consistency is checked via:

$$CI = \frac{\lambda_{max} - m}{m - 1}, \qquad CR = \frac{CI}{RI}$$

where $RI$ is the random index for matrix size $m$. A consistency ratio above roughly 0.1 is conventionally treated as a sign that judgments should be revisited.

#### TOPSIS

Ranks alternatives by relative closeness to an ideal solution and distance from a negative-ideal solution:

$$C_a = \frac{d_a^-}{d_a^+ + d_a^-}$$

where $d_a^+$ and $d_a^-$ are weighted Euclidean distances to the ideal and negative-ideal points. Higher $C_a$ is better.

#### Other Methods

| Method | Idea | Notes |
| --- | --- | --- |
| **Pugh matrix** | Compare alternatives to a baseline as better (+), same (S), or worse (-) per criterion | Fast early screening |
| **Utility theory (MAUT)** | Convert criteria to utility functions and aggregate | Handles risk attitudes |
| **Outranking (ELECTRE, PROMETHEE)** | Pairwise outranking relations; less compensatory | Useful with incomparable criteria |
| **Goal programming** | Minimize deviation from target levels | Good with target-driven requirements |
| **Cost-benefit / cost-effectiveness** | Monetize or compare per unit cost | Requires defensible valuations |
| **ATAM** | Scenario-based architecture evaluation, identifying sensitivity points, trade-off points, and risks | Qualitative, workshop-based |
| **CBAM** | Cost-benefit extension of ATAM | Adds economic reasoning |

**Definitions used in ATAM:** a **sensitivity point** is a design decision that strongly affects one quality attribute; a **trade-off point** is a decision that affects more than one attribute in opposing directions; a **risk** is an architectural decision that may lead to undesirable consequences.

---

### Design Space Exploration Techniques

#### Exhaustive and Constraint-Based Search

- **Full enumeration** works when the space is small or heavily pruned.
- **Constraint programming / SAT / SMT / ILP** encodes structure and constraints and searches for feasible or optimal assignments (for example, allocating tasks to processors with schedulability constraints).
- **Branch-and-bound** prunes branches that cannot improve on the best known bound.

#### Heuristic and Metaheuristic Search

| Technique | Idea | Comment |
| --- | --- | --- |
| Random sampling / Monte Carlo | Sample uniformly | Baseline; simple and parallel |
| Latin hypercube sampling / Sobol sequences | Better coverage than pure random | Good for continuous parameters |
| Hill climbing / simulated annealing | Local search with escape strategy | Single-objective or scalarized |
| Genetic algorithms / evolutionary methods (NSGA-II, SPEA2, MOEA/D) | Population-based multi-objective search | Standard for Pareto-front approximation |
| Particle swarm optimization | Swarm-based continuous search | Continuous parameters |
| Ant colony optimization | Path-construction heuristics | Routing and scheduling |
| Reinforcement learning | Learn a policy for sequential design choices | Emerging; needs many evaluations |

Convergence guarantees for metaheuristics are generally weak; results depend on population size, operators, and evaluation budget. [Inference] Practical performance varies with problem structure and tuning.

#### Surrogate-Assisted and Bayesian Optimization

When each evaluation is expensive (long co-simulation, HIL run), build a **surrogate model** $\hat{f}(x)$ from sampled evaluations, use it to propose promising points, evaluate those with the true model, and refine. **Bayesian optimization** with an acquisition function (for example, expected improvement) balances exploration and exploitation:

$$EI(x) = \mathbb{E}\big[\max(f_{best} - f(x), 0)\big]$$

#### Scalarization

Convert multiple objectives to one, for example the weighted sum $\sum_i w_i f_i(x)$, or the $\epsilon$-constraint method: minimize $f_1(x)$ subject to $f_i(x) \le \epsilon_i$ for $i \ge 2$. Weighted sums cannot reach non-convex regions of the Pareto front, while the $\epsilon$-constraint method can.

#### Pruning and Abstraction

- **Early pruning** with necessary conditions (for example, utilization above 1 is infeasible regardless of scheduler).
- **Hierarchical DSE:** explore coarse architecture options first, then refine parameters within the promising ones.
- **Symmetry reduction** avoids evaluating equivalent configurations.

#### Sensitivity, Robustness, and Uncertainty

| Technique | Purpose |
| --- | --- |
| One-at-a-time and tornado analysis | Which parameters matter most |
| Global sensitivity (Sobol indices, Morris method) | Interaction effects |
| Monte Carlo propagation | Distribution of outcomes under uncertain inputs |
| Robust optimization / scenario analysis | Designs that perform acceptably under worst-case or plausible-range inputs |
| Weight sweeps | Whether the preferred alternative changes as stakeholder weights vary |

CPS models often carry substantial uncertainty (WCET estimates, failure rates, plant parameters, network load). A design that is optimal at nominal values but fragile to modest perturbations is usually a poor choice; **robustness margin** should itself be an objective or a constraint.

---

### Architecture of a DSE Framework

```mermaid
flowchart LR
    subgraph Inputs
        REQ[Requirements and Constraints]
        LIB[Component Library / Catalogs]
        SC[Scenarios and Workloads]
        PRE[Stakeholder Preferences]
    end
    subgraph Core[DSE Engine]
        GEN[Candidate Generator: enumeration / GA / BO]
        PRUNE[Constraint Check and Pruning]
        EVAL[Evaluator: analytical / simulation / surrogate]
        ARCH[Archive of Evaluated Designs]
        PF[Pareto Filter]
    end
    subgraph Outputs
        FRONT[Pareto Front and Ranked Designs]
        SENS[Sensitivity and Robustness Report]
        ADR[Decision Record and Rationale]
    end
    REQ --> GEN
    LIB --> GEN
    SC --> EVAL
    GEN --> PRUNE --> EVAL --> ARCH --> PF
    PF --> GEN
    PF --> FRONT
    ARCH --> SENS
    PRE --> FRONT
    FRONT --> ADR
    SENS --> ADR
```

The loop from the Pareto filter back to the generator represents iterative search: evolutionary and Bayesian methods use evaluated results to guide the next candidates.

---

### Worked Example 1: Pareto Filtering of Controller and Network Configurations

**Problem.** Choose among candidate configurations for the safety-relevant control chain of a pick cell. Objectives: minimize cost, minimize end-to-end latency; constraint: latency at most 20 ms, and availability at least 99.5%.

| Config | Cost (k$) | Latency (ms) | Availability |
| --- | --- | --- | --- |
| A | 12 | 24 | 0.996 |
| B | 15 | 18 | 0.997 |
| C | 20 | 12 | 0.998 |
| D | 18 | 16 | 0.994 |
| E | 16 | 19 | 0.998 |
| F | 22 | 14 | 0.999 |

The following code applies the constraints and extracts the Pareto set on (cost, latency).

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class Config:
    name: str
    cost: float       # k$ (minimize)
    latency: float    # ms (minimize)
    availability: float

configs = [
    Config("A", 12, 24, 0.996),
    Config("B", 15, 18, 0.997),
    Config("C", 20, 12, 0.998),
    Config("D", 18, 16, 0.994),
    Config("E", 16, 19, 0.998),
    Config("F", 22, 14, 0.999),
]

def feasible(c: Config) -> bool:
    return c.latency <= 20 and c.availability >= 0.995

def dominates(a: Config, b: Config) -> bool:
    """a dominates b if a is no worse in all objectives and strictly better in one."""
    no_worse = a.cost <= b.cost and a.latency <= b.latency
    strictly_better = a.cost < b.cost or a.latency < b.latency
    return no_worse and strictly_better

def pareto_front(items):
    return [c for c in items
            if not any(dominates(o, c) for o in items if o is not c)]

feas = [c for c in configs if feasible(c)]
front = pareto_front(feas)

print("Feasible:", [c.name for c in feas])
print("Pareto front (cost, latency):")
for c in sorted(front, key=lambda x: x.cost):
    print(f"  {c.name}: cost={c.cost} k$, latency={c.latency} ms, A={c.availability}")
```

**Output**

```plaintext
Feasible: ['B', 'C', 'E', 'F']
Pareto front (cost, latency):
  B: cost=15 k$, latency=18 ms
  C: cost=20 k$, latency=12 ms
```

**Interpretation.** Configuration A violates the latency constraint and D violates the availability constraint. Among the feasible set, E is dominated by B (B is cheaper and faster), and F is dominated by C (C is cheaper and faster). The Pareto front is {B, C}. The final choice between them depends on how much stakeholders value the extra 6 ms of margin against 5 k$ of added cost. If the guard-distance requirement might tighten in the future, C offers headroom; otherwise B is more economical. Note that F's higher availability is not captured by the two-objective dominance test, which is a reminder that **the set of objectives chosen changes the front**. Re-running with availability as a third objective would keep F on the front.

---

### Worked Example 2: Weighted Scoring with Sensitivity Analysis

**Problem.** Select an edge platform for anomaly detection. Constraint gates (pass/fail) are applied first: operating temperature range at least 0 to 55 degrees C, supports signed model updates, supports OPC UA. Then scoring on normalized criteria.

```python
import numpy as np

alts = ["Industrial PC", "ARM Gateway", "PLC + Compute Module"]

# Raw scores. Benefit: higher is better. Cost: lower is better.
# Columns: inference_throughput (benefit), cost_kUSD (cost),
#          power_W (cost), maintainability (benefit, 1-5), integration_effort_days (cost)
raw = np.array([
    [900, 2.8, 35, 4, 10],
    [300, 0.9, 10, 3,  6],
    [500, 3.5, 25, 5,  4],
], dtype=float)

is_benefit = np.array([True, False, False, True, False])

def normalize(mat, benefit):
    lo, hi = mat.min(axis=0), mat.max(axis=0)
    span = np.where(hi - lo == 0, 1, hi - lo)
    norm = (mat - lo) / span
    return np.where(benefit, norm, 1 - norm)

def wsm(weights):
    w = np.array(weights, dtype=float)
    w = w / w.sum()
    return normalize(raw, is_benefit) @ w

base_w = [0.30, 0.25, 0.15, 0.15, 0.15]
scores = wsm(base_w)
for a, s in zip(alts, scores):
    print(f"{a:22s} {s:.3f}")

# Sensitivity: sweep the weight on cost while rescaling the others proportionally
print("\nCost-weight sweep -> best alternative")
for wc in [0.05, 0.15, 0.25, 0.35, 0.50, 0.65]:
    rest = np.array(base_w, dtype=float)
    rest[1] = 0
    rest = rest / rest.sum() * (1 - wc)
    w = rest.copy()
    w[1] = wc
    s = wsm(w)
    print(f"  w_cost={wc:.2f}: {alts[int(s.argmax())]}  scores={np.round(s, 3)}")
```

**Output**

```plaintext
Industrial PC          0.564
ARM Gateway            0.550
PLC + Compute Module   0.517

Cost-weight sweep -> best alternative
  w_cost=0.05: Industrial PC  scores=[0.72  0.377 0.548]
  w_cost=0.15: Industrial PC  scores=[0.627 0.482 0.514]
  w_cost=0.25: Industrial PC  scores=[0.564 0.550 0.517]
  w_cost=0.35: ARM Gateway  scores=[0.496 0.626 0.484]
  w_cost=0.50: ARM Gateway  scores=[0.395 0.727 0.437]
  w_cost=0.65: ARM Gateway  scores=[0.293 0.827 0.385]
```

**Interpretation.** At the base weights the top two alternatives are separated by only about 0.014, which is well within the uncertainty of the underlying scores, and the ranking flips when the cost weight rises above roughly 0.25 to 0.35. The conclusion is not robust: the decision hinges on how strongly stakeholders weigh cost, and the team should resolve that preference (or gather better throughput and integration-effort data) before committing. Exact numeric values depend on the normalization method chosen (min-max here), and other normalizations can change close rankings.

---

### Worked Example 3: Timing-Driven DSE of Task Allocation

**Problem.** Allocate periodic tasks to two processors so that both are schedulable under rate-monotonic scheduling, minimizing the maximum utilization (load balancing).

| Task | $C_i$ (ms) | $T_i$ (ms) |
| --- | --- | --- |
| Motion control | 0.3 | 1 |
| Safety monitor | 0.4 | 2 |
| Vision pre-process | 4 | 20 |
| Feature extraction | 10 | 50 |
| Anomaly inference | 20 | 100 |
| OPC UA publisher | 2 | 10 |

```python
from itertools import product

tasks = {
    "motion":   (0.3, 1),
    "safety":   (0.4, 2),
    "vision":   (4,  20),
    "features": (10, 50),
    "infer":    (20, 100),
    "opcua":    (2,  10),
}
names = list(tasks)
U = {n: c / t for n, (c, t) in tasks.items()}

def ll_bound(k):
    return k * (2 ** (1 / k) - 1) if k > 0 else 1.0

best = None
for assign in product([0, 1], repeat=len(names)):
    groups = {0: [], 1: []}
    for n, p in zip(names, assign):
        groups[p].append(n)
    # Constraint: motion and safety must share a processor (assumed co-location requirement)
    if assign[names.index("motion")] != assign[names.index("safety")]:
        continue
    ok, utils = True, []
    for p in (0, 1):
        u = sum(U[n] for n in groups[p])
        utils.append(u)
        if u > ll_bound(len(groups[p])):
            ok = False
    if not ok:
        continue
    score = max(utils)
    if best is None or score < best[0]:
        best = (score, groups, utils)

print("Best max-utilization:", round(best[0], 3))
for p in (0, 1):
    print(f"CPU{p}: {best[1][p]}  U={best[2][p]:.3f}")
```

**Output**

```plaintext
Best max-utilization: 0.708
CPU0: ['motion', 'safety']  U=0.500
CPU1: ['vision', 'features', 'opcua', 'infer']  U=0.708
```

**Interpretation.** With only 64 combinations, full enumeration is trivial, but the same pattern generalizes with constraint solvers or evolutionary search when the space grows. The Liu and Layland bound used here is a **sufficient** condition and can reject allocations that exact response-time analysis would accept, so the result is conservative. In this small example CPU1 (four tasks, bound about 0.757) passes at 0.708. Real allocation problems add communication cost between processors, memory limits, safety-integrity partitioning (freedom from interference), and dependability constraints.

---

### Worked Example 4: Reliability vs. Cost Trade-Off for Redundancy

Consider a safety-relevant gateway with per-unit reliability $R = 0.95$ over a mission period, and unit cost $c = 4$ k$.

| Architecture | Reliability | Cost (k$) |
| --- | --- | --- |
| Single | $0.95$ | 4 |
| Dual parallel (1oo2) | $1 - (0.05)^2 = 0.9975$ | 8 |
| Triple parallel (1oo3) | $1 - (0.05)^3 = 0.999875$ | 12 |
| 2oo3 voting (perfect voter) | $3R^2(1-R) + R^3 = 0.99275$ | 12 + voter |

The 2oo3 formula is $3R^2 - 2R^3$. Voting improves resilience to **erroneous outputs** (not only silent failures) but has lower reliability than 1oo3 for a pure availability measure; 1oo2 favors availability, while 2oo3 balances safety and availability. The marginal reliability gain per additional unit shrinks quickly (0.9975 to 0.999875 for 4 k$), an example of **diminishing returns** that trade-off analysis should surface. These figures assume independent failures and a perfect voter; **common-cause failures** (shared power, software faults, environment) can dominate in practice, for which beta-factor models are often used. [Inference] Real-world gains from redundancy are typically lower than independence-based calculations suggest.

---

### Trade-Offs Specific to CPS Domains

#### Safety and Security Co-Engineering Trade-Offs

Adding authentication to a safety fieldbus may increase latency, consuming budget allocated to the safety function; conversely, unauthenticated safety messages expand the attack surface. Approaches: budget the security overhead explicitly, use lightweight authenticated frames or hardware acceleration, isolate safety traffic into a dedicated segment, and analyze both with joint methods (for example, STPA-Sec, combined HARA and threat analysis). The decision belongs in an ADR referencing both the safety and security views.

#### Timing and Control Co-Design

Control performance depends on sampling period and delay; scheduling and networking determine delay and jitter. A co-design DSE treats sampling periods, priorities, and network schedules as decision variables with control cost (for example, $J$) and schedulability as evaluation criteria, rather than fixing timing first and hoping control performs.

#### Energy, Thermal, and Performance

For battery-powered AGVs and wireless sensors, dynamic voltage and frequency scaling, duty cycling, and communication frequency create trade-offs between lifetime, latency, and accuracy. Battery lifetime can be approximated as $L \approx \dfrac{E_{batt}}{P_{avg}}$, with $P_{avg}$ the duty-cycle-weighted average power, though temperature and discharge effects make real lifetimes less than this ideal.

#### Edge vs. Cloud Partitioning

| Factor | Edge | Cloud |
| --- | --- | --- |
| Latency | Low, predictable | Higher, variable |
| Bandwidth cost | Low (local processing) | High (raw data upload) |
| Privacy/data sovereignty | Data stays local | Requires governance |
| Compute scale | Limited | Elastic |
| Resilience to connectivity loss | High | Low |
| Update/management | Distributed, harder | Centralized, easier |

Typical solutions place time-critical inference at the edge and training, fleet analytics, and long-term storage in the cloud.

#### ML Component Trade-Offs

Model size, accuracy, inference latency, memory, explainability, and retraining cost compete. Techniques such as quantization, pruning, and distillation trade accuracy for resource use. Safety-relevant use may add a **runtime monitor or simplex architecture** that limits the consequences of ML errors at some cost in complexity. [Inference] Assurance expectations for ML in safety-critical CPS are still evolving and vary by domain.

#### Flexibility vs. Determinism (Industry 4.0)

Plug-and-produce reconfigurability, dynamic discovery, and software-defined automation increase flexibility but complicate timing analysis and safety certification. Common mitigations: bounded reconfiguration domains, pre-verified configuration sets, and configuration-time verification.

---

### Uncertainty, Risk, and Decision Under Ambiguity

| Concept | Application |
| --- | --- |
| Aleatory vs. epistemic uncertainty | Random variation (sensor noise) vs. lack of knowledge (unknown WCET) |
| Margin management | Explicit safety margins on timing, thermal, load |
| Scenario planning | Evaluate designs across plausible futures (throughput growth, new regulations) |
| Real options thinking | Value of keeping flexibility (for example, choose a platform with headroom) |
| Regret-based decision | Choose the design that minimizes worst-case regret across scenarios |
| Risk-adjusted scoring | Weight scores by confidence or include risk as a criterion |

**Regret** for alternative $a$ under scenario $s$ is $\rho(a, s) = \max_{a'} u(a', s) - u(a, s)$; a **minimax regret** decision minimizes $\max_s \rho(a, s)$.

Record **assumptions** explicitly (for example, "failures independent", "WCET measured plus 20% margin") and define **triggers** for revisiting the decision when assumptions are invalidated.

---

### Trade-Off Analysis in the MBSE Toolchain

| Capability | How It Is Realized |
| --- | --- |
| Design alternatives | SysML variants, Capella alternative architectures, feature models |
| Parametric evaluation | SysML parametric diagrams, Modelica, Simulink |
| Analysis execution | Tool integration (for example, model-to-solver bridges), FMI co-simulation |
| Automated exploration | Optimization frameworks (for example, Python libraries such as pymoo or DEAP; commercial DSE tools), constraint solvers (Z3, OR-Tools) |
| Requirement linkage | Trace constraints and objectives to requirement IDs |
| Reporting | Generated trade study documents and dashboards |

A common pattern is a **trade study record** stored alongside the model:

```yaml
trade_study:
  id: TS-012
  title: Safety fieldbus selection for pick cell
  decision_owner: systems-engineer
  requirements: [SR-010, NW-REQ-007, NFR-SEC-001]
  hard_constraints:
    - name: e2e_latency_ms
      limit: 20
    - name: safety_integrity
      limit: "PL d / SIL 2 capable"
  criteria:
    - {name: latency_ms, direction: minimize, weight: 0.30}
    - {name: cost_kusd, direction: minimize, weight: 0.25}
    - {name: security_support, direction: maximize, weight: 0.25}
    - {name: ecosystem_maturity, direction: maximize, weight: 0.20}
  alternatives: [safety-profinet, safety-ethercat, tsn-safety]
  evaluation:
    method: analytical-plus-hil
    fidelity_plan: [screen-analytical, rank-simulation, confirm-hil]
  sensitivity:
    weight_sweep: true
    parameter_uncertainty: monte-carlo
  decision:
    selected: safety-profinet
    rationale_ref: ADR-011
    revisit_triggers: [latency-limit-change, vendor-eol, security-level-increase]
```

---

### Best Practices

1. **Start with constraints.** Apply must-have requirements as hard gates before scoring.
2. **Define measurable criteria** with units and measurement methods; avoid vague criteria such as "good security".
3. **Generate diverse alternatives**, including a baseline and at least one unconventional option.
4. **Use multi-fidelity evaluation**: cheap models to prune, higher fidelity for finalists.
5. **Keep the Pareto set visible** instead of collapsing to one number too early.
6. **Perform sensitivity and robustness analysis** on weights, model parameters, and assumptions.
7. **Validate models** against measurements as soon as hardware or prototypes are available.
8. **Beware of double counting** correlated criteria and of arbitrary normalization choices.
9. **Involve stakeholders in preference elicitation**, and document who decided and why.
10. **Include lifecycle costs**: certification, updates, spares, downtime, and obsolescence.
11. **Consider cross-domain interactions** (safety-security, timing-control, energy-performance) explicitly.
12. **Record decisions** (ADRs or trade study records), link to requirements and views, and define revisit triggers.
13. **Automate** repeatable exploration in scripts or CI so that studies can be re-run when inputs change.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Premature convergence on a favored solution | Analysis becomes post-hoc justification | Define criteria and alternatives before scoring; use independent reviewers |
| Weighted sums with arbitrary weights | Rankings driven by opinion, not evidence | Elicit weights systematically; run sweeps |
| Letting safety trade against cost in a compensatory score | Unacceptable safety accepted | Use hard constraints for safety and compliance |
| Evaluating with unvalidated models | False confidence | Calibrate against measurements; use uncertainty ranges |
| Optimizing single objectives in isolation | Downstream conflicts (for example, security overhead breaks timing) | Explore coupled objectives jointly |
| Ignoring uncertainty | Fragile "optimal" designs | Robust or scenario-based evaluation |
| Overly large design space without pruning | Intractable exploration | Constraints, hierarchical DSE, surrogates |
| Assuming independence in reliability | Overestimated availability | Model common-cause failures |
| Ignoring evolution | Design locked to today's requirements | Score flexibility and headroom; define revisit triggers |
| Undocumented rationale | Repeated debates and lost knowledge | ADRs and trade study records |
| Treating the Pareto front as the decision | Stakeholder preference never applied | Add explicit preference elicitation step |
| Mixing units or scales without normalization | Distorted scores | Normalize and document method |

---

### Checklist for a CPS Trade Study

- [ ] Decision, scope, and decision owner are stated.
- [ ] Stakeholders and concerns are identified.
- [ ] Hard constraints are separated from optimization objectives.
- [ ] Criteria have units, measurement methods, and traceability to requirements.
- [ ] Alternatives include a baseline and cover the plausible design space.
- [ ] Evaluation methods and fidelity levels are justified; models are validated where possible.
- [ ] Infeasible designs are removed; the Pareto set is identified.
- [ ] Weights or preferences are elicited and documented.
- [ ] Sensitivity, uncertainty, and robustness analyses are performed.
- [ ] Cross-domain interactions (safety-security, timing-control, energy-performance) are examined.
- [ ] Decision and rationale are recorded and linked to requirements, views, and tests.
- [ ] Assumptions and revisit triggers are documented.

---

**Key Points**

- CPS design decisions are inherently multi-objective, with cyber and physical concerns coupled through timing, energy, safety, and security.
- A design space is defined by decision variables, constraints, and objectives; DSE explores it with enumeration, constraint solving, metaheuristics, and surrogate-assisted optimization.
- Pareto analysis exposes the genuine trade-offs; MCDA methods (WSM, AHP, TOPSIS, outranking) and scenario-based methods (ATAM, CBAM) support the final choice.
- Safety and compliance requirements should act as hard constraints, not tradeable scores.
- Robustness, sensitivity, and uncertainty analysis determine whether a conclusion can be trusted.
- Documented rationale and traceability make trade decisions auditable and revisitable.

**Conclusion**

Trade-off analysis and design space exploration turn competing CPS concerns into explicit, evidence-based decisions. By formalizing decision variables, constraints, and objectives, evaluating candidates with appropriately faithful models, exposing the Pareto front, and testing conclusions against uncertainty and changing preferences, engineers can select architectures that satisfy hard requirements while balancing timing, safety, security, cost, and lifecycle qualities. Numerical examples here are illustrative, and the behavior of tools, heuristics, and standards varies by version and domain, so validate models and confirm applicable standards before basing project decisions on them.

**Related Topics**

- Multi-Objective Evolutionary Optimization (NSGA-II, MOEA/D) for Engineering Design
- Bayesian Optimization and Surrogate Modeling
- Architecture Tradeoff Analysis Method (ATAM) and CBAM
- Analytic Hierarchy Process and Preference Elicitation
- Real-Time Scheduling and Task Allocation Optimization
- Co-Design of Control and Scheduling
- Safety-Security Co-Engineering Trade-Offs
- Reliability Modeling: RBD, Markov Models, and Common-Cause Failures
- Uncertainty Quantification and Robust Design
- Co-Simulation with FMI for Design Evaluation