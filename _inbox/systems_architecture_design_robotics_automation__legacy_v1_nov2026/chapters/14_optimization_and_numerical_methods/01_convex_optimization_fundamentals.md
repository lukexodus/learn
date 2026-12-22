## Convex Optimization Fundamentals


### Overview

Convex optimization is the class of optimization problems in which a convex objective is minimized over a convex feasible set. Its defining property is that **every local minimum is a global minimum**, and mature algorithms solve such problems reliably and, for many classes, with polynomial-time guarantees. Convexity is what makes optimization dependable enough to embed in a real-time control loop.

In robotics and automation, convex programs appear in:

- **Model predictive control (MPC):** a quadratic program (QP) solved at every control cycle.
- **Differential inverse kinematics and whole-body control:** QPs with joint-limit and torque constraints.
- **Grasp and contact force optimization:** second-order cone programs (SOCPs) from friction cones.
- **Estimation and calibration:** least squares, robust (Huber) loss, sparse regression.
- **Stability certificates and controller synthesis:** semidefinite programs (SDPs) built from linear matrix inequalities (LMIs).
- **Resource allocation and scheduling:** linear programs (LPs) with shadow prices.
- **Safety filters:** control barrier function QPs.

**Key Points**

- Recognizing a problem as convex (or reformulating it to be convex) is the central skill; modeling frameworks then check convexity automatically.
- Local optimality implies global optimality, and duality provides a computable optimality certificate.
- Problem classes form a hierarchy (LP ⊂ QP ⊂ SOCP ⊂ SDP), and the specialized solver for the smallest class that fits is usually the fastest.
- First-order methods scale to huge problems at moderate accuracy; Newton-type and interior-point methods reach high accuracy in few iterations at higher cost per iteration.
- Real-time use requires attention to warm starts, iteration limits, solver status, and fallback behavior.

---

### Convex Sets

A set $C\subseteq\mathbb{R}^n$ is **convex** if the segment between any two of its points lies in the set:

$$x_1,x_2\in C,\ \theta\in[0,1]\ \Longrightarrow\ \theta x_1+(1-\theta)x_2\in C$$

| Set | Definition | Robotics example |
| --- | --- | --- |
| Hyperplane / halfspace | $\{x: a^\top x=b\}$ / $\{x: a^\top x\le b\}$ | A single linear constraint on velocity |
| Polyhedron | $\{x: Ax\le b,\ Cx=d\}$ | Joint limits, box constraints, linearized obstacle avoidance |
| Euclidean ball | $\{x:\|x-x_c\|_2\le r\}$ | Reachability sphere, trust region |
| Ellipsoid | $\{x:(x-x_c)^\top P^{-1}(x-x_c)\le1\},\ P\succ0$ | Uncertainty region of an estimate |
| Second-order (Lorentz) cone | $\{(x,t):\|x\|_2\le t\}$ | Friction cone in 3D contact |
| Positive semidefinite cone | $\mathbb{S}^n_+=\{X=X^\top: X\succeq0\}$ | Covariance and Lyapunov matrices |
| Convex hull | All convex combinations of a point set | Support polygon, grasp wrench space |

**Operations that preserve convexity:** intersection (arbitrarily many sets), affine image and preimage, Minkowski sum, Cartesian product, and perspective mapping. Intersection is the reason a list of constraints stays convex when each one is.

**Separating hyperplane theorem:** two disjoint convex sets can be separated by a hyperplane. This underlies duality and infeasibility certificates.

---

### Convex Functions

A function $f:\mathbb{R}^n\to\mathbb{R}$ with convex domain is **convex** if:

$$f(\theta x+(1-\theta)y)\le\theta f(x)+(1-\theta)f(y),\quad \theta\in[0,1]$$

Geometrically, every chord lies on or above the graph. For a differentiable $f$ the following equivalent tests hold:

- **First-order condition:** $f(y)\ge f(x)+\nabla f(x)^\top(y-x)$ for all $x,y$. The tangent plane is a global underestimator, so $\nabla f(x)=0$ implies global minimality.
- **Second-order condition:** $\nabla^2 f(x)\succeq0$ for all $x$ in the domain.
- **Epigraph:** $f$ is convex if and only if $\operatorname{epi}f=\{(x,t): f(x)\le t\}$ is a convex set. This is how convex objectives are converted to linear objectives.

**Jensen's inequality:** for convex $f$, $f(\mathbb{E}[X])\le\mathbb{E}[f(X)]$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" role="img" aria-label="Convex function with chord above the graph and tangent below the graph, and a convex set versus a nonconvex set">
<text x="380" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Convex Functions and Sets (svg_diagram)</text>
<text x="195" y="50" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Convex function</text>
<line x1="30" y1="280" x2="360" y2="280" stroke="currentColor" stroke-width="1.5" />
<polyline fill="none" stroke="currentColor" stroke-width="2.5" points="30.0,70.0 38.3,87.6 46.5,104.2 54.8,120.0 63.0,134.8 71.2,148.8 79.5,161.8 87.8,174.0 96.0,185.2 104.2,195.5 112.5,205.0 120.8,213.6 129.0,221.2 137.2,227.9 145.5,233.8 153.8,238.8 162.0,242.8 170.3,246.0 178.5,248.2 186.8,249.6 195.0,250.0 203.2,249.6 211.5,248.2 219.8,245.9 228.0,242.8 236.2,238.8 244.5,233.8 252.8,227.9 261.0,221.2 269.2,213.5 277.5,205.0 285.8,195.5 294.0,185.2 302.2,173.9 310.5,161.8 318.8,148.8 327.0,134.8 335.2,119.9 343.5,104.2 351.8,87.5 360.0,70.0" />
<line x1="71.2" y1="148.8" x2="277.5" y2="205.0" stroke="#d9534f" stroke-width="2" stroke-dasharray="6 4" />
<circle cx="71.2" cy="148.8" r="4" fill="#d9534f" />
<circle cx="277.5" cy="205.0" r="4" fill="#d9534f" />
<text x="190" y="166" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#d9534f">chord lies above graph</text>
<line x1="178.5" y1="264.4" x2="351.8" y2="188.8" stroke="#1f77b4" stroke-width="2" />
<circle cx="228.0" cy="242.8" r="4" fill="#1f77b4" />
<text x="300" y="262" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1f77b4">tangent at x</text>
<text x="30" y="302" font-family="sans-serif" font-size="11" fill="currentColor">Chord: f(tx+(1-t)y) &lt;= t f(x) + (1-t) f(y)</text>
<text x="30" y="318" font-family="sans-serif" font-size="11" fill="currentColor">Tangent: f(y) &gt;= f(x) + grad f(x)^T (y - x)</text>
<text x="565" y="50" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Convex vs nonconvex set</text>
<ellipse cx="565" cy="112" rx="95" ry="42" fill="#1f77b4" fill-opacity="0.25" stroke="currentColor" stroke-width="2" />
<line x1="500" y1="122" x2="630" y2="98" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5 3" />
<circle cx="500" cy="122" r="3.5" fill="currentColor" />
<circle cx="630" cy="98" r="3.5" fill="currentColor" />
<text x="565" y="176" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Convex: every segment stays inside</text>
<polygon points="480,215 520,215 520,255 650,255 650,285 480,285" fill="#d9534f" fill-opacity="0.25" stroke="currentColor" stroke-width="2" />
<line x1="498" y1="222" x2="630" y2="272" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5 3" />
<circle cx="498" cy="222" r="3.5" fill="currentColor" />
<circle cx="630" cy="272" r="3.5" fill="currentColor" />
<text x="565" y="306" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Nonconvex: segment leaves the set</text>
</svg>

#### Standard Convex Functions

| Function | Domain / condition |
| --- | --- |
| Affine $a^\top x+b$ | All $x$ (both convex and concave) |
| Quadratic $\tfrac12x^\top Px+q^\top x$ | Convex iff $P\succeq0$ |
| Norms $\|x\|_p$, $p\ge1$ | All $x$ |
| $e^{ax}$, $-\log x$, $x\log x$ | Convex on their domains |
| Log-sum-exp $\log\sum_i e^{x_i}$ | All $x$ (smooth approximation of $\max$) |
| Pointwise maximum $\max_i f_i(x)$ | Each $f_i$ convex |
| Quadratic-over-linear $x^2/y$ | $y>0$ |
| Maximum eigenvalue $\lambda_{\max}(X)$ | Symmetric $X$ |
| Huber loss | Quadratic near zero, linear in the tails |

#### Operations Preserving Convexity

- Nonnegative weighted sums: $\sum_i w_if_i$ with $w_i\ge0$.
- Composition with an affine map: $f(Ax+b)$.
- Pointwise maximum and supremum of convex functions.
- Partial minimization: $g(x)=\inf_{y\in C}f(x,y)$ for jointly convex $f$ and convex $C$.
- Scalar composition $h(g(x))$ is convex if $h$ is convex and nondecreasing with $g$ convex, or $h$ is convex and nonincreasing with $g$ concave. These composition rules are sufficient but not necessary, which matters for modeling software (below).

#### Smoothness and Strong Convexity

For twice-differentiable $f$:

- **$\mu$-strong convexity:** $\nabla^2f\succeq\mu I$, so $f$ curves up at least as much as a quadratic.
- **$L$-smoothness:** $\nabla^2f\preceq LI$, meaning the gradient is $L$-Lipschitz.
- **Condition number:** $\kappa=L/\mu$. Large $\kappa$ means a long, narrow valley that slows first-order methods.

---

### Convex Optimization Problems

#### Standard Form

$$\begin{aligned}\text{minimize}\quad & f_0(x)\\ \text{subject to}\quad & f_i(x)\le0,\quad i=1,\dots,m\\ & a_j^\top x=b_j,\quad j=1,\dots,p\end{aligned}$$

with $f_0,\dots,f_m$ convex and equality constraints **affine**. Maximizing a concave function is equivalent to minimizing its negative.

#### Fundamental Properties

- **Local equals global:** if $x$ is a local minimizer and some feasible $y$ had a lower objective, points on the segment from $x$ to $y$ arbitrarily close to $x$ would also have lower objective, contradicting local optimality.
- **Optimality condition:** for differentiable $f_0$, a feasible $x^\star$ is optimal if and only if $\nabla f_0(x^\star)^\top(y-x^\star)\ge0$ for all feasible $y$. Without constraints this reduces to $\nabla f_0(x^\star)=0$.
- The optimal set is convex; it is a single point if $f_0$ is strictly convex.

#### Equivalent Reformulations

- **Epigraph form:** minimize $t$ subject to $f_0(x)\le t$ and the original constraints. This makes the objective linear.
- **Slack variables:** replace $f_i(x)\le0$ by $f_i(x)+s_i=0,\ s_i\ge0$ (useful for algorithm derivations).
- **Eliminating equalities:** write $x=x_0+Fz$ with $F$ a basis of the null space of $A$.
- **Change of variables:** for example, a geometric program becomes convex under $y=\ln x$.

---

### Standard Problem Classes

| Class | Standard form | Robotics example |
| --- | --- | --- |
| Linear program (LP) | $\min c^\top x$ s.t. $Gx\le h,\ Ax=b$ | Task allocation, control allocation, $\ell_1$/$\ell_\infty$ fitting |
| Quadratic program (QP) | $\min \tfrac12x^\top Px+q^\top x$ s.t. $Gx\le h,\ Ax=b$, $P\succeq0$ | MPC, differential IK, whole-body control, trajectory smoothing |
| Second-order cone program (SOCP) | $\min f^\top x$ s.t. $\|A_ix+b_i\|_2\le c_i^\top x+d_i$ | Friction cones, robust and chance constraints, minimum-norm force distribution |
| Semidefinite program (SDP) | $\min \operatorname{tr}(CX)$ s.t. $\operatorname{tr}(A_iX)=b_i,\ X\succeq0$ (or LMI form) | Lyapunov stability, controller synthesis, SDP relaxations |
| Geometric program (GP) | Posynomial objective and constraints (convex after log transform) | Design sizing with power-law models |

Each class contains the ones above it in the list: LP ⊂ QP ⊂ SOCP ⊂ SDP. Choose the smallest class that models the problem, since specialized solvers exploit structure.

#### Useful Reformulations

- **$\ell_1$ minimization as an LP:** $\min\|x\|_1$ becomes $\min\sum_it_i$ subject to $-t\le x\le t$.
- **Chebyshev ($\ell_\infty$) fitting as an LP:** $\min\|Ax-b\|_\infty$ becomes $\min t$ subject to $-t\mathbf{1}\le Ax-b\le t\mathbf{1}$.
- **Robust linear constraint with ellipsoidal uncertainty:** requiring $a^\top x\le b$ for all $a\in\{\bar a+Pu:\|u\|_2\le1\}$ is equivalent to the SOC constraint $\bar a^\top x+\|P^\top x\|_2\le b$.
- **Gaussian chance constraint:** for $a\sim\mathcal N(\bar a,\Sigma)$ and $\eta\ge0.5$, $\mathbb{P}(a^\top x\le b)\ge\eta$ is equivalent to $\bar a^\top x+\Phi^{-1}(\eta)\|\Sigma^{1/2}x\|_2\le b$.
- **Lyapunov LMI:** the matrix inequality $A^\top P+PA\prec0,\ P\succ0$ is linear in $P$, hence an SDP feasibility problem.

---

### Duality and Optimality Conditions

#### Lagrangian and Dual Problem

For the standard form, the **Lagrangian** is:

$$L(x,\lambda,\nu)=f_0(x)+\sum_{i=1}^m\lambda_if_i(x)+\sum_{j=1}^p\nu_j(a_j^\top x-b_j),\quad \lambda\ge0$$

The **dual function** $g(\lambda,\nu)=\inf_xL(x,\lambda,\nu)$ is always concave, and the **dual problem** is $\max_{\lambda\ge0,\nu}g(\lambda,\nu)$.

- **Weak duality:** $d^\star\le p^\star$ always (for any problem, convex or not). The difference $p^\star-d^\star$ is the duality gap.
- **Strong duality:** $d^\star=p^\star$ for convex problems under a constraint qualification. **Slater's condition**: there exists a strictly feasible point ($f_i(x)<0$ for nonaffine inequalities; affine inequalities only need to be satisfied).

Any dual-feasible pair gives a lower bound on $p^\star$, so the gap between a primal-feasible $x$ and a dual-feasible $(\lambda,\nu)$ is a certified bound on suboptimality. This is the standard stopping criterion in solvers.

#### KKT Conditions

For differentiable problems, $x^\star,\lambda^\star,\nu^\star$ satisfy the Karush–Kuhn–Tucker conditions:

1. Primal feasibility: $f_i(x^\star)\le0$, $a_j^\top x^\star=b_j$.
2. Dual feasibility: $\lambda^\star\ge0$.
3. Complementary slackness: $\lambda_i^\star f_i(x^\star)=0$.
4. Stationarity: $\nabla f_0(x^\star)+\sum_i\lambda_i^\star\nabla f_i(x^\star)+\sum_j\nu_j^\star a_j=0$.

For convex problems, KKT points are globally optimal (sufficiency); under Slater's condition they are also necessary.

#### Sensitivity and Shadow Prices

If constraint $i$ is relaxed to $f_i(x)\le u_i$, then $\partial p^\star/\partial u_i=-\lambda_i^\star$ where the optimal value is differentiable. A large multiplier flags a constraint that is expensive: an active torque limit with a large multiplier indicates the design would benefit from a stronger actuator.

#### Two Dual Pairs

**LP.** The primal $\max c^\top x$ s.t. $Ax\le b,\ x\ge0$ has dual $\min b^\top y$ s.t. $A^\top y\ge c,\ y\ge0$, where $y$ are shadow prices of the resource limits.

**Strictly convex QP.** For $\min\tfrac12x^\top Px+q^\top x$ s.t. $Ax\le b$ with $P\succ0$, minimizing the Lagrangian gives $x=-P^{-1}(q+A^\top\lambda)$ and the dual:

$$\max_{\lambda\ge0}\ -\tfrac12(q+A^\top\lambda)^\top P^{-1}(q+A^\top\lambda)-b^\top\lambda$$

#### Infeasibility Certificates

If a problem is infeasible, strong alternative results (Farkas-type lemmas) guarantee a dual vector proving it. Good solvers return such certificates, and the solver status ("infeasible", "unbounded") should be checked rather than assumed optimal.

---

### Algorithms

#### First-Order Methods

**Gradient descent:** $x_{k+1}=x_k-\alpha\nabla f(x_k)$ with $\alpha=1/L$.

- $L$-smooth convex: $f(x_k)-f^\star\le\dfrac{L\|x_0-x^\star\|_2^2}{2k}$, i.e., $O(1/k)$.
- $\mu$-strongly convex: $f(x_k)-f^\star\le(1-\mu/L)^k\,(f(x_0)-f^\star)$, i.e., roughly $\kappa\ln(1/\epsilon)$ iterations.

**Nesterov acceleration:** with $\alpha=1/L$,

$$x_{k+1}=y_k-\tfrac1L\nabla f(y_k),\qquad y_{k+1}=x_{k+1}+\beta\,(x_{k+1}-x_k)$$

For strongly convex problems the constant momentum $\beta=\frac{\sqrt\kappa-1}{\sqrt\kappa+1}$ gives roughly $\sqrt\kappa\ln(1/\epsilon)$ iterations. For general smooth convex problems a varying momentum schedule gives $O(1/k^2)$, which is optimal among first-order methods.

**Projected gradient:** $x_{k+1}=\Pi_C\big(x_k-\alpha\nabla f(x_k)\big)$ where $\Pi_C$ is the Euclidean projection. It is practical when projection is cheap (box: clip; ball: rescale; simplex: sorting-based).

**Proximal gradient (composite $f+g$):** with $f$ smooth and $g$ convex but possibly nonsmooth,

$$x_{k+1}=\operatorname{prox}_{\alpha g}\big(x_k-\alpha\nabla f(x_k)\big),\qquad \operatorname{prox}_{\alpha g}(v)=\arg\min_z\ g(z)+\tfrac1{2\alpha}\|z-v\|_2^2$$

For $g=\lambda\|x\|_1$ the prox is soft thresholding, $S_\tau(v)=\operatorname{sign}(v)\max(|v|-\tau,0)$ with $\tau=\alpha\lambda$. The plain scheme (ISTA) converges as $O(1/k)$, and the accelerated version (FISTA) as $O(1/k^2)$.

**Subgradient method:** $x_{k+1}=x_k-\alpha_kg_k$ with $g_k\in\partial f(x_k)$. It handles nonsmooth objectives but converges slowly, typically $O(1/\sqrt k)$ in objective value.

#### Newton's Method

$$\Delta x=-\nabla^2f(x)^{-1}\nabla f(x),\qquad \lambda(x)^2=\nabla f(x)^\top\nabla^2f(x)^{-1}\nabla f(x)$$

With backtracking line search, Newton's method has a damped phase followed by **quadratic convergence** near the solution. For self-concordant functions the total iteration count has a bound that does not depend on unknown problem constants. Each iteration costs a linear solve, $O(n^3)$ for dense problems, which is why structure (sparsity, banded matrices in MPC) matters.

For equality constraints $Ax=b$, solve the KKT system:

$$\begin{bmatrix}\nabla^2f&A^\top\\A&0\end{bmatrix}\begin{bmatrix}\Delta x\\w\end{bmatrix}=\begin{bmatrix}-\nabla f\\0\end{bmatrix}$$

#### Interior-Point (Barrier) Methods

Replace inequality constraints with a logarithmic barrier and solve a sequence of equality-constrained problems:

$$\min\ t\,f_0(x)+\phi(x),\qquad \phi(x)=-\sum_{i=1}^m\log(-f_i(x)),\quad Ax=b$$

- The minimizers $x^\star(t)$ form the **central path**. Each is $m/t$-suboptimal: $f_0(x^\star(t))-p^\star\le m/t$.
- **Path following:** center with Newton's method, increase $t\leftarrow\mu t$ (commonly $\mu\approx10$), repeat until $m/t<\epsilon$.
- For self-concordant barriers the theoretical Newton-step count grows as $O(\sqrt m\,\log(1/\epsilon))$. In practice, well-implemented interior-point solvers typically take tens of iterations regardless of size; this is an empirical observation and varies by problem and solver.
- Most production solvers use **primal–dual** interior-point methods, which follow the central path more aggressively.

#### ADMM and Operator Splitting

For $\min f(x)+g(z)$ subject to $x=z$, the scaled ADMM iteration with penalty $\rho>0$ is:

$$\begin{aligned}x^{k+1}&=\arg\min_x\ f(x)+\tfrac\rho2\|x-z^k+u^k\|_2^2\\ z^{k+1}&=\arg\min_z\ g(z)+\tfrac\rho2\|x^{k+1}-z+u^k\|_2^2\\ u^{k+1}&=u^k+x^{k+1}-z^{k+1}\end{aligned}$$

ADMM reaches moderate accuracy quickly with cheap iterations and factorization reuse, which suits embedded QP solvers. High accuracy can take many iterations.

#### Method Comparison

| Method | Assumptions | Rate | Cost per iteration |
| --- | --- | --- | --- |
| Gradient descent | $L$-smooth convex | $O(1/k)$; linear with $\mu>0$ | One gradient |
| Accelerated gradient | $L$-smooth convex | $O(1/k^2)$; $O(\sqrt\kappa\log\frac1\epsilon)$ if strongly convex | One gradient |
| Proximal gradient / FISTA | Smooth + simple prox term | $O(1/k)$ / $O(1/k^2)$ | Gradient + prox |
| Subgradient | Convex, bounded subgradients | $O(1/\sqrt k)$ | One subgradient |
| Newton | Smooth, strongly convex, Hessian available | Quadratic locally | Linear system solve |
| Interior point | Convex with self-concordant barrier | High accuracy in few iterations | KKT system solve |
| ADMM | Splittable structure | Sublinear in general, fast to moderate accuracy | Subproblem solves |

#### Representative Solvers

| Solver | Type | Typical use |
| --- | --- | --- |
| OSQP | ADMM, QP | Embedded MPC, warm-started QPs |
| qpOASES | Active-set QP | Small dense MPC and QPs with few active-set changes |
| HPIPM / acados | Structured interior point for optimal control | Real-time nonlinear MPC subproblems |
| CVXGEN | Code generation for small problems | Fixed-structure embedded problems |
| ECOS / Clarabel | Interior-point conic (LP, QP, SOCP, SDP for Clarabel) | Accurate general conic problems |
| SCS | Splitting conic solver | Large problems at moderate accuracy |
| HiGHS | LP and MIP | Large sparse LPs |
| MOSEK, Gurobi | Commercial | Large conic and mixed-integer problems |

Solver capabilities and licensing change between releases; check current documentation before committing to one.

```mermaid
flowchart TD
    A["Formulate objective and constraints"] --> B{"Convex problem?"}
    B -->|"No"| C["Reformulate, relax, or use sequential convex programming"]
    C --> A
    B -->|"Yes"| D{"Which class?"}
    D -->|"Linear objective and constraints"| E["LP: HiGHS or interior point"]
    D -->|"Quadratic objective, linear constraints"| F["QP: OSQP, qpOASES, structured IP"]
    D -->|"Cone constraints on norms"| G["SOCP: Clarabel, ECOS, MOSEK"]
    D -->|"Matrix inequalities"| H["SDP: Clarabel, SCS, MOSEK"]
    E --> I{"Size and accuracy needs?"}
    F --> I
    G --> I
    H --> I
    I -->|"Small or medium, high accuracy"| J["Interior point"]
    I -->|"Large, moderate accuracy"| K["First-order or ADMM"]
    I -->|"Real time, fixed structure"| L["Code generation, warm start, iteration cap"]
```

---

### Modeling and Numerical Practice

#### Disciplined Convex Programming (DCP)

Modeling frameworks such as CVXPY apply a rule set (DCP) that certifies convexity from the expression tree: each function has a known curvature and monotonicity, and only compositions that provably preserve convexity are accepted. DCP is **sufficient, not necessary**. For instance, $\log(e^x)=x$ is affine, yet the expression `log(exp(x))` is rejected because the composition rule cannot verify it (see the worked example). Rewrite the expression in an equivalent DCP form or use a dedicated atom.

Parameterized problems that follow the **DPP** rules can be compiled once and re-solved quickly with new parameter values, which is the pattern for MPC where only the initial state changes.

#### Practical Numerical Issues

- **Scaling and conditioning:** rescale variables and constraints to comparable magnitudes; badly scaled problems slow first-order methods and degrade interior-point accuracy.
- **Tolerances:** set solver tolerances to what the application needs; tighter than the model or sensor accuracy is wasted time.
- **Warm starts:** reusing the previous solution greatly helps active-set and ADMM solvers, and less so interior-point methods.
- **Status handling:** check for optimal, infeasible, unbounded, and "optimal inaccurate" statuses rather than reading the variable values blindly.
- **Structure:** exploit sparsity and banded structure (as in MPC or trajectory optimization) via dedicated solvers.
- **Real-time deadlines:** cap iterations, define a fallback (last feasible plan, safe-stop, or feasible-by-construction controller), and test worst-case solve times on the target hardware.

#### Nonconvex Problems

Many robotics problems are nonconvex (nonlinear dynamics, collision avoidance). Convex optimization still helps as a building block:

- **Relaxation:** replace a nonconvex constraint with a convex superset (for example, an SDP relaxation) to get bounds or candidate solutions.
- **Sequential convex programming / convex–concave procedure:** repeatedly solve a convexified approximation around the current iterate, often with a trust region.
- **Convex restriction:** replace with a convex subset to obtain guaranteed-feasible (conservative) solutions.
- **Local nonlinear solvers** give no global guarantee; convex subproblems inside them (such as the QP in sequential quadratic programming) inherit convex reliability.

---

### Robotics and Automation Applications

- **Differential inverse kinematics / whole-body control:** minimize $\|J\dot q-v\|^2+\lambda\|\dot q\|^2$ subject to joint velocity and position limits (a QP). Adding torque and friction-cone constraints yields task-space and whole-body controllers.
- **Model predictive control:** a linear model with quadratic cost and linear constraints gives a QP at each sample; the initial state is the only parameter that changes.
- **Trajectory smoothing:** minimum-jerk or minimum-acceleration trajectories through waypoints are QPs.
- **Time-optimal path following:** for a fixed path with bounded torques and velocities, the problem is convex in a suitable change of variables (path speed squared and path acceleration).
- **Grasp force optimization:** contact forces subject to wrench balance and friction-cone constraints form an SOCP.
- **Control allocation:** distributing a commanded wrench across redundant actuators with limits is an LP or QP.
- **Control barrier function safety filters:** minimize $\|u-u_{nom}\|^2$ subject to a constraint that is linear in $u$ at each instant (a QP).
- **Estimation:** least squares and moving-horizon estimation (QP); robust losses like Huber remain convex, while redescending losses (Tukey, Cauchy) do not.
- **System identification:** sparse (LASSO) regression to recover a small number of dynamics terms.
- **Stability and synthesis:** Lyapunov and controller-synthesis LMIs solved as SDPs.
- **Planning in convex regions:** graphs of convex sets combine discrete route selection with convex trajectory optimization within each region.

```mermaid
flowchart LR
    S["State estimate x0"] --> P["Update problem parameters"]
    P --> W["Warm start from previous solution"]
    W --> Z["Solve convex program with iteration cap"]
    Z --> C{"Status optimal and within tolerance?"}
    C -->|"Yes"| U["Apply first control input"]
    C -->|"No"| F["Fallback: shifted previous plan or safe controller"]
    U --> M["Safety filter, e.g. barrier QP"]
    F --> M
    M --> R["Actuators and robot"]
    R --> S
```

---

### Worked Examples

All snippets share one random generator (created in Example 1) and should be run **in order in the same session**. Results depend on library versions, solver tolerances, and call order, so numbers can differ slightly elsewhere. Outputs shown were produced with NumPy 2.4.4, SciPy 1.17.1, CVXPY 1.9.3, OSQP 1.1.3, and Clarabel 0.11.1.

#### Example 1: Checking Convexity Numerically and with DCP Rules

```python
import numpy as np
import cvxpy as cp
from scipy import optimize
from scipy.linalg import solve_discrete_are

rng = np.random.default_rng(11)

# Hessian of log-sum-exp is A^T (diag(p) - p p^T) A, which is PSD
A1 = rng.normal(size=(6, 3)); b1 = rng.normal(size=6)
def lse_hess(x):
    z = A1 @ x + b1
    p = np.exp(z - z.max()); p /= p.sum()
    return A1.T @ (np.diag(p) - np.outer(p, p)) @ A1
min_eig = min(np.linalg.eigvalsh(lse_hess(3 * rng.normal(size=3))).min() for _ in range(1000))
print("LSE: smallest Hessian eigenvalue over 1000 random points = %.3e" % min_eig)
print("f(x)=x1*x2 Hessian eigenvalues:", np.linalg.eigvalsh(np.array([[0.0, 1.0], [1.0, 0.0]])))

x, y = cp.Variable(), cp.Variable()
v, w = cp.Variable(3), cp.Variable(3)
exprs = {
    "exp(x)": cp.exp(x),
    "square(x) + abs(y)": cp.square(x) + cp.abs(y),
    "sqrt(x) + log(y)": cp.sqrt(x) + cp.log(y),
    "x*y": cp.multiply(x, y),
    "norm(v) - norm(w)": cp.norm(v, 2) - cp.norm(w, 2),
    "log(exp(x))": cp.log(cp.exp(x)),
    "quad_over_lin(v, y)": cp.quad_over_lin(v, y),
}
for name, e in exprs.items():
    print("%-22s convex=%-5s concave=%-5s" % (name, e.is_convex(), e.is_concave()))
```

**Output**

```text
LSE: smallest Hessian eigenvalue over 1000 random points = 2.360e-10
f(x)=x1*x2 Hessian eigenvalues: [-1.  1.]
exp(x)                 convex=True  concave=False
square(x) + abs(y)     convex=True  concave=False
sqrt(x) + log(y)       convex=False concave=True 
x*y                    convex=False concave=False
norm(v) - norm(w)      convex=False concave=False
log(exp(x))            convex=False concave=False
quad_over_lin(v, y)    convex=True  concave=False
```

Interpretation: the log-sum-exp Hessian never has a negative eigenvalue (the tiny positive minimum is consistent with positive semidefiniteness, and sampling cannot prove convexity, though the analytic form does). The bilinear function $x_1x_2$ has a Hessian with eigenvalue $-1$, so it is nonconvex. DCP classifies `sqrt(x)+log(y)` as concave (maximizable), rejects `x*y` and a difference of norms, and, notably, rejects `log(exp(x))` even though it equals $x$: DCP is a sufficient rule set, not a complete test.

#### Example 2: Gradient Descent, Nesterov Acceleration, and Newton's Method

Least squares $\min\tfrac12\|Ax-b\|_2^2$ with a controlled condition number $\kappa$ of $A^\top A$; iterations to reduce the suboptimality by a factor $10^{-8}$.

```python
def make_ls(kappa, m=200, n=50):
    U, _ = np.linalg.qr(rng.normal(size=(m, n)))
    V, _ = np.linalg.qr(rng.normal(size=(n, n)))
    s = np.geomspace(1.0, 1.0 / np.sqrt(kappa), n)
    A = U @ np.diag(s) @ V.T
    b = A @ rng.normal(size=n) + 0.01 * rng.normal(size=m)
    return A, b

def run_methods(A, b, tol=1e-8, max_iter=200000):
    n = A.shape[1]
    H = A.T @ A
    eig = np.linalg.eigvalsh(H); L, mu = eig[-1], eig[0]
    x_star = np.linalg.solve(H, A.T @ b)
    f = lambda z: 0.5 * np.sum((A @ z - b) ** 2)
    grad = lambda z: A.T @ (A @ z - b)
    fs, f0 = f(x_star), f(np.zeros(n))
    target = tol * (f0 - fs)
    x = np.zeros(n); k_gd = 0
    while f(x) - fs > target and k_gd < max_iter:
        x = x - grad(x) / L; k_gd += 1
    q = np.sqrt(L / mu); mom = (q - 1) / (q + 1)
    x = np.zeros(n); yv = x.copy(); k_ag = 0
    while f(x) - fs > target and k_ag < max_iter:
        x_new = yv - grad(yv) / L
        yv = x_new + mom * (x_new - x); x = x_new; k_ag += 1
    x = np.zeros(n); k_nt = 0
    while f(x) - fs > target and k_nt < 50:
        x = x - np.linalg.solve(H, grad(x)); k_nt += 1
    return L / mu, k_gd, k_ag, k_nt

print("%8s %10s %12s %8s" % ("kappa", "GD iters", "Nesterov", "Newton"))
for kappa in (10, 100, 1000):
    A, b = make_ls(kappa)
    kap, k_gd, k_ag, k_nt = run_methods(A, b)
    print("%8.0f %10d %12d %8d" % (kap, k_gd, k_ag, k_nt))
```

**Output**

```text
   kappa   GD iters     Nesterov   Newton
      10         69           25        1
     100        543           71        1
    1000       3529          193        1
```

Interpretation: as $\kappa$ grows tenfold, gradient descent iterations grow by roughly 6 to 8 times (approximately linear in $\kappa$), whereas Nesterov's grow by about 2.7 to 2.8 times, close to $\sqrt{10}\approx3.2$. Newton's method solves the quadratic in one step regardless of conditioning, at the price of forming and solving a linear system.

#### Example 3: Differential Inverse Kinematics as a QP, with KKT Verification

A planar 3-link arm ($l=[0.5,0.4,0.3]$ m) at $q=[0.3,0.8,-0.5]$ rad must move its end effector at $v=[0.6,-0.3]$ m/s subject to $|\dot q_i|\le1$ rad/s. The redundant task is 2D, so a damped least-squares QP is used.

```python
l = np.array([0.5, 0.4, 0.3]); q = np.array([0.3, 0.8, -0.5])
def jac(q):
    c = np.cumsum(q); J = np.zeros((2, 3))
    for i in range(3):
        J[0, i] = -np.sum(l[i:] * np.sin(c[i:]))
        J[1, i] = np.sum(l[i:] * np.cos(c[i:]))
    return J
J = jac(q)
v_des = np.array([0.6, -0.3]); lam = 1e-2; dt = 0.1
vmax = 1.0; qmin = np.array([-2.0, -2.0, -2.0]); qmax = np.array([2.0, 0.9, 2.0])
lo = np.maximum(-vmax, (qmin - q) / dt); hi = np.minimum(vmax, (qmax - q) / dt)
qd_unc = np.linalg.solve(J.T @ J + lam * np.eye(3), J.T @ v_des)
print("J =\n", np.round(J, 4))
print("unconstrained damped LS qd =", np.round(qd_unc, 4))
print("bounds lo =", np.round(lo, 3), "hi =", np.round(hi, 3))

qd = cp.Variable(3)
c_hi = qd <= hi; c_lo = qd >= lo
prob = cp.Problem(cp.Minimize(cp.sum_squares(J @ qd - v_des) + lam * cp.sum_squares(qd)), [c_hi, c_lo])
prob.solve(solver=cp.CLARABEL)
qs = qd.value
mu_hi, mu_lo = c_hi.dual_value, c_lo.dual_value
grad = 2 * J.T @ (J @ qs - v_des) + 2 * lam * qs
print("constrained qd  =", np.round(qs, 4), " status:", prob.status)
print("tracking error  = %.4f (unconstrained: %.4f)" % (np.linalg.norm(J @ qs - v_des), np.linalg.norm(J @ qd_unc - v_des)))
print("mu_hi =", np.round(mu_hi, 4), "mu_lo =", np.round(mu_lo, 4))
print("stationarity residual = %.2e" % np.linalg.norm(grad + mu_hi - mu_lo))
print("compl. slackness = %.2e" % (np.abs(mu_hi * (hi - qs)).max() + np.abs(mu_lo * (qs - lo)).max()))
```

**Output**

```text
J =
 [[-0.6736 -0.5259 -0.1694]
 [ 0.9067  0.429   0.2476]]
unconstrained damped LS qd = [ 0.1867 -1.3005  0.1486]
bounds lo = [-1. -1. -1.] hi = [1. 1. 1.]
constrained qd  = [ 0.01 -1.    0.16]  status: optimal
tracking error  = 0.1346 (unconstrained: 0.0848)
mu_hi = [0. 0. 0.] mu_lo = [0.     0.0246 0.    ]
stationarity residual = 7.94e-14
compl. slackness = 2.10e-09
```

Interpretation: the unconstrained solution asks joint 2 to move at $-1.30$ rad/s, exceeding the limit. The QP saturates joint 2 at $-1$ rad/s and redistributes motion to joints 1 and 3, so the tracking error rises from 0.085 to 0.135 m/s. The multiplier $\mu_{lo}=0.0246$ on that bound is the only nonzero one (complementary slackness), and the stationarity residual $\nabla f+\mu_{hi}-\mu_{lo}\approx10^{-13}$ verifies the KKT conditions numerically. The position limits convert to velocity bounds $(q_{\max}-q)/\Delta t$ but are not binding here.

#### Example 4: LP Duality and Shadow Prices

A cell schedules three job types with machine-time budgets: maximize $30x_1+45x_2+25x_3$ subject to three resource constraints.

```python
c = np.array([30., 45., 25.])
A = np.array([[2., 4., 1.], [3., 1., 2.], [1., 2., 3.]])
b = np.array([100., 90., 80.])
res_p = optimize.linprog(-c, A_ub=A, b_ub=b, bounds=(0, None), method="highs")
res_d = optimize.linprog(b, A_ub=-A.T, b_ub=-c, bounds=(0, None), method="highs")
xp, yd = res_p.x, res_d.x
print("primal x =", np.round(xp, 4), "objective =", round(-res_p.fun, 4))
print("dual   y =", np.round(yd, 4), "objective =", round(res_d.fun, 4))
print("slack (b-Ax) =", np.round(b - A @ xp, 4), " reduced cost (A^T y - c) =", np.round(A.T @ yd - c, 4))
print("compl. slackness: y*(b-Ax) max = %.2e, x*(A^T y - c) max = %.2e" % (np.abs(yd * (b - A @ xp)).max(), np.abs(xp * (A.T @ yd - c)).max()))
for i in range(3):
    db = np.zeros(3); db[i] = 1.0
    r2 = optimize.linprog(-c, A_ub=A, b_ub=b + db, bounds=(0, None), method="highs")
    print("b[%d] += 1 -> objective change = %.4f (y[%d] = %.4f)" % (i, -r2.fun + res_p.fun, i, yd[i]))
```

**Output**

```text
primal x = [17.6 13.2 12. ] objective = 1422.0
dual   y = [8.8 3.  3.4] objective = 1422.0
slack (b-Ax) = [0. 0. 0.]  reduced cost (A^T y - c) = [0. 0. 0.]
compl. slackness: y*(b-Ax) max = 0.00e+00, x*(A^T y - c) max = 0.00e+00
b[0] += 1 -> objective change = 8.8000 (y[0] = 8.8000)
b[1] += 1 -> objective change = 3.0000 (y[1] = 3.0000)
b[2] += 1 -> objective change = 3.4000 (y[2] = 3.4000)
```

Interpretation: primal and dual objectives coincide at 1422 (strong duality). All three resources are fully used, so all shadow prices are positive, and one extra unit of resource 1 is worth 8.8 in objective, matching the dual value exactly. These shadow prices are valid for small perturbations that do not change the optimal basis.

#### Example 5: A Log-Barrier Interior-Point Method from Scratch

Solve $\min c^\top x$ s.t. $Ax\le b$ ($n=8$, $m=46$ including box constraints) from a strictly feasible start.

```python
m0, n = 30, 8
A0 = rng.normal(size=(m0, n)); x0 = rng.normal(size=n)
b0 = A0 @ x0 + rng.uniform(0.5, 2.0, m0)
A_full = np.vstack([A0, np.eye(n), -np.eye(n)])
b_full = np.concatenate([b0, x0 + 5.0, -x0 + 5.0])
c_lp = rng.normal(size=n)
m_all = A_full.shape[0]
ref = optimize.linprog(c_lp, A_ub=A_full, b_ub=b_full, bounds=(None, None), method="highs")

def barrier_lp(c, A, b, x0, mu=10.0, t0=1.0, eps=1e-8):
    m = A.shape[0]; x = x0.copy(); t = t0; total = 0; log = []
    while True:
        for _ in range(100):
            s = b - A @ x
            g = t * c + A.T @ (1 / s)
            H = A.T @ np.diag(1 / s ** 2) @ A
            dx = -np.linalg.solve(H, g)
            lam2 = -g @ dx                       # squared Newton decrement
            if lam2 / 2 <= 1e-10: break
            phi = lambda z: t * c @ z - np.sum(np.log(b - A @ z))
            step = 1.0
            while np.any(b - A @ (x + step * dx) <= 0): step *= 0.5
            while phi(x + step * dx) > phi(x) - 0.25 * step * lam2: step *= 0.5
            x = x + step * dx; total += 1
        log.append((t, m / t, total, c @ x))
        if m / t < eps: break
        t *= mu
    return x, log

xb, log = barrier_lp(c_lp, A_full, b_full, x0)
print("n=%d, m=%d, linprog optimum = %.8f" % (n, m_all, ref.fun))
print("%10s %12s %10s %14s" % ("t", "gap bound", "Newton", "f - f*"))
for t, gap, tot, fval in log:
    print("%10.0e %12.2e %10d %14.2e" % (t, gap, tot, fval - ref.fun))
```

**Output**

```text
n=8, m=46, linprog optimum = -15.43336598
         t    gap bound     Newton         f - f*
     1e+00     4.60e+01          7       5.99e+00
     1e+01     4.60e+00         13       8.79e-01
     1e+02     4.60e-01         20       8.04e-02
     1e+03     4.60e-02         26       8.00e-03
     1e+04     4.60e-03         32       8.00e-04
     1e+05     4.60e-04         38       8.00e-05
     1e+06     4.60e-05         44       8.00e-06
     1e+07     4.60e-06         50       8.00e-07
     1e+08     4.60e-07         56       8.00e-08
     1e+09     4.60e-08         62       8.00e-09
     1e+10     4.60e-09         70       8.00e-10
```

Interpretation: about six Newton steps are needed per barrier update, and 70 in total reach a certified gap below $10^{-8}$; accuracy improves by a factor of 10 per outer iteration at nearly constant cost per stage. The certificate $m/t$ is conservative: the actual suboptimality tracks $8.0/t$ here, which matches $n/t$ for this problem (a non-degenerate vertex solution has $n=8$ active constraints). The final objective agrees with HiGHS to about $10^{-9}$.

#### Example 6: LASSO by ISTA and FISTA

Recover a 6-sparse vector from 60 noisy measurements of a 120-dimensional signal: $\min\ \tfrac12\|Ax-b\|_2^2+\lambda\|x\|_1$.

```python
m, n, k = 60, 120, 6
A = rng.normal(size=(m, n)) / np.sqrt(m)
x_true = np.zeros(n); supp = rng.choice(n, k, replace=False)
x_true[supp] = rng.choice([-1.0, 1.0], k) * rng.uniform(1, 2, k)
b = A @ x_true + 0.01 * rng.normal(size=m)
lam = 0.02
L = np.linalg.norm(A, 2) ** 2
F = lambda z: 0.5 * np.sum((A @ z - b) ** 2) + lam * np.sum(np.abs(z))
soft = lambda z, th: np.sign(z) * np.maximum(np.abs(z) - th, 0)

xv = cp.Variable(n)
pr = cp.Problem(cp.Minimize(0.5 * cp.sum_squares(A @ xv - b) + lam * cp.norm1(xv)))
pr.solve(solver=cp.CLARABEL)
Fstar = pr.value

x = np.zeros(n); it_ista = 0
while F(x) - Fstar > 1e-6 and it_ista < 50000:
    x = soft(x - A.T @ (A @ x - b) / L, lam / L); it_ista += 1

x = np.zeros(n); yv = x.copy(); tk = 1.0; it_fista = 0
while F(x) - Fstar > 1e-6 and it_fista < 50000:
    x_new = soft(yv - A.T @ (A @ yv - b) / L, lam / L)
    t_new = (1 + np.sqrt(1 + 4 * tk ** 2)) / 2
    yv = x_new + (tk - 1) / t_new * (x_new - x); x, tk = x_new, t_new; it_fista += 1

print("F* (CLARABEL) = %.6f, L = %.3f" % (Fstar, L))
print("ISTA iterations = %d, FISTA iterations = %d" % (it_ista, it_fista))
print("true support:", sorted(supp.tolist()))
print("FISTA coefficients above 0.1:", sorted(np.flatnonzero(np.abs(x) > 0.1).tolist()))
print("FISTA nonzeros above 1e-3: %d" % np.sum(np.abs(x) > 1e-3))
print("max |x_fista - x_cvx| = %.2e, max |x_fista - x_true| = %.3f" % (np.abs(x - xv.value).max(), np.abs(x - x_true).max()))
```

**Output**

```text
F* (CLARABEL) = 0.171054, L = 5.686
ISTA iterations = 353, FISTA iterations = 98
true support: [13, 14, 17, 40, 82, 111]
FISTA coefficients above 0.1: [13, 14, 17, 40, 82, 111]
FISTA nonzeros above 1e-3: 12
max |x_fista - x_cvx| = 1.24e-03, max |x_fista - x_true| = 0.035
```

Interpretation: FISTA reaches the same accuracy in about a quarter of ISTA's iterations, consistent with $O(1/k^2)$ versus $O(1/k)$, and matches the interior-point reference to about $10^{-3}$ in the coefficients. Thresholding at 0.1 recovers the true support exactly. The 12 coefficients above $10^{-3}$ show that a first-order iterate stopped at a finite tolerance is only approximately sparse and that $\ell_1$ shrinkage biases the recovered magnitudes (maximum error 0.035); a post-hoc threshold plus a refit on the selected support is common practice.

#### Example 7: Model Predictive Control of a Double Integrator

A cart with position and velocity ($\Delta t=0.1$ s) starts at 2 m and must reach the origin with $|u|\le1$ and $|v|\le0.8$. The terminal cost is the infinite-horizon LQR cost from the discrete algebraic Riccati equation.

```python
dtm = 0.1
Ad = np.array([[1, dtm], [0, 1]]); Bd = np.array([[0.5 * dtm ** 2], [dtm]])
N = 20; Q = np.diag([10., 1.]); R = np.array([[0.1]])
P = solve_discrete_are(Ad, Bd, Q, R); P = (P + P.T) / 2
x0p = cp.Parameter(2); X = cp.Variable((2, N + 1)); U = cp.Variable((1, N))
cost = 0; cons = [X[:, 0] == x0p]
for kk in range(N):
    cost += cp.quad_form(X[:, kk], Q) + cp.quad_form(U[:, kk], R)
    cons += [X[:, kk + 1] == Ad @ X[:, kk] + Bd @ U[:, kk], cp.abs(U[:, kk]) <= 1.0, cp.abs(X[1, kk + 1]) <= 0.8]
cost += cp.quad_form(X[:, N], P)
mpc = cp.Problem(cp.Minimize(cost), cons)

xs = np.array([2.0, 0.0]); traj = [xs.copy()]; us = []; stats_ = []
for step in range(60):
    x0p.value = xs
    mpc.solve(solver=cp.OSQP, eps_abs=1e-7, eps_rel=1e-7)
    stats_.append(mpc.status)
    if step == 0: first_cost, first_u = mpc.value, U.value[0, :5].copy()
    u = float(U.value[0, 0]); us.append(u)
    xs = Ad @ xs + Bd[:, 0] * u; traj.append(xs.copy())
traj = np.array(traj); us = np.array(us)
print("solver statuses:", set(stats_))
print("first plan cost = %.3f, first 5 controls = %s" % (first_cost, np.round(first_u, 3)))
print("max |u| = %.3f, steps with |u|>=0.999: %d" % (np.abs(us).max(), np.sum(np.abs(us) >= 0.999)))
print("max |velocity| = %.3f (limit 0.8)" % np.abs(traj[:, 1]).max())
print("state at steps 0, 20, 40, 60:", [np.round(traj[i], 4).tolist() for i in (0, 20, 40, 60)])
```

**Output**

```text
solver statuses: {'optimal'}
first plan cost = 520.169, first 5 controls = [-1. -1. -1. -1. -1.]
max |u| = 1.000, steps with |u|>=0.999: 10
max |velocity| = 0.800 (limit 0.8)
state at steps 0, 20, 40, 60: [[2.0, 0.0], [0.72, -0.8], [-0.0029, 0.0003], [0.0, -0.0]]
```

Interpretation: the controller brakes hard at the start (saturated input for the first plan steps), reaches the velocity limit of 0.8 m/s by step 20, then decelerates and converges to the origin with a small overshoot (about $-0.003$ m) by step 40. Every one of the 60 solves returned an optimal status, and because only the initial state `x0p` changes, the problem is compiled once (a DPP-compliant parameterized program) and re-solved each cycle.

#### Example 8: Grasp Force Optimization as an SOCP

A 0.5 kg object is held by four point contacts (two opposing pairs, 0.04 m from the center), friction coefficient $\mu=0.5$, and center of mass offset 0.01 m in $x$. Minimize the total normal force while balancing gravity in force and torque, subject to friction cones $\|f_t\|_2\le\mu f_n$.

```python
mu_f, m_obj, g = 0.5, 0.5, 9.81
pts = np.array([[0.04, 0, 0], [-0.04, 0, 0], [0, 0.04, 0], [0, -0.04, 0]])
nrm = np.array([[-1, 0, 0], [1, 0, 0], [0, -1, 0], [0, 1, 0]], float)   # inward normals
skew = lambda p: np.array([[0, -p[2], p[1]], [p[2], 0, -p[0]], [-p[1], p[0], 0]])
w_g = np.array([0, 0, -m_obj * g]); r_com = np.array([0.01, 0, 0])
tau_g = np.cross(r_com, w_g)

Fc = cp.Variable((4, 3))
fn = [nrm[i] @ Fc[i] for i in range(4)]
cons = [cp.sum(Fc, axis=0) + w_g == 0,
        sum(skew(pts[i]) @ Fc[i] for i in range(4)) + tau_g == 0]
cons += [cp.norm(Fc[i] - fn[i] * nrm[i], 2) <= mu_f * fn[i] for i in range(4)]
gr = cp.Problem(cp.Minimize(sum(fn)), cons)
gr.solve(solver=cp.CLARABEL)
Fv = Fc.value
print("status:", gr.status, " min total normal force = %.4f N (naive bound mg/mu = %.4f N)" % (gr.value, m_obj * g / mu_f))
for i in range(4):
    fni = nrm[i] @ Fv[i]; ft = np.linalg.norm(Fv[i] - fni * nrm[i])
    print("contact %d: normal = %.4f, tangential = %.4f, cone margin = %.2e" % (i + 1, fni, ft, mu_f * fni - ft))
print("force residual = %.2e, torque residual = %.2e" % (np.linalg.norm(Fv.sum(axis=0) + w_g),
      np.linalg.norm(sum(skew(pts[i]) @ Fv[i] for i in range(4)) + tau_g)))
```

**Output**

```text
status: optimal  min total normal force = 11.2268 N (naive bound mg/mu = 9.8100 N)
contact 1: normal = 2.2073, tangential = 1.1036, cone margin = -2.46e-09
contact 2: normal = 0.2452, tangential = 0.1226, cone margin = 1.45e-08
contact 3: normal = 4.3872, tangential = 2.1936, cone margin = -3.16e-11
contact 4: normal = 4.3872, tangential = 2.1936, cone margin = -3.17e-11
force residual = 1.42e-15, torque residual = 1.46e-16
```

Interpretation: the naive estimate $mg/\mu=9.81$ N assumes all friction capacity acts vertically, but the gravity torque from the offset center of mass and the horizontal force balance require uneven, coupled contact forces, so the true minimum is 11.23 N. All four friction cones are active (margins are zero to solver precision), meaning every contact is on the verge of slipping, which leaves no safety margin in practice. Practical grasp controllers add margin by shrinking $\mu$ in the model. Contact 2, at the side opposite the offset, carries almost no load. The equilibrium residuals are at machine precision.

#### Example 9: Controller Synthesis with an LMI (SDP)

For the linearized inverted pendulum $\dot x=Ax+Bu$ with $A=\begin{bmatrix}0&1\\19.62&0\end{bmatrix}$, $B=\begin{bmatrix}0\\4\end{bmatrix}$ (open-loop unstable), find a state feedback $u=-Kx$ with guaranteed closed-loop decay rate $\alpha=2$. Substituting $Q=P^{-1}$ and $Y=KQ$ turns the design condition into a linear matrix inequality:

$$AQ+QA^\top-BY-Y^\top B^\top+2\alpha Q\preceq0,\quad Q\succeq I$$

```python
A_p = np.array([[0.0, 1.0], [19.62, 0.0]]); B_p = np.array([[0.0], [4.0]])
alpha = 2.0
Qv = cp.Variable((2, 2), symmetric=True); Yv = cp.Variable((1, 2))
lmi = A_p @ Qv + Qv @ A_p.T - B_p @ Yv - Yv.T @ B_p.T + 2 * alpha * Qv
sdp = cp.Problem(cp.Minimize(cp.trace(Qv)), [Qv >> np.eye(2), lmi << -1e-6 * np.eye(2)])
sdp.solve(solver=cp.CLARABEL)
Kg = Yv.value @ np.linalg.inv(Qv.value)
print("status:", sdp.status)
print("open-loop eigenvalues:", np.round(np.linalg.eigvals(A_p), 4))
print("K =", np.round(Kg, 4))
print("closed-loop eigenvalues:", np.round(np.linalg.eigvals(A_p - B_p @ Kg), 4))
print("max Re(eig) = %.4f (target <= %.1f)" % (np.linalg.eigvals(A_p - B_p @ Kg).real.max(), -alpha))
print("eig(Q) =", np.round(np.linalg.eigvalsh(Qv.value), 4))
```

**Output**

```text
status: optimal
open-loop eigenvalues: [ 4.4294 -4.4294]
K = [[8.6564 1.7507]]
closed-loop eigenvalues: [-3.5014+1.657j -3.5014-1.657j]
max Re(eig) = -3.5014 (target <= -2.0)
eig(Q) = [1. 17.9443]
```

Interpretation: the SDP returns a feedback gain that moves the unstable pole pair at $\pm4.43$ to $-3.50\pm1.66j$, satisfying the certified decay-rate target (real parts at most $-2$). The LMI guarantees a bound, not the exact pole locations, so the actual closed loop is faster than required. Minimizing $\operatorname{tr}Q$ with $Q\succeq I$ only picks one feasible design; in practice, add objectives or constraints on gain magnitude, control effort, or actuator saturation.

---

### Common Pitfalls

- **Assuming convexity without checking.** Nonconvex constraints (for example, an equality that is not affine, or a "greater-than" constraint on a convex function) silently break guarantees.
- **Equality constraints that are not affine.** A convex problem allows only affine equalities.
- **Reading solver output without checking status.** Infeasible, unbounded, and "inaccurate" results still return numbers.
- **Poor scaling.** Mixing meters, radians, and Newton-meters in one problem can wreck conditioning and stall first-order solvers.
- **Ignoring solver tolerances.** A first-order solution stopped at loose tolerance is only approximately feasible or sparse (see the LASSO example).
- **Strict inequalities.** Optimization uses closed constraints; a strict inequality is handled by a small margin, and strictly-feasible interior points may not exist.
- **Over-trusting shadow prices.** Multipliers are local sensitivities valid within the current active set.
- **Treating the DCP failure as proof of nonconvexity.** A rejected expression may be convex but written in a non-DCP form.
- **Real-time deadlines.** Solve times vary with the problem data; measure worst-case time on the target hardware and always define a fallback.
- **Forgetting recursive feasibility.** An MPC problem that is feasible now can become infeasible at the next step under disturbances unless terminal sets or constraint softening are designed in.
- **Soft constraints with poorly chosen penalties.** Slack variables prevent infeasibility but can let safety-critical limits be violated if the penalty is too low.

---

**Conclusion**

Convex optimization gives robotics and automation engineers a rare combination: expressive models (LP, QP, SOCP, SDP) and algorithms with dependable behavior, certifiable optimality through duality, and mature solver tooling from microsecond embedded QPs to large conic programs. The practical workflow is to recognize or create convex structure, choose the smallest problem class that captures it, verify the solution with KKT and duality diagnostics, and engineer the surrounding system (scaling, warm starts, status checks, fallbacks) for the real-time constraints of the robot.

**Related Topics**

- Nonlinear programming: SQP, augmented Lagrangian, and interior-point methods for nonconvex problems
- Sequential convex programming and trust-region methods for trajectory optimization
- Mixed-integer convex programming and branch-and-bound for discrete decisions
- Robust and stochastic optimization (distributionally robust, chance constraints)
- Semidefinite relaxations and sum-of-squares certificates
- Optimal control: LQR, Riccati equations, and direct collocation
- Real-time embedded optimization: code generation and warm-start strategies
- Stochastic and online gradient methods, and mirror descent
- Operator splitting theory and primal–dual algorithms
- Conic duality and infeasibility detection