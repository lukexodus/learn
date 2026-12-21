## Launhardt and Weber Least-Cost Industrial Location


### Overview

Least-cost industrial location theory asks where a single plant should be sited to minimize the transport cost of assembling inputs and delivering the finished product. Two contributions define the approach:

- **Wilhelm Launhardt (1882)** formulated the *location triangle*: one plant, two raw-material sources and one market. He solved it with trigonometry and showed that the optimum depends on the weights of the flows, not just on distances.
- **Alfred Weber (1909)** generalized the triangle to a *location figure* (a polygon of $n$ points). He added the *material index*, *locational weight*, *isotims*, *isodapanes*, and the two deviating forces of **labor cost** and **agglomeration**. Weber's mathematical appendix was contributed by the mathematician Georg Pick, and the physical solution method is the **Varignon frame**.

The transport-cost problem is the *Weber problem* (also called the Fermat–Weber problem or the single-facility minisum problem). It is the foundation of modern center-of-gravity and median-based facility siting models.

**Key Points**

- Total transport cost is a weighted sum of Euclidean distances, and it is **convex**, so a unique global optimum exists for non-collinear points.
- The optimum is **not** the weighted centroid. The centroid minimizes squared distances, not distances.
- The material index determines whether the plant is pulled toward materials or toward the market.
- Weber's full theory is hierarchical: first find the transport-cost minimum, then test whether labor savings or agglomeration savings justify deviating from it.

### Core Assumptions

1. A single plant is sited on an **isotropic plane** with uniform transport conditions in all directions.
2. The **locations and quantities** of input sources and the market are fixed and known.
3. Transport cost is **proportional to weight and distance**. Weber measured it in ton-kilometres, and the general form below adds commodity-specific rates.
4. **Input coefficients are fixed**, so there is no substitution between inputs.
5. **Demand is fixed** and the product price is given, so minimizing cost is equivalent to maximizing profit.
6. Labor is available at fixed-cost sites with unlimited supply at the prevailing wage (used in the labor stage).
7. Perfect competition and no land-rent effects.

### Transport Cost Model

Let there be $n$ fixed points $P_i=(x_i,y_i)$. These are input sources and one or more markets. Let $m_i$ be the weight shipped per unit of output between the plant and $P_i$, and $t_i$ the transport rate per unit weight per unit distance. Define the **effective weight**:

$$w_i = t_i \, m_i$$

For a candidate plant location $X=(x,y)$, total transport cost per unit of output is:

$$C(X)=\sum_{i=1}^{n} w_i\, d_i(X), \qquad d_i(X)=\sqrt{(x-x_i)^2+(y-y_i)^2}$$

**Convexity.** Each term $w_i d_i(X)$ is a norm of an affine function, hence convex. The sum is convex, and it is strictly convex unless all points are collinear. This gives a unique minimizer $X^*$ in the non-collinear case.

**First-order condition.** Where $X \ne P_i$ for all $i$:

$$\nabla C(X)=\sum_{i=1}^{n} w_i\,\frac{X-P_i}{d_i(X)}=\mathbf{0}$$

Equivalently, the weighted unit vectors pointing from $X^*$ toward each $P_i$ sum to zero. This is a **force equilibrium**, which is why the physical Varignon analogy works.

### Material Index and Locational Weight

Weber classified inputs by availability and by what happens to their weight during production.

| Input type | Definition | Examples |
| --- | --- | --- |
| **Ubiquities** | Available everywhere at equal cost, so they exert no locational pull | Water, sand, air |
| **Localized pure materials** | Available only at specific sites, and their entire weight passes into the product | Some semi-finished components |
| **Localized gross materials** | Available only at specific sites, and part of their weight is lost in processing | Iron ore, coal, sugar beet |

The **material index (MI)** is:

$$MI=\frac{\text{weight of localized materials}}{\text{weight of finished product}}$$

The **locational weight (LW)** is the total weight moved per unit of product:

$$LW=\frac{\text{weight of localized materials}+\text{weight of finished product}}{\text{weight of finished product}}$$

| MI | Meaning | Single-source orientation |
| --- | --- | --- |
| $MI>1$ | Weight-losing process | Toward the **material source** |
| $MI=1$ | Pure materials only | **Indifferent**, since cost is constant along the source–market segment |
| $MI<1$ | Weight-gaining, with heavy ubiquities added | Toward the **market** |

**Example (MI and LW).** Producing 1 t of product from 2 t of localized ore plus 1 t of ubiquitous sand gives $MI=2/1=2$ and $LW=(2+1)/1=3$. The sand is excluded from both measures because it is ubiquitous.

**Caveat.** MI is a diagnostic for the *one-source, one-market* case. With multiple sources, $MI>1$ does not force the plant onto a material site, because the pull is split among several points (see the worked example).

### Launhardt's Location Triangle

Launhardt's configuration has three points: material sources $P_1, P_2$ and a market $P_3$, with effective weights $w_1,w_2,w_3$. At an interior optimum, the three force vectors $w_i\,\mathbf{u}_i$ (with $\mathbf{u}_i$ the unit vector from $X^*$ to $P_i$) sum to zero, so they form a closed triangle with side lengths $w_1,w_2,w_3$. Applying the law of cosines to that **force triangle** gives the angle conditions at $X^*$, where $\theta_{ij}$ is the angle between the rays from $X^*$ to $P_i$ and $P_j$:

$$\cos\theta_{12}=\frac{w_3^2-w_1^2-w_2^2}{2\,w_1 w_2},\quad
\cos\theta_{13}=\frac{w_2^2-w_1^2-w_3^2}{2\,w_1 w_3},\quad
\cos\theta_{23}=\frac{w_1^2-w_2^2-w_3^2}{2\,w_2 w_3}$$

The optimum lies at the intersection of the circular arcs (loci of constant viewing angle) over the sides of the triangle $P_1P_2P_3$.

**Corner (vertex) solutions.** The force triangle exists only if the weights satisfy the triangle inequality. If one weight dominates, the plant sits on that point:

$$w_i \ge \sum_{j\ne i} w_j \;\Rightarrow\; X^*=P_i$$

More generally, for any $n$, the plant is located at $P_i$ if and only if:

$$\left\lVert \sum_{j\ne i} w_j\,\frac{P_j-P_i}{d_{ij}} \right\rVert \le w_i$$

where $d_{ij}$ is the distance between $P_i$ and $P_j$. Intuitively, no combination of the other pulls can drag the plant away from the heaviest point.

**Special case.** For equal weights, all three angles are $120^\circ$, which is the classical Fermat–Torricelli point.

### Weber's Location Figure and the Varignon Frame

Weber extended the triangle to a **location figure** (*Standortsfigur*), a polygon whose vertices are all input sources and markets. The least-cost point is found with the **Varignon frame**, a mechanical analog computer:

1. Drill a hole in a flat board at each point $P_i$, positioned to scale.
2. Run a string through each hole, with weights hanging beneath the board proportional to $w_i$.
3. Knot the strings together above the board.
4. Release the knot. At equilibrium, the knot rests at $X^*$ because the forces balance.

The frame is a physical realization of $\sum_i w_i\,\mathbf{u}_i=\mathbf{0}$. Real strings have friction and finite hole size, so the physical result is an approximation.

### Worked Example

**Example**

Two raw-material sources and a market are located at:

- $P_1=(-6,0)$ with $w_1=5$ (5 t of material A per batch)
- $P_2=(6,0)$ with $w_2=5$ (5 t of material B per batch)
- $P_3=(0,8)$ with $w_3=6$ (6 t of product per batch)

Assume a uniform rate of 1 cost unit per tonne-km. Then $MI=10/6\approx 1.67$ and $LW=16/6\approx 2.67$. No weight dominates the others, since $6<5+5$, so the optimum is interior.

**Step 1: Angles at the optimum.**

$$\cos\theta_{12}=\frac{36-25-25}{50}=-0.28\Rightarrow\theta_{12}\approx106.26^\circ$$



$$\cos\theta_{13}=\cos\theta_{23}=\frac{25-25-36}{60}=-0.6\Rightarrow\theta_{13}=\theta_{23}\approx126.87^\circ$$

**Step 2: Locate the optimum.** By symmetry, $X^*=(0,y)$. Half of $\theta_{12}$ satisfies $\cos^2\varphi=(1-0.28)/2=0.36$, so $\cos\varphi=0.6$, $\sin\varphi=0.8$, $\tan\varphi=4/3$. The ray to $P_1$ has horizontal run 6, so $y=6/\tan\varphi=4.5$:

$$X^*=(0,\,4.5)$$

**Step 3: Verify force balance.** The distances are $d_1=d_2=\sqrt{36+4.5^2}=7.5$ and $d_3=8-4.5=3.5$. The unit vectors are $(-0.8,-0.6)$, $(0.8,-0.6)$ and $(0,1)$:

$$5(-0.8,-0.6)+5(0.8,-0.6)+6(0,1)=(0,\,-6+6)=(0,0)\ \checkmark$$

**Step 4: Cost comparison.**

| Candidate site | Calculation | Total cost |
| --- | --- | --- |
| Optimum $(0,4.5)$ | $5(7.5)+5(7.5)+6(3.5)$ | **96.00** |
| Market $(0,8)$ | $5(10)+5(10)+6(0)$ | 100.00 |
| Weighted centroid $(0,3)$ | $5(6.708)\cdot 2+6(5)$ | ≈ 97.08 |
| Source $P_1$ $(-6,0)$ | $5(0)+5(12)+6(10)$ | 120.00 |

The weighted centroid $(0,3)$ is close but suboptimal. It minimizes $\sum w_i d_i^2$, not $\sum w_i d_i$.

(svg_diagram) of this configuration, with distances and angles at the optimum:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 420 290" width="420" height="290" role="img" font-family="sans-serif">
<title>Launhardt Location Triangle (svg_diagram)</title>
<text x="210" y="20" text-anchor="middle" font-size="14" fill="currentColor">Launhardt Location Triangle (svg_diagram)</text>
<polygon points="90,250 330,250 210,90" fill="none" stroke="#888" stroke-width="1" stroke-dasharray="5,4" />
<line x1="210" y1="160" x2="90" y2="250" stroke="#2a7ab0" stroke-width="2" />
<line x1="210" y1="160" x2="330" y2="250" stroke="#2a7ab0" stroke-width="2" />
<line x1="210" y1="160" x2="210" y2="90" stroke="#c0392b" stroke-width="2" />
<circle cx="90" cy="250" r="6" fill="#2a7ab0" />
<circle cx="330" cy="250" r="6" fill="#2a7ab0" />
<circle cx="210" cy="90" r="6" fill="#c0392b" />
<circle cx="210" cy="160" r="6" fill="#27ae60" />
<text x="90" y="272" text-anchor="middle" font-size="12" fill="currentColor">P1 (-6, 0), w=5</text>
<text x="330" y="272" text-anchor="middle" font-size="12" fill="currentColor">P2 (6, 0), w=5</text>
<text x="210" y="78" text-anchor="middle" font-size="12" fill="currentColor">P3 market (0, 8), w=6</text>
<text x="222" y="156" font-size="12" fill="currentColor">X* (0, 4.5)</text>
<text x="128" y="196" text-anchor="end" font-size="11" fill="currentColor">d1 = 7.5</text>
<text x="292" y="196" font-size="11" fill="currentColor">d2 = 7.5</text>
<text x="196" y="128" text-anchor="end" font-size="11" fill="currentColor">d3 = 3.5</text>
<text x="210" y="205" text-anchor="middle" font-size="11" fill="currentColor">106.3°</text>
<text x="168" y="140" text-anchor="middle" font-size="11" fill="currentColor">126.9°</text>
<text x="252" y="140" text-anchor="middle" font-size="11" fill="currentColor">126.9°</text>
</svg>

### Computing the Optimum Numerically

For more than three points there is no general closed-form solution, so iterative methods are used. **Weiszfeld's algorithm (1937)** rearranges the first-order condition into a fixed-point iteration:

$$X^{(k+1)}=\frac{\sum_{i=1}^{n} w_i\,P_i / d_i\!\left(X^{(k)}\right)}{\sum_{i=1}^{n} w_i / d_i\!\left(X^{(k)}\right)}$$

Each step is a weighted average of the points, with weights $w_i/d_i$ that favor nearby points. The method is an iteratively reweighted centroid. Starting from the weighted centroid $(0,\,8/3)$ in the worked example, the $y$-coordinate evolves approximately as:

| Iteration | $y$ |
| --- | --- |
| 0 | 2.667 |
| 1 | 3.399 |
| 2 | 3.788 |
| 3 | 4.021 |
| … | → 4.5 |

**Known issue.** If an iterate lands exactly on some $P_i$, the formula divides by zero. The **Vardi–Zhang modification (2000)** handles this case and is used in the implementation below.

```python
import numpy as np

def weiszfeld(points, weights, tol=1e-9, max_iter=10_000):
    """Minimize sum_i w_i * ||X - P_i|| (Euclidean Weber problem).
    Uses the Vardi-Zhang modification when an iterate coincides with a point."""
    P = np.asarray(points, dtype=float)
    w = np.asarray(weights, dtype=float)
    x = (w[:, None] * P).sum(axis=0) / w.sum()   # start at weighted centroid

    for k in range(1, max_iter + 1):
        d = np.linalg.norm(P - x, axis=1)
        mask = d > 1e-12

        if mask.all():
            x_new = (w[:, None] * P / d[:, None]).sum(axis=0) / (w / d).sum()
        else:
            eta = w[~mask].sum()                 # weight located exactly at x
            wm, dm, Pm = w[mask], d[mask], P[mask]
            T = (wm[:, None] * Pm / dm[:, None]).sum(axis=0) / (wm / dm).sum()
            R = (wm[:, None] * (Pm - x) / dm[:, None]).sum(axis=0)
            r = np.linalg.norm(R)
            if r <= eta:                         # optimality test: x is the optimum
                return x, k
            gamma = min(1.0, eta / r)
            x_new = (1 - gamma) * T + gamma * x

        if np.linalg.norm(x_new - x) < tol:
            return x_new, k
        x = x_new
    return x, max_iter

pts = [(-6, 0), (6, 0), (0, 8)]
wts = [5, 5, 6]
x_opt, iters = weiszfeld(pts, wts)
cost = (np.array(wts) * np.linalg.norm(np.array(pts) - x_opt, axis=1)).sum()
print(np.round(x_opt, 4), round(cost, 4))
```

**Output**

```plaintext
[0.  4.5] 96.0
```

Exact formatting and the final digits depend on the NumPy version and the tolerance. Weiszfeld's iteration converges sublinearly in some configurations, so a tight tolerance may require many iterations.

### Distance Metric Sensitivity

The Euclidean assumption is a modeling choice. With **rectilinear** (Manhattan) distance $d_i=|x-x_i|+|y-y_i|$, the problem separates by coordinate. The optimum is the **weighted median** in $x$ and in $y$ independently.

**Example.** For the same data, the $x$-coordinates are $-6$ (weight 5), $0$ (weight 6) and $6$ (weight 5). The cumulative weight reaches half of the total (8 of 16) at $x=0$. The $y$-coordinates are $0$ (total weight 10) and $8$ (weight 6), so the median is $y=0$. The rectilinear optimum is $(0,0)$ with cost $5(6)+5(6)+6(8)=108$. The Euclidean optimum $(0,4.5)$ would cost $126$ under rectilinear distances. The choice of metric can move the optimum substantially, so it should match the actual transport network.

### Isotims and Isodapanes

- **Isotims** are contours of equal transport cost for a *single* input or flow. With a uniform rate on an isotropic plane they are circles around the point $P_i$, with cost $w_i r$ on the circle of radius $r$.
- **Isodapanes** are contours of equal *additional* transport cost relative to the minimum:

$$\Delta C(X)=C(X)-C(X^*)=\delta$$

Isodapanes are closed, nested curves around $X^*$. Because $C$ is convex, each contour encloses a convex region. Isodapanes are the tool for testing whether an alternative site can beat the transport optimum.

### Labor Cost Orientation

Weber treated labor cost differences as the first **deviation** from the transport-cost optimum. Let $\ell_0$ be labor cost per unit of output at the transport optimum, and $\ell_L$ the labor cost per unit of output at a cheap-labor site $L$. The **critical isodapane** is the isodapane whose value equals the labor saving:

$$\delta^*=\ell_0-\ell_L$$

A cheap-labor site is attractive if and only if it lies **inside** the critical isodapane:

$$C(L)-C(X^*) < \ell_0-\ell_L$$

**Example (continuing the worked example).** Take the labor site $L=(6,0)$, i.e. at source $P_2$.

- Transport cost at $L$: $5(12)+5(0)+6(10)=120$.
- Extra transport cost: $120-96=24$.
- If labor costs 100 per batch at $X^*$ and 70 at $L$, the saving is 30. Since $24<30$, the plant relocates to $L$, with a net gain of 6.
- If labor at $L$ cost 80 instead, the saving would be 20 and the plant would stay at $X^*$.

Weber's **labor coefficient** expresses labor intensity in comparable terms: labor cost per unit of product divided by locational weight. Industries with a high coefficient are more likely to be labor-oriented.

### Agglomeration

Agglomeration economies (shared infrastructure, supplier networks, labor pools) are treated as the second deviation. For firm $i$ considering a cluster site $Q$ with agglomeration saving $a_i$ per unit of output:

$$\Delta C_i(Q)\le a_i$$

If the critical isodapanes of several firms **overlap**, clustering in the overlap can be profitable for all of them. The reverse force, **deglomeration**, applies when congestion costs exceed the benefits.

### Weber's Decision Procedure

```mermaid
flowchart TD
    A["Define inputs, market, weights and rates"] --> B["Classify materials: ubiquitous vs localized, pure vs gross"]
    B --> C["Compute material index and locational weight"]
    C --> D["Find least transport cost point via Varignon frame or Weiszfeld"]
    D --> E["Draw isodapanes around the transport optimum"]
    E --> F{"Labor site inside critical isodapane?"}
    F -- Yes --> G["Shift to labor site"]
    F -- No --> H["Stay at transport optimum"]
    G --> I{"Agglomeration saving exceeds extra transport cost?"}
    H --> I
    I -- Yes --> J["Cluster at agglomeration site"]
    I -- No --> K["Final plant location"]
    J --> K
```

### Extensions and Limitations

- **Transport rate structure.** Real rates are often *tapering* (concave in distance) and include fixed *terminal costs*. Hoover (1937) added these features, which can favor break-of-bulk points such as ports.
- **Input substitution.** Moses (1958) relaxed fixed coefficients by embedding the Weber problem in a production-function framework.
- **Demand side.** The model minimizes cost with fixed demand and ignores revenue. Market-area and spatial-competition models (Hotelling, Greenhut, Lösch) address this gap.
- **Network realism.** Euclidean distance and an isotropic plane ignore road networks, barriers and congestion. $\ell_p$ norms between rectilinear ($p=1$) and Euclidean ($p=2$) are used as intermediate approximations.
- **Static, deterministic framing.** Uncertainty in demand, rates and input prices is not modeled. Behavior of the optimum under such changes should be tested by sensitivity analysis.
- **Single facility.** Multi-facility generalizations (location-allocation) are NP-hard in general, and heuristics such as Cooper's alternating algorithm are commonly used.

**Conclusion**

Launhardt's location triangle and Weber's location figure reduce plant siting to minimizing a convex, weighted-distance function. The material index gives a quick directional diagnosis. The force-equilibrium conditions, the Varignon frame and Weiszfeld's algorithm give the optimum. Isodapanes then provide a systematic test of whether labor or agglomeration advantages are large enough to justify leaving the transport-cost minimum.

**Related Topics**

- Weiszfeld convergence theory and the Vardi–Zhang modification
- Center-of-gravity (weighted centroid) method versus the Weber minisum solution
- Rectilinear and $\ell_p$ distance location models
- Hoover's transfer-cost and tapering-rate extensions
- Moses's input-substitution generalization
- Median problems on networks (Hakimi's theorem)
- Multi-facility location-allocation and Cooper's heuristic
- Hotelling, Lösch and market-area competition models
- Agglomeration economies and cluster theory