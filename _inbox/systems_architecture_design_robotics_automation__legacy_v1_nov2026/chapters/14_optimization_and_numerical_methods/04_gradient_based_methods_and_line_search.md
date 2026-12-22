## Gradient Based Methods and Line Search


### Overview

Gradient-based methods minimize a differentiable objective $f: \mathbb{R}^n \to \mathbb{R}$ by iteratively moving along directions derived from the gradient $\nabla f$. Each iteration has the form:

$$\mathbf{x}_{k+1} = \mathbf{x}_k + \alpha_k \mathbf{p}_k$$

where $\mathbf{p}_k$ is a **search direction** and $\alpha_k > 0$ is a **step length** chosen by a **line search**. The two design decisions, direction and step length, are largely independent, which is why the field is organized around families of directions (steepest descent, conjugate gradient, Newton, quasi-Newton) paired with line-search strategies (exact, backtracking, Wolfe-based).

Applications in robotics and automation include:

- **Trajectory optimization:** minimizing smoothness, energy, and collision costs over waypoint parameters (CHOMP-style optimizers use gradient steps).
- **Numerical inverse kinematics:** descending a pose-error cost over joint angles.
- **Model predictive control:** solving the finite-horizon optimal control problem, often with quasi-Newton or gradient-projection solvers.
- **Parameter identification and learning:** fitting dynamics, perception, and policy parameters.
- **Motion and grasp planning:** minimizing potential-field or signed-distance-based costs.

**Key Points**

- A direction $\mathbf{p}_k$ is a **descent direction** if $\nabla f(\mathbf{x}_k)^\top \mathbf{p}_k < 0$.
- Line search guarantees sufficient decrease and prevents divergence from overly long steps or stalling from overly short steps.
- Convergence guarantees are for stationary points; the result is a global minimizer only for convex problems.

---

### Mathematical Foundations

#### Gradient, Hessian, and Taylor Model

For a twice-differentiable $f$, the local quadratic model is:

$$f(\mathbf{x} + \mathbf{p}) \approx f(\mathbf{x}) + \nabla f(\mathbf{x})^\top \mathbf{p} + \tfrac{1}{2}\mathbf{p}^\top \nabla^2 f(\mathbf{x})\,\mathbf{p}$$

The gradient points in the direction of steepest local increase, so $-\nabla f$ is the direction of steepest local decrease with respect to the Euclidean norm.

#### Optimality Conditions

- **First-order necessary:** $\nabla f(\mathbf{x}^*) = \mathbf{0}$.
- **Second-order necessary:** $\nabla^2 f(\mathbf{x}^*) \succeq 0$.
- **Second-order sufficient:** $\nabla f(\mathbf{x}^*) = \mathbf{0}$ and $\nabla^2 f(\mathbf{x}^*) \succ 0$.

#### Lipschitz Smoothness and Strong Convexity

$f$ is $L$-smooth if $\lVert\nabla f(\mathbf{x}) - \nabla f(\mathbf{y})\rVert \le L\lVert\mathbf{x} - \mathbf{y}\rVert$. It is $\mu$-strongly convex if $f(\mathbf{y}) \ge f(\mathbf{x}) + \nabla f(\mathbf{x})^\top(\mathbf{y}-\mathbf{x}) + \tfrac{\mu}{2}\lVert\mathbf{y}-\mathbf{x}\rVert^2$. The **condition number** $\kappa = L/\mu$ governs the convergence rate of first-order methods.

For the descent lemma, an $L$-smooth function satisfies:

$$f(\mathbf{x} + \alpha\mathbf{p}) \le f(\mathbf{x}) + \alpha\nabla f(\mathbf{x})^\top\mathbf{p} + \tfrac{L\alpha^2}{2}\lVert\mathbf{p}\rVert^2$$

so a fixed step $\alpha = 1/L$ along $-\nabla f$ guarantees decrease.

---

### Descent Directions

#### Steepest Descent (Gradient Descent)

$$\mathbf{p}_k = -\nabla f(\mathbf{x}_k)$$

- Cheap per iteration (gradient only) and always a descent direction when $\nabla f \ne \mathbf{0}$.
- For a $\mu$-strongly convex, $L$-smooth function with exact line search, the error contracts linearly:

$$f(\mathbf{x}_{k+1}) - f^* \le \left(\frac{\kappa - 1}{\kappa + 1}\right)^2 \left(f(\mathbf{x}_k) - f^*\right)$$

- On ill-conditioned problems, iterates zigzag across narrow valleys because successive exact-line-search gradients are orthogonal.

#### Preconditioned / Scaled Gradient

$$\mathbf{p}_k = -M_k^{-1}\nabla f(\mathbf{x}_k), \quad M_k \succ 0$$

The matrix $M_k$ reshapes the geometry. Choosing $M_k = \nabla^2 f(\mathbf{x}_k)$ gives Newton's method; a diagonal $M_k$ gives per-parameter scaling (the idea behind adaptive methods such as AdaGrad, RMSProp, and Adam).

#### Momentum Methods

**Heavy-ball:**

$$\mathbf{x}_{k+1} = \mathbf{x}_k - \alpha\nabla f(\mathbf{x}_k) + \beta(\mathbf{x}_k - \mathbf{x}_{k-1})$$

**Nesterov accelerated gradient (NAG):**

$$\mathbf{y}_k = \mathbf{x}_k + \beta_k(\mathbf{x}_k - \mathbf{x}_{k-1}), \quad \mathbf{x}_{k+1} = \mathbf{y}_k - \tfrac{1}{L}\nabla f(\mathbf{y}_k)$$

For convex $L$-smooth functions, NAG attains an $O(1/k^2)$ rate in function value versus $O(1/k)$ for plain gradient descent, and improves the strongly convex rate to roughly $\left(1 - 1/\sqrt{\kappa}\right)^k$. NAG is not a monotone descent method, so it does not require a line search for its guarantees.

#### Nonlinear Conjugate Gradient (CG)

$$\mathbf{p}_k = -\nabla f_k + \beta_k \mathbf{p}_{k-1}$$

Common choices for $\beta_k$, with $\mathbf{g}_k = \nabla f(\mathbf{x}_k)$ and $\mathbf{y}_{k-1} = \mathbf{g}_k - \mathbf{g}_{k-1}$:

| Variant | $\beta_k$ |
| --- | --- |
| Fletcher-Reeves (FR) | $\dfrac{\mathbf{g}_k^\top\mathbf{g}_k}{\mathbf{g}_{k-1}^\top\mathbf{g}_{k-1}}$ |
| Polak-Ribière-Plus (PR+) | $\max\!\left\{0,\ \dfrac{\mathbf{g}_k^\top\mathbf{y}_{k-1}}{\mathbf{g}_{k-1}^\top\mathbf{g}_{k-1}}\right\}$ |
| Hestenes-Stiefel (HS) | $\dfrac{\mathbf{g}_k^\top\mathbf{y}_{k-1}}{\mathbf{p}_{k-1}^\top\mathbf{y}_{k-1}}$ |
| Dai-Yuan (DY) | $\dfrac{\mathbf{g}_k^\top\mathbf{g}_k}{\mathbf{p}_{k-1}^\top\mathbf{y}_{k-1}}$ |

For a strictly convex quadratic with exact line searches, linear CG converges in at most $n$ iterations. Nonlinear CG needs a line search satisfying (strong) Wolfe conditions for descent and convergence guarantees, and is typically restarted (for example, every $n$ iterations) to recover descent behavior.

#### Newton's Method

$$\mathbf{p}_k = -\left[\nabla^2 f(\mathbf{x}_k)\right]^{-1}\nabla f(\mathbf{x}_k)$$

- Quadratic local convergence near a nondegenerate minimizer.
- Requires the Hessian, and a positive definite one for the direction to be a descent direction. Practical implementations modify the Hessian (adding a multiple of the identity, or modified Cholesky) or use trust regions.
- In large problems, the Newton system is solved inexactly by CG (Newton-CG / truncated Newton).

#### Quasi-Newton Methods (BFGS and L-BFGS)

Quasi-Newton methods build a Hessian (or inverse Hessian) approximation from gradient differences. With $\mathbf{s}_k = \mathbf{x}_{k+1} - \mathbf{x}_k$, $\mathbf{y}_k = \nabla f_{k+1} - \nabla f_k$, and $\rho_k = 1/(\mathbf{y}_k^\top\mathbf{s}_k)$, the BFGS update of the inverse Hessian approximation $H_k$ is:

$$H_{k+1} = \left(I - \rho_k \mathbf{s}_k\mathbf{y}_k^\top\right) H_k \left(I - \rho_k \mathbf{y}_k\mathbf{s}_k^\top\right) + \rho_k \mathbf{s}_k\mathbf{s}_k^\top$$

The direction is $\mathbf{p}_k = -H_k\nabla f_k$. Positive definiteness of $H_{k+1}$ is preserved when the **curvature condition** $\mathbf{s}_k^\top\mathbf{y}_k > 0$ holds, which a Wolfe line search guarantees. BFGS converges superlinearly near a solution under standard assumptions.

**L-BFGS** stores only the last $m$ pairs $(\mathbf{s}_i, \mathbf{y}_i)$ (commonly $m = 5$ to $20$) and computes $H_k\nabla f_k$ with the two-loop recursion, using $O(mn)$ memory and time per iteration, suitable for large $n$.

#### Comparison of Direction Methods

| Method | Info Needed | Cost per Iteration | Local Rate | Memory |
| --- | --- | --- | --- | --- |
| Steepest descent | Gradient | $O(n)$ | Linear | $O(n)$ |
| Nesterov / momentum | Gradient | $O(n)$ | Linear (better constant) / $O(1/k^2)$ convex | $O(n)$ |
| Nonlinear CG | Gradient | $O(n)$ | Linear to $n$-step superlinear (idealized) | $O(n)$ |
| BFGS | Gradient | $O(n^2)$ | Superlinear | $O(n^2)$ |
| L-BFGS | Gradient | $O(mn)$ | Linear to superlinear in practice | $O(mn)$ |
| Newton | Gradient + Hessian | $O(n^3)$ (dense solve) | Quadratic | $O(n^2)$ |

---

### Line Search

Line search reduces the multi-dimensional problem to the one-dimensional function:

$$\phi(\alpha) = f(\mathbf{x}_k + \alpha\mathbf{p}_k), \quad \phi'(0) = \nabla f(\mathbf{x}_k)^\top\mathbf{p}_k < 0$$

#### Exact Line Search

Solve $\alpha_k = \arg\min_{\alpha > 0}\phi(\alpha)$. For a quadratic $f(\mathbf{x}) = \tfrac{1}{2}\mathbf{x}^\top A\mathbf{x} - \mathbf{b}^\top\mathbf{x}$ along direction $\mathbf{p}$ with gradient $\mathbf{g}$:

$$\alpha = -\frac{\mathbf{g}^\top\mathbf{p}}{\mathbf{p}^\top A\mathbf{p}}$$

For general nonlinear $f$, exact minimization is usually too expensive, so inexact line searches are standard.

#### Armijo (Sufficient Decrease) Condition

$$f(\mathbf{x}_k + \alpha\mathbf{p}_k) \le f(\mathbf{x}_k) + c_1\,\alpha\,\nabla f(\mathbf{x}_k)^\top\mathbf{p}_k, \quad c_1 \in (0, 1)$$

Typical value: $c_1 = 10^{-4}$. This condition rules out steps that are too long, but it is satisfied by arbitrarily small steps, so it must be combined with a mechanism preventing tiny steps.

#### Curvature Conditions

**Wolfe conditions** add a curvature requirement with $0 < c_1 < c_2 < 1$:

$$\nabla f(\mathbf{x}_k + \alpha\mathbf{p}_k)^\top\mathbf{p}_k \ge c_2\,\nabla f(\mathbf{x}_k)^\top\mathbf{p}_k$$

**Strong Wolfe conditions** replace this with a two-sided bound:

$$\left|\nabla f(\mathbf{x}_k + \alpha\mathbf{p}_k)^\top\mathbf{p}_k\right| \le c_2\,\left|\nabla f(\mathbf{x}_k)^\top\mathbf{p}_k\right|$$

Typical values: $c_2 = 0.9$ for Newton and quasi-Newton methods, $c_2 = 0.1$ for nonlinear CG. Step lengths satisfying the Wolfe conditions exist for any smooth $f$ bounded below along the ray.

**Goldstein conditions** bound the step from both sides using only function values:

$$f_k + (1 - c)\alpha\nabla f_k^\top\mathbf{p}_k \le f(\mathbf{x}_k + \alpha\mathbf{p}_k) \le f_k + c\,\alpha\nabla f_k^\top\mathbf{p}_k, \quad c \in (0, \tfrac{1}{2})$$

Goldstein conditions are less commonly used with quasi-Newton methods because they do not guarantee $\mathbf{s}_k^\top\mathbf{y}_k > 0$.

#### Backtracking Line Search

Start from an initial trial step (commonly $\alpha_0 = 1$ for Newton-type methods) and shrink by a contraction factor until Armijo holds:



```
alpha = alpha_init
while f(x + alpha*p) > f(x) + c1 * alpha * (grad(x) @ p):
    alpha = tau * alpha        # tau in (0,1), e.g. 0.5
```

Backtracking needs only function evaluations and is simple and robust. It does not enforce the curvature condition, so it is well suited to steepest descent and Newton methods but can break the BFGS curvature requirement, in which case the update is skipped or damped (Powell damping).

#### Wolfe Line Search (Bracketing and Zoom)

The algorithm of Nocedal and Wright has two phases:

1. **Bracketing:** increase the trial step until an interval $[\alpha_{lo}, \alpha_{hi}]$ containing acceptable points is found.
2. **Zoom:** shrink the interval by interpolation (cubic or quadratic using function and derivative values) or bisection until the strong Wolfe conditions hold.

It is the standard line search for BFGS, L-BFGS, and nonlinear CG.

#### Interpolation for Step Refinement

Given $\phi(0)$, $\phi'(0)$, and one trial value $\phi(\alpha_0)$, the quadratic interpolant minimizer is:

$$\alpha_1 = -\frac{\phi'(0)\,\alpha_0^2}{2\left[\phi(\alpha_0) - \phi(0) - \phi'(0)\alpha_0\right]}$$

Safeguards (for example, restricting $\alpha_1 \in [0.1\alpha_0, 0.5\alpha_0]$) prevent excessively small or large updates.

#### Comparison of Line-Search Strategies

| Strategy | Uses Gradient at Trial Points | Guarantees Curvature | Cost per Trial | Typical Pairing |
| --- | --- | --- | --- | --- |
| Fixed step ($1/L$) | No | No | None | Known-$L$ convex problems |
| Backtracking (Armijo) | No | No | 1 function eval | Steepest descent, Newton |
| Goldstein | No | Partially | 1 function eval | Theory, some Newton variants |
| Strong Wolfe | Yes | Yes | Function + gradient | BFGS, L-BFGS, nonlinear CG |
| Exact | Optional | Yes | Many evals | Quadratics, analysis |

---

### Convergence Theory

**Zoutendijk's theorem.** If $f$ is bounded below, has Lipschitz continuous gradient, and steps satisfy the Wolfe conditions along descent directions, then:

$$\sum_{k \ge 0}\cos^2\theta_k\,\lVert\nabla f_k\rVert^2 < \infty, \quad \cos\theta_k = \frac{-\nabla f_k^\top\mathbf{p}_k}{\lVert\nabla f_k\rVert\,\lVert\mathbf{p}_k\rVert}$$

Consequently, if the angle between $\mathbf{p}_k$ and $-\nabla f_k$ stays bounded away from $90°$, then $\lVert\nabla f_k\rVert \to 0$ (global convergence to a stationary point). This is the foundation for global convergence of line-search methods.

**Rates summary** (under standard smoothness and, where noted, convexity assumptions):

| Setting | Gradient Descent | Nesterov |
| --- | --- | --- |
| Convex, $L$-smooth | $O(1/k)$ in $f - f^*$ | $O(1/k^2)$ |
| $\mu$-strongly convex | Linear, factor $\approx 1 - 1/\kappa$ | Linear, factor $\approx 1 - 1/\sqrt{\kappa}$ |
| Nonconvex, $L$-smooth | $\min_{i \le k}\lVert\nabla f_i\rVert = O(1/\sqrt{k})$ | Comparable worst-case bounds |

---

### Worked Example: Gradient Descent, Backtracking, and L-BFGS

Minimize the Rosenbrock function, a standard ill-conditioned nonconvex benchmark with a curved narrow valley:

$$f(x, y) = (1 - x)^2 + 100\,(y - x^2)^2$$

with gradient:

$$\nabla f = \begin{bmatrix} -2(1-x) - 400x(y - x^2) \\ 200(y - x^2) \end{bmatrix}$$

**Example**

```python
import numpy as np
from scipy.optimize import minimize

def f(v):
    x, y = v
    return (1 - x)**2 + 100 * (y - x**2)**2

def grad(v):
    x, y = v
    return np.array([-2*(1 - x) - 400*x*(y - x**2),
                     200*(y - x**2)])

def gradient_descent_backtracking(x0, c1=1e-4, tau=0.5, tol=1e-6, max_iter=50000):
    x = np.asarray(x0, dtype=float)
    for k in range(max_iter):
        g = grad(x)
        if np.linalg.norm(g) < tol:
            return x, k
        p = -g
        alpha, fx, slope = 1.0, f(x), g @ p
        while f(x + alpha * p) > fx + c1 * alpha * slope:
            alpha *= tau
        x = x + alpha * p
    return x, max_iter

x0 = [-1.2, 1.0]

x_gd, it_gd = gradient_descent_backtracking(x0)
print("GD + backtracking:", x_gd, "iterations:", it_gd)

res = minimize(f, x0, jac=grad, method="L-BFGS-B")
print("L-BFGS-B:", res.x, "iterations:", res.nit)

res_cg = minimize(f, x0, jac=grad, method="CG")
print("Nonlinear CG:", res_cg.x, "iterations:", res_cg.nit)
```

**Output**

Exact iteration counts depend on tolerances and library version; representative behavior is:

```text
GD + backtracking: [~1.0, ~1.0] iterations: thousands (slow, may hit max_iter)
L-BFGS-B: [1. 1.] iterations: tens
Nonlinear CG: [1. 1.] iterations: tens
```

[Inference] Steepest descent typically needs orders of magnitude more iterations than L-BFGS or CG on this problem because of its ill-conditioning; the precise counts vary by environment.

**Key Points**

- The gap between GD and L-BFGS on ill-conditioned problems illustrates why curvature information matters.
- Providing analytic gradients (`jac=grad`) is faster and more accurate than finite-difference approximation.

---

### Worked Example: Numerical Inverse Kinematics for a Planar 2-Link Arm

Find joint angles $\mathbf{q} = (q_1, q_2)$ so the end effector reaches a target $\mathbf{p}^*$. The cost is:

$$f(\mathbf{q}) = \tfrac{1}{2}\lVert\mathbf{p}(\mathbf{q}) - \mathbf{p}^*\rVert^2, \quad \nabla f = J(\mathbf{q})^\top\left(\mathbf{p}(\mathbf{q}) - \mathbf{p}^*\right)$$

where $J$ is the manipulator (positional) Jacobian. Gradient descent on this cost is the **Jacobian transpose** IK method.

**Example**

```python
import numpy as np

l1, l2 = 0.5, 0.4
target = np.array([0.6, 0.3])

def fk(q):
    return np.array([l1*np.cos(q[0]) + l2*np.cos(q[0] + q[1]),
                     l1*np.sin(q[0]) + l2*np.sin(q[0] + q[1])])

def jac(q):
    s1, c1 = np.sin(q[0]), np.cos(q[0])
    s12, c12 = np.sin(q[0] + q[1]), np.cos(q[0] + q[1])
    return np.array([[-l1*s1 - l2*s12, -l2*s12],
                     [ l1*c1 + l2*c12,  l2*c12]])

def cost(q):
    e = fk(q) - target
    return 0.5 * e @ e

def ik_gradient_descent(q0, c1=1e-4, tau=0.5, tol=1e-8, max_iter=2000):
    q = np.asarray(q0, dtype=float)
    for k in range(max_iter):
        e = fk(q) - target
        g = jac(q).T @ e
        if np.linalg.norm(g) < tol:
            break
        p = -g
        alpha, f0, slope = 1.0, cost(q), g @ p
        while cost(q + alpha * p) > f0 + c1 * alpha * slope:
            alpha *= tau
            if alpha < 1e-12:
                break
        q = q + alpha * p
    return q, k

q_sol, iters = ik_gradient_descent([0.3, 0.3])
print("q:", q_sol, "error:", np.linalg.norm(fk(q_sol) - target), "iters:", iters)
```

Near kinematic singularities, $J$ loses rank and the gradient shrinks, so plain descent slows. Damped least squares or Gauss-Newton-type steps are the standard remedy. The solution found depends on the initial configuration (elbow-up versus elbow-down), because the problem is nonconvex.

---

### Practical Implementation Architecture

```mermaid
flowchart TD
    A[Initialize x0, tolerances, memory] --> B[Evaluate f and gradient at x_k]
    B --> C{Gradient norm below tolerance?}
    C -- yes --> Z[Return x_k]
    C -- no --> D[Compute direction p_k: SD, CG, L-BFGS, Newton]
    D --> E{p_k a descent direction?}
    E -- no --> F[Reset: use steepest descent or modify Hessian]
    F --> G
    E -- yes --> G[Line search for alpha_k: Armijo or Wolfe]
    G --> H[Update x_k+1 = x_k + alpha_k p_k]
    H --> I[Update memory: s_k, y_k, CG beta]
    I --> J{Max iterations or stall?}
    J -- yes --> Z
    J -- no --> B
```

---

### Line Search Versus Trust Region

| Aspect | Line Search | Trust Region |
| --- | --- | --- |
| Order of decisions | Choose direction, then step length | Choose step bound, then direction within it |
| Hessian handling | Must be positive definite for descent (or modified) | Handles indefinite Hessians naturally |
| Cost per iteration | Multiple function evaluations | Subproblem solve, possibly multiple times |
| Typical use | BFGS, L-BFGS, CG | Newton-type, Levenberg-Marquardt, Dogleg |

Neither dominates; both provide global convergence to stationary points under standard assumptions.

---

### Constraints, Stochasticity, and Extensions

- **Bound constraints:** projected gradient and L-BFGS-B project iterates onto box constraints and use a generalized Cauchy point.
- **General constraints:** penalty, augmented Lagrangian, SQP, and interior-point methods build on gradient-based subproblem solvers.
- **Nonsmooth objectives:** proximal gradient methods and subgradient methods replace the gradient step.
- **Stochastic gradients:** in learning-based robotics, minibatch SGD uses noisy gradients where exact line search is impractical. Fixed or scheduled step sizes, momentum, and adaptive methods (Adam, RMSProp) are typical, and stochastic line-search variants exist.
- **Manifold variables:** for rotations and poses, gradients are taken in the tangent space and updates use a retraction (for example, the Lie group exponential), giving Riemannian gradient descent.
- **Automatic differentiation:** reverse-mode AD computes gradients of scalar costs at cost proportional to a small multiple of one function evaluation, which makes gradient-based methods practical for high-dimensional trajectory and policy optimization.

---

### Practical Design Guidance

- **Choose by problem size and smoothness:** Use Newton or BFGS for small to medium smooth problems, L-BFGS for large ones, nonlinear CG when memory is tightly limited.
- **Scale variables:** Poor scaling (meters versus radians) inflates the condition number and slows all first-order methods. Normalize parameters or apply a diagonal preconditioner.
- **Verify gradients:** Compare analytic or AD gradients to central finite differences, $\left(f(\mathbf{x}+h\mathbf{e}_i) - f(\mathbf{x}-h\mathbf{e}_i)\right)/2h$, with $h \sim 10^{-6}$ (in double precision).
- **Initial step length:** Use $\alpha_0 = 1$ for Newton and quasi-Newton; for steepest descent and CG, a common heuristic is $\alpha_0 = \alpha_{k-1}\,\dfrac{\nabla f_{k-1}^\top\mathbf{p}_{k-1}}{\nabla f_k^\top\mathbf{p}_k}$.
- **Termination:** Combine gradient norm, step size, relative cost change, and a maximum iteration or time budget.
- **Real-time robotics:** Warm-start from the previous solution, cap iterations, and prefer methods with cheap iterations.
- **Behavior variance:** Iteration counts, robustness, and timing depend on conditioning, initialization, parameter choices ($c_1$, $c_2$, $\tau$, $m$), and library versions, and may vary between systems.

---

### Common Pitfalls

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Line search never terminates or steps vanish | Wrong gradient sign or inaccurate gradient | Gradient check; ensure $\nabla f^\top\mathbf{p} < 0$ |
| Zigzag, very slow progress | Ill-conditioning | Preconditioning, scaling, momentum, or quasi-Newton |
| BFGS loses positive definiteness | Curvature condition violated (backtracking only) | Use Wolfe line search or Powell damping; skip update |
| Nonlinear CG stalls or loses descent | No restarts or weak line search | Strong Wolfe with small $c_2$, PR+ or periodic restarts |
| Stuck at saddle point or poor local minimum | Nonconvexity | Multiple starts, noise injection, second-order information |
| Divergence with fixed step | Step exceeds $2/L$ | Reduce step or add backtracking |
| Noisy convergence in learning | Stochastic gradients | Learning-rate decay, momentum, larger batches |

---

### Conclusion

Gradient-based optimization pairs a descent direction with a line search that enforces sufficient decrease and, for curvature-based methods, the Wolfe conditions. Steepest descent is simple but degrades with ill-conditioning; momentum, conjugate gradient, and quasi-Newton methods progressively incorporate curvature to improve convergence, and Newton's method attains quadratic local rates at the cost of second derivatives. Zoutendijk's theorem explains why line-search methods reach stationary points when directions remain sufficiently aligned with the negative gradient. In robotics, success depends on good scaling, reliable gradients (analytic or automatic), manifold-aware updates for poses, and matching the method and line search to the problem structure and real-time budget.

**Related Topics**

- Trust-region methods and the Cauchy point
- Newton and inexact Newton (Newton-CG) methods
- Quasi-Newton theory: SR1, DFP, and limited-memory variants
- Proximal and projected gradient methods
- Constrained optimization: augmented Lagrangian, SQP, interior-point
- Stochastic gradient methods and adaptive optimizers
- Trajectory optimization: CHOMP, TrajOpt, iLQR, and DDP
- Riemannian optimization on $SO(3)$ and $SE(3)$
- Automatic differentiation for gradient computation
- Convergence analysis and complexity of first-order methods