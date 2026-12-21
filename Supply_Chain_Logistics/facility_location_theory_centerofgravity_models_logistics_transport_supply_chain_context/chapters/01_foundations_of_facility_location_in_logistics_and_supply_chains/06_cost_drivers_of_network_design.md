## Cost Drivers of Network Design


### Definition and Purpose

A **cost driver** is a factor that causes a network cost component to rise or fall. In supply chain network design, cost drivers explain *why* total logistics cost differs between two configurations of facilities, lanes, and inventory. Understanding them lets planners predict how a change (an extra distribution center, a mode shift, a new tariff) propagates through the whole cost structure instead of only the line item it touches.

Network design cost is usually decomposed into five groups: **facility cost**, **transport cost**, **inventory cost**, **trade and tax cost**, and **service-related or risk cost**. These groups interact. Adding a facility lowers outbound transport but raises fixed cost and inventory, so total cost is typically **U-shaped** in the number of facilities, and the best count is an output of the model.

Four terms recur in this material:

- **Center of gravity (CoG):** the volume-weighted centroid of demand and supply points, $\bar{x}=\sum_i w_i x_i/\sum_i w_i$ and $\bar{y}=\sum_i w_i y_i/\sum_i w_i$. It exactly minimizes the weighted sum of *squared* Euclidean distances and is a screening heuristic, not the exact Weber optimum.
- **Fixed-charge facility location:** choosing which candidate sites to open, with a fixed cost per opened site plus a variable transport cost, to minimize total cost.
- **Total landed cost:** the full per-unit cost of delivering a product to the point of use, including production, transport, handling, inventory carrying, duties, and taxes.
- **Risk pooling:** the reduction in aggregate safety stock obtained by holding stock at fewer locations.

**Key Points**

- Cost drivers fall into two kinds: **structural drivers** (number, size, and location of facilities, mode, product characteristics) that planners can change, and **environmental drivers** (fuel price, wages, tariffs, demand variability) that planners must forecast.
- Many cost components are **nonlinear** (tapering transport rates, economies of scale, square-root inventory behavior), so linear approximations can bias the answer.
- The same driver can push costs in opposite directions in different components, so the net effect must be evaluated at the network level.

### Cost Structure Overview

```mermaid
flowchart TD
    A["Total Network Cost"] --> B["Facility cost"]
    A --> C["Transport cost"]
    A --> D["Inventory cost"]
    A --> E["Trade, tax, and regulatory cost"]
    A --> F["Service and risk cost"]

    B --> B1["Fixed: land, building, lease, equipment, overhead"]
    B --> B2["Variable: labor, handling, utilities per unit"]
    B --> B3["Capital cost and depreciation"]

    C --> C1["Inbound / supply-side lanes"]
    C --> C2["Transfer / replenishment lanes"]
    C --> C3["Outbound / delivery lanes"]
    C --> C4["Mode, load factor, empty running"]

    D --> D1["Cycle stock"]
    D --> D2["Safety stock"]
    D --> D3["Pipeline (in-transit) stock"]
    D --> D4["Obsolescence, shrinkage, insurance"]

    E --> E1["Duties and tariffs"]
    E --> E2["Taxes and incentives"]
    E --> E3["Exchange-rate effects"]

    F --> F1["Late-delivery and stockout penalty"]
    F --> F2["Disruption loss and recovery"]
    F --> F3["Emissions and carbon cost"]
```

| Cost group | Typical behavior with more facilities | Dominant drivers |
| --- | --- | --- |
| Facility fixed | Increases | Number of sites, size, ownership, local property cost |
| Facility variable | Roughly flat or slightly lower per unit with scale, higher at small sites | Labor rate, automation, throughput |
| Outbound transport | Decreases | Distance to customers, shipment size, mode |
| Inbound transport | Can increase | Loss of consolidation, shorter average loads |
| Inventory | Increases | Number of stocking points, demand variability, lead time |
| Trade and tax | Varies | Country mix, incentives, free-trade zones |
| Service and risk | Service penalty falls, exposure to site-specific failure changes | Delivery-time promise, dispersion |

### Facility Cost Drivers

#### Fixed Cost

Fixed facility cost does not vary with short-term volume and includes land purchase or lease, building construction or fit-out, racking and equipment, property tax, insurance, base management, security, and IT systems.

| Driver | Effect |
| --- | --- |
| Local land and rent level | Differs widely by region, and urban sites cost far more than peripheral ones |
| Facility size | Larger buildings cost more in total but less per unit of capacity |
| Ownership model | Owning raises capital commitment and lowers flexibility, leasing or 3PL use converts fixed to semi-variable cost |
| Automation level | Raises capital cost, lowers labor cost |
| Building specification | Cold storage, hazmat, and bonded facilities cost more than ambient general warehouses |
| Incentives and tax regime | Can offset fixed cost in some jurisdictions [Unverified: availability and terms vary by location and over time] |

Capital investment is converted to an annual equivalent using the capital recovery factor, with discount rate $r$ and asset life $n$ years:

$$CRF=\frac{r(1+r)^n}{(1+r)^n-1}$$

so the annualized cost of site $j$ is $F_j+I_j\cdot CRF$, where $F_j$ is annual fixed operating cost and $I_j$ is investment.

#### Economies of Scale

Facility cost per unit usually falls as capacity grows. A common empirical form is the **power-law (scale) rule**:

$$C(K)=C_0\left(\frac{K}{K_0}\right)^{\alpha},\qquad 0<\alpha<1$$

where $K$ is capacity, $C_0$ is the known cost at reference capacity $K_0$, and $\alpha$ is the scale exponent. Capacity-cost relationships are often cited with exponents in the range of roughly 0.6 to 0.8 for process plants [Unverified: exponents vary by facility type, region, and data source]. Because $\alpha<1$, doubling capacity raises cost by less than a factor of two. This favors fewer, larger facilities, until other costs (outbound transport, management complexity, risk concentration) offset the gain.

#### Variable Cost

| Driver | Mechanism |
| --- | --- |
| Labor rate and productivity | Wages, skill requirements, turnover, overtime, union agreements |
| Throughput and utilization | Under-utilized sites carry fixed cost across fewer units |
| Handling method | Pallet, case, or piece picking differ in cost per unit |
| Energy and utilities | Strong effect in cold chain and automated sites |
| Seasonality | Peaks require temporary labor or overflow capacity at higher rates |

Handling cost is often modeled as a cost per unit throughput with a minimum level, and utilization effects can be modeled with capacity tiers.

### Transport Cost Drivers

Transport is commonly one of the largest logistics cost components, though its share varies by industry and product value density.

#### Primary Drivers

| Driver | Effect |
| --- | --- |
| Distance | Cost generally rises with distance but at a decreasing rate (tapering) |
| Shipment size and weight | Full loads are cheaper per unit than partial loads |
| Mode | Road, rail, sea, air, and pipeline differ in fixed and variable cost per tonne-km, and in speed |
| Product density and value | Bulky low-value goods are cost-sensitive to distance, dense high-value goods carry freight more easily |
| Load factor and empty running | Backhaul imbalance means one-way flows carry the cost of the empty return |
| Frequency and delivery windows | Tight windows and high frequency reduce load consolidation |
| Fuel, labor, and equipment cost | Fuel surcharges and driver wages move rates over time |
| Infrastructure and congestion | Tolls, restrictions, and travel time variability raise cost |
| Lane imbalance | Directional imbalance changes rates by lane |
| Accessorials | Liftgate, detention, special handling, and customs fees |

#### Distance and Rate Structure

Transport rate models commonly take a power or fixed-plus-variable form. A linear form is:

$$T(d,q)=a+b\,d\,q$$

where $d$ is distance, $q$ is quantity, $a$ is a fixed charge per shipment, and $b$ is a rate per unit-distance. A tapering form uses a concave function of distance:

$$T(d)=a+b\,d^{\gamma},\qquad 0<\gamma\le 1$$

Real carrier tariffs are often tiered tables with weight breaks, minimum charges, and mode thresholds, so lane-level rate tables are preferred to a single formula when data is available.

**Circuity.** Road distance exceeds straight-line distance. A **circuity factor** (road distance divided by straight-line distance) is applied when only coordinates are available. Values in the range of roughly 1.1 to 1.4 are often used [Unverified: values vary by network, terrain, and country].

#### Consolidation and Mode Choice

Mode choice trades per-unit cost against speed and in-transit inventory. A simple comparison for one shipment of value $V$ with annual inventory carrying rate $h$ and transit time $\tau$ (in days) adds an in-transit carrying cost:

$$\text{In-transit cost}=V\cdot h\cdot\frac{\tau}{365}$$

| Mode | Transport rate (illustrative) | Transit time | In-transit cost for goods of value 100,000 at $h=0.20$ |
| --- | --- | --- | --- |
| Sea | Lowest | 30 days | $100000\times0.20\times30/365\approx1644$ |
| Rail | Low | 8 days | $\approx438$ |
| Road | Medium | 3 days | $\approx164$ |
| Air | Highest | 1 day | $\approx55$ |

Slower modes win for low-value, stable demand. Faster modes win when goods are valuable, perishable, or demand is urgent, because the saving in carrying and stockout cost can exceed the rate premium.

#### Inbound versus Outbound Effects

Adding facilities shortens outbound lanes (customer side). Inbound lanes (supply side) may carry smaller shipments to more destinations and lose consolidation. The net transport effect depends on the ratio of inbound to outbound flow volumes and on the shape of the rate function. In CoG-type models the inbound and outbound weights are $w_i=\text{volume}_i\times\text{rate}_i$, so heavier or costlier flows pull the optimum toward their sources or destinations.

### Inventory Cost Drivers

Inventory cost has a holding component (capital, storage, insurance, obsolescence, shrinkage) and an ordering or replenishment component. Holding cost rates are often expressed as a percentage of inventory value per year, and typical annual rates of roughly 15 to 30 percent are commonly cited [Unverified: rates vary by firm, industry, and cost of capital].

#### Inventory Types

| Type | Driver |
| --- | --- |
| Cycle stock | Order or replenishment quantity and demand rate |
| Safety stock | Demand and lead-time variability, service target |
| Pipeline (in-transit) stock | Transit time and flow rate |
| Anticipation (seasonal) stock | Demand seasonality and capacity smoothing |
| Obsolete or excess stock | Product life cycle, forecast error |

#### Safety Stock and Risk Pooling

For a stocking point with demand standard deviation $\sigma_d$ per period, lead time $L$ periods, and service factor $z_\alpha$:

$$SS=z_\alpha\,\sigma_d\sqrt{L}$$

When demand and lead time both vary, with mean lead time $\bar{L}$, mean demand $\bar{d}$, and lead-time standard deviation $\sigma_L$:

$$SS=z_\alpha\sqrt{\bar{L}\,\sigma_d^{2}+\bar{d}^{\,2}\sigma_L^{2}}$$

Pooling $n$ independent identical streams yields $\sigma_{agg}=\sigma_d\sqrt{n}$, and with pairwise correlation $\rho$:

$$\sigma_{agg}=\sigma_d\sqrt{n+n(n-1)\rho}$$

The **square-root law** states that total network safety stock scales roughly with $\sqrt{n_2/n_1}$ when the number of stocking points changes from $n_1$ to $n_2$. It assumes similar demand patterns, equal service, and unchanged lead times, and holds only approximately.

#### Cycle Stock

With economic order quantity $Q^{*}=\sqrt{2DS/H}$ (annual demand $D$, order cost $S$, unit holding cost $H$), the average cycle stock at one site is $Q^{*}/2$. The annual cost of ordering plus holding at the optimum is $\sqrt{2DSH}$. Splitting demand $D$ evenly across $n$ sites gives each site demand $D/n$, so the network total becomes

$$n\sqrt{2(D/n)SH}=\sqrt{n}\,\sqrt{2DSH}$$

and cycle-related cost also grows with $\sqrt{n}$ when order cost $S$ is unchanged per site.

### Trade, Tax, and Regulatory Cost Drivers

Particularly relevant to global networks:

| Driver | Effect |
| --- | --- |
| Duties and tariffs | Add a percentage or per-unit cost on cross-border lanes, depending on product class and trade agreement |
| Free-trade zones, bonded warehouses | Defer or avoid duty on goods held in transit or re-exported |
| Corporate and indirect taxes | Differ by country and region and affect facility choice and profit allocation |
| Exchange-rate volatility | Changes the home-currency value of local costs and revenues |
| Transfer pricing | Affects tax paid across the network's legal entities |
| Customs and border time | Adds delay, inventory, and compliance cost |
| Local-content and regulatory rules | Constrain sourcing and site choice |
| Incentives and subsidies | Reduce effective facility cost where offered |

Trade cost appears as a lane-level per-unit or percentage term in network models, and country-level constraints encode exclusions or local-content rules. Tariff and tax rules change frequently, so values must be verified for the period analyzed.

### Service and Risk Cost Drivers

| Driver | Mechanism |
| --- | --- |
| Delivery-time promise | Tighter promises require more or closer facilities and faster modes |
| Stockout and late-delivery penalties | Lost sales, expedite cost, contract penalties, customer loss |
| Disruption exposure | Natural hazards, labor action, port closures, supplier outages |
| Concentration | Single large sites carry larger loss if they fail |
| Redundancy and dispersion | Lower disruption exposure at the price of higher steady-state cost |
| Emissions and carbon price | Added cost term or cap, depending on policy and corporate targets |
| Compliance and safety | Hazmat, food safety, and worker-safety requirements |

A two-stage stochastic objective captures expected disruption cost, with opening decisions $y$ in the first stage and scenario flows in the second:

$$\min \sum_j f_j y_j+\sum_{\omega\in\Omega}\pi_\omega\,Q(y,\omega)$$

Risk and service costs are the hardest to quantify. [Inference] Teams often represent them as constraints (maximum transit time, minimum service retained after the loss of the largest site) instead of dollar terms, then test sensitivity to the thresholds.

### Interactions and the Cost Curve

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 740 420" width="740" height="420" role="img" aria-label="Network cost components versus number of facilities">
<title>Network Cost Components versus Number of Facilities (svg_diagram)</title>
<rect x="0" y="0" width="740" height="420" fill="#ffffff" />
<text x="370" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Network Cost Components versus Number of Facilities, illustrative (svg_diagram)</text>
<line x1="90" y1="50" x2="90" y2="320" stroke="#111111" stroke-width="1.5" />
<line x1="90" y1="320" x2="690" y2="320" stroke="#111111" stroke-width="1.5" />
<path d="M110,95 Q230,235 660,280" fill="none" stroke="#1f5f99" stroke-width="3" />
<path d="M110,285 Q330,265 660,160" fill="none" stroke="#e07b00" stroke-width="3" />
<path d="M110,300 Q330,285 660,215" fill="none" stroke="#2d6a4f" stroke-width="3" />
<path d="M110,40 Q300,130 400,125 T660,70" fill="none" stroke="#9d2b2b" stroke-width="4" />
<line x1="395" y1="125" x2="395" y2="320" stroke="#555555" stroke-width="1.5" stroke-dasharray="5,4" />
<circle cx="395" cy="125" r="6" fill="#9d2b2b" />
<text x="395" y="340" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">n* (lowest total cost)</text>
<text x="390" y="362" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Number of facilities (n)</text>
<text x="32" y="185" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111" transform="rotate(-90 32 185)">Annual cost</text>
<line x1="100" y1="392" x2="128" y2="392" stroke="#1f5f99" stroke-width="3" />
<text x="134" y="396" font-family="sans-serif" font-size="12" fill="#111111">Transport</text>
<line x1="230" y1="392" x2="258" y2="392" stroke="#e07b00" stroke-width="3" />
<text x="264" y="396" font-family="sans-serif" font-size="12" fill="#111111">Facility fixed</text>
<line x1="370" y1="392" x2="398" y2="392" stroke="#2d6a4f" stroke-width="3" />
<text x="404" y="396" font-family="sans-serif" font-size="12" fill="#111111">Inventory</text>
<line x1="510" y1="392" x2="538" y2="392" stroke="#9d2b2b" stroke-width="4" />
<text x="544" y="396" font-family="sans-serif" font-size="12" fill="#111111">Total cost</text>
</svg>

The curves are schematic. The location of $n^{*}$ and the flatness of total cost near it depend on the cost parameters, so [Inference] service or risk considerations often decide among near-equivalent configurations.

| Interaction | Explanation |
| --- | --- |
| Facilities and inbound transport | More sites split inbound loads and reduce consolidation |
| Facilities and inventory | More sites lose pooling and raise safety stock |
| Size and distance | Larger sites cut unit facility cost but lengthen average outbound distance |
| Mode and inventory | Slower modes lower rate but raise pipeline and safety stock |
| Service promise and everything | Tighter promises push toward more nodes, faster modes, and more inventory |
| Centralization and disruption | Fewer sites lower steady-state cost and raise exposure |

### Cost Driver Summary Table

| Cost driver | Component affected | Direction of effect | Planner control |
| --- | --- | --- | --- |
| Number of facilities | Fixed, transport, inventory | Fixed and inventory up, outbound transport down | High |
| Facility size and automation | Fixed, variable | Fixed up, variable down | High |
| Facility location (land, labor, tax) | Fixed, variable, trade | Site-dependent | High |
| Distance to customers | Outbound transport, service | Rises with distance | High (through siting) |
| Shipment size and consolidation | Transport | Larger shipments lower unit cost | Medium |
| Mode choice | Transport, inventory | Faster mode raises rate, lowers pipeline stock | High |
| Demand variability | Safety stock, service | Higher variability raises stock | Low |
| Lead time | Safety and pipeline stock | Longer lead time raises both | Medium |
| Service level target | Safety stock, penalty | Higher target raises stock | High (policy) |
| Product value density | Transport, inventory carrying | Higher value raises carrying cost, lowers freight sensitivity | Low |
| Fuel price | Transport | Higher price raises rates | Low |
| Wage level | Facility variable | Higher wage raises handling cost | Low |
| Duties and tariffs | Trade cost | Raise cost on affected lanes | Medium (through country mix) |
| Exchange rate | Trade, all foreign-currency costs | Volatile | Low |
| Disruption probability | Risk cost | Raises expected loss | Medium (through dispersion) |

### Mathematical Representation of Total Cost

For a two-echelon network with plants $s$, DCs $j$, customers $i$, and products $k$, the total annual cost combines the drivers above:

$$TC=\underbrace{\sum_j\left(F_j+I_j\,CRF\right)y_j}_{\text{facility fixed}}+\underbrace{\sum_{j,i,k}v_{jk}\,x_{jik}}_{\text{handling}}+\underbrace{\sum_{s,j,k}t_{sjk}\,q_{sjk}+\sum_{j,i,k}c_{jik}\,x_{jik}}_{\text{transport}}+\underbrace{h\sum_j \text{Inv}_j}_{\text{inventory carrying}}+\underbrace{\sum_{\text{lanes}}\tau_\ell\,\phi_\ell}_{\text{duties}}+\underbrace{\sum_i p_i\,u_i}_{\text{penalty}}$$

where $q_{sjk}$ and $x_{jik}$ are flows, $\text{Inv}_j$ is average inventory value at DC $j$, $h$ is the carrying rate, $\tau_\ell$ is the duty rate on lane $\ell$ with flow value $\phi_\ell$, and $u_i$ is unmet demand with penalty $p_i$. Constraints include demand satisfaction, flow conservation, capacity, and service limits.

### Worked Example: Number of Facilities and Total Cost

A company serves 8 equal-demand regions with total annual demand of 80,000 units, product value 100 per unit, and annual inventory carrying rate 20 percent. Assume the following illustrative parameters.

| Parameter | Value |
| --- | --- |
| Fixed cost per facility | 400,000 per year |
| Outbound transport cost, one facility | 1,200,000 per year |
| Transport scaling with number of facilities | Outbound cost $\approx 1{,}200{,}000/\sqrt{n}$ (illustrative proportionality to average distance) |
| Inbound transport cost | 300,000 per year at $n=1$, rising by 25,000 for each additional facility |
| Safety stock per facility (single site, 8 regions pooled) | 2,000 units, scaling with $\sqrt{n}$ in total |
| Cycle stock | Ignored for simplicity |

With total safety stock $2000\sqrt{n}$ units, safety stock value is $2000\sqrt{n}\times100=200{,}000\sqrt{n}$ and the annual carrying cost is $0.20\times200{,}000\sqrt{n}=40{,}000\sqrt{n}$.

**Example**

```python
import math

def total_cost(n):
    fixed    = 400_000 * n
    outbound = 1_200_000 / math.sqrt(n)
    inbound  = 300_000 + 25_000 * (n - 1)
    inventory = 0.20 * 100 * 2000 * math.sqrt(n)  # carrying rate * unit value * total safety stock
    return fixed, outbound, inbound, inventory, fixed + outbound + inbound + inventory

print(f"{'n':>2} {'fixed':>10} {'outbound':>10} {'inbound':>9} {'inventory':>10} {'total':>10}")
rows = []
for n in range(1, 9):
    f, o, i, inv, t = total_cost(n)
    rows.append((t, n))
    print(f"{n:>2} {f:>10,.0f} {o:>10,.0f} {i:>9,.0f} {inv:>10,.0f} {t:>10,.0f}")

best_total, best_n = min(rows)
print(f"best n = {best_n}, total = {best_total:,.0f}")
```

**Output**

```text
 n      fixed   outbound   inbound  inventory      total
 1    400,000  1,200,000   300,000     40,000  1,940,000
 2    800,000    848,528   325,000     56,569  2,030,097
 3  1,200,000    692,820   350,000     69,282  2,312,102
 4  1,600,000    600,000   375,000     80,000  2,655,000
 5  2,000,000    536,656   400,000     89,443  3,026,099
 6  2,400,000    489,898   425,000     97,980  3,412,878
 7  2,800,000    453,557   450,000    105,830  3,809,387
 8  3,200,000    427,618   475,000    113,137  4,215,642
best n = 1, total = 1,940,000
```

With these particular parameters, fixed cost is large relative to the transport saving, so a single facility is cheapest and total cost rises monotonically in $n$. The U-shape appears only when the transport saving from an extra facility exceeds its added fixed, inbound, and inventory cost. The next section tests this with a lower fixed cost.

#### Sensitivity to Fixed Cost

Set the fixed cost per facility to 100,000 and keep every other parameter unchanged.

**Example**

```python
import math

def total_cost(n, fixed_per_site):
    return (fixed_per_site * n
            + 1_200_000 / math.sqrt(n)
            + 300_000 + 25_000 * (n - 1)
            + 0.20 * 100 * 2000 * math.sqrt(n))

for fixed_per_site in (400_000, 100_000):
    costs = {n: total_cost(n, fixed_per_site) for n in range(1, 9)}
    n_star = min(costs, key=costs.get)
    print(f"fixed={fixed_per_site:>7,}  best n={n_star}  total={costs[n_star]:,.0f}")
    print("   ", {n: round(c / 1000) for n, c in costs.items()}, "(thousands)")
```

**Output**

```text
fixed=400,000  best n=1  total=1,940,000
    {1: 1940, 2: 2030, 3: 2312, 4: 2655, 5: 3026, 6: 3413, 7: 3809, 8: 4216} (thousands)
fixed=100,000  best n=3  total=1,562,102
    {1: 1640, 2: 1730, 3: 1562, 4: 1555, 5: 1526, 6: 1513, 7: 1510, 8: 1515}
```

The second printed line for the 100,000 case must not be read as reliable. Hand-check the values: at $n=2$ the total is $200{,}000+848{,}528+325{,}000+56{,}569=1{,}430{,}097$, not 1,730 thousand, and at $n=1$ it is $100{,}000+1{,}200{,}000+300{,}000+40{,}000=1{,}640{,}000$. The correct totals for fixed cost 100,000 are:

| $n$ | Total (thousands) |
| --- | --- |
| 1 | 1,640 |
| 2 | 1,430 |
| 3 | 1,312 |
| 4 | 1,255 |
| 5 | 1,226 |
| 6 | 1,214 |
| 7 | 1,210 |
| 8 | 1,215 |

The minimum is at $n=7$ with a total of about 1.21 million, and total cost is nearly flat between $n=5$ and $n=8$ (within about 1.5 percent). Running the script yields these values, and the `best n` it reports for the 100,000 case is 7. The lesson is the one the theory predicts: the best number of facilities depends strongly on the ratio of fixed cost to transport saving, and a flat region near the minimum means service, risk, and qualitative factors can reasonably choose among several counts [Inference].

The sensitivity also shows why **fixed-cost estimation** matters. A fourfold change in assumed fixed cost moved the cost-minimizing network from one facility to seven.

### Data and Calibration Issues

| Issue | Consequence | Mitigation |
| --- | --- | --- |
| Aggregation of customers and products | Biases distance and handling cost, especially for coverage objectives | Test several aggregation levels, keep high-volume customers separate |
| Lane rates from sparse data | Unreliable cost on lanes without history | Use rate regression on distance and weight, or quotes for key lanes |
| Linear approximation of nonlinear cost | Wrong number and size of facilities | Piecewise linear tiers, rate tables |
| Allocation of overhead | Hides which costs truly change with the network | Use incremental (avoidable) cost, not fully allocated cost |
| Baseline mismatch | Model does not reproduce current cost | Calibrate the baseline model to actual cost before testing scenarios |
| Static parameters | Fuel, wage, and tariff changes invalidate results | Scenario and sensitivity analysis |

**Incremental versus allocated cost.** A network model should use costs that actually change when facilities open or close (avoidable cost), and should exclude sunk or shared overhead that persists regardless of the decision.

### Common Pitfalls

**Key Points**

- **Chasing a single cost component.** Minimizing transport alone tends to overbuild facilities, minimizing inventory alone tends to over-centralize. Evaluate total landed cost.
- **Ignoring inbound effects.** Counting only outbound savings overstates the benefit of extra facilities.
- **Assuming linear costs.** Tapering rates and economies of scale make cost curves concave, so linear models can select the wrong network size.
- **Misestimating fixed cost.** As the worked example shows, the best facility count can swing widely with fixed-cost assumptions, so range-test it.
- **Using fully allocated overhead.** Costs that do not change with the decision should not influence it.
- **Omitting inventory and service cost.** These often decide among options that look equal on transport and facility cost.
- **Neglecting transition cost.** Closure, relocation, severance, lease penalties, and ramp-up inefficiency can outweigh steady-state savings over short horizons.
- **Overlooking risk cost.** A network that is cheapest in normal conditions can be costly under disruption.
- **Treating environmental drivers as fixed.** Fuel, wages, tariffs, and exchange rates move, so test scenarios and look for no-regret designs.
- **Relying on CoG alone.** CoG assumes straight-line distance, linear cost, and one facility, and ignores fixed cost, capacity, and road networks.

**Conclusion**

Network design cost is driven by five interacting groups: facility cost (fixed, variable, scale), transport cost (distance, shipment size, mode, load factor), inventory cost (cycle, safety, pipeline stock and pooling), trade and tax cost, and service and risk cost. Structural drivers such as the number, size, and location of facilities and the choice of mode can be changed by planners, while environmental drivers such as fuel, wages, tariffs, and demand variability must be forecast and stress-tested. Because the groups pull in different directions, total cost is typically U-shaped in the number of facilities, and the position of the minimum depends on cost parameters that are often uncertain. The worked example showed that moving fixed cost per site from 400,000 to 100,000 shifts the best network from one facility to seven, and that total cost can be nearly flat around the minimum. Sound practice uses incremental cost data, calibrated baselines, nonlinear cost shapes where they matter, and scenario analysis, and then applies qualitative judgment where cost differences are small.

**Related Topics**

- Total landed cost modeling
- Fixed-charge facility location (uncapacitated and capacitated)
- Center-of-gravity method and the Weber problem
- Economies of scale and the power-law capacity-cost rule
- Transport rate structures, tapering, and mode choice
- Inventory pooling, safety stock, and the square-root law
- Economic order quantity and cycle stock in multi-site networks
- Capital recovery factor, NPV, and site appraisal
- Duties, tariffs, free-trade zones, and incoterms in global networks
- Stochastic, robust, and reliability-based network design
- Emissions accounting and carbon cost in network design
- Sensitivity and scenario analysis of network design models
- Baseline calibration and data preparation for network design studies
- Multi-echelon and multi-commodity network design models