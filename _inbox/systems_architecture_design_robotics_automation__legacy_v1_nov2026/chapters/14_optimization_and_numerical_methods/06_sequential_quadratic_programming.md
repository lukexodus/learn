## Sequential Quadratic Programming


### Overview

**Sequential Quadratic Programming (SQP)** is an iterative method for solving smooth, constrained nonlinear optimization problems. At each iteration, SQP replaces the original problem with a **quadratic programming (QP) subproblem** that models the objective quadratically and the constraints linearly. The solution of the QP yields a search direction, which is combined with a globalization strategy (line search or trust region) to update the iterate.

SQP is one of the most widely used algorithms in robotics and automation because it handles nonlinear equality and inequality constraints, converges rapidly near a solution (superlinearly with quasi-Newton Hessians, quadratically with exact Hessians), and warm-starts well, which is valuable in receding-horizon control.

**Key Points**

- SQP is essentially Newton's method applied to the Karush-Kuhn-Tucker (KKT) optimality conditions.
- Each iteration solves a QP; the QP's active set (or interior-point path) approximates the active set of the true problem.
- Globalization (merit functions, filters, trust regions) is required to guarantee convergence from remote starting points.
- Typical robotics uses: trajectory optimization, nonlinear model predictive control (NMPC), inverse kinematics with constraints, motion planning, and parameter estimation.

---

### Problem Formulation

The general nonlinear program (NLP):

$$\min_{x \in \mathbb{R}^n} f(x) \quad \text{s.t.} \quad h_i(x) = 0,\; i \in \mathcal{E}, \qquad g_j(x) \le 0,\; j \in \mathcal{I}$$

where $f$, $h_i$, and $g_j$ are twice continuously differentiable.

The **Lagrangian** is:

$$\mathcal{L}(x, \lambda, \mu) = f(x) + \lambda^\top h(x) + \mu^\top g(x)$$

with multipliers $\lambda \in \mathbb{R}^{|\mathcal{E}|}$ (equalities) and $\mu \ge 0$ (inequalities).

### KKT Conditions

A point $x^*$ with multipliers $(\lambda^*, \mu^*)$ is a KKT point when:

$$\nabla_x \mathcal{L}(x^*, \lambda^*, \mu^*) = 0$$



$$h(x^*) = 0, \qquad g(x^*) \le 0, \qquad \mu^* \ge 0, \qquad \mu_j^* g_j(x^*) = 0$$

Under a constraint qualification (for example LICQ, the Linear Independence Constraint Qualification, meaning the gradients of active constraints are linearly independent), KKT conditions are necessary for local optimality.

---

### The SQP Subproblem

At the current iterate $(x_k, \lambda_k, \mu_k)$, SQP solves the QP:

$$\min_{d} \; \nabla f(x_k)^\top d + \tfrac{1}{2} d^\top B_k d$$



$$\text{s.t.} \quad h(x_k) + \nabla h(x_k)^\top d = 0, \qquad g(x_k) + \nabla g(x_k)^\top d \le 0$$

where $B_k \approx \nabla_{xx}^2 \mathcal{L}(x_k, \lambda_k, \mu_k)$ is the Hessian of the **Lagrangian** (not of the objective alone). This distinction matters because the curvature of the constraints contributes to the correct second-order model.

The QP returns a step $d_k$ and new multiplier estimates $(\lambda_{QP}, \mu_{QP})$. The iterate update is:

$$x_{k+1} = x_k + \alpha_k d_k$$

where $\alpha_k \in (0, 1]$ is chosen by a line search on a merit function.

**Connection to Newton's method on KKT.** For an equality-constrained problem, the QP optimality conditions are the linear system:

# $$ \begin{bmatrix} B_k & A_k^\top \ A_k & 0 \end{bmatrix} \begin{bmatrix} d_k \ \lambda_{k+1} \end{bmatrix}

-\begin{bmatrix} \nabla f(x_k) \ h(x_k) \end{bmatrix}

$$

with $A_k = \nabla h(x_k)^\top$ (the constraint Jacobian). This is exactly the Newton step for the KKT system when $B_k$ is the exact Lagrangian Hessian.

---

### Algorithm Structure

```mermaid
flowchart TD
    A[Initialize x0, multipliers, B0] --> B[Evaluate f, gradients, constraints, Jacobians]
    B --> C[Build QP subproblem with Hessian approx B_k]
    C --> D[Solve QP for step d_k and multipliers]
    D --> E{QP feasible?}
    E -- No --> F[Feasibility restoration or elastic mode]
    F --> B
    E -- Yes --> G[Line search on merit function or trust-region test]
    G --> H[Update x_k+1 = x_k + alpha_k d_k]
    H --> I[Update B via BFGS or exact Hessian]
    I --> J{KKT residual below tolerance?}
    J -- No --> B
    J -- Yes --> K[Return solution]
```

**Basic algorithm (pseudocode):**

1. Choose initial $x_0$, multiplier estimates, and a positive definite $B_0$ (often the identity).
2. Repeat until convergence:
   1. Evaluate $\nabla f$, $h$, $g$, and their Jacobians at $x_k$.
   2. Solve the QP to obtain $d_k$ and multipliers.
   3. Choose $\alpha_k$ so that a merit function decreases sufficiently.
   4. Set $x_{k+1} = x_k + \alpha_k d_k$.
   5. Update $B_{k+1}$ (damped BFGS or exact Hessian with regularization).
   6. Test termination.

---

### Hessian Approximation

**Exact Hessian.** Gives quadratic local convergence but requires second derivatives (obtainable through automatic differentiation) and may be indefinite, so it needs regularization or convexification.

**BFGS quasi-Newton update.** Defines

$$s_k = x_{k+1} - x_k, \qquad y_k = \nabla_x \mathcal{L}(x_{k+1}, \lambda_{k+1}, \mu_{k+1}) - \nabla_x \mathcal{L}(x_k, \lambda_{k+1}, \mu_{k+1})$$



$$B_{k+1} = B_k - \frac{B_k s_k s_k^\top B_k}{s_k^\top B_k s_k} + \frac{y_k y_k^\top}{y_k^\top s_k}$$

The update requires $s_k^\top y_k > 0$ to preserve positive definiteness. Because the Lagrangian Hessian is generally not positive definite at constrained solutions, **Powell's damping** replaces $y_k$ with:

$$r_k = \theta_k y_k + (1 - \theta_k) B_k s_k$$



$$\theta_k =
\begin{cases}
1 & \text{if } s_k^\top y_k \ge 0.2\, s_k^\top B_k s_k \\
\dfrac{0.8\, s_k^\top B_k s_k}{s_k^\top B_k s_k - s_k^\top y_k} & \text{otherwise}
\end{cases}$$

and uses $r_k$ in place of $y_k$, which guarantees $s_k^\top r_k \ge 0.2\, s_k^\top B_k s_k > 0$.

**Limited-memory BFGS (L-BFGS)** stores only recent $(s_k, y_k)$ pairs and suits large-scale problems.

**Gauss-Newton approximation.** For least-squares objectives $f(x) = \tfrac12 \|r(x)\|^2$, use $B_k \approx J_r^\top J_r$. This is standard in NMPC solvers (for example the real-time iteration scheme) and avoids second derivatives.

---

### Globalization Strategies

Newton-type steps can diverge from poor initial guesses. SQP therefore combines the QP step with a mechanism that measures progress on both objective reduction and constraint violation.

#### L1 Merit Function

$$\phi_1(x; \nu) = f(x) + \nu \left( \sum_{i \in \mathcal{E}} |h_i(x)| + \sum_{j \in \mathcal{I}} \max(0, g_j(x)) \right)$$

The penalty parameter $\nu$ must exceed the magnitude of the QP multipliers, roughly $\nu > \max(\|\lambda_{QP}\|_\infty, \|\mu_{QP}\|_\infty)$, so that $d_k$ is a descent direction for $\phi_1$. The line search then uses an Armijo condition:

$$\phi_1(x_k + \alpha d_k; \nu) \le \phi_1(x_k; \nu) + \eta\, \alpha\, D(\phi_1(x_k;\nu); d_k), \qquad \eta \in (0, \tfrac12)$$

where $D(\cdot; d_k)$ is the directional derivative of the merit function along $d_k$.

#### The Maratos Effect

The nonsmooth L1 merit function can reject full steps arbitrarily close to a solution: a step that would give superlinear convergence increases both $f$ and the constraint violation, so $\phi_1$ rises and the line search shortens the step, destroying fast local convergence.

Remedies:

- **Second-order correction (SOC):** compute an additional step that corrects the constraint linearization error at the trial point.
- **Nonmonotone line search (watchdog technique):** allow occasional increases of the merit function.
- **Smooth merit functions** (augmented Lagrangian).

#### Filter Methods

A filter maintains a set of pairs $(\theta_i, f_i)$, where $\theta(x)$ measures constraint violation. A trial point is accepted if it improves either the objective or the violation relative to every stored pair (with small margins). This avoids choosing a penalty parameter.

#### Trust-Region SQP

Adds the constraint $\|d\|_\infty \le \Delta_k$ to the QP. Since linearized constraints may then be inconsistent with the trust region, methods use **composite-step** approaches (Byrd-Omojokun), splitting $d_k$ into a normal step (reducing infeasibility) and a tangential step (reducing the objective in the null space of the constraints), or use **elastic mode / $\ell_1$ penalty QPs** with slack variables:

$$\min_{d, s} \; \nabla f^\top d + \tfrac12 d^\top B d + \rho \sum s_i \quad \text{s.t.} \quad \text{linearized constraints relaxed by } s \ge 0$$



---

### Solving the QP Subproblem

| Method | Mechanism | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Active-set (primal/dual)** | Iterates over working sets of constraints | Excellent warm-starting; exact active-set identification | Worst-case exponential; slow for very large problems |
| **Interior-point** | Follows a central path with barrier terms | Polynomial-time behavior; good for large sparse problems | Poor warm-start; solution slightly interior |
| **Augmented Lagrangian / ADMM (for example OSQP)** | Operator splitting with cached factorizations | Very fast for embedded use; low accuracy is cheap | Moderate accuracy needs many iterations |
| **Parametric active-set (qpOASES)** | Homotopy in the problem data | Ideal for MPC (real-time changes) | Dense-oriented |
| **Structure-exploiting (HPIPM, FORCES-style)** | Riccati recursion over the horizon stages | Linear complexity in horizon length | Requires stage-wise structure |

Behavior varies by solver version and problem conditioning.

---

### Convergence Properties

- **Local convergence (exact Hessian):** if $(x^*, \lambda^*)$ satisfies LICQ, strict complementarity, and second-order sufficient conditions, and the starting point is close enough, SQP converges **quadratically**.
- **Local convergence (BFGS):** typically **superlinear** when the Hessian approximation satisfies the Dennis-Moré condition, projected onto the null space of active constraints.
- **Global convergence:** with a suitable merit function or filter and a positive definite (or regularized) $B_k$, iterates converge to a KKT point, or to a stationary point of infeasibility. Convergence to a *global* minimum is not guaranteed for nonconvex problems.

---

### Practical Example: Equality-Constrained Problem

**Example**

Minimize $f(x) = x_1^2 + 2x_2^2$ subject to $h(x) = x_1 + x_2 - 1 = 0$.

Here the constraint is linear and $f$ is quadratic, so a single SQP iteration solves the problem exactly.

- $\nabla f = [2x_1,\; 4x_2]^\top$
- Exact Hessian $B = \operatorname{diag}(2, 4)$ (the constraint is linear, so it adds no curvature)
- $A = [1,\; 1]$

From $x_0 = [0, 0]^\top$: $\nabla f(x_0) = [0, 0]^\top$ and $h(x_0) = -1$. The KKT system is:

# $$ \begin{bmatrix} 2 & 0 & 1 \ 0 & 4 & 1 \ 1 & 1 & 0 \end{bmatrix} \begin{bmatrix} d_1 \ d_2 \ \lambda \end{bmatrix}

\begin{bmatrix} 0 \ 0 \ 1 \end{bmatrix}

$$

Solving: $d_1 = -\lambda/2$, $d_2 = -\lambda/4$, and $d_1 + d_2 = 1$ gives $-\tfrac{3\lambda}{4} = 1$, so $\lambda = -\tfrac43$, $d_1 = \tfrac23$, $d_2 = \tfrac13$.

**Output**

$$x^* = [2/3,\; 1/3]^\top, \qquad \lambda^* = -4/3$$

The stationarity check $\nabla f + \lambda \nabla h = [4/3 - 4/3,\; 4/3 - 4/3] = [0, 0]$ confirms the result.

---

### Practical Example: Python Implementation

**Example**

A nonlinear-constrained problem solved with SciPy's SLSQP (a sequential least-squares quadratic programming implementation):

```python
import numpy as np
from scipy.optimize import minimize

# Minimize Rosenbrock-like cost subject to a circular obstacle constraint
def objective(x):
    return (1 - x[0])**2 + 100 * (x[1] - x[0]**2)**2

def objective_grad(x):
    return np.array([
        -2 * (1 - x[0]) - 400 * x[0] * (x[1] - x[0]**2),
        200 * (x[1] - x[0]**2),
    ])

# Keep the point inside a disc of radius 1.5 (inequality: c(x) >= 0 in SciPy convention)
constraints = [
    {
        "type": "ineq",
        "fun": lambda x: 1.5**2 - (x[0]**2 + x[1]**2),
        "jac": lambda x: np.array([-2 * x[0], -2 * x[1]]),
    }
]

bounds = [(-2.0, 2.0), (-2.0, 2.0)]

result = minimize(
    objective,
    x0=np.array([-1.0, 1.0]),
    jac=objective_grad,
    constraints=constraints,
    bounds=bounds,
    method="SLSQP",
    options={"maxiter": 200, "ftol": 1e-10, "disp": True},
)

print("Solution:", result.x)
print("Objective:", result.fun)
print("Success:", result.success)
```

**Output** (approximate; numerical details vary with SciPy version)

```plaintext
Solution: [1. 1.]
Objective: ~0.0
Success: True
```

The unconstrained minimizer $(1, 1)$ has norm $\sqrt{2} \approx 1.414 < 1.5$, so the disc constraint is inactive at the solution.

---

### Practical Example: Minimal SQP from Scratch

**Example**

A compact educational SQP for equality constraints only, using a full Newton step on the KKT system and a backtracking line search on an L1 merit function:

```python
import numpy as np

def sqp_equality(f, grad_f, hess_L, h, jac_h, x0, lam0,
                 tol=1e-8, max_iter=50, nu=10.0):
    x, lam = x0.astype(float).copy(), lam0.astype(float).copy()
    n, m = x.size, lam.size

    def merit(z):
        return f(z) + nu * np.sum(np.abs(h(z)))

    for k in range(max_iter):
        g = grad_f(x)
        A = jac_h(x)          # shape (m, n)
        hx = h(x)
        B = hess_L(x, lam)    # Lagrangian Hessian, shape (n, n)

        # KKT residual for termination
        res = np.linalg.norm(np.concatenate([g + A.T @ lam, hx]), np.inf)
        if res < tol:
            break

        # Solve the KKT system for step d and new multipliers
        K = np.block([[B, A.T], [A, np.zeros((m, m))]])
        rhs = -np.concatenate([g, hx])
        sol = np.linalg.solve(K, rhs)
        d, lam_new = sol[:n], sol[n:]

        # Backtracking line search on the L1 merit function
        alpha, phi0 = 1.0, merit(x)
        while merit(x + alpha * d) > phi0 - 1e-4 * alpha * np.dot(d, d) and alpha > 1e-10:
            alpha *= 0.5

        x = x + alpha * d
        lam = lam_new
    return x, lam, k

# Example: minimize x1^2 + 2 x2^2  s.t.  x1 + x2 - 1 = 0
f = lambda x: x[0]**2 + 2 * x[1]**2
grad_f = lambda x: np.array([2 * x[0], 4 * x[1]])
hess_L = lambda x, lam: np.diag([2.0, 4.0])
h = lambda x: np.array([x[0] + x[1] - 1.0])
jac_h = lambda x: np.array([[1.0, 1.0]])

x_star, lam_star, iters = sqp_equality(f, grad_f, hess_L, h, jac_h,
                                       np.zeros(2), np.zeros(1))
print(x_star, lam_star, iters)
```

**Output**

```plaintext
[0.66666667 0.33333333] [-1.33333333] 1
```

This sketch assumes $B$ is positive definite on the null space of $A$ and omits inequality handling, Hessian regularization, second-order correction, and feasibility restoration, all of which production solvers include.

---

### SQP in Robotics and Automation

#### Trajectory Optimization

Direct methods discretize the trajectory into states $x_t$ and controls $u_t$ over $T$ steps and solve:

$$\min_{x_{0:T},\, u_{0:T-1}} \sum_{t=0}^{T-1} \ell(x_t, u_t) + \ell_T(x_T)
\quad \text{s.t.} \quad x_{t+1} = F(x_t, u_t),\; g(x_t, u_t) \le 0$$

Dynamics constraints are handled in two ways:

- **Direct multiple shooting / direct collocation:** states are decision variables and dynamics enter as equality constraints. The resulting NLP is large but very sparse, which SQP with structure-exploiting QP solvers handles well, and it tolerates poor initial guesses better than single shooting.
- **Single shooting:** only controls are variables; states are eliminated by forward simulation. The problem is small and dense but can be poorly conditioned for unstable systems.

#### Nonlinear MPC and the Real-Time Iteration (RTI) Scheme

In NMPC, an NLP must be solved at every control sampling instant. The **RTI scheme** performs only **one SQP iteration per sample**, split into:

1. **Preparation phase:** linearize dynamics and constraints, build the QP (computed before the new state measurement arrives).
2. **Feedback phase:** insert the measured state into the initial-state constraint and solve the QP, then apply the first control.

The warm-started solution shifted by one step serves as the next linearization point. This gives low-latency feedback with good practical performance, though closed-loop stability guarantees depend on problem structure and tuning.

```mermaid
sequenceDiagram
    participant Plant
    participant Prep as Preparation Phase
    participant FB as Feedback Phase
    participant QP as QP Solver
    loop Every sampling period
        Prep->>Prep: Shift previous solution, linearize dynamics and constraints
        Plant->>FB: Measured state x_hat
        FB->>QP: Insert x_hat into initial-state constraint
        QP-->>FB: Step d, updated trajectory
        FB->>Plant: Apply first control u_0
    end
```

#### Constrained Inverse Kinematics

Given a target pose $T^*$, solve for joint angles $q$:

$$\min_q \; \tfrac12 \|q - q_{\text{nom}}\|_W^2 \quad \text{s.t.} \quad \text{FK}(q) = T^*,\; q_{\min} \le q \le q_{\max},\; d_{\text{obs}}(q) \ge d_{\text{safe}}$$

Joint limits and collision-distance constraints are inequalities that SQP handles naturally, unlike pure Jacobian-pseudoinverse methods.

#### Sequential Convex Programming for Motion Planning

Methods such as TrajOpt use an **SQP-like trust-region scheme** with an $\ell_1$ penalty for collision constraints: signed-distance constraints are linearized at each iteration, a convex subproblem is solved, and the penalty weight is increased if constraints remain violated. This is a specialization of the SQP framework to collision avoidance.

---

### Architecture of a Robotics SQP Pipeline

```mermaid
flowchart LR
    subgraph Model
        M1[Dynamics and kinematics] --> M2[Automatic differentiation]
    end
    subgraph NLP
        N1[Cost and constraints] --> N2[Sparse Jacobians and Hessians]
    end
    subgraph Solver
        S1[QP construction] --> S2[Structure-exploiting QP solver]
        S2 --> S3[Globalization: line search or filter]
    end
    subgraph Runtime
        R1[State estimator] --> R2[Warm-start and shift]
        R3[Controller output] --> R4[Actuators]
    end
    M2 --> N1
    N2 --> S1
    S3 --> R3
    R2 --> S1
```

Design considerations for such a pipeline:

- **Code generation:** tools such as CasADi and acados generate C code for derivatives and solver internals, removing dynamic allocation for real-time deployment.
- **Sparsity:** exploit block-banded structure from the time-staged problem; store Jacobians in sparse or block formats.
- **Warm-starting:** shift the previous primal-dual solution; active-set QP solvers benefit most.
- **Time budgeting:** cap iterations and QP solver iterations so the worst-case execution time fits within the control period.
- **Failure handling:** on QP infeasibility or solver failure, fall back to the previous feasible trajectory, a safe braking control, or a relaxed problem with slack variables.

---

### Comparison with Related Methods

| Method | Approach | Constraint Handling | Typical Robotics Use |
| --- | --- | --- | --- |
| **SQP** | Newton on KKT via QP subproblems | Linearized, exact active set | NMPC, trajectory optimization, IK |
| **Interior-point (for example IPOPT)** | Barrier functions with Newton steps | Inequalities via log-barrier | Large offline trajectory optimization |
| **Augmented Lagrangian** | Penalty plus multiplier updates | Equalities and inequalities via penalties | Constrained DDP variants, ALTRO-style solvers |
| **iLQR / DDP** | Riccati-based dynamic programming | Typically unconstrained; constraints need extensions | Fast unconstrained trajectory optimization |
| **Gradient projection / projected Newton** | Projection onto feasible set | Simple bounds | Bound-constrained subproblems |

SQP typically needs fewer iterations than interior-point methods and warm-starts more effectively, while interior-point methods often scale better on very large problems with many inequality constraints. [Inference] Relative performance is problem-dependent and should be benchmarked on the target problem.

---

### Common Pitfalls and Troubleshooting

- **Inconsistent linearized constraints:** the QP may be infeasible even when the NLP is feasible. Use elastic mode, feasibility restoration, or a trust region with slack variables.
- **Indefinite Hessian:** an indefinite $B_k$ makes the QP nonconvex. Apply regularization ($B_k + \sigma I$), eigenvalue modification, or Gauss-Newton or BFGS approximations.
- **Degenerate constraints (LICQ violation):** redundant or nearly dependent constraints (common in kinematic loops or when joint limits and collision constraints coincide) produce singular KKT matrices. Remove redundancies or add regularization.
- **Poor scaling:** variables and constraints with vastly different magnitudes (for example angles in radians versus positions in millimeters) degrade conditioning. Normalize variables and constraints.
- **Inaccurate derivatives:** finite-difference gradients limit attainable accuracy and can stall convergence. Prefer automatic differentiation or analytic derivatives.
- **Nonsmooth constraints:** norms, `abs`, and `max` produce derivative discontinuities. Use smooth reformulations (for example squared distances or slack variables).
- **Local minima:** SQP finds local solutions; nonconvex problems such as those with obstacles depend strongly on the initial guess. Use multiple initializations or a global planner (RRT*, PRM) to seed the optimizer.
- **Real-time overruns:** limit iteration counts and QP accuracy, and prefer RTI-style single-iteration schemes when the sampling period is tight.

---

### Tools and Libraries

| Tool | Description |
| --- | --- |
| **SciPy `SLSQP`** | Sequential least-squares QP; small to medium dense problems |
| **SNOPT** | Sparse SQP with limited-memory quasi-Newton; large-scale (commercial) |
| **NLopt (`SLSQP`)** | Multi-language interface to SLSQP |
| **CasADi** | Symbolic/AD framework for building NLPs; interfaces to many solvers, including `sqpmethod` |
| **acados** | Fast embedded NMPC with SQP-RTI and structure-exploiting QP solvers |
| **qpOASES / HPIPM / OSQP** | QP solvers commonly used as SQP subproblem solvers |
| **Drake** | Robotics toolbox with mathematical-programming interface to SNOPT and others |
| **TrajOpt** | Sequential convex optimization for motion planning |

Available features and interfaces may differ across versions.

---

### Conclusion

Sequential Quadratic Programming turns a hard nonlinear constrained problem into a sequence of tractable QPs whose solutions approximate Newton steps on the KKT conditions. Combined with quasi-Newton or Gauss-Newton Hessians, sparsity-aware QP solvers, and robust globalization, it delivers fast local convergence and effective warm-starting, which is why it underpins many trajectory optimization and nonlinear MPC systems in robotics and automation.

**Key Points**

- The QP model uses the Lagrangian Hessian and linearized constraints.
- Globalization (merit function, filter, or trust region) is essential for robustness, and the Maratos effect must be countered.
- Structure exploitation and warm-starting are decisive for real-time performance.
- SQP returns local solutions; initialization quality matters.

**Related Topics**

- Karush-Kuhn-Tucker Conditions and Constraint Qualifications
- Quasi-Newton Methods (BFGS, L-BFGS)
- Active-Set and Interior-Point QP Solvers
- Interior-Point Methods for Nonlinear Programming
- Augmented Lagrangian Methods
- Direct Multiple Shooting and Collocation
- Nonlinear Model Predictive Control and Real-Time Iteration
- Differential Dynamic Programming and iLQR
- Sequential Convex Programming for Motion Planning
- Automatic Differentiation for Optimization
- Trust-Region Methods and Filter Methods