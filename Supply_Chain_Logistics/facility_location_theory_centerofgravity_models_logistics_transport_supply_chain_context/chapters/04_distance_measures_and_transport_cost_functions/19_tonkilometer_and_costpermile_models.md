## Ton-Kilometer and Cost-per-Mile Models

### Overview

Facility location models need a quantitative link between distance and money. Two widely used unit-cost conventions provide it:

- **Ton-kilometer (ton-mile) model:** transport cost is proportional to the *weight moved* multiplied by the *distance moved*. It is a shipment-based, commodity-flow view.
- **Cost-per-mile (cost-per-kilometer) model:** transport cost is proportional to the *distance a vehicle travels*, regardless of what it carries. It is a vehicle-based, operations view.

Both feed the objective of the **Weber problem**, which asks where to place a single facility so that total weighted transport cost to or from a set of demand or supply points is minimized. They also feed the **center-of-gravity (centroid) method**, which finds the weighted mean coordinate of those points and is often used as a starting solution. This topic covers how to define, parameterize, convert between, and embed the two models in location analysis.

### Units and Conversions

A ton-kilometer (tkm) is one unit of cargo weight carried one kilometer. A ton-mile is the same with miles. Always confirm which "ton" is meant.

| Quantity | Value |
| --- | --- |
| 1 mile | 1.609344 km |
| 1 short ton (US) | 2,000 lb = 0.907185 metric tonnes |
| 1 metric tonne | 1,000 kg = 1.102311 short tons |
| 1 long ton (UK) | 2,240 lb = 1.016047 metric tonnes |
| 1 short ton-mile | ≈ 1.459972 tonne-km |
| 1 tonne-km | ≈ 0.684945 short ton-miles |

To convert a rate quoted per short ton-mile to a rate per tonne-km, divide by 1.459972.

**Key Points**

- Mixing short tons with metric tonnes, or miles with kilometers, is a frequent source of 10–60% errors.
- Currency per ton-mile and currency per mile are different units. The first is cargo-based, the second vehicle-based.

### The Ton-Kilometer Model

#### Definition

For $n$ demand or supply points, with $w_i$ the tonnage moved per period and $d_i$ the haul distance:

$$TKM = \sum_{i=1}^{n} w_i \, d_i$$

Total transport cost applies a rate $r_i$ (currency per ton-km), which may vary by commodity, lane, or mode:

$$TC = \sum_{i=1}^{n} r_i \, w_i \, d_i$$

If all rates are equal, $TC = r \cdot TKM$ and minimizing cost is the same as minimizing ton-kilometers. This is the classic center-of-gravity assumption.

#### Rate Structures

Real freight rates seldom stay constant with distance. Four structures are common.

1. **Linear (constant rate):** $T(d) = r\,d$. It is simple, and the standard assumption in the basic Weber problem.
2. **Terminal-plus-line-haul (taper):** $T(d) = F + v\,d$, where $F$ is a fixed terminal cost per ton (loading, unloading, handling, documentation) and $v$ is the distance-variable line-haul rate. The average rate per ton-km falls with distance:

$$r(d) = \frac{F}{d} + v$$

3. **Power law:** $T(d) = k\,d^{\beta}$ with $0 < \beta \le 1$, an empirical fit for tapering tariffs.
4. **Stepped or zoned tariffs:** the rate is constant within distance bands and jumps at band boundaries.

**Example (tapering average cost)**

Take $F = 12$ USD per ton and $v = 0.12$ USD per ton-mile (illustrative values).

| Haul distance (miles) | Total cost per ton (USD) | Average cost per ton-mile (USD) |
| --- | --- | --- |
| 50 | 18.00 | 0.360 |
| 100 | 24.00 | 0.240 |
| 250 | 42.00 | 0.168 |
| 500 | 72.00 | 0.144 |
| 1000 | 132.00 | 0.132 |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 360" width="600" height="360" role="img">
<title>Tapering Cost per Ton-Mile vs Haul Distance (svg_diagram)</title>
<rect width="600" height="360" fill="#ffffff" />
<text x="300" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#222222">Average Cost per Ton-Mile vs. Haul Distance (svg_diagram)</text>
<line x1="70" y1="40" x2="70" y2="300" stroke="#333333" stroke-width="1.5" />
<line x1="70" y1="300" x2="560" y2="300" stroke="#333333" stroke-width="1.5" />
<line x1="70" y1="235" x2="560" y2="235" stroke="#dddddd" stroke-width="1" />
<line x1="70" y1="170" x2="560" y2="170" stroke="#dddddd" stroke-width="1" />
<line x1="70" y1="105" x2="560" y2="105" stroke="#dddddd" stroke-width="1" />
<line x1="70" y1="40" x2="560" y2="40" stroke="#dddddd" stroke-width="1" />
<text x="62" y="304" text-anchor="end" font-family="sans-serif" font-size="11" fill="#333333">0.00</text>
<text x="62" y="239" text-anchor="end" font-family="sans-serif" font-size="11" fill="#333333">0.10</text>
<text x="62" y="174" text-anchor="end" font-family="sans-serif" font-size="11" fill="#333333">0.20</text>
<text x="62" y="109" text-anchor="end" font-family="sans-serif" font-size="11" fill="#333333">0.30</text>
<text x="62" y="44" text-anchor="end" font-family="sans-serif" font-size="11" fill="#333333">0.40</text>
<text x="70" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">0</text>
<text x="192.5" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">250</text>
<text x="315" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">500</text>
<text x="437.5" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">750</text>
<text x="560" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">1000</text>
<text x="315" y="345" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Haul distance (miles)</text>
<text x="20" y="170" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222" transform="rotate(-90 20 170)">USD per ton-mile</text>
<line x1="70" y1="222" x2="560" y2="222" stroke="#c0392b" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="300" y="240" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#c0392b">Line-haul rate v = 0.12 (asymptote)</text>
<polyline points="94.5,66 106.75,118 119,144 143.5,170 168,183 192.5,190.8 315,206.4 437.5,211.6 560,214.2" fill="none" stroke="#1f5fa8" stroke-width="2.5" />
<circle cx="94.5" cy="66" r="4" fill="#1f5fa8" />
<circle cx="119" cy="144" r="4" fill="#1f5fa8" />
<circle cx="192.5" cy="190.8" r="4" fill="#1f5fa8" />
<circle cx="315" cy="206.4" r="4" fill="#1f5fa8" />
<circle cx="560" cy="214.2" r="4" fill="#1f5fa8" />
<text x="102" y="62" font-family="sans-serif" font-size="11" fill="#222222">50 mi: 0.360</text>
<text x="127" y="140" font-family="sans-serif" font-size="11" fill="#222222">100 mi: 0.240</text>
<text x="200" y="184" font-family="sans-serif" font-size="11" fill="#222222">250 mi: 0.168</text>
<text x="322" y="199" font-family="sans-serif" font-size="11" fill="#222222">500 mi: 0.144</text>
<text x="548" y="206" text-anchor="end" font-family="sans-serif" font-size="11" fill="#222222">1000 mi: 0.132</text>
</svg>

**Key Points**

- A tapering (concave) cost structure rewards long hauls and consolidated flows. Location analysis under such structures tends to favor solutions at or near demand or supply nodes, because terminal costs penalize extra handling and intermediate points. This is a general tendency rather than a guarantee for every instance.
- If $F > 0$ is ignored, the model overstates the cost of short hauls and understates the cost of long ones.

#### Chargeable Weight and Density

Carriers bill the greater of actual weight and volumetric weight. Mode-specific dimensional factors vary. When products are bulky, the effective $w_i$ in the model should be the chargeable weight, not the physical weight:

$$w_i^{charge} = \max\left(w_i^{actual},\; V_i \cdot \delta\right)$$

where $V_i$ is volume and $\delta$ is the carrier's density (dimensional) factor.

#### Mode Characteristics

Qualitatively, cost per ton-km is lowest for bulk waterborne transport, followed by rail and pipeline for suitable commodities, then truck, and is highest for air freight. Terminal costs and transit-time costs rise in the same direction as flexibility changes. Exact numeric rates vary widely by region and period.

#### Ton-Kilometers as a Performance and Emissions Metric

Ton-km is also the standard denominator for freight intensity metrics. For emissions accounting:

$$E = TKM \times EF$$

where $EF$ is an emission factor (mass of CO₂e per ton-km), which depends on mode, vehicle class, and load factor. Frameworks such as the GLEC Framework and ISO 14083 standardize how this is calculated. Emission factors vary substantially, so use values from a documented source rather than a generic constant.

### The Cost-per-Mile Model

#### Definition

The vehicle-based model prices the distance a vehicle travels:

$$C_{trip} = c_m \cdot D_{trip}$$

where $c_m$ is the all-in cost per vehicle-mile (or per vehicle-km) and $D_{trip}$ is total route distance, including empty (deadhead) legs. The cost does not depend on how much freight is on board, which is why the model suits full-truckload (FTL) operations, private fleets, and routed deliveries.

#### Cost Build-Up

A fully allocated $c_m$ blends distance-driven, time-driven, and fixed costs:

$$c_m = c_{var} + \frac{c_{time}}{\bar{v}} + \frac{F_{yr}}{M_{yr}}$$

- $c_{var}$: distance-driven cost per mile (fuel, maintenance, tires).
- $c_{time}$: time-driven cost per operating hour (driver wages and benefits).
- $\bar{v}$: average operating speed (miles per hour). Dividing hourly cost by speed converts it into a per-mile value.
- $F_{yr}$: annual fixed cost (depreciation or lease, insurance, licensing, overhead).
- $M_{yr}$: annual miles driven. Low utilization raises the fixed cost per mile.

**Example (illustrative cost-per-mile build-up, USD per mile)**

| Component | USD per mile |
| --- | --- |
| Driver wages and benefits | 0.80 |
| Fuel (e.g., 3.85 USD per gallon at 7 mpg) | 0.55 |
| Repair and maintenance | 0.18 |
| Tires | 0.05 |
| Insurance | 0.10 |
| Depreciation or lease | 0.25 |
| Tolls, permits, other | 0.10 |
| Overhead | 0.07 |
| **Total** $c_m$ | **2.10** |

These values are illustrative. Published benchmarking studies of US for-hire trucking operating costs have reported marginal costs on the order of 2 USD per mile in recent years [Unverified; check the latest edition of any such study before using figures in a real analysis].

#### Fixed-Trip Extension

When each trip has a fixed cost (dispatch, loading and unloading time, detention), the per-mile average decreases with trip length:

$$AC(D) = \frac{F_{trip}}{D} + c_v$$

This has the same mathematical form as the tapering ton-km rate above. Terminal-plus-line-haul and fixed-plus-variable trip costs are the same structure viewed from the cargo side and the vehicle side.

#### When Cost-per-Mile Fits Best

- Dedicated or private fleets and FTL moves.
- Multi-stop (milk-run) routes, where the vehicle's route length matters rather than the sum of radial distances.
- Fleet sizing and budgeting for last-mile or regional delivery.

### Bridging the Two Models

Converting a vehicle-based cost into a cargo-based rate requires three loading parameters:

- $Q$: rated payload capacity (tons).
- $u$: average payload utilization on loaded legs (0–1).
- $\epsilon$: fraction of total vehicle-miles driven empty (0–1).

$$c_{tm} = \frac{c_m}{Q \, u \, (1-\epsilon)}$$

This is the cost per *loaded* ton-mile. The denominator is the average tons carried per vehicle-mile, counting empty legs as zero.

**Sensitivity to Utilization** ($c_m = 2.10$, $Q = 20$, $\epsilon = 0.5$):

| Utilization $u$ | $c_{tm}$ (USD per ton-mile) |
| --- | --- |
| 1.00 | 0.2100 |
| 0.90 | 0.2333 |
| 0.75 | 0.2800 |
| 0.50 | 0.4200 |

**Sensitivity to Empty Running** ($c_m = 2.10$, $Q = 20$, $u = 0.90$):

| Empty share $\epsilon$ | $c_{tm}$ (USD per ton-mile) |
| --- | --- |
| 0.00 (continuous backhaul) | 0.1167 |
| 0.25 | 0.1556 |
| 0.50 (out-and-back, empty return) | 0.2333 |

**Key Points**

- Cost per ton-mile is a *derived* quantity. It is only as reliable as the load-factor and empty-running assumptions behind it.
- Because of the $(1-\epsilon)$ term, a dedicated one-way delivery operation can cost about twice as much per loaded ton-mile as one with perfect backhaul.

```mermaid
flowchart TD
    A["Cost build-up per vehicle-mile (c_m)"] --> D["Divide by effective payload per mile"]
    B["Capacity Q and utilization u"] --> D
    C["Empty-running share (epsilon)"] --> D
    D --> E["Cost per loaded ton-mile (c_tm)"]
    E --> F["Lane weights a_i = r_i x w_i"]
    G["Circuity factor kappa and distance measure"] --> H["Total cost TC(x, y)"]
    F --> H
    H --> I["Weiszfeld, grid search, or MILP"]
    I --> J["Candidate facility location"]
```

### Integration into Facility Location

#### Objective Function

The single-facility location problem with ton-km costs is:

$$\min_{(x,y)} \; TC(x,y) = \sum_{i=1}^{n} r_i \, w_i \, \kappa \, \sqrt{(x-x_i)^2 + (y-y_i)^2}$$

Here $\kappa \ge 1$ is a **circuity factor** that converts straight-line (Euclidean) distance into expected road-network distance. Values roughly between 1.2 and 1.4 are commonly used for road networks, but the correct value depends on the region and network [Unverified for any specific area; calibrate against actual route distances].

Define the effective lane weight $a_i = r_i \, w_i$. Because $\kappa$ is a common constant, it scales the objective without moving the optimum.

#### Center of Gravity versus the Weber Optimum

The **center of gravity** is the weighted mean of the point coordinates:

$$\bar{x} = \frac{\sum_i a_i x_i}{\sum_i a_i}, \qquad \bar{y} = \frac{\sum_i a_i y_i}{\sum_i a_i}$$

It minimizes the sum of *squared* weighted distances, $\sum a_i d_i^2$, not the sum of weighted distances. It is therefore an excellent starting point but generally not the exact minimizer of ton-km cost. The exact Euclidean minimizer is found iteratively with the **Weiszfeld algorithm**:

$$x^{(k+1)} = \frac{\sum_i \dfrac{a_i x_i}{d_i^{(k)}}}{\sum_i \dfrac{a_i}{d_i^{(k)}}}, \qquad y^{(k+1)} = \frac{\sum_i \dfrac{a_i y_i}{d_i^{(k)}}}{\sum_i \dfrac{a_i}{d_i^{(k)}}}$$

where $d_i^{(k)}$ is the distance from the current iterate to point $i$. The iteration is typically seeded with the center of gravity. If an iterate lands exactly on a demand point, the update is undefined and a modification (for example, a small perturbation or the Ostresh variant) is needed. Convergence behavior may vary by implementation.

For rectilinear (Manhattan) distances, the problem separates by axis and the optimum is the weighted median in each coordinate.

#### Embedding the Cost-per-Mile Model

For a vehicle-based operation with out-and-back deliveries, the number of trips to point $i$ is:

$$n_i = \left\lceil \frac{w_i}{Q\,u} \right\rceil$$

and the cost is:

$$TC = \sum_i n_i \cdot 2 \, \kappa \, d_i \cdot c_m$$

Two approximations are common:

1. **Continuous (fluid) approximation:** replace $\lceil w_i/(Qu) \rceil$ with $w_i/(Qu)$. This yields exactly the ton-mile model with $r_i = c_m/(Qu(1-\epsilon))$ and $\epsilon = 0.5$. It is differentiable, so Weiszfeld applies.
2. **Integer trips:** keep the ceiling. This captures the indivisibility of vehicles but makes the objective piecewise and non-smooth. Use grid search or mixed-integer programming rather than gradient-style methods.

#### Inbound and Outbound Flows

Plants or warehouses have both inbound (supplier) and outbound (customer) flows. Include both in the same objective with their own rates, because inbound raw-material rates and outbound finished-goods rates generally differ:

$$TC = \sum_{j \in \text{suppliers}} r_j^{in} w_j^{in} d_j + \sum_{i \in \text{customers}} r_i^{out} w_i^{out} d_i$$

### Worked Example

Three customers, coordinates in miles, annual demand in short tons:

| Customer | $x$ | $y$ | Demand (tons/yr) |
| --- | --- | --- | --- |
| A | 10 | 20 | 500 |
| B | 40 | 10 | 300 |
| C | 30 | 50 | 200 |

Assumptions: $c_m = 2.10$ USD per mile, $Q = 20$ tons, $u = 0.90$, $\epsilon = 0.5$ (out-and-back, empty return), and $\kappa = 1.25$.

**Step 1: Center of gravity.** With total demand 1,000 tons:

$$\bar{x} = \frac{500(10)+300(40)+200(30)}{1000} = 23.0, \qquad \bar{y} = \frac{500(20)+300(10)+200(50)}{1000} = 23.0$$

**Step 2: Distances from (23, 23).** A: 13.342 mi, B: 21.401 mi, C: 27.893 mi.

**Step 3: Effective rate.**

$$c_{tm} = \frac{2.10}{20 \times 0.90 \times 0.5} = 0.2333 \text{ USD per loaded ton-mile}$$

**Step 4: Ton-mile model cost.** Straight-line ton-miles = 6,670.83 + 6,420.28 + 5,578.53 = 18,669.64. Road ton-miles = 18,669.64 × 1.25 = 23,337.05. Annual cost = 23,337.05 × 0.2333 ≈ 5,445.31 USD.

**Step 5: Integer-trip cost-per-mile model.** Trips are $\lceil 500/18 \rceil = 28$, $\lceil 300/18 \rceil = 17$, and $\lceil 200/18 \rceil = 12$. The cost is about 1,961.22 + 1,910.03 + 1,757.24 = 5,628.50 USD. The roughly 3.4% difference from Step 4 is the cost of indivisible truck trips, which the continuous model ignores.

```python
import math

customers = {            # name: (x_mi, y_mi, tons_per_year)
    "A": (10, 20, 500),
    "B": (40, 10, 300),
    "C": (30, 50, 200),
}
kappa = 1.25             # road circuity factor
c_m = 2.10               # USD per vehicle-mile
Q = 20.0                 # rated payload (short tons)
u = 0.90                 # payload utilization on loaded legs
eps = 0.50               # share of miles driven empty (out-and-back)

W = sum(t for _, _, t in customers.values())
x_cg = sum(x * t for x, _, t in customers.values()) / W
y_cg = sum(y * t for _, y, t in customers.values()) / W

c_tm = c_m / (Q * u * (1 - eps))

tm_straight = 0.0
cost_cont = 0.0
cost_int = 0.0
for name, (x, y, t) in customers.items():
    d = math.hypot(x - x_cg, y - y_cg)
    tm_straight += t * d
    cost_cont += t * kappa * d * c_tm
    trips = math.ceil(t / (Q * u))
    cost_int += trips * 2 * kappa * d * c_m

print(f"Center of gravity: ({x_cg:.1f}, {y_cg:.1f})")
print(f"Cost per loaded ton-mile: ${c_tm:.4f}")
print(f"Straight-line ton-miles/yr: {tm_straight:,.2f}")
print(f"Road ton-miles/yr: {tm_straight * kappa:,.2f}")
print(f"Ton-mile model cost/yr: ${cost_cont:,.2f}")
print(f"Whole-trip cost-per-mile model cost/yr: ${cost_int:,.2f}")
```

**Output**

```text
Center of gravity: (23.0, 23.0)
Cost per loaded ton-mile: $0.2333
Straight-line ton-miles/yr: 18,669.64
Road ton-miles/yr: 23,337.05
Ton-mile model cost/yr: $5,445.31
Whole-trip cost-per-mile model cost/yr: $5,628.50
```

Exact printed digits may vary slightly with floating-point behavior and rounding.

### Model Comparison

| Aspect | Ton-Kilometer Model | Cost-per-Mile Model |
| --- | --- | --- |
| Cost driver | Cargo weight × distance | Vehicle distance traveled |
| Typical unit | USD per ton-km (or ton-mile) | USD per vehicle-km (or mile) |
| Best fit | LTL, bulk, rail, water, tariff-based pricing | FTL, private fleets, dedicated routes, multi-stop routing |
| Handles partial loads | Implicitly, through the rate | Needs explicit $u$ and trip counts |
| Handles empty returns | Needs an adjusted rate | Direct, by counting deadhead miles |
| Smoothness for optimization | Smooth, so Weiszfeld applies | Smooth under the fluid approximation, piecewise with integer trips |
| Main weakness | Hides load-factor and backhaul assumptions | Ignores cargo weight and cargo-specific effects |

### Practical Considerations and Limitations

- **Rate data sources:** use carrier tariffs, contract quotes, or fleet cost accounting. Generic published averages should only be used for early screening.
- **Fuel surcharges:** these usually scale with distance and fuel price. Treat them as part of $c_{var}$ or add a separate indexed term.
- **Time and service constraints:** neither model captures transit-time value, delivery windows, or inventory carrying costs from long lead times. Add these as separate terms when relevant.
- **Capacity and indivisibility:** shipment-size constraints, minimum charges, and vehicle limits create non-linearities that the simple models smooth over.
- **Network effects:** real networks have one-way restrictions, tolls, and road class differences. Replace $\kappa \cdot d_{Euclid}$ with routed distances (for example, from a routing engine) in detailed studies.
- **Backhaul assumptions:** $\epsilon$ is the largest single uncertainty in converting cost per mile to cost per ton-mile. Document and stress-test it.

**Common Pitfalls**

1. Applying a loaded-trip rate to empty return legs, or vice versa.
2. Mixing short tons, long tons, and metric tonnes.
3. Treating the center of gravity as the exact cost minimizer.
4. Using a constant rate where terminal costs make short hauls disproportionately expensive.
5. Ignoring trip-count rounding when volumes per customer are small relative to truck capacity.

### Conclusion

The ton-kilometer model prices cargo movement and fits naturally into center-of-gravity and Weber formulations, where the weight on each point is the tonnage times its rate. The cost-per-mile model prices vehicle movement and fits operations that run dedicated trucks. The two are connected by payload, utilization, and empty-running parameters, and under the fluid approximation they produce identical cost surfaces. A sound location study states which convention it uses, makes the conversion assumptions explicit, applies a circuity factor or routed distances, and tests sensitivity to utilization, backhaul, and rate taper.

### Related Topics

- Weber problem and the Weiszfeld algorithm
- Circuity factors and routed-versus-straight-line distance
- Rectilinear, Euclidean, and great-circle distance measures
- Tapering rates, terminal costs, and transshipment effects on location
- LTL tariff structures (weight breaks, freight classes, minimum charges)
- Backhaul, empty running, and load-factor modeling
- Multi-facility location and location-allocation heuristics
- Freight emissions accounting per ton-km (GLEC Framework, ISO 14083)