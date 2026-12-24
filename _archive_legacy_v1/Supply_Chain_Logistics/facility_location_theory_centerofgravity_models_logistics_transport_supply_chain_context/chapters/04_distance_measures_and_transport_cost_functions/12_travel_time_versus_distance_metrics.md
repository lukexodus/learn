## Travel Time Versus Distance Metrics


### Overview

In facility location models, the **distance measure** is the quantity that converts the geometry of a network or plane into a cost, a service level, or a feasibility constraint. Two broad families of measures dominate practice:

- **Distance metrics**: purely spatial quantities (kilometers, miles) such as Euclidean, rectilinear (Manhattan), great-circle, and network shortest-path distance.
- **Travel time metrics**: temporal quantities (minutes, hours) that reflect speed, congestion, road class, time-of-day effects, service stops, and regulatory limits.

Refresher on the **Center-of-Gravity (CoG) model**: the CoG (also called the continuous single-facility Weber problem) locates a facility at the point $(x, y)$ that minimizes total weighted transport cost $\sum_i w_i \, d_i(x, y)$, where $w_i$ is the volume or weight of demand point $i$ and $d_i$ is the distance function. The choice of $d_i$ determines both the solution method and how realistic the result is.

The central question of this topic is: **when is distance an adequate proxy for cost and service, and when must travel time be modeled explicitly?**

---

### Formal Definitions

**Distance metric.** A function $d(a, b)$ is a metric if it satisfies:

1. Non-negativity: $d(a,b) \ge 0$, with $d(a,b) = 0 \iff a = b$
2. Symmetry: $d(a,b) = d(b,a)$
3. Triangle inequality: $d(a,c) \le d(a,b) + d(b,c)$

**Travel time function.** Travel time between two points is the integral of inverse speed along the chosen path $P$:

$$t(a,b) = \min_{P \in \mathcal{P}(a,b)} \int_P \frac{ds}{v(s,\tau)}$$

where $v(s,\tau)$ is the speed at location $s$ and departure time $\tau$. For a network with arcs $e$ of length $\ell_e$ and speed $v_e$:

$$t(a,b) = \min_{P} \sum_{e \in P} \frac{\ell_e}{v_e}$$

**Key structural difference.** Travel time may violate metric properties in practice:

- **Asymmetry**: $t(a,b) \ne t(b,a)$ because of one-way streets, directional congestion, grades, or tidal flows.
- **Time dependence**: $t(a,b,\tau)$ varies with departure time $\tau$.
- **Triangle inequality violations**: a direct path may be slower than going through an intermediate node (e.g., a highway interchange), though *shortest-path* travel time on a network does satisfy the triangle inequality by construction.

---

### Common Distance Metrics

#### Euclidean (Straight-Line) Distance

$$d_E(a,b) = \sqrt{(x_a - x_b)^2 + (y_a - y_b)^2}$$

Used by the classical CoG and Weber problem. It is a lower bound on any path distance.

#### Rectilinear (Manhattan) Distance

$$d_R(a,b) = |x_a - x_b| + |y_a - y_b|$$

Appropriate for grid-like street networks and warehouse aisles. The Weber problem under this metric separates into two independent weighted-median problems.

#### Minkowski $\ell_p$ Distance

$$d_p(a,b) = \left( |x_a - x_b|^p + |y_a - y_b|^p \right)^{1/p}$$

With $p = 1$ giving rectilinear and $p = 2$ giving Euclidean. Intermediate values (commonly $p \approx 1.2$ to $1.8$) are fitted empirically to road networks.

#### Great-Circle (Haversine) Distance

For latitude $\phi$ and longitude $\lambda$ on a sphere of radius $R$ (about 6,371 km):

$$d_H = 2R \arcsin\left(\sqrt{\sin^2\!\left(\frac{\Delta\phi}{2}\right) + \cos\phi_a \cos\phi_b \sin^2\!\left(\frac{\Delta\lambda}{2}\right)}\right)$$

Required when the study area spans hundreds of kilometers or more, where planar approximations distort results.

#### Network Shortest-Path Distance

$$d_N(a,b) = \min_{P} \sum_{e \in P} \ell_e$$

Computed on the actual road graph (Dijkstra, A*, contraction hierarchies).

#### Circuity-Adjusted Distance

Road distance is commonly estimated from straight-line distance using a **circuity factor** $\kappa \ge 1$:

$$d_{road} \approx \kappa \cdot d_E$$

Published empirical estimates for $\kappa$ typically fall in the range of roughly 1.2 to 1.5 for road networks, depending on region and terrain; the value should be calibrated locally. [Inference: the exact range varies by study and geography.]

---

### Why Travel Time Differs from Distance

| Factor | Effect on Distance | Effect on Travel Time |
| --- | --- | --- |
| Road class (motorway vs. local street) | None | Large: speeds differ by 2x to 4x |
| Congestion and time of day | None | Large and time-varying |
| Traffic signals, turns, intersections | Negligible | Adds delay per node |
| Terrain and grade | Small | Reduces truck speed on climbs |
| Tolls and ferries | Possibly none | Waiting, fixed crossing durations |
| Driver hours-of-service rules | None | Imposes mandatory rest, discontinuities |
| Vehicle type (truck vs. van) | Possibly route changes | Different speed caps |
| Loading/unloading, border crossings | None | Fixed dwell times |

**Core insight.** Two locations 100 km apart by a straight motorway and 80 km apart by a winding mountain road have opposite orderings in distance and time. Ranking facilities by distance can therefore select a worse site than ranking by time.

---

### Cost Function Relationships

Transport cost is rarely a function of distance alone. A general linear cost model for a route is:

$$C = c_d \cdot D + c_t \cdot T + c_f$$

where:

- $c_d$ = distance-based cost per km (fuel, tires, maintenance, tolls)
- $c_t$ = time-based cost per hour (driver wages, vehicle depreciation, capital cost of inventory in transit)
- $c_f$ = fixed cost per trip

Substituting $T = D / \bar{v}$ for average speed $\bar{v}$:

$$C = \left(c_d + \frac{c_t}{\bar{v}}\right) D + c_f$$

This shows that **distance suffices as a proxy only when $\bar{v}$ is roughly constant across all candidate routes**. When speed varies by corridor, the effective per-km cost $c_d + c_t/\bar{v}$ differs by corridor, and a distance-only model misestimates cost.

**Generalized cost** (used in transport economics) adds the value of time to unify the two:

$$GC = c_d \cdot D + VOT \cdot T$$

where $VOT$ is the value of time (currency per hour).

---

### Travel Time in Location Models

#### 1. Time as the Objective

Replace $d_i$ with $t_i$ in the CoG objective:

$$\min_{(x,y)} \; \sum_{i=1}^{n} w_i \, t_i(x,y)$$

Because $t_i$ is generally not a closed-form convex function of $(x,y)$, solutions are typically found by evaluating candidate sites on a network or by iterative heuristics.

#### 2. Time as a Constraint (Coverage)

Service-level agreements are often expressed in time. The **Location Set Covering Problem** and **Maximal Covering Location Problem** use a threshold $T_{max}$:

$$a_{ij} = \begin{cases} 1 & \text{if } t_{ij} \le T_{max} \\ 0 & \text{otherwise} \end{cases}$$

Example: "serve 95% of customers within 24 hours" or "ambulance response within 8 minutes." A distance threshold is a poor substitute because the time-to-distance relationship differs between urban and rural areas.

#### 3. Time-Dependent Weber Problem

When speeds vary by time of day, the objective integrates over a demand schedule:

$$\min \; \sum_i \sum_{\tau} w_{i\tau} \, t_i(x,y,\tau)$$



---

### Estimating Travel Time

#### Method 1: Constant Average Speed

$$t_{ij} = \frac{d_{ij}}{\bar{v}}$$

Simple and common in strategic studies. Weakness: ignores heterogeneity.

#### Method 2: Speed by Road Class

$$t_{ij} = \sum_{k} \frac{d_{ij}^{(k)}}{v_k}$$

where $d_{ij}^{(k)}$ is the distance traveled on road class $k$ (motorway, primary, secondary, local) at free-flow or posted speed $v_k$.

#### Method 3: Regression Calibration

Fit a model such as:

$$t = \beta_0 + \beta_1 d_E + \beta_2 d_E^2 + \varepsilon$$

to observed times, capturing the nonlinear effect that longer trips use faster roads (higher average speed).

#### Method 4: Routing Engine / API

Use OSRM, Valhalla, GraphHopper, or commercial services to compute origin-destination matrices with traffic-aware speeds. Behavior, available features, and licensing vary by provider.

#### Method 5: Probe and Telematics Data

Compute empirical travel-time distributions from GPS traces, yielding percentiles (e.g., 50th, 85th, 95th) rather than a single mean.

---

### Reliability and Variability

Mean travel time is insufficient for logistics where late deliveries carry penalties. Useful reliability measures:

- **Buffer Index**: $BI = \dfrac{t_{95} - t_{mean}}{t_{mean}}$
- **Planning Time Index**: $PTI = \dfrac{t_{95}}{t_{free\text{-}flow}}$
- **Standard deviation / coefficient of variation**: $CV = \sigma_t / \mu_t$

A facility on a congested but short corridor may have a lower mean time than one on a longer, free-flowing route, yet a worse 95th-percentile time. Models with service guarantees should size safety buffers using $t_{95}$ or a chance constraint:

$$\Pr\left(t_{ij} \le T_{max}\right) \ge \alpha$$



---

### Worked Example

**Problem.** A distribution center must be selected between two candidate sites, A and B, to serve a single customer cluster with weekly demand of 40 truckloads. Parameters:

- Site A: road distance 120 km, route is mostly motorway, average speed 80 km/h.
- Site B: road distance 90 km, route crosses an urban area, average speed 45 km/h.
- Cost parameters: $c_d = \$1.10$ per km, $c_t = \$35$ per hour, fixed cost negligible.

**Distance-only ranking.**

$$C_A = 1.10 \times 120 = \$132.00 \qquad C_B = 1.10 \times 90 = \$99.00$$

Site B appears cheaper by $33 per trip.

**Travel time.**

$$T_A = \frac{120}{80} = 1.50 \text{ h} \qquad T_B = \frac{90}{45} = 2.00 \text{ h}$$

**Combined cost.**

$$C_A = 1.10(120) + 35(1.50) = 132.00 + 52.50 = \$184.50$$



$$C_B = 1.10(90) + 35(2.00) = 99.00 + 70.00 = \$169.00$$

Site B remains cheaper by $15.50 per trip, but the gap narrowed from $33.00 to $15.50.

**Sensitivity.** If the value of time rises to $60 per hour (driver shortage, tight service windows):

$$C_A = 132.00 + 60(1.50) = \$222.00 \qquad C_B = 99.00 + 60(2.00) = \$219.00$$

The gap nearly vanishes. The **break-even value of time** $c_t^*$ solves $C_A = C_B$:

$$132 + 1.50\, c_t = 99 + 2.00\, c_t \;\Rightarrow\; c_t^* = \frac{33}{0.50} = \$66 \text{ per hour}$$

Above $66 per hour, Site A becomes cheaper.

**Annual impact** (52 weeks, 40 loads): at $c_t = \$35$, the difference of $15.50 per trip is

$$15.50 \times 40 \times 52 = \$32{,}240 \text{ per year}$$

**Conclusion.** The ranking is stable at the base value of time but is sensitive to it, and a time-only service constraint (e.g., a 1.75-hour limit) would eliminate Site B entirely.

---

### Diagram: Decision Flow for Choosing the Metric

```mermaid
flowchart TD
    A[Start: choose distance measure] --> B{Strategic or operational?}
    B -->|Strategic, early screening| C{Study area size}
    B -->|Operational, final site decision| G[Use network travel time with road-class or traffic-aware speeds]
    C -->|Local, under about 200 km| D[Euclidean or Minkowski with circuity factor]
    C -->|Regional or continental| E[Haversine with circuity factor]
    D --> F{Service level defined in time?}
    E --> F
    F -->|Yes| G
    F -->|No| H{Speed roughly uniform across corridors?}
    H -->|Yes| I[Distance metric is an adequate proxy]
    H -->|No| G
    G --> J{Delivery penalties or tight windows?}
    J -->|Yes| K[Add reliability: percentile times or chance constraints]
    J -->|No| L[Use mean travel time]
```

---

### Diagram: Distance Versus Time Rankings

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" font-family="sans-serif">
<title>Site A vs Site B: distance and time comparison (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold">Distance vs Time Ranking (svg_diagram)</text>
<rect x="60" y="60" width="200" height="40" fill="#cfe2f3" stroke="#333" />
<text x="70" y="85" font-size="13">Site A distance: 120 km</text>
<rect x="60" y="110" width="150" height="40" fill="#9fc5e8" stroke="#333" />
<text x="70" y="135" font-size="13">Site B distance: 90 km</text>
<text x="60" y="175" font-size="13" font-weight="bold">Distance ranking: B shorter</text>
<rect x="340" y="60" width="150" height="40" fill="#d9ead3" stroke="#333" />
<text x="350" y="85" font-size="13">Site A time: 1.50 h</text>
<rect x="340" y="110" width="200" height="40" fill="#b6d7a8" stroke="#333" />
<text x="350" y="135" font-size="13">Site B time: 2.00 h</text>
<text x="340" y="175" font-size="13" font-weight="bold">Time ranking: A faster</text>
<rect x="60" y="210" width="520" height="60" fill="#fff2cc" stroke="#333" />
<text x="320" y="236" text-anchor="middle" font-size="13">The shorter route (B) is the slower route.</text>
<text x="320" y="256" text-anchor="middle" font-size="13">Rankings reverse, so the metric choice changes the decision.</text>
</svg>

---

### Comparison Summary

| Criterion | Distance Metrics | Travel Time Metrics |
| --- | --- | --- |
| Data requirement | Coordinates only | Road network, speeds, or probe data |
| Computation | Closed form, very fast | Shortest-path or API queries |
| Stability over time | Stable | Varies by hour, day, season |
| Symmetry | Symmetric | Often asymmetric |
| Captures congestion | No | Yes (if traffic data used) |
| Service-level fit | Poor for time-based SLAs | Direct fit |
| Cost fit | Good if speed uniform | Good, especially with $c_t$ |
| Best use | Early screening, large-scale strategic models | Final site selection, routing, coverage |

---

### Practical Guidelines

1. **Screen with distance, decide with time.** Use fast distance metrics to generate a shortlist of candidates, then recompute with travel time for the finalists.
2. **Calibrate the circuity factor** $\kappa$ locally using a sample of origin-destination pairs rather than adopting a published value.
3. **Use consistent units.** Convert all costs to a common basis (per km, per hour) before comparing.
4. **Test sensitivity** to the value of time and to average speed assumptions, as in the break-even analysis above.
5. **Match the metric to the constraint.** If the service promise is in hours, model hours.
6. **Represent asymmetry** when inbound and outbound legs differ materially (e.g., congested commuter corridors).
7. **Account for non-driving time**: loading, unloading, mandatory rest periods, and border or port dwell times can dominate travel time on long routes.
8. **Document assumptions** (speed profile, time-of-day, vehicle class) because results are sensitive to them and behavior may vary between data sources.

---

### Common Pitfalls

- Assuming straight-line distance is proportional to travel time across regions with different road quality.
- Using a single average speed for both urban and long-haul legs.
- Ignoring that coverage radii in distance units produce unequal service in time units.
- Treating a mean travel time as a guarantee when the delivery window is tight.
- Applying a planar (Euclidean) formula over a large geographic area, introducing projection error.
- Mixing time-of-day data (e.g., peak-hour times for some routes and free-flow for others) within one comparison.

---

**Conclusion**

Distance metrics are simple, stable, and sufficient when speed is uniform and cost is dominated by distance-proportional components. Travel time metrics are necessary when speeds differ across corridors, when service levels are expressed in time, or when time-based costs (labor, inventory in transit, penalties) are significant. The generalized cost $C = c_d D + c_t T + c_f$ unifies the two, and the break-even value of time quantifies how sensitive a location decision is to the choice of metric.

**Related Topics**

- Circuity factors and empirical calibration of road-network detours
- Minkowski $\ell_p$ metrics and fitted distance functions
- Time-dependent and stochastic shortest-path algorithms
- Coverage models with time thresholds (Location Set Covering, Maximal Covering)
- Isochrone and service-area analysis
- Origin-destination cost matrix generation using routing engines
- Value of time estimation and generalized cost in freight
- Travel time reliability measures (Buffer Index, Planning Time Index)
- Hours-of-service regulations and their effect on long-haul time models
- Gravity-based and iterative (Cooper/Weiszfeld) solution methods for the Weber problem