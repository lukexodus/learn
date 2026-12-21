## Convex Sets and Convex Functions


### Overview

Convexity is the structural property that separates tractable optimization problems from intractable ones. A **convex set** contains the straight segment between any two of its points. A **convex function** lies on or below the chord connecting any two points of its graph. When a convex function is minimized over a convex set, every local minimum is a global minimum, first-order conditions are sufficient, and efficient algorithms with convergence guarantees exist.

In facility location, convexity explains why some problems are easy and others are hard:

- The Weber objective $\sum_i w_i \lVert X-P_i\rVert$ is a nonnegative combination of norms, hence convex, so any local minimum is the global minimum.
- The p-center-type objective $\max_i w_i\lVert X-P_i\rVert$ is a pointwise maximum of convex functions, hence convex.
- Coverage disks and rectilinear balls are convex sets, so single-facility feasible regions built from them are convex.
- Maximizing a convex distance function (undesirable facilities) is a non-convex problem whose optima lie on the boundary of the feasible region.
- Discrete opening decisions ($y_j\in\{0,1\}$) make facility location problems non-convex, but their continuous relaxations are convex (linear) programs that supply bounds.

**Key Points**

- Convex set: $\lambda X + (1-\lambda)Y \in C$ for all $X, Y\in C$ and $\lambda\in[0,1]$.
- Convex function: $f(\lambda X+(1-\lambda)Y)\le\lambda f(X)+(1-\lambda)f(Y)$.
- For a convex problem, local optimality implies global optimality.
- Convexity is preserved by intersections, nonnegative sums, pointwise maxima, and composition with affine maps.
- Convexity is a property of the formulation: some non-convex problems can be reformulated into convex ones, and some convex-looking problems lose convexity once integrality is imposed.

### Convex Sets

#### Definition

A set $C\subseteq\mathbb{R}^n$ is **convex** if for all $X,Y\in C$ and all $\lambda\in[0,1]$:

$$\lambda X+(1-\lambda)Y\in C$$

Geometrically, the segment joining any two points of $C$ stays inside $C$.

#### Basic Examples

| Set | Description | Convex? |
| --- | --- | --- |
| Hyperplane | $\{X:\mathbf{a}^\top X=b\}$ | Yes |
| Half-space | $\{X:\mathbf{a}^\top X\le b\}$ | Yes |
| Euclidean ball (disk) | $\{X:\lVert X-C\rVert_2\le R\}$ | Yes |
| Rectilinear ball (diamond) | $\{X:\lVert X-C\rVert_1\le R\}$ | Yes |
| Chebyshev ball (square) | $\{X:\lVert X-C\rVert_\infty\le R\}$ | Yes |
| Polyhedron | $\{X: AX\le\mathbf{b}\}$ | Yes |
| Annulus (ring) | $\{X: r\le\lVert X-C\rVert\le R\}$ with $r>0$ | No |
| Union of two disjoint disks | Two separated coverage regions | No |
| Finite set of $\ge2$ points | Candidate sites $J$ | No |
| Complement of a disk | $\{X:\lVert X-C\rVert\ge R\}$ | No |

The last three rows matter in location science: a discrete candidate set and an exclusion zone (the complement of a disk) are both non-convex, which is why discrete and obnoxious-facility problems are harder.

#### Operations That Preserve Convexity

| Operation | Result |
| --- | --- |
| Intersection of any number of convex sets | Convex |
| Image under an affine map $X\mapsto AX+\mathbf{b}$ | Convex |
| Preimage under an affine map | Convex |
| Minkowski sum $C_1+C_2=\{X+Y: X\in C_1,Y\in C_2\}$ | Convex |
| Cartesian product | Convex |
| Union | Not convex in general |

The intersection rule shows that a feasible region defined by several coverage radii and linear zoning constraints is convex: each constraint $\lVert X-P_i\rVert\le R_i$ defines a convex disk, and their intersection is convex.

#### Convex Combinations, Hulls, and Cones

A **convex combination** of $P_1,\dots,P_m$ is $\sum_i\alpha_iP_i$ with $\alpha_i\ge0$ and $\sum_i\alpha_i=1$. The **convex hull** $\operatorname{conv}(S)$ is the set of all convex combinations of points of $S$; it is the smallest convex set containing $S$. Weighted centroids and every Weiszfeld iterate lie in the convex hull of the demand points.

A **cone** is a set closed under nonnegative scaling. The **conic hull** uses $\alpha_i\ge0$ without the sum-to-one requirement.

[Inference] Carathéodory's theorem states that any point in the convex hull of a set in $\mathbb{R}^n$ is a convex combination of at most $n+1$ points of the set, so in the plane three points suffice.

#### Separation and Supporting Hyperplanes

If $C$ is a closed convex set and $Z\notin C$, there is a hyperplane that strictly separates $Z$ from $C$: a vector $\mathbf{a}$ and a scalar $b$ with $\mathbf{a}^\top Z>b\ge\mathbf{a}^\top X$ for all $X\in C$. At a boundary point $X_0$ of a convex set, a **supporting hyperplane** touches $C$ at $X_0$ with all of $C$ on one side.

**Example: Projection onto a Convex Set**

The Euclidean projection of $Z$ onto a closed convex set $C$ is the unique nearest point $\Pi_C(Z)$. For a disk of radius $R$ centered at $C_0$:

$$\Pi(Z)=\begin{cases}Z & \lVert Z-C_0\rVert\le R\\ C_0+R\,\dfrac{Z-C_0}{\lVert Z-C_0\rVert} & \text{otherwise}\end{cases}$$

For $C_0=(0,0)$, $R=5$, $Z=(6,8)$: $\lVert Z\rVert=10>5$, so $\Pi(Z)=5\cdot(0.6,0.8)=(3,4)$.

**Output**

The projection is $(3,4)$. This is the operation used to push a computed facility location back into a feasible service region, and uniqueness of the projection is a property specific to convex sets.

### Convex Functions

#### Definition

A function $f:\mathbb{R}^n\to\mathbb{R}$ (defined on a convex domain) is **convex** if for all $X,Y$ and $\lambda\in[0,1]$:

$$f(\lambda X+(1-\lambda)Y)\le\lambda f(X)+(1-\lambda)f(Y)$$

It is **strictly convex** if the inequality is strict for $X\neq Y$ and $\lambda\in(0,1)$. It is **concave** if $-f$ is convex. The **epigraph** $\operatorname{epi}f=\{(X,t):t\ge f(X)\}$ is a convex set exactly when $f$ is convex, which links the two concepts.

#### Characterizations

| Test | Condition | Requirement |
| --- | --- | --- |
| Definition (Jensen, two points) | Chord lies above the graph | None |
| First-order | $f(Y)\ge f(X)+\nabla f(X)^\top(Y-X)$ for all $X,Y$ | Differentiable |
| Second-order | $H_f(X)\succeq0$ for all $X$ | Twice differentiable |
| Restriction to lines | $g(t)=f(X+t\mathbf{d})$ convex in $t$ for every $X,\mathbf{d}$ | None |
| Epigraph | $\operatorname{epi}f$ is convex | None |

The first-order condition says a convex function lies above all of its tangent planes. The second-order condition says the Hessian is positive semidefinite everywhere; a positive definite Hessian implies strict convexity, but strict convexity does not require it (for example $f(x)=x^4$ is strictly convex while $f''(0)=0$).

**Jensen's inequality** extends the definition to any convex combination:

$$f\Big(\sum_i\alpha_iX_i\Big)\le\sum_i\alpha_if(X_i)$$

and to expectations, $f(\mathbb{E}[\xi])\le\mathbb{E}[f(\xi)]$. This is the formal source of the "flaw of averages": for convex cost functions, planning with the average scenario underestimates expected cost.

#### Catalog of Convex Functions Used in Location Models

| Function | Convex? | Notes |
| --- | --- | --- |
| Affine $\mathbf{a}^\top X+b$ | Yes (and concave) | Linear transport costs |
| Any norm $\lVert X-P\rVert$ | Yes | Euclidean, rectilinear, Chebyshev, $\ell_p$ with $p\ge1$ |
| Squared Euclidean $\lVert X-P\rVert_2^2$ | Yes (strictly) | Centroid objective |
| $\lVert X-P\rVert_p$ with $0<p<1$ | No | Not a norm; fails the triangle inequality |
| $\max_i f_i(X)$ of convex $f_i$ | Yes | Minimax (p-center type) objectives |
| $\sum_iw_if_i(X)$, $w_i\ge0$ | Yes | Weber, p-median (fixed assignment) |
| $\sum_iw_i\,d(X,S_i)$, distance to a convex set $S_i$ | Yes | Distance-to-region location |
| $-\lVert X-P\rVert$ | No (concave) | Undesirable-facility attraction term |
| Fixed-charge cost $f\cdot\mathbb{1}[x>0]$ | No | Discontinuous at zero |
| Concave economies of scale $x^{a}$, $0<a<1$ | No | Concave cost |
| Negative sum of distances $-\sum w_i\lVert X-P_i\rVert$ | No (concave) | Maxisum objective |

**Example: Verifying Convexity of the Euclidean Norm**

Take $X=(0,0)$ and $Y=(4,0)$ with a reference point $P=(2,3)$ and $\lambda=0.5$. The midpoint is $(2,0)$.

| Quantity | Value |
| --- | --- |
| $f(X)=\lVert X-P\rVert$ | $\sqrt{4+9}=3.606$ |
| $f(Y)=\lVert Y-P\rVert$ | $\sqrt{4+9}=3.606$ |
| Chord value $0.5f(X)+0.5f(Y)$ | $3.606$ |
| $f(\text{midpoint})=\lVert(2,0)-(2,3)\rVert$ | $3$ |

**Output**

The function value at the midpoint ($3$) is below the chord value ($3.606$), consistent with convexity.

#### Operations That Preserve Convexity

| Operation | Condition |
| --- | --- |
| Nonnegative scaling and sums | $\sum_i c_if_i$ with $c_i\ge0$ |
| Pointwise maximum or supremum | $\max_i f_i$ or $\sup_{s}f(\cdot,s)$ |
| Composition with an affine map | $f(AX+\mathbf{b})$ |
| Scalar composition | $\phi(f(X))$ with $\phi$ convex and nondecreasing and $f$ convex |
| Partial minimization | $g(X)=\inf_{Y\in C}f(X,Y)$ with $f$ jointly convex and $C$ convex |
| Perspective | $tf(X/t)$ for $t>0$ |

Partial minimization explains why optimizing recourse decisions over a convex second-stage problem leaves the first-stage expected-cost function convex in its continuous variables. A pointwise minimum of convex functions is generally **not** convex, which is why choosing the best of several facility assignments breaks convexity in the discrete case.

### Optimality Properties of Convex Problems

Consider $\min_{X\in C}f(X)$ with $C$ convex and $f$ convex.

| Property | Statement |
| --- | --- |
| Local equals global | Every local minimizer is a global minimizer |
| Convex solution set | The set of minimizers is convex |
| Uniqueness | If $f$ is strictly convex, the minimizer is unique |
| First-order condition (differentiable $f$) | $X^*$ is optimal iff $\nabla f(X^*)^\top(Y-X^*)\ge0$ for all $Y\in C$ |
| Unconstrained | $X^*$ is optimal iff $\nabla f(X^*)=\mathbf{0}$ |
| Nonsmooth | $X^*$ is optimal iff $\mathbf{0}\in\partial f(X^*)$ (unconstrained) |

#### Proof Sketch: Local Equals Global

Suppose $X^*$ is a local minimizer but some $Y\in C$ has $f(Y)<f(X^*)$. For small $\lambda>0$ the point $Z=(1-\lambda)X^*+\lambda Y$ lies in $C$ and arbitrarily close to $X^*$, and convexity gives $f(Z)\le(1-\lambda)f(X^*)+\lambda f(Y)<f(X^*)$, contradicting local optimality.

#### Subgradients

For a convex $f$, a vector $\mathbf{g}$ is a **subgradient** at $X$ if $f(Y)\ge f(X)+\mathbf{g}^\top(Y-X)$ for all $Y$. The set of all subgradients is the **subdifferential** $\partial f(X)$, which equals $\{\nabla f(X)\}$ where $f$ is differentiable. For $f(X)=\lVert X-P\rVert_2$, $\partial f(P)$ is the closed unit disk. For $f(x)=\lvert x\rvert$, $\partial f(0)=[-1,1]$.

**Example: Convexity Explains Why the Weber Problem Is Easy**

Points $P_1=(0,0)$, $P_2=(1,0)$, $P_3=(0,1)$ with unit weights. Define $F(X)=\sum_i\lVert X-P_i\rVert$.

| Candidate | $F$ value |
| --- | --- |
| Centroid $(1/3,1/3)$ | $1.962$ |
| Fermat point $(0.211,0.211)$ | $1.932$ |
| Vertex $(0,0)$ | $2.000$ |
| Another local test point $(0.3,0.1)$ | $0.316+0.700+0.980\approx1.996$ |

**Output**

Every point tested has value at least $1.932$. Because $F$ is convex, the stationary point at the Fermat point is the global minimizer; no other local minimum can exist, so a descent method started anywhere (with a guard at demand points) converges to it.

### Strong Convexity, Smoothness, and Convergence

Two quantitative refinements control algorithm speed.

| Property | Definition | Consequence |
| --- | --- | --- |
| $\mu$-strong convexity | $f(Y)\ge f(X)+\nabla f(X)^\top(Y-X)+\tfrac\mu2\lVert Y-X\rVert^2$ | Unique minimizer; faster convergence |
| $L$-smoothness | $\lVert\nabla f(X)-\nabla f(Y)\rVert\le L\lVert X-Y\rVert$ | Safe constant step sizes $\eta\le1/L$ |
| Condition number | $\kappa=L/\mu$ | Governs gradient-descent iteration count |

For a twice-differentiable function these correspond to $\mu I\preceq H_f\preceq LI$. For the weighted squared-distance objective, $H=2(\sum_iw_i)I$, so $\mu=L$ and $\kappa=1$, and one gradient step with $\eta=1/L$ reaches the centroid. The unsquared Weber objective is convex but neither globally smooth (it has kinks at demand points) nor strongly convex (its Hessian has a zero eigenvalue along rays), so it needs nonsmooth or adaptive-step methods such as the Weiszfeld iteration.

[Inference] For smooth convex functions, gradient descent with a step of $1/L$ typically attains an objective error decreasing on the order of $1/k$ after $k$ iterations, and a linear (geometric) rate when the function is also strongly convex; exact rates depend on the algorithm variant and problem structure.

### Convexity in Location Models

#### Classification of Standard Models

| Model | Convex? | Reason |
| --- | --- | --- |
| Center of gravity (squared Euclidean) | Convex (strictly) | Sum of strictly convex quadratics |
| Weber problem (single facility) | Convex | Weighted sum of norms |
| Rectilinear single-facility minisum | Convex | Sum of separable absolute values |
| Single-facility minimax (center) | Convex | Maximum of convex distances |
| Multi-facility continuous median (Weber with allocation) | Non-convex | Allocation to the nearest facility is a pointwise minimum |
| Weber with a convex feasible region | Convex | Convex objective over convex set |
| Weber with forbidden regions (obstacles) | Non-convex | Feasible region is the complement of convex sets |
| Maximin or maxisum (undesirable) | Non-convex | Maximizing convex distance functions |
| Discrete p-median, UFLP, CFLP (binary $y_j$) | Non-convex (integer) | Integrality; LP relaxation is convex |
| LP relaxation of UFLP | Convex (linear) | Linear objective, polyhedral constraints |
| Two-stage stochastic location (continuous recourse) | Convex in continuous first-stage variables | Expectation of convex recourse values |

#### The Multi-Facility Non-Convexity

For $p$ facilities with each customer served by the nearest one, the objective is

$$\sum_iw_i\min_{k}\lVert X_k-P_i\rVert$$

The minimum over $k$ of convex functions is not convex, so this multi-Weber problem generally has several local minima. Alternating location-allocation heuristics (Cooper's method) converge to a local minimum that depends on the starting point, which is why multi-start strategies are common. For fixed allocation, each facility's subproblem is a convex single-facility Weber problem.

#### Convex Relaxations

When a problem is non-convex because of integrality, relaxing $y_j\in\{0,1\}$ to $0\le y_j\le1$ gives a convex (linear) problem whose optimum is a lower bound for a minimization problem. Tightening these relaxations (for example, with the strong linking constraints $x_{ij}\le y_j$ rather than the aggregate form) is central to branch-and-bound performance.

**Example: Relaxation Bound on a Tiny UFLP**

Two candidate sites with fixed costs $f_1=f_2=10$; one customer with $c_{11}=2$ and $c_{12}=3$. Binary optimum: open site 1, cost $10+2=12$.

LP relaxation with $x_{11}+x_{12}=1$, $x_{1j}\le y_j$, minimizing $10y_1+10y_2+2x_{11}+3x_{12}$: setting $y_j=x_{1j}$ gives cost $12x_{11}+13x_{12}$, minimized at $x_{11}=1$.

**Output**

The relaxation value is $12$, equal to the integer optimum, so the relaxation is tight on this instance. In general the relaxation bound is only a lower bound, and a gap between it and the best integer solution must be closed by branching or cutting planes.

### Convexity Tests and Recognition Workflow

```mermaid
flowchart TD
    A["Objective f and feasible set C"] --> B{"Is C convex?<br/>(intersection of convex sets,<br/>no integrality, no exclusion zones)"}
    B -- "No" --> C["Non-convex problem:<br/>relax, decompose, or use global methods"]
    B -- "Yes" --> D{"Is f convex?<br/>(sum, max, norm, affine composition)"}
    D -- "No: concave or min of convex" --> C
    D -- "Yes" --> E{"Is f smooth and<br/>strongly convex?"}
    E -- "Yes" --> F["Gradient descent or Newton:<br/>fast, unique minimizer"]
    E -- "Smooth only" --> G["Gradient methods with step 1/L"]
    E -- "Nonsmooth" --> H["Subgradient, Weiszfeld-type,<br/>or conic reformulation"]
    F --> I["Local optimum is global"]
    G --> I
    H --> I
```

#### Practical Convexity Checks

1. **Decompose the objective** into known convex pieces and apply the composition rules.
2. **Check the Hessian** (when it exists) for positive semidefiniteness, via eigenvalues, leading principal minors, or a Cholesky attempt.
3. **Restrict to a line:** if $g(t)=f(X+t\mathbf{d})$ is nonconvex for some $X,\mathbf{d}$, then $f$ is nonconvex.
4. **Numerical probing:** sample random pairs and test the chord inequality. A single violation disproves convexity, but passing samples does not prove it.
5. **Inspect the feasible set:** integer restrictions, equality constraints with nonlinear functions, and exclusion zones usually destroy convexity.

**Example: Detecting Non-Convexity via a Hessian**

For $f(x_1,x_2)=x_1^2-x_2^2$:

$$H=\begin{pmatrix}2&0\\0&-2\end{pmatrix}$$

The eigenvalues are $2$ and $-2$, so the Hessian is indefinite.

**Output**

The function is neither convex nor concave; the origin is a saddle point. Along the $x_2$-axis the function is concave, so the line-restriction test also fails.

### Conic and Convex Reformulations

Some location problems that look nonlinear become standard convex programs when rewritten.

#### Weber Problem as a Second-Order Cone Program

Introduce auxiliary variables $t_i$ for the distances:

$$\min\sum_iw_it_i\quad\text{s.t.}\quad\lVert X-P_i\rVert_2\le t_i\;\;\forall i$$

Each constraint is a second-order cone constraint, so the problem is an SOCP solvable by interior-point methods with polynomial-time guarantees. The same trick converts the minimax objective: minimize $z$ subject to $\lVert X-P_i\rVert_2\le z/w_i$ (or $w_i\lVert X-P_i\rVert_2\le z$).

#### Rectilinear Problems as Linear Programs

For $\sum_iw_i\lVert X-P_i\rVert_1$, introduce $u_i\ge\lvert x_1-a_i\rvert$ and $v_i\ge\lvert x_2-b_i\rvert$ via linear inequalities $-u_i\le x_1-a_i\le u_i$ and $-v_i\le x_2-b_i\le v_i$:

$$\min\sum_iw_i(u_i+v_i)$$

This is a linear program.

#### Smoothing

Replacing $\lVert X-P_i\rVert$ with $\sqrt{\lVert X-P_i\rVert^2+\varepsilon^2}$ yields a smooth convex approximation that avoids the kink at demand points and allows Newton-type methods. The approximation error is bounded by $\varepsilon$ per term. [Inference] Smaller $\varepsilon$ gives a closer approximation but a worse-conditioned Hessian, so a continuation strategy is often used.

### Non-Convexity in Undesirable and Semi-Obnoxious Models

Maximizing a convex function over a convex set is a non-convex problem. A key structural result is that the maximum of a convex function over a compact convex set is attained at an **extreme point** of the set.

**Example: Maxisum on an Interval**

On the segment $[0,10]$ with demand points at $2$ and $5$ and unit weights, maximize $f(x)=\lvert x-2\rvert+\lvert x-5\rvert$.

| $x$ | $f(x)$ |
| --- | --- |
| $0$ | $7$ |
| $3.5$ | $3$ |
| $10$ | $13$ |

**Output**

The maximum $13$ occurs at the endpoint $x=10$, an extreme point of the feasible interval, while the interior point $3.5$ gives the minimum. This is why undesirable-facility problems depend so strongly on how the feasible region is bounded.

Semi-obnoxious attraction-repulsion objectives of the form $\sum_{i\in A}a_i\lVert X-P_i\rVert-\sum_{k\in R}r_kg(\lVert X-P_k\rVert)$ are a difference of convex functions (**DC programs**) when $g$ is convex, so DC programming and branch-and-bound methods apply.

### Visual Summary

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 360" width="700" height="360" font-family="Arial, Helvetica, sans-serif">
<title>Convex Versus Non-Convex Sets and Functions (svg_diagram)</title>
<rect x="0" y="0" width="700" height="360" fill="#ffffff" />
<text x="350" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Convex Versus Non-Convex Sets and Functions (svg_diagram)</text>
<ellipse cx="120" cy="120" rx="75" ry="55" fill="#e8f1fb" stroke="#4a78b5" stroke-width="2" />
<circle cx="90" cy="110" r="4" fill="#222222" />
<circle cx="150" cy="135" r="4" fill="#222222" />
<line x1="90" y1="110" x2="150" y2="135" stroke="#4f9a4f" stroke-width="2" />
<text x="120" y="205" text-anchor="middle" font-size="12" font-weight="bold" fill="#1d3c66">Convex set</text>
<text x="120" y="222" text-anchor="middle" font-size="11" fill="#222222">segment stays inside</text>
<path d="M 300 70 L 380 70 L 380 100 L 335 100 L 335 140 L 380 140 L 380 170 L 300 170 Z" fill="#f6e9f6" stroke="#9a4f9a" stroke-width="2" />
<circle cx="370" cy="85" r="4" fill="#222222" />
<circle cx="370" cy="155" r="4" fill="#222222" />
<line x1="370" y1="85" x2="370" y2="155" stroke="#c0392b" stroke-width="2" />
<text x="340" y="205" text-anchor="middle" font-size="12" font-weight="bold" fill="#5a1f5a">Non-convex set</text>
<text x="340" y="222" text-anchor="middle" font-size="11" fill="#222222">segment leaves the set</text>
<line x1="470" y1="260" x2="690" y2="260" stroke="#444444" stroke-width="1.5" />
<path d="M 490 100 Q 580 250 670 100" fill="none" stroke="#4a78b5" stroke-width="2.5" />
<line x1="510" y1="130" x2="650" y2="130" stroke="#4f9a4f" stroke-width="2" stroke-dasharray="5,3" />
<circle cx="510" cy="130" r="4" fill="#222222" />
<circle cx="650" cy="130" r="4" fill="#222222" />
<text x="580" y="285" text-anchor="middle" font-size="12" font-weight="bold" fill="#1d3c66">Convex function</text>
<text x="580" y="302" text-anchor="middle" font-size="11" fill="#222222">chord lies above the graph</text>
<text x="350" y="340" text-anchor="middle" font-size="11" fill="#555555">Schematic illustrations, not to scale</text>
</svg>

### Numerical Implementation

```python
import numpy as np

rng = np.random.default_rng(0)

P = np.array([[0.0, 0.0], [1.0, 0.0], [0.0, 1.0]])
w = np.ones(3)

def weber(X):
    return float(np.sum(w * np.linalg.norm(P - X, axis=1)))

def squared(X):
    return float(np.sum(w * np.sum((P - X) ** 2, axis=1)))

def concave_example(X):          # negative sum of distances (maxisum-type)
    return -weber(X)

def is_convex_on_samples(f, trials=2000, box=(-2.0, 3.0)):
    """Return False if any sampled pair violates the chord inequality."""
    for _ in range(trials):
        X = rng.uniform(*box, size=2)
        Y = rng.uniform(*box, size=2)
        lam = rng.uniform()
        lhs = f(lam * X + (1 - lam) * Y)
        rhs = lam * f(X) + (1 - lam) * f(Y)
        if lhs > rhs + 1e-9:
            return False
    return True

def project_disk(Z, C, R):
    d = np.linalg.norm(Z - C)
    return Z if d <= R else C + R * (Z - C) / d

print(is_convex_on_samples(weber))
print(is_convex_on_samples(squared))
print(is_convex_on_samples(concave_example))
print(project_disk(np.array([6.0, 8.0]), np.array([0.0, 0.0]), 5.0))
```

Expected printed output (the two convex objectives pass every sampled chord test, the concave one fails almost surely, and the projection matches the worked example):



```
True
True
False
[3. 4.]
```

Sampling can only refute convexity, never prove it, and the random draws depend on the seed and NumPy version, so the boolean results are expected rather than guaranteed.

### Common Pitfalls

- **Assuming a sum of convex functions with negative weights is convex:** nonnegative weights are required; a negative weight can destroy convexity, as in attraction-repulsion models.
- **Confusing the minimum and the maximum of convex functions:** the pointwise maximum preserves convexity, but the pointwise minimum does not, which is the source of the multi-facility non-convexity.
- **Treating a discrete candidate set as convex:** a finite set of sites is non-convex, so the convex theory applies only to its relaxation.
- **Equating "unique stationary point" with a minimum for non-convex objectives:** convexity is what turns stationarity into global optimality.
- **Assuming strict convexity from convexity:** a single Euclidean distance is not strictly convex along rays; uniqueness of the Weber solution needs non-collinear demand points.
- **Ignoring the feasible set:** a convex objective over a non-convex region (for example, with forbidden zones) remains a non-convex problem.
- **Applying gradient formulas at kinks:** at nondifferentiable points use subgradients or smoothing.
- **Verifying convexity only numerically:** random sampling can miss narrow violations; prefer analytic composition rules or Hessian checks.
- **Using the wrong power of distance:** $\lVert X-P\rVert^p$ is convex for $p\ge1$, whereas $p<1$ is not convex, and results can change sharply with $p$.

Behavior of solvers and numerical convexity checks varies with implementation, tolerance, and instance structure, so validate on small hand-checkable cases.

**Conclusion**

Convex sets and convex functions determine which facility location problems can be solved reliably. Squared-distance, Weber, rectilinear, and single-facility minimax objectives are convex, so local optima are global and efficient algorithms with guarantees apply, often after a conic or linear reformulation. Discrete opening decisions, multi-facility allocation, forbidden regions, and undesirable-facility objectives break convexity, and the standard responses are convex relaxations for bounds, alternating heuristics with multiple starts, extreme-point and DC-programming arguments, and global optimization. Recognizing which side of the convexity boundary a model falls on is therefore the first step in choosing a solution method.

**Related Topics**

- Subdifferentials and convex analysis
- Second-order cone programming and conic reformulations
- Lagrangian duality and KKT conditions
- Linear programming relaxations and integrality gaps
- DC programming and global optimization for non-convex location
- Location-allocation heuristics and multi-start methods
- Projected gradient and proximal methods
- Convex hulls, Voronoi diagrams, and computational geometry