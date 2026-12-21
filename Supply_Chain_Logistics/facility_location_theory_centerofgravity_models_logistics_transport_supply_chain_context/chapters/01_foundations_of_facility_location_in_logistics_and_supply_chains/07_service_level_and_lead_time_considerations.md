## Service Level and Lead Time Considerations

Service level and lead time are the customer-facing performance requirements that a logistics network must meet. In facility location analysis they act as constraints, objective terms, or both. A location that minimizes cost but cannot meet the delivery promise is infeasible in practice. A location that meets the promise at excessive cost is an inefficient design.

**Key Points**

- Service level can be expressed as a delivery-time coverage standard, an inventory availability measure, or a reliability measure. Each enters the location decision differently.
- Lead time has several components, and only the transit portion depends directly on geography. The others depend on facility operations and order cutoffs.
- Coverage models (Set Covering, Maximal Covering) convert a time standard into a mathematical constraint.
- Lead time variability often drives safety stock more than average lead time does.
- Adding facilities improves response time but raises fixed cost and total inventory, which grows roughly with the square root of the number of stocking locations under standard assumptions.
- Straight-line distance and mean transit time are weak proxies. Road-network time and percentile-based transit time are preferred.

### Foundations and Definitions

**Service level** is a measure of how well a supply chain fulfils customer requirements. In facility location it appears in three forms:

| Form | Description | Typical Expression |
| --- | --- | --- |
| Responsiveness (time-based) | How quickly a customer can be reached from a facility | "95% of demand within 24 hours" |
| Availability (inventory-based) | Whether stock is on hand when ordered | Cycle service level, fill rate |
| Reliability (execution-based) | Whether the promise is kept consistently | On-time-in-full (OTIF), perfect order rate |

**Lead time** is the elapsed time between a triggering event and the completion of the corresponding activity. Two perspectives matter:

- **Customer order lead time:** from order placement to delivery at the customer.
- **Replenishment lead time:** from a replenishment order placed by a facility to receipt of stock at that facility.

The **Center-of-Gravity Model** is a location technique that finds the point minimizing the demand-and-rate-weighted distance to all demand and supply points. It is cost-focused, so service and lead time requirements must be layered on top of it or incorporated through coverage-based models.

### Why Service Level and Lead Time Shape Network Design

The core trade-off is that adding facilities moves inventory closer to customers, which shortens delivery time and typically reduces outbound transportation cost. In return, it raises fixed facility cost and total safety stock, and it reduces inbound consolidation.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" role="img">
<title>Cost and Service Trade-off vs Number of Facilities (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Cost and Service Trade-off vs Number of Facilities (svg_diagram)</text>
<rect x="70" y="50" width="323" height="280" fill="#d9534f" fill-opacity="0.08" />
<line x1="70" y1="50" x2="70" y2="330" stroke="currentColor" stroke-width="1.5" />
<line x1="70" y1="330" x2="600" y2="330" stroke="currentColor" stroke-width="1.5" />
<path d="M80,80 C130,170 200,230 330,270 S520,300 590,310" fill="none" stroke="#d9534f" stroke-width="2.5" />
<path d="M80,310 C220,305 330,275 420,215 S540,120 590,80" fill="none" stroke="#337ab7" stroke-width="2.5" />
<path d="M80,60 C140,150 220,205 330,212 S520,150 590,60" fill="none" stroke="#2e8b57" stroke-width="3" />
<line x1="393" y1="50" x2="393" y2="330" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6,4" />
<circle cx="330" cy="212" r="6" fill="none" stroke="currentColor" stroke-width="2" />
<circle cx="393" cy="207" r="6" fill="currentColor" />
<text x="330" y="240" text-anchor="middle" font-size="12" fill="currentColor">Unconstrained cost minimum</text>
<text x="400" y="190" font-size="12" fill="currentColor">Service-constrained optimum</text>
<text x="230" y="90" text-anchor="middle" font-size="12" fill="#d9534f">Service target not met</text>
<text x="400" y="320" font-size="12" fill="currentColor">Feasible region →</text>
<text x="335" y="352" text-anchor="middle" font-size="12" fill="currentColor">Number of facilities (n)</text>
<text transform="rotate(-90 22 190)" x="22" y="190" text-anchor="middle" font-size="12" fill="currentColor">Annual cost</text>
<line x1="90" y1="380" x2="120" y2="380" stroke="#d9534f" stroke-width="3" />
<text x="126" y="384" font-size="12" fill="currentColor">Transportation cost</text>
<line x1="260" y1="380" x2="290" y2="380" stroke="#337ab7" stroke-width="3" />
<text x="296" y="384" font-size="12" fill="currentColor">Facility + inventory cost</text>
<line x1="470" y1="380" x2="500" y2="380" stroke="#2e8b57" stroke-width="3" />
<text x="506" y="384" font-size="12" fill="currentColor">Total cost</text>
</svg>

The diagram is schematic. Actual curve shapes depend on network data. When the service target requires more facilities than the cost-minimizing number, the service constraint is binding and the optimum shifts to the right. The cost of the service standard is the difference between the constrained and unconstrained total cost.

### Service Level Metrics Used in Network Design

| Metric | Definition | Formula or Form | Primary Use |
| --- | --- | --- | --- |
| Coverage by time | Share of demand reachable within $T$ hours | $\dfrac{\sum_{i:\,\min_j t_{ij}\le T} h_i}{\sum_i h_i}$ | Location constraints and objectives |
| Maximum response time | Worst-case time from any demand point to its serving facility | $\max_i \min_j t_{ij}$ | P-center models, guarantees |
| Weighted average time | Demand-weighted mean time to the serving facility | $\dfrac{\sum_i h_i \min_j t_{ij}}{\sum_i h_i}$ | P-median models |
| Cycle service level ($\alpha$) | Probability of no stockout during a replenishment cycle | $\alpha = P(D_L \le s)$ | Safety stock sizing |
| Fill rate ($\beta$) | Fraction of demand satisfied from stock | $\beta = 1 - \dfrac{E[\text{shortage per cycle}]}{Q}$ | Inventory policy |
| OTIF | Share of orders delivered on time and complete | Orders OTIF / total orders | Performance tracking |
| Perfect order rate | Share of orders with no error of any kind | Product of component rates (OTIF, damage-free, correct documentation) | Executive reporting |

Here $h_i$ is demand at zone $i$, $t_{ij}$ is travel time from facility $j$ to zone $i$, $D_L$ is demand during lead time, $s$ is the stocking level, and $Q$ is the order quantity.

### Anatomy of Lead Time

Total customer order lead time decomposes into stages:

$$LT_{total} = T_{entry} + T_{proc} + T_{wait} + T_{transit} + T_{final}$$

| Component | Description | Depends on Location? |
| --- | --- | --- |
| $T_{entry}$ | Order entry and validation | No |
| $T_{proc}$ | Picking, packing, staging, loading | Indirectly (facility design, labor) |
| $T_{wait}$ | Waiting for carrier pickup or consolidation window | Indirectly (cutoff times, carrier schedules) |
| $T_{transit}$ | Line-haul and linehaul-plus-sort time | Strongly |
| $T_{final}$ | Last-mile delivery, appointment, unloading | Partly (urban density, access) |

Only $T_{transit}$ and, to a degree, $T_{final}$ are directly governed by facility placement. The remaining time must be subtracted from the promised lead time to find the **time budget available for transportation**.

### Converting Distance to Time

Location models need a travel-time matrix $t_{ij}$. A common approximation when road routing data is unavailable is:

$$T_{transit} = \frac{\kappa \, d_{ij}^{geo}}{\bar{v}} + n_{rest}\, t_{rest} + t_{dwell}$$

- $d_{ij}^{geo}$: great-circle (straight-line) distance.
- $\kappa$: circuity factor converting straight-line distance to road distance. Values of roughly 1.15 to 1.30 are commonly used for road networks [Inference: the appropriate value varies by region and terrain and should be calibrated against routing data].
- $\bar{v}$: average effective speed.
- $n_{rest}$, $t_{rest}$: number and duration of mandatory driver rest periods, which apply to multi-day moves.
- $t_{dwell}$: terminal, cross-dock, or border dwell time.

Hours-of-service regulations constrain feasible single-driver distances. For example, U.S. FMCSA rules for property-carrying drivers limit driving to 11 hours after 10 consecutive hours off duty. Rules differ by jurisdiction and change over time, so verify current regulations.

Preferred practice is to use a routing engine (such as OSRM, HERE, or commercial TMS data) to compute time-of-day-specific road-network travel times. Straight-line approximations are acceptable only for screening.

### Coverage-Based Location Models

**Notation.** Let $I$ be the set of demand zones and $J$ the set of candidate sites. Let $h_i$ be demand, $t_{ij}$ travel time, and $T$ the time standard. Define the coverage set of zone $i$ as:

$$N_i = \{ j \in J : t_{ij} \le T \}$$

Decision variables are $y_j \in \{0,1\}$ (site $j$ opened), $z_i \in \{0,1\}$ (zone $i$ covered), and $x_{ij} \in [0,1]$ (fraction of zone $i$ demand served from $j$).

**Set Covering Location Problem (SCLP).** Minimize the cost of facilities such that every zone is covered:

$$\min \sum_{j \in J} f_j y_j \quad \text{s.t.} \quad \sum_{j \in N_i} y_j \ge 1 \;\; \forall i \in I$$

**Maximal Covering Location Problem (MCLP).** Open exactly $p$ facilities to maximize covered demand:

$$\begin{aligned}
\max \quad & \sum_{i \in I} h_i z_i \\
\text{s.t.} \quad & z_i \le \sum_{j \in N_i} y_j \quad \forall i \\
& \sum_{j \in J} y_j = p
\end{aligned}$$

**P-median.** Minimize demand-weighted travel time:

$$\min \sum_{i}\sum_{j} h_i\, t_{ij}\, x_{ij}$$

**P-center (minimax).** Minimize the maximum time from any zone to its facility. This gives a worst-case guarantee but can be sensitive to outlier zones.

**Practical variants.**

- **Tiered standards:** for example, 80% of demand within 1 day and 100% within 2 days. This is modeled with two coverage radii $T_1 < T_2$.
- **Gradual (decaying) coverage:** coverage value falls from 1 to 0 as $t_{ij}$ increases from $T_1$ to $T_2$, instead of a hard cutoff.
- **Backup coverage:** requiring at least two sites in $N_i$ for critical zones to protect against disruption or capacity saturation.

### Fixed-Charge Location Model with Service Constraints

A realistic network design embeds service levels in a capacitated fixed-charge formulation:

$$\begin{aligned}
\min \quad & \sum_j f_j y_j + \sum_i \sum_j h_i c_{ij} x_{ij} \\
\text{s.t.} \quad & \sum_j x_{ij} = 1 && \forall i \\
& x_{ij} \le y_j && \forall i,j \\
& x_{ij} = 0 && \forall i,j : t_{ij} > T_{\max} \\
& \sum_i \sum_{j:\,t_{ij}\le T} h_i x_{ij} \ge \theta \sum_i h_i \\
& \sum_i h_i x_{ij} \le K_j y_j && \forall j
\end{aligned}$$

- The fourth constraint is a **hard maximum time** $T_{\max}$ applied to all assignments.
- The fifth is a **partial coverage standard**: at least a fraction $\theta$ of total demand must be served within the tighter time $T$.
- $K_j$ is the capacity of site $j$ and $c_{ij}$ is the per-unit transport cost.

When inventory is modeled explicitly, a concave safety-stock term of the form $\sum_j \Gamma_j \sqrt{\sum_i \sigma_i^2 x_{ij}}$ can be added, as in the location-inventory model of Daskin, Coullard, and Shen (2002). It requires specialized solution methods such as Lagrangian relaxation or conic reformulation, because it is nonlinear.

### Service-Weighted Center-of-Gravity Approach

The standard Center-of-Gravity coordinates are:

$$\bar{x} = \frac{\sum_i w_i x_i}{\sum_i w_i}, \qquad \bar{y} = \frac{\sum_i w_i y_i}{\sum_i w_i}, \qquad w_i = V_i \, r_i$$

where $V_i$ is the volume at point $i$ and $r_i$ is the transport rate per unit-distance. Because the pure Euclidean weighted-distance minimizer is not given exactly by this formula, the iterative Weiszfeld update is often used:

$$x^{(k+1)} = \frac{\sum_i w_i x_i / d_i^{(k)}}{\sum_i w_i / d_i^{(k)}}$$

where $d_i^{(k)}$ is the distance from the current estimate to point $i$.

To reflect service priority, a heuristic weight uplift can be applied:

$$w_i' = V_i \, r_i \,(1 + \lambda\, p_i)$$

where $p_i$ is a priority index (for example, 1 for time-critical customers and 0 otherwise) and $\lambda \ge 0$ is a tuning parameter. [Inference: this is a heuristic adjustment, not a standard theorem, and $\lambda$ should be calibrated by testing resulting coverage.]

The recommended workflow is to use the center-of-gravity result as an initial candidate area, then **validate** it with road-network travel times against the coverage standard. If coverage fails, shift to a coverage model with candidate sites.

### Inventory Effects of Lead Time and Service Level

**Safety stock under demand and lead time variability.** With mean daily demand $\mu_D$, demand standard deviation $\sigma_D$, mean lead time $L$ (days), and lead time standard deviation $\sigma_L$ (days):

$$SS = z_\alpha \sqrt{L\,\sigma_D^2 + \mu_D^2\,\sigma_L^2}, \qquad z_\alpha = \Phi^{-1}(\alpha)$$



$$ROP = \mu_D L + SS$$

This assumes independent daily demand and independent lead times, and a normal approximation for lead-time demand.

**Fill rate relationship.** For normally distributed lead-time demand with standard deviation $\sigma_{DL}$ and order quantity $Q$:

$$\beta = 1 - \frac{\sigma_{DL}\, G(z)}{Q}, \qquad G(z) = \phi(z) - z\,[1 - \Phi(z)]$$

where $\phi$ and $\Phi$ are the standard normal density and distribution functions. The fill rate is usually higher than the cycle service level for the same safety stock.

**Square-root law of inventory (Maister, 1976).** Under identical, uncorrelated demand across locations and a constant service level, total safety inventory scales as:

$$I_{n_2} = I_{n_1} \sqrt{\frac{n_2}{n_1}}$$

Consolidating from 4 stocking locations to 1 therefore cuts safety stock by about $1 - \sqrt{1/4} = 50\%$. Correlated demand, unequal demand sizes, and differing lead times weaken this relationship.

**Pipeline inventory.** Inventory in transit equals demand rate multiplied by transit time:

$$I_{pipe} = D \cdot \frac{T_{transit}}{365}$$

where $D$ is annual demand and transit time is in days. Whether the shipper carries this inventory depends on the terms of sale (for example, Incoterms).

### Lead Time Variability and Percentile-Based Standards

Mean transit time understates risk. A network designed so that mean time to every customer is under 24 hours may still miss the promise on a large share of orders. Percentile transit times provide a more reliable basis:

$$t_{ij}^{(95)} \approx \mu_{ij} + 1.645\,\sigma_{ij}$$

This holds under a normal approximation. [Inference: observed transit times are often right-skewed, so empirical percentiles from carrier data are generally preferable to a normal approximation.]

Practical consequences:

- Define coverage sets $N_i$ using percentile times, not means.
- Include reliability metrics (on-time rate by lane) when comparing carriers or modes.
- Reducing $\sigma_L$ often yields more inventory savings than reducing $L$, as the worked example below shows.

### Transport Mode and Lead Time

Mode selection interacts with location. A faster mode enlarges the reachable radius of each facility, which can reduce the number of required sites.

| Mode | Relative Speed | Relative Cost per Unit | Typical Reliability Profile |
| --- | --- | --- | --- |
| Truckload / LTL | Medium | Medium | Moderate variability, flexible |
| Parcel / express ground | Medium to fast | Medium to high | Network-dependent, zone-based |
| Rail / intermodal | Slow | Low | Higher variability, terminal dwell |
| Ocean | Very slow | Very low | High variability, port congestion |
| Air | Very fast | High | Low variability on lane, capacity-constrained |

These are qualitative generalizations. Actual figures vary by lane, carrier, and season.

### Segmentation and Tiered Network Designs

A single service standard for every product and customer is rarely optimal. Common approaches:

- **Differentiated service by customer segment:** premium customers receive tighter time standards, which may justify forward stocking locations.
- **Differentiated service by SKU:** fast-moving items (high volume, predictable demand) are stocked in regional facilities close to customers. Slow-moving items are held centrally to exploit risk pooling.
- **Tiered networks:** a central distribution center feeds regional facilities and forward stocking locations. Total inventory and service time are balanced across tiers.
- **Postponement:** final configuration, packaging, or labeling is deferred until the order is received, allowing pooled inventory at a central site while meeting a short order lead time.

### Worked Example: Coverage Sensitivity to the Time Standard

**Example**

Five demand zones (Z1 to Z5) and three candidate sites (A, B, C) with the following data:

| Zone | Demand (units/period) | Time from A (h) | Time from B (h) | Time from C (h) |
| --- | --- | --- | --- | --- |
| Z1 | 100 | 3 | 8 | 13 |
| Z2 | 80 | 5 | 4 | 10 |
| Z3 | 120 | 9 | 3 | 7 |
| Z4 | 60 | 12 | 6 | 4 |
| Z5 | 40 | 14 | 11 | 2 |

The following Python code evaluates the weighted average time, maximal coverage, and minimum covering set for two time standards, $T = 6$ and $T = 8$ hours. Behavior may vary slightly across NumPy versions, but the logic uses only basic array operations.

```python
import itertools
import numpy as np

demand = np.array([100, 80, 120, 60, 40])          # units per period, zones Z1..Z5
sites = ["A", "B", "C"]
t = np.array([
    [3, 5, 9, 12, 14],    # site A -> zones Z1..Z5 (hours)
    [8, 4, 3, 6, 11],     # site B
    [13, 10, 7, 4, 2],    # site C
])

def covered_demand(selected, T):
    mask = (t[list(selected)] <= T).any(axis=0)
    return int(demand[mask].sum())

def min_cover(T):
    total = int(demand.sum())
    for p in range(1, len(sites) + 1):
        feasible = [[sites[i] for i in c]
                    for c in itertools.combinations(range(len(sites)), p)
                    if covered_demand(c, T) == total]
        if feasible:
            return p, feasible
    return None

avg_time = (t * demand).sum(axis=1) / demand.sum()
print("Demand-weighted average travel time (single site):")
for s, a in zip(sites, avg_time):
    print(f"  {s}: {a:.2f} h")

for T in (6, 8):
    print(f"\nTime standard T = {T} h")
    for p in (1, 2, 3):
        best = max(itertools.combinations(range(len(sites)), p),
                   key=lambda c: covered_demand(c, T))
        share = covered_demand(best, T) / demand.sum()
        print(f"  p={p}: sites={[sites[i] for i in best]}, covered={share:.0%}")
    print(f"  Minimum sites for 100% coverage: {min_cover(T)}")
```

**Output**



```
Demand-weighted average travel time (single site):
  A: 7.65 h
  B: 5.70 h
  C: 8.15 h

Time standard T = 6 h
  p=1: sites=['B'], covered=65%
  p=2: sites=['A', 'B'], covered=90%
  p=3: sites=['A', 'B', 'C'], covered=100%
  Minimum sites for 100% coverage: (3, [['A', 'B', 'C']])

Time standard T = 8 h
  p=1: sites=['B'], covered=90%
  p=2: sites=['A', 'C'], covered=100%
  p=3: sites=['A', 'B', 'C'], covered=100%
  Minimum sites for 100% coverage: (2, [['A', 'C'], ['B', 'C']])
```

**Interpretation**

- Site B minimizes the single-site weighted average time (5.70 h), so it is the P-median choice for $p = 1$.
- At $T = 6$ h, Z1, Z3, and Z5 are each reachable from exactly one site (A, B, and C respectively), so full coverage needs all three sites.
- Relaxing the standard to $T = 8$ h reduces the minimum network to two sites. Small changes in the time standard can change the number of facilities, which is why parametric sensitivity analysis on $T$ is essential.
- At $T = 8$ h two covering pairs tie. Tie-breaking by other criteria gives: pair A+C has weighted average time $1860/400 = 4.65$ h and maximum time 7 h, while pair B+C has weighted average time $1800/400 = 4.50$ h and maximum time 8 h. B+C is better on average, while A+C offers a better worst case. Fixed cost, capacity, and the chosen service metric decide between them.

### Worked Example: Time Budget, Safety Stock, and Pipeline Cost

**Example: one-day delivery radius.** A 24-hour delivery promise. Order processing and picking take 6 h, loading and dispatch dwell 1 h, and final unloading and last-mile buffer 2 h. The driving time budget is $24 - 6 - 1 - 2 = 15$ h, but an 11-hour driving limit applies to a single driver, so effective driving time is 11 h. At an average speed of 50 mph, the road-distance radius is $11 \times 50 = 550$ miles. With a circuity factor $\kappa = 1.2$, the straight-line radius is about $550 / 1.2 \approx 458$ miles. This is the radius used to construct the coverage set $N_i$ for screening.

**Example: effect of lead time variability on safety stock.** Mean demand $\mu_D = 200$ units/day, $\sigma_D = 40$ units/day, mean lead time $L = 5$ days, target cycle service level $\alpha = 95\%$ ($z = 1.645$).

| Scenario | $\sigma_L$ (days) | $\sqrt{L\sigma_D^2 + \mu_D^2\sigma_L^2}$ | Safety Stock |
| --- | --- | --- | --- |
| Deterministic lead time | 0 | $\sqrt{8000} = 89.4$ | about 147 units |
| High variability | 1.5 | $\sqrt{8000 + 90000} = 313.1$ | about 515 units |
| Improved reliability | 0.5 | $\sqrt{8000 + 10000} = 134.2$ | about 221 units |

Lead time variability of 1.5 days raises safety stock by about 3.5 times compared with a deterministic lead time. Cutting variability to 0.5 days removes more than half of the safety stock without changing the mean lead time. The reorder point in the high-variability case is $200 \times 5 + 515 = 1515$ units.

**Example: fill rate for the same stock.** With $Q = 1000$ and $\sigma_{DL} = 313.1$ at $z = 1.645$: $G(1.645) = 0.1031 - 1.645 \times 0.05 \approx 0.0209$. Expected shortage per cycle is about $313.1 \times 0.0209 \approx 6.5$ units, giving $\beta \approx 1 - 6.5/1000 \approx 99.35\%$. A 95% cycle service level therefore corresponds to a fill rate near 99.4% for this order quantity.

**Example: pipeline inventory value of faster transit.** Annual demand 52,000 units, unit value $40, annual carrying rate 20%.

| Transit Time | Pipeline Inventory | Pipeline Value | Annual Carrying Cost |
| --- | --- | --- | --- |
| 6 days | $52000 \times 6/365 \approx 855$ units | about $34,192 | about $6,838 |
| 3 days | $52000 \times 3/365 \approx 427$ units | about $17,096 | about $3,419 |

Halving transit time saves about $3,419 per year in pipeline carrying cost. This amount is a candidate benefit to weigh against the extra cost of a faster mode or a closer facility, and it applies only if the shipper bears ownership of the inventory in transit.

### Integrated Workflow

```mermaid
flowchart TD
    A["Define service promise: coverage time, order cutoff, OTIF target"] --> B["Build time matrix t_ij using percentile transit times"]
    B --> C["Derive coverage sets N_i: sites within T of zone i"]
    C --> D{"Is coverage feasible with the candidate set?"}
    D -- No --> E["Add candidates, relax T, or change transport mode"]
    E --> B
    D -- Yes --> F["Solve location model: SCLP, MCLP, p-median, or fixed-charge MILP"]
    F --> G["Compute inventory: safety stock, pipeline, risk pooling"]
    G --> H["Evaluate total cost: facility, transport, inventory, service penalty"]
    H --> I["Run sensitivity and scenario analysis on T and variability"]
    I --> J["Select network design"]
```

### Practical Considerations and Common Pitfalls

- **Using straight-line distances for service claims.** Road-network time can differ substantially from geometric distance, especially near water bodies, mountains, or congested urban areas.
- **Ignoring order cutoff and processing time.** A facility 400 miles away may fail a next-day promise purely because of cutoff times, even if the drive is feasible.
- **Using mean instead of percentile times.** Coverage computed on mean times overstates achievable service reliability.
- **Reporting only average coverage.** Averages can hide poorly served regions. Report tail metrics such as the share of demand beyond $T_{\max}$.
- **Treating service level as free.** Every tightening of $T$ has an incremental cost. Plot the cost-versus-coverage frontier to identify where marginal cost rises sharply.
- **Ignoring demand response to lead time.** Demand may depend on delivery speed. A modeling choice such as $D_i(t) = D_i^0 e^{-\gamma t}$ can capture this, but [Inference] the sensitivity parameter $\gamma$ is highly industry-specific and typically requires empirical estimation.
- **Neglecting disruption.** Single-coverage designs fail when a facility goes offline. Backup coverage or contingency routing should be tested.
- **Time-of-day and seasonal effects.** Peak-season congestion, port delays, and weather change $t_{ij}$ and variability. Test scenarios rather than one static matrix.
- **Data and regulation checks.** Verify driver hours rules, cross-border dwell times, and carrier service maps before locking in assumptions.

**Conclusion**

Service level and lead time requirements turn facility location from a pure cost minimization into a constrained design problem. A time standard defines which sites can serve which customers, coverage models convert that standard into mathematical constraints, and inventory theory quantifies the cost of availability and variability. Robust designs use road-network percentile times, evaluate sensitivity to the time standard, and weigh facility, transport, and inventory costs together. Lead time variability and the number of stocking locations are often as consequential as the mean lead time itself.

**Related Topics**

- Set Covering Location Problem and Maximal Covering Location Problem formulations
- P-median and P-center models
- Location-inventory models and risk pooling
- Network design with transportation mode selection
- Time-dependent travel time estimation and routing engines
- Reliability engineering for supply chains: OTIF and perfect order analysis
- Resilient and backup-coverage network design
- Tiered distribution networks and forward stocking
- Postponement and delayed differentiation strategies
- Total landed cost modeling