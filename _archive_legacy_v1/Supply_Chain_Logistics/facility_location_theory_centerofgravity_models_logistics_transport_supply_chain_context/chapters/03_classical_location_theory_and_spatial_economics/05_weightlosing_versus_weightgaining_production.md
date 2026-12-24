## Weight-Losing Versus Weight-Gaining Production

### Overview

In Weber's least-cost location theory, a production process is **weight-losing** if the localized inputs it consumes weigh more than the product it makes. It is **weight-gaining** if the product weighs more than the localized inputs, because weight is added at the plant from **ubiquities** such as water or from packaging. This distinction is the first-pass explanation for why some activities (ore concentration, sugar milling, sawmilling) sit at their raw-material sources, while others (bottling, final assembly, baking) sit near their markets.

The Weber problem is to choose a plant site $X$ that minimizes total transport cost, a weighted sum of Euclidean distances to the input sources and the market. The material index (Weber, 1909) is the scalar diagnostic that classifies a process as weight-losing or weight-gaining.

**Key Points**

- Weight-losing processes are pulled toward materials. Weight-gaining processes are pulled toward the market.
- With one source and one market, the cost is linear along the connecting segment, so the plant sits at an endpoint. The material index (rate-weighted) decides which one.
- With several sources, the index is only a one-sided test. $MI\le 1$ guarantees a market location, but $MI>1$ does not by itself place the plant at a source. Pulls from different directions partly cancel.
- Transport rates matter as much as weights. A process can be weight-neutral yet market-oriented if the product is bulkier, more fragile, or more perishable than the inputs.
- In a multi-stage supply chain, each stage has its own index, so successive stages can lean in different directions.

### Foundations

**Weber problem.** Given fixed points $P_i$ (input sources and markets) with effective weights $w_i=t_i m_i$ (transport rate times tonnage per unit of product), the transport cost at a plant location $X$ is:

$$C(X)=\sum_{i} w_i\,\lVert X-P_i\rVert$$

This function is convex, so the minimizer is unique when the points are not collinear.

**Input classes.** Weber distinguished three kinds of input:

| Input class | Definition | Locational pull |
| --- | --- | --- |
| **Ubiquities** | Available everywhere at the same cost (water, air, common sand) | None. Excluded from the index. |
| **Localized pure materials** | Available only at specific sites, and all of their weight passes into the product | Toward the source, with no weight loss |
| **Localized gross materials** | Available only at specific sites, and part of their weight is lost in processing | Strong pull toward the source |

**Material index and locational weight.** For $m_i$ tonnes of localized material $i$ and $m_p$ tonnes of product:

$$MI=\frac{\sum_i m_i}{m_p},\qquad LW=\frac{\sum_i m_i+m_p}{m_p}=1+MI$$

When transport rates differ by commodity, the **rate-weighted (effective) index** compares cost pulls instead of tonnages:

$$MI_{\text{eff}}=\frac{\sum_i t_i\,m_i}{t_p\,m_p}$$

### Classification

| Class | Condition | Source of the imbalance | Typical orientation |
| --- | --- | --- | --- |
| **Weight-losing** | $MI>1$ | Waste, moisture, slag, or non-product constituents discarded at the plant | Material sources |
| **Weight-neutral** | $MI=1$ | Pure materials only, with nothing lost or added | Indifferent in the one-source case. Other factors decide. |
| **Weight-gaining** | $MI<1$ | Ubiquities or packaging added at the plant | Market |

### Mechanisms of Weight Change

| Direction | Mechanism | Examples |
| --- | --- | --- |
| **Loss** | Removal of gangue or waste rock | Ore concentration, smelting |
| **Loss** | Removal of water | Sugar milling, drying, tomato paste |
| **Loss** | Trimming and by-product separation | Sawmilling, ginning, meat packing |
| **Loss** | Chemical weight loss (gas release, combustion) | Cement calcination, lime burning |
| **Gain** | Addition of ubiquitous water | Bottling, brewing from concentrate |
| **Gain** | Addition of ubiquitous air or sand | Concrete batching, aerated products |
| **Gain** | Packaging and containers | Canned and bottled goods |

**Caveat on ubiquities.** "Ubiquitous" is a modeling assumption. Where water or sand is genuinely scarce or costly, it becomes a localized input. It then enters $MI$ and can reverse the classification.

**Caveat on by-products.** If the by-products of a weight-losing process are sold, they are additional outputs with their own markets. Each by-product market becomes another point in the location problem, and it can pull the plant back toward the market side.

### Two-Point Analysis

Let there be one localized source $M$ and one market $C$ separated by distance $D$. Place the plant at distance $s$ from $M$ along the segment, with effective weights $w_M$ (input pull) and $w_C$ (product pull):

$$C(s)=w_M\,s+w_C\,(D-s)=w_C D+(w_M-w_C)\,s$$

The cost is linear in $s$, so the optimum lies at an endpoint:

- $w_M>w_C$: plant at the **source** (weight-losing).
- $w_M<w_C$: plant at the **market** (weight-gaining).
- $w_M=w_C$: cost is constant along the segment (indifferent).

Sites off the segment never help. For any $X$, the triangle inequality gives $\lVert X-M\rVert+\lVert X-C\rVert\ge D$, so $C(X)\ge\min(w_M,w_C)\,D$, which equals the cost at the better endpoint.

Since $w_M/w_C=MI_{\text{eff}}$, the orientation rule is simply $MI_{\text{eff}}\gtrless 1$.

**Breakeven rate ratio.** Holding tonnages fixed, the plant is indifferent when:

$$\frac{t_p}{t_i}=\frac{m_i}{m_p}=MI$$

A weight-losing process with $MI=4$ moves to the market only if the product's transport rate exceeds four times the input rate.

**Example**

Three single-source cases, each with a source–market distance of $D=100$ km. Cost is per unit of product.

| Case | Inputs | Product | Rates | $MI_{\text{eff}}$ | Cost at source | Cost at market | Plant site |
| --- | --- | --- | --- | --- | --- | --- | --- |
| **A.** Ore to metal (weight-losing) | 4 t ore | 1 t | $t_i=1$, $t_p=1.2$ | $4/1.2=3.33$ | $1.2\cdot100=120$ | $4\cdot100=400$ | **Source** |
| **B.** Concentrate to beverage (weight-gaining) | 0.2 t concentrate, plus ubiquitous water | 1 t | $t_i=t_p=1$ | $0.2$ | $1\cdot100=100$ | $0.2\cdot100=20$ | **Market** |
| **C.** Components to bulky product (weight-neutral) | 1 t | 1 t | $t_i=1$, $t_p=1.5$ | $1/1.5=0.67$ | $1.5\cdot100=150$ | $1\cdot100=100$ | **Market** |

Case C is weight-neutral in tonnage but "cost-gaining": the product is more expensive to ship per tonne-kilometre than the inputs (bulk, fragility, perishability), so the market pull wins.

(svg_diagram) of the endpoint property for Cases A and B:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 440 320" width="440" height="320" role="img" font-family="sans-serif">
<title>Transport cost along the source-market segment (svg_diagram)</title>
<text x="220" y="18" text-anchor="middle" font-size="14" fill="currentColor">Transport Cost Along the Source–Market Segment (svg_diagram)</text>
<line x1="60" y1="250" x2="360" y2="250" stroke="#888" stroke-width="1.5" />
<line x1="60" y1="250" x2="60" y2="40" stroke="#888" stroke-width="1.5" />
<line x1="60" y1="250" x2="60" y2="256" stroke="#888" stroke-width="1" />
<line x1="210" y1="250" x2="210" y2="256" stroke="#888" stroke-width="1" />
<line x1="360" y1="250" x2="360" y2="256" stroke="#888" stroke-width="1" />
<text x="60" y="270" text-anchor="middle" font-size="11" fill="currentColor">0 (source M)</text>
<text x="210" y="270" text-anchor="middle" font-size="11" fill="currentColor">50</text>
<text x="360" y="270" text-anchor="middle" font-size="11" fill="currentColor">100 (market C)</text>
<text x="210" y="292" text-anchor="middle" font-size="11" fill="currentColor">Plant position s (km from source)</text>
<text x="14" y="145" font-size="11" fill="currentColor" transform="rotate(-90 14,145)" text-anchor="middle">Cost per unit of product</text>
<text x="54" y="254" text-anchor="end" font-size="10" fill="currentColor">0</text>
<text x="54" y="187" text-anchor="end" font-size="10" fill="currentColor">120</text>
<text x="54" y="44" text-anchor="end" font-size="10" fill="currentColor">400</text>
<line x1="60" y1="187" x2="360" y2="40" stroke="#c0392b" stroke-width="2.5" />
<line x1="60" y1="197.5" x2="360" y2="239.5" stroke="#2a7ab0" stroke-width="2.5" />
<circle cx="60" cy="187" r="5" fill="#c0392b" />
<circle cx="360" cy="239.5" r="5" fill="#2a7ab0" />
<text x="200" y="102" font-size="12" fill="#c0392b" transform="rotate(-22 200,102)">Case A (weight-losing): minimum at M</text>
<text x="170" y="236" font-size="12" fill="#2a7ab0" transform="rotate(7 170,236)">Case B (weight-gaining): minimum at C</text>
</svg>

### Multiple Sources

With two or more localized sources, the orientation depends on the **vector resultant** of the material pulls, not on their scalar sum.

**Vertex condition.** The plant sits at the market $C$ if and only if the resultant of the material pulls does not exceed the market pull. Let $\mathbf u_j$ be the unit vector from $C$ toward source $j$:

$$\left\lVert\sum_j w_j\,\mathbf u_j\right\rVert\le w_C$$

**Pull concentration.** Define $\rho=\dfrac{\lVert\sum_j w_j\mathbf u_j\rVert}{\sum_j w_j}\in[0,1]$, which is 1 when all sources lie in the same direction from the market and smaller when they are spread out. With a uniform rate, the market is optimal if and only if:

$$MI\le\frac{1}{\rho}$$

Two consequences follow:

1. $MI\le1$ is sufficient for a market location, since $\rho\le1$.
2. $MI>1$ is necessary but not sufficient for leaving the market. The more dispersed the sources, the larger the index must be before the plant departs.

**Interior optimum.** If no vertex condition holds, the optimum is interior and satisfies the force equilibrium $\sum_i w_i\mathbf u_i=\mathbf 0$. For three points this is Launhardt's locational triangle, and for more points it is found by Weiszfeld's iteration $X^{(k+1)}=\sum_i (w_iP_i/d_i)\big/\sum_i (w_i/d_i)$, where $d_i=\lVert X^{(k)}-P_i\rVert$.

**Example**

Fix two sources $M_1=(-6,0)$ and $M_2=(6,0)$, each with $w=5$, and a market $C=(0,8)$. Vary the product weight $w_C$ (uniform rate of 1 per tonne-km), so $MI=10/w_C$.

From the market, the unit vectors to the sources are $(\mp0.6,\,-0.8)$, so the material resultant is $5(-0.6,-0.8)+5(0.6,-0.8)=(0,-8)$ with norm 8. Then $\rho=8/10=0.8$, and the market is optimal if and only if $w_C\ge8$, i.e. $MI\le1.25$.

| $w_C$ | $MI$ | Class | Optimal site | Total cost |
| --- | --- | --- | --- | --- |
| 15 | 0.67 | Weight-gaining | Market $(0,8)$ | 100.00 |
| 10 | 1.00 | Weight-neutral | Market $(0,8)$ | 100.00 |
| 8 | 1.25 | Weight-losing | Market $(0,8)$ (boundary) | 100.00 |
| 6 | 1.67 | Weight-losing | Interior $(0,4.5)$ | 96.00 |
| 2 | 5.00 | Weight-losing | Interior $(0,\sqrt{1.5})\approx(0,1.225)$ | ≈ 74.79 |

For $w_C=6$, the force balance holds at $(0,4.5)$. The distances are $d_1=d_2=7.5$ and $d_3=3.5$, the unit vectors are $(\mp0.8,-0.6)$ and $(0,1)$, and $5(-0.8,-0.6)+5(0.8,-0.6)+6(0,1)=(0,0)$.

For $w_C=2$, the first-order condition in $y$ is $\dfrac{10y}{\sqrt{36+y^2}}=2$, which gives $y^2=1.5$. The cost is $10\sqrt{37.5}+2(8-1.2247)\approx74.79$, compared with 76 at the midpoint $(0,0)$ and 100 at the market.

The cases with $MI=1.25$ and $MI=1.67$ show why the index alone cannot locate the plant when sources are dispersed.

### Multi-Stage Supply Chains

A product chain consists of several processing stages, and each stage is a separate Weber problem with its own index. Early stages typically shed the most weight, so they locate at the source. Later stages shed less and are decided by rates, markets, and other factors.

| Stage | Transformation (illustrative) | $MI$ | Tendency |
| --- | --- | --- | --- |
| Concentrating | ~100 t ore to ~2 t concentrate | ≈ 50 | Strongly at the mine |
| Smelting and refining | ~2 t concentrate to ~0.5 t metal | ≈ 4 | Toward material sources, fuel and power permitting |
| Fabrication | ~0.5 t metal to ~0.5 t product | ≈ 1 | Rates, labor, and markets decide |

These figures are illustrative round numbers, not industry data. Actual ratios depend on ore grade, recovery, and technology.

### Typical Industries

Index values are approximate and vary widely with technology, yield, and grade.

| Process | Direction | Rough $MI$ | Note |
| --- | --- | --- | --- |
| Low-grade ore concentration | Losing | Tens to 100+ | Most input weight is waste |
| Beet sugar milling | Losing | About 6–8 | Beets are bulky and perishable |
| Sawmilling | Losing | About 2 | Bark, sawdust, and trimmings are discarded |
| Cement | Losing | About 1.5 or more | Weight lost in calcination |
| Component assembly | Neutral | About 1 | Rates, labor, and market access decide |
| Bottling from concentrate | Gaining | Well below 1 | Water is added at the plant |
| Fresh bakery goods | Gaining or rate-driven | At or below 1 | Perishability raises the product's rate |

### Beyond Tonnage

- **Bulk and perishability.** Products that are bulky, fragile, or perishable have high $t_p$, which pushes $MI_{\text{eff}}$ below the tonnage ratio and favors market locations (furniture, glassware, fresh food).
- **Value density.** High-value, low-weight goods have small transport-cost shares, so transport cost differences are minor and other location factors dominate.
- **Tapering rates and terminal costs.** Real rate schedules are concave in distance and include fixed terminal charges, which favor break-of-bulk points such as ports and rail transfers (Hoover's extension). The endpoint property of the two-point case can then fail.
- **Postponement and customization.** Modern supply chains keep products in a weight-light or compact intermediate form and complete the weight-gaining or bulk-gaining steps (filling, final assembly, packaging, kitting) near demand.

### Computation

The script classifies a process, applies the vertex test, and falls back on Weiszfeld's iteration for interior optima. It reproduces the multi-source table and the three two-point cases.

```python
import numpy as np

def classify(mi, tol=1e-9):
    if abs(mi - 1) <= tol:
        return "weight-neutral"
    return "weight-losing" if mi > 1 else "weight-gaining"

def vertex_index(P, w, tol=1e-9):
    """Index i if the optimum sits exactly at P[i], else None."""
    for i in range(len(w)):
        g = sum(w[j] * (P[i] - P[j]) / np.linalg.norm(P[i] - P[j])
                for j in range(len(w)) if j != i)
        if np.linalg.norm(g) <= w[i] + tol:
            return i
    return None

def weiszfeld(P, w, tol=1e-10, max_iter=10000):
    x = (w[:, None] * P).sum(0) / w.sum()        # start at weighted centroid
    for _ in range(max_iter):
        d = np.linalg.norm(P - x, axis=1)
        x_new = (w[:, None] * P / d[:, None]).sum(0) / (w / d).sum()
        if np.linalg.norm(x_new - x) < tol:
            return x_new
        x = x_new
    return x

def two_point(name, m_in, t_in, m_out, t_out, dist):
    mi_eff = (t_in * m_in) / (t_out * m_out)
    at_source = t_out * m_out * dist             # product shipped to market
    at_market = t_in * m_in * dist               # inputs shipped to market
    if abs(at_source - at_market) < 1e-9:
        site = "indifferent"
    else:
        site = "source" if at_source < at_market else "market"
    print(f"{name}: MI_eff={mi_eff:.2f} cost@source={at_source:.0f} "
          f"cost@market={at_market:.0f} -> {site}")

# Multi-source scenario: two sources, one market
SOURCES = np.array([(-6.0, 0.0), (6.0, 0.0)])
MARKET = np.array([0.0, 8.0])
W_SRC = np.array([5.0, 5.0])

for wc in (15, 10, 8, 6, 2):
    P = np.vstack([SOURCES, MARKET])
    w = np.append(W_SRC, wc)
    mi = W_SRC.sum() / wc
    k = vertex_index(P, w)
    if k is None:
        x, where = weiszfeld(P, w), "interior"
    else:
        x, where = P[k], ("market vertex" if k == 2 else "source vertex")
    cost = (w * np.linalg.norm(P - x, axis=1)).sum()
    print(f"w_C={wc:>2}  MI={mi:.2f}  {classify(mi):<14} "
          f"site=({x[0]:.3f}, {x[1]:.3f})  [{where}]  cost={cost:.3f}")

# Single-source cases A, B, C
two_point("A", 4.0, 1.0, 1.0, 1.2, 100)
two_point("B", 0.2, 1.0, 1.0, 1.0, 100)
two_point("C", 1.0, 1.0, 1.0, 1.5, 100)
```

**Output**

```plaintext
w_C=15  MI=0.67  weight-gaining site=(0.000, 8.000)  [market vertex]  cost=100.000
w_C=10  MI=1.00  weight-neutral site=(0.000, 8.000)  [market vertex]  cost=100.000
w_C= 8  MI=1.25  weight-losing  site=(0.000, 8.000)  [market vertex]  cost=100.000
w_C= 6  MI=1.67  weight-losing  site=(0.000, 4.500)  [interior]  cost=96.000
w_C= 2  MI=5.00  weight-losing  site=(0.000, 1.225)  [interior]  cost=74.788
A: MI_eff=3.33 cost@source=120 cost@market=400 -> source
B: MI_eff=0.20 cost@source=100 cost@market=20 -> market
C: MI_eff=0.67 cost@source=150 cost@market=100 -> market
```

Exact digits and column spacing may vary with the NumPy version and tolerance settings. The vertex test is run before Weiszfeld's iteration so the iteration never lands on a data point, where its formula would divide by zero.

### Decision Flow

```mermaid
flowchart TD
    A["Classify inputs: ubiquities, pure localized, gross localized"] --> B["Compute tonnage MI and rate-weighted MI_eff"]
    B --> C{"How many localized sources?"}
    C -- "One source plus market" --> D{"Compare MI_eff with 1"}
    D -- "Above 1: weight-losing" --> E["Plant at the material source"]
    D -- "Below 1: weight-gaining" --> F["Plant at the market"]
    D -- "Equal to 1" --> G["Indifferent along the segment"]
    C -- "Two or more sources plus market" --> H{"Is the market pull at least the resultant of the material pulls?"}
    H -- "Yes" --> F
    H -- "No" --> I["Interior or source vertex: solve force balance or run Weiszfeld"]
    E --> J["Check by-product markets, labor, agglomeration, tapering rates"]
    F --> J
    G --> J
    I --> J
```

### Limitations

- **Fixed coefficients.** Input substitution would change $MI$ and can move the optimum (Moses's generalization addresses this).
- **Ubiquity assumption.** Classifying an input as ubiquitous removes it from the index. If it is in fact localized or costly, the classification can flip.
- **Linear rates on an isotropic plane.** Real networks have tapering rates, terminal costs, and barriers, and these can create intermediate optima at transfer points.
- **Fixed demand and prices.** The model minimizes cost and does not capture market-area competition or revenue effects.
- **Single plant, single period.** Multi-facility and multi-period decisions require location-allocation models.
- **Index as a heuristic.** For dispersed sources, the vertex test or force-balance solution is needed. The index alone only bounds the answer on one side.

**Conclusion**

Weight-losing production is pulled toward materials and weight-gaining production toward the market, because the plant should be placed where the heavier of the two flows travels the shortest distance. With a single source the rule is exact and endpoint-valued. With several sources the rule weakens to a one-sided test: $MI\le1$ guarantees a market site, but $MI>1$ must be checked against the geometry through the pull concentration $\rho$, the vertex condition, or a numerical solution of the force balance. Rate differences from bulk, perishability, and fragility can override the tonnage-based classification, so the rate-weighted index is the safer diagnostic.

**Related Topics**

- Launhardt's locational triangle and the angle conditions
- Weiszfeld's algorithm and the Vardi–Zhang modification
- Isotims, isodapanes, and labor-cost or agglomeration deviations
- Center-of-gravity (weighted centroid) method versus the Weber minisum solution
- Hoover's tapering-rate and terminal-cost extensions
- Moses's input-substitution generalization
- Rectilinear and $\ell_p$ distance variants
- Postponement and downstream differentiation in supply chain design
- Multi-facility location-allocation and Cooper's heuristic