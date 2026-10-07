## Convex and Nonconvex Optimization Theory


### Formalizing the Optimization Problem

A general optimization problem seeks:

$$\min_{x \in \mathbb{R}^n} f(x) \quad \text{subject to} \quad g_i(x) \leq 0,\ h_j(x) = 0$$

where $f$ is the objective, $g_i$ are inequality constraints, and $h_j$ are equality constraints. The set of $x$ satisfying all constraints is the **feasible set**.

**Key Points**

- A point $x^*$ is a **global minimum** if $f(x^*) \leq f(x)$ for all feasible $x$; it is a **local minimum** if this holds only in some neighborhood of $x^*$.
- Optimization problems arising in robotics and AI include neural network training (minimizing loss over weights), trajectory optimization (minimizing time/energy subject to dynamics and collision constraints), and pose estimation (minimizing reprojection error).

### Convex Sets and Convex Functions

**Key Points**

- A set $C$ is **convex** if for any $x, y \in C$ and $t \in [0,1]$, the point $tx + (1-t)y \in C$ — geometrically, the line segment between any two points in the set stays inside it.
- A function $f$ is **convex** if its domain is convex and for all $x, y$ in the domain, $t \in [0,1]$:

$$f(tx + (1-t)y) \leq t f(x) + (1-t)f(y)$$

- Equivalently, for differentiable $f$: $f$ is convex iff its Hessian $\nabla^2 f(x)$ is positive semi-definite everywhere in the domain.
- $f$ is **strictly convex** if the inequality is strict for $x \neq y$, guaranteeing at most one global minimum; $f$ is **strongly convex** if $\nabla^2 f(x) \succeq mI$ for some $m>0$, which additionally guarantees a quantifiable convergence rate for gradient-based methods.
- A function is **concave** if $-f$ is convex; maximizing a concave function is equivalent to minimizing a convex one.

**Example**

$f(x) = x^2$ is convex ($f''(x) = 2 > 0$ everywhere). $f(x) = x^4 - 3x^2$ is non-convex (it has two local minima and a local maximum, verifiable via $f''(x) = 12x^2 - 6$, which changes sign).

### The Central Property: Local = Global for Convex Problems

**Key Points**

- For a convex optimization problem (convex objective over a convex feasible set), **any local minimum is guaranteed to be a global minimum**. This is the single most important practical property of convexity: local optimization algorithms (like gradient descent) are guaranteed to find the globally optimal solution.
- This guarantee does not extend to non-convex problems, where gradient-based methods can become trapped in local minima, saddle points, or plateaus that are not globally optimal.
- Convex problems with strict convexity additionally guarantee the global minimum is **unique**.

### Common Convex Optimization Problem Classes

**Key Points**

- **Linear Programming (LP)**: linear objective, linear constraints — solvable in polynomial time (e.g., via interior-point methods), used in resource allocation and some robot task-scheduling formulations.
- **Quadratic Programming (QP)**: quadratic objective with a positive semi-definite Hessian, linear constraints — the core problem class in Model Predictive Control (MPC) for robot trajectory tracking, and in the dual formulation of Support Vector Machines.
- **Convex Quadratically Constrained Quadratic Programs (QCQP)** and **Second-Order Cone Programs (SOCP)**: extend QP to quadratic/norm-based constraints, used in robust control and certain robotic grasp-planning formulations.
- **Semidefinite Programming (SDP)**: optimizes over positive semi-definite matrix variables, applied in some SLAM back-end certification methods and control-theoretic stability analysis (Lyapunov function search).

### Lagrangian Duality and KKT Conditions

For a constrained problem, the **Lagrangian** is:

$$\mathcal{L}(x,\lambda,\nu) = f(x) + \sum_i \lambda_i g_i(x) + \sum_j \nu_j h_j(x)$$

**Key Points**

- The **Karush-Kuhn-Tucker (KKT) conditions** are necessary conditions for optimality in constrained problems: stationarity ($\nabla_x \mathcal{L} = 0$), primal feasibility, dual feasibility ($\lambda_i \geq 0$), and **complementary slackness** ($\lambda_i g_i(x^*) = 0$). For convex problems satisfying constraint qualifications, KKT conditions are also sufficient for global optimality.
- **Duality**: every constrained problem (the "primal") has an associated **dual problem**; the dual's optimal value is a lower bound on the primal's optimal value (**weak duality**), and equals it under convexity plus regularity conditions (**strong duality**) — a property exploited in SVM training and certain robust control formulations.
- Complementary slackness has an intuitive robotics interpretation: at the optimum, a constraint is either exactly active (e.g., a joint at its limit) with a nonzero multiplier, or inactive (strictly satisfied) with a zero multiplier.

### Nonconvex Optimization

Most practical AI and robotics problems are non-convex: neural network loss landscapes, nonlinear least-squares in bundle adjustment/SLAM, and nonlinear robot dynamics in trajectory optimization.

**Key Points**

- Nonconvex landscapes may contain multiple local minima, saddle points, and flat plateaus; gradient-based methods offer no global optimality guarantee and can converge to a poor local minimum depending on initialization.
- **Saddle points** (where the gradient is zero but the Hessian is indefinite) are now understood to be a more significant obstacle than poor local minima in high-dimensional neural network training — [Inference] this follows from theoretical and empirical work suggesting that in high dimensions, critical points with all-positive-eigenvalue Hessians (true local minima) become exponentially rarer relative to saddle points as dimensionality increases.
- **Initialization strategy** materially affects which local solution is reached in nonconvex problems (e.g., careful weight initialization schemes in deep learning, or good initial guesses in nonlinear SLAM optimization via odometry).
- **Convex relaxation** is a common practical strategy: approximate a hard non-convex problem with a related convex one (e.g., relaxing a combinatorial 0/1 constraint to a continuous $[0,1]$ interval, or using nuclear-norm relaxation of rank constraints) to obtain a tractable, globally solvable approximation.

### Local Nonconvex Optimization Algorithms

**Key Points**

- **Gradient descent and variants** (SGD, momentum, Adam) remain the standard tools for nonconvex neural network training, relying on the empirical observation that many reasonably good local minima exist and are often reachable in high-dimensional over-parameterized networks.
- **Gauss-Newton and Levenberg-Marquardt algorithms** are standard for nonlinear least-squares problems (the dominant structure in bundle adjustment and pose-graph SLAM back-ends), exploiting the specific sum-of-squares structure to approximate the Hessian without computing full second derivatives.
- **Simulated annealing, genetic algorithms, and other metaheuristics** provide non-gradient-based global search strategies for highly non-convex, non-differentiable, or combinatorial problems, at the cost of weaker convergence guarantees and typically higher computational expense.
- **Trust-region methods** constrain each optimization step to a region where a local quadratic model of the objective is trusted to be accurate, adaptively resizing the region based on how well the model's predicted improvement matches the actual improvement — used in robust nonlinear optimization for robotics.

### Convexity in Machine Learning Model Design

**Key Points**

- Linear/logistic regression and (kernelized) SVMs have convex training objectives, guaranteeing globally optimal parameter fitting given the chosen features.
- Standard deep neural network training objectives are non-convex due to the composition of nonlinear activation functions across layers, meaning training reaches "a good local solution" rather than a certifiably global one — in practice, over-parameterization and techniques like batch normalization and skip connections have been empirically observed to make the loss landscape easier to navigate. [Unverified] The precise theoretical mechanism connecting over-parameterization to landscape tractability remains an active area of research rather than a fully settled result.
- Convex surrogate losses (e.g., hinge loss, logistic loss) are often used in place of non-convex 0/1 classification loss precisely to obtain a tractable convex training problem while approximately optimizing the true target metric.

### Diagram: Convex vs. Nonconvex Landscape (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 300">
<text x="250" y="25" text-anchor="middle" font-size="16" font-weight="bold" fill="#222">Convex vs. Nonconvex Landscape (svg_diagram)</text>
<text x="130" y="55" text-anchor="middle" font-size="13" fill="#2166ac">Convex</text>
<line x1="40" y1="240" x2="240" y2="240" stroke="#999" stroke-width="1" />
<path d="M 40 220 Q 130 260 240 220" fill="none" stroke="#2166ac" stroke-width="2.5" />
<circle cx="130" cy="248" r="4" fill="#2166ac" />
<text x="130" y="270" text-anchor="middle" font-size="11" fill="#2166ac">unique global min</text>
<text x="370" y="55" text-anchor="middle" font-size="13" fill="#b2182b">Nonconvex</text>
<line x1="260" y1="240" x2="460" y2="240" stroke="#999" stroke-width="1" />
<path d="M 260 200 Q 300 250 330 210 Q 360 170 390 230 Q 420 260 460 200" fill="none" stroke="#b2182b" stroke-width="2.5" />
<circle cx="300" cy="243" r="4" fill="#b2182b" />
<text x="300" y="262" text-anchor="middle" font-size="10" fill="#b2182b">local min</text>
<circle cx="390" cy="238" r="4" fill="#2b8a3e" />
<text x="390" y="257" text-anchor="middle" font-size="10" fill="#2b8a3e">global min</text>
<circle cx="345" cy="192" r="4" fill="#666" />
<text x="345" y="180" text-anchor="middle" font-size="10" fill="#666">saddle</text>
</svg>

### Diagram: Optimization Problem Taxonomy

```mermaid
flowchart TD
    A["Optimization problem"] --> B{"Objective and feasible set convex?"}
    B -->|Yes| C["Convex optimization"]
    B -->|No| D["Nonconvex optimization"]
    C --> E["LP / QP / SOCP / SDP"]
    C --> F["Local minimum = global minimum guaranteed"]
    D --> G["Neural network training, SLAM bundle adjustment"]
    D --> H["Local minima, saddle points, no global guarantee"]
    H --> I["Mitigations: good initialization, convex relaxation, trust-region methods"]
```

### Computational Considerations

- Verifying convexity of a custom objective (checking Hessian PSD-ness, or composing known convexity-preserving operations such as sums, pointwise maxima, and affine compositions) should precede assuming global optimality guarantees hold for a given formulation.
- Off-the-shelf convex solvers (e.g., interior-point-based solvers for LP/QP/SDP) are numerically robust and provide certificates of optimality; nonconvex neural network training instead relies on empirical validation (held-out performance) rather than optimization-theoretic optimality certificates.
- Behavior of nonconvex solvers is sensitive to initialization, step-size schedule, and problem conditioning; reported convergence in one setting does not guarantee similar behavior on a differently structured or scaled problem instance.

**Related Topics**

- Lagrangian duality and semidefinite programming relaxations
- Gauss-Newton and Levenberg-Marquardt methods for nonlinear least squares (bundle adjustment, SLAM)
- Model Predictive Control as a real-time constrained QP
- Loss landscape geometry and saddle-point escape in deep learning
- Convex relaxations for combinatorial and rank-constrained problems
- Trust-region and line-search methods
- Stochastic optimization and non-convex convergence guarantees
- Support Vector Machines and convex surrogate losses