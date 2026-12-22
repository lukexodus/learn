## Optimization Fundamentals: Linear, Convex, and Nonlinear Programming

<syllabot_broad_topic/>

### Overview and Role in CPS

Optimization chooses the best values of some decision variables subject to constraints. Cyber-Physical Systems (CPS) rely on it at every level: a Model Predictive Controller (MPC) solves a small optimization problem at each sampling instant, an energy manager decides how to split load among generators, a scheduler assigns jobs to machines, and a digital twin calibrates parameters by minimizing the mismatch between simulation and measurement.

| CPS task | Typical problem class |
| --- | --- |
| Resource allocation, blending, transport | Linear programming (LP) |
| Linear MPC, economic dispatch, least squares | Quadratic programming (QP) |
| Robust control design, sparse estimation | Second-order cone (SOCP) and semidefinite programming (SDP) |
| Nonlinear MPC, trajectory optimization, calibration | Nonlinear programming (NLP) |
| Scheduling, unit commitment, discrete choices | Mixed-integer programming (MIP) |

The key practical distinction is **convex versus nonconvex**. Convex problems have no spurious local minima, and reliable solvers exist with certificates of optimality. Nonconvex problems generally need good initial guesses and can return only local solutions.

```mermaid
flowchart TD
    A["Optimization problem"] --> B{"Convex?"}
    B -->|"Yes"| C["Convex programming"]
    B -->|"No"| D["Nonlinear programming: local methods, global methods"]
    C --> E["LP: linear objective and constraints"]
    C --> F["QP: convex quadratic objective"]
    F --> G["SOCP: second-order cone constraints"]
    G --> H["SDP: matrix inequality constraints"]
    A --> I{"Integer variables?"}
    I -->|"Yes"| J["MILP, MIQP, MINLP: branch and bound"]
    E --> K["Simplex, interior point"]
    F --> L["Active set, interior point, first-order methods"]
    D --> M["SQP, interior point, augmented Lagrangian"]
```

### Problem Formulation

A general **mathematical program** in standard form is

$$\min_{x\in\mathbb R^n}\ f(x)\quad\text{subject to}\quad g_i(x)\le0\ (i=1,\dots,m),\qquad h_j(x)=0\ (j=1,\dots,p)$$

- **Decision variables** $x$, **objective** $f$, **inequality constraints** $g_i$, **equality constraints** $h_j$.
- The **feasible set** is $\mathcal F=\{x:g_i(x)\le0,\ h_j(x)=0\}$. A point in $\mathcal F$ is *feasible*.
- $x^*$ is a **global minimizer** if $f(x^*)\le f(x)$ for all feasible $x$, and a **local minimizer** if this holds in a neighborhood of $x^*$.
- The problem may be **infeasible** ($\mathcal F=\emptyset$), **unbounded** (the objective decreases without limit), or have an optimal solution. The optimal value is $p^*$.
- Maximization is handled by minimizing $-f$.

**Common modeling transformations**

- **Epigraph form:** $\min f(x)$ becomes $\min t$ subject to $f(x)\le t$. This moves nonlinearity into the constraints.
- **Minimax:** $\min_x\max_ka_k^\top x$ becomes $\min t$ subject to $a_k^\top x\le t$ for all $k$ (an LP).
- **Absolute value:** $\min\lvert a^\top x-b\rvert$ becomes $\min t$ subject to $-t\le a^\top x-b\le t$.
- **Slack variables:** $a^\top x\le b$ becomes $a^\top x+s=b$ with $s\ge0$.
- **Big-M formulations** couple continuous variables to binary switches (see mixed-integer programming).

### Mathematical Prerequisites

**Gradient, Jacobian, Hessian.** For scalar $f:\mathbb R^n\to\mathbb R$, the gradient $\nabla f$ is the vector of partial derivatives and the Hessian $\nabla^2f$ is the matrix of second partial derivatives. For a vector function $g$, the Jacobian $\partial g/\partial x$ is the matrix of first partial derivatives. A symmetric matrix $P$ is **positive semidefinite** ($P\succeq0$) if $z^\top Pz\ge0$ for all $z$, and **positive definite** ($P\succ0$) if the inequality is strict for $z\ne0$. Equivalently, all eigenvalues are nonnegative (positive).

**Convex sets and functions.**

- A set $C$ is **convex** if $\theta x+(1-\theta)y\in C$ for all $x,y\in C$ and $\theta\in[0,1]$. Examples: hyperplanes, half-spaces, polyhedra, norm balls, and the cone of positive semidefinite matrices.
- A function $f$ is **convex** if its domain is convex and $f(\theta x+(1-\theta)y)\le\theta f(x)+(1-\theta)f(y)$. For differentiable $f$, convexity is equivalent to $f(y)\ge f(x)+\nabla f(x)^\top(y-x)$. For twice-differentiable $f$, it is equivalent to $\nabla^2f(x)\succeq0$ everywhere.
- **Strong convexity** with parameter $\mu>0$ requires $\nabla^2f\succeq\mu I$. **$L$-smoothness** requires the gradient to be Lipschitz with constant $L$, meaning $\nabla^2f\preceq LI$ for twice-differentiable $f$. The ratio $\kappa=L/\mu$ is the **condition number** and governs convergence speed of first-order methods.
- Convexity-preserving operations: nonnegative weighted sums, composition with affine maps, pointwise maximum, and partial minimization over a convex set.
- Examples of convex functions: affine functions, norms, $x^\top Px$ with $P\succeq0$, $-\log x$, $e^x$, and log-sum-exp $\log\sum_ie^{x_i}$.

A **convex optimization problem** minimizes a convex $f$ over convex constraints: $g_i$ convex and $h_j$ affine. For such problems, **every local minimizer is a global minimizer**. This is the property that makes convexity valuable in practice.

### Linear Programming

An **LP** has a linear objective and linear constraints. A standard form is

$$\min_x\ c^\top x\quad\text{subject to}\quad Ax=b,\ \ x\ge0$$

Any LP can be converted to this form using slack variables and by splitting free variables into positive and negative parts.

**Geometry.** The feasible set is a **polyhedron** (intersection of half-spaces). If an LP has an optimal solution and the polyhedron has a vertex, an optimal solution occurs at a vertex (extreme point). Since a vertex corresponds to a **basic feasible solution**, the search can be restricted to finitely many candidates.

**Simplex method.** Move from vertex to adjacent vertex along edges, improving the objective at each step. At a basis $B$ (a set of $m$ linearly independent columns), the basic variables are $x_B=B^{-1}b\ge0$, and the **reduced costs** $\bar c_j=c_j-c_B^\top B^{-1}a_j$ indicate whether entering variable $j$ improves the objective. The basis is optimal when all $\bar c_j\ge0$ (for minimization). Degenerate vertices can cause stalling or cycling, prevented by anti-cycling rules such as Bland's rule. The worst-case running time is exponential (Klee-Minty examples), but the method is usually efficient in practice and supports fast warm starts after small problem changes.

**Interior-point methods.** Follow a path through the interior of the feasible set using a logarithmic barrier. They solve LPs in polynomial time and are usually the method of choice for large sparse LPs, though they warm-start less naturally than simplex.

**Duality.** For the primal LP $\max c^\top x$ subject to $Ax\le b$, $x\ge0$, the dual is $\min b^\top y$ subject to $A^\top y\ge c$, $y\ge0$.

- **Weak duality:** any dual-feasible value bounds the primal optimum.
- **Strong duality:** if either problem has a finite optimum, both do and the optimal values are equal.
- **Complementary slackness:** at optimality, $y_i(b_i-a_i^\top x)=0$ for every constraint and $x_j(A^\top y-c)_j=0$ for every variable.
- The optimal dual variables are **shadow prices**: the rate at which the optimal value changes per unit change in a constraint's right-hand side.

**Worked example: Production planning.** A plant makes two products with quantities $x_1,x_2\ge0$. Profit per unit is 30 and 20. Constraints: machine time $2x_1+x_2\le100$, labor $x_1+x_2\le80$, and a demand cap $x_1\le40$.

$$\max\ 30x_1+20x_2\quad\text{s.t.}\quad 2x_1+x_2\le100,\ \ x_1+x_2\le80,\ \ x_1\le40,\ \ x\ge0$$

The feasible region has vertices $(0,0)$, $(40,0)$, $(40,20)$, $(20,60)$, and $(0,80)$ with objective values $0,\ 1200,\ 1600,\ 1800,\ 1600$. The optimum is $x^*=(20,60)$ with profit $1800$, where the machine and labor constraints are binding.

**Dual solution.** The demand cap is slack ($20<40$), so its dual variable is zero. The two binding constraints give $2y_1+y_2=30$ and $y_1+y_2=20$, so $y_1=y_2=10$ and the dual objective is $100(10)+80(10)=1800$, matching the primal. One extra unit of machine time (or labor) is worth about 10 in profit, valid while the same constraints remain binding.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 260" width="400" height="260" role="img">
<title>LP feasible region, constraints, and optimal vertex (svg_diagram)</title>
<text x="200" y="14" text-anchor="middle" font-size="13" fill="currentColor">LP feasible region and optimum (svg_diagram)</text>
<line x1="40" y1="225" x2="340" y2="225" stroke="currentColor" stroke-width="1" />
<line x1="40" y1="225" x2="40" y2="30" stroke="currentColor" stroke-width="1" />
<text x="332" y="240" font-size="11" fill="currentColor">x1</text>
<text x="24" y="40" font-size="11" fill="currentColor">x2</text>
<polygon points="40,225 160,225 160,187 100,111 40,73" fill="currentColor" fill-opacity="0.12" stroke="currentColor" stroke-width="1.5" />
<line x1="40" y1="35" x2="190" y2="225" stroke="currentColor" stroke-width="1" />
<line x1="40" y1="73" x2="280" y2="225" stroke="currentColor" stroke-width="1" />
<line x1="160" y1="225" x2="160" y2="40" stroke="currentColor" stroke-width="1" stroke-dasharray="4,3" />
<line x1="40" y1="54" x2="220" y2="225" stroke="currentColor" stroke-width="1.5" stroke-dasharray="7,4" />
<circle cx="100" cy="111" r="4" fill="currentColor" />
<text x="106" y="106" font-size="11" fill="currentColor">optimum (20, 60)</text>
<text x="230" y="60" font-size="10" fill="currentColor">machine: 2x1 + x2 &lt;= 100</text>
<text x="230" y="75" font-size="10" fill="currentColor">labor: x1 + x2 &lt;= 80</text>
<text x="230" y="90" font-size="10" fill="currentColor">cap: x1 &lt;= 40</text>
<text x="230" y="105" font-size="10" fill="currentColor">dashed diagonal: profit = 1800</text>
<text x="60" y="240" font-size="10" fill="currentColor">shaded: feasible region</text>
</svg>

### Duality and Optimality Conditions

#### Lagrangian Duality

For the standard-form problem, the **Lagrangian** with multipliers $\lambda\ge0$ (inequalities) and $\nu$ (equalities) is

$$\mathcal L(x,\lambda,\nu)=f(x)+\sum_i\lambda_ig_i(x)+\sum_j\nu_jh_j(x)$$

The **dual function** $q(\lambda,\nu)=\inf_x\mathcal L(x,\lambda,\nu)$ is concave and gives a lower bound on the optimal value for every $\lambda\ge0$ (**weak duality**): $q(\lambda,\nu)\le p^*$. The **dual problem** maximizes $q$ over $\lambda\ge0$. The gap $p^*-d^*$ is the duality gap. For convex problems satisfying **Slater's condition** (a strictly feasible point exists for the nonaffine inequality constraints), **strong duality** holds ($p^*=d^*$).

#### KKT Conditions

The **Karush-Kuhn-Tucker (KKT) conditions** for a candidate $(x^*,\lambda^*,\nu^*)$ are:

$$\nabla f(x^*)+\sum_i\lambda_i^*\nabla g_i(x^*)+\sum_j\nu_j^*\nabla h_j(x^*)=0\quad\text{(stationarity)}$$



$$g_i(x^*)\le0,\quad h_j(x^*)=0\quad\text{(primal feasibility)},\qquad \lambda_i^*\ge0\quad\text{(dual feasibility)},\qquad \lambda_i^*g_i(x^*)=0\quad\text{(complementary slackness)}$$

- For nonconvex problems, KKT conditions are **necessary** for a local minimizer under a constraint qualification (for example, linear independence of the active constraint gradients, LICQ), but not sufficient.
- For convex problems satisfying Slater's condition, KKT conditions are **necessary and sufficient** for global optimality.
- **Second-order sufficient condition:** at a KKT point, the Hessian of the Lagrangian must be positive definite on the subspace of feasible directions tangent to the active constraints.
- **Sensitivity:** the multiplier of a constraint measures how the optimal value changes as that constraint's bound is relaxed. This is the general form of the LP shadow price.

**Unconstrained case.** A necessary condition for a local minimizer is $\nabla f(x^*)=0$ and $\nabla^2f(x^*)\succeq0$. Sufficient: $\nabla f(x^*)=0$ and $\nabla^2f(x^*)\succ0$. For convex differentiable $f$, $\nabla f(x^*)=0$ alone is necessary and sufficient.

### Convex Optimization

**Hierarchy of convex problem classes** (each includes those above it in the list):

| Class | Objective / constraints | Typical use |
| --- | --- | --- |
| LP | Linear | Allocation, scheduling relaxations |
| QP | Convex quadratic objective, linear constraints | MPC, dispatch, regression |
| QCQP | Convex quadratic constraints too | Trust regions, robust fitting |
| SOCP | $\lVert Ax+b\rVert_2\le c^\top x+d$ | Robust LPs, norm minimization |
| SDP | $F_0+\sum x_iF_i\succeq0$ (linear matrix inequalities) | Stability certificates, covariance problems |

**Quadratic programming.** A convex QP is $\min\ \tfrac12x^\top Px+q^\top x$ subject to $Gx\le h$, $Ax=b$ with $P\succeq0$. Without constraints and with $P\succ0$, the minimizer solves $Px=-q$. **Least squares** $\min\lVert Hx-y\rVert^2$ is a QP with $P=2H^\top H$, and adding bounds or linear constraints keeps it a QP.

**Regularized estimation.**

- Ridge: $\min\lVert Hx-y\rVert^2+\lambda\lVert x\rVert_2^2$ (stabilizes ill-conditioned problems).
- Lasso: $\min\tfrac12\lVert Hx-y\rVert^2+\lambda\lVert x\rVert_1$. The $\ell_1$ penalty promotes sparse solutions, useful for sensor selection and identifying which model terms matter.

**Semidefinite programming and control.** Many stability and performance conditions are **linear matrix inequalities (LMIs)**. For example, $\dot x=Ax$ is asymptotically stable if there exists $P\succ0$ with $A^\top P+PA\prec0$ (a Lyapunov certificate), which is an SDP feasibility problem in the entries of $P$.

**Disciplined convex programming.** Modeling tools (for example CVXPY, CVX) let users state problems from a library of convex atoms with composition rules that guarantee convexity, then dispatch to an appropriate solver. If a formulation violates the rules, it is rejected even if the problem happens to be convex, so reformulation may be needed.

**Worked example: Economic dispatch.** Two generators supply a total demand $P=100$ with costs $C_1=0.02p_1^2+2p_1$ and $C_2=0.04p_2^2+1.5p_2$ and limits $0\le p_i\le80$.

$$\min\ C_1(p_1)+C_2(p_2)\quad\text{s.t.}\quad p_1+p_2=100,\ \ 0\le p_i\le80$$

This is a convex QP. If the bounds are inactive, KKT stationarity requires equal incremental costs $0.04p_1+2=0.08p_2+1.5=\lambda$. With $p_1=25\lambda-50$ and $p_2=12.5\lambda-18.75$, the balance $p_1+p_2=100$ gives $37.5\lambda-68.75=100$, so $\lambda=4.5$, $p_1=62.5$, $p_2=37.5$ (both within limits). The total cost is $203.125+112.5=315.625$. The multiplier $\lambda=4.5$ is the marginal cost of an additional unit of demand.

### Nonlinear Programming

#### Unconstrained Methods

Iterative methods generate $x_{k+1}=x_k+\alpha_kd_k$ with a descent direction $d_k$ (satisfying $\nabla f(x_k)^\top d_k<0$) and step length $\alpha_k$.

**Line search.** A common acceptance test is the **Armijo condition** $f(x+\alpha d)\le f(x)+c_1\alpha\nabla f(x)^\top d$ with small $c_1$ (about $10^{-4}$), implemented by backtracking (shrinking $\alpha$). The **Wolfe conditions** add a curvature condition $\nabla f(x+\alpha d)^\top d\ge c_2\nabla f(x)^\top d$, needed for quasi-Newton updates to stay well defined.

| Method | Direction | Convergence (typical, under standard assumptions) |
| --- | --- | --- |
| Gradient descent | $d=-\nabla f$ | Linear for strongly convex smooth $f$ (rate depends on $\kappa$) |
| Newton | Solve $\nabla^2f\,d=-\nabla f$ | Quadratic near a minimizer with positive definite Hessian |
| BFGS (quasi-Newton) | $d=-H_k\nabla f$, $H_k$ built from gradient differences | Superlinear |
| L-BFGS | BFGS with limited memory | Superlinear-like, scalable to large $n$ |
| Conjugate gradient | Combines gradients with past directions | Finite termination on quadratics, cheap per iteration |
| Trust region | Minimize a local model within a ball | Robust when Hessian is indefinite |

The BFGS update of the inverse Hessian approximation, with $s=x_{k+1}-x_k$, $y=\nabla f_{k+1}-\nabla f_k$, and $\rho=1/(y^\top s)$, is

$$H_{k+1}=(I-\rho sy^\top)H_k(I-\rho ys^\top)+\rho ss^\top$$

which preserves positive definiteness when $y^\top s>0$ (guaranteed by the Wolfe conditions).

**Nonlinear least squares.** For $\min\tfrac12\lVert r(\theta)\rVert^2$ with residual vector $r$ and Jacobian $J_r$, **Gauss-Newton** solves $J_r^\top J_r\,\delta=-J_r^\top r$, and **Levenberg-Marquardt** adds damping $(J_r^\top J_r+\mu I)\delta=-J_r^\top r$ to handle rank deficiency and poor initial guesses.

**Worked example: Effect of conditioning.** For $f(x,y)=\tfrac12(x^2+25y^2)$, $\mu=1$, $L=25$, $\kappa=25$. Gradient descent with the optimal constant step $2/(L+\mu)=2/26$ contracts the error by $(\kappa-1)/(\kappa+1)=24/26\approx0.923$ per iteration, so reaching a $10^{-6}$ norm from $(1,1)$ needs about 177 iterations. Newton's method solves any quadratic in one step. The comparison shows why second-order information or preconditioning matters for ill-conditioned problems.

**Derivative-free methods.** When gradients are unavailable or unreliable (black-box simulators, noisy objectives), methods such as Nelder-Mead simplex, pattern search, and Bayesian optimization are used. They typically converge more slowly and scale poorly with dimension, so they are best for few parameters.

#### Constrained Nonlinear Programming

**Penalty and augmented Lagrangian methods.** Replace constraints by a penalty $\tfrac\rho2\sum h_j(x)^2$ (and similar for inequalities). Pure penalties require $\rho\to\infty$ and become ill-conditioned. The **augmented Lagrangian** adds multiplier estimates and remains well-conditioned for finite $\rho$.

**Sequential quadratic programming (SQP).** At each iteration, solve a QP built from a quadratic model of the Lagrangian and linearized constraints. SQP is effective for smooth problems with moderate size and accurate gradients.

**Interior-point (barrier) methods.** Replace inequalities $g_i\le0$ by a barrier $-\mu\sum\log(-g_i)$ and solve a sequence of problems with $\mu\to0$. They scale well to large, sparse problems.

**Active-set methods** track which inequalities are binding. **Projected gradient methods** handle simple bounds by projecting each iterate back onto the feasible box.

**Worked example: A nonconvex constraint with two solutions.** $\min x_1^2+x_2^2$ subject to $x_1x_2\ge1$. The feasible set has two disconnected branches (both coordinates positive, or both negative), so it is nonconvex. With $g=1-x_1x_2\le0$, KKT stationarity gives $2x_1=\lambda x_2$ and $2x_2=\lambda x_1$, hence $x_1=x_2$, $\lambda=2$, and $x_1^2=1$. The solutions $(1,1)$ and $(-1,-1)$ both have value 2. A local solver returns whichever branch contains its starting point.

**Global optimization.** Approaches include multi-start local search, spatial branch-and-bound with convex relaxations, and metaheuristics (simulated annealing, genetic algorithms). Only the branch-and-bound family provides optimality certificates, at potentially high cost. Heuristics offer no guarantee.

### Mixed-Integer Programming

**Mixed-integer linear programs (MILPs)** add integrality requirements ($x_j\in\mathbb Z$ or $\{0,1\}$) to an LP. They model discrete decisions: on/off states, assignment, sequencing, and selection. General MILP is NP-hard.

**Branch and bound.** Solve the **LP relaxation** (drop integrality), which gives a bound on the optimum. If the solution has a fractional integer variable $x_j=v$, split into two subproblems with $x_j\le\lfloor v\rfloor$ and $x_j\ge\lceil v\rceil$. Prune subproblems whose bound is worse than the best integer solution found. **Cutting planes** tighten the relaxation, and modern solvers combine both with presolve and heuristics. Solvers report an **optimality gap** between the best solution and the best bound.

**Big-M and on/off modeling.** A generator with output $p$ that is either off ($p=0$) or on within $[P_{min},P_{max}]$ is modeled with a binary $u$:

$$P_{min}\,u\le p\le P_{max}\,u,\qquad u\in\{0,1\}$$

Tight bounds matter: an oversized big-M weakens the relaxation and slows solution. Adding a start-up cost, minimum up/down times, and demand balance yields the classic **unit commitment** problem.

### Optimization Under Uncertainty

Model parameters (loads, prices, disturbances) are rarely known exactly.

- **Robust optimization:** require constraints to hold for all parameters in an uncertainty set. For ellipsoidal sets, robust LPs become SOCPs.
- **Stochastic programming and scenarios:** minimize expected cost over sampled scenarios, with recourse decisions taken after uncertainty is revealed.
- **Chance constraints:** require constraints to hold with at least a given probability. Exact treatment is generally hard, and convex approximations or scenario methods are common.

Optimization under uncertainty is also the core idea in robust and stochastic MPC.

### Numerical Practice and Software

**Practical considerations**

- **Scaling:** variables and constraints with vastly different magnitudes degrade solver performance and accuracy. Normalize to comparable ranges.
- **Tolerances:** solvers stop when primal residual, dual residual, and duality gap fall below tolerances. "Optimal" means optimal within these tolerances.
- **Infeasibility and unboundedness:** solvers detect these via certificates (Farkas-type). If a model is unexpectedly infeasible, relax constraints with penalized slack variables to locate the conflict.
- **Warm starts:** reuse previous solutions or bases for sequences of similar problems (for example receding-horizon control).
- **Sparsity and structure:** exploiting them drives performance for large problems.
- **Derivatives:** supplying exact gradients and Jacobians (analytic or through automatic differentiation) improves both robustness and speed relative to finite differences.

| Class | Commonly used solvers and interfaces |
| --- | --- |
| LP | HiGHS (simplex and interior point, available through SciPy `linprog`), commercial solvers such as Gurobi and CPLEX |
| QP | OSQP, qpOASES, and interior-point solvers |
| SOCP / SDP | ECOS, SCS, MOSEK |
| NLP | IPOPT (interior point), SNOPT and SLSQP (SQP variants), `scipy.optimize.minimize` methods (BFGS, L-BFGS-B, SLSQP, trust-constr) |
| MIP | Branch-and-bound solvers such as HiGHS, Gurobi, CPLEX, SCIP |

Solver names, options, and behavior may vary by version. Consult current documentation.

**Real-time optimization in CPS.** Control loops require a bounded solve time. Common strategies are warm starting from the shifted previous solution, capping iteration counts, using code-generated embedded solvers, and designing the controller so that a feasible but suboptimal iterate is still safe to apply. **Explicit MPC** precomputes the solution as a piecewise-affine function of the state for small problems, replacing online optimization with a lookup.

### Applications in CPS and Industry 4.0

**Model predictive control (MPC).** With linear dynamics $x_{k+1}=Ax_k+Bu_k$ and stage cost $\tfrac12(x_k^\top Qx_k+u_k^\top Ru_k)$ over horizon $N$ with terminal cost $\tfrac12x_N^\top Px_N$ and input bounds $u_{min}\le u_k\le u_{max}$, stacking the predictions as $X=\Phi x_0+\Gamma U$ gives a QP in the input sequence $U$:

$$\min_U\ \tfrac12U^\top HU+f^\top U\quad\text{s.t.}\quad U_{min}\le U\le U_{max},\qquad H=\Gamma^\top\bar Q\Gamma+\bar R,\quad f=\Gamma^\top\bar Q\Phi x_0$$

where $\bar Q,\bar R$ are block-diagonal weight matrices. The QP is convex when $H\succeq0$. Only the first input is applied and the problem is re-solved at the next sample. Nonlinear MPC replaces this with an NLP, typically solved by SQP or interior-point methods with real-time iterations.

**Other CPS uses**

- **Energy management:** economic dispatch (QP), unit commitment (MILP), battery scheduling (LP or QP).
- **Production planning and scheduling:** LP for aggregate planning and MILP for job-shop and assignment problems.
- **Trajectory optimization and optimal control:** discretize the dynamics (direct collocation or multiple shooting) to obtain a large sparse NLP.
- **Digital twin calibration:** nonlinear least squares over model parameters, with bounds and regularization.
- **Sensor and actuator placement:** combinatorial selection relaxed to convex problems (for example $\ell_1$ relaxations) or solved as MIPs.
- **Controller synthesis and verification:** LMIs and SDPs for Lyapunov functions, robust stability, and $\mathcal H_\infty$ design.

### Python Implementation

The code below solves the production LP and reads its shadow prices, solves the dispatch QP with bounds, finds both solutions of the nonconvex problem from different starting points, and compares gradient descent with Newton's method on an ill-conditioned quadratic. Numerical output and solver behavior may vary with library versions.

```python
import numpy as np
from scipy.optimize import linprog, minimize

# ---------- 1. LP: production planning (maximize -> minimize the negative) ----------
c = [-30, -20]
A_ub = [[2, 1], [1, 1], [1, 0]]
b_ub = [100, 80, 40]
res = linprog(c, A_ub=A_ub, b_ub=b_ub, bounds=[(0, None), (0, None)], method="highs")
print("x* =", np.round(res.x, 3), " profit =", round(-res.fun, 3))
print("marginals (min-form sensitivities):", np.round(res.ineqlin.marginals, 3))

# ---------- 2. Convex QP: economic dispatch with bounds ----------
cost = lambda p: 0.02 * p[0]**2 + 2.0 * p[0] + 0.04 * p[1]**2 + 1.5 * p[1]
cons = [{"type": "eq", "fun": lambda p: p[0] + p[1] - 100.0}]
r = minimize(cost, x0=[50.0, 50.0], method="SLSQP",
             bounds=[(0, 80), (0, 80)], constraints=cons)
print("dispatch =", np.round(r.x, 2), " cost ~", round(float(r.fun), 1),
      " marginal cost =", round(0.04 * r.x[0] + 2.0, 2))

# ---------- 3. Nonconvex NLP: min x1^2 + x2^2  s.t. x1*x2 >= 1 ----------
obj = lambda x: x[0]**2 + x[1]**2
nl = [{"type": "ineq", "fun": lambda x: x[0] * x[1] - 1.0}]
for start in ([2.0, 0.5], [-2.0, -0.5]):
    s = minimize(obj, start, method="SLSQP", constraints=nl)
    print("start", start, "->", np.round(s.x, 3), " f =", round(float(s.fun), 3))

# ---------- 4. Gradient descent vs Newton on f = 0.5 x^T P x, P = diag(1, 25) ----------
P = np.diag([1.0, 25.0])
eta = 2.0 / (1.0 + 25.0)              # optimal constant step for mu=1, L=25
x = np.array([1.0, 1.0]); k = 0
while np.linalg.norm(x) > 1e-6:
    x = x - eta * (P @ x)
    k += 1
print("gradient descent iterations ~", k)

x0 = np.array([1.0, 1.0])
x_newton = x0 - np.linalg.solve(P, P @ x0)
print("Newton after one step:", x_newton)
```

**Output**

Expected values are approximate:

```text
x* = [20. 60.]  profit = 1800.0
marginals (min-form sensitivities): [-10. -10.  -0.]
dispatch = [62.5 37.5]  cost ~ 315.6  marginal cost = 4.5
start [2.0, 0.5] -> [1. 1.]  f = 2.0
start [-2.0, -0.5] -> [-1. -1.]  f = 2.0
gradient descent iterations ~ 177
Newton after one step: [0. 0.]
```

The marginal signs are negative because the model is written as a minimization of the negated profit. In that convention, a marginal of $-10$ means one more unit of the resource lowers the minimized objective by 10, which corresponds to a profit gain of 10.

### Common Pitfalls

- **Assuming convexity without checking.** Nonconvex problems can have many local minima, and a solver's answer may be only local.
- **Trusting local solutions from a single start** for nonconvex NLPs. Use multiple starts or global methods where the decision is critical.
- **Poor scaling** of variables and constraints, causing slow convergence or spurious "infeasible" reports.
- **Interpreting solver termination as global proof** in the nonconvex case, or ignoring the reported tolerance and optimality gap.
- **Oversized big-M constants** in mixed-integer models, weakening relaxations and slowing branch and bound.
- **Inexact or wrong derivatives** (including noisy finite differences of simulation output), which stall or mislead gradient-based solvers.
- **Hessian not positive definite in Newton steps,** producing non-descent directions, so safeguards (regularization, trust region) are needed.
- **Using shadow prices beyond their validity range.** Multipliers give local sensitivity only while the active constraint set stays unchanged.
- **Ignoring infeasibility handling in real-time loops.** An MPC problem can become infeasible after a disturbance, so soft constraints with penalty slacks and a fallback policy are standard practice.
- **Treating optimal as robust.** A solution optimal for nominal parameters can violate constraints when parameters drift, so include margins or robust formulations.
- **Overfitting through unregularized estimation** with ill-conditioned data.
- **Mixing units** in the objective (for example energy and cost terms), which silently biases the trade-off.

**Key Points**

- A mathematical program consists of variables, an objective, and constraints. Feasible, infeasible, unbounded, and optimal outcomes must all be anticipated.
- Convex problems have no spurious local minima, and KKT conditions are necessary and sufficient under Slater's condition.
- LPs have optimal solutions at vertices. Simplex and interior-point methods solve them, and dual variables give shadow prices.
- QPs underlie MPC, dispatch, and regularized regression, and SOCP and SDP extend convex modeling to norm and matrix constraints (including LMI-based control certificates).
- Lagrangian duality gives bounds on the optimal value, and KKT conditions characterize optimality with complementary slackness.
- For nonlinear programs, gradient descent converges linearly at a rate set by the condition number, Newton converges quadratically near solutions, and quasi-Newton methods offer a practical compromise. Constrained NLP uses SQP, interior-point, and augmented Lagrangian methods.
- Nonconvex problems can have several local solutions, and only global methods (with branch and bound) certify global optimality.
- Integer decisions turn problems into MIPs solved by branch and bound, with big-M formulations linking binary switches to continuous variables.
- Real-time CPS use requires warm starts, iteration limits, feasibility fallbacks, and attention to scaling and tolerances.

**Conclusion**

Optimization provides the decision-making layer of CPS. It formalizes what "best" means through an objective and constraints, and gives a hierarchy of problem classes with matching algorithms and guarantees. Recognizing whether a formulation is linear, convex, nonconvex, or mixed-integer determines which solvers to trust, what certificates to expect, and how much computation to budget. Dual variables and KKT conditions turn the result into actionable sensitivity information such as marginal costs and resource values.

**Related Topics**

- Model predictive control: stability, recursive feasibility, terminal sets, and soft constraints
- Optimal control theory (Pontryagin's principle, dynamic programming, Hamilton-Jacobi-Bellman)
- Direct collocation and multiple shooting for trajectory optimization
- Convex relaxations and semidefinite programming for control synthesis
- Robust and stochastic optimization, chance-constrained programming
- Stochastic gradient methods and large-scale first-order optimization
- Distributed optimization (ADMM, dual decomposition) for networked CPS
- Global and derivative-free optimization, Bayesian optimization
- Scheduling and combinatorial optimization (job-shop, vehicle routing, unit commitment)
- Automatic differentiation for gradient computation in simulators and digital twins
- Multi-objective optimization and Pareto frontiers
- Embedded and real-time solver design, code generation, and certification