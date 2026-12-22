## Multi Objective Optimization and Pareto Fronts


### Overview

Multi-objective optimization (MOO) is the mathematical treatment of design problems with two or more conflicting objectives that must be improved simultaneously, such as minimizing cost while maximizing payload, or minimizing energy per task while maximizing throughput. Because improving one objective typically degrades another, no single design is best on every objective. The solution to a MOO problem is therefore a *set* of trade-off designs, the **Pareto front**, rather than a single optimum.

In Systems Architecture & Design for robotics and automation, MOO is used to size manipulators and actuators, tune controller and planner parameters, select sensor and compute configurations, allocate functions across hardware, and configure multi-robot workcells against throughput, energy, cost, mass, and safety-margin targets.

**Key Points**

- MOO separates *finding the trade-off set* (optimization) from *choosing within it* (decision making, which requires preference information).
- Pareto optimality is defined by dominance and needs no weights; scalarization methods introduce weights or targets to produce specific points on the front.
- Method choice depends on smoothness, convexity, evaluation cost, variable types, and the number of objectives.
- Front quality is judged by convergence, spread, and uniformity, using indicators such as hypervolume.

---

### Problem Formulation

A general MOO problem, with all objectives expressed as minimization (benefit objectives are negated), is:

$$\min_{\mathbf{x} \in \mathcal{X}} \; \mathbf{f}(\mathbf{x}) = \big(f_1(\mathbf{x}), \dots, f_k(\mathbf{x})\big)$$



$$\text{subject to} \quad g_i(\mathbf{x}) \le 0, \;\; i = 1,\dots,p; \qquad h_j(\mathbf{x}) = 0, \;\; j = 1,\dots,q$$

The mapping $\mathbf{f}: \mathcal{X} \to \mathbb{R}^k$ takes the **decision space** (design variables) to the **objective space**. The feasible set in decision space is $\mathcal{X}_f$, and its image is the feasible objective set $\mathcal{Z} = \mathbf{f}(\mathcal{X}_f)$.

Hard requirements (safety limits, interface constraints) belong in the constraints, not in the objectives, so a strong score on one objective cannot compensate for violating them.

---

### Dominance and Pareto Optimality

#### Definitions

A solution $\mathbf{x}_a$ **dominates** $\mathbf{x}_b$ (written $\mathbf{x}_a \prec \mathbf{x}_b$) if:

$$f_i(\mathbf{x}_a) \le f_i(\mathbf{x}_b) \;\; \forall i \quad \text{and} \quad \exists j: \; f_j(\mathbf{x}_a) < f_j(\mathbf{x}_b)$$

| Term | Meaning |
| --- | --- |
| Pareto optimal | No feasible solution dominates it |
| Pareto set | Set of Pareto-optimal points in decision space |
| Pareto front | Image of the Pareto set in objective space |
| Weakly Pareto optimal | No feasible solution is strictly better on *all* objectives |
| Ideal point $\mathbf{z}^{*}$ | Component-wise best value of each objective over the front, $z_i^{*} = \min f_i$ |
| Nadir point $\mathbf{z}^{nad}$ | Component-wise worst value of each objective over the *Pareto front* |
| Utopia point | A point slightly better than the ideal point in every component, used as a reference |

The ideal point is usually infeasible (it would require every objective to be optimal at once). The nadir point is harder to estimate than the ideal point, because it depends on the Pareto set rather than on individual single-objective optima.

**Example**

Four designs, minimizing (cost in $k, energy in Wh/task):

| Design | Cost | Energy | Status |
| --- | --- | --- | --- |
| A | 12 | 70 | Non-dominated |
| B | 18 | 55 | Non-dominated |
| C | 25 | 40 | Non-dominated |
| D | 20 | 65 | Dominated by B (B is cheaper... no: B costs 18 < 20 and uses 55 < 65) |

D is dominated by B because B is better on both objectives. A, B, and C each win on at least one objective against every other design, so they form the Pareto front of this set.

```mermaid
flowchart LR
    subgraph DS["Decision Space"]
        X1["x1: link length"]
        X2["x2: gear ratio"]
        X3["x3: sensor suite"]
    end
    subgraph EV["Evaluation Model"]
        M["f(x): simulation / analysis"]
    end
    subgraph OS["Objective Space"]
        F1["f1: cost"]
        F2["f2: energy"]
        F3["f3: -throughput"]
    end
    DS --> EV --> OS
    OS --> PF["Pareto front: non-dominated set"]
    PF --> DM["Decision maker applies preferences"]
```

---

### Front Geometry

The shape of the Pareto front determines which methods work.

| Property | Consequence |
| --- | --- |
| Convex front | Weighted-sum scalarization can reach every Pareto point |
| Non-convex (concave) front | Weighted sum cannot reach points in the non-convex region regardless of weights |
| Disconnected front | Gradient methods started in one segment may miss others; population methods are more robust |
| Discrete or mixed variables | Front is a discrete set of points; gradient-based methods do not apply directly |
| Degenerate or very flat regions | Small objective changes correspond to large design changes; interpret with care |

**Knee points** are regions where a small sacrifice in one objective buys a large gain in another, and they are often attractive compromise candidates.

---

### Scalarization Methods

Scalarization converts a MOO problem into one or more single-objective problems, each of which yields one point on the front when solved to optimality.

#### Weighted Sum

$$\min_{\mathbf{x}} \; \sum_{i=1}^{k} w_i f_i(\mathbf{x}), \qquad w_i \ge 0, \;\; \sum_i w_i = 1$$

Objectives should be normalized to comparable scales first, otherwise the largest-magnitude objective dominates. The method finds only points on the convex portion of the front, and evenly spaced weights generally do not produce evenly spaced solutions.

#### Epsilon-Constraint

Minimize one objective and convert the others into constraints:

$$\min_{\mathbf{x}} \; f_1(\mathbf{x}) \quad \text{s.t.} \quad f_i(\mathbf{x}) \le \varepsilon_i, \;\; i = 2,\dots,k$$

Varying $\varepsilon_i$ traces the front, including non-convex regions. The bounds should lie within the range between the ideal and nadir values, because tighter bounds are infeasible and looser bounds are inactive. Solutions of the basic form can be only weakly Pareto optimal; an augmented version adds a small penalty on slack variables to avoid this.

#### Weighted Chebyshev (Tchebycheff)

$$\min_{\mathbf{x}} \; \max_{i} \; w_i \big(f_i(\mathbf{x}) - z_i^{*}\big)$$

This minimizes the weighted worst-case distance to the ideal point and can reach non-convex regions. It is non-smooth, which complicates use with gradient-based solvers unless reformulated with an auxiliary variable $t$:

$$\min \; t \quad \text{s.t.} \quad w_i \big(f_i(\mathbf{x}) - z_i^{*}\big) \le t$$

#### Goal Programming and Reference-Point Methods

Goal programming minimizes deviation from target values $T_i$:

$$\min \; \sum_i \big(d_i^{+} + d_i^{-}\big) \quad \text{s.t.} \quad f_i(\mathbf{x}) + d_i^{-} - d_i^{+} = T_i$$

Reference-point methods minimize an achievement scalarizing function relative to a decision-maker-supplied aspiration point.

#### Normal Boundary Intersection (NBI)

NBI constructs evenly distributed points on the front by intersecting lines normal to the convex hull of individual minima with the boundary of the feasible objective set. It gives better spread than weighted sum for a comparable number of solves, though its guarantees are strongest for smooth problems.

| Method | Reaches non-convex front | Spread control | Complexity |
| --- | --- | --- | --- |
| Weighted sum | No | Poor | Low |
| Epsilon-constraint | Yes | Good, via $\varepsilon$ grid | Moderate; grid grows with $k$ |
| Weighted Chebyshev | Yes | Moderate | Moderate; non-smooth |
| NBI | Convex regions well; extensions exist | Good | Moderate |
| Goal / reference point | Depends on target | Targeted, not global | Low |

**Example**

For a manipulator with objectives cost $f_1$ and negated tip speed $f_2$, an epsilon-constraint sweep solves:

```python
import numpy as np
from scipy.optimize import minimize

# Illustrative model: x = [L (m), G (gear ratio)]
def cost(x):
    L, G = x
    return 200.0 + 400.0 * L + 2.0 * G

def neg_tip_speed(x):
    L, G = x
    return -(400.0 / G) * L   # omega_out * L, motor speed 400 rad/s

def torque_margin(x, payload=3.0, tau=20.0, eta=0.85):
    L, G = x
    return tau * G * eta - payload * 9.81 * L   # must be >= 0

bounds = [(0.30, 0.90), (20.0, 120.0)]
front = []
for eps in np.linspace(-20.0, -3.0, 12):          # bound on f2 = -tip speed
    cons = [
        {"type": "ineq", "fun": torque_margin},
        {"type": "ineq", "fun": lambda x, e=eps: e - neg_tip_speed(x)},  # f2 <= eps
    ]
    res = minimize(cost, x0=[0.6, 60.0], bounds=bounds,
                   constraints=cons, method="SLSQP")
    if res.success:
        front.append((cost(res.x), neg_tip_speed(res.x), res.x))
```

The model coefficients are placeholders and the `eps` range must be set from the actual ideal and nadir estimates; infeasible sweeps are skipped via `res.success`. A local solver returns local optima, so multi-start is advisable for non-convex models.

---

### Population-Based Evolutionary Algorithms

Multi-objective evolutionary algorithms (MOEAs) evolve a population of designs and approximate the whole front in a single run. They tolerate non-smooth, discontinuous, mixed-variable, and simulation-based models, at the price of many function evaluations and no optimality guarantee.

| Algorithm | Selection principle | Notes |
| --- | --- | --- |
| NSGA-II | Non-dominated sorting plus crowding distance | Widely used for 2 to 3 objectives; crowding distance loses effectiveness as objectives increase |
| NSGA-III | Non-dominated sorting plus reference-direction niching | Designed for many objectives (roughly four or more) |
| SPEA2 | Strength-based fitness plus nearest-neighbor density | Uses an external archive |
| MOEA/D | Decomposes the problem into scalar subproblems solved cooperatively | Efficient with smooth scalarizations; spread depends on weight vectors |
| SMS-EMOA / indicator-based | Selection driven by hypervolume contribution | Strong convergence and spread; hypervolume cost grows with objectives |
| Multi-objective PSO | Swarm with external archive of non-dominated solutions | Behavior is problem-dependent |
| Multi-objective Bayesian optimization | Surrogate models with acquisition functions such as expected hypervolume improvement | Sample-efficient for expensive evaluations; scales poorly to high dimension |

#### NSGA-II Mechanics

1. Combine parent and offspring populations.
2. Sort into non-dominated fronts $F_1, F_2, \dots$ (rank 1 is the current best).
3. Fill the next generation front by front; for the last partially admitted front, prefer solutions with larger **crowding distance**, which favors spread.

Crowding distance of solution $i$ within its front, summed over objectives $m$ (with boundary solutions assigned infinity):

$$d_i = \sum_{m=1}^{k} \frac{f_m^{(i+1)} - f_m^{(i-1)}}{f_m^{\max} - f_m^{\min}}$$

where superscripts denote the neighbors of $i$ after sorting on objective $m$.

```python
import numpy as np
from pymoo.core.problem import ElementwiseProblem
from pymoo.algorithms.moo.nsga2 import NSGA2
from pymoo.optimize import minimize

class ManipulatorProblem(ElementwiseProblem):
    def __init__(self):
        super().__init__(n_var=2, n_obj=2, n_ieq_constr=1,
                         xl=np.array([0.30, 20.0]),
                         xu=np.array([0.90, 120.0]))

    def _evaluate(self, x, out, *args, **kwargs):
        L, G = x
        out["F"] = [200.0 + 400.0 * L + 2.0 * G,        # minimize cost
                    -(400.0 / G) * L]                    # minimize -tip speed
        # pymoo convention: G <= 0 is feasible
        out["G"] = [3.0 * 9.81 * L - 20.0 * G * 0.85]

res = minimize(ManipulatorProblem(), NSGA2(pop_size=100),
               ("n_gen", 80), seed=1, verbose=False)
pareto_X, pareto_F = res.X, res.F
```

This assumes the `pymoo` package is installed; API details vary between versions, so check the installed version's documentation. Because evolutionary search is stochastic, run several seeds and compare the resulting fronts.

**Key Points**

- Population methods approximate the front in one run but need hundreds to thousands of evaluations; use surrogates when each evaluation is expensive.
- Dominance-based selection pressure weakens as the number of objectives grows, since most solutions become mutually non-dominated; many-objective algorithms (NSGA-III, MOEA/D, indicator-based) address this.
- Constraint handling (feasibility-first rules, penalties, repair) materially affects results and should be documented.

---

### Quality Indicators

Comparing fronts requires indicators that capture convergence (closeness to the true front) and diversity (spread and uniformity).

| Indicator | Measures | Requires reference front? |
| --- | --- | --- |
| Hypervolume (HV) | Volume dominated by the front relative to a reference point | No (needs reference point) |
| Inverted generational distance (IGD) | Mean distance from reference-front points to the nearest found point | Yes |
| Generational distance (GD) | Mean distance from found points to the reference front | Yes |
| Spacing / spread | Uniformity along the front | No |
| Epsilon indicator | Smallest shift needed for one front to dominate another | Yes (or compare two fronts) |
| Coverage (C-metric) | Fraction of one front dominated by another | No |

Hypervolume, for a front $P$ and reference point $\mathbf{r}$ (worse than all front points in every objective):

$$HV(P, \mathbf{r}) = \lambda\!\left(\bigcup_{\mathbf{p} \in P} \big[\,p_1, r_1\big] \times \cdots \times \big[\,p_k, r_k\big]\right)$$

where $\lambda$ is Lebesgue measure. HV is the only widely used indicator that is strictly monotonic with respect to Pareto dominance, but results depend on the reference point and on objective normalization, so comparisons must use identical choices. Exact computation cost grows rapidly with the number of objectives.

**Example**

For two minimization objectives, a front sorted by $f_1$ ascending, $(1,4)$, $(2,2)$, $(4,1)$, with reference point $\mathbf{r} = (5, 5)$. Sweeping left to right:

$$HV = (2-1)(5-4) + (4-2)(5-2) + (5-4)(5-1) = 1 + 6 + 4 = 11$$

```python
import numpy as np

def hypervolume_2d(F, ref):
    """2-objective minimization hypervolume. F: (N, 2); ref: (2,)."""
    F = np.asarray(F, dtype=float)
    F = F[np.all(F < ref, axis=1)]
    F = F[np.argsort(F[:, 0])]
    # keep non-dominated only
    nd, best_f2 = [], np.inf
    for p in F:
        if p[1] < best_f2:
            nd.append(p)
            best_f2 = p[1]
    nd = np.array(nd)
    hv, prev_f1 = 0.0, None
    for i, p in enumerate(nd):
        next_f1 = nd[i + 1, 0] if i + 1 < len(nd) else ref[0]
        hv += (next_f1 - p[0]) * (ref[1] - p[1])
    return hv

print(hypervolume_2d([[1, 4], [2, 2], [4, 1]], np.array([5.0, 5.0])))  # 11.0
```

---

### Constraint and Preference Handling

| Approach | Description | Caution |
| --- | --- | --- |
| Feasibility-first (constrained dominance) | Feasible beats infeasible; among infeasible, smaller violation wins | Common default in MOEAs |
| Penalty functions | Add violation penalty to objectives | Penalty scale is hard to tune |
| Repair operators | Project infeasible designs back into the feasible set | Problem-specific; may bias the search |
| Preference articulation a priori | Weights or targets given before search | Depends on early, possibly inaccurate preferences |
| Interactive | Decision maker steers between iterations | Requires engaged decision maker; time-intensive |
| A posteriori | Generate the front first, then choose | Most common in engineering; needs a well-spread front |

---

### Selecting a Design from the Front

The Pareto front narrows the field but does not choose. A defensible selection process:

1. **Filter** with hard constraints and minimum acceptable thresholds on each objective.
2. **Normalize** objectives, for example with the ideal and nadir points:

$$\tilde{f}_i = \frac{f_i - z_i^{*}}{z_i^{nad} - z_i^{*}}$$

3. **Identify candidates** such as knee points, the point closest to the ideal in normalized space, or cluster representatives.
4. **Apply an MCDA method** such as weighted scoring, AHP, or TOPSIS, with weights elicited before inspecting results.
5. **Test robustness** to small changes in weights and model parameters.
6. **Validate** the chosen design with a higher-fidelity model or prototype.

```python
import numpy as np

def pick_compromise(F, ideal=None, nadir=None, weights=None):
    """Return index of the front point closest to ideal in normalized space."""
    F = np.asarray(F, dtype=float)
    ideal = F.min(axis=0) if ideal is None else np.asarray(ideal)
    nadir = F.max(axis=0) if nadir is None else np.asarray(nadir)
    span = np.where(nadir - ideal > 0, nadir - ideal, 1.0)
    Fn = (F - ideal) / span
    w = np.ones(F.shape[1]) / F.shape[1] if weights is None else np.asarray(weights)
    return int(np.argmin(np.sqrt(((Fn * w) ** 2).sum(axis=1))))
```

When `nadir` is estimated from the found front only, it can understate the true nadir, so the normalization is approximate. The closest-to-ideal rule is one heuristic among several and is sensitive to normalization and weights.

---

### Visualization

| Technique | Use |
| --- | --- |
| 2D scatter of the front | Two objectives; label knee and extreme points |
| 3D scatter or surface | Three objectives; rotation or projections help readability |
| Scatter-plot matrix | Pairwise objective projections for $k \ge 3$ |
| Parallel coordinates | Many objectives and variables; filter by range brushing |
| Radar (spider) plot | Compare a few finalist designs on normalized objectives |
| Heat maps or level diagrams | Show distance-to-ideal alongside each objective |
| Decision-variable plots against front position | Reveal which variables drive the trade-off |

---

### Robotics Application: Mobile Robot Configuration

A representative trade-off: battery capacity, drive power, and payload against cost, mission range, and mass.

- **Variables**: battery capacity (categorical or ordinal), wheel diameter (continuous), motor size (ordinal), compute platform (categorical), sensor suite (categorical).
- **Objectives**: minimize cost, minimize mass, maximize range (negated).
- **Constraints**: minimum payload, maximum stopping distance at top speed, thermal limits.

The stopping-distance constraint couples perception-to-actuation latency with speed:

$$d_{stop} = v \cdot L_{total} + \frac{v^2}{2a} \le d_{allowed}$$

Because the variables are mixed and the evaluation model is typically a simulation, an evolutionary or Bayesian multi-objective method is the usual choice, followed by MCDA selection on the resulting front.

---

### Common Pitfalls

- **Weights standing in for the front**: relying on a single weighted-sum run hides the trade-off structure and misses non-convex regions.
- **Unnormalized objectives**: objectives with large numeric ranges dominate scalarized formulations and crowding-distance calculations.
- **Constraints folded into objectives**: allows safety or compliance violations to be traded away.
- **Single stochastic run**: MOEAs can return different fronts across seeds; assess variability with multiple runs and indicator statistics.
- **Wrong algorithm for the objective count**: dominance-based methods degrade for many objectives.
- **Comparing fronts inconsistently**: hypervolume with different reference points or normalizations gives misleading comparisons.
- **Optimizing an unvalidated model**: an accurate-looking front on an invalid model is still unreliable.
- **Ignoring uncertainty**: a front computed at nominal parameters may not hold under tolerances; consider robust formulations such as optimizing mean and spread.
- **Misreading the nadir**: estimating it from a poor front distorts normalization.
- **Treating the front as the decision**: a preference-based selection step and documented rationale are still required.
- **Poorly spread fronts**: clustered solutions leave gaps that hide viable compromises; check spacing indicators and adjust weight vectors, reference directions, or population size.

---

### Documentation Template

1. Decision context, objectives, constraints, and stakeholders.
2. Design variables with types, bounds, and rationale.
3. Objective definitions, direction, units, and normalization.
4. Evaluation model, fidelity, validity range, and validation evidence.
5. Method and settings (scalarization parameters or MOEA population, generations, operators, seeds).
6. Number of independent runs and indicator statistics (for example median and spread of hypervolume).
7. Resulting front, ideal and nadir estimates, and knee-point analysis.
8. Selection method, weights, and robustness checks.
9. Recommended design, residual risks, and conditions for revisiting the study.

---

### Related Topics

- Decision Analysis and Multi Criteria Methods
- Design Space Exploration
- Analytic Hierarchy Process
- Pugh Matrices and Weighted Scoring
- Surrogate Modeling and Bayesian Optimization
- Many-Objective Optimization and Reference-Direction Methods
- Robust and Reliability-Based Design Optimization
- Multidisciplinary Design Optimization (MDO)
- Sensitivity Analysis and Uncertainty Quantification
- Simulation-Based Verification and Validation