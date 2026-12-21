## Calculus of Several Variables and Gradients


### Overview

Facility location objectives are functions of several variables: the coordinates of one or more facilities, and often additional quantities such as capacities or flows. Multivariable calculus supplies the tools to analyze these functions: partial derivatives measure sensitivity to each coordinate, the **gradient** gives the direction of steepest increase, the **Hessian** describes curvature, and together they yield the conditions that characterize optimal locations and the algorithms (gradient descent, Newton's method, Weiszfeld iteration) that compute them.

This reference covers functions of several variables, partial derivatives, gradients, directional derivatives, the chain rule, Hessians and second-order tests, convexity, constrained optimization with Lagrange multipliers, nonsmooth points and subgradients, and the application of these tools to the center-of-gravity and Weber problems.

**Key Points**

- The gradient $\nabla f(X)$ points in the direction of steepest ascent, and $-\nabla f(X)$ in the direction of steepest descent.
- At an unconstrained interior minimizer of a differentiable function, $\nabla f = \mathbf{0}$ (first-order necessary condition).
- A twice-differentiable function with a positive semidefinite Hessian everywhere is convex, and for convex functions a stationary point is a global minimizer.
- The Euclidean distance function $\lVert X-P\rVert$ is differentiable everywhere except at $X=P$, where it has a kink; its gradient elsewhere is a unit vector.
- The squared-distance objective is smooth and strictly convex; the unsquared Weber objective is convex but nonsmooth at demand points.

### Functions of Several Variables

A function $f:\mathbb{R}^n\to\mathbb{R}$ assigns a number to each point $X=(x_1,\dots,x_n)$. In planar location, $n=2$ and $X=(x_1,x_2)$ is the facility position. For $p$ facilities, the decision vector stacks all coordinates, so $n=2p$.

#### Level Sets and Contours

The **level set** of $f$ at height $c$ is $\{X : f(X)=c\}$. In the plane these are contour curves. Their shape reveals the geometry of the objective.

| Objective | Contours around a single demand point $P$ |
| --- | --- |
| $\lVert X-P\rVert_2$ | Circles centered at $P$ |
| $\lVert X-P\rVert_1$ | Diamonds centered at $P$ |
| $\lVert X-P\rVert_\infty$ | Axis-aligned squares centered at $P$ |
| $\lVert X-P\rVert_2^2$ | Circles centered at $P$, spaced by squares of the radius |
| $\sum_i w_i\lVert X-P_i\rVert_2$ | Nested, convex, egg-like curves (Weber contours) |

Gradients are always perpendicular to level sets, so contour plots are a quick way to visualize where a descent method will travel.

#### Limits and Continuity

A function is continuous at $X_0$ if $f(X)\to f(X_0)$ as $X\to X_0$ along every path. Every norm is continuous, so all distance-based location objectives are continuous. Continuity does not imply differentiability: $\lVert X-P\rVert_2$ is continuous at $P$ but not differentiable there.

### Partial Derivatives

The **partial derivative** of $f$ with respect to $x_k$ holds all other variables fixed:

$$\frac{\partial f}{\partial x_k}(X)=\lim_{h\to0}\frac{f(X+h\,\mathbf{e}_k)-f(X)}{h}$$

where $\mathbf{e}_k$ is the $k$-th standard basis vector. Partial derivatives are computed with the ordinary one-variable rules while treating other variables as constants.

**Example: Partial Derivatives of a Squared-Distance Term**

For $f(x_1,x_2)=w\big[(x_1-a)^2+(x_2-b)^2\big]$:

$$\frac{\partial f}{\partial x_1}=2w(x_1-a), \qquad \frac{\partial f}{\partial x_2}=2w(x_2-b)$$

**Output**

Each partial derivative depends only on the corresponding coordinate difference, so the squared-distance objective separates by axis. This separability is why the centroid is computed one coordinate at a time.

**Example: Partial Derivatives of a Euclidean Distance Term**

For $f(x_1,x_2)=\sqrt{(x_1-a)^2+(x_2-b)^2}$ with $(x_1,x_2)\neq(a,b)$:

$$\frac{\partial f}{\partial x_1}=\frac{x_1-a}{\sqrt{(x_1-a)^2+(x_2-b)^2}}, \qquad \frac{\partial f}{\partial x_2}=\frac{x_2-b}{\sqrt{(x_1-a)^2+(x_2-b)^2}}$$

**Output**

Both partials share the same denominator, the distance itself. The Euclidean objective does not separate by axis, so the Weber problem has no closed-form coordinate-wise solution.

### The Gradient

The **gradient** of a differentiable $f:\mathbb{R}^n\to\mathbb{R}$ collects the partial derivatives into a vector:

$$\nabla f(X)=\left(\frac{\partial f}{\partial x_1},\dots,\frac{\partial f}{\partial x_n}\right)^{\!\top}$$

#### Geometric Properties

| Property | Statement |
| --- | --- |
| Direction | $\nabla f(X)$ points toward the greatest local rate of increase |
| Magnitude | $\lVert\nabla f(X)\rVert$ equals that maximal rate of increase |
| Orthogonality | $\nabla f(X)$ is perpendicular to the level set through $X$ |
| Stationarity | $\nabla f(X)=\mathbf{0}$ marks a candidate for a minimum, maximum, or saddle |

#### Common Gradient Identities

| Function | Gradient |
| --- | --- |
| $\mathbf{c}^\top X$ | $\mathbf{c}$ |
| $\tfrac12 X^\top A X$ ($A$ symmetric) | $AX$ |
| $\lVert X-P\rVert_2^2$ | $2(X-P)$ |
| $\lVert X-P\rVert_2$, $X\neq P$ | $(X-P)/\lVert X-P\rVert_2$ |
| $\lVert X-P\rVert_2^p$, $p\ge 2$ | $p\,\lVert X-P\rVert_2^{p-2}(X-P)$ |
| $\sum_i w_i f_i(X)$ | $\sum_i w_i\nabla f_i(X)$ (linearity) |

### Directional Derivatives and Differentiability

The **directional derivative** of $f$ at $X$ in the unit direction $\mathbf{u}$ is

$$D_{\mathbf{u}}f(X)=\lim_{t\to0^+}\frac{f(X+t\mathbf{u})-f(X)}{t}=\nabla f(X)\cdot\mathbf{u}$$

where the second equality holds when $f$ is differentiable at $X$. By the Cauchy-Schwarz inequality, $D_{\mathbf{u}}f(X)\le\lVert\nabla f(X)\rVert$, with equality when $\mathbf{u}=\nabla f(X)/\lVert\nabla f(X)\rVert$. This is why the gradient direction is steepest ascent.

A function is **(Fréchet) differentiable** at $X$ if there is a vector $\mathbf{g}$ with

$$f(X+\mathbf{h})=f(X)+\mathbf{g}\cdot\mathbf{h}+o(\lVert\mathbf{h}\rVert)$$

and then $\mathbf{g}=\nabla f(X)$. Existence of all partial derivatives alone is not sufficient for differentiability; continuity of the partial derivatives in a neighborhood is a convenient sufficient condition.

**Example: Directional Derivative**

For $f(x_1,x_2)=x_1^2+3x_2^2$ at $X=(1,1)$, the gradient is $(2x_1,6x_2)=(2,6)$. In the direction $\mathbf{u}=(1,0)$ the directional derivative is $2$; in the direction $\mathbf{u}=(2,6)/\sqrt{40}$ it is $\sqrt{40}\approx6.32$.

**Output**

The rate of increase along the gradient direction ($6.32$) exceeds the rate along the $x_1$ axis ($2$), confirming that the gradient direction is the steepest.

### Chain Rule

For a composition $h(X)=\phi(g(X))$ with scalar $g$ and one-variable $\phi$:

$$\nabla h(X)=\phi'(g(X))\,\nabla g(X)$$

For a vector-valued inner map $\mathbf{G}:\mathbb{R}^n\to\mathbb{R}^m$ and outer $\Phi:\mathbb{R}^m\to\mathbb{R}$:

$$\nabla (\Phi\circ\mathbf{G})(X)=J_{\mathbf{G}}(X)^\top\,\nabla\Phi(\mathbf{G}(X))$$

where $J_{\mathbf{G}}$ is the $m\times n$ Jacobian matrix of first partial derivatives.

**Example: Chain Rule on a Distance**

Let $g(X)=\lVert X-P\rVert_2^2$ and $\phi(s)=\sqrt{s}$. Then $\lVert X-P\rVert_2=\phi(g(X))$ and

$$\nabla\lVert X-P\rVert_2=\frac{1}{2\sqrt{g}}\cdot2(X-P)=\frac{X-P}{\lVert X-P\rVert_2}$$

**Output**

The chain rule reproduces the unit-vector gradient of the Euclidean distance and shows the singularity at $X=P$ (division by zero).

**Example: Distance in a Transformed Frame**

If the facility position depends on a parameter $\theta$ through $X(\theta)=(\theta,\ 2\theta)$ and $P=(0,0)$, then $f(\theta)=\lVert X(\theta)\rVert=\sqrt5\,\lvert\theta\rvert$ and, for $\theta\neq0$,

$$\frac{df}{d\theta}=\nabla\lVert X\rVert\cdot X'(\theta)=\frac{(\theta,2\theta)}{\sqrt5\lvert\theta\rvert}\cdot(1,2)=\frac{5\theta}{\sqrt5\lvert\theta\rvert}=\sqrt5\,\operatorname{sign}(\theta)$$

**Output**

The chain rule agrees with direct differentiation of $\sqrt5\lvert\theta\rvert$.

### Hessian and Second-Order Analysis

The **Hessian** is the matrix of second partial derivatives:

$$H_f(X)=\left[\frac{\partial^2 f}{\partial x_i\,\partial x_j}\right]_{i,j=1}^{n}$$

When the second partials are continuous, the Hessian is symmetric (equality of mixed partials).

#### Second-Order Taylor Expansion

$$f(X+\mathbf{h})\approx f(X)+\nabla f(X)^\top\mathbf{h}+\tfrac12\,\mathbf{h}^\top H_f(X)\,\mathbf{h}$$

The quadratic term describes curvature and drives Newton's method.

#### Second-Order Tests at a Stationary Point

For a stationary point $X^*$ with $\nabla f(X^*)=\mathbf{0}$:

| Hessian at $X^*$ | Conclusion |
| --- | --- |
| Positive definite (all eigenvalues $>0$) | Strict local minimum |
| Negative definite (all eigenvalues $<0$) | Strict local maximum |
| Indefinite (eigenvalues of both signs) | Saddle point |
| Semidefinite (some eigenvalue $=0$) | Inconclusive; higher-order analysis needed |

In two variables, with $D=\det H_f=f_{11}f_{22}-f_{12}^2$: if $D>0$ and $f_{11}>0$ the point is a local minimum; if $D>0$ and $f_{11}<0$ a local maximum; if $D<0$ a saddle.

**Example: Hessian of the Weighted Squared-Distance Objective**

For $g(X)=\sum_i w_i\lVert X-P_i\rVert^2$ the Hessian is

$$H_g=2\Big(\sum_i w_i\Big)I$$

which is positive definite whenever the total weight is positive. Hence the stationary point (the weighted centroid) is the strict global minimizer.

**Example: Hessian of a Single Euclidean Distance**

For $f(X)=\lVert X-P\rVert_2$ with $X\neq P$ and $\mathbf{r}=X-P$, $r=\lVert\mathbf{r}\rVert$:

$$H_f(X)=\frac{1}{r}\left(I-\frac{\mathbf{r}\,\mathbf{r}^\top}{r^2}\right)$$

This matrix is positive semidefinite with eigenvalue $1/r$ in the direction perpendicular to $\mathbf{r}$ and eigenvalue $0$ along $\mathbf{r}$. The zero eigenvalue reflects that the distance grows linearly (not curved) when moving radially away from $P$. Summing over demand points not all collinear with the optimum yields a positive definite Weber Hessian.

**Output**

Each distance term is convex but not strictly convex along rays through its demand point. When the demand points are not all on a single line, the weighted sum is strictly convex, so the Weber minimizer is unique.

### Convexity

A function $f$ is **convex** if for all $X,Y$ and $\lambda\in[0,1]$:

$$f(\lambda X+(1-\lambda)Y)\le\lambda f(X)+(1-\lambda)f(Y)$$

#### Characterizations

| Test | Condition |
| --- | --- |
| First-order (differentiable $f$) | $f(Y)\ge f(X)+\nabla f(X)^\top(Y-X)$ for all $X,Y$ |
| Second-order (twice-differentiable $f$) | $H_f(X)\succeq0$ for all $X$ |
| Strict convexity | $H_f(X)\succ0$ is sufficient (not necessary) |

#### Convexity-Preserving Operations

- Nonnegative weighted sums of convex functions are convex.
- A norm is convex, and a composition of a convex function with an affine map is convex.
- A pointwise maximum of convex functions is convex.

These rules show immediately that the Weber objective $\sum_i w_i\lVert X-P_i\rVert$ (a nonnegative combination of norms of affine maps) is convex, and that the p-center-type objective $\max_i w_i\lVert X-P_i\rVert$ is convex as well.

**Key Points**

- For a convex differentiable function, $\nabla f(X^*)=\mathbf{0}$ is both necessary and sufficient for a global minimum.
- Maximizing a convex function (as in undesirable-facility models) is a non-convex problem; optima tend to lie on the boundary of the feasible region and local maxima may be many.
- Squared Euclidean distance is strictly convex, but the unsquared distance is only convex.

### Application: Optimality Conditions for Location Objectives

#### Centroid (Squared Distance)

$$\nabla g(X)=2\sum_i w_i(X-P_i)=\mathbf{0}\;\Longrightarrow\;X^*=\frac{\sum_iw_iP_i}{\sum_iw_i}$$

#### Weber Problem (Unsquared Distance)

For $F(X)=\sum_iw_i\lVert X-P_i\rVert$ at $X$ coinciding with no demand point:

$$\nabla F(X)=\sum_iw_i\frac{X-P_i}{\lVert X-P_i\rVert}=\mathbf{0}$$

The weighted unit vectors pointing away from the demand points balance. Rearranging for the $X$ in the numerator yields the fixed-point form that Weiszfeld's algorithm iterates:

$$X^{k+1}=\frac{\sum_iw_iP_i/\lVert X^k-P_i\rVert}{\sum_iw_i/\lVert X^k-P_i\rVert}$$

This update can be read as a gradient step with a specific, position-dependent step size. Writing $s_k=\sum_iw_i/\lVert X^k-P_i\rVert$, we have $X^{k+1}=X^k-\tfrac{1}{s_k}\nabla F(X^k)$.

**Verification of the gradient-step form.** Compute $X^k-\tfrac{1}{s_k}\nabla F(X^k)$:

$$X^k-\frac{1}{s_k}\sum_i\frac{w_i(X^k-P_i)}{\lVert X^k-P_i\rVert}=\frac{1}{s_k}\Big[s_kX^k-s_kX^k+\sum_i\frac{w_iP_i}{\lVert X^k-P_i\rVert}\Big]=\frac{\sum_iw_iP_i/\lVert X^k-P_i\rVert}{s_k}$$

which equals the Weiszfeld update.

#### Rectilinear Distance (Separable, Nonsmooth)

For $\sum_iw_i\lVert X-P_i\rVert_1=\sum_iw_i\lvert x_1-a_i\rvert+\sum_iw_i\lvert x_2-b_i\rvert$, the problem separates by coordinate, and each part is minimized by a weighted median. The derivative of $\lvert x-a\rvert$ is $\operatorname{sign}(x-a)$ away from $a$, so the stationarity condition becomes a balance of weights on either side of $x$.

**Example: Gradient at the Centroid for the Weber Objective**

Points $(0,0)$, $(1,0)$, $(0,1)$ with unit weights, evaluated at the centroid $X=(1/3,1/3)$.

| Term | Vector $X-P_i$ | Distance | Unit vector $(X-P_i)/\lVert\cdot\rVert$ |
| --- | --- | --- | --- |
| $P_1=(0,0)$ | $(0.3333,\ 0.3333)$ | $0.4714$ | $(0.7071,\ 0.7071)$ |
| $P_2=(1,0)$ | $(-0.6667,\ 0.3333)$ | $0.7454$ | $(-0.8944,\ 0.4472)$ |
| $P_3=(0,1)$ | $(0.3333,\ -0.6667)$ | $0.7454$ | $(0.4472,\ -0.8944)$ |

Sum of unit vectors: $(0.7071-0.8944+0.4472,\ 0.7071+0.4472-0.8944)=(0.2599,\ 0.2599)$.

**Output**

The Weber gradient at the centroid is approximately $(0.260,\ 0.260)$, which is nonzero, confirming that the centroid is not the Weber optimum. The negative gradient points toward the lower-left, i.e., toward the vertex $(0,0)$, and the minimizer (the Fermat point, approximately $(0.211,0.211)$) lies in that direction.

### Nonsmooth Points and Subgradients

At a demand point $P_i$ the Euclidean distance is not differentiable. For convex functions, the gradient is replaced by the **subdifferential** $\partial f(X)$, the set of all vectors $\mathbf{g}$ with

$$f(Y)\ge f(X)+\mathbf{g}^\top(Y-X)\quad\forall Y$$

For $f(X)=\lVert X-P\rVert_2$:

$$\partial f(X)=\begin{cases}\Big\{\dfrac{X-P}{\lVert X-P\rVert}\Big\} & X\neq P\\[2mm]\{\mathbf{g}:\lVert\mathbf{g}\rVert\le1\} & X=P\end{cases}$$

A point $X^*$ minimizes a convex $f$ exactly when $\mathbf{0}\in\partial f(X^*)$.

#### Optimality at a Demand Point (Weber)

Suppose $X^*=P_k$ for some demand point $k$. The remaining terms are differentiable there, so $P_k$ is optimal if and only if

$$\Big\lVert\sum_{i\neq k}w_i\frac{P_k-P_i}{\lVert P_k-P_i\rVert}\Big\rVert\le w_k$$

That is, the net pull of all other points is no larger than the weight at $P_k$ itself. This is a geometric statement that a sufficiently heavy demand point "captures" the facility.

**Example: Heavy Demand Point Captures the Facility**

Points $P_1=(0,0)$ with $w_1=10$, $P_2=(1,0)$ with $w_2=3$, $P_3=(0,1)$ with $w_3=3$. At $X=P_1$:

$$\sum_{i\neq1}w_i\frac{P_1-P_i}{\lVert P_1-P_i\rVert}=3(-1,0)+3(0,-1)=(-3,-3), \qquad \lVert(-3,-3)\rVert=4.243$$

**Output**

Since $4.243\le10=w_1$, the facility is optimally located exactly at $P_1$. If $w_1$ were below $4.243$, the optimum would lie in the interior of the triangle.

### Constrained Optimization and Lagrange Multipliers

Many location problems restrict the facility to a feasible region, such as a corridor, a parcel boundary, or a minimum separation from a sensitive area.

#### Equality Constraints

To minimize $f(X)$ subject to $h(X)=0$, form the **Lagrangian** $\mathcal{L}(X,\mu)=f(X)-\mu\,h(X)$ and solve

$$\nabla f(X)=\mu\,\nabla h(X), \qquad h(X)=0$$

Geometrically, at the constrained optimum the gradient of the objective is parallel to the gradient of the constraint, so the objective cannot be improved by moving along the constraint curve.

#### Inequality Constraints and KKT Conditions

For minimize $f(X)$ subject to $g_k(X)\le0$, the Karush-Kuhn-Tucker (KKT) conditions require multipliers $\mu_k$ with

| Condition | Statement |
| --- | --- |
| Stationarity | $\nabla f(X^*)+\sum_k\mu_k\nabla g_k(X^*)=\mathbf{0}$ |
| Primal feasibility | $g_k(X^*)\le0$ |
| Dual feasibility | $\mu_k\ge0$ |
| Complementary slackness | $\mu_k\,g_k(X^*)=0$ |

For convex $f$ and convex $g_k$ (with a constraint qualification such as Slater's condition), the KKT conditions are sufficient and necessary for optimality.

**Example: Facility Constrained to a Line**

Minimize $f(X)=\lVert X-P\rVert^2$ with $P=(4,3)$, subject to $x_1+x_2=2$. Write $h(X)=x_1+x_2-2$.

$$\nabla f=2(x_1-4,\ x_2-3)=\mu(1,1) \;\Rightarrow\; x_1=4+\mu/2,\ x_2=3+\mu/2$$

Substitute into the constraint: $7+\mu=2$, so $\mu=-5$, giving $X^*=(1.5,\ 0.5)$.

**Output**

The constrained optimum is the orthogonal projection of $P$ onto the line, at $(1.5,0.5)$, with distance $\sqrt{(2.5)^2+(2.5)^2}=3.536$. This projection operation underlies "snapping" a computed location to a road or boundary.

#### Projected Gradient Idea

When the feasible set $\mathcal{C}$ is simple (a rectangle, disk, or half-plane), a practical approach is to take a gradient step and then project back onto $\mathcal{C}$:

$$X^{k+1}=\Pi_{\mathcal{C}}\big(X^k-\eta_k\nabla f(X^k)\big)$$

For a rectangle, the projection is coordinate-wise clipping.

### Gradient-Based Algorithms

#### Gradient Descent

$$X^{k+1}=X^k-\eta_k\nabla f(X^k)$$

| Step-size rule | Notes |
| --- | --- |
| Constant $\eta$ | Converges for convex $f$ with $L$-Lipschitz gradient when $\eta\le1/L$ |
| Backtracking line search (Armijo) | Shrinks $\eta$ until sufficient decrease holds |
| Exact line search | Minimizes along the search ray; practical mainly for quadratics |
| Diminishing steps | Used for nonsmooth problems with subgradients |

For the squared-distance objective $g$, the gradient is $L$-Lipschitz with $L=2\sum_iw_i$, so $\eta=1/L$ reaches the centroid in a single step. [Inference] For the Weber objective the gradient is not globally Lipschitz because of the singularities at demand points, which is why a position-dependent step such as Weiszfeld's is attractive.

#### Newton's Method

$$X^{k+1}=X^k-H_f(X^k)^{-1}\nabla f(X^k)$$

Newton's method converges quadratically near a nondegenerate minimizer but requires the Hessian to be invertible (and positive definite for descent). Because the Weber Hessian blows up near demand points and may be singular for collinear data, safeguards or damping are advisable. Behavior depends on the instance.

#### Conditioning

The convergence speed of gradient descent depends on the **condition number** $\kappa=\lambda_{\max}(H)/\lambda_{\min}(H)$ of the Hessian: elongated, narrow contours (large $\kappa$) cause zigzag paths and slow progress.

**Example: One Newton Step on a Quadratic**

For $f(X)=\tfrac12X^\top AX-\mathbf{b}^\top X$ with $A=\begin{pmatrix}2&0\\0&6\end{pmatrix}$ and $\mathbf{b}=(2,6)^\top$, starting at $X^0=(0,0)$:

$$\nabla f(X^0)=AX^0-\mathbf{b}=(-2,-6), \qquad X^1=X^0-A^{-1}(-2,-6)=(1,\ 1)$$

**Output**

Newton's method reaches the exact minimizer $(1,1)$ in one step on a quadratic, whereas fixed-step gradient descent with $\eta=1/6$ would take several iterations because the condition number is $\kappa=3$.

### Process View

```mermaid
flowchart TD
    A["Objective f(X) for facility position X"] --> B{"Is f differentiable<br/>at the current X?"}
    B -- "Yes" --> C["Compute gradient"]
    B -- "No (kink at a demand point)" --> D["Use subgradient or<br/>Weiszfeld safeguard"]
    C --> E{"Gradient near zero?"}
    D --> E
    E -- "Yes" --> F["Check Hessian / convexity"]
    E -- "No" --> G["Update X:<br/>gradient step, Newton, or Weiszfeld"]
    G --> H{"Constraints on X?"}
    H -- "Yes" --> I["Project onto feasible region<br/>or apply KKT"]
    H -- "No" --> B
    I --> B
    F --> J["Convex: global minimum<br/>Otherwise: local, test restarts"]
```

### Visual Summary

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" font-family="Arial, Helvetica, sans-serif">
<title>Gradient and Level Sets of a Weighted Distance Objective (svg_diagram)</title>
<rect x="0" y="0" width="640" height="400" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Gradient and Level Sets of a Weighted Distance Objective (svg_diagram)</text>
<ellipse cx="260" cy="210" rx="170" ry="120" fill="none" stroke="#4a78b5" stroke-width="1.5" />
<ellipse cx="260" cy="210" rx="115" ry="80" fill="none" stroke="#4a78b5" stroke-width="1.5" />
<ellipse cx="260" cy="210" rx="60" ry="42" fill="none" stroke="#4a78b5" stroke-width="1.5" />
<ellipse cx="260" cy="210" rx="22" ry="15" fill="#e8f1fb" stroke="#4a78b5" stroke-width="1.5" />
<circle cx="260" cy="210" r="5" fill="#c0392b" />
<text x="272" y="232" font-size="11" font-weight="bold" fill="#c0392b">Minimizer: gradient = 0</text>
<circle cx="390" cy="130" r="5" fill="#222222" />
<text x="398" y="126" font-size="11" fill="#222222">X (current point)</text>
<line x1="390" y1="130" x2="440" y2="97" stroke="#9a4f9a" stroke-width="2.5" />
<polygon points="440,97 428,98 434,108" fill="#9a4f9a" />
<text x="446" y="94" font-size="11" fill="#5a1f5a">gradient (ascent)</text>
<line x1="390" y1="130" x2="330" y2="170" stroke="#4f9a4f" stroke-width="2.5" />
<polygon points="330,170 342,168 336,158" fill="#4f9a4f" />
<text x="296" y="160" font-size="11" fill="#1f5a1f">descent step</text>
<text x="320" y="375" text-anchor="middle" font-size="11" fill="#555555">Gradient is perpendicular to the contour; descent follows its negative. Schematic, not to scale.</text>
</svg>

### Numerical Implementation

```python
import numpy as np

P = np.array([[0.0, 0.0], [1.0, 0.0], [0.0, 1.0]])
w = np.array([1.0, 1.0, 1.0])

def weber_value(X):
    return float(np.sum(w * np.linalg.norm(P - X, axis=1)))

def weber_grad(X):
    diff = X - P
    d = np.linalg.norm(diff, axis=1)
    return (w[:, None] * diff / d[:, None]).sum(axis=0)

def numeric_grad(f, X, h=1e-6):
    g = np.zeros_like(X)
    for k in range(len(X)):
        e = np.zeros_like(X)
        e[k] = h
        g[k] = (f(X + e) - f(X - e)) / (2 * h)   # central difference
    return g

X0 = np.array([1 / 3, 1 / 3])
print(np.round(weber_grad(X0), 3))
print(np.round(numeric_grad(weber_value, X0), 3))

# Gradient descent with the Weiszfeld step size 1/s_k.
X = X0.copy()
for _ in range(200):
    d = np.linalg.norm(P - X, axis=1)
    if np.any(d < 1e-12):
        break
    s = np.sum(w / d)
    X = X - weber_grad(X) / s
print(np.round(X, 3), round(weber_value(X), 3))
```

Expected printed output (hand-verified: the analytic gradient matches the table above, and the iteration converges to the Fermat point with total distance approximately $1.932$):



```
[0.26 0.26]
[0.26 0.26]
[0.211 0.211] 1.932
```

Exact digits may differ slightly with NumPy version and tolerance settings.

### Common Pitfalls

- **Dividing by zero at demand points:** the gradient of the Euclidean distance is undefined at $X=P_i$; guard iterations or use subgradients.
- **Assuming a stationary point is a minimum:** check the Hessian or use convexity; maximization-type location models have many non-minimizing stationary points.
- **Confusing squared and unsquared objectives:** the former gives a closed-form centroid, the latter requires iteration.
- **Mismatched units across axes:** gradients and distances mix coordinates, so axes must share consistent units and scale.
- **Ignoring constraints:** an unconstrained optimum may be infeasible; apply projection or KKT conditions.
- **Poor step sizes:** a fixed step that is too large diverges, and one that is too small stalls; use line search or position-dependent steps.
- **Numerical differentiation errors:** finite-difference step size trades truncation against round-off error, and results vary with platform.
- **Treating the Hessian as always positive definite:** for the Weber objective it is only semidefinite along rays and degenerate for collinear demand points.
- **Local versus global:** convex objectives guarantee global optimality, but multi-facility (p-median style continuous) and undesirable-facility objectives are generally non-convex, so multiple starts are advisable.

Numerical behavior of optimization routines varies with the algorithm, tolerance, and implementation, so validate results on small hand-checkable cases.

**Conclusion**

Multivariable calculus turns location objectives into analyzable geometric objects. Partial derivatives and the gradient measure sensitivity and indicate the direction of steepest change; the Hessian and convexity theory determine whether a stationary point is a global minimizer; Lagrange multipliers and KKT conditions handle feasibility restrictions; and subgradients extend the theory to the kinks created by distance functions at demand points. These tools explain why the centroid is exact for squared distance, why the Weber problem requires the Weiszfeld iteration (itself a gradient step with an adaptive step size), and how constrained and nonsmooth variants are analyzed.

**Related Topics**

- Weiszfeld algorithm convergence and singularity handling
- Convex analysis: convex sets, subdifferentials, and duality
- Lagrangian relaxation and KKT conditions in network design
- Newton and quasi-Newton methods for continuous location
- Projected gradient and constrained continuous location
- Non-convex optimization and multi-start strategies for multi-facility problems
- Automatic differentiation and numerical gradient checking
- Taylor expansions and sensitivity analysis of optimal locations