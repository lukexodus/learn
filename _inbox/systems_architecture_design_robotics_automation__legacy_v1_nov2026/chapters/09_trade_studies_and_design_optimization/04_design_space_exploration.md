## Design Space Exploration


### Overview

Design Space Exploration (DSE) is the systematic generation, evaluation, and comparison of many candidate designs to understand how design choices affect system performance, cost, and risk, and to identify the best regions of the design space before committing to a detailed design. Where a trade study typically compares a handful of discrete concepts, DSE handles large combinatorial or continuous spaces in which parameters (link lengths, gear ratios, sensor placements, controller gains, compute allocations, architecture topologies) interact in ways that cannot be reasoned about by hand.

In Systems Architecture & Design for robotics and automation, DSE is applied to problems such as sizing a manipulator's links and actuators, choosing a sensor layout and compute platform for a mobile robot, allocating functions between hardware and software, configuring a multi-robot workcell, and tuning controller and planner parameters against throughput and safety targets.

**Key Points**

- DSE separates the *design space* (what can be varied), the *objective space* (what is measured), and the *evaluation model* (how a design maps to measures).
- Its outputs are typically a set of non-dominated (Pareto-optimal) designs plus sensitivity insight, not a single answer; a decision method such as weighted scoring, AHP, or TOPSIS then selects among them.
- The cost of evaluating a design usually dominates the exploration effort, which motivates sampling strategies, surrogate models, and staged fidelity.
- Results are only as trustworthy as the evaluation models; model validity should be established before exploration results are used to justify a decision.

---

### Exploration Workflow

```mermaid
flowchart TD
    A["Define objectives, constraints, and scope"] --> B["Parameterize design space"]
    B --> C["Build or select evaluation models"]
    C --> D["Screen: prune infeasible regions"]
    D --> E["Sample design points (DoE)"]
    E --> F["Evaluate designs (simulation, analysis, test)"]
    F --> G["Fit surrogate models (optional)"]
    G --> H["Search / optimize"]
    H --> I["Extract Pareto front and sensitivities"]
    I --> J{"Sufficient coverage and confidence?"}
    J -- "No" --> K["Refine space, models, or sampling"]
    K --> E
    J -- "Yes" --> L["Select via MCDA and document rationale"]
```

---

### Formulating the Problem

#### Design Variables

A design is a point $\mathbf{x} = (x_1, \dots, x_n)$ in the design space $\mathcal{X}$. Variables are of several types:

| Type | Description | Robotics example |
| --- | --- | --- |
| Continuous | Real-valued within bounds | Link length, controller gain, camera height |
| Integer | Whole-number counts | Number of joints, number of robots in a cell |
| Categorical | Unordered discrete choices | Gripper type, sensor modality, bus protocol |
| Ordinal | Ordered discrete choices | Motor frame size, compute tier |
| Structural / topological | Change the shape of the design itself | Serial versus parallel kinematics, centralized versus distributed control |

Mixed-variable spaces are common, and many algorithms handle only some types directly. Variable bounds, and the relationships among variables, should come from requirements and physical limits.

#### Objectives and Constraints

Each design is mapped by an evaluation function $\mathbf{f}(\mathbf{x})$ to objectives, subject to constraints:

$$\min_{\mathbf{x} \in \mathcal{X}} \; \mathbf{f}(\mathbf{x}) = \big(f_1(\mathbf{x}), \dots, f_k(\mathbf{x})\big)$$



$$\text{subject to} \quad g_i(\mathbf{x}) \le 0, \quad h_j(\mathbf{x}) = 0$$

Benefit objectives (payload, accuracy) are converted to minimization by negation. Hard requirements (safety limits, interface constraints) are expressed as constraints rather than objectives, so that a strong score elsewhere cannot compensate for violating them.

#### Design Space Size

For discrete variables the raw size is the product of the option counts:

$$|\mathcal{X}| = \prod_{i=1}^{n} m_i$$

**Example**

A mobile robot design with 4 drive types, 5 sensor suites, 3 compute platforms, 4 battery sizes, and 3 control architectures has $4 \cdot 5 \cdot 3 \cdot 4 \cdot 3 = 720$ combinations. Adding two continuous parameters makes the space infinite, and adding five more discrete choices with 4 options each multiplies the discrete count by $4^5 = 1024$, giving about 737,000 combinations. Exhaustive evaluation stops being practical quickly if each evaluation is expensive.

---

### Evaluation Models and Fidelity

The evaluation function may be an analytical formula, a physics simulation, a discrete-event or system-level simulation, a hardware-in-the-loop test, or a physical prototype. These differ in cost and accuracy.

| Fidelity level | Examples | Cost per evaluation | Typical use |
| --- | --- | --- | --- |
| Low | Closed-form sizing equations, rules of thumb, spreadsheets | Milliseconds | Broad screening |
| Medium | Kinematic and dynamic simulation, queueing models, network simulators | Seconds to minutes | Main exploration |
| High | High-fidelity multibody, finite element, or full-stack simulation with sensor models | Minutes to hours | Refining the shortlist |
| Physical | Prototype and hardware-in-the-loop tests | Days or more | Final validation |

**Multi-fidelity strategy**: explore broadly with low-fidelity models, then re-evaluate only promising designs at higher fidelity. This requires that low-fidelity rankings correlate with high-fidelity rankings; if they do not, screening may discard good designs. Correlation should be checked on a sample before relying on the low-fidelity model for pruning.

**Model validity**: each model has a valid range. Extrapolation beyond the range of validation data can produce plausible but wrong results, so bounds on the design space should stay within the domain where models have been checked.

---

### Sampling and Design of Experiments

Sampling chooses which design points to evaluate.

| Method | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Full factorial | Every combination of levels | Complete; reveals all interactions | Grows exponentially with variables |
| Fractional factorial | Structured subset of the full factorial | Efficient for main effects | Confounds some interactions |
| Random sampling | Independent uniform draws | Simple; easy to extend | Clumps and gaps at small sample sizes |
| Latin Hypercube Sampling (LHS) | Stratifies each variable into $N$ equal intervals and samples one point per interval | Better marginal coverage than random | Does not guarantee good joint coverage |
| Low-discrepancy sequences (Sobol, Halton) | Deterministic sequences that fill space evenly | Good coverage; extendable | Quality degrades in high dimensions for some sequences |
| Central composite / Box-Behnken | Structured designs for fitting quadratic response surfaces | Efficient for regression models | Suited to few continuous variables |
| Adaptive / sequential sampling | Choose next points based on results so far | Concentrates effort where informative | More complex to implement |

Common good practice is to spend an initial budget on a space-filling design, fit a model, and use it to direct further samples. A frequently quoted rule of thumb for the initial sample of a surrogate model is on the order of ten times the number of variables [Inference: this is a heuristic; the needed sample size depends on how nonlinear the response is].

```python
import numpy as np
from scipy.stats import qmc

# Design variables: link_length_m, motor_torque_Nm, gear_ratio
lower = np.array([0.30, 5.0, 20.0])
upper = np.array([0.90, 40.0, 120.0])

sampler = qmc.LatinHypercube(d=3, seed=0)
unit_samples = sampler.random(n=200)          # points in [0, 1]^3
designs = qmc.scale(unit_samples, lower, upper)

# Alternative: Sobol sequence (sample counts that are powers of two are preferred)
sobol = qmc.Sobol(d=3, scramble=True, seed=0)
sobol_designs = qmc.scale(sobol.random_base2(m=8), lower, upper)  # 256 points
```

---

### Evaluation Example: Manipulator Sizing

A simplified model illustrates the mapping from design variables to objectives. The arm has link length $L$ (m), a joint motor of rated torque $\tau$ (N·m), and a gear ratio $G$. Assume a payload $m_p$ held at full reach, gravity $g$, and a fixed motor mass model.

Static torque required at the joint:

$$\tau_{req} = m_p \, g \, L$$

Available output torque, with gearbox efficiency $\eta$:

$$\tau_{out} = \tau \, G \, \eta$$

Feasibility constraint: $\tau_{out} \ge \tau_{req}$. A cost objective might grow with torque and gear ratio, and a speed objective might fall with gear ratio because output speed is motor speed divided by $G$:

$$\omega_{out} = \frac{\omega_{motor}}{G}$$

```python
import numpy as np

G_ACC = 9.81

def evaluate(design, payload_kg=3.0, eta=0.85, motor_speed_rad_s=400.0):
    """Return (feasible, objectives) for one manipulator design.
    All model constants are illustrative placeholders."""
    L, tau, G = design
    tau_req = payload_kg * G_ACC * L
    tau_out = tau * G * eta
    feasible = tau_out >= tau_req

    omega_out = motor_speed_rad_s / G                 # rad/s at joint
    tip_speed = omega_out * L                         # m/s, benefit
    cost = 200.0 + 15.0 * tau + 2.0 * G + 400.0 * L   # arbitrary cost model
    reach = L                                         # m, benefit

    # Convert to minimization: negate benefit objectives
    return feasible, np.array([cost, -tip_speed, -reach])
```

The formulas are textbook statics, but the coefficients in the cost model and the omission of link mass, dynamics, and stiffness are deliberate simplifications; a real study would use a validated model.

---

### Dominance and the Pareto Front

Design $\mathbf{x}_a$ **dominates** $\mathbf{x}_b$ (for minimization) if:

$$f_i(\mathbf{x}_a) \le f_i(\mathbf{x}_b) \;\; \forall i \quad \text{and} \quad f_j(\mathbf{x}_a) < f_j(\mathbf{x}_b) \;\; \text{for some } j$$

The **Pareto front** is the set of non-dominated designs in objective space. It exposes the trade-off structure: moving along the front improves one objective only at the expense of another.

```python
import numpy as np

def pareto_mask(F):
    """F: (N, k) objective array, all objectives to be minimized.
    Returns boolean mask of non-dominated rows."""
    F = np.asarray(F, dtype=float)
    N = F.shape[0]
    mask = np.ones(N, dtype=bool)
    for i in range(N):
        if not mask[i]:
            continue
        dominated_by = np.all(F <= F[i], axis=1) & np.any(F < F[i], axis=1)
        if dominated_by.any():
            mask[i] = False
    return mask

# Usage: evaluate all sampled designs, drop infeasible, then filter
results = [(d, *evaluate(d)) for d in designs]
feasible_F = np.array([f for _, ok, f in results if ok])
front = feasible_F[pareto_mask(feasible_F)]
```

The pairwise implementation above is $O(N^2 k)$, which is adequate for thousands of points; larger sets use faster non-dominated sorting.

**Front quality metrics**

| Metric | Measures |
| --- | --- |
| Hypervolume | Volume of objective space dominated by the front, relative to a reference point; captures convergence and spread together |
| Generational distance | Average distance from found front to a reference front |
| Spread / spacing | Uniformity of point distribution along the front |
| Coverage | Fraction of one front dominated by another |

Hypervolume depends on the chosen reference point, so comparisons must use the same one.

---

### Search and Optimization Methods

| Method | Type | Handles | Notes |
| --- | --- | --- | --- |
| Exhaustive enumeration | Deterministic | Small discrete spaces | Guaranteed complete |
| Gradient-based (SQP, interior point) | Local | Smooth continuous problems | Fast; may stall in local optima; needs differentiable models |
| Simulated annealing | Stochastic, single-objective | Mixed spaces | Simple; tuning of cooling schedule matters |
| Genetic algorithm / evolutionary | Population-based | Mixed, non-smooth | Explores broadly; many evaluations |
| NSGA-II / NSGA-III | Multi-objective evolutionary | Mixed, multiple objectives | Common approach to approximating a Pareto front; NSGA-III targets many objectives |
| MOEA/D | Decomposition-based evolutionary | Multiple objectives | Splits problem into scalar subproblems |
| Particle swarm | Population-based | Continuous | Simple; convergence behavior problem-dependent |
| Bayesian optimization | Surrogate-guided sequential | Expensive, low-to-moderate dimension | Sample-efficient; scales poorly in high dimensions |
| Constraint programming / SAT / SMT / ILP | Exact combinatorial | Discrete, structured constraints | Effective for architecture allocation problems |

**Choosing a method**: use gradient-based or convex methods when models are smooth and cheap, evolutionary methods for non-smooth or mixed spaces with multiple objectives, Bayesian optimization when each evaluation is very expensive, and exact combinatorial solvers when the problem is primarily discrete with well-defined constraints. No method dominates across all problems, so results from a stochastic optimizer should be checked over multiple random seeds.

**Example: multi-objective search with NSGA-II**

```python
import numpy as np
from pymoo.core.problem import ElementwiseProblem
from pymoo.algorithms.moo.nsga2 import NSGA2
from pymoo.optimize import minimize

class ArmProblem(ElementwiseProblem):
    def __init__(self):
        super().__init__(
            n_var=3, n_obj=3, n_ieq_constr=1,
            xl=np.array([0.30, 5.0, 20.0]),
            xu=np.array([0.90, 40.0, 120.0]),
        )

    def _evaluate(self, x, out, *args, **kwargs):
        feasible, f = evaluate(x)
        out["F"] = f
        # pymoo convention: constraint g <= 0 is feasible
        L, tau, G = x
        out["G"] = np.array([3.0 * 9.81 * L - tau * G * 0.85])

res = minimize(ArmProblem(), NSGA2(pop_size=100),
               ("n_gen", 60), seed=1, verbose=False)
pareto_designs, pareto_objectives = res.X, res.F
```

This assumes the `pymoo` package is installed and that `evaluate` from the earlier example is in scope. API details can differ between `pymoo` versions, so check the installed version's documentation.

---

### Surrogate Modeling

A surrogate (metamodel) $\hat{f}(\mathbf{x})$ approximates an expensive evaluation function from a limited set of samples, so that search and sensitivity analysis can run on the cheap approximation.

| Surrogate | Characteristics |
| --- | --- |
| Polynomial response surface | Simple, interpretable; suitable for smooth, low-dimensional responses |
| Gaussian process (Kriging) | Provides prediction and uncertainty estimate; basis of Bayesian optimization; cost grows steeply with sample count |
| Radial basis functions | Flexible interpolation; no native uncertainty estimate |
| Random forest / gradient boosting | Handles mixed variables and non-smooth responses; limited extrapolation |
| Neural network | Scales to large datasets and high dimensions; needs substantial data and careful validation |

**Validation**: hold out data or use k-fold cross-validation and report error metrics such as root mean squared error and the coefficient of determination $R^2$:

$$R^2 = 1 - \frac{\sum_i (y_i - \hat{y}_i)^2}{\sum_i (y_i - \bar{y})^2}$$

A high $R^2$ on training data alone does not establish predictive quality; validation error is what matters. Surrogates should not be trusted outside the sampled region, and promising designs found on a surrogate should be re-evaluated with the true model.

```python
from sklearn.gaussian_process import GaussianProcessRegressor
from sklearn.gaussian_process.kernels import Matern, ConstantKernel
from sklearn.model_selection import cross_val_score
import numpy as np

X = designs                                                    # (N, 3) sampled designs
y = np.array([evaluate(d)[1][0] for d in designs])             # cost objective

kernel = ConstantKernel(1.0) * Matern(length_scale=np.ones(3), nu=2.5)
gp = GaussianProcessRegressor(kernel=kernel, normalize_y=True, n_restarts_optimizer=3)

scores = cross_val_score(gp, X, y, cv=5, scoring="r2")
print("cross-validated R^2:", scores.mean().round(3))
gp.fit(X, y)
mean, std = gp.predict(X[:5], return_std=True)
```

Variables should be scaled to comparable ranges before fitting anisotropic kernels; the example omits scaling for brevity.

---

### Sensitivity Analysis

Sensitivity analysis identifies which design variables most influence each objective, so that effort focuses on parameters that matter and irrelevant variables can be fixed.

| Technique | Description | Cost |
| --- | --- | --- |
| One-at-a-time (OAT) | Vary one variable from a baseline | Low; misses interactions |
| Morris method (elementary effects) | Randomized OAT trajectories that screen variables | Low to moderate; good for screening many variables |
| Regression-based (standardized coefficients) | Linear fit of output to inputs | Low; valid when response is near-linear |
| Sobol variance-based indices | Decompose output variance into contributions from each variable and interactions | High; needs many samples or a surrogate |

Sobol first-order and total-effect indices are defined as:

$$S_i = \frac{\mathrm{Var}\big(E[Y \mid X_i]\big)}{\mathrm{Var}(Y)}, \qquad
S_{T_i} = 1 - \frac{\mathrm{Var}\big(E[Y \mid X_{\sim i}]\big)}{\mathrm{Var}(Y)}$$

A large gap between $S_{T_i}$ and $S_i$ indicates that variable $i$ acts mainly through interactions with other variables.

---

### Handling Uncertainty and Robustness

Model parameters, environmental conditions, and manufacturing tolerances are uncertain, so a design that is optimal at nominal conditions may perform poorly in practice.

- **Robust design** seeks designs whose objectives are insensitive to variation, often by optimizing both a mean and a spread measure, such as $\mu_f + \kappa\,\sigma_f$.
- **Reliability-based design** constrains the probability of violating a requirement: $P\big(g(\mathbf{x}, \boldsymbol{\xi}) > 0\big) \le \alpha$, where $\boldsymbol{\xi}$ is the random input vector.
- **Scenario analysis** evaluates the same design under distinct operating conditions (payload extremes, floor friction, communication loss).
- **Monte Carlo propagation** samples uncertain inputs and estimates output distributions; the number of samples needed grows with the extremeness of the tail probability being estimated.

**Example**

For the manipulator, payload uncertainty of $\pm 20\%$ changes required torque proportionally, since $\tau_{req} = m_p g L$. A design with a torque margin below 20% at nominal payload violates the constraint at the upper payload bound, so the constraint should be evaluated at the worst-case payload or the margin made an explicit objective.

---

### Architecture-Level Exploration

DSE also applies to system architecture, where the variables are structural: which functions are allocated to which hardware, how many compute nodes exist, what network topology connects them, and where redundancy is placed.

Typical elements:

- **Function-to-resource allocation**: assign software functions to processors under constraints on compute, memory, latency, and safety integrity partitioning.
- **Topology selection**: compare centralized, zonal, and distributed compute and communication layouts.
- **Timing and schedulability analysis**: check that end-to-end latency budgets hold for each allocation.
- **Constraint-based search**: formulate allocation as an integer linear program or with a satisfiability solver, and add objectives such as cost, power, and redundancy level.

The latency constraint for a processing chain with stage latencies $L_s$ is:

$$\sum_{s \in \text{chain}} L_s \le L_{budget}$$

Because architecture variables are largely categorical, evolutionary algorithms and exact combinatorial solvers are more common here than gradient methods.

---

### Visualizing and Interpreting Results

| Technique | Use |
| --- | --- |
| Scatter plot matrix | Pairwise views of variables and objectives |
| Pareto front plot (2D / 3D) | Trade-off between two or three objectives |
| Parallel coordinates | Many variables and objectives on one plot; useful for filtering by range |
| Heat map / contour of response | Behavior over two variables |
| Tornado chart | Ranked sensitivity of one objective to each variable |
| Radar plot | Compare a few finalist designs across normalized objectives |
| Clustering of the front | Group similar Pareto designs to present a small number of representative options |

For more than three objectives, the front cannot be plotted directly, so parallel coordinates, dimensionality reduction, or filtering with constraints on secondary objectives are used.

---

### From Exploration to Decision

The Pareto front narrows the field but does not choose. Selection requires preference information:

1. **Filter** the front with hard constraints and minimum acceptable levels (thresholds) on each objective.
2. **Cluster** remaining designs into a manageable set of representative alternatives.
3. **Apply an MCDA method** such as weighted scoring, AHP, or TOPSIS, with weights elicited before looking at results.
4. **Test robustness**: check that the selected design is not fragile to small weight or model changes.
5. **Look for knee points**: regions of the front where a small loss in one objective buys a large gain in another, which are often attractive compromises.
6. **Validate** the chosen design with higher-fidelity models or prototypes before commitment.

---

### Tooling Landscape

| Category | Examples | Notes |
| --- | --- | --- |
| Optimization libraries | pymoo, DEAP, Platypus, SciPy optimize, Pyomo | Availability of algorithms varies by package |
| Bayesian optimization | BoTorch, Ax, scikit-optimize, Optuna | Suited to expensive evaluations |
| DoE and sensitivity | SALib, pyDOE, SciPy `qmc` | Sampling and Sobol/Morris analysis |
| Surrogate modeling | scikit-learn, GPyTorch, SMT | Gaussian processes and regressors |
| Simulation backends | MuJoCo, Gazebo, Isaac Sim, PyBullet, Simulink | Provide the evaluation function for robotics designs |
| Workflow and orchestration | Dakota, OpenMDAO, custom pipelines | Dakota and OpenMDAO support coupled analysis and optimization |

Package capabilities and APIs change between releases, so the documentation for the installed versions should be consulted.

---

### Common Pitfalls

- **Optimizing an invalid model**: exploring extensively on a model that has not been validated produces confident but unreliable conclusions.
- **Unbounded or poorly bounded space**: excessively wide bounds waste evaluations on infeasible regions, and bounds outside the model's validity range invite extrapolation.
- **Ignoring hard constraints in the objective**: folding safety limits into a weighted objective allows compensation instead of enforcing pass/fail.
- **Single optimizer run**: stochastic algorithms need multiple seeds; a single run can misrepresent the front.
- **Insufficient sampling for surrogates**: fitting flexible models to too few points, and skipping validation.
- **Curse of dimensionality**: coverage degrades rapidly as variables increase; reduce dimensions through sensitivity screening or fixing unimportant variables.
- **Treating the Pareto front as a decision**: the front still requires explicit preferences to select a design.
- **Mixed evaluation fidelity without checking correlation**: pruning with a low-fidelity model whose rankings disagree with the high-fidelity model.
- **Overfitting the nominal case**: choosing a design that is optimal only at nominal conditions and brittle to tolerances.
- **Unrecorded exploration setup**: failing to store seeds, model versions, and parameter bounds makes results unreproducible.
- **Comparing fronts with inconsistent metrics**: hypervolume comparisons using different reference points or normalizations.

---

### Documentation Template

1. Decision context, objectives, constraints, and stakeholders.
2. Design variables with types, bounds, and rationale.
3. Evaluation models, their fidelity, validity range, and validation evidence.
4. Sampling strategy, sample counts, and random seeds.
5. Search or optimization method, settings, and number of runs.
6. Surrogate models (if used) with validation error.
7. Pareto front, quality metrics, and sensitivity results.
8. Selection method, weights, and robustness checks.
9. Recommended design, residual risks, and conditions for revisiting the exploration.

---

### Related Topics

- Decision Analysis and Multi Criteria Methods
- Pugh Matrices and Weighted Scoring
- Analytic Hierarchy Process
- Multi-Objective Optimization and Pareto Fronts
- Design of Experiments and Response Surface Methodology
- Surrogate Modeling and Bayesian Optimization
- Sensitivity Analysis and Uncertainty Quantification
- Multidisciplinary Design Optimization (MDO)
- Robust and Reliability-Based Design
- Simulation-Based Verification and Validation