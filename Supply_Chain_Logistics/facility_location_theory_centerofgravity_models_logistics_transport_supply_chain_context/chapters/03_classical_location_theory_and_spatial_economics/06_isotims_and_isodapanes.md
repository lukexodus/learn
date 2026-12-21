## Isotims and Isodapanes

### Overview

Weber's least-cost location theory uses two families of contour lines to turn the transport-cost minimum into a map of **how costly it is to be somewhere else**:

- An **isotim** is a locus of equal transport cost for a *single* flow (one input or the product). Isotims are the building blocks of the cost surface.
- An **isodapane** is a locus of equal *additional* total transport cost relative to the least-cost point. Isodapanes are the tool for testing whether a cheaper-labor site or an agglomeration site can overcome its transport penalty.

The underlying problem is the **Weber problem**. Given fixed points $P_i$ (input sources and markets) with effective weights $w_i=t_i m_i$ (transport rate times tonnage per unit of product), the transport cost of a plant at $X$ is:

$$C(X)=\sum_{i} w_i\,\lVert X-P_i\rVert$$

This function is convex, and strictly convex when the points are not collinear. It therefore has a unique minimizer $X^*$ with $C^*=C(X^*)$.

**Key Points**

- Isotims are per-flow contours. Isodapanes are total-cost contours, expressed as the excess over $C^*$.
- With linear rates on an isotropic plane, isotims are circles and isodapanes are nested, closed, **convex** curves around $X^*$.
- The isodapane value at any site equals the sum of the changes in each flow's isotim value between $X^*$ and that site.
- The **critical isodapane** is the contour whose value equals an available saving (labor or agglomeration). Sites strictly inside it are profitable alternatives.
- Convexity breaks under tapering rates or terminal costs, so isodapanes can become non-convex or disconnected.

### Isotims

**Definition.** For flow $i$ with cost function $c_i(X)=w_i\lVert X-P_i\rVert$, the isotim of value $c$ is:

$$\mathcal{I}_i(c)=\{X:\; w_i\lVert X-P_i\rVert=c\}$$

With Euclidean distance and a linear rate, this is a circle centered at $P_i$ with radius $c/w_i$.

**Spacing property.** Consecutive isotims of equal cost step $\Delta c$ are $\Delta c/w_i$ apart. Heavier or costlier-to-ship flows have tighter isotims, because moving a given distance changes their cost faster.

**Example**

Three flows have effective weights $w=5$ (at $P_1$), $w=5$ (at $P_2$) and $w=6$ (at $P_3$). The radius of each isotim for a given cost is:

| Flow | $w$ | Radius at cost 12 | Radius at cost 24 | Radius at cost 36 |
| --- | --- | --- | --- | --- |
| $P_1$, $P_2$ | 5 | 2.40 | 4.80 | 7.20 |
| $P_3$ | 6 | 2.00 | 4.00 | 6.00 |

**Isotim shape under other assumptions**

| Assumption | Isotim shape | Note |
| --- | --- | --- |
| Euclidean distance, linear rate | Circles around $P_i$ | Radius $c/w_i$ |
| Rectilinear (Manhattan) distance | Diamonds (squares rotated 45°) | Level sets of the $\ell_1$ norm |
| Tapering (concave) rate $f_i(d)$ | Circles with widening spacing | Radius $f_i^{-1}(c)$, spacing $\Delta c/f_i'(r)$ grows with $r$ |
| Terminal cost $T_i$ at the origin | No isotims for $c<T_i$ | Cost jumps from 0 to $T_i$ immediately off the point |
| Network or corridor-dependent rates | Elongated along fast corridors | Resemble travel-time isochrones |

### Total Cost and Weber's Isovectors

Total cost is the sum of per-flow isotim values at a site:

$$C(X)=\sum_i c_i(X)$$

Weber's graphical method draws the isotim circles of every flow at a common cost step. Each cell of the resulting grid is labeled with the sum of the isotim values that bound it. Joining points of equal sum gives **isovectors**, the contours of total transport cost.

**Terminology note.** Texts differ on the word *isodapane*. Some use it for the contours of total cost (Weber's isovectors), and others for the contours of the **excess** over the minimum. The two families are the same curves with labels shifted by the constant $C^*$. This reference uses the excess definition.

### Isodapanes

**Definition.** The additional transport cost of site $X$ is:

$$\Delta C(X)=C(X)-C(X^*)\;\ge\;0$$

The isodapane of value $\delta$ is the contour $\{X:\Delta C(X)=\delta\}$, and the region it encloses is the sublevel set $\{X:\Delta C(X)\le\delta\}$.

**Decomposition by flow.** Because $C$ is a sum, the excess splits by flow:

$$\Delta C(X)=\sum_i w_i\big(\lVert X-P_i\rVert-\lVert X^*-P_i\rVert\big)$$

Each term is the change in that flow's isotim value between $X^*$ and $X$. Terms can be negative (moving toward $P_i$ saves cost on that flow), but their sum is never negative.

**Properties (linear rates, Euclidean distance)**

1. $\Delta C(X^*)=0$, and the zero-level isodapane is the single point $X^*$.
2. Isodapanes are **nested**. Larger $\delta$ encloses smaller $\delta$.
3. Each enclosed region is **convex**, because it is a sublevel set of a convex function.
4. $\Delta C(X)\le W\lVert X-X^*\rVert$ with $W=\sum_i w_i$, since each distance term is 1-Lipschitz. The isodapane of value $\delta$ therefore always encloses the disc of radius $\delta/W$ around $X^*$. This bound is valid but loose.
5. The gradient is $\nabla C(X)=\sum_i w_i\mathbf u_i(X)$, where $\mathbf u_i$ is the unit vector from $X$ toward $P_i$ pointing away from... specifically, $\mathbf u_i=(X-P_i)/\lVert X-P_i\rVert$. Contours are crowded where $\lVert\nabla C\rVert$ is large and spread out where it is small.
6. If $X^*$ is a vertex (the plant sits exactly at some $P_k$), the cost surface has a kink there. The isodapanes are then not smooth at $X^*$, and the quadratic approximation below does not apply.

### Local Shape: The Quadratic Approximation

At an interior optimum (where $X^*\ne P_i$ for all $i$ and $\nabla C(X^*)=\mathbf 0$), the second-order Taylor expansion gives:

$$\Delta C(X^*+h)\approx\tfrac12\,h^\top H\,h,\qquad H=\sum_i\frac{w_i}{d_i}\big(I-\mathbf u_i\mathbf u_i^\top\big)$$

Here $d_i=\lVert X^*-P_i\rVert$ and $\mathbf u_i$ points from $X^*$ toward $P_i$. Each term is the curvature of flow $i$ perpendicular to its own ray. $H$ is positive definite when the points are not collinear.

Small isodapanes are therefore approximately **ellipses** $h^\top Hh=2\delta$, with semi-axes $\sqrt{2\delta/\lambda_k}$ along the eigenvectors of $H$ ($\lambda_k$ the eigenvalues). The approximation degrades as $\delta$ grows, because higher-order terms make the contours asymmetric.

### Worked Example

**Example**

Two material sources and a market have these positions and effective weights, with cost in units per batch:

- $P_1=(-6,0)$, $w_1=5$
- $P_2=(6,0)$, $w_2=5$
- $P_3=(0,8)$, $w_3=6$

**Step 1: Least-cost point.** By symmetry $X^*=(0,y)$. The first-order condition $\dfrac{10y}{\sqrt{36+y^2}}\cdot(-1)\ldots$ is most easily verified by force balance. At $X^*=(0,4.5)$ the distances are $d_1=d_2=7.5$ and $d_3=3.5$, and the unit vectors are $(-0.8,-0.6)$, $(0.8,-0.6)$ and $(0,1)$:

$$5(-0.8,-0.6)+5(0.8,-0.6)+6(0,1)=(0,0)\;\checkmark$$



$$C^*=5(7.5)+5(7.5)+6(3.5)=96$$

**Step 2: Local ellipse.** With $\mathbf u_1=(-0.8,-0.6)$, $\mathbf u_2=(0.8,-0.6)$ and $\mathbf u_3=(0,1)$:

$$H=\tfrac{2}{3}\begin{pmatrix}0.72&0\\0&1.28\end{pmatrix}+\tfrac{6}{3.5}\begin{pmatrix}1&0\\0&0\end{pmatrix}\approx\begin{pmatrix}2.194&0\\0&0.853\end{pmatrix}$$

The near-optimal region is narrow in $x$ (high curvature, driven by the market flow) and elongated in $y$.

**Step 3: Isodapane for $\delta=1$.** The quadratic approximation and the exact contour (found by solving $C(X)=97$ numerically) differ in detail:

| Direction from $X^*$ | Quadratic ellipse | Exact contour |
| --- | --- | --- |
| Along $x$ (each side) | $\pm0.95$ | $\pm0.96$ |
| Along $y$, upward | $+1.53$ | $+1.63$ |
| Along $y$, downward | $-1.53$ | $-1.44$ |

The ellipse is symmetric by construction, while the exact contour is already asymmetric in $y$.

**Step 4: Isodapane for $\delta=24$.** Setting $C(X)=120$:

- On the axis $x=0$: $10\sqrt{36+y^2}+6(8-y)=120$ reduces to $4y^2-54y-99=0$, so $y=\dfrac{54\pm\sqrt{4500}}{8}$, giving $y\approx15.14$ and $y\approx-1.64$.
- On the line $y=4.5$: the contour crosses at $x\approx\pm5.11$ (numerical root).
- On the line $y=0$: the contour passes exactly through $(\pm6,0)$, since $C(6,0)=5(12)+5(0)+6(10)=120$.

**Step 5: Flow decomposition at $(6,0)$.**

| Flow | Cost at $X^*$ | Cost at $(6,0)$ | Change |
| --- | --- | --- | --- |
| $P_1$ | $5(7.5)=37.5$ | $5(12)=60$ | $+22.5$ |
| $P_2$ | $5(7.5)=37.5$ | $5(0)=0$ | $-37.5$ |
| $P_3$ | $6(3.5)=21$ | $6(10)=60$ | $+39$ |
| **Total** | 96 | 120 | **+24** |

The sum of per-flow isotim changes equals the isodapane value, $22.5-37.5+39=24$.

(svg_diagram) of the isotims of the market flow and two isodapanes, with the $\delta=24$ contour drawn through the computed boundary points as a straight-edged polygon:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 420 410" width="420" height="410" role="img" font-family="sans-serif">
<title>Isotims and isodapanes around the least-cost point (svg_diagram)</title>
<text x="210" y="18" text-anchor="middle" font-size="14" fill="currentColor">Isotims and Isodapanes (svg_diagram)</text>
<circle cx="210" cy="196" r="36" fill="none" stroke="#888" stroke-width="1" stroke-dasharray="4,3" />
<circle cx="210" cy="196" r="72" fill="none" stroke="#888" stroke-width="1" stroke-dasharray="4,3" />
<circle cx="210" cy="196" r="108" fill="none" stroke="#888" stroke-width="1" stroke-dasharray="4,3" />
<text x="248" y="196" font-size="10" fill="currentColor">12</text>
<text x="284" y="196" font-size="10" fill="currentColor">24</text>
<text x="320" y="196" font-size="10" fill="currentColor">36</text>
<polygon points="210,67.6 301.9,259 318,340 210,369.4 102,340 118.1,259" fill="none" stroke="#c0392b" stroke-width="2" stroke-linejoin="round" />
<text x="268" y="92" font-size="11" fill="#c0392b">isodapane δ = 24</text>
<ellipse cx="210" cy="257.3" rx="17.3" ry="27.6" fill="none" stroke="#2a7ab0" stroke-width="2" />
<text x="232" y="300" font-size="11" fill="#2a7ab0">δ = 1</text>
<circle cx="102" cy="340" r="6" fill="#2a7ab0" />
<circle cx="318" cy="340" r="6" fill="#2a7ab0" />
<circle cx="210" cy="196" r="6" fill="#c0392b" />
<circle cx="210" cy="259" r="5" fill="#27ae60" />
<text x="94" y="362" text-anchor="end" font-size="11" fill="currentColor">P1 (-6, 0), w=5</text>
<text x="326" y="362" font-size="11" fill="currentColor">P2 (6, 0), w=5</text>
<text x="222" y="190" font-size="11" fill="currentColor">P3 market (0, 8), w=6</text>
<text x="222" y="252" font-size="11" fill="currentColor">X* (0, 4.5)</text>
<text x="210" y="396" text-anchor="middle" font-size="10" fill="currentColor">dashed: isotims of P3 at costs 12, 24, 36 | solid: isodapanes</text>
</svg>

### Critical Isodapanes and Deviation Decisions

Weber's location procedure first finds the least-transport-cost point $X^*$, then asks whether a **deviating factor** can pay for the extra transport cost.

**Labor orientation.** Let $\ell_0$ be the labor cost per unit of output at $X^*$, and $\ell_S$ the labor cost at a candidate site $S$. The saving is $s_S=\ell_0-\ell_S$. The **critical isodapane** for that saving is the contour with $\delta^*=s_S$. A site is attractive if and only if it lies strictly inside it:

$$\Delta C(S)<s_S\quad\Longleftrightarrow\quad N(S)=s_S-\Delta C(S)>0$$

With several candidate sites, the plant moves to the site with the largest positive net advantage $N(S)$, and stays at $X^*$ if none is positive.

**Example**

Take $\ell_0=100$ at $X^*$ and three candidate labor sites:

| Site | Location | $\Delta C$ | Labor cost | Saving | Net $N$ | Total cost (transport + labor) |
| --- | --- | --- | --- | --- | --- | --- |
| $X^*$ | $(0,4.5)$ | 0 | 100 | 0 | 0 | $96+100=196.00$ |
| A | $(6,0)$ | 24.00 | 70 | 30 | **+6.00** | $120+70=190.00$ |
| B | $(0,-1)$ | 18.83 | 85 | 15 | -3.83 | $114.83+85=199.83$ |
| C | $(-3,2)$ | 8.37 | 90 | 10 | +1.63 | $104.37+90=194.37$ |

Sites A and C lie inside their critical isodapanes, and B lies outside. A wins even though C is closer to $X^*$, because its saving exceeds its transport penalty by the most. If the saving at A were only 20, it would lie outside its critical isodapane (24 > 20) and the plant would stay at $X^*$.

**Agglomeration.** Let $a_i$ be firm $i$'s saving from joining a cluster at site $Q$. The firm's **critical isodapane region** is:

$$R_i=\{X:\;\Delta C_i(X)\le a_i\}$$

where $\Delta C_i$ is measured against that firm's own transport optimum $X_i^*$. A cluster at $Q$ is feasible for a set of firms if $Q\in\bigcap_i R_i$. Each $R_i$ is convex under linear rates, so the intersection is convex. The savings $a_i$ generally depend on cluster size, so stability should be checked for the cluster as formed. Where congestion costs exceed the benefits, **deglomeration** pushes firms out of the cluster.

**Combined deviation.** With both a labor saving and an agglomeration saving at a site $S$, the rule becomes:

$$\sum(\text{savings at }S)>\Delta C(S)$$

### Isodapanes as a Site-Selection Tolerance

Because the cost surface is flat near $X^*$, an isodapane also acts as a **tolerance region**. A practical heuristic is to set $\delta$ to an acceptable cost penalty (for example 1% of $C^*$) and shortlist every candidate site inside that contour. In the worked example, $1\%$ of $C^*$ is $0.96$, close to the $\delta=1$ contour. The near-optimal region spans only about 1.9 units in $x$ but about 3.1 units in $y$, in a plane where the sources are 12 units apart. Within that region, land cost, labor, permitting and agglomeration can decide.

### Computation

The script finds $X^*$ with Weiszfeld's iteration $X^{(k+1)}=\sum_i (w_iP_i/d_i)\big/\sum_i (w_i/d_i)$, locates isodapane boundary points along rays by bisection, and evaluates the labor-site decision rule. Bisection along a ray is valid because $\Delta C$ is nondecreasing along any ray leaving the minimizer of a convex function.

```python
import numpy as np

P = np.array([(-6.0, 0.0), (6.0, 0.0), (0.0, 8.0)])
w = np.array([5.0, 5.0, 6.0])

def cost(X):
    return float((w * np.linalg.norm(P - np.asarray(X, float), axis=1)).sum())

def weiszfeld(tol=1e-12, max_iter=10000):
    x = (w[:, None] * P).sum(0) / w.sum()          # start at weighted centroid
    for _ in range(max_iter):
        d = np.linalg.norm(P - x, axis=1)
        x_new = (w[:, None] * P / d[:, None]).sum(0) / (w / d).sum()
        if np.linalg.norm(x_new - x) < tol:
            return x_new
        x = x_new
    return x

x_star = weiszfeld()
c_star = cost(x_star)

def isotim_radius(i, c):
    """Radius of the isotim of value c around point i (linear rate)."""
    return c / w[i]

def boundary(direction, delta, r_hi=100.0):
    """Point where the isodapane of value delta crosses a ray from X*."""
    v = np.asarray(direction, float)
    v = v / np.linalg.norm(v)
    lo, hi = 0.0, r_hi
    for _ in range(200):
        mid = 0.5 * (lo + hi)
        if cost(x_star + mid * v) - c_star < delta:
            lo = mid
        else:
            hi = mid
    r = 0.5 * (lo + hi)
    return x_star + r * v, r

print(f"X* = ({x_star[0] + 0.0:.4f}, {x_star[1]:.4f})   C* = {c_star:.4f}")
for name, v in [("up", (0, 1)), ("down", (0, -1)), ("right", (1, 0)), ("left", (-1, 0))]:
    pt, r = boundary(v, 24.0)
    print(f"{name:<5} point=({pt[0] + 0.0:.2f}, {pt[1]:.2f})  radius={r:.2f}")

# Labor-site decision: site -> (location, labor saving relative to X*)
sites = {"A": ((6, 0), 30.0), "B": ((0, -1), 15.0), "C": ((-3, 2), 10.0)}
results = []
for name, (X, saving) in sites.items():
    dc = cost(X) - c_star
    net = saving - dc
    results.append((name, net))
    print(f"{name}  dC={dc:.2f}  saving={saving:.1f}  net={net:+.2f}  inside={dc <= saving}")

best = max(results, key=lambda r: r[1])
print(f"best site: {best[0]} (net {best[1]:+.2f})" if best[1] > 0 else "stay at X*")
```

**Output**

```plaintext
X* = (0.0000, 4.5000)   C* = 96.0000
up    point=(0.00, 15.14)  radius=10.64
down  point=(0.00, -1.64)  radius=6.14
right point=(5.11, 4.50)  radius=5.11
left  point=(-5.11, 4.50)  radius=5.11
A  dC=24.00  saving=30.0  net=+6.00  inside=True
B  dC=18.83  saving=15.0  net=-3.83  inside=False
C  dC=8.37  saving=10.0  net=+1.63  inside=True
best site: A (net +6.00)
```

Exact digits depend on the NumPy version and the tolerance. Weiszfeld's iteration divides by zero if an iterate lands exactly on a data point, which does not occur in this configuration but would need the Vardi–Zhang modification in general.

### Decision Flow

```mermaid
flowchart TD
    A["Define flows, effective weights and positions"] --> B["Find least-cost point X* (force balance or Weiszfeld)"]
    B --> C["Compute C* and the excess cost surface"]
    C --> D["Draw isodapanes around X*"]
    D --> E["Identify candidate sites with labor or agglomeration savings"]
    E --> F{"For each site: saving greater than excess cost?"}
    F -- "Inside critical isodapane" --> G["Site is a profitable deviation"]
    F -- "Outside critical isodapane" --> H["Site is rejected"]
    G --> I["Choose the site with the largest net advantage"]
    H --> J{"Any site accepted?"}
    I --> K["Final plant location"]
    J -- "No" --> L["Stay at X*"]
    J -- "Yes" --> I
```

### Limitations

- **Convexity depends on linear rates.** Tapering (concave) rates and terminal costs can make the cost surface non-convex, so isodapanes may be non-convex or disconnected and the optimum tends to shift to the points $P_i$ or to break-of-bulk nodes. The nested, convex picture above then does not hold.
- **Isotropic plane.** Real transport networks, barriers and congestion distort isotims away from circles, and isodapane shapes distort with them.
- **Fixed weights and rates.** The contours are computed for one set of input coefficients and rates. Changes in either shift every contour, so sensitivity analysis is needed.
- **Savings treated as location-independent constants.** Labor and agglomeration savings are modeled as fixed amounts at point sites. In practice wages respond to a plant's own hiring, and agglomeration benefits depend on cluster size.
- **Local approximation only.** The ellipse from the Hessian is accurate near $X^*$ and loses fidelity as $\delta$ grows, as the $\delta=1$ comparison shows.
- **Cost minimization only.** Demand, revenue and market-area competition are outside the model.

**Conclusion**

Isotims decompose the transport-cost problem into per-flow contours, and isodapanes aggregate them into a map of the penalty for leaving the least-cost point. Under linear rates the isodapanes are nested convex curves, locally elliptical, and the critical isodapane gives an exact test for labor or agglomeration deviations: a site is worth moving to if and only if its saving exceeds its additional transport cost. The same contours also show how flat the cost surface is around the optimum, which gives a principled way to shortlist sites when non-transport factors matter.

**Related Topics**

- Weber's location polygon and the Varignon frame
- Weiszfeld's algorithm and the Vardi–Zhang modification
- Labor coefficient and labor orientation in Weber's theory
- Agglomeration economies, cluster stability and deglomeration
- Hessian-based sensitivity analysis of the Weber optimum
- Rectilinear and $\ell_p$ distance variants of isotims
- Tapering rates, terminal costs and break-of-bulk locations (Hoover)
- GIS least-cost surfaces and travel-time isochrones
- Multi-facility location-allocation and Cooper's heuristic