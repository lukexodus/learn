## Constrained Optimization and KKT Conditions


### Overview

Constrained optimization seeks to minimize an objective subject to restrictions on the decision variables. The general nonlinear program (NLP) is:

$$\min_{\mathbf{x} \in \mathbb{R}^n} \; f(\mathbf{x}) \quad \text{s.t.} \quad c_i(\mathbf{x}) = 0,\; i \in \mathcal{E}; \qquad c_j(\mathbf{x}) \le 0,\; j \in \mathcal{I}$$

where $f$ is the objective, $c_i$ ($i \in \mathcal{E}$) are equality constraints, and $c_j$ ($j \in \mathcal{I}$) are inequality constraints. The **feasible set** is $\Omega = \{\mathbf{x} : c_i(\mathbf{x}) = 0,\ c_j(\mathbf{x}) \le 0\}$.

The Karush-Kuhn-Tucker (KKT) conditions are the first-order necessary conditions for optimality in constrained problems. They generalize the unconstrained condition $\nabla f = \mathbf{0}$ by introducing Lagrange multipliers that balance the objective gradient against the constraint gradients.

Applications in robotics and automation:

- **Inverse kinematics with limits:** joint position, velocity, and torque bounds, plus task-space constraints.
- **Trajectory optimization:** dynamics as equality constraints, obstacle avoidance and actuator limits as inequalities.
- **Model predictive control (MPC):** finite-horizon optimal control with state and input constraints solved at every control cycle.
- **Grasp planning and force distribution:** friction-cone constraints on contact forces.
- **Whole-body control:** quadratic programs enforcing contact, torque, and friction constraints.
- **Task and motion planning:** collision-free path constraints and kinematic feasibility.
- **Resource allocation in automation:** scheduling and flow problems with capacity constraints.

**Key Points**

- KKT conditions are necessary under a constraint qualification and sufficient for convex problems.
- Multipliers have a sensitivity interpretation: they measure how the optimal cost changes when a constraint is relaxed.
- Most practical algorithms (SQP, interior-point, augmented Lagrangian) can be understood as methods for solving the KKT system.

---

### Problem Classes

| Class | Objective | Constraints | Properties |
| --- | --- | --- | --- |
| Linear program (LP) | Linear | Linear | Convex; solution at a vertex |
| Quadratic program (QP) | Quadratic | Linear | Convex if Hessian is positive semidefinite |
| Quadratically constrained QP (QCQP) | Quadratic | Quadratic | Convex under semidefiniteness conditions |
| Second-order cone program (SOCP) | Linear | Second-order cone | Convex; models friction cones |
| Semidefinite program (SDP) | Linear | Matrix inequalities | Convex; used in relaxations and certificates |
| General NLP | Nonlinear | Nonlinear | Generally nonconvex; local solutions |
| Mixed-integer program (MIP) | Any | Includes integer variables | Combinatorial; NP-hard in general |

A problem is **convex** if $f$ is convex, the inequality constraint functions $c_j$ are convex, and the equality constraints are affine. For convex problems, any local minimizer is global.

---

### Equality-Constrained Problems and Lagrange Multipliers

Consider $\min f(\mathbf{x})$ s.t. $\mathbf{c}(\mathbf{x}) = \mathbf{0}$ with $\mathbf{c}: \mathbb{R}^n \to \mathbb{R}^p$.

#### Lagrangian

$$\mathcal{L}(\mathbf{x}, \boldsymbol{\lambda}) = f(\mathbf{x}) + \boldsymbol{\lambda}^\top \mathbf{c}(\mathbf{x})$$

#### First-Order Condition

At a local minimizer $\mathbf{x}^*$ where the constraint gradients are linearly independent (LICQ), there exists $\boldsymbol{\lambda}^*$ such that:

$$\nabla f(\mathbf{x}^*) + \sum_{i} \lambda_i^* \nabla c_i(\mathbf{x}^*) = \mathbf{0}, \qquad \mathbf{c}(\mathbf{x}^*) = \mathbf{0}$$

**Geometric meaning:** at the optimum, $\nabla f$ lies in the span of the constraint gradients, so no feasible direction (tangent to the constraint surface) can reduce $f$ to first order.

#### Worked Illustration

Minimize $f(x, y) = x^2 + y^2$ s.t. $x + y - 1 = 0$. The Lagrangian is $\mathcal{L} = x^2 + y^2 + \lambda(x + y - 1)$. Stationarity gives:

$$2x + \lambda = 0, \quad 2y + \lambda = 0, \quad x + y = 1$$

so $x = y = 1/2$, $\lambda^* = -1$, and $f^* = 1/2$. This is the point on the line closest to the origin.

---

### The KKT Conditions

For the general NLP with Lagrangian:

$$\mathcal{L}(\mathbf{x}, \boldsymbol{\lambda}, \boldsymbol{\mu}) = f(\mathbf{x}) + \sum_{i \in \mathcal{E}} \lambda_i c_i(\mathbf{x}) + \sum_{j \in \mathcal{I}} \mu_j c_j(\mathbf{x})$$

a point $\mathbf{x}^*$ with multipliers $(\boldsymbol{\lambda}^*, \boldsymbol{\mu}^*)$ satisfies the KKT conditions if:

| Condition | Statement |
| --- | --- |
| Stationarity | $\nabla_{\mathbf{x}}\mathcal{L}(\mathbf{x}^*, \boldsymbol{\lambda}^*, \boldsymbol{\mu}^*) = \nabla f(\mathbf{x}^*) + \sum_i \lambda_i^*\nabla c_i(\mathbf{x}^*) + \sum_j \mu_j^*\nabla c_j(\mathbf{x}^*) = \mathbf{0}$ |
| Primal feasibility | $c_i(\mathbf{x}^*) = 0$ for $i \in \mathcal{E}$; $c_j(\mathbf{x}^*) \le 0$ for $j \in \mathcal{I}$ |
| Dual feasibility | $\mu_j^* \ge 0$ for all $j \in \mathcal{I}$ |
| Complementary slackness | $\mu_j^* \, c_j(\mathbf{x}^*) = 0$ for all $j \in \mathcal{I}$ |

**Sign convention:** the conditions above use the minimization form with constraints $c_j \le 0$ and multipliers $\mu_j \ge 0$. Texts using $c_j \ge 0$ write $\nabla f = \sum \mu_j \nabla c_j$ with $\mu_j \ge 0$; the two forms are equivalent, so verify the convention of any solver or reference.

#### Interpretation

- **Active constraints** ($c_j(\mathbf{x}^*) = 0$) may carry positive multipliers; **inactive constraints** ($c_j(\mathbf{x}^*) < 0$) must have $\mu_j^* = 0$ by complementary slackness, so they do not influence the local solution.
- The stationarity condition states that $-\nabla f(\mathbf{x}^*)$ lies in the cone generated by the gradients of the active inequality constraints (together with the span of the equality-constraint gradients). Intuitively, the objective "pushes" the solution against the constraints, and each multiplier is the magnitude of the counterforce.
- Multiplier sensitivity: if constraint $j$ is relaxed to $c_j(\mathbf{x}) \le \epsilon$, then under regularity conditions $\partial f^*/\partial\epsilon = -\mu_j^*$. Large multipliers identify the constraints that most limit performance.

---

### Constraint Qualifications

KKT conditions are necessary for a local minimizer only when a **constraint qualification (CQ)** holds. Without one, the minimizer may fail to satisfy KKT.

| CQ | Statement | Notes |
| --- | --- | --- |
| LICQ (Linear Independence) | Gradients of active constraints at $\mathbf{x}^*$ are linearly independent | Most common; implies unique multipliers |
| MFCQ (Mangasarian-Fromovitz) | Equality gradients independent and a direction exists that strictly decreases all active inequalities | Weaker than LICQ; multiplier set is bounded but may be non-unique |
| Linear constraints | All constraints affine | KKT necessary without further assumptions |
| Slater's condition | Convex problem with a strictly feasible point ($c_j(\mathbf{x}) < 0$) | Guarantees strong duality and KKT necessity for convex problems |

**Counterexample (CQ failure):** minimize $x$ s.t. $x^2 \le 0$. The only feasible point is $x = 0$, which is the minimizer, but $\nabla f = 1$ and $\nabla c = 2x = 0$ at $x = 0$, so stationarity $1 + \mu \cdot 0 = 0$ cannot hold. KKT fails because no CQ is satisfied.

**Practical relevance in robotics:** redundant or degenerate constraints (for example, duplicated joint limits, or contact constraints in singular configurations) violate LICQ and produce singular KKT matrices and non-unique multipliers, which cause numerical difficulty.

---

### Sufficient Conditions

#### Convex Problems

For a convex problem satisfying a CQ, KKT conditions are **necessary and sufficient** for global optimality.

#### Second-Order Conditions (Nonconvex)

Define the **critical cone** (or, under LICQ and strict complementarity, the null space of the active-constraint Jacobian):

$$\mathcal{C}(\mathbf{x}^*) = \{\mathbf{d} : \nabla c_i(\mathbf{x}^*)^\top\mathbf{d} = 0,\ i \in \mathcal{E};\ \nabla c_j(\mathbf{x}^*)^\top\mathbf{d} = 0,\ j \in \mathcal{A}^+;\ \nabla c_j(\mathbf{x}^*)^\top\mathbf{d} \le 0,\ j \in \mathcal{A}^0\}$$

where $\mathcal{A}^+$ contains active inequalities with $\mu_j^* > 0$ and $\mathcal{A}^0$ contains active inequalities with $\mu_j^* = 0$.

- **Necessary:** $\mathbf{d}^\top \nabla^2_{\mathbf{xx}}\mathcal{L}(\mathbf{x}^*, \boldsymbol{\lambda}^*, \boldsymbol{\mu}^*)\,\mathbf{d} \ge 0$ for all $\mathbf{d} \in \mathcal{C}(\mathbf{x}^*)$.
- **Sufficient:** KKT holds and $\mathbf{d}^\top \nabla^2_{\mathbf{xx}}\mathcal{L}\,\mathbf{d} > 0$ for all nonzero $\mathbf{d} \in \mathcal{C}(\mathbf{x}^*)$.

The Hessian of the Lagrangian, not of $f$, is what matters, because constraint curvature contributes.

**Strict complementarity** means $\mu_j^* > 0$ for every active inequality; it simplifies the critical cone to a subspace and improves algorithmic behavior.

---

### Lagrangian Duality

The **dual function** is:

$$g(\boldsymbol{\lambda}, \boldsymbol{\mu}) = \inf_{\mathbf{x}} \mathcal{L}(\mathbf{x}, \boldsymbol{\lambda}, \boldsymbol{\mu}), \quad \boldsymbol{\mu} \ge \mathbf{0}$$

and the **dual problem** is $\max_{\boldsymbol{\lambda}, \boldsymbol{\mu} \ge 0} g(\boldsymbol{\lambda}, \boldsymbol{\mu})$.

- **Weak duality:** $d^* \le p^*$ always holds ($g$ is concave and lower-bounds the primal optimum).
- **Strong duality:** $d^* = p^*$ holds for convex problems satisfying Slater's condition; the duality gap is then zero.
- Under strong duality with differentiable functions, any primal-dual optimal pair satisfies the KKT conditions, and any KKT point of a convex problem is a primal-dual optimal pair.

Duality supplies optimality certificates (a small duality gap proves near-optimality) and underlies dual decomposition and ADMM for distributed and multi-robot optimization.

---

### Worked Example: KKT with an Inequality Constraint

Minimize $f(x, y) = (x - 2)^2 + (y - 1)^2$ subject to $x^2 + y^2 \le 1$.

The Lagrangian is $\mathcal{L} = (x-2)^2 + (y-1)^2 + \mu(x^2 + y^2 - 1)$.

**Stationarity:**

$$2(x - 2) + 2\mu x = 0 \;\Rightarrow\; x = \frac{2}{1 + \mu}, \qquad 2(y - 1) + 2\mu y = 0 \;\Rightarrow\; y = \frac{1}{1 + \mu}$$

**Case 1: constraint inactive** ($\mu = 0$). Then $(x, y) = (2, 1)$, with $x^2 + y^2 = 5 > 1$, which is infeasible.

**Case 2: constraint active** ($x^2 + y^2 = 1$, $\mu \ge 0$). Substituting:

$$\frac{4 + 1}{(1+\mu)^2} = 1 \;\Rightarrow\; 1 + \mu = \sqrt{5} \;\Rightarrow\; \mu = \sqrt{5} - 1 \approx 1.236 > 0$$

so $(x^*, y^*) = (2/\sqrt{5},\ 1/\sqrt{5}) \approx (0.894,\ 0.447)$.

All KKT conditions hold, and the problem is convex (convex objective, convex constraint), so this is the global minimizer: the projection of the point $(2, 1)$ onto the unit disk. The positive multiplier confirms the constraint is binding.

---

### Worked Example: Robotics QP with Bounds (Resolved-Rate IK)

Given a desired end-effector velocity $\dot{\mathbf{x}}_d$, Jacobian $J(\mathbf{q})$, and joint velocity limits, solve:

$$\min_{\dot{\mathbf{q}}} \; \tfrac{1}{2}\lVert J\dot{\mathbf{q}} - \dot{\mathbf{x}}_d\rVert^2 + \tfrac{\epsilon}{2}\lVert\dot{\mathbf{q}}\rVert^2 \quad \text{s.t.} \quad \dot{\mathbf{q}}_{min} \le \dot{\mathbf{q}} \le \dot{\mathbf{q}}_{max}$$

This is a convex QP (the regularization $\epsilon > 0$ makes the Hessian $J^\top J + \epsilon I$ positive definite, which also gives robustness near singularities). The KKT conditions have a transparent form: with multipliers $\boldsymbol{\mu}^+ \ge 0$ for the upper bounds and $\boldsymbol{\mu}^- \ge 0$ for the lower bounds,

$$(J^\top J + \epsilon I)\dot{\mathbf{q}} - J^\top\dot{\mathbf{x}}_d + \boldsymbol{\mu}^+ - \boldsymbol{\mu}^- = \mathbf{0}$$

with complementary slackness $\mu_i^+(\dot q_i - \dot q_{max,i}) = 0$ and $\mu_i^-(\dot q_{min,i} - \dot q_i) = 0$. A joint sitting at a limit has a positive multiplier; all other joints are unconstrained.

**Example**

```python
import numpy as np
from scipy.optimize import minimize, lsq_linear

# Planar 3-link arm
L = np.array([0.4, 0.3, 0.2])

def jacobian(q):
    c = np.cumsum(q)
    J = np.zeros((2, 3))
    for i in range(3):
        J[0, i] = -np.sum(L[i:] * np.sin(c[i:]))
        J[1, i] =  np.sum(L[i:] * np.cos(c[i:]))
    return J

q = np.array([0.3, 0.6, 0.4])
xdot_d = np.array([0.5, 0.2])
qd_max = 0.6 * np.ones(3)          # rad/s
eps = 1e-3

J = jacobian(q)
# Stack regularization into a bounded linear least-squares problem
A = np.vstack([J, np.sqrt(eps) * np.eye(3)])
b = np.concatenate([xdot_d, np.zeros(3)])

sol = lsq_linear(A, b, bounds=(-qd_max, qd_max), method="bvls")
qdot = sol.x
print("qdot:", qdot)
print("task error:", np.linalg.norm(J @ qdot - xdot_d))

# Recover the multipliers from the stationarity condition
grad = (J.T @ J + eps * np.eye(3)) @ qdot - J.T @ xdot_d
at_upper = np.isclose(qdot,  qd_max)
at_lower = np.isclose(qdot, -qd_max)
mu = np.where(at_upper, -grad, 0.0) + np.where(at_lower, grad, 0.0)
print("active-bound multipliers (>= 0 expected):", mu)
```

**Output**

Values depend on the configuration and limits chosen; the qualitative behavior is that joints hitting a bound have nonnegative multipliers, and free joints have zero multipliers.

```text
qdot: [array of 3 joint rates, some possibly saturated at +/-0.6]
task error: small if limits permit, larger if bounds are active
active-bound multipliers (>= 0 expected): nonzero only at saturated joints
```

[Inference] Whether any joint saturates for these specific numbers depends on the computed Jacobian, so treat the printed values as illustrative rather than fixed.

---

### Worked Example: General NLP with SciPy (SLSQP)

Trajectory-style problem: choose a 2D point closest to a goal while satisfying an equality (staying on a line) and an inequality (staying outside a circular obstacle, a nonconvex constraint).

**Example**

```python
import numpy as np
from scipy.optimize import minimize

goal = np.array([3.0, 1.0])
obs_c, obs_r = np.array([1.5, 0.5]), 0.6

f = lambda z: 0.5 * np.sum((z - goal) ** 2)
grad_f = lambda z: z - goal

constraints = [
    # equality: point must satisfy y = 0.25 x + 0.1
    {"type": "eq",   "fun": lambda z: z[1] - 0.25 * z[0] - 0.1},
    # inequality (SciPy convention: fun >= 0): stay outside the obstacle
    {"type": "ineq", "fun": lambda z: np.sum((z - obs_c) ** 2) - obs_r ** 2},
]

res = minimize(f, x0=np.array([0.0, 0.0]), jac=grad_f,
               constraints=constraints, method="SLSQP",
               options={"ftol": 1e-10, "maxiter": 200})
print(res.success, res.x, res.fun)
```

SciPy's `ineq` convention is $g(\mathbf{x}) \ge 0$, the opposite sign of the $c_j \le 0$ form used in the KKT table above. The obstacle constraint is nonconvex, so the returned point is a local KKT point and depends on the starting guess.

---

### Algorithms Based on KKT Conditions

#### Active-Set Methods

Guess the set of active inequalities, solve the resulting equality-constrained problem, then add or drop constraints based on violated feasibility or negative multipliers. Efficient for small to medium QPs and when a good warm start exists (common in MPC where consecutive problems are similar).

#### Sequential Quadratic Programming (SQP)

At iterate $\mathbf{x}_k$, solve a QP built from the local model:

$$\min_{\mathbf{d}} \; \nabla f_k^\top\mathbf{d} + \tfrac{1}{2}\mathbf{d}^\top B_k\mathbf{d} \quad \text{s.t.} \quad c_i(\mathbf{x}_k) + \nabla c_i(\mathbf{x}_k)^\top\mathbf{d} = 0,\ \ c_j(\mathbf{x}_k) + \nabla c_j(\mathbf{x}_k)^\top\mathbf{d} \le 0$$

where $B_k$ approximates $\nabla^2_{\mathbf{xx}}\mathcal{L}$ (often by BFGS with damping). A merit function or filter globalizes convergence. Its multipliers come from the QP solution. SQP typically converges superlinearly near a solution and handles nonlinear constraints accurately; it is the basis of SNOPT and SLSQP, and of many trajectory-optimization tools.

#### Interior-Point (Barrier) Methods

Replace inequalities with slack variables $s_j > 0$ and a logarithmic barrier:

$$\min_{\mathbf{x}, \mathbf{s}} \; f(\mathbf{x}) - \tau\sum_j \ln s_j \quad \text{s.t.} \quad c_j(\mathbf{x}) + s_j = 0,\ \ c_i(\mathbf{x}) = 0$$

and drive $\tau \to 0$. The perturbed KKT conditions replace complementary slackness with $\mu_j s_j = \tau$. Newton's method on this system yields iterations whose cost scales with a sparse KKT solve, making the approach well suited to large sparse problems (IPOPT is a widely used implementation).

#### Penalty and Augmented Lagrangian Methods

- **Quadratic penalty:** $f(\mathbf{x}) + \tfrac{\rho}{2}\sum_i c_i(\mathbf{x})^2$; requires $\rho \to \infty$, which worsens conditioning.
- **Augmented Lagrangian:** for equality constraints,

$$\mathcal{L}_\rho(\mathbf{x}, \boldsymbol{\lambda}) = f(\mathbf{x}) + \boldsymbol{\lambda}^\top\mathbf{c}(\mathbf{x}) + \tfrac{\rho}{2}\lVert\mathbf{c}(\mathbf{x})\rVert^2, \qquad \boldsymbol{\lambda} \leftarrow \boldsymbol{\lambda} + \rho\,\mathbf{c}(\mathbf{x})$$

It converges without sending $\rho \to \infty$. ADMM applies this idea with variable splitting and is popular for distributed and real-time embedded optimization.

#### Projected Gradient and Bound-Constrained Methods

When the feasible set is simple (boxes, balls), iterate $\mathbf{x}_{k+1} = \Pi_\Omega(\mathbf{x}_k - \alpha\nabla f(\mathbf{x}_k))$, where $\Pi_\Omega$ is the Euclidean projection. L-BFGS-B extends this with quasi-Newton curvature.

#### Comparison of Methods

| Method | Handles Nonlinear Constraints | Best For | Warm Start | Typical Concern |
| --- | --- | --- | --- | --- |
| Active set | Yes (via SQP) / linear (QP) | Small to medium, MPC | Excellent | Combinatorial worst case |
| SQP | Yes | Medium NLPs, accuracy | Good | Dense QPs, infeasible subproblems |
| Interior point | Yes | Large sparse NLPs | Weaker | Sensitive to poor initial slacks |
| Augmented Lagrangian | Yes | Moderate accuracy, decomposition | Good | Penalty parameter tuning |
| Projected gradient | Simple sets only | Very large, cheap projection | Good | Slow on ill-conditioned problems |

---

### The KKT System

Newton's method applied to the equality-constrained KKT conditions produces the linear system:

$$\begin{bmatrix} W & A^\top \\ A & 0 \end{bmatrix}\begin{bmatrix}\mathbf{d} \\ \boldsymbol{\lambda}_{new}\end{bmatrix} = -\begin{bmatrix}\nabla f \\ \mathbf{c}\end{bmatrix}$$

where $W = \nabla^2_{\mathbf{xx}}\mathcal{L}$ and $A = \partial\mathbf{c}/\partial\mathbf{x}$ is the constraint Jacobian.

- The matrix is symmetric **indefinite** (saddle-point structure), so it is factored with $LDL^\top$ (with pivoting) rather than Cholesky.
- It is nonsingular when $A$ has full row rank (LICQ) and $W$ is positive definite on the null space of $A$.
- **Solution strategies:** null-space method (eliminate constraints, solve a reduced unconstrained system), range-space / Schur complement method (eliminate $\mathbf{d}$ first), or a direct sparse factorization of the full system.
- If $W$ is indefinite on the null space, add inertia correction ($W + \delta I$) so that the step is a descent direction for the merit function.

---

### Solver Architecture for Robotics Systems

```mermaid
flowchart TD
    A[Problem: cost f, equalities c_E, inequalities c_I] --> B[Choose formulation: QP, SOCP, NLP]
    B --> C[Provide derivatives: analytic or automatic differentiation]
    C --> D{Solver family}
    D -- convex QP or SOCP --> E[Active-set or interior-point QP solver]
    D -- general NLP --> F[SQP or interior-point NLP solver]
    E --> G[Solve KKT system with factorization]
    F --> G
    G --> H[Line search or trust region on merit function or filter]
    H --> I{KKT residuals below tolerance?}
    I -- no --> G
    I -- yes --> J[Return x, multipliers, status]
    J --> K[Check: feasibility, active set, multiplier signs]
    K --> L[Apply to robot: warm start next cycle]
```

The loop shows that residuals of the four KKT conditions (stationarity, primal feasibility, dual feasibility, complementarity) serve directly as termination criteria.

---

### Termination and Diagnostics

Typical convergence measures (tolerances are problem dependent):

- **Stationarity residual:** $\lVert\nabla_{\mathbf{x}}\mathcal{L}\rVert_\infty$
- **Primal infeasibility:** $\max\left(\lVert\mathbf{c}_E\rVert_\infty,\ \max_j\max(0, c_j)\right)$
- **Complementarity:** $\max_j |\mu_j c_j|$
- **Dual infeasibility:** $\max_j \max(0, -\mu_j)$

Scale residuals relative to the magnitudes of $\nabla f$ and the multipliers to avoid misleading tolerances.

**Diagnostics worth checking after a solve**

- Which constraints are active, and are multipliers strictly positive (strict complementarity)?
- Very large multipliers suggest near-degenerate constraints (a CQ nearly violated).
- Infeasibility detection: a solver returning a nonzero infeasibility at convergence indicates the constraint set may be empty or the initial point is in a poor basin.
- Condition number and inertia of the KKT matrix.

---

### Robotics-Focused Formulations

#### Whole-Body Control QP

$$\min_{\ddot{\mathbf{q}}, \boldsymbol{\tau}, \mathbf{f}_c} \; \lVert J\ddot{\mathbf{q}} + \dot{J}\dot{\mathbf{q}} - \ddot{\mathbf{x}}_d\rVert^2_{W_x} + \lVert\boldsymbol{\tau}\rVert^2_{W_\tau}$$

subject to the equations of motion $M\ddot{\mathbf{q}} + \mathbf{h} = S^\top\boldsymbol{\tau} + J_c^\top\mathbf{f}_c$, contact acceleration constraints, torque limits, and friction-cone constraints. The friction cone $\lVert\mathbf{f}_t\rVert \le \mu_f f_n$ is a second-order cone constraint; it is commonly approximated by a linearized pyramid to keep the problem a QP, at the cost of some conservatism.

#### Trajectory Optimization

Direct methods (single or multiple shooting, direct collocation) transcribe the continuous problem into an NLP with dynamics defects $\mathbf{c}_k(\mathbf{x}_k, \mathbf{u}_k, \mathbf{x}_{k+1}) = \mathbf{0}$ as equality constraints and bounds and collision avoidance as inequalities. The resulting KKT matrix is highly sparse and block-banded, which sparse interior-point and SQP solvers exploit.

#### Model Predictive Control

At each sampling instant, solve a constrained finite-horizon problem, apply the first control, and repeat. Real-time iteration schemes perform one SQP step per cycle with warm starting to meet timing budgets. Behavior in terms of feasibility guarantees requires terminal constraints or recursive-feasibility design, which is beyond the KKT conditions themselves.

#### Collision Avoidance Constraints

Signed-distance constraints $d(\mathbf{q}) \ge d_{safe}$ are nonconvex and nonsmooth in general. Common handling includes linearization at each iteration (sequential convex programming), smooth approximations, or convex-decomposition-based formulations. Local KKT points may correspond to different homotopy classes (passing left versus right of an obstacle).

---

### Practical Design Guidance

- **Exploit convexity when possible:** reformulate as an LP, QP, or SOCP; this yields global optima, reliable convergence, and certificates.
- **Prefer smooth formulations:** replace `max`, `abs`, and `min` with smooth or slack-variable equivalents so that gradient-based KKT theory applies.
- **Scale variables and constraints:** normalize so that magnitudes are comparable (meters versus radians) to keep KKT systems well conditioned.
- **Remove redundant constraints** to preserve LICQ and avoid singular KKT matrices.
- **Provide accurate derivatives** (analytic or automatic differentiation); constrained solvers are more sensitive to derivative errors than unconstrained ones, particularly through the Hessian of the Lagrangian.
- **Warm start** primal and dual variables in repeated solves (MPC, tracking).
- **Use slack variables** with penalties (soft constraints) for constraints that may become infeasible in real time, keeping hard constraints for safety-critical limits.
- **Verify multiplier signs** against the solver's convention (`<=` versus `>=`) before interpreting them.
- **Check the returned status:** a converged solve to a KKT point of a nonconvex problem is a local solution only.
- **Behavior variance:** iteration counts, timing, and convergence depend on the solver, its version, tolerances, scaling, and initialization, and may vary between systems.

---

### Common Pitfalls

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Solver reports infeasible problem | Conflicting constraints or poor initial guess | Relax with slacks; check constraint consistency; better initialization |
| Singular KKT matrix | Linearly dependent active constraints (LICQ violation) | Remove redundancy; add regularization; use solvers with constraint-degeneracy handling |
| Negative multipliers on active inequalities | Wrong sign convention or non-converged active set | Verify convention; tighten tolerances; re-check the active set |
| Converges to poor local solution | Nonconvex problem | Multi-start; better warm start; convexify or use homotopy |
| Oscillating active set (zig-zagging) | Degeneracy, weak complementarity | Use interior-point method; perturb or regularize |
| Slow interior-point convergence | Poorly scaled problem or bad initial slacks | Rescale; adjust barrier parameter strategy; supply feasible initial point |
| Constraint violation at "converged" solution | Loose feasibility tolerance | Tighten tolerance; check scaling; add a safety margin |
| Derivative mismatch stalls SQP | Inaccurate Jacobian or Hessian | Gradient check via finite differences; use automatic differentiation |
| Real-time deadline misses | Too many iterations per cycle | Warm start; cap iterations; real-time iteration scheme; simplify the model |

---

### Conclusion

Constrained optimization extends unconstrained minimization by restricting decisions to a feasible set, and the KKT conditions (stationarity, primal and dual feasibility, complementary slackness) characterize candidate optima through Lagrange multipliers that quantify each constraint's influence. They are necessary under a constraint qualification such as LICQ or MFCQ, and sufficient for convex problems; second-order conditions on the Lagrangian Hessian distinguish minimizers in the nonconvex case. Practical algorithms (active-set, SQP, interior-point, augmented Lagrangian) are structured approaches for solving the KKT system, and the KKT residuals double as termination criteria and diagnostics. In robotics, casting inverse kinematics, whole-body control, trajectory optimization, and MPC as convex or structured constrained programs, with careful scaling, warm starting, and constraint handling, is what makes these methods reliable in real time.

**Related Topics**

- Convex optimization: LP, QP, SOCP, and SDP formulations
- Lagrangian duality and dual decomposition
- ADMM and distributed optimization for multi-robot systems
- Sequential convex programming for trajectory optimization
- Model predictive control and real-time iteration schemes
- Direct collocation and multiple shooting transcription
- Interior-point methods and barrier function analysis
- Control barrier functions and safety-constrained control
- Whole-body control and contact-force optimization
- Mixed-integer programming for task and motion planning