## Block Norms and Polyhedral Gauges

### Overview

A block norm is a norm whose unit ball is a symmetric convex polytope (a "block"). A polyhedral gauge generalizes it by dropping the symmetry requirement, so the distance from $a$ to $b$ may differ from the distance from $b$ to $a$. Both are piecewise-linear distance functions. In facility location they have two uses:

- They model transport systems with a finite set of preferred travel directions, such as road grids with diagonals, rotated street networks, and one-way or current-affected routes.
- They approximate smooth norms such as the Euclidean norm to any desired accuracy.

Their main practical advantage is that location problems built on them reduce to linear programs, with a finite candidate set of optimal sites.

### Gauges (Minkowski Functionals)

Let $B\subset\mathbb{R}^n$ be a convex set containing the origin in its interior. The gauge of $B$ is:

$$\gamma_B(x)=\inf\{\lambda>0:\ x\in\lambda B\}$$

Interpretation: $\gamma_B(x)$ is the factor by which $B$ must be scaled to just reach $x$. The following properties hold for a convex, bounded $B$ with $0\in\mathrm{int}(B)$:

- **Nonnegativity and definiteness:** $\gamma_B(x)\ge0$, with equality only at $x=0$.
- **Positive homogeneity:** $\gamma_B(\alpha x)=\alpha\,\gamma_B(x)$ for $\alpha\ge0$.
- **Subadditivity:** $\gamma_B(x+y)\le\gamma_B(x)+\gamma_B(y)$ (equivalent to convexity of $B$).
- **Unit ball recovery:** $B=\{x:\gamma_B(x)\le1\}$.

If $B$ is also symmetric ($B=-B$), then $\gamma_B(-x)=\gamma_B(x)$ and $\gamma_B$ is a norm. If $B$ is not symmetric, $\gamma_B$ is an asymmetric gauge, and $\gamma_B(x)\ne\gamma_B(-x)$ in general. The associated "distance from $a$ to $b$" is $\gamma_B(b-a)$, which is not a symmetric metric but still satisfies the triangle inequality.

### Polyhedral Gauges and Block Norms

When $B$ is a polytope, the gauge is polyhedral. A polytope has two equivalent descriptions, and each gives a formula for the gauge.

#### Facet Representation (H-representation)

If $B=\{x:\ a_j^\top x\le1,\ j=1,\dots,f\}$ with $0\in\mathrm{int}(B)$, then:

$$\gamma_B(x)=\max_{j=1,\dots,f}\ a_j^\top x$$

The distance is a maximum of linear functions, so it is convex and piecewise linear. For a block norm, facet normals come in pairs $\pm a_j$, giving $\gamma_B(x)=\max_j|a_j^\top x|$ over one member of each pair.

#### Vertex Representation (V-representation)

If $B=\mathrm{conv}\{e_1,\dots,e_K\}$ with $0\in\mathrm{int}(B)$, and $E$ is the matrix whose columns are the vertices $e_k$, then:

$$\gamma_B(x)=\min\Big\{\sum_{k=1}^{K}\lambda_k\ :\ E\lambda=x,\ \lambda\ge0\Big\}$$

Interpretation: each vertex $e_k$ is a displacement achievable at unit cost (one hour of travel, one unit of effort), and $\gamma_B(x)$ is the cheapest way to compose such displacements to reach $x$. The vertex directions are called fundamental directions.

#### Two-Dimensional Cone Decomposition

In the plane, order the vertices counterclockwise as $e_1,\dots,e_K$. Any $x$ lies in a cone spanned by two adjacent vertices, $x=\lambda_ke_k+\lambda_{k+1}e_{k+1}$ with $\lambda\ge0$, and then:

$$\gamma_B(x)=\lambda_k+\lambda_{k+1}$$

On that cone, $\gamma_B$ is linear and equals $a_k^\top x$, where $a_k^\top z=1$ is the line through $e_k$ and $e_{k+1}$.

#### Polarity and Duality

The polar body is $B^\circ=\{a:\ a^\top x\le1\ \ \forall x\in B\}$. For a polytope $B$ with $0$ in its interior:

- The vertices of $B^\circ$ are exactly the facet normals $a_j$ of $B$, and the facets of $B^\circ$ correspond to the vertices $e_k$ of $B$.
- The dual norm of $\gamma_B$ is $\gamma_{B^\circ}$, with $\gamma_{B^\circ}(a)=\max_k a^\top e_k$.

| Norm | Vertices | Facets |
| --- | --- | --- |
| $\ell_1$ in $\mathbb{R}^n$ | $2n$ | $2^n$ |
| $\ell_\infty$ in $\mathbb{R}^n$ | $2^n$ | $2n$ |

The $\ell_1$ and $\ell_\infty$ norms are dual to each other, which explains why their vertex and facet counts are swapped.

### Standard Examples

| Block norm | Unit ball $B$ | Gauge formula | Transport interpretation |
| --- | --- | --- | --- |
| Manhattan ($\ell_1$) | Diamond, vertices $(\pm1,0),(0,\pm1)$ | $\lvert x\rvert+\lvert y\rvert$ | Orthogonal street grid |
| Chebyshev ($\ell_\infty$) | Square, vertices $(\pm1,\pm1)$ | $\max(\lvert x\rvert,\lvert y\rvert)$ | Simultaneous independent axis motion |
| Weighted $\ell_1$ | Stretched diamond | $\alpha\lvert x\rvert+\beta\lvert y\rvert$ | Different cost per unit along each axis |
| Rotated $\ell_1$ (angle $\theta$) | Rotated diamond | $\lvert x\cos\theta+y\sin\theta\rvert+\lvert-x\sin\theta+y\cos\theta\rvert$ | Road grid not aligned with map axes |
| Regular octagonal | Regular octagon about the unit disk | $\max\big(\lvert x\rvert,\lvert y\rvert,\tfrac{\lvert x\rvert+\lvert y\rvert}{\sqrt2}\big)$ | Grid plus diagonals; approximation of Euclidean |
| Asymmetric (1D) | $[-1/s_-,\,1/s_+]$ | $x/s_+$ for $x\ge0$, $\lvert x\rvert/s_-$ for $x<0$ | Different speeds with and against a current or slope |

The octagonal norm has vertices $(\pm1,\pm(\sqrt2-1))$ and $(\pm(\sqrt2-1),\pm1)$, and facet normals at multiples of $45^\circ$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 440 400" width="440" height="400" role="img">
<title>Regular octagonal block norm unit ball with Euclidean disk (svg_diagram)</title>
<text x="220" y="24" text-anchor="middle" font-size="15" fill="currentColor">Octagonal Block Norm Unit Ball (svg_diagram)</text>
<line x1="60" y1="200" x2="380" y2="200" stroke="currentColor" stroke-width="1" opacity="0.5" />
<line x1="220" y1="40" x2="220" y2="360" stroke="currentColor" stroke-width="1" opacity="0.5" />
<circle cx="220" cy="200" r="120" fill="none" stroke="#2e8b57" stroke-width="1.5" stroke-dasharray="6 4" />
<polygon points="340,150.3 269.7,80 170.3,80 100,150.3 100,249.7 170.3,320 269.7,320 340,249.7" fill="none" stroke="#3b7dd8" stroke-width="2.5" />
<g fill="#3b7dd8">
<circle cx="340" cy="150.3" r="4" />
<circle cx="269.7" cy="80" r="4" />
<circle cx="170.3" cy="80" r="4" />
<circle cx="100" cy="150.3" r="4" />
<circle cx="100" cy="249.7" r="4" />
<circle cx="170.3" cy="320" r="4" />
<circle cx="269.7" cy="320" r="4" />
<circle cx="340" cy="249.7" r="4" />
</g>
<text x="346" y="148" font-size="12" fill="currentColor">vertex (1, √2−1)</text>
<text x="274" y="74" font-size="12" fill="currentColor">vertex (√2−1, 1)</text>
<text x="346" y="204" font-size="12" fill="currentColor">facet x = 1</text>
<rect x="30" y="372" width="14" height="4" fill="#3b7dd8" />
<text x="50" y="378" font-size="12" fill="currentColor">octagon: B (blue)</text>
<line x1="190" y1="374" x2="206" y2="374" stroke="#2e8b57" stroke-width="2" stroke-dasharray="4 3" />
<text x="212" y="378" font-size="12" fill="currentColor">unit disk (green, dashed)</text>
</svg>

The disk touches each facet at one point, so the octagon contains the disk and its gauge never exceeds the Euclidean norm.

### Geometry of the Distance Function

#### Unit Moves

With the vertex form, the set of points reachable at cost at most $r$ is $rB$. A trip to $x$ is a sequence of moves along the fundamental directions, and the gauge counts the cheapest total number of unit moves. This gives a direct link between an operational model and the polytope: choose the displacements a vehicle can make per unit of cost, and take their convex hull as $B$.

#### Approximating the Euclidean Norm

A regular $m$-gon circumscribed about the unit disk gives a block norm $\gamma_m$ with:

$$\cos\!\Big(\frac{\pi}{m}\Big)\|x\|_2\le\gamma_m(x)\le\|x\|_2$$

After rescaling by $2/(1+\cos(\pi/m))$, the maximum relative error is $\tan^2\!\big(\tfrac{\pi}{2m}\big)$.

| $m$ (facets) | $\cos(\pi/m)$ | Max relative error after rescaling |
| --- | --- | --- |
| 4 | 0.7071 | 17.2% |
| 6 | 0.8660 | 7.2% |
| 8 | 0.9239 | 4.0% |
| 12 | 0.9659 | 1.7% |
| 16 | 0.9808 | 0.97% |
| 24 | 0.9914 | 0.43% |

More generally, any norm on $\mathbb{R}^n$ can be approximated arbitrarily well by block norms, at the price of more facets.

### Weber Problem with Block Norms

Given demand points $p_1,\dots,p_m$ with weights $w_i>0$, the minisum location problem (Weber problem) is:

$$\min_{x}\ \sum_{i=1}^{m}w_i\,\gamma_B(x-p_i)$$

#### Linear Program (Facet Form)

Introduce $t_i$ as the distance from $x$ to $p_i$:

$$\min\ \sum_i w_it_i\quad\text{s.t.}\quad t_i\ge a_j^\top(x-p_i)\ \ \forall i,\ \forall j$$

This has $n+m$ variables and $m\cdot f$ constraints.

#### Linear Program (Vertex Form)

$$\min\ \sum_i w_i\,\mathbf 1^\top\lambda_i\quad\text{s.t.}\quad x-p_i=E\lambda_i,\ \ \lambda_i\ge0\ \ \forall i$$

Both forms are exact for polyhedral gauges, and either can be solved with a standard LP solver.

#### Intersection-Point Property

For polyhedral gauges, the objective is linear on each cell of the arrangement formed by the lines through every demand point in the fundamental directions (the vertex directions of $B$). It follows that, when an optimal solution exists, one exists at an intersection point of two such lines (or at a demand point). This is the generalization of the weighted-median grid for $\ell_1$, where the fundamental directions are the coordinate axes. The property reduces the problem to a finite candidate set and underlies combinatorial algorithms (primary references: Witzgall 1964; Ward and Wendell 1985; Durier and Michelot 1985; verify bibliographic details before citing).

#### Asymmetric Gauges

With an asymmetric gauge, the direction of travel matters. If the facility sends goods to demand points (cost $\gamma_B(p_i-x)$) and also receives returns (cost $\gamma_B(x-p_i)$), the objective is:

$$\sum_i\Big[w_i^{\text{out}}\gamma_B(p_i-x)+w_i^{\text{in}}\gamma_B(x-p_i)\Big]$$

This is still convex and polyhedral, so the LP approach applies unchanged.

### Workflow

```mermaid
flowchart TD
    A["Identify feasible travel directions and cost per unit move"] --> B{"Is travel symmetric in both directions?"}
    B -- "Yes" --> C["Take B symmetric: block norm"]
    B -- "No" --> D["Take B asymmetric: polyhedral gauge"]
    C --> E["Define unit ball B as a polytope"]
    D --> E
    E --> F["Choose representation: vertices e_k or facet normals a_j"]
    F --> G["Formulate Weber problem as LP"]
    G --> H["Solve LP and extract site x"]
    H --> I["Validate against real network travel times"]
    I --> J{"Error acceptable?"}
    J -- "No" --> K["Add facets or vertices, refit B"]
    K --> E
    J -- "Yes" --> L["Report site and cost"]
```

### Worked Example

**Example**

Five demand points with weights (shipment volumes) and a regular octagonal block norm.

| Point | Coordinates | Weight $w_i$ |
| --- | --- | --- |
| $p_1$ | (2, 8) | 40 |
| $p_2$ | (9, 9) | 25 |
| $p_3$ | (12, 3) | 30 |
| $p_4$ | (5, 1) | 20 |
| $p_5$ | (14, 11) | 35 |

**Distance evaluation.** For the displacement $(3,4)$, the facet form gives:

$$\gamma(3,4)=\max\Big(3,\ 4,\ \tfrac{3+4}{\sqrt2},\ \tfrac{|3-4|}{\sqrt2}\Big)=4.9497$$

The vertex form agrees. The displacement lies in the cone spanned by vertices $(1,\sqrt2-1)$ and $(\sqrt2-1,1)$. Solving $(3,4)=\lambda_1(1,0.4142)+\lambda_2(0.4142,1)$ gives $\lambda_1=1.6213$ and $\lambda_2=3.3284$, with sum $4.9497$. For comparison, the Euclidean distance is 5, the Manhattan distance is 7, and a $30^\circ$-rotated Manhattan grid gives 6.5622.

**Output**

Solving the Weber LP (facet form) for several unit balls:

| Unit ball | Optimal site | Total cost |
| --- | --- | --- |
| $\ell_1$ (diamond) | (9.0000, 8.0000) | 1045.00 |
| Octagon | (8.9645, 8.9142) | 814.81 |
| $\ell_2$ (reference, numerical optimizer) | (8.8532, 7.9567) | 844.93 |
| $\ell_\infty$ (square) | (9.0000, 6.0000) | 720.00 |

**Cross-evaluation.** The octagon cost at the Euclidean optimum is 827.68, which is 1.6% above the octagon optimum. The Euclidean cost at the octagon optimum is 850.52, which is 0.7% above the Euclidean optimum. Rescaling the octagon cost by $2/(1+\cos(\pi/8))=1.0395$ gives about 847.0, within 0.3% of the Euclidean value.

**Key Points**

- The octagon and Euclidean sites differ by about 0.96 distance units, yet the cost penalty from using the wrong one is below 2%. The cost surface is flat near the optimum, so the location is more sensitive to the metric than the cost is.
- The unscaled octagon underestimates Euclidean cost because its unit ball contains the disk. Rescale before comparing absolute costs.
- In this instance, the best point of the intersection arrangement (lines through demand points along the four vertex directions) matched the LP optimum to numerical precision, consistent with the intersection-point property.

### Python Implementation

```python
import numpy as np
from scipy.optimize import linprog

s2 = np.sqrt(2)
t = s2 - 1

# Regular octagon circumscribed about the unit disk
A = np.array([[1, 0], [-1, 0], [0, 1], [0, -1],
              [1/s2, 1/s2], [1/s2, -1/s2], [-1/s2, 1/s2], [-1/s2, -1/s2]])   # facet normals
V = np.array([[1, t], [1, -t], [-1, t], [-1, -t],
              [t, 1], [t, -1], [-t, 1], [-t, -1]])                           # vertices

def gauge_facet(x, A):
    return float(np.max(A @ np.asarray(x, float)))

def gauge_vertex(x, V):
    r = linprog(np.ones(len(V)), A_eq=V.T, b_eq=np.asarray(x, float),
                bounds=(0, None), method="highs")
    return r.fun

def weber_block(pts, w, A):
    """Minimize sum_i w_i * gauge(x - p_i) via the facet-form LP."""
    m = len(pts)
    c = np.concatenate([[0.0, 0.0], w])
    rows, rhs = [], []
    for i in range(m):
        for a in A:
            row = np.zeros(2 + m)
            row[:2] = a
            row[2 + i] = -1.0
            rows.append(row)
            rhs.append(a @ pts[i])
    res = linprog(c, A_ub=np.array(rows), b_ub=np.array(rhs),
                  bounds=[(None, None)] * 2 + [(0, None)] * m, method="highs")
    return res.x[:2], res.fun

pts = np.array([[2, 8], [9, 9], [12, 3], [5, 1], [14, 11]], float)
w = np.array([40, 25, 30, 20, 35], float)

print(gauge_facet((3, 4), A), gauge_vertex((3, 4), V))   # 4.949747 4.949747
x_star, cost = weber_block(pts, w, A)
print(np.round(x_star, 4), round(cost, 4))                # [8.9645 8.9142] 814.8097
```

For an asymmetric gauge, supply an $A$ whose rows are not paired with their negatives, and use $x-p_i$ or $p_i-x$ consistently with the direction of flow. Solver behavior and degenerate-optimum tie-breaking may vary with the solver and version.

### Common Pitfalls

- **Origin not in the interior of $B$:** the gauge can be zero or infinite in some directions, so the formulas above break down. Check that every $a_j^\top0=0<1$ and that the polytope is bounded.
- **Incomplete facet list:** omitting a facet inequality enlarges $B$ and silently reduces the distance. Redundant inequalities are harmless, but missing ones are not.
- **Mismatched unit ball and rescaling:** a circumscribed polygon underestimates Euclidean distance and an inscribed one overestimates it. Rescale, or interpret costs relative to the chosen $B$.
- **Direction conventions with asymmetric gauges:** $\gamma(x-p_i)$ and $\gamma(p_i-x)$ differ. Mixing them up gives a valid but wrong model.
- **Non-unique optima:** the optimal set can be a segment or polygon, especially with few directions. Break ties on secondary criteria such as land cost or access.
- **Fitting $B$ from data:** choosing facet normals to match observed travel times is a max-affine regression, which is non-convex in general [Inference]. Use multiple starts or a fixed candidate set of directions.
- **LP size:** the facet form has $m\cdot f$ constraints. With very fine polygons ($f$ in the hundreds) and thousands of demand points, prefer specialized algorithms or aggregate demand first.
- **Geographic coordinates:** apply block norms in a projected planar coordinate system, not raw latitude and longitude.

**Conclusion**

Block norms and polyhedral gauges describe distance through a polytope $B$: its vertices are the unit-cost moves and its facets give a max-of-linear-functions formula. This makes Weber-type location problems exact linear programs with a finite candidate set. It also allows rotated grids, diagonal connectors, and direction-dependent costs, and it approximates smooth norms to any accuracy at a known facet-count tradeoff.

**Related Topics**

- Weber problem and Weiszfeld algorithm for the Euclidean case
- Minimax (center) location with polyhedral gauges
- Barrier and forbidden-region location models
- Multi-facility location-allocation under block norms
- Asymmetric distances and one-way networks
- Max-affine regression for fitting travel-cost functions
- Dual norms, polar bodies, and support functions
- Circuity factors and network-distance validation