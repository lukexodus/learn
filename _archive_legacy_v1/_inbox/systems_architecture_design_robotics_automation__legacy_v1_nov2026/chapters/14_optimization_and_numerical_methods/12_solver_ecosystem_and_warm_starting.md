## Solver Ecosystem and Warm Starting


### Overview

Robotic and automation systems rely on numerical optimization for motion planning, model predictive control (MPC), inverse kinematics, state estimation, calibration, grasp planning, and task scheduling. No single solver fits all of these. The **solver ecosystem** is the set of solver libraries, modeling languages, code generators, and linear-algebra back ends that an architect composes into a pipeline. **Warm starting** is the practice of initializing a solver with information from a previous, related solve so it converges in fewer iterations and less time.

Three terms are used throughout:

- **KKT conditions**: the first-order optimality conditions (stationarity, primal feasibility, dual feasibility, complementary slackness) that most solvers try to satisfy.
- **MPC (Model Predictive Control)**: a control scheme that solves a finite-horizon optimal control problem at every sampling instant, applies the first control, and repeats with the horizon shifted forward.
- **Active set**: the set of inequality constraints that hold with equality at a solution.

**Key Points**

- Solver choice is driven by problem class (LP, QP, SOCP, SDP, NLP, MIP), problem size and sparsity, accuracy needs, and the real-time deadline.
- Algorithm families respond very differently to warm starts. Active-set and simplex methods and first-order methods (ADMM) benefit strongly. Interior-point methods benefit less and often need careful handling.
- A warm start can cover several things: the primal iterate, dual multipliers, the active set or basis, cached matrix factorizations, and internal solver state such as penalty parameters.
- In receding-horizon control, the standard warm start is the **shifted previous solution**.
- In nonconvex problems, warm starting can trap the solver in a stale local minimum. Nothing guarantees the warm start is better than a cold start for every instance.
- Benefits are problem-dependent. Always measure both the average and the worst-case solve time on representative data.

### Problem Classes and Canonical Forms

**Linear Program (LP)**

$$\min_x \; c^\top x \quad \text{s.t.} \quad Ax \le b$$

**Quadratic Program (QP)**, the workhorse of robotics control (whole-body control, differential IK, linearized MPC):

$$\min_x \; \tfrac{1}{2}x^\top P x + q^\top x \quad \text{s.t.} \quad l \le Ax \le u, \quad P \succeq 0$$

**Second-Order Cone Program (SOCP)** and **Semidefinite Program (SDP)** cover friction-cone constraints, robust formulations, and some certificate-based methods:

$$\min_x \; c^\top x \quad \text{s.t.} \quad \|A_i x + b_i\|_2 \le c_i^\top x + d_i$$

**Nonlinear Program (NLP)**, used for trajectory optimization and nonlinear MPC:

$$\min_x \; f(x) \quad \text{s.t.} \quad g(x) = 0, \quad h(x) \le 0$$

**Nonlinear Least Squares (NLS)**, used for calibration, SLAM, bundle adjustment, and pose-graph optimization:

$$\min_x \; \tfrac{1}{2}\sum_i \|r_i(x)\|^2$$

**Mixed-Integer Program (MIP)**, used for task sequencing, contact-mode selection, and hybrid MPC:

$$\min_{x,z} \; c^\top x + d^\top z \quad \text{s.t.} \quad Ax + Bz \le b, \; z \in \mathbb{Z}^m$$

For a QP with constraints $l \le Ax \le u$, the KKT conditions with multiplier $y$ are:

$$Px + q + A^\top y = 0, \qquad y_i > 0 \Rightarrow (Ax)_i = u_i, \qquad y_i < 0 \Rightarrow (Ax)_i = l_i$$

### Solver Landscape

The table lists representative solvers. Availability, licensing, and feature sets vary by version, so check each project's current documentation.

| Class | Solver | Method | License model | Typical robotics use |
| --- | --- | --- | --- | --- |
| QP | OSQP | ADMM (operator splitting) | Open source | Embedded MPC, differential IK |
| QP | qpOASES | Parametric active set | Open source | Small/medium dense MPC QPs |
| QP | HPIPM | Interior point, structured for optimal control | Open source | Used inside acados |
| QP | Clarabel, ECOS, SCS | Interior point (Clarabel, ECOS), ADMM (SCS) | Open source | Convex cone programs, CVXPY back ends |
| QP | ProxQP, DAQP, PIQP | Proximal methods, dual active set, proximal interior point | Open source | Whole-body control, embedded QPs |
| QP/LP/MIP | Gurobi, MOSEK, CPLEX | Simplex, barrier, branch-and-bound | Commercial (academic programs exist) | Offline planning, large convex problems |
| LP/MIP | HiGHS, SCIP, CBC | Simplex, IPM, branch-and-bound | Open source | Scheduling, discrete planning |
| CP | OR-Tools CP-SAT | Constraint programming, SAT | Open source | Task allocation, fleet scheduling |
| NLP | IPOPT | Primal-dual interior point with filter line search | Open source | Trajectory optimization, nonlinear MPC |
| NLP | SNOPT | Sparse SQP | Commercial | Large trajectory problems |
| NLP | KNITRO | Interior point and active set | Commercial | General NLP |
| NLP (OCP) | acados | SQP/SQP-RTI with structured QP solvers | Open source | Real-time nonlinear MPC |
| NLS | Ceres, GTSAM, g2o | Gauss-Newton, Levenberg-Marquardt, Dogleg | Open source | SLAM, calibration, factor graphs |

### Modeling Layers and Code Generation

A modeling layer lets you write the problem once and target multiple solvers. Code generators emit allocation-free C for embedded deployment.

| Tool | Role |
| --- | --- |
| CasADi | Symbolic framework with automatic differentiation and interfaces to IPOPT, SNOPT, qpOASES, OSQP, and others |
| CVXPY, JuMP, YALMIP, Pyomo | Algebraic modeling languages, mostly for convex or mixed-integer problems |
| Drake `MathematicalProgram` | Robotics-oriented modeling with solver selection |
| `qpsolvers` (Python) | Unified interface across many QP solvers |
| acados, CVXGEN, FORCES Pro, OSQP codegen | Code generation for real-time embedded use |

Underneath the solvers sit **linear-algebra back ends**. For example, IPOPT can use MUMPS or HSL routines such as MA27/MA57 for sparse indefinite factorization, OSQP uses QDLDL, and HPIPM uses BLASFEO for small dense blocks. Factorization dominates the cost per iteration, so it also determines what can be cached between solves.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 400" width="720" height="400" font-family="sans-serif" font-size="13">
<title>Solver Ecosystem Layers (svg_diagram)</title>
<rect x="0" y="0" width="720" height="400" fill="#ffffff" />
<text x="360" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#000000">Solver Ecosystem Layers (svg_diagram)</text>
<rect x="60" y="45" width="600" height="55" rx="6" fill="#dbeafe" stroke="#1e3a8a" />
<text x="360" y="68" text-anchor="middle" fill="#000000" font-weight="bold">Application Layer</text>
<text x="360" y="88" text-anchor="middle" fill="#000000">Planner, MPC controller, whole-body controller, estimator</text>
<text x="360" y="117" text-anchor="middle" fill="#000000">▼</text>
<rect x="60" y="125" width="600" height="55" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="360" y="148" text-anchor="middle" fill="#000000" font-weight="bold">Modeling Layer</text>
<text x="360" y="168" text-anchor="middle" fill="#000000">CasADi, CVXPY, JuMP, Drake MathematicalProgram, acados OCP</text>
<text x="360" y="197" text-anchor="middle" fill="#000000">▼</text>
<rect x="60" y="205" width="600" height="55" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="360" y="228" text-anchor="middle" fill="#000000" font-weight="bold">Solver Interface and Code Generation</text>
<text x="360" y="248" text-anchor="middle" fill="#000000">Problem data, warm-start vectors, options, generated C</text>
<text x="360" y="277" text-anchor="middle" fill="#000000">▼</text>
<rect x="60" y="285" width="600" height="55" rx="6" fill="#fee2e2" stroke="#991b1b" />
<text x="360" y="308" text-anchor="middle" fill="#000000" font-weight="bold">Solvers</text>
<text x="360" y="328" text-anchor="middle" fill="#000000">QP: OSQP, qpOASES, HPIPM | NLP: IPOPT, SQP | MIP: Gurobi, HiGHS</text>
<text x="360" y="357" text-anchor="middle" fill="#000000">▼</text>
<rect x="60" y="363" width="600" height="32" rx="6" fill="#f3e8ff" stroke="#6b21a8" />
<text x="360" y="384" text-anchor="middle" fill="#000000">Linear Algebra: QDLDL, MUMPS, HSL, CHOLMOD, BLASFEO, BLAS/LAPACK</text>
</svg>

### Algorithm Families and Warm-Start Behavior

| Family | What can be warm started | Typical behavior |
| --- | --- | --- |
| Primal/dual active set (qpOASES, DAQP) | Working set, primal and dual iterate | Very effective when the active set changes little between solves. Cost scales with the number of active-set changes. |
| Simplex (LP, MIP relaxations) | Basis | Highly effective after small changes. Dual simplex is the usual choice after adding constraints or cuts. |
| Interior point (IPOPT, Clarabel, ECOS, HPIPM, barrier) | Primal and dual iterate, barrier parameter | Often only a modest benefit. See the jamming problem below. |
| First-order / ADMM (OSQP, SCS) | Primal $x$, dual $y$, sometimes auxiliary $z$ | Effective for slowly varying data. Accuracy is typically moderate and matters for convergence. |
| SQP / SQP-RTI (acados, SNOPT) | Full trajectory guess, inner QP state | Essential for real-time iteration schemes. |
| Branch-and-bound (Gurobi, SCIP, HiGHS) | Incumbent (MIP start), root basis | A good incumbent tightens pruning bounds. |

#### Why Interior-Point Methods Are Hard to Warm Start

An interior-point method replaces complementarity with a perturbed condition $s_i \lambda_i = \mu$ for slack $s_i > 0$ and multiplier $\lambda_i > 0$. It drives $\mu \to 0$. A solution of a previous problem has $\mu \approx 0$: slacks of inactive constraints are positive and multipliers are near zero, while slacks of active constraints are near zero and multipliers are positive. When the data changes slightly, some of these values are badly mismatched for the new problem. A Newton step from a point that close to the boundary can be cut to a very small step length (often called jamming), so progress stalls.

Common mitigations:

- Push the warm-start point back into the interior (IPOPT exposes `warm_start_bound_push` and related options).
- Start with a larger barrier parameter than the previous solve ended with (IPOPT exposes `mu_init`).
- Use a solver with a dedicated warm-start strategy, or switch to an active-set or ADMM solver for repeated similar solves.

All numeric values for these options are problem-dependent heuristics and should be tuned by measurement.

#### ADMM Warm Starting (OSQP-Style)

OSQP solves the QP with an operator-splitting iteration. With penalty $\rho$, regularization $\sigma$, and relaxation $\alpha$, one iteration is:

$$\begin{bmatrix} P + \sigma I & A^\top \\ A & -\rho^{-1} I \end{bmatrix}\begin{bmatrix} \tilde{x}^{k+1} \\ \nu^{k+1} \end{bmatrix} = \begin{bmatrix} \sigma x^k - q \\ z^k - \rho^{-1} y^k \end{bmatrix}$$



$$\tilde{z}^{k+1} = z^k + \rho^{-1}(\nu^{k+1} - y^k)$$



$$x^{k+1} = \alpha \tilde{x}^{k+1} + (1-\alpha)x^k$$



$$z^{k+1} = \Pi_{[l,u]}\!\left(\alpha \tilde{z}^{k+1} + (1-\alpha)z^k + \rho^{-1}y^k\right)$$



$$y^{k+1} = y^k + \rho\left(\alpha \tilde{z}^{k+1} + (1-\alpha)z^k - z^{k+1}\right)$$

The KKT matrix on the left is factorized once and reused every iteration. Two kinds of reuse follow from this structure:

1. **Iterate warm start**: supplying $x^0, y^0$ (with $z^0 = Ax^0$ projected) from the previous solve.
2. **Factorization reuse**: when only $q$, $l$, $u$ change, the factorization stays valid. When values of $P$ or $A$ change but the sparsity pattern is fixed, only a numeric refactorization is needed (no symbolic analysis). Changing $\rho$ also triggers refactorization, which is why adaptive $\rho$ has a cost.

### Warm Starting Fundamentals

#### What Can Be Reused

1. **Primal iterate** $x^0$: the most common and the most portable across solvers.
2. **Dual iterate** $(\lambda, \nu)$ or $y$: essential for active-set and ADMM methods, and for SQP to start with good Lagrangian curvature.
3. **Active set or basis**: lets simplex and active-set methods skip the identification phase.
4. **Factorization and symbolic analysis**: reusable when the sparsity structure is unchanged.
5. **Solver state**: barrier parameter, penalty parameters, trust-region radius, filter or line-search history.

#### Theoretical Intuition

Newton-type methods converge quadratically inside a neighborhood of a regular solution $x^*$: with $e_k = \|x_k - x^*\|$, $e_{k+1} \le C e_k^2$ for some constant $C$ and $e_k$ sufficiently small. A warm start is valuable precisely when the previous solution $x^*_{\text{old}}$ lies inside this basin for the new problem. For a parametric problem $\min_x f(x, p)$ and a small parameter change $\Delta p$, under regularity assumptions (strong second-order sufficient conditions, linear independence of active constraint gradients, strict complementarity) the solution path is locally differentiable:

$$x^*(p + \Delta p) \approx x^*(p) + \frac{\partial x^*}{\partial p}\Delta p$$

This is the basis for **tangential predictors**, which use sensitivity information to improve the initial guess beyond a plain copy of the old solution.

#### Practical Rules

- Warm start only with data that is *related*. A stale guess from a very different situation can be worse than a cold start.
- Keep a cold-start fallback path (for example a nominal trajectory) for when the warm-started solve fails or is flagged infeasible.
- Keep scaling consistent between solves. A changed scaling invalidates multiplier values.
- Verify that the solver actually uses the provided warm start. Many solvers silently ignore it unless a specific option is enabled.

### Warm Starting in Receding-Horizon Control

At sampling instant $t$, MPC solves for states $x_0, \dots, x_N$ and controls $u_0, \dots, u_{N-1}$. After applying $u_0^*$, the next problem is the same problem advanced by one step. The **shift initialization** reuses the previous solution $(x^*, u^*)$:

$$\hat{u}_k = u^*_{k+1}, \quad \hat{x}_k = x^*_{k+1}, \qquad k = 0, \dots, N-2$$

The last stage is filled with a terminal feedback law $\kappa_f$ if one exists:

$$\hat{u}_{N-1} = \kappa_f(x^*_N), \qquad \hat{x}_N = f\!\left(x^*_N, \kappa_f(x^*_N)\right)$$

In the nominal case (no disturbance, exact model) and with a terminal invariant set and terminal control law, this shifted sequence is feasible, which is the standard argument in recursive-feasibility proofs. In practice disturbances and model error break this, so the shifted guess is only an *approximately* feasible start. Duals shift the same way, stage by stage.

#### Real-Time Iteration (RTI)

The **real-time iteration** scheme takes this idea to its limit. Instead of solving each nonlinear problem to convergence, it performs one Newton-type (SQP) iteration per sampling instant. Given the current guess $w$ (the stacked states and controls), it linearizes and solves one QP for the step:

$$\min_{\Delta w} \; \tfrac{1}{2}\Delta w^\top H \Delta w + \nabla \ell(w)^\top \Delta w \quad \text{s.t.} \quad \text{linearized dynamics, path constraints, } x_0 = \hat{x}_{\text{meas}}$$

then sets $w \leftarrow w + \Delta w$ and shifts. The work is often split into a **preparation phase** (linearization, Hessian and sensitivity evaluation, done before the measurement arrives) and a **feedback phase** (solving the QP once $x_0$ is known), which shortens the delay between measurement and control. Because one iteration per step relies entirely on the warm start being close, the quality of the shifted guess directly determines the quality of the control. Convergence of this scheme to a true optimum holds only under conditions on how fast the problem data changes [Inference: the practical tracking quality depends on the application and is typically validated in simulation].

```mermaid
flowchart TD
    A[Measure state x_hat] --> B[Shift previous solution: states, controls, duals]
    B --> C[Fill terminal stage with terminal law]
    C --> D[Set initial state constraint x0 = x_hat]
    D --> E{Solver type}
    E -->|SQP-RTI| F[Linearize at guess, solve one QP]
    E -->|Full NLP solve| G[Iterate to convergence with warm start]
    F --> H[Update guess: w = w + dw]
    G --> H
    H --> I{Solver status OK?}
    I -->|Yes| J[Apply first control u0]
    I -->|No| K[Fallback: cold start or previous shifted control]
    K --> J
    J --> L[Store solution for next shift]
    L --> A
```

### Practical Examples

**Example: Differential IK as a QP with OSQP**

A manipulator controller solves, at each cycle, for joint velocities $\dot{q}$ that track a desired end-effector twist $v^*$ within velocity and position limits:

$$\min_{\dot{q}} \; \tfrac{1}{2}\|J\dot{q} - v^*\|^2 + \tfrac{\lambda}{2}\|\dot{q}\|^2 \quad \text{s.t.} \quad \max\!\left(\dot{q}_{\min}, \tfrac{q_{\min}-q}{\Delta t}\right) \le \dot{q} \le \min\!\left(\dot{q}_{\max}, \tfrac{q_{\max}-q}{\Delta t}\right)$$

This gives $P = J^\top J + \lambda I$ and $q_{\text{lin}} = -J^\top v^*$. Because $J$ changes each cycle, $P$ changes in value but keeps a fixed (dense) pattern, which suits OSQP's `update` path.

```python
import numpy as np
import osqp
from scipy import sparse

n = 7                      # joints
lam = 1e-3
dt = 0.002
qdot_max = np.full(n, 1.5)
q_min, q_max = np.full(n, -2.8), np.full(n, 2.8)

def upper_tri_csc(P):
    """Upper-triangular CSC with a FIXED full pattern (explicit zeros kept),
    so later value updates use the same sparsity structure."""
    rows, cols = np.triu_indices(P.shape[0])
    order = np.lexsort((rows, cols))          # column-major order
    rows, cols = rows[order], cols[order]
    return sparse.csc_matrix((P[rows, cols], (rows, cols)), shape=P.shape)

def build_qp(J, v_star, q):
    P = J.T @ J + lam * np.eye(n)
    q_lin = -J.T @ v_star
    lo = np.maximum(-qdot_max, (q_min - q) / dt)
    hi = np.minimum(qdot_max, (q_max - q) / dt)
    return P, q_lin, lo, hi

# --- first solve: full setup ---
q = np.zeros(n)
J = np.random.randn(6, n)
v_star = np.array([0.1, 0, 0, 0, 0, 0.0])
P, q_lin, lo, hi = build_qp(J, v_star, q)

prob = osqp.OSQP()
prob.setup(P=upper_tri_csc(P), q=q_lin, A=sparse.identity(n, format="csc"),
           l=lo, u=hi, warm_start=True, eps_abs=1e-5, eps_rel=1e-5,
           verbose=False)
res = prob.solve()

# --- control loop: update data; previous iterates are reused as warm start ---
for step in range(1000):
    q = q + res.x * dt                                   # integrate joints
    J = J + 1e-3 * np.random.randn(6, n)                 # slowly varying Jacobian
    P, q_lin, lo, hi = build_qp(J, v_star, q)
    prob.update(Px=upper_tri_csc(P).data, q=q_lin, l=lo, u=hi)
    # explicit warm start from the last solution (makes the intent visible)
    prob.warm_start(x=res.x, y=res.y)
    res = prob.solve()
    if res.info.status_val != 1:                         # 1 = solved
        res.x[:] = 0.0                                   # safe fallback: stop
    print(step, res.info.iter, res.info.status)
```

Notes: OSQP's constructor and update API details (for example the expected form of `P` and the exact `update` keyword arguments) have changed between major versions, so check the documentation for the installed version. The `Px` update requires that the nonzero pattern of `P` not change, which is why the helper keeps explicit zeros.

**Output** (illustrative pattern, not a measured result)

```text
0    125 solved
1     25 solved
2     25 solved
...
```

The first solve is the most expensive because it starts cold. Subsequent solves are typically cheaper when the data changes slowly. The actual ratio depends on the problem and the tolerances.

**Example: Nonlinear MPC with CasADi and IPOPT**

A unicycle robot with state $[x, y, \theta]$ and control $[v, \omega]$ tracks a target pose. The code shifts primal and dual values between solves.

```python
import casadi as ca
import numpy as np

N, dt, nx, nu = 20, 0.1, 3, 2
X = ca.SX.sym("X", nx, N + 1)
U = ca.SX.sym("U", nu, N)
x0_p = ca.SX.sym("x0", nx)
ref_p = ca.SX.sym("ref", nx)

def f(x, u):
    return ca.vertcat(u[0] * ca.cos(x[2]), u[0] * ca.sin(x[2]), u[1])

Q, R = ca.diag([10, 10, 1]), ca.diag([0.1, 0.1])
cost, g = 0, [X[:, 0] - x0_p]
for k in range(N):
    e = X[:, k] - ref_p
    cost += ca.mtimes([e.T, Q, e]) + ca.mtimes([U[:, k].T, R, U[:, k]])
    g.append(X[:, k + 1] - (X[:, k] + dt * f(X[:, k], U[:, k])))
eN = X[:, N] - ref_p
cost += 10 * ca.mtimes([eN.T, Q, eN])

w = ca.vertcat(ca.vec(X), ca.vec(U))          # stage-major: x0, x1, ..., u0, u1, ...
nlp = {"x": w, "f": cost, "g": ca.vertcat(*g), "p": ca.vertcat(x0_p, ref_p)}

opts = {
    "print_time": 0,
    "ipopt.print_level": 0,
    "ipopt.warm_start_init_point": "yes",      # use supplied primal/dual point
    "ipopt.warm_start_bound_push": 1e-8,       # push away from bounds
    "ipopt.warm_start_mult_bound_push": 1e-8,
    "ipopt.mu_init": 1e-5,                     # do not restart from a large mu
}
solver = ca.nlpsol("mpc", "ipopt", nlp, opts)

nxv, nuv = nx * (N + 1), nu * N
lbx = np.concatenate([np.full(nxv, -np.inf), np.tile([-0.5, -1.0], N)])
ubx = np.concatenate([np.full(nxv, np.inf), np.tile([0.5, 1.0], N)])
lbg = ubg = np.zeros(nx * (N + 1))

def shift_stages(vec, nper, nstages):
    """Shift a stage-major vector left by one stage, repeating the last stage."""
    m = np.asarray(vec).reshape(nstages, nper)
    return np.vstack([m[1:], m[-1:]]).ravel()

def shift_solution(w_opt, lam_x, lam_g):
    w_opt, lam_x, lam_g = map(lambda a: np.asarray(a).ravel(), (w_opt, lam_x, lam_g))
    def split(v):
        return v[:nxv], v[nxv:]
    xs, us = split(w_opt)
    lxs, lus = split(lam_x)
    w_new = np.concatenate([shift_stages(xs, nx, N + 1), shift_stages(us, nu, N)])
    lam_x_new = np.concatenate([shift_stages(lxs, nx, N + 1), shift_stages(lus, nu, N)])
    lam_g_new = shift_stages(lam_g, nx, N + 1)
    return w_new, lam_x_new, lam_g_new

# --- closed loop ---
x_cur = np.array([0.0, 0.0, 0.0])
ref = np.array([2.0, 1.0, 0.0])
w0, lam_x0, lam_g0 = np.zeros(nxv + nuv), np.zeros(nxv + nuv), np.zeros(nx * (N + 1))

for t in range(60):
    sol = solver(x0=w0, lam_x0=lam_x0, lam_g0=lam_g0,
                 lbx=lbx, ubx=ubx, lbg=lbg, ubg=ubg,
                 p=np.concatenate([x_cur, ref]))
    st = solver.stats()
    w_opt = np.asarray(sol["x"]).ravel()
    u0 = w_opt[nxv:nxv + nu]
    x_cur = x_cur + dt * np.array([u0[0] * np.cos(x_cur[2]),
                                   u0[0] * np.sin(x_cur[2]), u0[1]])
    print(t, st["return_status"], st["iter_count"])
    # shift primal and dual for the next solve
    w0, lam_x0, lam_g0 = shift_solution(w_opt, sol["lam_x"], sol["lam_g"])
```

Notes:

- Consecutive problems differ only through the parameter vector `p`, so the solver object is built once and reused. Rebuilding it each cycle wastes the symbolic setup time.
- The variable layout is stage-major because `ca.vec` stacks columns, so each stage occupies `nx` contiguous entries. The shift helper depends on this layout.
- IPOPT's warm-start options interact with its other settings. The values shown are starting points for tuning and not universal recommendations.

**Output** (illustrative pattern, not a measured result)

```text
0 Solve_Succeeded 14
1 Solve_Succeeded  6
2 Solve_Succeeded  5
...
```

**Example: Real-Time NMPC Configuration with acados**

```python
from acados_template import AcadosOcp, AcadosOcpSolver

ocp = AcadosOcp()
# ... model, cost, constraints defined here ...
ocp.solver_options.nlp_solver_type = "SQP_RTI"              # one SQP iteration per call
ocp.solver_options.qp_solver = "PARTIAL_CONDENSING_HPIPM"
ocp.solver_options.qp_solver_warm_start = 1                  # 0: cold, 1: warm, 2: hot
ocp.solver_options.integrator_type = "ERK"
ocp.solver_options.tf = 2.0

solver = AcadosOcpSolver(ocp)

# Initial guess for the trajectory (once)
for i in range(N):
    solver.set(i, "x", x_init[i])
    solver.set(i, "u", u_init[i])
solver.set(N, "x", x_init[N])

# Each control cycle: fix the initial state and solve.
# The solver keeps its own last iterate, which acts as the shifted warm start
# if you explicitly shift it (copy stage i+1 into stage i) before the call.
solver.set(0, "lbx", x_meas)
solver.set(0, "ubx", x_meas)
status = solver.solve()
u0 = solver.get(0, "u")
```

The option names above follow acados' documented interface at the time of writing. Verify them against the installed version, and check whether your use case needs an explicit shift of the stored iterate.

**Example: Active-Set Hot Start with qpOASES**

```cpp
#include <qpOASES.hpp>
USING_NAMESPACE_QPOASES

QProblem qp(nV, nC);
int_t nWSR = 50;
qp.init(H, g, A, lb, ub, lbA, ubA, nWSR);        // first call: full solve

while (running) {
    // only g, bounds, or constraint bounds change
    nWSR = 50;
    qp.hotstart(g_new, lb_new, ub_new, lbA_new, ubA_new, nWSR);
    qp.getPrimalSolution(x);
}
```

`hotstart` reuses the current working set and factorization, moving along a homotopy from the old data to the new data. When `H` or `A` change in value, a fresh `init` is required. A cap on the working-set recalculations (`nWSR`) bounds the worst-case runtime, which suits real-time use.

**Example: MIP Start and Basis Reuse with Gurobi**

```python
import gurobipy as gp

m = gp.Model()
x = m.addVars(n_tasks, n_robots, vtype=gp.GRB.BINARY, name="assign")
# ... constraints and objective ...

# MIP start: provide a feasible assignment from the previous plan
for (i, j), var in x.items():
    var.Start = previous_assignment.get((i, j), 0)

m.optimize()

# After a small model change, re-optimize: simplex reuses the existing basis
m.addConstr(x[0, 1] == 0)
m.optimize()
```

A feasible incumbent supplied through `Start` lets branch-and-bound prune immediately against a known objective bound. For LP relaxations, `VBasis` and `CBasis` attributes allow explicit basis transfer.

### Failure Modes and Diagnostics

| Symptom | Likely cause | Response |
| --- | --- | --- |
| Warm-started solve takes *more* iterations than cold | Stale guess far from the new solution, or IPM jamming | Reset to a nominal guess, raise the IPM barrier start, or use a solver suited to warm starts |
| Solver reports infeasible after a shift | Disturbance or changed constraints make the shifted guess infeasible | Use a solver that accepts infeasible starts, or soften constraints with slack variables |
| Different local solution from cold start | Nonconvexity; warm start stays in the old basin | Acceptable for tracking, but consider periodic re-initialization or multi-start offline |
| Warm start seems ignored | Option not enabled, or supplied duals have the wrong layout or sign convention | Check the option, and check sign and ordering conventions for multipliers |
| Inconsistent results after updating matrices | Sparsity pattern changed under a fixed-pattern update | Keep explicit zeros, or redo the full setup |
| Occasional very slow solves | Heavy-tail iteration counts and active-set changes | Cap iterations, log the worst case, and provide a fallback control |

Sign and ordering conventions for multipliers differ between solvers and modeling layers. Do not transplant duals between different solvers without verifying the convention.

### Solver Selection Guidelines for Robotics Architectures

1. **Hard real-time, small convex QP** (whole-body control, differential IK): an active-set solver or OSQP with codegen. Prefer allocation-free, deterministic execution and a bounded iteration count.
2. **Real-time nonlinear MPC**: a structured OCP framework using SQP-RTI with a structured QP solver, with a shifted warm start.
3. **Offline trajectory optimization**: a general sparse NLP solver such as IPOPT, interfaced through a modeling layer with automatic differentiation. Warm start from a simpler planner's output (for example a sampling-based path).
4. **Estimation and SLAM**: a nonlinear least-squares library exploiting sparsity. Incremental solvers reuse the factorization when new measurements arrive.
5. **Discrete decisions** (task allocation, contact modes): a MIP or CP solver. Supply incumbents from heuristics or the previous plan.
6. **Prototype first, deploy later**: model in a high-level layer to compare solvers quickly, then move the chosen formulation to generated code.

### Benchmarking Methodology

- Use representative sequences (closed-loop logs), not single random instances.
- Report the **distribution** of solve times (median, 95th and 99th percentile, maximum), not only the mean, because real-time deadlines are violated by tails.
- Use consistent, comparable termination criteria. Tolerances are defined differently across solvers (absolute versus relative, scaled versus unscaled residuals), so a nominally identical tolerance may imply different accuracy [Unverified for any specific pair of solvers].
- Compare cold versus warm starts on the same data, and record the failure rate.
- Pin solver versions, compiler flags, and linear-algebra libraries, since performance depends heavily on them.

**Conclusion**

The solver ecosystem is a layered stack: application logic, a modeling layer, a solver interface (often generated code), the solvers, and linear-algebra back ends. Good architecture matches the problem class and deadline to the solver family. Warm starting is one of the most effective levers for repeated, related solves, but its benefit depends on the algorithm: strong for active-set, simplex, and ADMM methods, conditional for interior-point methods, and central to SQP-RTI. A sound design combines a shifted primal-dual warm start, factorization reuse, bounded iteration counts, and an explicit fallback path, and validates all of it with tail-aware benchmarks on realistic data.

**Related Topics**

- Sensitivity analysis and parametric optimization (tangential predictors)
- Condensing and partial condensing in optimal control QPs
- Automatic differentiation for NLP modeling
- Constraint softening and feasibility restoration
- Code generation and embedded deployment of solvers
- Anytime and suboptimal MPC with stability guarantees
- Mixed-integer formulations for hybrid and contact-rich planning
- Incremental smoothing and factor-graph solvers
- Solver robustness, scaling, and numerical conditioning
- Benchmarking frameworks for optimization solvers