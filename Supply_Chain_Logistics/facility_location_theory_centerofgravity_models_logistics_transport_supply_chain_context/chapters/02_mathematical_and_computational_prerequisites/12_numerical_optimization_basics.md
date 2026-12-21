## Numerical Optimization Basics


### Purpose and Scope

Facility location asks where to place a warehouse, depot, or plant so that total transport cost is as low as possible. Once the cost function is more complicated than a weighted average, the answer usually cannot be written as a formula. It has to be found by a **numerical optimization** algorithm: a procedure that starts from a guess and improves it step by step until a stopping rule is met.

This reference covers:

- the vocabulary of optimization (objective, feasible set, minimizer);
- the conditions that identify a minimizer;
- convexity, the property that makes location problems tractable;
- the core iterative methods (gradient descent, Newton's method, quasi-Newton, derivative-free search);
- the Weiszfeld algorithm for the Weber problem;
- constraints, nonsmoothness, nonconvexity, and numerical practicalities.

**Key Points**

- Optimization means minimizing (or maximizing) an **objective function** over a **feasible set**.
- A minimizer of a smooth function has zero gradient. Convexity makes that condition sufficient for a global minimum.
- The center of gravity is the closed-form minimizer of a weighted **squared**-distance objective. With plain Euclidean distance (the Weber problem) no closed form exists, so iteration is needed.
- Most algorithms share one template: pick a direction, pick a step length, update, test for convergence.
- The Weber objective is nonsmooth at the demand points, which affects both algorithm design and stopping rules.

### Prerequisites

Each prerequisite is given with a short refresher so the material stands alone.

**Vectors and norms.** A location is a vector $x=(x_1,x_2)$. The Euclidean norm is $\lVert v\rVert=\sqrt{v_1^2+v_2^2}$, and the distance between $x$ and a demand point $a$ is $\lVert x-a\rVert$.

**Weighted average.** For weights $w_i>0$ and points $a_i$, the weighted mean is $\bar a=\dfrac{\sum_i w_i a_i}{\sum_i w_i}$. Logistics texts call this the **center of gravity** or **centroid** of demand. Weights usually represent shipment volume times a per-unit-distance rate.

**Partial derivatives and the gradient.** For a function $f(x_1,x_2)$, the gradient $\nabla f=\left(\frac{\partial f}{\partial x_1},\frac{\partial f}{\partial x_2}\right)$ points in the direction of steepest increase. Its negative points in the direction of steepest decrease.

**Hessian.** The Hessian $\nabla^2 f$ is the matrix of second partial derivatives. It describes curvature.

**Positive semidefinite (PSD) and positive definite (PD) matrices.** A symmetric matrix $H$ is PSD if $v^\top Hv\ge 0$ for every $v$, and PD if $v^\top Hv>0$ for every $v\ne 0$. PSD means the surface curves upward (or is flat) in every direction.

**Checkpoint.** Before moving on, you should be able to compute the weighted mean of three points and explain in words why the gradient of a function at its lowest point should vanish. If either is unclear, review weighted averages and single-variable derivatives first.

### A Concrete Starting Point

Four customers are located at:

| Customer | Coordinates | Weight |
| --- | --- | --- |
| A1 | (0, 0) | 30 |
| A2 | (10, 0) | 30 |
| A3 | (4, 8) | 30 |
| A4 | (9, 9) | 30 |

A single facility at $x=(x_1,x_2)$ must serve all of them. Two natural objectives are:

$$f_{sq}(x)=\sum_{i=1}^{4}w_i\lVert x-a_i\rVert^2 \qquad\text{and}\qquad f_{W}(x)=\sum_{i=1}^{4}w_i\lVert x-a_i\rVert$$

$f_{sq}$ penalizes far-away customers heavily. $f_W$ is the actual transport cost when cost is proportional to straight-line distance. It is called the **Weber** (or Fermat-Weber) objective.

Setting $\nabla f_{sq}(x)=2\sum_i w_i(x-a_i)=0$ gives the closed-form answer

$$x^*=\frac{\sum_i w_i a_i}{\sum_i w_i}=(5.75,\,4.25)$$

This is the center of gravity. The same attempt on $f_W$ gives

$$\nabla f_W(x)=\sum_i w_i\frac{x-a_i}{\lVert x-a_i\rVert}=0$$

and $x$ appears inside the denominators, so it cannot be isolated algebraically. This is the reason numerical optimization is needed.

### Formal Problem Statement

A general optimization problem has the form

$$\min_{x\in\mathcal{X}}\; f(x)$$

- **Decision variables** $x\in\mathbb{R}^n$: the facility coordinates (here $n=2$).
- **Objective function** $f:\mathbb{R}^n\to\mathbb{R}$: total weighted transport cost.
- **Feasible set** $\mathcal{X}\subseteq\mathbb{R}^n$: allowed locations (the whole plane, a polygon of buildable land, and so on).
- **Global minimizer** $x^*$: satisfies $f(x^*)\le f(x)$ for all feasible $x$.
- **Local minimizer**: satisfies this only within some small neighborhood of $x^*$.

Maximization is handled by minimizing $-f$.

### Optimality Conditions

For a differentiable $f$ with no constraints:

**First-order necessary condition.** If $x^*$ is a local minimizer, then $\nabla f(x^*)=0$. Points where this holds are called **stationary points**. A stationary point may be a minimum, a maximum, or a saddle point.

**Second-order necessary condition.** At a local minimizer, $\nabla^2 f(x^*)$ must be PSD.

**Second-order sufficient condition.** If $\nabla f(x^*)=0$ and $\nabla^2 f(x^*)$ is PD, then $x^*$ is a strict local minimizer.

**Example.** For $f_{sq}$, $\nabla^2 f_{sq}=2\left(\sum_i w_i\right)I$, which is PD. The centroid is therefore a strict (and, by convexity, global) minimizer.

### Convexity

A function is **convex** if the line segment between any two points on its graph lies on or above the graph:

$$f(\theta x+(1-\theta)y)\le\theta f(x)+(1-\theta)f(y),\qquad \theta\in[0,1]$$

**Why it matters.**

- Every local minimizer of a convex function is a global minimizer.
- For differentiable convex $f$, $\nabla f(x^*)=0$ is both necessary and sufficient.
- Descent algorithms cannot get trapped in a spurious local minimum.

**Practical tests.**

- A twice-differentiable $f$ is convex if and only if $\nabla^2 f(x)$ is PSD everywhere.
- Norms are convex. Nonnegative weighted sums of convex functions are convex. So $f_W$ is convex.
- $f_W$ is strictly convex unless all demand points lie on a single line, in which case the minimizer may not be unique.

**Smoothness and strong convexity.** Two constants appear in convergence theory.

- $f$ is **$L$-smooth** if $\lVert\nabla f(x)-\nabla f(y)\rVert\le L\lVert x-y\rVert$.
- $f$ is **$\mu$-strongly convex** if $\nabla^2 f\succeq \mu I$.
- The ratio $\kappa=L/\mu$ is the **condition number**. Large $\kappa$ means a long, narrow valley and slow progress for first-order methods.

The Weber objective is not globally $L$-smooth, because its Hessian grows without bound near a demand point. Smoothness-based guarantees therefore apply only on regions that stay away from the demand points.

### Closed-Form versus Iterative Solutions

| Objective | Distance | Solution |
| --- | --- | --- |
| $\sum w_i\lVert x-a_i\rVert^2$ | squared Euclidean | Closed form: weighted mean (center of gravity) |
| $\sum w_i\lvert x_1-a_{i1}\rvert+w_i\lvert x_2-a_{i2}\rvert$ | rectilinear ($\ell_1$) | Closed form: weighted median in each coordinate, separately |
| $\sum w_i\lVert x-a_i\rVert$ | Euclidean | No closed form (Weber problem): iterate |
| $\sum w_i\,d_{\text{geodesic}}(x,a_i)$ | great-circle or road network | Iterative, often nonconvex |

The rectilinear case separates into two one-dimensional problems because $\ell_1$ distance is a sum of terms each depending on one coordinate.

### General Iterative Framework

Almost every method follows the same template:

$$x_{k+1}=x_k+\alpha_k d_k$$

- $d_k$ is a **search direction**. It is a **descent direction** if $\nabla f(x_k)^\top d_k<0$.
- $\alpha_k>0$ is a **step length**, either fixed or chosen by a **line search**.

**Stopping criteria.** Combine several, since no single one is reliable:

- gradient: $\lVert\nabla f(x_k)\rVert\le\varepsilon_g$;
- step: $\lVert x_{k+1}-x_k\rVert\le\varepsilon_x(1+\lVert x_k\rVert)$;
- objective: $\lvert f(x_{k+1})-f(x_k)\rvert\le\varepsilon_f(1+\lvert f(x_k)\rvert)$;
- budget: a maximum iteration count.

**Convergence speed.** Algorithms are described by how the error $e_k=\lVert x_k-x^*\rVert$ shrinks:

- **Sublinear**: $e_k\sim 1/k$ or slower.
- **Linear**: $e_{k+1}\le r\,e_k$ with $r<1$. The number of correct digits grows at a steady rate.
- **Superlinear / quadratic**: $e_{k+1}\le C e_k^2$. The number of correct digits roughly doubles per step near the solution.

### Gradient Descent

**Update rule.**

$$x_{k+1}=x_k-\alpha_k\nabla f(x_k)$$

**Step length by backtracking (Armijo) line search.** Start with $\alpha=1$ and halve it until the sufficient-decrease condition holds:

$$f(x_k-\alpha g_k)\le f(x_k)-c\,\alpha\lVert g_k\rVert^2,\qquad g_k=\nabla f(x_k),\; c\approx 10^{-4}$$

**Convergence facts (standard results).**

- For convex $L$-smooth $f$ with $\alpha=1/L$: $f(x_k)-f^*\le\dfrac{L\lVert x_0-x^*\rVert^2}{2k}$ (sublinear).
- If $f$ is also $\mu$-strongly convex: $\lVert x_k-x^*\rVert^2\le(1-\mu/L)^k\lVert x_0-x^*\rVert^2$ (linear).

**Strengths and weaknesses.** Each iteration is cheap and the method is simple and robust. It slows down badly when $\kappa$ is large.

### Newton's Method

**Update rule.** Solve a quadratic model of $f$ at each step:

$$x_{k+1}=x_k-\left[\nabla^2 f(x_k)\right]^{-1}\nabla f(x_k)$$

Near a minimizer with a PD Hessian (and a Lipschitz-continuous Hessian), convergence is quadratic. Far from the minimizer it can fail, so practical versions add a line search or a damping term.

**Gradient and Hessian of the Weber objective.** Let $r_i=\lVert x-a_i\rVert$ and $u_i=(x-a_i)/r_i$. Then, for $x$ not equal to any $a_i$:

$$\nabla f_W(x)=\sum_i w_i u_i,\qquad \nabla^2 f_W(x)=\sum_i\frac{w_i}{r_i}\left(I-u_iu_i^\top\right)$$

Each matrix $I-u_iu_i^\top$ is PSD, so the Hessian is PSD. It is singular only in the degenerate case where all demand points are collinear with $x$ on that line.

**Quasi-Newton (BFGS).** BFGS builds an approximation to the inverse Hessian from successive gradient differences. It needs only gradients, costs less per iteration than Newton's method, and typically converges superlinearly on smooth problems.

### The Weiszfeld Algorithm

Weiszfeld's method is the classic specialized solver for the Weber problem. Rearranging $\nabla f_W(x)=0$ gives a **fixed-point iteration**:

$$x_{k+1}=\frac{\sum_i \dfrac{w_i}{r_i^{(k)}}\,a_i}{\sum_i \dfrac{w_i}{r_i^{(k)}}},\qquad r_i^{(k)}=\lVert x_k-a_i\rVert$$

Each new location is a weighted centroid whose weights are the original weights divided by the current distances. Nearby customers pull harder. This is why the method is also described as **iteratively reweighted least squares**.

**Connection to gradient descent.** Write $S(x)=\sum_i w_i/r_i$. Then $\nabla f_W(x)=S(x)\,x-\sum_i (w_i/r_i)a_i$, and the Weiszfeld update equals

$$x_{k+1}=x_k-\frac{1}{S(x_k)}\nabla f_W(x_k)$$

so it is gradient descent with the automatically chosen step length $\alpha_k=1/S(x_k)$. It decreases the objective at every step, and it needs no line search.

**Practical cautions.**

- The update is undefined if an iterate lands exactly on a demand point ($r_i=0$). The Vardi-Zhang modification handles this case.
- [Unverified] The literature (as recalled, not re-checked here) reports linear convergence when the optimum is not at a demand point and slower, sublinear convergence when it is.

### Nonsmoothness at Demand Points

$f_W$ is convex but **not differentiable** at any $a_i$, because $\lVert x-a_i\rVert$ has a cone-shaped kink there.

**Optimality at a demand point.** The optimum can sit exactly at $a_j$. This happens when customer $j$'s weight is at least as large as the combined "pull" of all other customers:

$$\left\lVert\sum_{i\ne j}w_i\frac{a_i-a_j}{\lVert a_i-a_j\rVert}\right\rVert\le w_j$$

**Three standard remedies.**

1. **Smoothing.** Replace each norm by $\sqrt{\lVert x-a_i\rVert^2+\varepsilon^2}$. The result is differentiable everywhere and convex. Because $0\le\sqrt{r^2+\varepsilon^2}-r\le\varepsilon$, the objective error is at most $\varepsilon\sum_i w_i$.
2. **Subgradient methods.** Use any valid "slope" at the kink. These converge slowly and require diminishing step sizes.
3. **Modified Weiszfeld steps.** Test the condition above and handle the demand-point case explicitly.

**Stopping-rule consequence.** At a nonsmooth optimum the gradient norm does not tend to zero. A criterion based only on $\lVert\nabla f\rVert$ may never trigger. Use step-size and objective-change tests as well.

### Constrained Problems

Real sites are restricted: coastlines, zoning, and budget limits. The general form is

$$\min f(x)\quad\text{s.t.}\quad g_j(x)\le 0,\; h_k(x)=0$$

**Projected gradient.** For a convex feasible set $\mathcal{C}$:

$$x_{k+1}=\Pi_{\mathcal{C}}\!\left(x_k-\alpha_k\nabla f(x_k)\right)$$

where $\Pi_{\mathcal{C}}$ maps a point to the nearest feasible point. For a box, projection is coordinate-wise clipping.

**Penalty methods.** Minimize $f(x)+\rho\sum_j\max(0,g_j(x))^2$ for increasing $\rho$.

**KKT conditions (first-order optimality with inequality constraints, under regularity assumptions).** There exist multipliers $\lambda_j\ge0$ such that

$$\nabla f(x^*)+\sum_j\lambda_j\nabla g_j(x^*)=0,\qquad g_j(x^*)\le0,\qquad\lambda_jg_j(x^*)=0$$

The last equation, **complementary slackness**, says a constraint either is active ($g_j=0$) or carries zero multiplier.

**Continuous versus discrete siting.** All methods above treat location as continuous. When only a finite list of candidate sites exists, the problem becomes combinatorial (choose sites from a list), and gradient methods do not apply directly.

### Other Distance Metrics

- **Rectilinear ($\ell_1$)**: use weighted medians per coordinate.
- **Latitude/longitude data**: Euclidean distance on raw degrees is distorted, since a degree of longitude shrinks toward the poles. Either project to a planar coordinate system first or optimize with a great-circle (haversine) distance.
- **Road distance**: often approximated by multiplying straight-line distance by a circuity factor, or by using routed distances. Routed distances are rarely smooth, so derivative-free or discrete methods are common.

### Derivative-Free Methods

Use these when gradients are unavailable, noisy, or unreliable.

- **Grid or random search**: evaluate $f$ on a lattice of candidate points. Robust and easy to verify, but cost grows exponentially with dimension.
- **Nelder-Mead simplex**: maintains $n+1$ trial points and reflects, expands, and contracts them. It is a heuristic with no general convergence guarantee, but it works well for small, low-dimensional location problems.
- **Coarse-to-fine search**: a coarse grid locates the promising region, and a local method refines it.

### Nonconvexity and Multi-Start

Convexity is lost in many realistic variants:

- multiple facilities with each customer served by the nearest one (the multi-source Weber problem);
- fixed opening costs;
- obstacles or forbidden regions;
- distance functions that are not norms.

Local methods then find only a local minimum, and the result depends on the starting point. The standard defense is **multi-start**: run the local solver from many dispersed initial points and keep the best result. The center of gravity is a common, sensible single starting point for continuous single-facility problems.

### Numerical Practicalities

- **Scaling**: put coordinates in comparable units. Mixing meters and kilometers inflates the condition number $\kappa$.
- **Tolerances**: in double precision, machine epsilon is about $2.2\times10^{-16}$. Requesting tolerances near that limit is futile. Locations can typically be resolved only to roughly the square root of machine epsilon when the objective is flat near the minimum.
- **Division by zero**: guard against zero distances in Weiszfeld-type formulas.
- **Verification**: confirm a result by checking that nearby points have higher cost, by running from a second starting point, or by comparing against a different algorithm.
- **Reporting**: record the stopping reason (tolerance met or iteration limit hit), not only the final point.

### Choosing a Method

```mermaid
flowchart TD
    A["Define variables, objective, constraints"] --> B{"Squared-distance objective?"}
    B -- "Yes" --> C["Closed form: weighted mean"]
    B -- "No" --> D{"Differentiable and convex?"}
    D -- "Yes" --> E{"Constraints present?"}
    D -- "Kinks at demand points" --> F["Smooth with epsilon, subgradient, or modified Weiszfeld"]
    D -- "Nonconvex" --> G["Multi-start or global heuristics"]
    E -- "No" --> H["Weiszfeld, gradient descent, BFGS, Newton"]
    E -- "Yes" --> I["Projected gradient, penalty, KKT-based solvers"]
```

| Method | Needs | Cost per iteration | Typical convergence | Fit for the Weber problem |
| --- | --- | --- | --- | --- |
| Weiszfeld | distances | very low | linear (non-degenerate case) | Excellent, purpose-built |
| Gradient descent + line search | gradient | low | linear to sublinear | Good, simple |
| Newton | gradient + Hessian | moderate | quadratic near solution | Good away from demand points |
| BFGS | gradient | low to moderate | superlinear | Good |
| Nelder-Mead | function values only | low | slow, no guarantee | Acceptable in 2-D |

### Geometry of the Worked Example

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 420 380" width="420" height="380" role="img">
<title>Weber Problem Geometry (svg_diagram)</title>
<text x="210" y="22" text-anchor="middle" font-size="14" font-family="sans-serif" fill="currentColor">Weber Problem Geometry (svg_diagram)</text>
<line x1="50" y1="320" x2="380" y2="320" stroke="currentColor" stroke-width="1" opacity="0.5" />
<line x1="50" y1="320" x2="50" y2="40" stroke="currentColor" stroke-width="1" opacity="0.5" />
<line x1="221.4" y1="148.6" x2="50" y2="320" stroke="currentColor" stroke-width="1" stroke-dasharray="4 3" opacity="0.4" />
<line x1="221.4" y1="148.6" x2="350" y2="320" stroke="currentColor" stroke-width="1" stroke-dasharray="4 3" opacity="0.4" />
<line x1="221.4" y1="148.6" x2="170" y2="80" stroke="currentColor" stroke-width="1" stroke-dasharray="4 3" opacity="0.4" />
<line x1="221.4" y1="148.6" x2="320" y2="50" stroke="currentColor" stroke-width="1" stroke-dasharray="4 3" opacity="0.4" />
<polyline points="222.5,192.5 224.4,174.6 224.2,164.2 223.6,158.0 223.0,154.2 221.4,148.6" fill="none" stroke="#ed7d31" stroke-width="2" />
<circle cx="50" cy="320" r="6" fill="#4472c4" />
<circle cx="350" cy="320" r="6" fill="#4472c4" />
<circle cx="170" cy="80" r="6" fill="#4472c4" />
<circle cx="320" cy="50" r="6" fill="#4472c4" />
<rect x="217.5" y="187.5" width="10" height="10" fill="#ed7d31" />
<circle cx="221.4" cy="148.6" r="6" fill="#2e9e5b" />
<text x="58" y="338" font-size="12" font-family="sans-serif" fill="currentColor">A1 (0,0)</text>
<text x="350" y="340" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">A2 (10,0)</text>
<text x="178" y="74" font-size="12" font-family="sans-serif" fill="currentColor">A3 (4,8)</text>
<text x="332" y="54" font-size="12" font-family="sans-serif" fill="currentColor">A4 (9,9)</text>
<text x="238" y="200" font-size="12" font-family="sans-serif" fill="currentColor">Centroid (5.75, 4.25)</text>
<text x="238" y="146" font-size="12" font-family="sans-serif" fill="currentColor">Weber optimum (5.71, 5.71)</text>
<text x="210" y="365" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Equal weights; dashed = distance spokes; orange = first Weiszfeld iterates</text>
</svg>

### Worked Implementation

The script below minimizes the Weber objective for the four-customer example with four methods, all started from the center of gravity.

**Example**

```python
import numpy as np
from scipy.optimize import minimize

# Demand points and weights (volume x rate)
A = np.array([[0, 0], [10, 0], [4, 8], [9, 9]], dtype=float)
w = np.array([30, 30, 30, 30], dtype=float)

def f(x):
    """Weber objective: total weighted Euclidean distance."""
    return np.sum(w * np.linalg.norm(A - x, axis=1))

def grad(x):
    """Gradient of the Weber objective (valid away from demand points)."""
    d = A - x
    r = np.linalg.norm(d, axis=1)
    return -np.sum((w / r)[:, None] * d, axis=0)

def centroid():
    """Closed-form minimizer of the weighted squared-distance objective."""
    return (w[:, None] * A).sum(axis=0) / w.sum()

def weiszfeld(x0, tol=1e-8, max_iter=1000):
    x = x0.copy()
    for k in range(1, max_iter + 1):
        r = np.linalg.norm(A - x, axis=1)
        if np.any(r < 1e-12):
            raise RuntimeError("Iterate hit a demand point; use a modified step")
        coef = w / r
        x_new = (coef[:, None] * A).sum(axis=0) / coef.sum()
        if np.linalg.norm(x_new - x) < tol:
            return x_new, k
        x = x_new
    return x, max_iter

def gradient_descent(x0, gtol=1e-6, max_iter=5000):
    x = x0.copy()
    for k in range(1, max_iter + 1):
        g = grad(x)
        if np.linalg.norm(g) < gtol:
            return x, k
        alpha = 1.0
        while f(x - alpha * g) > f(x) - 1e-4 * alpha * (g @ g):  # Armijo backtracking
            alpha *= 0.5
        x = x - alpha * g
    return x, max_iter

x0 = centroid()
x_w, k_w = weiszfeld(x0)
x_g, k_g = gradient_descent(x0)
res_b = minimize(f, x0, jac=grad, method="BFGS")
res_n = minimize(f, x0, method="Nelder-Mead",
                 options={"xatol": 1e-8, "fatol": 1e-10})

print(f"Centroid start:   {np.round(x0, 5)}  f = {f(x0):.5f}")
print(f"Weiszfeld:        {np.round(x_w, 5)}  f = {f(x_w):.5f}  iterations = {k_w}")
print(f"Gradient descent: {np.round(x_g, 5)}  f = {f(x_g):.5f}  iterations = {k_g}")
print(f"BFGS:             {np.round(res_b.x, 5)}  f = {res_b.fun:.5f}  iterations = {res_b.nit}")
print(f"Nelder-Mead:      {np.round(res_n.x, 5)}  f = {res_n.fun:.5f}  iterations = {res_n.nit}")
```

**Output**



```
Centroid start:   [5.75 4.25]  f = 691.62753
Weiszfeld:        [5.71429 5.71429]  f = 681.83766  iterations = 38
Gradient descent: [5.71429 5.71429]  f = 681.83766  iterations = 161
BFGS:             [5.71429 5.71429]  f = 681.83766  iterations = 6
Nelder-Mead:      [5.71429 5.71429]  f = 681.83766  iterations = 61
```

Behavior and iteration counts may vary with library versions, platform, and tolerance settings.

**Reading the results.**

- All four methods agree on $x^*\approx(5.714,\,5.714)$, which equals $(40/7,\,40/7)$. This agreement is a useful correctness check.
- Moving from the center of gravity to the Weber optimum lowers the cost from about 691.63 to about 681.84. The two solutions differ because the objectives differ (squared versus plain distance).
- BFGS needed far fewer iterations than gradient descent, consistent with its superlinear behavior on smooth problems.

**Edge case: optimum at a demand point.** Changing the weights to $(20,30,50,10)$ puts the optimum at A3 $=(4,8)$, because $\lVert\sum_{i\ne3}w_i u_i\rVert\approx44.2\le50$. In one run of the same code (with that change), Weiszfeld converged only after 135 iterations to approximately $(4.0,\,8.0)$ with $f\approx529.876$. Gradient descent with backtracking was still at an iteration count in the thousands and was cut by the iteration limit. At the final iterates the reported gradient norm was far from zero (roughly 5.8 for Weiszfeld and 17 for gradient descent). These numbers illustrate the slower convergence and the failure of gradient-norm stopping rules at a nonsmooth optimum, and they may vary between runs and environments.

**Conclusion**

Numerical optimization turns a location question into a loop: evaluate the cost, choose a direction, step, and test for convergence. The center of gravity is the exact answer to the squared-distance problem and a good starting point for the Weber problem. Convexity guarantees that a local solution is a global one. The method choice then depends on smoothness (Weiszfeld, gradient, or Newton-type methods), constraints (projection or KKT-based solvers), and the presence of nonconvexity (multi-start).

### Checkpoints

1. **Why does the centroid minimize $\sum w_i\lVert x-a_i\rVert^2$ but not $\sum w_i\lVert x-a_i\rVert$?**

   Setting the gradient of the squared objective to zero gives a linear equation in $x$ with a closed-form solution. For the plain-distance objective the gradient contains $x$ in the denominators, so the equation is nonlinear, and the stationary point is generally different from the centroid.
2. **What does convexity guarantee for the Weber problem?**

   Any stationary point (or any nonsmooth optimum) it finds is a global minimizer, so gradient-based methods cannot get stuck at a spurious local minimum.
3. **Why can a gradient-norm stopping rule fail for the Weber problem?**

   If the optimum coincides with a demand point, the objective is not differentiable there, and the gradient does not approach zero. Step-size and objective-change tests remain informative.
4. **What step length does the Weiszfeld update correspond to, viewed as gradient descent?**

   $\alpha_k=1/S(x_k)$ with $S(x)=\sum_i w_i/\lVert x-a_i\rVert$.

**Related Topics**

- Weber problem and Weiszfeld convergence theory (including the Vardi-Zhang modification)
- Convex analysis: subgradients and subdifferentials
- Line search conditions (Wolfe and strong Wolfe)
- Trust-region and quasi-Newton methods (L-BFGS)
- Multi-source Weber problem and alternate location-allocation (Cooper's heuristic)
- Mixed-integer formulations for discrete site selection (p-median, fixed-charge facility location)
- Geodesic and network-distance optimization
- Sensitivity analysis of the optimal location to weight and cost changes