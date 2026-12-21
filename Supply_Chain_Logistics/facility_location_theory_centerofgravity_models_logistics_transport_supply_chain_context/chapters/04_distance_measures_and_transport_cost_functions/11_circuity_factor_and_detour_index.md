## Circuity Factor and Detour Index

Facility location models need a transport distance for every origin-destination pair. A **geodesic distance** is the shortest path along the Earth's surface, while a **network distance** is the length of the best feasible path along real roads, from a shortest-path algorithm on a road graph. The two differ because roads do not run in straight lines. The **circuity factor** (also called the detour index, route factor, or detour ratio) measures this difference as a ratio. It lets an analyst convert cheap straight-line distances into realistic road distances without routing every pair. This reference covers definitions, the geometry that produces circuity, estimation methods, distance-dependent models, time and cost variants, use in location models, validation, and common pitfalls.

### Definitions and Notation

For an origin-destination pair $(i,j)$, let $d^{\text{geo}}_{ij}$ be the straight-line (geodesic or planar Euclidean) distance and $d^{\text{net}}_{ij}$ the shortest-path network distance. The **circuity factor** is:

$$\gamma_{ij} = \frac{d^{\text{net}}_{ij}}{d^{\text{geo}}_{ij}} \ge 1$$

The **excess detour** is $(\gamma_{ij}-1)\times 100\%$. A value of $\gamma=1.30$ means the road route is 30% longer than the straight line.

#### Naming Conventions

Terminology differs across the literature, so always check which direction a published "detour index" uses.

| Term | Typical definition | Range |
| --- | --- | --- |
| Circuity factor, route factor, detour ratio | $d^{\text{net}}/d^{\text{geo}}$ | $\ge 1$ |
| Excess detour (percent) | $(d^{\text{net}}/d^{\text{geo}}-1)\times100$ | $\ge 0$ |
| Directness, efficiency, inverse detour index | $d^{\text{geo}}/d^{\text{net}}$ | $(0,1]$ |
| Sinuosity | path length / chord length for a single road or river segment | $\ge 1$ |

Sinuosity describes the winding of one linear feature. Circuity describes the performance of an entire network between two points.

#### Variants by Weight Type

- **Distance circuity** $\gamma_d$: network length divided by straight-line length.
- **Time circuity** $\gamma_t$: network travel time divided by a reference time, usually $d^{\text{geo}}/v_{\text{ref}}$.
- **Cost circuity** $\gamma_c$: generalized network cost (distance, time, tolls) divided by the same cost evaluated on the straight line.

#### Aggregate Measures

For a sample of $n$ pairs, several aggregates are in use:

- **Mean of ratios**: $\bar\gamma = \frac{1}{n}\sum_k \gamma_k$
- **Ratio of sums**: $\hat\gamma = \sum_k d^{\text{net}}_k \big/ \sum_k d^{\text{geo}}_k$
- **Median of ratios**: robust to a few extreme detours
- **Global efficiency** of a spatial network: $E = \frac{1}{N(N-1)}\sum_{i\ne j} d^{\text{geo}}_{ij}/d^{\text{net}}_{ij}$, the average inverse circuity over all node pairs

**Key Points**

- Circuity is at least 1 by construction when the straight-line measure is the true shortest surface path. Values below 1 in data indicate measurement problems, covered in the validation section.
- Circuity is a property of the pair, the network, the weight, and the routing profile. A truck profile and a car profile give different values for the same pair.
- Averages of ratios and ratios of averages answer different questions, so choose the aggregate by the downstream use.

### Geometric Sources of Circuity

Circuity arises from several independent mechanisms:

- **Network topology**: the road layout restricts travel to certain directions (grid, radial, or irregular patterns).
- **Barriers**: rivers, bays, mountains, railways, and protected areas that can be crossed only at bridges, passes, or gates.
- **Access and egress**: the first and last segments between a point and the nearest through road.
- **Hierarchy**: a faster, longer highway route can beat a shorter local route when the weight is travel time.
- **Traffic rules**: one-way streets, turn bans, and truck restrictions.
- **Intermodal links**: ferries and ports, which impose geographic detours in archipelagic regions.

#### Rectilinear Grid

On a square grid with axis-aligned streets, a trip whose straight line makes angle $\theta$ with the street axes has circuity:

$$\gamma(\theta) = |\cos\theta| + |\sin\theta|$$

This equals 1 for trips along a street axis and reaches its maximum $\sqrt{2}\approx 1.414$ at $\theta=45^\circ$. Averaged over uniformly distributed orientations:

$$\bar\gamma_{\text{grid}} = \frac{1}{2\pi}\int_0^{2\pi}\big(|\cos\theta|+|\sin\theta|\big)\,d\theta = \frac{4}{\pi}\approx 1.273$$

This is the theoretical origin of the Manhattan ($L_1$) distance as a model of urban street networks.

#### Triangular Lattice

If streets run in three directions $60^\circ$ apart, the worst-case trip lies midway between two street directions. Decomposing it into two legs gives a maximum circuity of $2/\sqrt{3}\approx 1.155$. Averaged over orientation, the circuity is about 1.103. More street directions therefore reduce circuity, which is one reason dense, multi-directional street layouts have more direct travel than rigid grids.

| Network geometry | Maximum $\gamma$ | Mean $\gamma$ (uniform orientation) |
| --- | --- | --- |
| Square grid (2 directions, $90^\circ$) | $\sqrt{2}\approx1.414$ | $4/\pi\approx1.273$ |
| Triangular lattice (3 directions, $60^\circ$) | $2/\sqrt{3}\approx1.155$ | $\approx1.103$ |
| Fully isotropic (continuous directions) | 1 | 1 |
| Radial hub-and-spoke (via center) | unbounded for pairs near each other on different spokes | depends on spoke count and distance |

For a radial network, two points at distances $r_1$ and $r_2$ from the center on different spokes are connected by a path of length about $r_1+r_2$, whatever their angular separation. Circuity can be very high for nearby points on different spokes unless ring roads exist.

#### Lp Norm Connection

The weighted $L_p$ distance used to approximate road networks is:

$$d_p = k\left(|\Delta x|^p + |\Delta y|^p\right)^{1/p}$$

For $1\le p\le 2$, its maximum ratio to the Euclidean distance (at $45^\circ$ to the axes) is $2^{1/p-1/2}$. This is $\sqrt{2}$ for $p=1$, about 1.122 for $p=1.5$, and 1 for $p=2$. The scale parameter $k$ absorbs the overall circuity level, and $p$ controls how strongly circuity depends on orientation.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 310" width="100%" role="img">
<title>Circuity on a Rectilinear Network (svg_diagram)</title>
<text x="360" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Circuity on a Rectilinear Network (svg_diagram)</text>
<g stroke="currentColor" stroke-opacity="0.15" stroke-width="1">
<line x1="90" y1="60" x2="90" y2="240" /><line x1="170" y1="60" x2="170" y2="240" /><line x1="250" y1="60" x2="250" y2="240" /><line x1="330" y1="60" x2="330" y2="240" /><line x1="410" y1="60" x2="410" y2="240" /><line x1="490" y1="60" x2="490" y2="240" /><line x1="570" y1="60" x2="570" y2="240" />
<line x1="70" y1="80" x2="600" y2="80" /><line x1="70" y1="150" x2="600" y2="150" /><line x1="70" y1="220" x2="600" y2="220" />
</g>
<line x1="90" y1="220" x2="570" y2="80" stroke="currentColor" stroke-width="2" stroke-dasharray="8,5" />
<polyline points="90,220 570,220 570,80" fill="none" stroke="currentColor" stroke-width="3" />
<polyline points="90,220 210,220 210,185 330,185 330,150 450,150 450,115 570,115 570,80" fill="none" stroke="currentColor" stroke-width="1.5" />
<circle cx="90" cy="220" r="7" fill="currentColor" />
<circle cx="570" cy="80" r="7" fill="currentColor" />
<text x="78" y="248" font-size="13" fill="currentColor">A</text>
<text x="578" y="72" font-size="13" fill="currentColor">B</text>
<text x="300" y="130" font-size="12" fill="currentColor" transform="rotate(-16 300 130)">straight line: 500 units</text>
<text x="330" y="238" font-size="12" fill="currentColor">L-shaped grid path: 480 + 140 = 620 units</text>
<text x="612" y="150" font-size="12" fill="currentColor">staircase path:</text>
<text x="612" y="166" font-size="12" fill="currentColor">also 620 units</text>
<text x="360" y="285" text-anchor="middle" font-size="13" fill="currentColor">Any monotone grid path has length |Δx| + |Δy| = 620, so γ = 620 / 500 = 1.24</text>
</svg>

**Key Points**

- On a pure rectilinear grid, circuity depends only on trip orientation, not on trip length. Real networks also show distance dependence because short trips pay a fixed access detour.
- Real circuity is typically lower than the theoretical grid value for long trips, because highways and diagonal arterials give more directional options.

### Measuring Circuity

#### Choosing the Straight-Line Measure

The numerator and denominator must be measured consistently:

- Use an ellipsoidal geodesic (Karney's algorithm) or the haversine formula on geographic coordinates. Haversine assumes a sphere and differs from the ellipsoidal geodesic by up to roughly 0.3% to 0.5%.
- Alternatively, use planar Euclidean distance in a projected coordinate system with metric units. A projection's local scale factor $k$ biases the straight-line measure by about $k-1$, so choose a projection with small distortion over the study area.
- Never compute Euclidean distance on raw latitude and longitude in degrees, because a degree of longitude is shorter than a degree of latitude away from the equator.

#### Sampling Design

1. Draw origin-destination pairs that represent the actual demand and supply geography, such as customer-to-depot pairs, instead of arbitrary random points.
2. Stratify by distance band (for example, under 10 km, 10 to 50 km, 50 to 200 km, over 200 km) and by terrain or region type, so the sample covers the range of conditions the model will use.
3. Compute network distances with a routing engine using the intended vehicle profile and weight (length for distance circuity, time for time circuity).
4. Snap points to the network and record the snapping distance. Discard or flag pairs whose snapping distance is large relative to the trip length.
5. Compute both directions when one-way streets matter, since $d^{\text{net}}_{ij}\ne d^{\text{net}}_{ji}$ in general.

[Inference] Several hundred pairs per stratum usually give stable estimates of a single regional factor, but the required sample size depends on the variance of $\gamma$ in the region, so use a bootstrap to check stability.

#### Choosing an Estimator

Different aggregates answer different questions.

| Estimator | Formula | Best for | Known behavior |
| --- | --- | --- | --- |
| Ratio of sums | $\sum d^{\text{net}}/\sum d^{\text{geo}}$ | Total transport cost or total distance estimates | Weights long trips more heavily; preserves the total |
| Mean of ratios | $\frac{1}{n}\sum \gamma_k$ | Describing the typical trip | Inflated by short trips with large relative detours |
| Median of ratios | $\text{median}(\gamma_k)$ | Robust summary | Resistant to outliers, ignores tails that may matter for cost |
| OLS through origin | $\sum d^{\text{geo}}d^{\text{net}}\big/\sum (d^{\text{geo}})^2$ | Fitting $d^{\text{net}}=\gamma d^{\text{geo}}$ by least squares | Dominated by the longest pairs |
| Weighted ratio of sums | $\sum w_k d^{\text{net}}_k\big/\sum w_k d^{\text{geo}}_k$ | Demand-weighted cost models | Matches the weighting of the objective function |

When the factor will be used in a demand-weighted objective such as total weighted distance, a demand-weighted ratio of sums is usually the most consistent choice, because it reproduces the objective's weighting.

### Distance-Dependent Circuity Models

A single constant is a coarse model, because circuity usually declines as trip length grows. Short trips carry a roughly fixed detour for access, egress, and local street layout. Long trips can use arterials and highways with more direct alignments.

| Model | Form | Circuity implied | Fitting method |
| --- | --- | --- | --- |
| Constant | $d^{\text{net}}=\gamma\,d^{\text{geo}}$ | $\gamma$ | Estimators above |
| Affine | $d^{\text{net}}=\alpha+\beta\,d^{\text{geo}}$ | $\beta+\alpha/d^{\text{geo}}$ (declines toward $\beta$) | OLS, optionally weighted |
| Power law | $d^{\text{net}}=a\,(d^{\text{geo}})^{b}$ | $a\,(d^{\text{geo}})^{b-1}$; declines when $b<1$ | OLS on logs, or nonlinear least squares |
| Weighted $L_p$ | $d=k\big(|\Delta x|^p+|\Delta y|^p\big)^{1/p}$ in a projected CRS, optionally with rotated axes | Orientation-dependent | Nonlinear least squares on $k,p$ (and rotation angle) |
| Piecewise by distance band | separate $\gamma$ per band | Step function | Per-band estimators |

The affine model has a direct interpretation. $\alpha$ is a fixed access detour in kilometres, and $\beta$ is the long-distance circuity. The power-law model is convenient because it needs only two parameters, but it assumes circuity changes smoothly with distance.

**Key Points**

- Back-transforming a log-log regression to the original scale introduces a retransformation bias (the predicted mean is biased low). A smearing correction or direct nonlinear least squares avoids this.
- Variance of $d^{\text{net}}$ usually grows with distance (heteroscedasticity), so weighted least squares or relative-error loss functions often fit better than plain OLS.
- A fitted model is valid only within the distance range of its sample. Extrapolating beyond that range is unreliable.
- The lower envelope of circuity versus distance is sometimes called the minimum circuity frontier. It indicates the best directness achievable in the region and is useful for diagnosing missing links.

#### Typical Magnitudes

The ranges below are rough orientation values, not authoritative constants.

| Context | Typical $\gamma$ range | Notes |
| --- | --- | --- |
| Dense urban street grid, short trips | roughly 1.2 to 1.4 | Close to the $4/\pi\approx1.27$ grid value [Inference] |
| Intercity trips on a developed highway system | roughly 1.1 to 1.3 | Often cited near 1.2 for national averages in published studies [Unverified, check the original sources] |
| Mountainous, riverine, or coastal terrain | roughly 1.4 to 2 or more | Barriers force long detours [Inference] |
| Island and archipelago settings with ferries | highly variable | Pairs without a connecting link have undefined $\gamma$; ferry routes can add large detours [Inference] |

Published work on this topic includes country-level circuity factors for road distance estimation (Ballou and co-authors, 2002), analyses of the minimum circuity frontier in commuting (Levinson and El-Geneidy, 2009), and mathematical models of inter-city road distances (Love and Morris, 1972). [Unverified] Exact figures in these sources should be checked against the originals before citing.

### Time and Cost Circuity

For travel time, the network time and the straight-line time are related through speeds. If the average network speed is $v_{\text{net}}=d^{\text{net}}/t$, the **effective speed measured along the straight line** is:

$$v_{\text{eff}}=\frac{d^{\text{geo}}}{t}=\frac{v_{\text{net}}}{\gamma_d}$$

**Example**

A truck averages 60 km/h along its road route, and the route has distance circuity $\gamma_d=1.3$. Its effective speed over the straight-line distance is $60/1.3\approx 46.2$ km/h. A model that applies 60 km/h to straight-line distances would underestimate travel time by about 23%.

For generalized cost, the same idea applies with a cost function. If the unit cost per kilometre is $c_1$ and a fixed cost per trip is $c_0$:

$$\hat c_{ij}=c_0+c_1\,\gamma\,d^{\text{geo}}_{ij}$$

Time circuity and distance circuity differ because the fastest path is rarely the shortest. A network with a fast but indirect highway can show high distance circuity but low time circuity relative to a slow direct road.

### Using Circuity in Location Models

The **Weber problem** chooses a facility location $\mathbf{x}$ to minimize total weighted transport cost $\sum_i w_i\,f(d(\mathbf{x},\mathbf{a}_i))$ over demand points $\mathbf{a}_i$ with weights $w_i$. The **p-median problem** chooses $p$ sites from a discrete set to minimize total weighted distance. Circuity enters both through the distance function.

#### Effect of a Uniform Constant

If $f$ is linear and every pair has the same circuity $\gamma$, the objective is multiplied by a constant:

$$\arg\min_{\mathbf{x}}\sum_i w_i\,\gamma\,\|\mathbf{x}-\mathbf{a}_i\| = \arg\min_{\mathbf{x}}\sum_i w_i\,\|\mathbf{x}-\mathbf{a}_i\|$$

The optimal location is unchanged. Only the objective value scales by $\gamma$. This is why planar center-of-gravity and Weiszfeld solutions often remain good starting points even when absolute distances are unrealistic. The same scale invariance holds for the squared-distance centroid and for the p-median ranking of sites.

The invariance breaks in these situations:

- **Nonlinear cost functions**: tiered tariffs, concave rates, or step costs make the optimum depend on the actual distances.
- **Fixed plus variable costs**: a trip-level fixed cost $c_0$ does not scale with $\gamma$, so the balance between fixed and distance-based costs shifts.
- **Constraints in distance units**: budget limits, maximum route lengths, and coverage radii are defined in real distance.
- **Spatially varying circuity**: $\gamma$ differs across the region.

#### Spatially Varying Circuity

If circuity depends on location, the objective becomes:

$$C(\mathbf{x})=\sum_i w_i\,\gamma(\mathbf{x},\mathbf{a}_i)\,\|\mathbf{x}-\mathbf{a}_i\|$$

Sites in areas with lower circuity (well-connected corridors) look better than their straight-line distances suggest. Sites near barriers or sparse road networks look worse. A common practical approach is to estimate regional factors $\gamma_r$ for zones or corridors and apply the factor of the zone containing each origin-destination pair.

#### Coverage Models

For a covering model with network coverage radius $R_{\text{net}}$, using geodesic distances requires an adjusted radius:

$$R_{\text{geo}}=\frac{R_{\text{net}}}{\gamma}$$

**Example**

A service promise requires delivery within 30 km of road distance. With $\gamma=1.3$, the equivalent straight-line radius is $30/1.3\approx 23.1$ km. Using 30 km as a straight-line radius would overstate coverage substantially. Because circuity varies spatially, this approximation can still over-cover some areas and under-cover others, so the shortlisted sites should be verified with network distances.

#### Screening Workflow

1. Compute geodesic distances between demand points and candidate sites.
2. Convert to approximate network distances with a calibrated $\gamma$ or distance-dependent model.
3. Solve the location model (for example, a p-median) on the approximate matrix.
4. Take the best candidate sites, plus near-ties, and compute exact network distances for those only.
5. Re-solve or re-rank with the exact distances, and check whether the ranking changed.

#### Sensitivity and Error Propagation

If $\gamma$ is uncertain by a relative error $\delta\gamma/\gamma$, the total cost estimate is uncertain by about the same relative amount when circuity is uniform. What matters more for siting is **ranking stability**. Solve the model across a plausible range of $\gamma$ (for example, the 10th to 90th percentile of the sampled values) and check whether the selected sites change. If they do not, the choice is robust to circuity uncertainty.

### Worked Example and Implementation

**Example**

Five sampled pairs have the following straight-line and road distances in kilometres.

| Pair | $d^{\text{geo}}$ | $d^{\text{net}}$ | $\gamma$ |
| --- | --- | --- | --- |
| 1 | 5 | 8 | 1.60 |
| 2 | 10 | 14 | 1.40 |
| 3 | 20 | 26 | 1.30 |
| 4 | 50 | 63 | 1.26 |
| 5 | 100 | 122 | 1.22 |

The sample is for illustration only. A real calibration needs hundreds of pairs.

```python
import numpy as np

def haversine_km(lat1, lon1, lat2, lon2, R=6371.0088):
    """Great-circle distance in km between coordinates given in degrees."""
    p1, p2 = np.radians(lat1), np.radians(lat2)
    dphi = p2 - p1
    dlmb = np.radians(lon2) - np.radians(lon1)
    a = np.sin(dphi / 2) ** 2 + np.cos(p1) * np.cos(p2) * np.sin(dlmb / 2) ** 2
    return 2 * R * np.arcsin(np.sqrt(a))

def bootstrap_ci(geo, net, n_boot=2000, seed=42):
    """95% bootstrap interval for the ratio-of-sums estimator."""
    rng = np.random.default_rng(seed)
    idx = rng.integers(0, len(geo), size=(n_boot, len(geo)))
    g = net[idx].sum(axis=1) / geo[idx].sum(axis=1)
    return np.percentile(g, [2.5, 97.5])

geo = np.array([5, 10, 20, 50, 100], dtype=float)   # km, straight-line
net = np.array([8, 14, 26, 63, 122], dtype=float)   # km, road

ratio = net / geo
print(f"mean of ratios     : {ratio.mean():.3f}")
print(f"median of ratios   : {np.median(ratio):.3f}")
print(f"ratio of sums      : {net.sum() / geo.sum():.3f}")
print(f"OLS through origin : {(geo * net).sum() / (geo ** 2).sum():.3f}")

# Affine model: net = alpha + beta * geo
beta, alpha = np.polyfit(geo, net, 1)
print(f"affine: alpha={alpha:.2f} km, beta={beta:.3f}")

# Power-law model via log-log regression: net = a * geo**b
b, ln_a = np.polyfit(np.log(geo), np.log(net), 1)
print(f"power : a={np.exp(ln_a):.3f}, b={b:.3f}")

# Implied circuity at short and long distance under the affine model
for d in (5, 100):
    print(f"affine circuity at {d:>3} km: {alpha / d + beta:.3f}")

lo, hi = bootstrap_ci(geo, net)
print(f"bootstrap 95% interval (n=5, illustrative only): {lo:.3f} to {hi:.3f}")
```

**Output**

Values are rounded and computed from the table above.

- Mean of ratios: about 1.356 (inflated by the short pair).
- Median of ratios: 1.300.
- Ratio of sums: about 1.260 (233 km road over 185 km straight line).
- OLS through origin: about 1.232.
- Affine model: $\alpha\approx2.12$ km and $\beta\approx1.202$, implying circuity of about 1.63 at 5 km and about 1.22 at 100 km.
- Power-law model: $a\approx1.75$ and $b\approx0.916$. Since $b<1$, circuity declines with distance.
- The bootstrap interval depends on the random seed and the tiny sample, so treat it as a demonstration of the procedure, not an estimate.

The spread among the four constant estimators (1.23 to 1.36) shows why the choice of aggregate matters. For a total-cost model, the ratio of sums (about 1.26) is the consistent choice, while the mean of ratios overstates long-trip distances.

**Example**

An illustrative calibration for a single long trip. Suppose the geodesic distance between two cities is 387 km and a routing engine returns a road distance of 470 km (a hypothetical value for demonstration). Then $\gamma=470/387\approx1.21$. For a different pair in the same region with a 200 km straight-line distance, the constant-factor estimate would be about 243 km, while an affine or power-law model fitted on the region would give a slightly different value, because circuity declines with distance.

### Validation and Quality Checks

- **Circuity below 1**: indicates an error. Typical causes are snapping to the wrong road, a spherical straight-line distance larger than the ellipsoidal one, a missing or incorrectly tagged link, or straight-line distance measured in a distorted projection. Small deviations (under about 0.5%) can come from the spherical approximation alone.
- **Residual diagnostics**: plot residuals against distance and against region to detect systematic bias and heteroscedasticity.
- **Out-of-sample testing**: fit on one subset of pairs and report error metrics such as mean absolute percentage error (MAPE) on a held-out subset.
- **Bootstrap confidence intervals**: resample pairs to quantify the uncertainty of $\gamma$ and of model parameters.
- **Stratified reporting**: report circuity by distance band and region, not one global number.
- **Distribution shape**: circuity is bounded below by 1 and typically right-skewed [Inference], so report quantiles (median, 90th percentile) in addition to the mean.

```mermaid
flowchart TD
    A["Need network distances for location model"] --> B{"Exact routing feasible for all pairs?"}
    B -- "Yes" --> C["Use shortest-path network distances directly"]
    B -- "No" --> D["Sample representative OD pairs"]
    D --> E["Compute geodesic and network distances"]
    E --> F["Fit circuity model: constant, affine, power, or Lp"]
    F --> G{"Validation passes? (holdout error, residuals)"}
    G -- "No" --> H["Add strata, refine model, or review network data"]
    H --> E
    G -- "Yes" --> I["Estimate matrix: gamma times geodesic distance"]
    I --> J["Solve location model on estimated matrix"]
    J --> K["Shortlist best sites"]
    K --> L["Recompute shortlisted pairs with exact routing"]
    L --> M["Confirm ranking, report sensitivity to gamma"]
```

### Common Pitfalls

- **Ambiguous definition**: mixing the $\ge1$ circuity convention with the $\le1$ directness convention when comparing studies.
- **Wrong aggregate**: applying a mean of ratios to a total-distance calculation. This overstates total distance when short trips dominate the sample.
- **Single global factor in a heterogeneous region**: a mountainous province and a flat plain need different factors.
- **Ignoring distance dependence**: a constant factor fitted on mostly long trips underestimates short trips, and the reverse.
- **Profile mismatch**: a factor calibrated with a car profile applied to truck movements, which face different restrictions.
- **Weight mismatch**: applying a distance circuity factor to travel time or cost.
- **Barrier-crossing pairs**: pairs separated by water or mountains without a direct link can have extreme or undefined circuity. Handle them as a separate stratum or with explicit intermodal modeling.
- **Snapping artifacts**: large access distances at short trip lengths inflate circuity. Report snapping distances and consider excluding very short trips.
- **Inconsistent straight-line measure**: calibrating $\gamma$ with haversine distances and then applying it to planar distances from a different projection.
- **Asymmetry**: calibrating on one direction and applying the result to the reverse direction when one-way systems are significant.
- **Stale network**: new roads, closures, and changed restrictions shift circuity. Record the date of the network data used for calibration.
- **Extrapolation**: using a fitted model outside the sampled distance range.

**Conclusion**

The circuity factor is a compact, interpretable bridge between straight-line geometry and road reality. It follows from network geometry (about 1.27 on average for an ideal square grid, lower for multi-directional networks), terrain, and access detours, and it typically declines with trip length. For location modeling, a uniform constant leaves Weber and p-median optima unchanged but rescales costs and coverage radii, whereas spatially varying or distance-dependent circuity can move the optimum. A defensible workflow calibrates $\gamma$ or a distance-dependent model from a stratified sample of routed pairs, selects an estimator that matches the downstream objective, screens candidates on the approximated distances, and verifies the shortlist with exact network routing.

**Related Topics**

- Road network shortest paths and routing engines for generating the calibration sample
- Weighted $L_p$ distance calibration and rotated-axis fits
- Minimum circuity frontier and network efficiency measures for spatial networks
- Time-dependent circuity and speed profiles
- Spatially varying circuity surfaces (geographically weighted regression)
- Barrier and intermodal modeling (ferries, bridges, ports) in archipelagic networks
- Weber problem with non-Euclidean and region-dependent distances
- Coverage radius conversion and service-area (isochrone) analysis
- Robust and scenario-based facility location under distance uncertainty