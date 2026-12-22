## Center of Gravity and Median Methods

### Introduction and Scope

The center of gravity (COG) and median methods are continuous single-facility location models. They place one node (a plant, cross-dock, consolidation hub, or distribution center) anywhere on a plane so that the total weighted transport effort to or from a set of fixed points is as small as possible. In a tiered supply chain, the fixed points can be Tier-2 suppliers, Tier-1 suppliers, customers, or downstream stocking points, and the new node sits between two tiers.

These methods are screening tools. They return coordinates, not addresses, and they ignore fixed facility cost, labor, taxes, service-time limits, and land availability. They are normally followed by a discrete evaluation of real candidate sites.

### Problem Definition

**Notation**

| Symbol | Meaning |
| --- | --- |
| $i = 1,\dots,n$ | Fixed points (suppliers, customers, plants) |
| $(x_i, y_i)$ | Coordinates of point $i$ |
| $w_i$ | Weight of point $i$ (shipment volume, or volume × rate per unit-distance) |
| $W = \sum_i w_i$ | Total weight |
| $(x, y)$ | Decision variables: coordinates of the new facility |
| $d_i(x,y)$ | Distance from the facility to point $i$ |

**Objective (minisum):**

$$\min_{x,y}\; f(x,y) = \sum_{i=1}^{n} w_i \, d_i(x,y)$$

The three common distance metrics each lead to a different optimal-solution method:

| Metric | Formula for $d_i$ | Optimal method |
| --- | --- | --- |
| Squared Euclidean | $(x-x_i)^2 + (y-y_i)^2$ | Center of gravity (closed form) |
| Euclidean (straight line) | $\sqrt{(x-x_i)^2 + (y-y_i)^2}$ | Weber problem, Weiszfeld iteration |
| Rectilinear (Manhattan) | $\lvert x-x_i\rvert + \lvert y-y_i\rvert$ | Weighted median (closed form) |

**Choosing weights.** When inbound and outbound flows move at different rates, define the weight as volume times rate, so that costlier flows pull the facility toward them:

$$w_i = V_i \cdot r_i$$

Here $V_i$ is the annual volume and $r_i$ is the transport rate per unit per unit-distance (for example, $0.50 per pallet-km). If the rates are equal, volumes alone can serve as weights.

**Key Points**

- All three methods minimize a weighted distance sum, but each is exactly optimal for a different distance metric.
- The COG is not the true minimizer of Euclidean transport cost, despite common textbook usage. It is a good starting point for it.
- The weighted median solves the rectilinear problem exactly and treats the x and y axes independently.
- Results are continuous coordinates that must be mapped to feasible sites.

### Center of Gravity Method

**Formula**

$$x^* = \frac{\sum_{i=1}^{n} w_i x_i}{\sum_{i=1}^{n} w_i}, \qquad y^* = \frac{\sum_{i=1}^{n} w_i y_i}{\sum_{i=1}^{n} w_i}$$

**Why it works (squared-distance derivation).** For the squared Euclidean objective

$$f(x,y)=\sum_i w_i\left[(x-x_i)^2+(y-y_i)^2\right]$$

setting the partial derivative to zero gives

$$\frac{\partial f}{\partial x} = 2\sum_i w_i (x - x_i) = 0 \;\Rightarrow\; x^* = \frac{\sum_i w_i x_i}{W}$$

The same holds for $y$. The function is convex, so this stationary point is the global minimum. The physical analogy is the balance point of a weightless plane carrying a mass $w_i$ at each location.

**Procedure**

1. List every supply and demand point with its coordinates.
2. Define weights (volume, or volume × rate).
3. Compute the weighted averages $x^*$ and $y^*$.
4. Plot the result and check feasibility (water, terrain, zoning, road access).
5. Evaluate nearby candidate sites using true costs.

**Properties**

- The COG always lies inside the convex hull of the points, since it is a weighted average with positive weights.
- It is sensitive to every point's weight and distance, including far outliers, because distances are effectively squared.
- Doubling all weights leaves the location unchanged. Only relative weights matter.

### Weber Problem and Weiszfeld Refinement

For true straight-line (Euclidean) cost, the optimum is the Weber point. Setting $\partial f/\partial x = 0$ gives

$$\sum_i \frac{w_i (x-x_i)}{d_i} = 0 \;\Rightarrow\; x = \frac{\sum_i w_i x_i / d_i}{\sum_i w_i / d_i}$$

Because $d_i$ depends on $(x,y)$, there is no closed form. The Weiszfeld algorithm iterates this fixed-point relation:

$$x^{(k+1)} = \frac{\sum_i w_i x_i / d_i^{(k)}}{\sum_i w_i / d_i^{(k)}}, \qquad y^{(k+1)} = \frac{\sum_i w_i y_i / d_i^{(k)}}{\sum_i w_i / d_i^{(k)}}$$

with $d_i^{(k)} = \sqrt{(x^{(k)}-x_i)^2 + (y^{(k)}-y_i)^2}$. The first iteration, started at the COG, is a weighted average with weights $w_i/d_i$ instead of $w_i$. This down-weights far points and pulls the solution toward dense, heavy clusters.

**Behavior and caveats**

- The COG is the standard starting point. Any start that does not coincide with a demand point works in the generic case.
- If an iterate lands exactly on a demand point, $d_i = 0$ and the update is undefined. Practical implementations guard against this, and the Vardi–Zhang modification handles it rigorously.
- The objective is convex, so the iteration targets a global optimum. For non-collinear points the optimum is unique. Convergence is typically linear, though speed varies with the data.
- **Majority condition:** if one point's weight satisfies $w_k \ge \sum_{i\neq k} w_i$, that point itself is optimal. A dominant node attracts the facility entirely.

### Median Method

For rectilinear distance the objective separates by axis:

$$f(x,y) = \underbrace{\sum_i w_i\lvert x-x_i\rvert}_{f_x(x)} + \underbrace{\sum_i w_i\lvert y-y_i\rvert}_{f_y(y)}$$

so $x$ and $y$ can be optimized independently.

**Weighted median rule.** Sort the points by $x$. The optimal $x^*$ is the smallest $x_j$ whose cumulative weight reaches half the total:

$$\sum_{x_i \le x_j} w_i \;\ge\; \frac{W}{2}$$

Equivalently, no more than $W/2$ of the weight lies strictly on either side of $x^*$. Repeat the process on the $y$ coordinates.

**Procedure**

1. Sort points by $x$ and accumulate weights until the running sum first reaches $W/2$. That $x_j$ is $x^*$.
2. Sort the points by $y$ and repeat to find $y^*$.
3. If the running sum equals $W/2$ exactly, every value between that point and the next is optimal. Any coordinate in that interval gives the same rectilinear cost, so choose the one that is most feasible.

**Properties**

- The optimal coordinates always coincide with coordinates of existing points, though $x^*$ and $y^*$ may come from different points.
- The solution is robust to extreme outliers, because only the weight ordering matters, not distance magnitudes.
- It reflects grid-like road networks (such as city blocks) better than straight-line models.

### Worked Example

A consolidation hub serves five nodes on a grid (arbitrary distance units). Weights are annual shipment volumes, with equal per-unit-distance rates.

| Node | x | y | Weight |
| --- | --- | --- | --- |
| A | 10 | 20 | 200 |
| B | 30 | 60 | 250 |
| C | 50 | 10 | 100 |
| D | 70 | 50 | 300 |
| E | 90 | 30 | 150 |

The total weight is $W = 1000$.

**Example**

*Center of gravity:*

$$x^* = \frac{10(200)+30(250)+50(100)+70(300)+90(150)}{1000} = \frac{49{,}000}{1000} = 49.0$$



$$y^* = \frac{20(200)+60(250)+10(100)+50(300)+30(150)}{1000} = \frac{39{,}500}{1000} = 39.5$$

*Weighted median.* The half-total is $W/2 = 500$.

- Sorted by $x$: 10 (cum. 200), 30 (450), 50 (550, which is at least 500). So $x^* = 50$.
- Sorted by $y$: 10 (cum. 100), 20 (300), 30 (450), 50 (750, which is at least 500). So $y^* = 50$.

*Weber point.* Weiszfeld iteration from the COG gives:

| Iteration $k$ | $x$ | $y$ | Euclidean cost |
| --- | --- | --- | --- |
| 0 (COG) | 49.0000 | 39.5000 | 32,016.62 |
| 1 | 51.0751 | 42.3345 | 31,711.46 |
| 2 | 52.5230 | 43.2657 | 31,627.46 |
| 3 | 53.5740 | 43.5784 | 31,590.28 |
| 4 | 54.3490 | 43.7183 | 31,570.41 |
| 5 | 54.9256 | 43.8082 | 31,559.26 |
| 6 | 55.3582 | 43.8777 | 31,552.88 |
| 10 | 56.2723 | 44.0457 | 31,544.92 |
| 20 | 56.7405 | 44.1450 | 31,543.75 |
| 40 | 56.7831 | 44.1545 | 31,543.74 |

(svg_diagram) below shows the three solutions relative to the demand nodes.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 440" width="640" height="440" font-family="Arial, Helvetica, sans-serif">
<rect width="640" height="440" fill="#ffffff" />
<text x="320" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#222222">Candidate Locations on the Demand Grid (svg_diagram)</text>
<g stroke="#dddddd" stroke-width="1">
<line x1="132" y1="40" x2="132" y2="400" />
<line x1="204" y1="40" x2="204" y2="400" />
<line x1="276" y1="40" x2="276" y2="400" />
<line x1="348" y1="40" x2="348" y2="400" />
<line x1="420" y1="40" x2="420" y2="400" />
<line x1="60" y1="328" x2="420" y2="328" />
<line x1="60" y1="256" x2="420" y2="256" />
<line x1="60" y1="184" x2="420" y2="184" />
<line x1="60" y1="112" x2="420" y2="112" />
<line x1="60" y1="40" x2="420" y2="40" />
</g>
<line x1="60" y1="400" x2="420" y2="400" stroke="#444444" stroke-width="1.5" />
<line x1="60" y1="400" x2="60" y2="40" stroke="#444444" stroke-width="1.5" />
<g font-size="11" fill="#444444" text-anchor="middle">
<text x="60" y="416">0</text>
<text x="132" y="416">20</text>
<text x="204" y="416">40</text>
<text x="276" y="416">60</text>
<text x="348" y="416">80</text>
<text x="420" y="416">100</text>
</g>
<g font-size="11" fill="#444444" text-anchor="end">
<text x="52" y="404">0</text>
<text x="52" y="332">20</text>
<text x="52" y="260">40</text>
<text x="52" y="188">60</text>
<text x="52" y="116">80</text>
<text x="52" y="44">100</text>
</g>
<text x="240" y="434" text-anchor="middle" font-size="12" fill="#444444">x coordinate</text>
<text x="14" y="220" text-anchor="middle" font-size="12" fill="#444444" transform="rotate(-90 14 220)">y coordinate</text>
<g fill="#9ecae1" stroke="#3182bd" stroke-width="1.5">
<circle cx="96" cy="328" r="8" />
<circle cx="168" cy="184" r="9" />
<circle cx="240" cy="364" r="6" />
<circle cx="312" cy="220" r="10" />
<circle cx="384" cy="292" r="7" />
</g>
<g font-size="11" fill="#08519c" text-anchor="middle">
<text x="96" y="312">A (200)</text>
<text x="168" y="168">B (250)</text>
<text x="240" y="382">C (100)</text>
<text x="312" y="204">D (300)</text>
<text x="384" y="276">E (150)</text>
</g>
<rect x="231.4" y="252.8" width="10" height="10" fill="#e6550d" />
<polygon points="240,213 247,220 240,227 233,220" fill="#31a354" />
<polygon points="264.4,234 271,246 257.8,246" fill="#756bb1" />
<text x="226" y="272" text-anchor="end" font-size="11" font-weight="bold" fill="#e6550d">COG (49.0, 39.5)</text>
<text x="240" y="203" text-anchor="middle" font-size="11" font-weight="bold" fill="#31a354">Median (50, 50)</text>
<text x="278" y="260" text-anchor="start" font-size="11" font-weight="bold" fill="#756bb1">Weber (56.8, 44.2)</text>
<circle cx="452" cy="70" r="6" fill="#9ecae1" stroke="#3182bd" stroke-width="1.5" />
<text x="466" y="74" font-size="11" fill="#222222">Demand node</text>
<text x="466" y="88" font-size="10" fill="#555555">(radius grows with weight)</text>
<rect x="447" y="107" width="10" height="10" fill="#e6550d" />
<text x="466" y="116" font-size="11" fill="#222222">Center of gravity</text>
<polygon points="452,131 459,138 452,145 445,138" fill="#31a354" />
<text x="466" y="142" font-size="11" fill="#222222">Weighted median (rectilinear)</text>
<polygon points="452,157 458,168 446,168" fill="#756bb1" />
<text x="466" y="168" font-size="11" fill="#222222">Weber point (Euclidean)</text>
<text x="446" y="200" font-size="10" fill="#555555">Axes in arbitrary distance units</text>
</svg>

**Output**

Each candidate evaluated under three cost metrics (weight × distance, summed over all nodes):

| Method | Location $(x, y)$ | Euclidean cost | Rectilinear cost | Squared-Euclidean cost |
| --- | --- | --- | --- | --- |
| Center of gravity | (49.000, 39.500) | 32,016.62 | 41,650.00 | **1,093,750.0** |
| Weighted median | (50.000, 50.000) | 32,298.37 | **40,500.00** | 1,205,000.0 |
| Weber (Weiszfeld) | (56.783, 44.154) | **31,543.74** | 41,762.87 | 1,175,991.6 |

Each method wins under exactly the metric it was designed for. In this example the COG is about 1.5% worse than the true Weber optimum on Euclidean cost, and the median is about 2.3% worse. [Inference] Such small gaps suggest that, for similar data, the COG is an adequate screening point when the real distance structure is uncertain; the gap will vary with the geometry and weights.

### Implementation

```python
import math

# (name, x, y, weight)
points = [("A", 10, 20, 200), ("B", 30, 60, 250), ("C", 50, 10, 100),
          ("D", 70, 50, 300), ("E", 90, 30, 150)]

def center_of_gravity(pts):
    W = sum(w for _, _, _, w in pts)
    return (sum(x * w for _, x, _, w in pts) / W,
            sum(y * w for _, _, y, w in pts) / W)

def weighted_median(value_weight_pairs):
    pairs = sorted(value_weight_pairs)
    half = sum(w for _, w in pairs) / 2
    cum = 0.0
    for value, w in pairs:
        cum += w
        if cum >= half:          # returns the lower end if cum == half exactly
            return value

def weiszfeld(pts, start, tol=1e-9, max_iter=1000, eps=1e-12):
    x, y = start
    for k in range(1, max_iter + 1):
        nx = ny = den = 0.0
        for _, px, py, w in pts:
            d = max(math.hypot(x - px, y - py), eps)  # simple singularity guard
            nx += w * px / d
            ny += w * py / d
            den += w / d
        nx, ny = nx / den, ny / den
        if math.hypot(nx - x, ny - y) < tol:
            return nx, ny, k
        x, y = nx, ny
    return x, y, max_iter

def cost(pts, x, y, metric="euclid"):
    if metric == "euclid":
        return sum(w * math.hypot(x - px, y - py) for _, px, py, w in pts)
    if metric == "rect":
        return sum(w * (abs(x - px) + abs(y - py)) for _, px, py, w in pts)
    return sum(w * ((x - px) ** 2 + (y - py) ** 2) for _, px, py, w in pts)

cog = center_of_gravity(points)
med = (weighted_median([(x, w) for _, x, _, w in points]),
       weighted_median([(y, w) for _, _, y, w in points]))
weber = weiszfeld(points, cog)[:2]
```

The `eps` guard only avoids division by zero. It is not the full Vardi–Zhang treatment, so use that variant if a demand point can coincide with an iterate.

### Selecting a Method

```mermaid
flowchart TD
    A["Collect node coordinates and weights"] --> B["Choose distance model"]
    B --> C{"Travel pattern"}
    C -->|"Grid-like road network"| D["Weighted median per axis"]
    C -->|"Straight-line or open network"| E["Center of gravity"]
    E --> F{"Need true Euclidean optimum?"}
    F -->|"Yes"| G["Weiszfeld iterations from COG"]
    F -->|"No"| H["Use COG as screening point"]
    D --> I["Map point to feasible candidate sites"]
    G --> I
    H --> I
    I --> J["Evaluate candidates with full cost model"]
```

### Application to Tiered Supply Chain Structures

- **Inbound hub between tiers.** Place a consolidation or cross-dock node between Tier-1 suppliers and an assembly plant. Use supplier volumes (inbound) times inbound rates as weights, optionally adding the outbound flow to the plant.
- **Distribution center.** Weight each customer or retail zone by outbound volume times outbound rate. If outbound rates per unit-distance exceed inbound rates, the optimum shifts toward customers.
- **Rate asymmetry.** Full-truckload inbound and less-than-truckload outbound flows have different per-unit rates, so using volume alone would misstate the pull of each side.
- **Tier-by-tier use.** Solve each echelon separately: locate the hub between Tier-2 and Tier-1 first, then the distribution node between Tier-1 and customers. [Inference] This sequential approach is a simplification and can be suboptimal compared with a joint multi-echelon model.

### Practical Adjustments

- **Geographic coordinates.** Raw latitude and longitude distort distances because a degree of longitude shrinks with $\cos\varphi$. Project to planar coordinates (for example, UTM), or scale longitude by $\cos\varphi_0$ at a reference latitude $\varphi_0$, or use great-circle distance inside the iteration.
- **Road distance.** Straight-line distance understates road distance. A circuity factor (commonly cited as roughly 1.2–1.4, though it varies by region and network) scales it, and a uniform factor does not change the optimal location.
- **Feasibility.** The solution may fall in water, a protected area, or a mountain. Search for the nearest industrial site, port, or interchange.
- **Candidate evaluation.** Compare 3–5 sites near the optimum using load-distance scores, $\sum_i w_i d_i$ with real road distances, plus fixed costs, labor, tax, and service-time constraints.
- **Service constraints.** If a maximum delivery time applies, check that the final site satisfies it for every node, since the minisum solution does not enforce this.

### Sensitivity Illustration

If node D's weight rises from 300 to 500 (hand calculation, $W = 1200$):

| Method | Original | After change |
| --- | --- | --- |
| COG | (49.0, 39.5) | (52.5, 41.25) |
| Weighted median | (50, 50) | (70, 50) |

The COG shifts smoothly, while the median jumps discontinuously to D's x coordinate once D's cumulative weight crosses the half-total threshold. Re-run the analysis whenever volumes change materially, and consider testing a range of weights.

### Limitations and Pitfalls

| Issue | Effect |
| --- | --- |
| Cost is assumed linear in distance | Real freight has fixed charges, minimums, and tapering rates, so results are approximate |
| Single facility only | Multiple facilities require location-allocation models |
| COG used as the Euclidean optimum | It is not optimal; use Weiszfeld when exactness matters |
| Ignored fixed and operating costs | The cheapest transport point may be an expensive place to operate |
| Distance proxy mismatch | Real networks have rivers, borders, congestion, and one-way routes |
| Weights from stale data | Seasonal or growing volumes can move the optimum |
| Non-unique median | A tie at exactly $W/2$ gives a range of equally optimal coordinates |

Behavior of these methods on real networks varies with data quality and geography, so treat the output as a starting point for evaluation.

**Conclusion**

The center of gravity method is a fast closed-form screening tool that is exact for squared-distance cost and a good starting point for Euclidean cost. The Weiszfeld iteration refines it to the true straight-line optimum, and the weighted median solves the rectilinear case exactly and is robust to outliers. In practice, run the method matching your distance structure, compare the results, map them to feasible sites, and finalize with a full cost evaluation.

**Related Topics**

- Load-distance scoring and weighted factor-rating for site selection
- Multi-facility location-allocation (Cooper's alternating heuristic)
- p-median and capacitated facility location models
- Network optimization with mixed-integer programming (fixed-charge location)
- Multi-echelon network design across supplier tiers
- Great-circle and road-network distance estimation
- Sensitivity and scenario analysis for network design