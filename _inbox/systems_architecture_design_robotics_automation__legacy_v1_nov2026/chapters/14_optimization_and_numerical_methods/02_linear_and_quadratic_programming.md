## Linear and Quadratic Programming


### Overview

Linear Programming (LP) and Quadratic Programming (QP) are the two most widely deployed classes of convex optimization in robotics and automation. LP minimizes a linear objective over a polyhedron. QP minimizes a quadratic objective over a polyhedron. Both are solved reliably and, for convex instances, to global optimality with machine-checkable certificates.

In robotic systems they appear at every layer of the stack:

- **Planning and scheduling:** task allocation, flow routing, resource-constrained scheduling (LP and its integer variants).
- **Motion generation:** differential inverse kinematics, trajectory optimization subproblems (QP).
- **Control:** Model Predictive Control (MPC), whole-body control, control barrier function safety filters (QP).
- **Manipulation:** grasp and contact force distribution with linearized friction cones (LP/QP).

**Key Points**

- LP optima (when they exist and the feasible set has a vertex) occur at a vertex of the feasible polyhedron, which is what makes simplex methods work.
- A QP is convex if and only if the Hessian $P$ is positive semidefinite ($P\succeq0$). Convex QPs have no spurious local minima, and their KKT conditions are necessary and sufficient. Nonconvex QP is NP-hard in general.
- LP is the special case of QP with $P=0$. QP is a special case of Second-Order Cone Programming (SOCP) and Semidefinite Programming (SDP).
- Solver choice (active-set, interior-point, first-order ADMM) is an architectural decision driven by problem size, sparsity, warm-start availability, accuracy needs, and real-time determinism.

| Aspect | Linear Program | Quadratic Program (convex) |
| --- | --- | --- |
| Objective | $c^\top x$ | $\tfrac12x^\top Px+q^\top x$, $P\succeq0$ |
| Constraints | Linear equalities/inequalities | Linear equalities/inequalities |
| Solution location | Vertex (or a face containing vertices) | Anywhere in the feasible set (interior, face, or vertex) |
| Uniqueness | Often non-unique (optimal face) | Unique if $P\succ0$ |
| Classic methods | Simplex, interior-point | Active-set, interior-point, ADMM |
| Typical robotics use | Allocation, flow, $\ell_1/\ell_\infty$ fitting | IK, MPC, WBC, safety filters |

### Linear Programming

#### Formulations and Standard Form

The general LP is

$$\min_{x\in\mathbb{R}^n}\ c^\top x\quad\text{s.t.}\quad A_{ub}x\le b_{ub},\ \ A_{eq}x=b_{eq},\ \ l\le x\le u$$

The **standard form** used to describe simplex is

$$\min_{x}\ c^\top x\quad\text{s.t.}\quad Ax=b,\ \ x\ge0,\qquad A\in\mathbb{R}^{m\times n},\ \operatorname{rank}(A)=m$$

Any LP converts to standard form:

- **Inequality $a^\top x\le b$:** add a slack variable $s\ge0$, giving $a^\top x+s=b$.
- **Free variable $x_j$:** split $x_j=x_j^+-x_j^-$ with $x_j^\pm\ge0$.
- **Maximization:** minimize $-c^\top x$.

Every LP has exactly one of three outcomes: **optimal**, **infeasible** (empty feasible set), or **unbounded** (objective decreases without limit).

#### Geometry

The feasible set $\{x: Ax=b,\ x\ge0\}$ is a polyhedron. A **basic feasible solution** (BFS) picks $m$ linearly independent columns (the basis $B$), sets the other variables (nonbasic) to zero, and solves $x_B=B^{-1}b\ge0$. BFSs correspond exactly to vertices. By the fundamental theorem of linear programming, if a standard-form LP has an optimal solution, it has an optimal BFS.

The diagram below shows the feasible region of the worked example later in this section.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 460" width="560" height="460" role="img">
<text x="280" y="20" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="currentColor">Robotic Cell LP: Feasible Region and Optimum (svg_diagram)</text>
<polygon points="60,400 204,400 204,328 132,184 60,112" fill="#74c0fc" fill-opacity="0.35" stroke="none" />
<line x1="60" y1="400" x2="265" y2="400" stroke="currentColor" stroke-width="1.5" />
<line x1="60" y1="400" x2="60" y2="34" stroke="currentColor" stroke-width="1.5" />
<text x="268" y="404" font-family="sans-serif" font-size="12" fill="currentColor">a</text>
<text x="55" y="30" font-family="sans-serif" font-size="12" fill="currentColor">b</text>
<line x1="60" y1="40" x2="240" y2="400" stroke="#d9480f" stroke-width="2" />
<line x1="60" y1="112" x2="240" y2="292" stroke="#1971c2" stroke-width="2" />
<line x1="204" y1="400" x2="204" y2="40" stroke="#2f9e44" stroke-width="2" />
<line x1="78" y1="112" x2="240" y2="328" stroke="#862e9c" stroke-width="2" stroke-dasharray="6,4" />
<line x1="132" y1="184" x2="172" y2="154" stroke="#862e9c" stroke-width="2" marker-end="url(#arr)" />
<circle cx="60" cy="400" r="4" fill="currentColor" />
<circle cx="204" cy="400" r="4" fill="currentColor" />
<circle cx="204" cy="328" r="4" fill="currentColor" />
<circle cx="60" cy="112" r="4" fill="currentColor" />
<circle cx="132" cy="184" r="6" fill="#862e9c" />
<text x="30" y="416" font-family="sans-serif" font-size="11" fill="currentColor">(0,0)</text>
<text x="190" y="416" font-family="sans-serif" font-size="11" fill="currentColor">(40,0)</text>
<text x="212" y="326" font-family="sans-serif" font-size="11" fill="currentColor">(40,20)</text>
<text x="8" y="108" font-family="sans-serif" font-size="11" fill="currentColor">(0,80)</text>
<text x="160" y="214" font-family="sans-serif" font-size="11" font-weight="bold" fill="#862e9c">Optimum (20,60)</text>
<text x="176" y="150" font-family="sans-serif" font-size="11" fill="#862e9c">c = (40,30)</text>
<line x1="290" y1="70" x2="320" y2="70" stroke="#d9480f" stroke-width="2" />
<text x="326" y="74" font-family="sans-serif" font-size="12" fill="currentColor">2a + b ≤ 100 (robot time)</text>
<line x1="290" y1="95" x2="320" y2="95" stroke="#1971c2" stroke-width="2" />
<text x="326" y="99" font-family="sans-serif" font-size="12" fill="currentColor">a + b ≤ 80 (vision)</text>
<line x1="290" y1="120" x2="320" y2="120" stroke="#2f9e44" stroke-width="2" />
<text x="326" y="124" font-family="sans-serif" font-size="12" fill="currentColor">a ≤ 40 (assembly)</text>
<line x1="290" y1="145" x2="320" y2="145" stroke="#862e9c" stroke-width="2" stroke-dasharray="6,4" />
<text x="326" y="149" font-family="sans-serif" font-size="12" fill="currentColor">40a + 30b = 2600 (optimal)</text>
</svg>

#### Simplex Method

The simplex method walks along edges of the polyhedron from BFS to adjacent BFS, improving the objective at each step.

1. Compute reduced costs $\bar c_j=c_j-c_B^\top B^{-1}a_j$ for each nonbasic column $a_j$.
2. If all $\bar c_j\ge0$ (minimization), the current BFS is optimal.
3. Otherwise pick an entering variable with $\bar c_j<0$. Run the ratio test $\min_{i:\,d_i>0} (x_B)_i/d_i$, with $d=B^{-1}a_j$, to choose the leaving variable.
4. Pivot (update the basis) and repeat. If no $d_i>0$ exists, the LP is unbounded.

Behavioral notes:

- Worst-case running time is exponential (Klee–Minty cubes with Dantzig's pivot rule). Average-case and smoothed-analysis behavior is polynomial, and in practice simplex is often very fast.
- **Degeneracy** (a basic variable equal to zero) can cause stalling or cycling. Anti-cycling rules (Bland's rule, perturbation) address this.
- **Dual simplex** maintains dual feasibility and restores primal feasibility. It is the natural choice for re-solving after a right-hand-side change or after adding a constraint, which is common in branch-and-bound.
- Simplex returns a vertex solution, which is useful when a basic (sparse, extreme) solution is desired.

#### Interior-Point Methods

Interior-point methods (IPMs) replace the inequality $x\ge0$ with a logarithmic barrier:

$$\min_x\ c^\top x-\mu\sum_{i}\ln x_i\quad\text{s.t.}\quad Ax=b$$

As $\mu\to0$ the minimizers trace the **central path** toward an optimal solution. Primal-dual path-following methods apply Newton's method to the perturbed KKT conditions

$$Ax=b,\quad A^\top y+s=c,\quad x_is_i=\mu,\quad x,s>0$$

Each iteration solves one sparse symmetric linear system (normal equations or augmented system). IPMs have polynomial worst-case complexity (Karmarkar, 1984, was the first practical polynomial-time algorithm). In practice they typically converge in tens of iterations largely independent of problem size, though the count varies by solver and problem. IPMs converge to the analytic center of the optimal face, so a **crossover** procedure is needed if a vertex solution is required.

| Property | Simplex | Interior-point |
| --- | --- | --- |
| Iterates | Vertices | Strictly interior points |
| Iteration cost | Cheap (basis update) | Expensive (linear system solve) |
| Iteration count | Can be large | Small (typically tens) |
| Warm start | Excellent (dual simplex re-solve) | Poor |
| Output | Vertex solution | Interior/central solution (crossover optional) |
| Best for | Small/medium, re-solves | Large, sparse problems |

#### Duality and Sensitivity

For the standard-form primal $\min\{c^\top x: Ax=b,\ x\ge0\}$ the dual is

$$\max_{y}\ b^\top y\quad\text{s.t.}\quad A^\top y\le c$$

- **Weak duality:** $b^\top y\le c^\top x$ for any primal-feasible $x$ and dual-feasible $y$.
- **Strong duality:** if either problem has a finite optimum, both do and the optimal values are equal.
- **Complementary slackness:** optimal $x,y$ satisfy $x_j\,(c_j-a_j^\top y)=0$ for all $j$.

The optimal dual variable $y_i^*$ is the **shadow price** of constraint $i$. It is the rate of change of the optimal objective per unit change in $b_i$, valid while the optimal basis stays unchanged (and, in the degenerate case, as a one-sided derivative). In automation design, shadow prices identify bottleneck resources: a constraint with $y_i^*=0$ is not limiting, and a large $y_i^*$ marks a resource worth expanding.

#### Worked Example: Robotic Cell Throughput

A cell produces two products, A and B, with profits of 40 and 30 per unit. Robot arm time (2 h per A, 1 h per B) is limited to 100 h. Vision inspection (1 h each) is limited to 80 h. Assembly of A is limited to 40 units. The LP is

$$\max_{a,b}\ 40a+30b\quad\text{s.t.}\quad 2a+b\le100,\ \ a+b\le80,\ \ a\le40,\ \ a,b\ge0$$

**Example**

```python
import numpy as np
from scipy.optimize import linprog

c = np.array([-40.0, -30.0])            # linprog minimizes, so negate profit
A_ub = np.array([[2.0, 1.0],
                 [1.0, 1.0],
                 [1.0, 0.0]])
b_ub = np.array([100.0, 80.0, 40.0])

res = linprog(c, A_ub=A_ub, b_ub=b_ub,
              bounds=[(0, None), (0, None)], method="highs")

print(res.status, res.x, -res.fun)
print(res.ineqlin.marginals)            # sensitivity of res.fun to b_ub
```

**Output**



```
0 [20. 60.] 2600.0
[-10. -20.   0.]
```

Exact print formatting (for example `-0.`) and the availability of `res.ineqlin.marginals` depend on the SciPy version (the `highs` methods are available in SciPy 1.6+ and the marginals attributes in recent releases).

**Interpretation**

- The optimum is the vertex $(20,60)$ with profit 2600. Robot time and vision inspection are binding. The assembly limit is slack.
- Solving the dual by hand (binding rows: $2y_1+y_2=40$, $y_1+y_2=30$) gives $y=(10,20,0)$. The dual objective is $100\cdot10+80\cdot20=2600$, matching the primal (strong duality).
- One extra robot hour is worth about 10 profit units. One extra vision hour is worth about 20. SciPy reports these as negative values because it solves the negated, minimization form.

### Quadratic Programming

#### Formulation and Convexity

The standard QP is

$$\min_{x\in\mathbb{R}^n}\ \tfrac12x^\top Px+q^\top x\quad\text{s.t.}\quad Gx\le h,\ \ Ax=b$$

Without loss of generality $P$ is symmetric (only its symmetric part affects the objective).

- $P\succ0$: strictly convex, so the minimizer is unique.
- $P\succeq0$: convex. A minimizer, if it exists, may be non-unique.
- $P$ indefinite: nonconvex. Local minima and saddle points exist, and finding a global minimum is NP-hard in general.

Unconstrained, with $P\succ0$: $x^*=-P^{-1}q$.

Equality-constrained QPs reduce to one linear KKT system:

$$\begin{bmatrix}P&A^\top\\A&0\end{bmatrix}\begin{bmatrix}x\\\nu\end{bmatrix}=\begin{bmatrix}-q\\b\end{bmatrix}$$

The KKT matrix is nonsingular when $A$ has full row rank and $P$ is positive definite on $\ker A$.

#### Optimality (KKT) Conditions

For the inequality-constrained QP with multipliers $\lambda\ge0$ and $\nu$:

$$Px+q+G^\top\lambda+A^\top\nu=0\quad\text{(stationarity)}$$



$$Gx\le h,\ \ Ax=b\quad\text{(primal feasibility)}$$



$$\lambda\ge0,\qquad \lambda_i\,(g_i^\top x-h_i)=0\quad\text{(dual feasibility, complementary slackness)}$$

For convex QPs with linear constraints these conditions are necessary and sufficient for global optimality. For $P\succ0$ the Lagrangian dual is

$$\max_{\lambda\ge0}\ -\tfrac12\,(q+G^\top\lambda)^\top P^{-1}(q+G^\top\lambda)-h^\top\lambda$$

#### Algorithms

**Active-set methods.** They maintain a working set of constraints treated as equalities, solve the resulting equality-constrained QP (one KKT system), and move along the step until a blocking constraint is hit. They drop a constraint whose multiplier is negative. The number of iterations can grow with the number of possible active sets, but the methods excel on small-to-medium dense problems and with warm starts. Parametric (homotopy) active-set solvers such as qpOASES follow the solution as parameters (for example the current state in MPC) change, which suits embedded control.

**Interior-point methods.** They apply Newton's method to the perturbed KKT system with barrier parameter $\mu$. Each iteration factorizes a sparse KKT matrix. They are robust and accurate, scale well to large sparse problems, and are less warm-start friendly.

**Operator splitting (ADMM), for example OSQP.** OSQP uses ADMM on a reformulation with a quasi-definite KKT matrix

$$\begin{bmatrix}P+\sigma I&A^\top\\A&-\rho^{-1}I\end{bmatrix}$$

which is factorized once and reused across iterations (refactorization is needed only when $\rho$ is updated or the matrices change). Iterations are cheap and warm-startable. Accuracy is moderate by default (tolerances on the order of $10^{-3}$, version-dependent), and convergence can be slow on badly scaled problems. Intermediate iterates need not satisfy the constraints exactly, which matters for safety-critical usage.

**Other methods.** Projected and accelerated gradient methods (box-constrained QP), augmented Lagrangian methods (for example ProxQP), and dual active-set methods (for example Goldfarb–Idnani, as used in `quadprog`).

#### Worked Example: Verifiable QP

$$\min_{x\in\mathbb{R}^2}\ x_1^2+x_2^2-2x_1-5x_2\quad\text{s.t.}\quad x_1+x_2\le2,\ \ x\ge0$$

Here $P=2I$ and $q=(-2,-5)$. The objective equals $\|x-(1,\,2.5)\|^2$ plus a constant, so the problem is a Euclidean projection of $(1,2.5)$ onto the half-space $x_1+x_2\le2$. The unconstrained minimizer violates the constraint by $1.5$, so subtracting $0.75$ from each coordinate gives $x^*=(0.25,\,1.75)$, which satisfies $x\ge0$. Stationarity gives $\lambda=1.5$ and the objective is $-6.125$. The dual function at $\lambda=1.5$ evaluates to $-\tfrac12\cdot0.5\cdot(0.25+12.25)-3=-6.125$, confirming zero duality gap.

**Example**

```python
import numpy as np
import cvxpy as cp

P = np.array([[2.0, 0.0], [0.0, 2.0]])
q = np.array([-2.0, -5.0])

x = cp.Variable(2)
cons = [x[0] + x[1] <= 2, x >= 0]
prob = cp.Problem(cp.Minimize(0.5 * cp.quad_form(x, P) + q @ x), cons)
prob.solve(solver=cp.OSQP, eps_abs=1e-8, eps_rel=1e-8)

print(x.value, prob.value, cons[0].dual_value)
```

**Output**



```
[0.25 1.75] -6.125 1.5
```

Values are approximate to solver tolerance, and formatting depends on library versions.

### Related Reformulations

Many robotics problems that do not look like LPs or QPs can be cast as one.

- **Least squares:** $\min\|Jx-v\|^2$ is a QP with $P=2J^\top J$, $q=-2J^\top v$. Adding linear constraints gives constrained least squares.
- **$\ell_1$ fitting:** $\min\|Ax-b\|_1$ becomes the LP $\min\ \mathbf1^\top t$ s.t. $-t\le Ax-b\le t$.
- **$\ell_\infty$ (minimax) fitting:** $\min\|Ax-b\|_\infty$ becomes $\min\ t$ s.t. $-t\mathbf1\le Ax-b\le t\mathbf1$. This is useful for minimizing peak torque or worst-case tracking error.
- **Soft constraints:** replace $g^\top x\le h$ by $g^\top x\le h+s$, $s\ge0$, and add a penalty $\rho\,s$ (an $\ell_1$ penalty, which is exact when $\rho$ exceeds the optimal multiplier magnitude) or $\tfrac{\rho}{2}s^2$ (smooth). This keeps the solver feasible when constraints conflict transiently.
- **Assignment and min-cost flow:** the constraint matrices are totally unimodular, so LP vertices are integral. The LP solves these combinatorial problems exactly with no integrality machinery.
- **Sequential Quadratic Programming (SQP):** nonlinear programs are solved through a sequence of QP subproblems built from a quadratic model of the Lagrangian and linearized constraints.

### Solver Landscape

| Solver | Classes | Core method | Access |
| --- | --- | --- | --- |
| HiGHS | LP, MIP (convex QP in recent versions) | Dual simplex, IPM | Open source |
| GLPK | LP, MIP | Simplex | Open source |
| OSQP | Convex QP (LP) | ADMM | Open source |
| qpOASES | Convex QP | Parametric active-set | Open source |
| ProxQP (ProxSuite) | Convex QP | Augmented Lagrangian | Open source |
| Clarabel, ECOS | LP, QP, SOCP (Clarabel also SDP) | Interior-point | Open source |
| quadprog | Strictly convex QP | Dual active-set | Open source |
| Gurobi, CPLEX, MOSEK | LP, QP, conic, MIP | Simplex, barrier | Commercial |

Solver capabilities and defaults are version-dependent. Verify against the current documentation before committing to a choice. Legacy SciPy `linprog` methods (`simplex`, `revised simplex`, `interior-point`) were deprecated and later removed in favor of the HiGHS-based methods (`highs`, `highs-ds`, `highs-ipm`).

### Robotics and Automation Applications

#### Differential Inverse Kinematics

Given a task-space velocity command $v_{des}$ and Jacobian $J(q)$, compute joint velocities with limits:

$$\min_{\dot q}\ \tfrac12\|J\dot q-v_{des}\|^2+\tfrac{\lambda}{2}\|\dot q\|^2\quad\text{s.t.}\quad -\dot q_{max}\le\dot q\le\dot q_{max},\ \ q_{min}\le q+\Delta t\,\dot q\le q_{max}$$

This is the damped least-squares solution with hard limits. The damping $\lambda>0$ makes $P=J^\top J+\lambda I\succ0$ even at singular configurations, so the QP always has a unique solution.

**Example**

```python
import numpy as np
import cvxpy as cp

def jacobian_2link(q, l1=0.5, l2=0.4):
    s1, c1 = np.sin(q[0]), np.cos(q[0])
    s12, c12 = np.sin(q[0] + q[1]), np.cos(q[0] + q[1])
    return np.array([[-l1 * s1 - l2 * s12, -l2 * s12],
                     [ l1 * c1 + l2 * c12,  l2 * c12]])

def diff_ik_qp(q, v_des, dt=0.01, lam=1e-3,
               q_min=np.array([-2.5, -2.5]), q_max=np.array([2.5, 2.5]),
               dq_max=np.array([1.5, 1.5])):
    J = jacobian_2link(q)
    dq = cp.Variable(2)
    cost = 0.5 * cp.sum_squares(J @ dq - v_des) + 0.5 * lam * cp.sum_squares(dq)
    cons = [dq <= dq_max, dq >= -dq_max,
            q + dt * dq >= q_min, q + dt * dq <= q_max]
    cp.Problem(cp.Minimize(cost), cons).solve(solver=cp.OSQP)
    return dq.value

print(diff_ik_qp(np.array([0.3, 0.8]), np.array([0.1, 0.0])))
```

**Output**

The printed vector is the joint-velocity command. Its values depend on the configuration and limits, and it always respects the velocity and position-limit constraints (up to solver tolerance).

#### Model Predictive Control

For a linear system $x_{k+1}=A_dx_k+B_du_k$, the finite-horizon MPC problem is

$$\min_{x,u}\ \tfrac12\sum_{k=0}^{N-1}\left(x_k^\top Qx_k+u_k^\top Ru_k\right)+\tfrac12x_N^\top Q_Nx_N$$

subject to $x_0=x_{init}$, the dynamics, and bounds $x_{min}\le x_k\le x_{max}$, $u_{min}\le u_k\le u_{max}$. Two standard formulations exist:

- **Condensed:** eliminate states using $X=\Phi x_0+\Gamma U$. The QP has only $N n_u$ variables but a dense Hessian $H=\Gamma^\top\bar Q\Gamma+\bar R$, and the parameter $x_0$ enters only the linear term $f=\Gamma^\top\bar Q\Phi x_0$.
- **Sparse (multiple shooting style):** keep states and inputs as variables with the dynamics as equality constraints. The KKT matrix is block-banded, which structure-exploiting and sparse solvers such as OSQP exploit.

Across control cycles only $x_{init}$ changes, so only the bounds `l` and `u` of the sparse QP need updating. This preserves the matrix factorization and enables warm starting.

**Example**

```python
import numpy as np
import scipy.sparse as sp
import osqp

dt, nx, nu, N = 0.1, 2, 1, 20
Ad = sp.csc_matrix([[1.0, dt], [0.0, 1.0]])          # double integrator
Bd = sp.csc_matrix([[0.5 * dt**2], [dt]])
Q, R = sp.diags([10.0, 1.0]), 0.1 * sp.eye(nu)
xmin, xmax = np.array([-5.0, -2.0]), np.array([5.0, 2.0])
umin, umax = np.array([-1.0]), np.array([1.0])

nz = (N + 1) * nx + N * nu
P = sp.block_diag([sp.kron(sp.eye(N + 1), Q), sp.kron(sp.eye(N), R)], format="csc")
q = np.zeros(nz)

Ax = sp.kron(sp.eye(N + 1), -sp.eye(nx)) + sp.kron(sp.eye(N + 1, k=-1), Ad)
Bu = sp.kron(sp.vstack([sp.csc_matrix((1, N)), sp.eye(N)]), Bd)
A = sp.vstack([sp.hstack([Ax, Bu]), sp.eye(nz)], format="csc")

x_cur = np.array([1.0, 0.0])
l = np.hstack([-x_cur, np.zeros(N * nx),
               np.kron(np.ones(N + 1), xmin), np.kron(np.ones(N), umin)])
u = np.hstack([-x_cur, np.zeros(N * nx),
               np.kron(np.ones(N + 1), xmax), np.kron(np.ones(N), umax)])

prob = osqp.OSQP()
prob.setup(P, q, A, l, u, warm_start=True, verbose=False)

for step in range(50):
    l[:nx] = -x_cur
    u[:nx] = -x_cur
    prob.update(l=l, u=u)
    res = prob.solve()
    if res.info.status != "solved":
        break                                          # trigger fallback controller
    u_cmd = res.x[(N + 1) * nx:(N + 1) * nx + nu]
    x_cur = Ad @ x_cur + Bd @ u_cmd                    # plant model stands in for the robot
```

**Output**

With this tuning the closed-loop state is expected to converge toward the origin while $|u|\le1$ and the state bounds hold. The exact trajectory depends on the weights, horizon, and solver tolerances. OSQP's API details (for example the result object's fields) may differ between major versions.

#### Safety Filters with Control Barrier Functions

A CBF-QP minimally modifies a nominal command $u_{ref}$ so a safe set $\{x: h(x)\ge0\}$ stays invariant:

$$\min_u\ \tfrac12\|u-u_{ref}\|^2\quad\text{s.t.}\quad L_fh(x)+L_gh(x)\,u+\alpha(h(x))\ge0$$

With a single constraint written as $a^\top u\ge\beta$ ($a=L_gh^\top$, $\beta=-L_fh-\alpha(h)$), the QP is a projection onto a half-space with closed form

$$u^*=u_{ref}+\max\!\left(0,\ \frac{\beta-a^\top u_{ref}}{\|a\|^2}\right)a$$

Closed-form solutions like this are attractive for hard real-time loops. With several constraints or actuator limits, the QP is solved numerically (typically by an active-set or embedded QP solver).

#### Whole-Body Control and Contact Force Distribution

A legged or humanoid robot's whole-body controller solves a QP each cycle:

$$\min_{\ddot q,\tau,f}\ \sum_iw_i\left\|J_i\ddot q+\dot J_i\dot q-a_i^{des}\right\|^2\quad\text{s.t.}\quad M\ddot q+h=S^\top\tau+J_c^\top f,\ \ \tau_{min}\le\tau\le\tau_{max},\ \ f\in\mathcal{K}$$

Task priorities are either weighted (as above) or strict (Hierarchical QP, solving lexicographically). The friction cone $\|f_t\|\le\mu f_n$ is nonlinear. An inner linear approximation by a four-sided pyramid uses $|f_x|\le\tfrac{\mu}{\sqrt2}f_n$ and $|f_y|\le\tfrac{\mu}{\sqrt2}f_n$, which keeps the problem a QP. Grasp force optimization uses the same linearization, minimizing a norm of contact forces (LP for $\ell_1/\ell_\infty$, QP for $\ell_2$) subject to the wrench-balance equality.

#### Task Allocation and Flow

Fleet routing over a graph, throughput maximization, and multi-robot assignment are often LPs (min-cost flow, assignment) that solve exactly. When decisions are truly discrete (for example, robot-to-task binaries with battery constraints), the LP relaxation supplies bounds inside a Mixed-Integer Programming solver.

#### Nonlinear Trajectory Optimization via SQP

For a nonlinear trajectory optimization problem, each SQP iteration linearizes the dynamics and constraints and builds a quadratic model of the cost. It solves the resulting QP for a step, then uses a line search or trust region to globalize. Real-time iteration schemes (as in acados) perform a single such QP per control cycle. Convexity of the QP subproblem depends on the Hessian approximation (for example Gauss–Newton keeps $P\succeq0$).

### Architecture and Design Considerations

The flow below shows how the problem's structure and operating constraints drive solver selection.

```mermaid
flowchart TD
    A["Optimization problem"] --> B{"Objective linear?"}
    B -- Yes --> C["Linear Program"]
    B -- No --> D{"Objective quadratic and P PSD?"}
    D -- Yes --> E["Convex QP"]
    D -- No --> F["Nonconvex: convexify or use SQP"]
    C --> G{"Hard real-time and small?"}
    E --> G
    G -- Yes --> H["Active-set or codegen ADMM with warm start"]
    G -- No --> I{"Large and sparse?"}
    I -- Yes --> J["Interior-point or ADMM"]
    I -- No --> K["Simplex or active-set"]
```

The runtime structure of a receding-horizon controller built on a QP solver:

```mermaid
sequenceDiagram
    participant S as State Estimator
    participant M as Problem Builder
    participant Q as QP Solver
    participant C as Low-Level Controller
    S->>M: state estimate for cycle k
    M->>Q: update q, l, u only (warm start)
    Q-->>M: solution, status, residuals
    M->>M: check status, clip to hard bounds
    M->>C: first control input
    C->>S: actuation and new measurements
```

**Key Points**

- **Separate structure from data.** Build matrices $P$ and $A$ once (sparsity pattern and factorization fixed), then update only $q$, $l$, $u$ per cycle. Changing matrix values forces a refactorization, and changing the sparsity pattern forces a full re-setup.
- **Warm start.** Reuse the previous primal/dual solution (shifted by one step in MPC). Active-set and ADMM solvers benefit strongly, interior-point methods less so.
- **Deterministic timing.** Cap iterations or time. Prefer solvers with bounded per-iteration cost. Code generation (OSQP, CVXGEN, acados, qpOASES embedded) removes dynamic allocation and yields predictable execution.
- **Early termination is not feasibility.** ADMM iterates satisfy constraints only approximately. For hard safety limits (actuator saturation, joint limits), post-process (clip to box bounds) or tighten constraints by a margin. Do not assume a truncated solve returned a feasible point.
- **Infeasibility handling.** Use slack variables with exact penalties so transient conflicts (a large disturbance, a stale reference) degrade gracefully instead of returning `infeasible`. Solvers also return infeasibility certificates, so log and respond to them.
- **Fallback path.** On solver failure or timeout, fall back to the previous valid plan shifted by one step, a simple stabilizing controller, or a safe stop.
- **Scaling and conditioning.** Normalize variables and constraints to comparable magnitudes (mixing radians, meters, and Newtons in one QP degrades convergence). Ensure $P$ is well conditioned, adding small regularization if needed.
- **Tolerance selection.** Choose tolerances relative to sensor and actuator resolution. Tighter than necessary wastes cycles, and looser than the constraint margin risks visible violations.
- **Verification.** Compare against a high-accuracy reference solver offline, check KKT residuals (primal, dual, complementarity) at runtime, and unit test the infeasible, unbounded, and degenerate cases.

### Common Pitfalls

- **Nonconvex $P$ passed to a convex solver:** solvers may reject it, or silently symmetrize or project it. Check that $P\succeq0$ (for example, via the smallest eigenvalue) before trusting a result.
- **Redundant or linearly dependent equality constraints:** this can make KKT systems singular. Remove redundant rows or use solvers that handle rank deficiency.
- **Unit and factor-of-two errors:** OSQP and most QP solvers minimize $\tfrac12x^\top Px+q^\top x$. Forgetting the $\tfrac12$ changes the effective weighting relative to linear terms and constraints' multipliers.
- **Sign conventions for duals:** the sign of reported multipliers depends on the solver and on whether the problem was negated for maximization. Verify with a known example.
- **Degenerate LPs:** multiple optimal bases can yield different dual solutions. Shadow prices from degenerate vertices are one-sided.
- **Treating LP solutions as unique:** a whole optimal face may exist, so the returned vertex depends on the algorithm.

**Conclusion**

LP and QP form the computational core of optimization-based robotics: LPs for planning, allocation, and $\ell_1/\ell_\infty$ problems, and QPs for motion generation, control, and safety. Their convexity yields global optima and certificates, which are the properties that make them suitable for embedded, real-time use. Effective system design comes from choosing the formulation (condensed vs. sparse, hard vs. soft constraints), the solver family (simplex/active-set for small warm-started problems, interior-point for large sparse ones, ADMM for embedded speed), and the operational safeguards (warm starts, timing bounds, fallbacks, feasibility handling) as one coherent architecture.

**Related Topics**

- Convex optimization fundamentals (Lagrangian duality, KKT conditions, Slater's condition)
- Second-Order Cone Programming and Semidefinite Programming
- Mixed-Integer Linear/Quadratic Programming for task and motion planning
- Sequential Quadratic Programming and Sequential Convex Programming
- Nonlinear MPC and real-time iteration schemes
- Hierarchical QP and whole-body control frameworks
- Control barrier functions and safety-critical control
- Embedded solver code generation (OSQP, CVXGEN, acados)
- Numerical linear algebra for KKT systems (LDL$^\top$, Riccati recursion)
- Sensitivity analysis and parametric programming