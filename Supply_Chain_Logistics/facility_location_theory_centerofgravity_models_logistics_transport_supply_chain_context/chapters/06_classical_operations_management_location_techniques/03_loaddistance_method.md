## Load-Distance Method

The load-distance method is a classical technique for choosing among a finite set of candidate locations when transportation effort is the dominant concern. For each candidate site it computes a **load-distance score**: the sum, over all demand or supply points, of the load moved to or from that point multiplied by the distance between the point and the site. The candidate with the lowest score is the one that minimizes total weighted travel. Loads can be shipments, tonnage, pallets, trips, or people, and distances can be straight-line, rectilinear, or based on actual road distance or travel time.

### Purpose and Position Among Location Techniques

**What it answers:** Of these specific, feasible candidate sites, which one minimizes total load-weighted distance to the points it must serve?

**Discrete versus continuous.** The load-distance method scores a *given list* of candidates. The center-of-gravity method (a technique that computes a single coordinate as the load-weighted average of point coordinates) searches the continuous plane and returns a coordinate that may not correspond to any real, available parcel. The two are complementary: a continuous method suggests a promising area, and the load-distance method ranks the real parcels in or near it.

**Typical applications:** warehouses and distribution centers, plants with heavy inbound materials, retail and service facilities where customer trips matter, and any single-facility choice in which weighted travel is a good proxy for cost.

### Mathematical Framework

**Load-distance score** for candidate site $j$ with $n$ demand or supply points:

$$LD_j = \sum_{i=1}^{n} l_i\, d_{ij}$$

where $l_i$ is the load associated with point $i$ and $d_{ij}$ is the distance between point $i$ and site $j$. The decision rule is:

$$j^* = \arg\min_{j \in \mathcal{C}} LD_j$$

where $\mathcal{C}$ is the set of feasible candidates.

**Distance measures** for points at coordinates $(x_i, y_i)$ and a site at $(x_j, y_j)$:

$$d^{E}_{ij} = \sqrt{(x_i - x_j)^2 + (y_i - y_j)^2} \quad \text{(Euclidean, straight line)}$$



$$d^{R}_{ij} = |x_i - x_j| + |y_i - y_j| \quad \text{(rectilinear, grid or "Manhattan")}$$



$$d^{(p)}_{ij} = \left(|x_i - x_j|^p + |y_i - y_j|^p\right)^{1/p} \quad \text{(general } \ell_p \text{ norm; } p=1 \text{ and } p=2 \text{ give the two above)}$$

Intermediate values of $p$ are sometimes fitted to approximate road networks, with fitted values varying by region. When actual network distances or travel times are available from a routing engine or distance matrix, they should replace these approximations. A road circuity factor $\theta > 1$ is often applied to straight-line distance, $d_{ij} \approx \theta\, d^{E}_{ij}$.

**Load-weighted mean distance** gives an interpretable version of the score:

$$\bar d_j = \frac{LD_j}{L}, \qquad L = \sum_{i=1}^{n} l_i$$

**Cost and time variants.** To include differing transport rates per unit of load and distance, introduce a rate factor $r_i$:

$$LC_j = \sum_{i=1}^{n} l_i\, r_i\, d_{ij}$$

To score travel time instead of distance, replace $d_{ij}$ with travel time $t_{ij}$.

**Multi-facility extension.** For a set $S$ of facilities in which each point is served by its nearest facility:

$$LD(S) = \sum_{i=1}^{n} l_i \min_{j \in S} d_{ij}$$

This is the objective of the p-median problem, a standard formulation that selects $p$ facility sites to minimize total load-weighted distance.

**Continuous benchmarks.** For rectilinear distance the objective separates by coordinate:

$$LD(x,y) = \sum_i l_i |x - x_i| + \sum_i l_i |y - y_i|$$

so the continuous optimum is the weighted median of the $x_i$ values combined with the weighted median of the $y_i$ values. For Euclidean distance there is no closed form, and an iterative method (Weiszfeld's algorithm) is used. The center of gravity, which is the load-weighted mean of coordinates, minimizes the load-weighted sum of *squared* Euclidean distances and is an approximation, not the exact minimizer of $LD$. Because the true continuous optimum cannot score higher than the center of gravity, the center-of-gravity score is an upper bound on the best achievable continuous score, and the gap between a candidate's score and the best continuous score shows how much geography is costing.

**Invariance properties.**

- Multiplying all loads by a positive constant, or all distances by a positive constant, leaves the ranking unchanged.
- A uniform circuity factor applied to Euclidean or rectilinear distances scales every score equally and does not change the ranking, although it changes the magnitude.
- Changing the *type* of distance metric, applying different rates to different points, or adjusting individual loads can change the ranking.

### Procedure

```mermaid
flowchart TD
    A["Define demand and supply points and measure loads"] --> B["Establish feasible candidate sites"]
    B --> C["Choose distance metric: Euclidean, rectilinear, or network"]
    C --> D["Build distance matrix between points and sites"]
    D --> E["Compute LD score per site"]
    E --> F["Rank sites and compute mean distance"]
    F --> G["Compare to continuous benchmark"]
    G --> H["Run sensitivity: metric, loads, rates"]
    H --> I{"Ranking stable?"}
    I -->|"Yes"| J["Combine with cost and qualitative factors"]
    I -->|"No"| K["Refine data or review key assumptions"]
    K --> H
    J --> L["Select site"]
```

1. **Define the points and loads.** Each demand or supply point needs a location and a load measured over a consistent period (for example, shipments per week or tonnes per year). Aggregating many customers into a few zone centroids simplifies the analysis but introduces aggregation error.
2. **List feasible candidates.** Candidate sites should already satisfy mandatory requirements such as zoning, size, and utilities.
3. **Select the distance measure.** Use network distance or travel time where possible. Use straight-line or rectilinear distance for early screening, and test whether the ranking depends on the choice.
4. **Compute the distance matrix and scores.** Multiply each load by its distance and sum for each site.
5. **Rank and interpret.** Compare scores and mean distances, and compare each against the continuous benchmark.
6. **Test sensitivity.** Vary loads, rates, and the distance metric.
7. **Integrate with other criteria.** Add fixed costs, labor, taxes, and qualitative factors before a final decision.

### Worked Scenario

**Example**

A distributor must place one facility to serve five customer zones. Coordinates are in kilometers on a planar grid, and loads are weekly shipments (total load $L = 150$).

| Zone | $x$ (km) | $y$ (km) | Load $l_i$ |
| --- | --- | --- | --- |
| D1 | 10 | 20 | 40 |
| D2 | 30 | 60 | 25 |
| D3 | 50 | 30 | 35 |
| D4 | 70 | 70 | 20 |
| D5 | 80 | 20 | 30 |

Four candidate sites are available: A at (40, 40), B at (60, 50), C at (30, 20), and E at (55, 25).

#### Step 1: Euclidean distances and scores

For site A, the distance to D1 is $\sqrt{30^2 + 20^2} \approx 36.06$ km. The full score is:

$$LD_A = 40(36.06) + 25(22.36) + 35(14.14) + 20(42.43) + 30(44.72) \approx 4{,}686$$

| Site | D1 | D2 | D3 | D4 | D5 | $LD$ | Mean distance (km) |
| --- | --- | --- | --- | --- | --- | --- | --- |
| A | 36.06 | 22.36 | 14.14 | 42.43 | 44.72 | 4,686.4 | 31.24 |
| B | 58.31 | 31.62 | 22.36 | 22.36 | 36.06 | 5,434.5 | 36.23 |
| C | 20.00 | 40.00 | 22.36 | 64.03 | 50.00 | 5,363.2 | 35.75 |
| E | 45.28 | 43.01 | 7.07 | 47.43 | 25.50 | 4,847.4 | 32.32 |

Under Euclidean distance the ranking is A, E, C, B.

#### Step 2: Rectilinear distances and scores

| Site | D1 | D2 | D3 | D4 | D5 | $LD$ | Mean distance (km) |
| --- | --- | --- | --- | --- | --- | --- | --- |
| A | 50 | 30 | 20 | 60 | 60 | 6,450 | 43.00 |
| B | 80 | 40 | 30 | 30 | 50 | 7,350 | 49.00 |
| C | 20 | 40 | 30 | 90 | 50 | 6,150 | 41.00 |
| E | 50 | 60 | 10 | 60 | 30 | 5,950 | 39.67 |

Under rectilinear distance the ranking becomes E, C, A, B. The winner changes from A to E, so **the choice of distance metric can change the decision**. If the real transport network is a grid of roads, rectilinear distance is the better approximation.

#### Step 3: Continuous benchmarks

- The center of gravity is $(44.67,\ 35.67)$, and its Euclidean score is about 4,517. Site A is about 3.7% above this value, and since the true continuous optimum can only be lower, A is at least that far from the Euclidean optimum.
- The rectilinear optimum is the pair of weighted medians, $(50,\ 30)$, with a rectilinear score of 5,650. Site E's score of 5,950 is about 5.3% above it, and E is geographically close to the optimum point.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 500" width="760" height="500" role="img" aria-label="Load-distance map of demand points and candidate sites (svg_diagram)">
<title>Load-Distance Map of Demand Points and Candidate Sites (svg_diagram)</title>
<rect x="0" y="0" width="760" height="500" fill="#ffffff" stroke="#d1d5db" />
<text x="380" y="26" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111827">Load-Distance Map of Demand Points and Candidate Sites (svg_diagram)</text>
<line x1="80" y1="370" x2="480" y2="370" stroke="#e5e7eb" />
<line x1="80" y1="290" x2="480" y2="290" stroke="#e5e7eb" />
<line x1="80" y1="210" x2="480" y2="210" stroke="#e5e7eb" />
<line x1="80" y1="130" x2="480" y2="130" stroke="#e5e7eb" />
<line x1="160" y1="50" x2="160" y2="450" stroke="#e5e7eb" />
<line x1="240" y1="50" x2="240" y2="450" stroke="#e5e7eb" />
<line x1="320" y1="50" x2="320" y2="450" stroke="#e5e7eb" />
<line x1="400" y1="50" x2="400" y2="450" stroke="#e5e7eb" />
<line x1="80" y1="450" x2="480" y2="450" stroke="#111827" stroke-width="1.5" />
<line x1="80" y1="50" x2="80" y2="450" stroke="#111827" stroke-width="1.5" />
<text x="80" y="468" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#374151">0</text>
<text x="160" y="468" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#374151">20</text>
<text x="240" y="468" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#374151">40</text>
<text x="320" y="468" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#374151">60</text>
<text x="400" y="468" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#374151">80</text>
<text x="480" y="468" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#374151">100</text>
<text x="74" y="454" font-family="Arial, sans-serif" font-size="11" text-anchor="end" fill="#374151">0</text>
<text x="74" y="374" font-family="Arial, sans-serif" font-size="11" text-anchor="end" fill="#374151">20</text>
<text x="74" y="294" font-family="Arial, sans-serif" font-size="11" text-anchor="end" fill="#374151">40</text>
<text x="74" y="214" font-family="Arial, sans-serif" font-size="11" text-anchor="end" fill="#374151">60</text>
<text x="74" y="134" font-family="Arial, sans-serif" font-size="11" text-anchor="end" fill="#374151">80</text>
<text x="280" y="488" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111827">x (km)</text>
<text x="24" y="250" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111827" transform="rotate(-90 24 250)">y (km)</text>
<line x1="240" y1="290" x2="120" y2="370" stroke="#2563eb" stroke-width="1.2" stroke-dasharray="5,3" />
<line x1="240" y1="290" x2="200" y2="210" stroke="#2563eb" stroke-width="1.2" stroke-dasharray="5,3" />
<line x1="240" y1="290" x2="280" y2="330" stroke="#2563eb" stroke-width="1.2" stroke-dasharray="5,3" />
<line x1="240" y1="290" x2="360" y2="170" stroke="#2563eb" stroke-width="1.2" stroke-dasharray="5,3" />
<line x1="240" y1="290" x2="400" y2="370" stroke="#2563eb" stroke-width="1.2" stroke-dasharray="5,3" />
<circle cx="120" cy="370" r="12" fill="#f59e0b" fill-opacity="0.55" stroke="#92400e" />
<circle cx="200" cy="210" r="9" fill="#f59e0b" fill-opacity="0.55" stroke="#92400e" />
<circle cx="280" cy="330" r="11" fill="#f59e0b" fill-opacity="0.55" stroke="#92400e" />
<circle cx="360" cy="170" r="8" fill="#f59e0b" fill-opacity="0.55" stroke="#92400e" />
<circle cx="400" cy="370" r="10" fill="#f59e0b" fill-opacity="0.55" stroke="#92400e" />
<text x="120" y="396" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">D1 (40)</text>
<text x="200" y="194" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">D2 (25)</text>
<text x="265" y="334" font-family="Arial, sans-serif" font-size="11" text-anchor="end" fill="#111827">D3 (35)</text>
<text x="360" y="154" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">D4 (20)</text>
<text x="400" y="394" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">D5 (30)</text>
<rect x="233" y="283" width="14" height="14" fill="#2563eb" stroke="#1e3a8a" />
<rect x="313" y="243" width="14" height="14" fill="#6b7280" stroke="#374151" />
<rect x="193" y="363" width="14" height="14" fill="#6b7280" stroke="#374151" />
<rect x="293" y="343" width="14" height="14" fill="#059669" stroke="#065f46" />
<text x="240" y="277" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#1e3a8a">A</text>
<text x="320" y="237" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#374151">B</text>
<text x="200" y="392" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#374151">C</text>
<text x="300" y="373" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#065f46">E</text>
<polygon points="258.7,300 265.7,307.3 258.7,314.6 251.7,307.3" fill="#dc2626" />
<text x="250" y="326" font-family="Arial, sans-serif" font-size="11" text-anchor="end" fill="#dc2626">CoG</text>
<circle cx="540" cy="80" r="8" fill="#f59e0b" fill-opacity="0.55" stroke="#92400e" />
<text x="558" y="84" font-family="Arial, sans-serif" font-size="11" fill="#374151">Demand point (size ~ load)</text>
<rect x="533" y="103" width="14" height="14" fill="#6b7280" stroke="#374151" />
<text x="558" y="115" font-family="Arial, sans-serif" font-size="11" fill="#374151">Candidate site</text>
<polygon points="540,135 547,142 540,149 533,142" fill="#dc2626" />
<text x="558" y="146" font-family="Arial, sans-serif" font-size="11" fill="#374151">Center of gravity (44.7, 35.7)</text>
<line x1="532" y1="172" x2="548" y2="172" stroke="#2563eb" stroke-width="1.2" stroke-dasharray="5,3" />
<text x="558" y="176" font-family="Arial, sans-serif" font-size="11" fill="#374151">Spokes from site A</text>
<text x="520" y="222" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Euclidean ranking</text>
<text x="520" y="240" font-family="Arial, sans-serif" font-size="11" fill="#374151">A 4,686 &lt; E 4,847</text>
<text x="520" y="256" font-family="Arial, sans-serif" font-size="11" fill="#374151">&lt; C 5,363 &lt; B 5,435</text>
<text x="520" y="290" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Rectilinear ranking</text>
<text x="520" y="308" font-family="Arial, sans-serif" font-size="11" fill="#374151">E 5,950 &lt; C 6,150</text>
<text x="520" y="324" font-family="Arial, sans-serif" font-size="11" fill="#374151">&lt; A 6,450 &lt; B 7,350</text>
<text x="520" y="358" font-family="Arial, sans-serif" font-size="11" fill="#374151">The best site depends on</text>
<text x="520" y="374" font-family="Arial, sans-serif" font-size="11" fill="#374151">the distance metric.</text>
</svg>

### Sensitivity and Robustness Analysis

**Distance metric.** As shown above, the ranking can change between Euclidean and rectilinear distance. Where possible, compute scores with network distance or travel time and confirm that the recommended site holds up under the alternatives.

**Rate weighting.** Suppose D4 and D5 are served by a mode that costs 1.5 times as much per load-kilometer. The cost-weighted Euclidean scores become E at 5,704.2, A at 5,781.5, B at 6,198.9, and C at 6,753.6. The best site changes from A to E, and C falls from third to last.

**Load changes.** Site A and site E are within about 3% of each other under Euclidean distance (4,686 versus 4,847). E overtakes A when the load at D5 rises from 30 to about 38.4 shipments per week, an increase of roughly 28%. A modest shift in the demand forecast could therefore change the decision.

| View | Ranking (best to worst) |
| --- | --- |
| Euclidean distance | A, E, C, B |
| Rectilinear distance | E, C, A, B |
| Euclidean with D4 and D5 rate factor 1.5 | E, A, B, C |

Site B is last under the first two views, and site E ranks first in two of the three views. When sites are this close, decisions should draw on other factors such as site cost, availability, and expansion potential.

### Python Implementation

```python
import math

# Demand points: name -> (x_km, y_km, load = weekly shipments)
DEMAND = {
    "D1": (10, 20, 40),
    "D2": (30, 60, 25),
    "D3": (50, 30, 35),
    "D4": (70, 70, 20),
    "D5": (80, 20, 30),
}
# Candidate sites: name -> (x_km, y_km)
CANDIDATES = {"A": (40, 40), "B": (60, 50), "C": (30, 20), "E": (55, 25)}

def euclidean(p, q):
    return math.hypot(p[0] - q[0], p[1] - q[1])

def rectilinear(p, q):
    return abs(p[0] - q[0]) + abs(p[1] - q[1])

def load_distance(site_xy, demand, metric, weights=None):
    """LD = sum(load_i * weight_i * distance(site, demand_i))."""
    total = 0.0
    for name, (x, y, load) in demand.items():
        w = 1.0 if weights is None else weights.get(name, 1.0)
        total += load * w * metric(site_xy, (x, y))
    return total

def rank(demand, candidates, metric, weights=None):
    scores = {c: load_distance(xy, demand, metric, weights) for c, xy in candidates.items()}
    return sorted(scores.items(), key=lambda kv: kv[1]), scores

total_load = sum(l for *_, l in DEMAND.values())

for label, metric in (("Euclidean", euclidean), ("Rectilinear", rectilinear)):
    ordered, _ = rank(DEMAND, CANDIDATES, metric)
    print(f"{label} distance (total load = {total_load}):")
    for c, s in ordered:
        print(f"  Site {c}: LD = {s:>8,.1f}   load-weighted mean distance = {s / total_load:5.2f} km")

# Continuous benchmarks (not necessarily feasible sites)
cog = (sum(x * l for x, y, l in DEMAND.values()) / total_load,
       sum(y * l for x, y, l in DEMAND.values()) / total_load)

def weighted_median(pairs):
    pairs = sorted(pairs)
    half, cum = sum(w for _, w in pairs) / 2, 0.0
    for v, w in pairs:
        cum += w
        if cum >= half:
            return v

med = (weighted_median([(x, l) for x, y, l in DEMAND.values()]),
       weighted_median([(y, l) for x, y, l in DEMAND.values()]))
print(f"\nCenter of gravity = ({cog[0]:.2f}, {cog[1]:.2f}); "
      f"Euclidean LD there = {load_distance(cog, DEMAND, euclidean):,.1f}")
print(f"Rectilinear optimum (weighted medians) = {med}; "
      f"rectilinear LD there = {load_distance(med, DEMAND, rectilinear):,.1f}")

# Cost-weighted variant: D4 and D5 are served by a mode that costs 1.5x per load-km
rates = {"D4": 1.5, "D5": 1.5}
ordered, _ = rank(DEMAND, CANDIDATES, euclidean, rates)
print("\nCost-weighted Euclidean LD (D4, D5 rate factor 1.5):")
for c, s in ordered:
    print(f"  Site {c}: {s:>8,.1f}")

# Break-even load: how large must D5's load be before E beats A (Euclidean)?
def ld_with_d5(site, d5_load):
    d = dict(DEMAND)
    d["D5"] = (80, 20, d5_load)
    return load_distance(CANDIDATES[site], d, euclidean)

lo, hi = 30.0, 200.0
for _ in range(60):
    mid = (lo + hi) / 2
    if ld_with_d5("A", mid) > ld_with_d5("E", mid):
        hi = mid
    else:
        lo = mid
print(f"\nE overtakes A when D5 load exceeds about {hi:.1f} shipments/week (base = 30)")
```

**Output**

```text
Euclidean distance (total load = 150):
  Site A: LD =  4,686.4   load-weighted mean distance = 31.24 km
  Site E: LD =  4,847.4   load-weighted mean distance = 32.32 km
  Site C: LD =  5,363.2   load-weighted mean distance = 35.75 km
  Site B: LD =  5,434.5   load-weighted mean distance = 36.23 km
Rectilinear distance (total load = 150):
  Site E: LD =  5,950.0   load-weighted mean distance = 39.67 km
  Site C: LD =  6,150.0   load-weighted mean distance = 41.00 km
  Site A: LD =  6,450.0   load-weighted mean distance = 43.00 km
  Site B: LD =  7,350.0   load-weighted mean distance = 49.00 km

Center of gravity = (44.67, 35.67); Euclidean LD there = 4,517.2
Rectilinear optimum (weighted medians) = (50, 30); rectilinear LD there = 5,650.0

Cost-weighted Euclidean LD (D4, D5 rate factor 1.5):
  Site E:  5,704.2
  Site A:  5,781.5
  Site B:  6,198.9
  Site C:  6,753.6

E overtakes A when D5 load exceeds about 38.4 shipments/week (base = 30)
```

Floating-point output may differ in the last digit across Python versions and platforms.

### Comparison with Related Techniques

| Technique | Search space | Objective | Strength | Main limitation |
| --- | --- | --- | --- | --- |
| Load-distance method | Finite list of candidates | Minimize sum of load times distance | Simple, transparent, uses real candidate sites | Ignores fixed costs, capacity, nonlinear rates |
| Center of gravity | Continuous plane | Weighted-average coordinate | Quick starting point | Result may be infeasible and is not the exact minimizer of travel cost |
| Weber problem solution (Weiszfeld) | Continuous plane | Minimize weighted Euclidean distance | Exact continuous optimum | Still ignores real-site availability |
| p-median model | Candidate set, multiple facilities | Minimize weighted distance to nearest facility | Handles several facilities | Requires optimization software for large cases |
| Total cost comparison | Candidate list | Sum of all location-dependent costs | Captures fixed, variable, and risk costs | Needs detailed cost data |
| Factor rating | Candidate list | Weighted qualitative score | Includes non-cost factors | Subjective weights and scores |

### Extensions

- **Time-based scores.** Replace distance with travel time, or include time windows and congestion, when delivery time matters more than distance.
- **Squared-distance (gravity) weighting.** Using $l_i d_{ij}^2$ penalizes far-away points more heavily, which can reflect service-quality concerns.
- **Minimax and coverage criteria.** For emergency services, the objective should be to minimize the *maximum* distance $\max_i d_{ij}$ or to guarantee coverage within a radius. A sum-based score can accept very long distances to a few points.
- **Constraints.** Require $d_{ij} \le R$ for key customers, so that sites violating a service radius are excluded before scoring.
- **Capacity and allocation.** When sites have limited capacity or demand can be split among several sources, a transportation or network flow model replaces the single-site assumption.
- **Combined economics.** Add fixed facility cost, labor, taxes, and inventory effects to move from a transport-only score to an all-in comparison.

### Assumptions and Limitations

- Transportation cost is assumed proportional to load times distance, with no economies of scale, minimum charges, or mode differences unless rate factors are included.
- Only one facility is located. Multi-facility problems need extensions.
- Only transport-related cost is captured. Land cost, labor, taxes, utilities, and risk are outside the score.
- Demand is treated as static and known. Growth or seasonality may shift the best site.
- Aggregating customers to zone centroids can distort scores, especially for large or irregular zones.
- Straight-line and rectilinear distances approximate real routes only roughly. Geography such as rivers, mountains, and one-way systems can make them misleading.
- The sum objective can favor a site that is far from a small number of points, which may be unacceptable for service-sensitive demand.

### Common Pitfalls

1. **Mixing load units.** Combining tonnes with pallets or inbound with outbound flows without conversion or rate weighting produces meaningless scores.
2. **Treating the center of gravity as a final site.** It may not be feasible, and it is not the exact minimizer of weighted Euclidean distance.
3. **Ignoring metric sensitivity.** The best site can depend on the distance measure, as the example shows.
4. **Overinterpreting small differences.** A 3% score gap is usually within the uncertainty of load and distance data.
5. **Inconsistent coordinates.** Mixing projections or units (miles and kilometers) distorts distances.
6. **Forgetting inbound versus outbound.** Facilities handle both, and the cost rate per load-distance can differ between the two.
7. **Neglecting feasibility.** A site that cannot legally or physically host the facility should not be in the candidate set.
8. **Using sum-based scoring for coverage-critical services.** Use a minimax or coverage model instead.

### Practical Guidelines

- Express loads in one consistent unit and period, and document the data source and date.
- Use network distance or travel time when available, and use straight-line or rectilinear distance for early screening.
- Report both the score and the load-weighted mean distance so results are interpretable.
- Compute a continuous benchmark to show how far each candidate is from the geographic ideal.
- Test the ranking against alternative metrics, rate weights, and plausible load changes.
- Treat the load-distance ranking as one input. Combine it with a total cost comparison and qualitative evaluation before final selection.

**Key Points**

- The load-distance score for a site is $LD_j = \sum_i l_i\, d_{ij}$, and the site with the lowest score is preferred.
- The method ranks a finite list of feasible candidates, which complements continuous methods such as the center of gravity.
- Loads can be shipments, weight, trips, or people, and distance can be Euclidean, rectilinear, network distance, or travel time.
- The ranking is unchanged by uniform scaling of loads or distances, but it can change with the distance metric, rate weights, or individual load changes.
- The continuous optimum for rectilinear distance is given by weighted medians, which provides a benchmark for judging candidate sites.
- Close scores call for sensitivity analysis and additional criteria such as cost, capacity, and qualitative factors.

**Conclusion**

The load-distance method gives decision makers a fast, transparent way to compare real candidate sites on the single dimension of weighted travel. It is most useful as an early quantitative screen, where it reveals which geographic locations are efficient and how sensitive the ranking is to assumptions about distance and demand. Because it ignores fixed costs, capacity, and non-transport factors, its output is best combined with a total cost comparison and qualitative review.

**Related Topics**

- Center-of-gravity method and its assumptions
- Weber problem and Weiszfeld's algorithm
- Rectilinear distance and weighted-median solutions
- p-median and multi-facility location models
- Minimax (center) and coverage location models
- Distance and travel-time matrices from routing engines
- Demand aggregation and its effect on location scores
- Total cost comparison of candidate sites
- Cost-volume (break-even) location analysis
- Factor rating and weighted scoring of qualitative site factors