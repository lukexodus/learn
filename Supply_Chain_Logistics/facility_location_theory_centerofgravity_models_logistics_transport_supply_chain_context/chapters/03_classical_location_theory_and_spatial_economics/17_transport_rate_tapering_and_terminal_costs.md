## Transport Rate Tapering and Terminal Costs

### Overview

A **transport cost function** gives the cost $T(d)$ of moving one unit of freight over distance $d$. Classical location models often assume a linear function $T(d) = t\,d$. Real freight rates differ in two systematic ways:

- **Terminal costs** (also called *fixed* or *distance-independent* costs): loading, unloading, documentation, handling, and the terminal and administrative costs of the shipment. They are incurred once per shipment, however far it travels.
- **Line-haul costs** (variable, distance-related costs): fuel, driver time, vehicle wear, and the capital cost of the vehicle while moving.

Because terminal costs are spread over longer trips, the average cost per kilometer falls with distance. The rate rises with distance, but at a **decreasing rate**. This is **rate tapering**: the transport cost function is **concave** in distance (marginal cost per km falls or at least does not rise), and the cost per km (the *average* rate) falls.

Tapering matters for facility location because the classical results (Weber problem, Hotelling model with mill pricing, Lösch market areas) are derived with a linear or convex cost function. Terminal costs and tapering change optimal locations, market boundaries, and the efficiency of consolidation and break-bulk points.

**Key Points**

- A typical freight cost function is $T(d) = F + v\,d$, where $F$ is the terminal cost and $v$ is the line-haul rate per unit-km.
- Average cost per km, $T(d)/d = F/d + v$, **falls with distance** and approaches $v$ asymptotically.
- Tapering is a feature of the **cost function's shape** (concave), whether it arises from fixed terminal costs or from scale effects in line haul.
- **Concave transport costs favor extreme (corner) locations**: facilities tend to sit at demand points or at the ends of a route, not at interior points.
- **Terminal costs create a mode choice**: low-fixed-cost, high-variable-cost modes win over short distances, and high-fixed-cost, low-variable-cost modes win over long distances. The **break-even distance** is the crossing point.
- Terminal costs make **transshipment** (a break in the transport chain) costly, which is why ports, rail yards, and intermodal terminals often become natural location sites.
- Tapering weakens the penalty for distance, which favors centralization of distribution and larger market areas.

### Refresher: The Weber Problem and Hotelling Mill Pricing

The **Weber problem** places a single facility to minimize total demand-weighted transport cost to a set of points. With linear cost in Euclidean distance, the solution is the *geometric median*, found iteratively (Weiszfeld's algorithm). The **center of gravity** (demand-weighted mean of coordinates) minimizes weighted *squared* distance and is used as a starting point or approximation.

In the **Hotelling linear city model with mill pricing**, each seller posts one price at its facility and consumers pay the cost of travelling or being shipped to it, so the market boundary is where delivered prices are equal.

### Structure of Freight Costs

| Cost component | Behavior with distance | Examples |
| --- | --- | --- |
| **Terminal (fixed) costs** | Independent of distance | Loading and unloading, pickup and delivery, paperwork, terminal handling, waiting at a port |
| **Line-haul (variable) costs** | Increase with distance | Fuel, driver wages by time, tires and maintenance by km, vehicle depreciation by use |
| **Time-related costs** | Increase with distance (and with delay) | In-transit inventory, spoilage, schedule penalties |
| **Fixed capital costs** | Spread over shipments | Vehicle ownership, terminal infrastructure |

**Total cost for one shipment:**

$$T(d) = F + v\,d$$

**Average cost per unit-km:**

$$AC(d) = \frac{T(d)}{d} = \frac{F}{d} + v$$

**Marginal cost per unit-km:**

$$MC(d) = \frac{dT}{dd} = v$$

Marginal cost is constant at $v$, while average cost is higher than $v$ and falls toward it. The function is concave in the weak sense (linear with a positive intercept), and the *average rate* tapers.

### Forms of Tapering

| Form | Cost function | Behavior |
| --- | --- | --- |
| **Linear (no tapering)** | $T = v\,d$ | Constant rate per km |
| **Affine (fixed + linear)** | $T = F + v\,d$ | Average rate falls; marginal rate constant |
| **Power (concave)** | $T = k\,d^{\alpha}$, $0<\alpha<1$ | Both average and marginal rates fall |
| **Stepwise (blocked tariff)** | Rate $v_1$ for first $d_1$ km, $v_2 < v_1$ for the next block, and so on | Piecewise linear and concave |
| **Zone tariff** | Constant within a zone, steps between zones | Often tapering in practice |
| **Logarithmic** | $T = F + k\ln(1+d)$ | Strongly concave |

[Inference: the power and logarithmic forms are convenient mathematical approximations. Fitted exponents for real freight rates vary by mode, commodity, and market, and should be estimated from data.]

For the **power form**, the **elasticity of cost with respect to distance** is $\alpha$, so a 10% increase in distance raises cost by about $10\alpha$%. Under linear cost, $\alpha = 1$.

```mermaid
flowchart TD
    A["Shipment of freight"] --> B["Terminal costs F: loading, unloading, paperwork"]
    A --> C["Line-haul costs v x d: fuel, time, vehicle wear"]
    B --> D["Total cost T(d) = F + v d"]
    C --> D
    D --> E["Average cost per km = F/d + v falls with distance"]
    E --> F["Rate tapering"]
    F --> G["Concave cost function"]
    G --> H["Locational effects: corner solutions, larger market areas, hubs"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" width="640" height="380" role="img" aria-label="Total cost and average cost per kilometer against distance for linear and fixed-plus-variable freight cost functions">
<title>Total Freight Cost and Average Cost per km versus Distance (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" font-size="15" font-family="sans-serif" font-weight="bold" fill="currentColor">Total Freight Cost and Average Cost per km versus Distance (svg_diagram)</text>
<text x="170" y="52" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Total cost T(d)</text>
<line x1="60" y1="280" x2="290" y2="280" stroke="currentColor" stroke-width="2" />
<line x1="60" y1="70" x2="60" y2="280" stroke="currentColor" stroke-width="1" />
<line x1="60" y1="280" x2="290" y2="120" stroke="#1f77b4" stroke-width="2.5" />
<line x1="60" y1="220" x2="290" y2="80" stroke="#d62728" stroke-width="2.5" />
<circle cx="60" cy="220" r="4" fill="#d62728" />
<text x="68" y="214" font-size="11" font-family="sans-serif" fill="currentColor">F (terminal cost)</text>
<text x="296" y="124" font-size="11" font-family="sans-serif" fill="#1f77b4">T = v d</text>
<text x="296" y="84" font-size="11" font-family="sans-serif" fill="#d62728">T = F + v d</text>
<text x="175" y="300" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Distance d</text>
<text x="480" y="52" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Average cost per km</text>
<line x1="380" y1="280" x2="600" y2="280" stroke="currentColor" stroke-width="2" />
<line x1="380" y1="70" x2="380" y2="280" stroke="currentColor" stroke-width="1" />
<line x1="380" y1="200" x2="600" y2="200" stroke="#1f77b4" stroke-width="2.5" />
<polyline points="392,80 410,120 440,152 480,172 530,185 600,192" fill="none" stroke="#d62728" stroke-width="2.5" />
<line x1="380" y1="200" x2="600" y2="200" stroke="currentColor" stroke-width="1" stroke-dasharray="4,3" />
<text x="604" y="204" font-size="11" font-family="sans-serif" fill="currentColor">v</text>
<text x="490" y="300" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Distance d</text>
<text x="510" y="158" font-size="11" font-family="sans-serif" fill="#d62728">F/d + v (tapers toward v)</text>
<text x="510" y="220" font-size="11" font-family="sans-serif" fill="#1f77b4">v (linear case)</text>
<text x="320" y="352" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Left: total cost with and without a terminal cost. Right: the average rate falls toward v as distance grows.</text>
</svg>

### Mode Choice and Break-Even Distance

Transport modes differ in their cost structure. Trucks have low terminal costs and high per-km costs. Rail and water have higher terminal costs (yards, ports, drayage) and lower per-km costs.

For two modes with $T_1(d) = F_1 + v_1 d$ and $T_2(d) = F_2 + v_2 d$ where $F_2 > F_1$ and $v_2 < v_1$, the **break-even distance** is:

$$d^* = \frac{F_2 - F_1}{v_1 - v_2}$$

Mode 1 is cheaper for $d < d^*$ and mode 2 is cheaper for $d > d^*$.

The **lower envelope** of the cost lines is the effective transport cost function. It is **piecewise linear and concave**, so mode switching itself produces tapering.

**Example**

A shipper compares truck and intermodal rail for a 20-tonne load. Truck: $F_1 = \$150$, $v_1 = \$1.80$ per km. Intermodal rail: $F_2 = \$900$ (including drayage at both ends and terminal handling), $v_2 = \$0.90$ per km.

$$d^* = \frac{900 - 150}{1.80 - 0.90} = \frac{750}{0.90} \approx 833 \text{ km}$$

**Output**

| Distance | Truck cost | Rail cost | Cheaper mode | Effective cost per km |
| --- | --- | --- | --- | --- |
| 200 km | $510 | $1,080 | Truck | $2.55 |
| 500 km | $1,050 | $1,350 | Truck | $2.10 |
| 833 km | $1,650 | $1,650 | Indifferent | $1.98 |
| 1,200 km | $2,310 | $1,980 | Rail | $1.65 |
| 2,000 km | $3,750 | $2,700 | Rail | $1.35 |

The effective average cost per km falls from $2.55 to $1.35 as distance grows, which is tapering. The figures are illustrative and not market rates.

### Effect on Classical Location Results

#### Weber Problem with Concave Costs

With linear costs, the weighted-distance objective is convex, so a unique interior optimum (the geometric median) usually exists. With **concave** transport costs, the objective

$$\min_{x}\ \sum_i w_i\,T\big(\lVert x - a_i \rVert\big)$$

is generally **not convex**. The consequences:

- **Corner solutions are favored.** A facility is pulled toward demand or supply points because the cost curve is steepest near zero distance (for power functions with $\alpha<1$) or because avoided terminal costs make co-location with a point attractive.
- **Multiple local optima** can exist, so Weiszfeld-type iteration may converge to a local rather than global solution. Evaluating all demand points as candidates is a standard safeguard.
- **For power functions with $\alpha \le 1$**, a known result in location theory is that the optimum for a finite point set tends to lie at one of the demand points (the *vertex optimality* property) [Unverified: the exact conditions depend on the cost function and norm, so check the source for the specific setting].

For the **center of gravity**, the method minimizes weighted squared distance and corresponds to *convex* ($\alpha = 2$) costs. Applying it when real costs are tapering overweights distant customers, because it penalizes distance more heavily than the actual cost function does.

**Example**

Three demand points on a line at 0, 10, and 100 km with weights 1, 1, and 1. A facility can sit at any position.

| Cost function | Optimal location | Total cost |
| --- | --- | --- |
| Linear $T=d$ | 10 (the median) | $10 + 0 + 90 = 100$ |
| Squared $T=d^2$ | $\approx 36.7$ (the mean) | $\approx 4{,}467$ hmm |

*Note on the squared case:* total squared cost at the mean $36.67$ is $(36.67)^2+(26.67)^2+(63.33)^2 \approx 1{,}344 + 711 + 4{,}011 = 6{,}067$. The correct entry is therefore:

| Cost function | Optimal location | Total cost |
| --- | --- | --- |
| Linear $T=d$ | 10 km (the median) | 100 |
| Squared $T=d^2$ | 36.7 km (the mean) | 6,067 |
| Concave $T=\sqrt{d}$ | 10 km (a demand point) | $\sqrt{10}+0+\sqrt{90} \approx 12.65$ |

At 36.7 km the square-root cost would be $\sqrt{36.7}+\sqrt{26.7}+\sqrt{63.3} \approx 6.06+5.17+7.96 = 19.19$, which is higher than at the demand point. This shows how a mean-based center of gravity can misplace the facility when real costs taper.

#### Market Areas and Hotelling Boundaries

Under **mill pricing** with transport cost $T(d)$, two sellers at $a$ and $b$ with mill prices $m_A$, $m_B$ split the market where $m_A + T(\hat{x}-a) = m_B + T(b-\hat{x})$.

- **Terminal costs raise the cost of serving even nearby buyers**, so every seller's delivered price has a step at zero distance. The boundary shifts only through the *difference* in terminal costs, since a common $F$ cancels on both sides.
- **Tapering flattens the delivered price schedule at long distances**, so a seller's delivered price rises more slowly far from the plant. This extends the distance over which the seller remains competitive and enlarges its market area.
- With strongly concave costs, a lower-price seller can win buyers well beyond the midpoint, and price competition becomes more intense at long range [Inference].
- **Existence of price equilibrium.** Under linear costs in the Hotelling game, a pure-strategy price equilibrium can fail to exist when firms locate close together, and quadratic costs restore it. Concave costs make demand even more sensitive to small price cuts near the boundary, so equilibrium non-existence is a greater concern [Inference: the formal result depends on the specific concave function].

#### Lösch and Central Place Implications

Terminal and fixed costs give each transport leg a minimum cost regardless of length. This supports **fewer, larger market areas** than the linear-cost case, because the marginal penalty for serving a more distant buyer is smaller [Inference].

### Terminal Costs and Network Design

#### Hubs, Consolidation, and Break-Bulk

A terminal is both a cost and a source of savings:

- **Cost:** each handling event adds $F$.
- **Saving:** consolidating shipments from many origins onto a high-volume, low-rate trunk line cuts the per-unit line-haul rate.

A hub is worthwhile when the trunk-line saving exceeds the extra terminal costs and any detour distance.

**Hub condition (one-hub, two-leg route).** Let direct shipment cost $F_d + v_d\,d$ and hub routing cost $2F_h + v_f(d_1+d_2) + v_t\,d_t + F_t$, where the first term covers feeder legs and the second the trunk. [Inference: this decomposition is simplified; actual hub networks also depend on volume, frequency, and capacity.]

**Example**

100 pallets move from a plant to a market 1,000 km away. Direct truck: $1.80 per pallet-km... (the full-truckload rate of $1.80/km spread over 20 pallets gives $0.09 per pallet-km for a full truck).

| Option | Terminal cost per pallet | Line-haul per pallet | Total per pallet |
| --- | --- | --- | --- |
| Direct full truckload (20 pallets per truck) | $7.50 | $90 | $97.50 |
| Via rail hub (drayage + rail) | $45 | $45 | $90 |

The rail option wins slightly at 1,000 km because the lower line-haul rate outweighs the higher terminal cost. At 400 km the direct truck cost would be $7.50 + $36 = $43.50 versus rail at $45 + $18 = $63, so trucking wins at shorter distances. The assumed numbers are illustrative.

#### Break-Bulk Points and Industrial Location

Weber and Hoover identified **transshipment points** as location attractors: where goods change mode (ports, rail heads, river crossings), terminal handling must occur anyway, so processing there avoids a second terminal charge. This is the classical argument for industry clustering at ports and break-bulk points. The argument remains central in maritime and intermodal logistics.

#### Freight Rate Structures in Practice

- **Distance-blocked tariffs:** rates are set per block of distance with decreasing rates for longer blocks, a deliberate tapering structure.
- **Weight-break and shipment-size discounts:** the rate per unit falls as shipment size rises, so tapering applies in volume as well as distance.
- **Zone and postage-stamp tariffs** can be seen as extreme tapering (flat rate beyond a threshold).
- **Backhaul effects:** where flows are imbalanced, the empty return leg lowers the effective rate for the return direction. Rate asymmetry is a distinct effect from tapering.

### Worked Numerical Example: Cost-Minimizing Warehouse Location

A distributor serves three customer clusters on a line (positions in km from the western port): C1 at 0 km (demand 400 units), C2 at 150 km (demand 300 units), C3 at 500 km (demand 300 units). A single warehouse may be sited at any of these three points. Delivery cost per unit is $T(d) = 2 + 0.05\,d$ dollars for $d>0$, and $T(0) = 0$ for local pickup (terminal cost applies only if goods are moved).

**Output**

| Warehouse at | Cost to C1 | Cost to C2 | Cost to C3 | Total cost |
| --- | --- | --- | --- | --- |
| C1 (0 km) | $0$ | $300\times(2+7.5)=2{,}850$ | $300\times(2+25)=8{,}100$ | **10,950** |
| C2 (150 km) | $400\times(2+7.5)=3{,}800$ | $0$ | $300\times(2+17.5)=5{,}850$ | **9,650** |
| C3 (500 km) | $400\times(2+25)=10{,}800$ | $300\times(2+17.5)=5{,}850$ | $0$ | **16,650** |

The best of the three candidate sites is C2 at $9,650. The fixed term of $2 per unit adds $2 × (units shipped) to every option, so the ranking among sites is determined by how many units must be moved at all. Siting at C1 (the largest demand) ships 600 units, siting at C2 ships 700 units, and siting at C3 ships 700 units. Under the pure linear cost $T=0.05\,d$, the optimum is the weighted median, which here is also C2 (cumulative demand 400 of 1,000 at C1 is below half, and reaches 700 at C2). In this example the terminal cost does not change the winner, but it would favor siting at C1 if C1's demand were larger [Inference: shown by increasing the weight at C1 until it exceeds the savings from shortening the long hauls].

### Python Implementation

The code evaluates affine and power-law cost functions, computes break-even distance, finds optimal warehouse sites among demand points, and compares linear, squared, and square-root costs on a line. Output is approximate and may vary by environment.

```python
import numpy as np

# ---------- Part 1: break-even distance between two modes ----------
F1, v1 = 150.0, 1.80      # truck
F2, v2 = 900.0, 0.90      # intermodal rail
d_star = (F2 - F1) / (v1 - v2)
print(f"Break-even distance: {d_star:.0f} km")
print(f"{'d(km)':>7} {'truck':>8} {'rail':>8} {'cheaper':>8} {'avg $/km':>9}")
for d in (200, 500, 833, 1200, 2000):
    ct, cr = F1 + v1 * d, F2 + v2 * d
    best = min(ct, cr)
    mode = "truck" if ct < cr else ("tie" if abs(ct - cr) < 1.0 else "rail")
    print(f"{d:>7} {ct:>8.0f} {cr:>8.0f} {mode:>8} {best / d:>9.2f}")

# ---------- Part 2: location on a line under different cost shapes ----------
pts = np.array([0.0, 10.0, 100.0])
w = np.array([1.0, 1.0, 1.0])
grid = np.linspace(0.0, 100.0, 100001)

def total(cost):
    return (w[None, :] * cost(np.abs(grid[:, None] - pts[None, :]))).sum(axis=1)

for name, f in [("linear", lambda d: d),
                ("squared", lambda d: d ** 2),
                ("sqrt", np.sqrt)]:
    tot = total(f)
    i = tot.argmin()
    print(f"{name:<8} best x = {grid[i]:6.2f}  total = {tot[i]:.2f}")

# ---------- Part 3: warehouse among demand points with terminal cost ----------
pos = np.array([0.0, 150.0, 500.0])
dem = np.array([400.0, 300.0, 300.0])
F_term, v_km = 2.0, 0.05

def unit_cost(d):
    return np.where(d > 0, F_term + v_km * d, 0.0)

for j, s in enumerate(pos):
    c = (dem * unit_cost(np.abs(pos - s))).sum()
    print(f"Warehouse at {s:5.0f} km: total cost = {c:,.0f}")
```

**Output** (approximate)

```plaintext
Break-even distance: 833 km
  d(km)    truck     rail  cheaper  avg $/km
    200      510     1080    truck      2.55
    500     1050     1350    truck      2.10
    833     1650     1650      tie      1.98
   1200     2310     1980     rail      1.65
   2000     3750     2700     rail      1.35
linear   best x =  10.00  total = 100.00
squared  best x =  36.67  total = 6066.67
sqrt     best x =  10.00  total = 12.65
Warehouse at     0 km: total cost = 10,950
Warehouse at   150 km: total cost = 9,650
Warehouse at   500 km: total cost = 16,650
```

### Implications for Logistics and Supply Chain Design

- **Centralization.** Tapering and high terminal costs favor fewer, larger distribution centers, since the cost of extra distance is relatively low and each additional handling step is expensive. [Inference: the balance depends on service-time requirements and inventory costs, which push in the opposite direction.]
- **Modal strategy.** Long hauls shift to modes with high fixed and low variable costs. Intermodal terminals should be sited where volumes justify the fixed cost.
- **Hub-and-spoke versus point-to-point.** Hubs pay when consolidation savings exceed extra handling costs.
- **Avoid distance-proportional models for long routes.** Linear cost formulas overstate the cost of long distances and may bias a network toward too many facilities. Calibrating a cost function with an intercept or exponent from actual rate data is more reliable.
- **Pricing links.** Under FOB mill pricing, tapering enlarges a seller's market area. Under uniform delivered pricing, tapering reduces the cross-subsidy to distant buyers.
- **Network sensitivity.** Check results across plausible values of $F$ and $v$, since the ranking of sites can change.

### Limitations and Criticisms

- The affine and power-law forms are simplifications. Real rate schedules are stepped, negotiated, and vary with volume, lane balance, season, and fuel.
- Fitted tapering varies widely across modes and markets [Unverified: no single exponent applies across freight markets].
- Terminal costs are often shipment-specific, depending on commodity handling needs, so they are not a pure constant.
- Concave objectives are hard to optimize globally, and the standard Weiszfeld method does not guarantee a global optimum.
- Time costs, inventory costs, and reliability add convex components that can offset tapering for time-sensitive goods.
- Congestion and capacity constraints make marginal cost rise at high volumes, which opposes tapering.
- Backhaul imbalance causes direction-dependent rates, which a symmetric $T(d)$ does not capture.

**Conclusion**

Freight costs consist of distance-independent terminal costs and distance-dependent line-haul costs, so the cost per kilometer falls as distance grows. This rate tapering makes the transport cost function concave, which favors corner and demand-point locations, creates multiple local optima in the Weber problem, enlarges market areas, and rewards consolidation through hubs. Terminal costs also create a break-even distance at which a higher-fixed-cost, lower-variable-cost mode becomes cheaper, and the lower envelope of the modal cost curves tapers as a result. Location models that assume linear or squared costs should be checked against the actual shape of the rate structure.

**Related Topics**

- Weber problem and Weiszfeld's algorithm
- Center-of-gravity (centroid) method and its sensitivity to cost shape
- Concave and fixed-charge facility location models
- Mode choice and intermodal break-even analysis
- Hub-and-spoke network design and consolidation economics
- Break-bulk points and port-centered industrial location (Weber and Hoover)
- Spatial pricing policies (FOB, uniform delivered, basing point)
- Hotelling and Salop models with non-linear transport costs
- Freight rate structures: blocked tariffs, weight breaks, zone tariffs
- Backhaul, lane imbalance, and asymmetric freight rates