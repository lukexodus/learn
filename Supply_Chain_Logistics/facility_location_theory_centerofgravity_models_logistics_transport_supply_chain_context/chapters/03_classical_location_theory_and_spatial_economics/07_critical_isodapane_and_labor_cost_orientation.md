## Critical Isodapane and Labor Cost Orientation

### Overview

In Weber's least-cost location theory, a plant is first placed at the point $X^*$ that minimizes transport cost. The theory then asks whether a **deviating factor** can pay for leaving that point. The first deviating factor is **labor cost**. A site with cheaper labor attracts the plant only if the labor saving exceeds the extra transport cost of moving there.

The **critical isodapane** is the contour of additional transport cost whose value equals the available labor saving. It turns the comparison into a geometric test: a cheap-labor site is a profitable deviation if and only if it lies strictly inside the critical isodapane.

Two concepts underpin the test:

- **Weber problem.** Fixed points $P_i$ (input sources and markets) carry effective weights $w_i=t_i m_i$, the transport rate times the tonnage per unit of output. The transport cost at a plant site $X$ is $C(X)=\sum_i w_i\lVert X-P_i\rVert$. It is convex, and strictly convex when the points are not collinear, so its minimizer $X^*$ is unique. Write $C^*=C(X^*)$.
- **Isodapane.** The additional transport cost at $X$ is $\Delta C(X)=C(X)-C^*\ge0$. The isodapane of value $\delta$ is the contour $\{X:\Delta C(X)=\delta\}$. Under linear rates and Euclidean distance, the regions it encloses are nested and convex.

**Key Points**

- The critical isodapane value for a labor site equals that site's labor saving per unit of output.
- The decision rule is exact within the model: the plant moves to the labor site if and only if $\Delta C(S)<\ell_0-\ell_S$.
- With several candidate labor sites, each has its own critical isodapane, because each offers a different saving. The plant takes the site with the largest positive net advantage.
- The labor coefficient (labor cost per unit of product divided by locational weight) measures how far a given wage discount can pull a plant.
- The decision is sensitive to transport rates. A rise in the product's rate can move $X^*$ and flip the outcome.

### Model and Assumptions

1. A single plant is sited on an isotropic plane with Euclidean distance and linear transport rates.
2. Input coefficients, demand and prices are fixed, so minimizing cost is equivalent to maximizing profit.
3. The labor cost per unit of output is $\ell_0$ at any ordinary location, including $X^*$.
4. At each of a few discrete **labor sites** $S_j$, labor is cheaper at $\ell_j<\ell_0$, with an unlimited supply at that wage.
5. All quantities are per unit of output (here, per batch) in the same cost units.
6. Agglomeration, taxes, land rent and other deviating factors are set aside until the combined rule below.

### The Critical Isodapane

**Total cost.** The plant's total cost at site $X$ is $C(X)+\ell(X)$. Under assumptions 3 and 4:

$$\ell(X)=\begin{cases}\ell_j & X=S_j\\ \ell_0 & \text{otherwise}\end{cases}$$

**Why the two-stage procedure is exact.** At every ordinary point, the total cost is $C(X)+\ell_0$, which is minimized at $X^*$. Therefore, the global minimum over the plane is the lowest value among $C^*+\ell_0$ and $C(S_j)+\ell_j$ for each $j$. This means the sequential procedure, transport optimum first and then labor test, gives the same answer as joint minimization.

**Definitions.** For each labor site $S_j$:

$$s_j=\ell_0-\ell_j\quad(\text{labor saving}),\qquad \delta_j^*=s_j\quad(\text{critical isodapane value}),\qquad N_j=s_j-\Delta C(S_j)\quad(\text{net advantage})$$

**Decision rule.**

| Condition | Meaning | Outcome |
| --- | --- | --- |
| $\Delta C(S_j)<\delta_j^*$ ($N_j>0$) | $S_j$ is inside its critical isodapane | $S_j$ is a profitable deviation |
| $\Delta C(S_j)=\delta_j^*$ ($N_j=0$) | $S_j$ is on the contour | Indifferent between $S_j$ and $X^*$ |
| $\Delta C(S_j)>\delta_j^*$ ($N_j<0$) | $S_j$ is outside | $S_j$ is rejected |

The plant is located at $\arg\max_j N_j$ if $\max_j N_j>0$, and at $X^*$ otherwise.

**Break-even wage.** Rearranging the rule gives the highest labor cost at $S_j$ that still attracts the plant, and the minimum required discount:

$$\ell_j^{\max}=\ell_0-\Delta C(S_j),\qquad \varphi_j^{\min}=\frac{\Delta C(S_j)}{\ell_0}$$

**Guaranteed-acceptance disc.** Each distance term is 1-Lipschitz, so $\Delta C(X)\le W\lVert X-X^*\rVert$ with $W=\sum_i w_i$. Any labor site within the following radius of $X^*$ therefore passes the test automatically:

$$r_{\min}=\frac{\delta^*}{W}$$

This bound is valid but loose. The true critical isodapane typically reaches much farther, and it is elongated toward the points $P_i$ because moving toward a source or market reduces that flow's cost.

**Geometric shape.** The critical isodapane is the boundary of a convex set containing $X^*$. Near an interior optimum, a small isodapane is approximately the ellipse $h^\top Hh=2\delta$, where $H=\sum_i\frac{w_i}{d_i}\big(I-\mathbf u_i\mathbf u_i^\top\big)$, $d_i=\lVert X^*-P_i\rVert$, and $\mathbf u_i$ is the unit vector from $X^*$ toward $P_i$. For large $\delta$ the contour deviates strongly from an ellipse.

### Labor Cost Index and Labor Coefficient

Weber defined two industry-level measures:

$$\text{labor cost index}=\frac{\text{labor cost}}{\text{tonne of product}},\qquad \text{labor coefficient}=\frac{\text{labor cost index}}{LW}$$

where $LW$ is the locational weight, the total weight moved per tonne of product (localized materials plus product, divided by product weight).

**Interpretation.** With a uniform rate $t$ per tonne-km, $W=t\cdot LW\cdot m_p$. For a labor saving that is a fraction $\varphi$ of baseline labor cost ($\delta^*=\varphi\,\ell_0$), the guaranteed-acceptance radius becomes:

$$r_{\min}=\frac{\varphi\,\ell_0}{W}=\varphi\cdot\frac{\text{labor coefficient}}{t}$$

The labor coefficient is therefore the labor cost expressed as a transport distance. A high coefficient means a given percentage wage discount buys a wide critical isodapane. A low coefficient means even a large discount is quickly erased by transport penalties.

| Industry type | Labor intensity | Locational weight | Labor coefficient (qualitative) | Tendency |
| --- | --- | --- | --- | --- |
| Apparel and footwear assembly | High | Low | High | Labor-oriented |
| Electronics assembly | High | Low | High | Labor-oriented |
| Precision instruments | High | Low | High | Labor-oriented |
| Cement | Low | High | Low | Transport-oriented |
| Beet sugar | Low | High | Low | Transport-oriented |
| Ore concentration | Low | Very high | Very low | Transport-oriented |

The ranking is illustrative and qualitative. Actual coefficients depend on technology, wage levels and transport rates.

### Worked Example

**Example**

Two material sources and a market have these positions and effective weights, at a uniform rate of 1 cost unit per tonne-km:

- $P_1=(-6,0)$, $w_1=5$
- $P_2=(6,0)$, $w_2=5$
- $P_3=(0,8)$, $w_3=6$ (market)

**Step 1: Transport optimum.** By symmetry $X^*=(0,y)$. At $X^*=(0,4.5)$ the distances are $d_1=d_2=7.5$ and $d_3=3.5$, and the unit vectors are $(-0.8,-0.6)$, $(0.8,-0.6)$ and $(0,1)$. Force balance holds:

$$5(-0.8,-0.6)+5(0.8,-0.6)+6(0,1)=(0,0)\;\checkmark$$



$$C^*=5(7.5)+5(7.5)+6(3.5)=96$$

**Step 2: Labor coefficient.** Baseline labor cost is $\ell_0=100$ per batch, which is 16.67 per tonne of product (6 t per batch). $LW=(5+5+6)/6=2.667$, so:

$$\text{labor coefficient}=\frac{16.67}{2.667}=6.25$$

The total effective weight is $W=16$. A 30% labor saving ($\delta^*=30$) therefore guarantees acceptance only within $r_{\min}=30/16=1.875$ of $X^*$.

**Step 3: Candidate labor sites.** Three sites offer cheaper labor:

| Site | Location | $C(S)$ | $\Delta C$ | Labor cost | Saving $s$ | Net $N=s-\Delta C$ | Total cost $C+\ell$ |
| --- | --- | --- | --- | --- | --- | --- | --- |
| $X^*$ | $(0,4.5)$ | 96.00 | 0 | 100 | 0 | 0 | 196.00 |
| A | $(6,0)$ | 120.00 | 24.00 | 70 | 30 | **+6.00** | **190.00** |
| B | $(0,-1)$ | 114.83 | 18.83 | 85 | 15 | −3.83 | 199.83 |
| C | $(-3,2)$ | 104.37 | 8.37 | 90 | 10 | +1.63 | 194.37 |

Sites A and C are inside their critical isodapanes (values 30 and 10). Site B is outside its critical isodapane (value 15). Site A wins because its net advantage is the largest, even though site C is closer to $X^*$.

**Step 4: Break-even wages.**

| Site | Required labor cost $\ell^{\max}$ | Required discount | Offered discount | Result |
| --- | --- | --- | --- | --- |
| A | 76.00 | 24.0% | 30% | Attracts |
| B | 81.17 | 18.8% | 15% | Rejected |
| C | 91.63 | 8.4% | 10% | Attracts (smaller margin) |

**Step 5: The critical isodapane of site A ($\delta=30$).** Its boundary, found numerically along the axes through $X^*$, is:

| Direction from $X^*$ | Boundary point | Radius |
| --- | --- | --- |
| Up | $(0,\,9.82)$ | 5.32 |
| Down | $(0,\,-2.29)$ | 6.79 |
| Right | $(5.77,\,4.50)$ | 5.77 |
| Left | $(-5.77,\,4.50)$ | 5.77 |

Site A at $(6,0)$ has $\Delta C=24<30$ and lies inside. These radii are three to four times the guaranteed disc of 1.875, which shows how conservative the Lipschitz bound is. Both B and C lie inside this drawn contour, but the rule requires comparing each against its own critical value. B has $\Delta C=18.83$ against its saving of 15, so it fails.

**Step 6: Sensitivity to the product rate.** Raise the product's transport rate by 20%, so $w_3=7.2$. The material pulls resultant has norm 8, which exceeds 7.2, so the optimum remains interior and moves toward the market. On the axis $x=0$ the first-order condition is $\dfrac{10y}{\sqrt{36+y^2}}=7.2$, which gives $y=6.225$ and $C^*=99.24$.

| Site | $C(S)$ | $\Delta C$ | Saving | Net |
| --- | --- | --- | --- | --- |
| A $(6,0)$ | 132.00 | 32.76 | 30 | −2.76 |
| B $(0,-1)$ | 125.63 | 26.39 | 15 | −11.39 |
| C $(-3,2)$ | 112.42 | 13.19 | 10 | −3.19 |

All three sites are now rejected, and the plant stays at $X^*=(0,6.225)$ with total cost $99.24+100=199.24$. A 20% rate increase on the product flow converts the previously best deviation into a loss.

(svg_diagram) of the critical isodapane for site A, drawn as a polygon through computed boundary points:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 420 345" width="420" height="345" role="img" font-family="sans-serif">
<title>Critical isodapane for labor site A (svg_diagram)</title>
<text x="210" y="18" text-anchor="middle" font-size="14" fill="currentColor">Critical Isodapane for Site A (svg_diagram)</text>
<polygon points="210,83.2 237.5,89 283.1,125 301.3,152 313.9,179 322.1,206 325.7,224 327.4,242 325.9,260 320,269 307.2,278 257.9,296 210,301.2 162.1,296 112.8,278 100,269 94.1,260 92.6,242 94.3,224 97.9,206 106.1,179 118.7,152 136.9,125 182.5,89" fill="none" stroke="#c0392b" stroke-width="2" stroke-linejoin="round" />
<line x1="210" y1="179" x2="318" y2="260" stroke="#888" stroke-width="1" stroke-dasharray="4,3" />
<circle cx="102" cy="260" r="6" fill="#2a7ab0" />
<circle cx="318" cy="260" r="6" fill="#27ae60" />
<circle cx="210" cy="116" r="6" fill="#2a7ab0" />
<circle cx="210" cy="179" r="6" fill="#c0392b" />
<circle cx="210" cy="278" r="4" fill="#e67e22" />
<circle cx="156" cy="224" r="4" fill="#e67e22" />
<text x="88" y="264" text-anchor="end" font-size="11" fill="currentColor">P1 (-6, 0)</text>
<text x="334" y="264" font-size="11" fill="currentColor">P2 = A (6, 0)</text>
<text x="210" y="106" text-anchor="middle" font-size="11" fill="currentColor">P3 market (0, 8)</text>
<text x="222" y="176" font-size="11" fill="currentColor">X* (0, 4.5)</text>
<text x="270" y="206" font-size="10" fill="currentColor">dC = 24 (A)</text>
<text x="218" y="282" font-size="10" fill="currentColor">B (0, -1)</text>
<text x="162" y="220" font-size="10" fill="currentColor">C (-3, 2)</text>
<text x="210" y="322" text-anchor="middle" font-size="11" fill="#c0392b">isodapane, delta = 30 (critical value for site A)</text>
<text x="210" y="338" text-anchor="middle" font-size="10" fill="currentColor">B and C have their own smaller critical values (15 and 10)</text>
</svg>

### Wage Surfaces and Local Shifts

If wages vary smoothly, with labor cost $\ell(X)$ instead of discrete sites, the plant minimizes $C(X)+\ell(X)$ jointly and the two-stage rule no longer applies. Near an interior $X^*$ (where $\nabla C=\mathbf 0$), a quadratic expansion of $C$ plus a linear wage gradient $g=\nabla\ell(X^*)$ gives:

$$h^*=-H^{-1}g,\qquad \text{net gain}\approx\tfrac12\,g^\top H^{-1}g$$

Any nonzero wage gradient moves the optimum off $X^*$, and a stiffer cost surface (larger $H$) limits the shift.

**Example**

In the worked configuration, $H\approx\mathrm{diag}(2.194,\,0.853)$. If the wage falls by 1.5 per unit of distance toward $+x$ ($g=(-1.5,0)$), then $h^*\approx(0.68,\,0)$ and the net gain is about $0.51$ per batch. The approximation holds only for small shifts, and a linear wage decline cannot extend over a large distance.

### Combined Deviations

Labor and agglomeration savings add at a site. For a candidate site $S$ with a labor saving $s_L(S)$ and an agglomeration saving $s_A(S)$:

$$s_L(S)+s_A(S)>\Delta C(S)$$

Each firm has its own $X_i^*$ and its own $\Delta C_i$. A cluster at $Q$ is feasible for a set of firms if $Q$ lies in the intersection of their critical regions $R_i=\{X:\Delta C_i(X)\le s_i\}$. Each region is convex under linear rates, so the intersection is convex. Agglomeration savings depend on cluster size, so the cluster must be checked as formed.

### Computation

The script finds $X^*$ with Weiszfeld's iteration, $X^{(k+1)}=\sum_i (w_iP_i/d_i)\big/\sum_i (w_i/d_i)$ with $d_i=\lVert X^{(k)}-P_i\rVert$. It applies the labor-site rule, computes break-even wages, locates critical-isodapane boundary points by bisection along rays, and repeats the test after a product-rate increase. Bisection along a ray is valid because $\Delta C$ is nondecreasing along any ray leaving the minimizer of a convex function.

```python
import numpy as np

class Weber:
    def __init__(self, points, weights):
        self.P = np.asarray(points, float)
        self.w = np.asarray(weights, float)
        self.x_star = self._weiszfeld()
        self.c_star = self.cost(self.x_star)

    def cost(self, X):
        d = np.linalg.norm(self.P - np.asarray(X, float), axis=1)
        return float((self.w * d).sum())

    def _weiszfeld(self, tol=1e-12, max_iter=100000):
        x = (self.w[:, None] * self.P).sum(0) / self.w.sum()   # weighted centroid
        for _ in range(max_iter):
            d = np.linalg.norm(self.P - x, axis=1)
            x_new = (self.w[:, None] * self.P / d[:, None]).sum(0) / (self.w / d).sum()
            if np.linalg.norm(x_new - x) < tol:
                return x_new
            x = x_new
        return x

    def excess(self, X):
        return self.cost(X) - self.c_star

    def boundary(self, direction, delta, r_hi=200.0):
        v = np.asarray(direction, float)
        v = v / np.linalg.norm(v)
        lo, hi = 0.0, r_hi
        for _ in range(200):
            mid = 0.5 * (lo + hi)
            if self.excess(self.x_star + mid * v) < delta:
                lo = mid
            else:
                hi = mid
        r = 0.5 * (lo + hi)
        return self.x_star + r * v, r

def z(v, nd=2):
    return round(float(v), nd) + 0.0    # normalize -0.0 for printing

def labor_decision(model, sites, base_labor, label):
    print(f"{label}: X*=({z(model.x_star[0], 3):.3f}, {z(model.x_star[1], 3):.3f})  "
          f"C*={model.c_star:.3f}")
    best = None
    for name, (X, labor) in sites.items():
        dc = model.excess(X)
        saving = base_labor - labor
        net = saving - dc
        print(f"  {name}  dC={dc:.2f}  saving={saving:.2f}  net={net:+.2f}  inside={dc < saving}")
        if net > 0 and (best is None or net > best[1]):
            best = (name, net, X, labor)
    if best:
        total = model.cost(best[2]) + best[3]
        print(f"  -> relocate to {best[0]}, total cost {total:.2f}")
    else:
        print(f"  -> stay at X*, total cost {model.c_star + base_labor:.2f}")

P = [(-6, 0), (6, 0), (0, 8)]
sites = {"A": ((6, 0), 70.0), "B": ((0, -1), 85.0), "C": ((-3, 2), 90.0)}
L0 = 100.0

base = Weber(P, [5, 5, 6])
labor_decision(base, sites, L0, "Base case")

be = "  ".join(f"{n}={L0 - base.excess(X):.2f}" for n, (X, _) in sites.items())
print("Break-even labor cost: " + be)

print("Critical isodapane for site A (delta=30):")
for name, v in [("up", (0, 1)), ("down", (0, -1)), ("right", (1, 0)), ("left", (-1, 0))]:
    pt, r = base.boundary(v, 30.0)
    print(f"  {name:<6} ({z(pt[0]):.2f}, {z(pt[1]):.2f})  radius={r:.2f}")

shifted = Weber(P, [5, 5, 7.2])          # product transport rate +20%
labor_decision(shifted, sites, L0, "Product rate +20%")
```

**Output**

```plaintext
Base case: X*=(0.000, 4.500)  C*=96.000
  A  dC=24.00  saving=30.00  net=+6.00  inside=True
  B  dC=18.83  saving=15.00  net=-3.83  inside=False
  C  dC=8.37  saving=10.00  net=+1.63  inside=True
  -> relocate to A, total cost 190.00
Break-even labor cost: A=76.00  B=81.17  C=91.63
Critical isodapane for site A (delta=30):
  up     (0.00, 9.82)  radius=5.32
  down   (0.00, -2.29)  radius=6.79
  right  (5.77, 4.50)  radius=5.77
  left   (-5.77, 4.50)  radius=5.77
Product rate +20%: X*=(0.000, 6.225)  C*=99.239
  A  dC=32.76  saving=30.00  net=-2.76  inside=False
  B  dC=26.39  saving=15.00  net=-11.39  inside=False
  C  dC=13.19  saving=10.00  net=-3.19  inside=False
  -> stay at X*, total cost 199.24
```

Exact digits depend on the NumPy version and the tolerance. When solving for contour points beyond a point $P_i$ by hand, use the absolute distance. For example, on the axis $x=0$ the market distance is $|8-y|$, so the equation changes form for $y>8$. Weiszfeld's iteration divides by zero if an iterate lands exactly on a data point, which does not occur in this configuration but would need the Vardi–Zhang modification in general.

### Decision Flow

```mermaid
flowchart TD
    A["Define flows, effective weights and positions"] --> B["Find least-cost point X* (force balance or Weiszfeld)"]
    B --> C["Compute C* and the excess cost surface"]
    C --> D["List labor sites with savings s_j = l0 - l_j"]
    D --> E["For each site compute dC(S_j)"]
    E --> F{"Is dC(S_j) below s_j?"}
    F -- "Yes: inside critical isodapane" --> G["Net advantage N_j = s_j - dC(S_j)"]
    F -- "No: outside" --> H["Reject site"]
    G --> I{"Any site with N_j above 0?"}
    H --> I
    I -- "Yes" --> J["Choose the site with the largest N_j"]
    I -- "No" --> K["Stay at X*"]
    J --> L["Test agglomeration and other deviations at the chosen site"]
    K --> L
```

### Limitations

- **Point labor sites with unlimited supply.** A plant's own hiring raises local wages, and real labor pools are finite. Both effects shrink the true saving.
- **Savings independent of the plant.** The model treats $\ell_j$ as constant. Wage convergence, unionization and productivity differences are not captured.
- **Linear rates on an isotropic plane.** Tapering rates, terminal costs, road networks and barriers distort isodapanes. They can make them non-convex or disconnected, and the rule above then needs recomputation on the actual cost surface.
- **Fixed coefficients and static weights.** Changes in input mixes or rates shift $X^*$ and every contour. The 20% sensitivity case shows that the decision can flip.
- **Productivity and quality ignored.** Cheaper labor can be less productive. The model uses a labor cost per unit of output, which should be adjusted for productivity.
- **Cost minimization only.** Demand, revenue and market-area competition are not modeled.
- **Guaranteed-disc bound.** The Lipschitz bound $\delta^*/W$ is conservative. Numerical contours should be used for decisions.

**Conclusion**

The critical isodapane converts Weber's labor-orientation test into a geometric criterion. A cheap-labor site is worth moving to if and only if its labor saving exceeds the additional transport cost of leaving the least-cost point, which means it lies inside the isodapane whose value equals that saving. The labor coefficient indicates how strongly an industry responds to wage differences, and break-even wages give a ready benchmark for negotiation or site screening. Because $X^*$ and every isodapane depend on transport rates and weights, the decision should be re-tested under rate changes before it is treated as robust.

**Related Topics**

- Isotims and the construction of isodapane maps
- Weber's agglomeration and deglomeration deviations
- Hessian-based sensitivity analysis of the Weber optimum
- Labor supply constraints and wage response in location models
- Hoover's tapering rates and terminal costs
- Moses's input-substitution generalization
- Multi-site and multi-firm cluster feasibility via intersecting critical regions
- GIS least-cost surfaces and travel-time isochrones
- Multi-facility location-allocation

---

Correction to the earlier Isotims and Isodapanes item: the upward on-axis boundary point of the $\delta=24$ isodapane should be $(0,\,9.41)$ with radius 4.91, not $(0,\,15.14)$. Beyond the market, the distance is $y-8$ rather than $8-y$. The SVG polygon's top vertex there needs redrawing accordingly.