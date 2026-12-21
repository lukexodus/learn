## Locational Triangle and Material Index

### Overview

The **locational triangle** (Launhardt, 1882; generalized by Weber, 1909) is the simplest non-trivial setting for industrial location. A single plant is sited among **two raw-material sources and one consumption point (market)**, and the goal is to minimize the transport cost of assembling inputs and shipping output.

The **material index** (Weber, 1909) is a scalar diagnostic that predicts whether the plant is pulled toward its raw materials or toward its market. It does this by comparing the weight of localized inputs with the weight of the finished product.

Together they answer two questions:

- **Which way does the plant lean?** The material index answers this as a first-pass test.
- **Where exactly is the optimum?** The triangle's force-equilibrium and angle conditions answer this.

**Key Points**

- Total transport cost is a weighted sum of Euclidean distances, which is convex, so the optimum is unique when the points are not collinear.
- The material index is exact for the one-source, one-market case. In the triangle it is only a heuristic, and **the interior optimum can lie away from every vertex even when the index exceeds 1**.
- If the weight-sum of the material pulls does not exceed the market pull ($MI\le1$ at a uniform rate), the market is always an optimal site.
- The optimum is not the weighted centroid. The centroid minimizes squared distances, not distances.

### Weber's Material Classification

| Input class | Definition | Locational effect |
| --- | --- | --- |
| **Ubiquities** | Available everywhere at the same cost (for example, water, air, common sand) | No pull. They are excluded from the index and from the locational weight. |
| **Localized pure materials** | Available at specific sites, and their **entire weight** passes into the product | Pull toward the source, with no weight loss at the plant |
| **Localized gross materials** | Available at specific sites, and **part of the weight is lost** in processing (waste, moisture, slag) | Strong pull toward the source, since the lost weight would otherwise be shipped for nothing |

### Material Index and Locational Weight

Let $m_i$ be the weight of localized material $i$ required per unit of finished product, and let the product weigh $m_p$ per unit (normalized to $m_p=1$ for a single-product process).

$$MI=\frac{\sum_i m_i}{m_p}\qquad\qquad LW=\frac{\sum_i m_i + m_p}{m_p}=1+MI$$

- **Material index (MI)** is the weight of localized inputs per unit weight of product.
- **Locational weight (LW)** is the total weight that must be moved per unit weight of product.

| Condition | Interpretation | One-source, one-market orientation |
| --- | --- | --- |
| $MI>1$ | Weight-losing process | **Material source** |
| $MI=1$ | Pure materials only, with no ubiquities | **Indifferent** along the segment (cost is constant) |
| $MI<1$ | Ubiquities add weight, or the process is weight-gaining | **Market** |

Pure localized materials give $MI\le 1$, with $MI=1$ only when no ubiquities are added. Gross localized materials can give $MI>1$.

**Rate-weighted generalization.** Weber measured cost in ton-kilometres, which implies equal rates for all flows. If the transport rate differs by commodity, with $t_i$ for input $i$ and $t_p$ for the product, the same logic holds with:

$$MI_{\text{eff}}=\frac{\sum_i t_i\,m_i}{t_p\,m_p}$$

This compares the *cost-weighted* pull of the materials with that of the product. Bulky, fragile, or perishable goods raise their own $t$ and shift the orientation.

**Example (MI and LW).** Producing 1 t of cement clinker requires about 1.5 t of limestone (illustrative figure, varies by kiln and raw-mix) plus fuel and ubiquities. Treating limestone as the only localized material gives $MI\approx1.5$ and $LW\approx2.5$. The process loses weight, so the pull is toward the quarry.

### Two-Point Case: Why the Index Decides Orientation

Consider one localized source $M$ and one market $C$ at separation $D$, with effective weights $w_M$ and $w_C$. For a plant at distance $s$ from $M$ on the segment between them, $d_M=s$ and $d_C=D-s$, so:

$$C(s)=w_M s + w_C (D-s)=w_C D + (w_M-w_C)\,s$$

The cost is **linear** in $s$, so the optimum is at an endpoint:

- If $w_M>w_C$, the cost rises with $s$ and the plant sits at $M$.
- If $w_M<w_C$, the cost falls with $s$ and the plant sits at $C$.
- If $w_M=w_C$, the cost is constant along the segment.

Off-segment points are never better. For any site $X$, the triangle inequality gives $d_M+d_C\ge D$, so $C(X)\ge \min(w_M,w_C)\,D$. That lower bound equals the cost at the better endpoint.

With equal rates, $w_M/w_C=MI$, which recovers the material-index rule above.

### Locational Triangle (Launhardt's Construction)

**Setup.** Let $P_1,P_2$ be material sources, $P_3$ the market, and $w_i=t_i m_i$ the effective weights. For a plant at $X$:

$$C(X)=\sum_{i=1}^{3} w_i\,\lVert X-P_i\rVert$$

**Force equilibrium.** At an interior optimum $X^*$, with $\mathbf u_i$ the unit vector from $X^*$ toward $P_i$:

$$\sum_{i=1}^{3} w_i\,\mathbf u_i=\mathbf 0$$

The three pulls cancel, so the vectors $w_i\mathbf u_i$ close into a **force triangle** with side lengths $w_1,w_2,w_3$.

**Angle conditions.** The law of cosines on the force triangle gives the angle $\theta_{ij}$ between the rays from $X^*$ to $P_i$ and $P_j$:

$$\cos\theta_{12}=\frac{w_3^2-w_1^2-w_2^2}{2w_1w_2},\quad
\cos\theta_{13}=\frac{w_2^2-w_1^2-w_3^2}{2w_1w_3},\quad
\cos\theta_{23}=\frac{w_1^2-w_2^2-w_3^2}{2w_2w_3}$$

At an interior optimum, $\theta_{12}+\theta_{13}+\theta_{23}=360^\circ$. For equal weights, each angle is $120^\circ$ (the Fermat–Torricelli point).

**Existence of an interior optimum.** The force triangle exists only if the weights satisfy the strict triangle inequality. This is necessary but not sufficient, because the location triangle's own shape also matters (see the vertex condition below).

$$w_i < w_j + w_k\quad\text{for all } i$$

**Geometric construction.** By the inscribed-angle theorem, the locus of points that see segment $P_iP_j$ under the fixed angle $\theta_{ij}$ is a circular arc through $P_i$ and $P_j$ with radius:

$$R_{ij}=\frac{\lVert P_i-P_j\rVert}{2\sin\theta_{ij}}$$

The optimum is the intersection of the arcs constructed on the sides of the location triangle. Two arcs suffice, since the third angle follows from the 360° sum.

**Vertex (corner) condition.** The plant sits at vertex $P_i$ if and only if the resultant of the *other* pulls cannot exceed $w_i$:

$$\left\lVert\sum_{j\ne i} w_j\,\frac{P_i-P_j}{\lVert P_i-P_j\rVert}\right\rVert\le w_i$$

For a triangle with interior angle $\alpha_i$ at $P_i$, this reduces to:

$$w_i^2\;\ge\;w_j^2+w_k^2+2\,w_j w_k\cos\alpha_i$$

For equal weights this gives $\alpha_i\ge120^\circ$, the classical rule that the Fermat point is a vertex when the triangle has an angle of at least $120^\circ$.

### Material Index Versus the Triangle

The material index is the **scalar sum** of the material weights relative to the product. The triangle depends on the **vector resultant** of the material pulls. Since the norm of a vector sum is at most the sum of the norms:

$$\left\lVert\sum_{\text{materials}} w_i\,\mathbf u_i\right\rVert\;\le\;\sum_{\text{materials}} w_i$$

Two consequences follow, both with a uniform transport rate so that $w_i=m_i$ and $w_C=1$:

1. **$MI\le1$ is sufficient for market location.** The materials' resultant pull cannot exceed $w_C$, so the vertex condition at the market holds. With two or more non-collinear sources and $MI=1$, the market is strictly optimal. The "indifferent" result for $MI=1$ is exact only for a single source.
2. **$MI>1$ is necessary but not sufficient for leaving the market.** Material pulls pointing in different directions partially cancel, so the resultant can still fall below the market pull.

**Example (index above 1, plant still at the market).** Let the market be $C=(0,0)$ and the sources $M_1=(10,0)$ and $M_2=(0,10)$. Let $w_1=w_2=0.6$ and $w_C=1$, so $MI=1.2$.

- The angle at the market is $\alpha_C=90^\circ$, so the resultant of the material pulls is $\sqrt{0.6^2+0.6^2}\approx0.849$.
- Since $0.849\le1$, the market satisfies the vertex condition and is optimal.
- Total cost at $C$ is $0.6(10)+0.6(10)=12$, versus $\approx18.49$ at $M_1$ (computed as $0.6(14.142)+1(10)$).

The threshold angle follows from $1\ge 0.72(1+\cos\alpha_C)$, i.e. $\alpha_C\gtrsim67.1^\circ$. A smaller angle at the market, meaning sources in nearly the same direction, would pull the plant off the market.

### Worked Example

**Example**

Two material sources and a market are located at:

- $M_1=(6,0)$ with $w_1=3$ (3 t of material A per batch)
- $M_2=(0,8)$ with $w_2=4$ (4 t of material B per batch)
- $C=(-6,-8)$ with $w_C=5$ (5 t of product per batch)

Assume a uniform rate of 1 cost unit per tonne-km. Then:

$$MI=\frac{3+4}{5}=1.4,\qquad LW=\frac{3+4+5}{5}=2.4$$

**Step 1: Check the triangle inequality.** The weights $3,4,5$ satisfy $5<3+4$, so a force triangle exists. It happens to be a right triangle.

**Step 2: Angles at the optimum.**

$$\cos\theta_{12}=\frac{25-9-16}{24}=0\Rightarrow\theta_{12}=90^\circ$$



$$\cos\theta_{1C}=\frac{16-9-25}{30}=-0.6\Rightarrow\theta_{1C}\approx126.87^\circ$$



$$\cos\theta_{2C}=\frac{9-16-25}{40}=-0.8\Rightarrow\theta_{2C}\approx143.13^\circ$$

The sum is $360^\circ$, as required.

**Step 3: Locate the optimum.** The rays at $X^*$ must have unit vectors $\mathbf u_1,\mathbf u_2,\mathbf u_C$ with $3\mathbf u_1+4\mathbf u_2+5\mathbf u_C=\mathbf 0$. The directions $\mathbf u_1=(1,0)$, $\mathbf u_2=(0,1)$ and $\mathbf u_C=(-0.6,-0.8)$ satisfy this, since $(3,0)+(0,4)+(-3,-4)=(0,0)$. Taking $X^*=(0,0)$ gives distances 6, 8 and 10 to the three points, which are exactly where $M_1$, $M_2$ and $C$ lie. By strict convexity, this stationary point is the unique global optimum.

Arc check: the chord $M_1M_2$ has length 10 and subtends $90^\circ$ at $X^*$, so $R_{12}=10/(2\cdot1)=5$. The circle centered at $(3,4)$ with radius 5 passes through $M_1$, $M_2$ and the origin.

**Step 4: Vertex test at the market.** The interior angle at $C$ satisfies $\cos\alpha_C=\frac{(12,8)\cdot(6,16)}{\lVert(12,8)\rVert\,\lVert(6,16)\rVert}=\frac{200}{246.4}\approx0.812$. Then $w_C^2=25$ versus $9+16+24(0.812)\approx44.5$, so the vertex condition fails. The optimum is interior despite $MI$ being only 1.4.

**Step 5: Cost comparison.**

| Candidate site | Total cost |
| --- | --- |
| **Optimum** $(0,0)$ | $3(6)+4(8)+5(10)=$ **100.00** |
| Weighted centroid $(-1,-0.667)$ | ≈ 100.37 |
| Market $C$ | ≈ 111.62 |
| Source $M_1$ | ≈ 112.11 |
| Source $M_2$ | ≈ 115.44 |

The centroid is close here but still suboptimal, and the gap grows as the weights and geometry become less balanced.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 420 330" width="420" height="330" role="img" font-family="sans-serif">
<title>Locational triangle with the least-cost point (svg_diagram)</title>
<text x="210" y="18" text-anchor="middle" font-size="14" fill="currentColor">Locational Triangle, w = (3, 4, 5) (svg_diagram)</text>
<polygon points="300,165 210,45 120,285" fill="none" stroke="#888" stroke-width="1" stroke-dasharray="5,4" />
<line x1="210" y1="165" x2="300" y2="165" stroke="#2a7ab0" stroke-width="2" />
<line x1="210" y1="165" x2="210" y2="45" stroke="#2a7ab0" stroke-width="2" />
<line x1="210" y1="165" x2="120" y2="285" stroke="#c0392b" stroke-width="2" />
<circle cx="300" cy="165" r="6" fill="#2a7ab0" />
<circle cx="210" cy="45" r="6" fill="#2a7ab0" />
<circle cx="120" cy="285" r="6" fill="#c0392b" />
<circle cx="210" cy="165" r="6" fill="#27ae60" />
<text x="300" y="187" text-anchor="middle" font-size="12" fill="currentColor">M1 (6, 0), w=3</text>
<text x="210" y="35" text-anchor="middle" font-size="12" fill="currentColor">M2 (0, 8), w=4</text>
<text x="120" y="307" text-anchor="middle" font-size="12" fill="currentColor">C market (-6, -8), w=5</text>
<text x="222" y="182" font-size="12" fill="currentColor">X* (0, 0)</text>
<text x="255" y="157" text-anchor="middle" font-size="11" fill="currentColor">d1 = 6</text>
<text x="218" y="108" font-size="11" fill="currentColor">d2 = 8</text>
<text x="158" y="225" text-anchor="end" font-size="11" fill="currentColor">dC = 10</text>
<text x="228" y="148" font-size="11" fill="currentColor">90°</text>
<text x="262" y="208" font-size="11" fill="currentColor">126.9°</text>
<text x="178" y="140" text-anchor="end" font-size="11" fill="currentColor">143.1°</text>
</svg>

### Computation

The script below computes $MI$ and $LW$, applies the vertex test, and falls back to Weiszfeld's iteration for interior optima. Weiszfeld's method is a fixed-point iteration, $X^{(k+1)}=\sum_i (w_iP_i/d_i)\big/\sum_i (w_i/d_i)$, that converges to the minimizer of $\sum_i w_i\lVert X-P_i\rVert$.

```python
import numpy as np

def corner_test(P, w):
    """Return the index i if the optimum sits exactly at P[i], else None."""
    P = np.asarray(P, float); w = np.asarray(w, float)
    for i in range(len(w)):
        g = sum(w[j] * (P[i] - P[j]) / np.linalg.norm(P[i] - P[j])
                for j in range(len(w)) if j != i)
        if np.linalg.norm(g) <= w[i]:
            return i
    return None

def weiszfeld(P, w, tol=1e-10, max_iter=10000):
    P = np.asarray(P, float); w = np.asarray(w, float)
    x = (w[:, None] * P).sum(0) / w.sum()          # start at weighted centroid
    for _ in range(max_iter):
        d = np.linalg.norm(P - x, axis=1)
        x_new = (w[:, None] * P / d[:, None]).sum(0) / (w / d).sum()
        if np.linalg.norm(x_new - x) < tol:
            return x_new
        x = x_new
    return x

def analyze(name, mat_pts, mat_w, mkt_pt, mkt_w):
    P = list(mat_pts) + [mkt_pt]
    w = list(mat_w) + [mkt_w]
    MI = sum(mat_w) / mkt_w                         # uniform rate: weights ~ tonnage
    k = corner_test(P, w)
    if k is None:
        x, where = weiszfeld(P, w), "interior"
    else:
        x, where = np.array(P[k], float), f"vertex {k}"
    cost = sum(wi * np.linalg.norm(np.array(p, float) - x) for p, wi in zip(P, w))
    x = np.round(x, 3) + 0.0                        # normalize -0.0 for printing
    print(f"{name}: MI={MI:.2f} LW={1+MI:.2f} "
          f"site=({x[0]:.3f}, {x[1]:.3f}) [{where}] cost={cost:.3f}")

analyze("A", [(6, 0), (0, 8)], [3, 4], (-6, -8), 5)      # interior optimum
analyze("B", [(10, 0), (0, 10)], [0.6, 0.6], (0, 0), 1)  # MI>1 but market wins
analyze("C", [(0, 0)], [0.5], (10, 0), 1)                # MI<1, market-oriented
```

**Output**

```plaintext
A: MI=1.40 LW=2.40 site=(0.000, 0.000) [interior] cost=100.000
B: MI=1.20 LW=2.20 site=(0.000, 0.000) [vertex 2] cost=12.000
C: MI=0.50 LW=1.50 site=(10.000, 0.000) [vertex 1] cost=5.000
```

Exact digits depend on the NumPy version and the tolerance. Weiszfeld's iteration can divide by zero if an iterate lands exactly on a data point, which the vertex test above mostly pre-empts, and convergence can be slow for some geometries.

### Typical Orientation by Industry

The index values below are approximate and illustrative. They vary with ore grade, yield, and technology.

| Process | Typical MI | Orientation | Reason |
| --- | --- | --- | --- |
| Smelting or concentrating low-grade ore | Very high (tens to 100+ depending on grade) | Material | Almost all input weight is waste |
| Beet sugar | Roughly 6–8 | Material | Beets are bulky and perishable, and the sugar fraction is small |
| Pig-iron smelting (ore, coke, flux) | Roughly 2–3 | Material, or between sources | Heavy weight loss, with several sources pulling in different directions |
| Cement | Roughly 1.5 or more | Material (quarry) | Weight loss through calcination |
| Assembly from components | Near 1 | Weakly pulled; other factors decide | Little weight change, so transport cost is flat along the corridor |
| Bottling and beverages | Well below 1 (water is ubiquitous) | Market | Weight is added from ubiquities at the plant |
| Fresh bakery | At or below 1 | Market | Perishability raises the product's transport rate |

### Limitations

- **Fixed coefficients.** The index assumes no substitution between inputs. Changing input mixes changes the weights and can move the optimum.
- **Weight-based pull only.** Real rates depend on bulk, fragility, perishability and value, so the rate-weighted form of the index is usually more realistic than the raw tonnage ratio.
- **Linear rates.** Transport cost is assumed proportional to distance. Tapering rates and terminal costs (Hoover's extensions) favor break-of-bulk points such as ports.
- **Isotropic plane.** Roads, rivers, barriers and congestion are ignored. Under rectilinear distance the optimum is a weighted median in each coordinate and can differ substantially from the Euclidean point.
- **Cost minimization only.** Demand and revenue are fixed. Labor-cost and agglomeration deviations require additional machinery on top of the least-transport-cost point.
- **Index as a heuristic.** In the triangle with two or more sources, $MI>1$ does not by itself identify the optimum. The vertex test and angle conditions are needed.

### Decision Flow

```mermaid
flowchart TD
    A["Classify inputs: ubiquities, pure localized, gross localized"] --> B["Compute MI and LW using rate-weighted tonnages"]
    B --> C{"How many localized sources?"}
    C -- "One source plus market" --> D{"Compare MI with 1"}
    D -- "MI above 1" --> E["Plant at the material source"]
    D -- "MI below 1" --> F["Plant at the market"]
    D -- "MI equals 1" --> G["Indifferent along the segment"]
    C -- "Two or more sources plus market" --> H["Form the location polygon with effective weights"]
    H --> I{"Vertex condition holds at some point?"}
    I -- "Yes" --> J["Plant at that vertex"]
    I -- "No" --> K["Interior optimum from angle conditions or Weiszfeld"]
    E --> L["Test labor and agglomeration deviations with isodapanes"]
    F --> L
    G --> L
    J --> L
    K --> L
```

**Conclusion**

The locational triangle reduces three-point plant siting to a force-equilibrium problem. The optimum is either a vertex (when one pull dominates the resultant of the others) or the interior point at which the angle conditions hold. The material index gives a fast, exact orientation test for the single-source case and a one-sided test for the triangle: $MI\le1$ guarantees a market site, while $MI>1$ only signals that the plant *may* leave the market. Reliable siting with multiple sources requires the vector-based vertex test and angle conditions rather than the index alone.

**Related Topics**

- Weber's location polygon for $n$ points, and the Varignon frame
- Weiszfeld's algorithm: convergence and the Vardi–Zhang modification
- Isotims and isodapanes, with labor-cost and agglomeration deviations
- Center-of-gravity (weighted centroid) method versus the Weber minisum solution
- Rectilinear and $\ell_p$ distance variants of the Weber problem
- Hoover's tapering-rate and terminal-cost extensions
- Moses's input-substitution generalization
- Market-area and spatial-competition models (Hotelling, Lösch)
- Multi-facility location-allocation and Cooper's heuristic