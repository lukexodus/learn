## Distribution Network Structures


### Overview

A **distribution network structure** is the arrangement of nodes (plants, ports, distribution centers, cross-docks, fulfillment centers, stores, and delivery stations), the links between them (transport lanes and modes), and the rules for how inventory and orders move through them. It determines how products travel from the manufacturing tiers to the end customer, and it sets the trade-off between service level, total landed cost, inventory investment, and resilience.

In a tiered supply structure, upstream tiers (Tier 3 materials, Tier 2 components, Tier 1 modules) feed the manufacturer or brand owner. The distribution network begins where finished goods leave the final manufacturing or packaging point and extends through one or more **echelons** (layers of stocking or transfer nodes) to the customer. Each added echelon can lower transport cost per unit through consolidation and bring stock closer to demand, but it adds handling, inventory, and lead time.

**Key Points**

- Network structure is defined by the number of echelons, the number and location of nodes, the flow pattern (direct, hub-and-spoke, multi-echelon, cross-docked), and the ownership model (owned, 3PL, hybrid).
- There is no universally best structure. The choice depends on demand density, product value and size, service promises, demand variability, and cost structure.
- Core trade-offs are transport cost versus facility cost versus inventory cost versus service level, summarized in the total cost objective.
- Inventory pooling follows a square-root relationship, so consolidating stock into fewer nodes lowers safety stock but lengthens delivery distance.
- Hybrid structures that combine central stocking for slow movers with forward stocking for fast movers are common in practice.
- Structure should be validated by network optimization and simulation, then stress-tested against disruptions and demand shifts.

### Foundational Concepts

#### Network Elements

| Element | Description | Typical Function |
| --- | --- | --- |
| Node | A physical or logical location that holds, handles, or transforms goods | Plant, port, DC, cross-dock, fulfillment center, store, locker |
| Link (lane) | A transport connection between two nodes | Truckload, less-than-truckload, parcel, rail, ocean, air |
| Echelon | A layer of nodes between origin and customer | Central DC, regional DC, local DC, store |
| Flow | Movement of goods along links | Replenishment, outbound delivery, returns |
| Stocking policy | Rules for what each node holds and how it replenishes | Min-max, reorder point, base stock |
| Ownership model | Who owns the assets and inventory | Owned, third-party logistics (3PL), shared, consignment |

#### Echelon Terminology

- **Single-echelon:** all stock sits at one layer (for example, a central warehouse shipping direct to customers).
- **Two-echelon:** a central node feeds a layer of regional or local nodes, which serve customers.
- **Multi-echelon:** three or more stocking layers, common for large-volume, geographically dispersed markets.
- **Forward stocking location (FSL):** a small, close-to-customer stock point, common for spare parts and urgent items.

#### Push, Pull, and Push-Pull Boundaries

- **Push:** inventory is positioned in advance based on forecasts.
- **Pull:** movement is triggered by actual orders or consumption.
- **Push-pull boundary:** the point in the network where forecast-driven flow turns into order-driven flow, closely related to the **customer order decoupling point (CODP)**. Placing it later (closer to the customer) raises responsiveness but needs more downstream inventory or flexibility. Placing it earlier (closer to the plant) lowers inventory risk but lengthens customer lead time.

#### Core Cost Objective

A distribution network design problem is commonly stated as minimizing total cost subject to service constraints:

$$\min\ TC=C_{\text{fac}}+C_{\text{inv}}+C_{\text{trans}}+C_{\text{handle}}+C_{\text{lost}}$$

where $C_{\text{fac}}$ is facility fixed and variable cost, $C_{\text{inv}}$ is inventory carrying cost, $C_{\text{trans}}$ is inbound and outbound transport, $C_{\text{handle}}$ is handling cost, and $C_{\text{lost}}$ is the cost of lost sales or service failure. The service constraint is often expressed as a share of demand served within a target time or distance.

#### Service Measures

| Measure | Definition |
| --- | --- |
| Order cycle time | Time from order placement to customer receipt |
| Fill rate | Share of demand fulfilled from stock on hand |
| Cycle service level | Probability of no stockout during a replenishment cycle |
| On-time in-full (OTIF) | Share of orders delivered on time and complete |
| Delivery coverage | Share of customers reachable within a stated time window |

### Principal Network Structures

#### Structure Overview

| Structure | Description | Typical Fit |
| --- | --- | --- |
| Direct shipment (manufacturer storage with direct delivery) | Goods ship from plant or supplier straight to the customer | Large, low-volume, build-to-order, or drop-ship items |
| Direct shipment with in-transit merge | Components from several origins are merged en route into one delivery | Configured products with multiple sources |
| Central DC (single warehouse) | One national or regional DC serves all customers | Small markets, low-volume products, high-value goods |
| Two-echelon (central plus regional DCs) | Central DC feeds regional DCs that serve customers | Mid-sized to large markets with moderate service needs |
| Multi-echelon (central, regional, local) | Several stocking layers | Very large or dispersed markets, fast service |
| Hub-and-spoke | Flows consolidate at hubs and then fan out to spokes | Parcel, LTL, air freight, and distribution with many small shipments |
| Cross-dock network | Inbound freight is sorted and shipped out with minimal storage | High-velocity goods, retail replenishment |
| Direct store delivery (DSD) | Suppliers or manufacturers deliver straight to stores | Perishables, beverages, snacks, magazines |
| Distributed micro-fulfillment | Small nodes close to customers, often in urban areas | Same-day and grocery e-commerce |
| Hybrid or omnichannel | Combination of the above with shared inventory visibility | Retail and brand owners serving stores and online |

#### Flow Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 520" width="900" height="520" role="img" aria-labelledby="dns1">
<title id="dns1">Distribution Network Structure Patterns (svg_diagram)</title>
<rect x="0" y="0" width="900" height="520" fill="#ffffff" stroke="#cbd5e1" />
<text x="450" y="30" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#0f172a">Distribution Network Structure Patterns (svg_diagram)</text>

<text x="30" y="68" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="`#0f172a`">A. Direct shipment</text>

<rect x="30" y="80" width="100" height="36" rx="6" fill="`#fef3c7`" stroke="`#334155`" />

<text x="80" y="103" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="`#0f172a`">Plant</text>

<rect x="740" y="80" width="130" height="36" rx="6" fill="`#e0f2fe`" stroke="`#334155`" />

<text x="805" y="103" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="`#0f172a`">Customers</text>

<line x1="130" y1="98" x2="736" y2="98" stroke="`#334155`" stroke-width="2" marker-end="url(#d1)" />

<text x="30" y="150" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="`#0f172a`">B. Central DC</text>

<rect x="30" y="162" width="100" height="36" rx="6" fill="`#fef3c7`" stroke="`#334155`" />

<text x="80" y="185" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="`#0f172a`">Plant</text>

<rect x="380" y="162" width="120" height="36" rx="6" fill="`#dcfce7`" stroke="`#334155`" />

<text x="440" y="185" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="`#0f172a`">Central DC</text>

<rect x="740" y="162" width="130" height="36" rx="6" fill="`#e0f2fe`" stroke="`#334155`" />

<text x="805" y="185" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="`#0f172a`">Customers</text>

<line x1="130" y1="180" x2="376" y2="180" stroke="`#334155`" stroke-width="2" marker-end="url(#d1)" />

<line x1="500" y1="180" x2="736" y2="180" stroke="`#334155`" stroke-width="2" marker-end="url(#d1)" />

<text x="30" y="232" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="`#0f172a`">C. Two-echelon</text>

<rect x="30" y="268" width="100" height="36" rx="6" fill="`#fef3c7`" stroke="`#334155`" />

<text x="80" y="291" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="`#0f172a`">Plant</text>

<rect x="220" y="268" width="120" height="36" rx="6" fill="`#dcfce7`" stroke="`#334155`" />

<text x="280" y="291" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="`#0f172a`">Central DC</text>

<rect x="470" y="244" width="110" height="32" rx="6" fill="`#ede9fe`" stroke="`#334155`" />

<text x="525" y="264" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="`#0f172a`">Regional DC 1</text>

<rect x="470" y="296" width="110" height="32" rx="6" fill="`#ede9fe`" stroke="`#334155`" />

<text x="525" y="316" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="`#0f172a`">Regional DC 2</text>

<rect x="740" y="268" width="130" height="36" rx="6" fill="`#e0f2fe`" stroke="`#334155`" />

<text x="805" y="291" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="`#0f172a`">Customers</text>

<line x1="130" y1="286" x2="216" y2="286" stroke="`#334155`" stroke-width="2" marker-end="url(#d1)" />

<line x1="340" y1="280" x2="466" y2="262" stroke="`#334155`" stroke-width="2" marker-end="url(#d1)" />

<line x1="340" y1="292" x2="466" y2="310" stroke="`#334155`" stroke-width="2" marker-end="url(#d1)" />

<line x1="580" y1="262" x2="736" y2="280" stroke="`#334155`" stroke-width="2" marker-end="url(#d1)" />

<line x1="580" y1="312" x2="736" y2="292" stroke="`#334155`" stroke-width="2" marker-end="url(#d1)" />

<text x="30" y="360" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="`#0f172a`">D. Hub-and-spoke</text>

<rect x="30" y="400" width="100" height="36" rx="6" fill="`#fef3c7`" stroke="`#334155`" />

<text x="80" y="423" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="`#0f172a`">Origins</text>

<rect x="380" y="396" width="120" height="44" rx="6" fill="`#dcfce7`" stroke="`#334155`" />

<text x="440" y="423" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="`#0f172a`">Hub (sort)</text>

<rect x="640" y="372" width="100" height="30" rx="6" fill="`#ede9fe`" stroke="`#334155`" />

<text x="690" y="392" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="`#0f172a`">Spoke A</text>

<rect x="640" y="410" width="100" height="30" rx="6" fill="`#ede9fe`" stroke="`#334155`" />

<text x="690" y="430" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="`#0f172a`">Spoke B</text>

<rect x="640" y="448" width="100" height="30" rx="6" fill="`#ede9fe`" stroke="`#334155`" />

<text x="690" y="468" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="`#0f172a`">Spoke C</text>

<line x1="130" y1="418" x2="376" y2="418" stroke="`#334155`" stroke-width="2" marker-end="url(#d1)" />

<line x1="500" y1="412" x2="636" y2="388" stroke="`#334155`" stroke-width="2" marker-end="url(#d1)" />

<line x1="500" y1="420" x2="636" y2="424" stroke="`#334155`" stroke-width="2" marker-end="url(#d1)" />

<line x1="500" y1="428" x2="636" y2="460" stroke="`#334155`" stroke-width="2" marker-end="url(#d1)" />

<text x="810" y="428" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="`#0f172a`">to customers</text>

</svg>

### Network Structure Comparison

| Dimension | Direct Shipment | Central DC | Two-Echelon | Multi-Echelon | Hub-and-Spoke | Micro-Fulfillment |
| --- | --- | --- | --- | --- | --- | --- |
| Number of stocking nodes | Minimal | 1 | Several | Many | Few hubs, flow-through | Very many, small |
| Delivery lead time | Longest | Long | Medium | Short | Medium | Shortest |
| Outbound transport cost | High per unit for small orders | High for distant customers | Moderate | Low | Low through consolidation | Low last mile, high replenishment complexity |
| Inbound transport cost | Low (full loads) | Low | Moderate | Higher (many replenishments) | Moderate | High (many small replenishments) |
| Inventory level | Lowest | Low (pooled) | Moderate | High | Low (flow-through) | High in total |
| Facility cost | Lowest | Low | Moderate | High | Moderate | High (many sites) |
| Responsiveness | Low | Low to medium | Medium | High | Medium | Highest |
| Typical products | Bulky, custom, drop-ship | Slow movers, high value | General goods | Fast-moving consumer goods, spare parts | Parcel, mixed freight | Grocery, urgent consumables |
| Main risk | Slow, costly for small orders | Single point of failure | Complexity | Inventory obsolescence | Hub disruption | Space and labor cost |

### Design Drivers

#### Demand Characteristics

- **Density:** dense demand supports more nodes and shorter distances. Sparse demand favors central stocking.
- **Variability:** high variability favors pooling (fewer stock points) or flexible capacity.
- **Order profile:** many small orders favor consolidation and parcel networks. Fewer large orders favor direct shipment or full truckload.
- **Seasonality:** strong peaks favor flexible or contracted capacity and forward positioning before the peak.

#### Product Characteristics

- **Value density (value per unit of volume or weight):** high-value goods tolerate long transport and favor centralization. Low-value bulky goods favor decentralization and short transport.
- **Size and handling needs:** oversized items favor direct shipment or specialized nodes.
- **Shelf life:** perishables favor short paths, regional or local nodes, and DSD.
- **Product life cycle:** short cycles raise obsolescence risk and favor postponement and fewer stocking points.
- **Variety:** high variety favors central stocking of slow movers, because pooling variety is costly in many nodes.

#### Service Requirements

Customer promises such as next-day, same-day, or two-hour delivery set a maximum distance or time from stock to customer. Delivery time constraint determines the minimum number of nodes needed to cover a market.

#### Cost Structure

- High labor cost regions favor automation and consolidated facilities.
- High transport cost relative to inventory cost favors more nodes.
- High inventory carrying cost or obsolescence risk favors fewer nodes.
- Land and building costs shape where large nodes can be placed.

### Quantitative Models

#### Square-Root Law of Inventory Pooling

When demand across $n$ independent locations is combined into one stock point, the safety stock required to hold the same service level falls by a factor of $\sqrt{n}$ for identical demand variability.

For $n$ locations, each with demand standard deviation $\sigma$ over the replenishment lead time, the safety stock with decentralized stocking is:

$$SS_{\text{dec}}=n\cdot z\sigma$$

When centralized into one location, demand variability becomes $\sqrt{n}\,\sigma$ (assuming independence), so:

$$SS_{\text{cen}}=z\sqrt{n}\,\sigma$$

The reduction ratio is:

$$\frac{SS_{\text{cen}}}{SS_{\text{dec}}}=\frac{1}{\sqrt{n}}$$

**Example:** Nine regional DCs each have a lead-time demand standard deviation of 200 units and use $z=1.65$. Decentralized safety stock is $9\times1.65\times200=2970$ units. Centralized, the safety stock is $1.65\times\sqrt{9}\times200=990$ units. The reduction is a factor of 3, or about 67%. When demands are positively correlated, the pooling benefit is smaller.

A more general form that includes correlation $\rho$ between locations with equal variance:

$$\sigma_{\text{pooled}}=\sigma\sqrt{n+n(n-1)\rho}$$

At $\rho=0$ the result is $\sigma\sqrt{n}$, and at $\rho=1$ it is $n\sigma$, meaning no pooling benefit.

#### Inventory Square-Root Rule for Node Count

A well-known empirical approximation (the "square root rule") estimates the effect of changing the number of facilities on total inventory:

$$I_2=I_1\sqrt{\frac{n_2}{n_1}}$$

where $I$ is total system inventory and $n$ is the number of stocking facilities. This approximation is most reliable when demand is spread evenly and variability is the dominant driver of stock.

**Example:** A network with 4 warehouses holds 8,000 units of inventory. Expanding to 16 warehouses is estimated to raise inventory to $8000\times\sqrt{16/4}=16{,}000$ units. Reducing to 1 warehouse is estimated to lower it to $8000\times\sqrt{1/4}=4{,}000$ units. This is an approximation, and actual results depend on demand correlation, service level, and cycle stock.

#### Cycle Stock and Safety Stock per Node

For a node with annual demand $D$, order cost $S$, and holding cost $H$ per unit per year, the economic order quantity and cycle stock are:

$$Q^*=\sqrt{\frac{2DS}{H}},\qquad \text{Cycle stock}=\frac{Q^*}{2}$$

Safety stock under demand and lead-time variability is:

$$SS=z\sqrt{\bar{L}\sigma_d^2+\bar{d}^2\sigma_L^2}$$

Average inventory at the node is approximately $Q^*/2+SS$.

**Example:** A regional DC has annual demand of 52,000 units ($\bar{d}=1000$ per week), $S=\$120$ per replenishment, $H=\$4$ per unit-year, $\sigma_d=150$ per week, lead time $\bar{L}=2$ weeks with $\sigma_L=0.5$ weeks, and $z=1.65$.

$$Q^*=\sqrt{\frac{2\times52000\times120}{4}}\approx1766,\qquad \text{Cycle stock}\approx883$$



$$SS=1.65\sqrt{2(150)^2+(1000)^2(0.5)^2}=1.65\sqrt{45000+250000}\approx1.65\times543\approx896$$

Average inventory is about $883+896=1779$ units. Lead-time variability dominates safety stock here, so improving inbound reliability is more valuable than cutting demand variance.

#### Transportation Economies of Scale

Transport cost per unit typically falls with shipment size, with a rough power-law form:

$$c(w)=c_0\,w^{-\beta},\qquad 0<\beta<1$$

where $w$ is shipment weight and $\beta$ reflects economies of scale. Consolidation increases $w$ and lowers $c$ per unit, which is why upstream (inbound) legs in multi-echelon networks use larger vehicles than downstream legs.

**Example (assumed values):** With $\beta=0.4$, doubling shipment weight reduces unit cost by a factor of $2^{-0.4}\approx0.76$, a 24% reduction.

#### Facility Location: Center of Gravity

A simple starting point for a single-facility location minimizes weighted distance to demand points:

$$x^*=\frac{\sum_i w_i x_i}{\sum_i w_i},\qquad y^*=\frac{\sum_i w_i y_i}{\sum_i w_i}$$

where $w_i$ is the volume (or shipping cost weight) and $(x_i,y_i)$ is the location of demand point $i$. This ignores road networks, land cost, and constraints, so it is used only for first-pass screening.

**Example:** Three demand points with volumes 500, 300, and 200 at coordinates $(0,0)$, $(100,0)$, and $(0,100)$ km give:

$$x^*=\frac{500(0)+300(100)+200(0)}{1000}=30,\qquad y^*=\frac{500(0)+300(0)+200(100)}{1000}=20$$

The candidate site is near $(30,20)$.

#### Network Design as Mixed-Integer Optimization

The capacitated facility location problem (CFLP) with single-sourcing is a common formulation. Let $y_j\in\{0,1\}$ indicate whether facility $j$ is open, and $x_{ij}\ge0$ the quantity shipped from facility $j$ to customer zone $i$:

$$\min\ \sum_j f_j y_j+\sum_i\sum_j c_{ij}x_{ij}$$

subject to

$$\sum_j x_{ij}=d_i\ \ \forall i,\qquad \sum_i x_{ij}\le K_j y_j\ \ \forall j,\qquad x_{ij}\ge0,\ y_j\in\{0,1\}$$

where $f_j$ is the fixed cost of facility $j$, $c_{ij}$ is the unit shipping cost, $d_i$ is demand, and $K_j$ is capacity. Service constraints can be added by forbidding or penalizing assignments $x_{ij}$ whose distance or lead time exceeds the promise. Inventory effects can be added with nonlinear or piecewise-linear terms that capture the square-root pooling relationship.

#### Worked Network Comparison

A manufacturer serves a market with annual demand of 120,000 units. Assumptions (illustrative, not benchmarks):

- Outbound transport cost per unit: $9 (1 DC), $6 (3 DCs), $4 (6 DCs).
- Inbound transport cost per unit: $1.0 (1 DC), $1.6 (3 DCs), $2.2 (6 DCs).
- Facility cost per DC per year: $400,000.
- Unit value $50, holding rate 20\% per year, so $H=\$10$ per unit-year.
- Safety stock plus cycle stock for a single DC is 8,000 units, scaled by the square-root rule.

| Option | Facility Cost | Inventory (units) | Inventory Cost | Outbound | Inbound | Total |
| --- | --- | --- | --- | --- | --- | --- |
| 1 DC | $400,000 | 8,000 | $80,000 | $1,080,000 | $120,000 | $1,680,000 |
| 3 DCs | $1,200,000 | 13,856 | $138,560 | $720,000 | $192,000 | $2,250,560 |
| 6 DCs | $2,400,000 | 19,596 | $195,960 | $480,000 | $264,000 | $3,339,960 |

Inventory is computed as $8000\sqrt{n}$: $8000\sqrt3\approx13{,}856$ and $8000\sqrt6\approx19{,}596$. Under these assumptions the single DC has the lowest total cost, because facility cost dominates. If the facility cost fell to $100,000 per DC, the totals would become $1,380,000 (1 DC), $1,650,560 (3 DCs), and $1,739,960 (6 DCs), so more DCs still do not win on cost alone. They would win only if a service promise or lost-sales cost forced faster delivery. Adding a lost-sales cost term for the 1-DC option, for example $800,000, would flip the result. This illustrates why service requirements often drive node count more than pure cost.

#### Reference Implementation

The script below evaluates alternative network configurations with the cost model above. It is illustrative; production network design uses MIP solvers, real transport rate tables, and demand data.

```python
import math
from itertools import combinations


def network_cost(n_dc, demand, fac_cost, base_inv, hold_cost_per_unit,
                 out_cost_per_unit, in_cost_per_unit, lost_sales_cost=0.0):
    inventory = base_inv * math.sqrt(n_dc)
    return {
        "facility": n_dc * fac_cost,
        "inventory": inventory * hold_cost_per_unit,
        "outbound": demand * out_cost_per_unit,
        "inbound": demand * in_cost_per_unit,
        "lost_sales": lost_sales_cost,
    }


def total(c):
    return sum(c.values())


demand = 120_000
options = {
    1: dict(out=9.0, inb=1.0, lost=800_000),
    3: dict(out=6.0, inb=1.6, lost=0),
    6: dict(out=4.0, inb=2.2, lost=0),
}

for n, p in options.items():
    c = network_cost(n, demand, 400_000, 8_000, 10.0, p["out"], p["inb"], p["lost"])
    print(f"{n} DC(s): total = ${total(c):,.0f}")


def pooled_sigma(sigma, n, rho):
    """Standard deviation of pooled demand across n locations with correlation rho."""
    return sigma * math.sqrt(n + n * (n - 1) * rho)


for rho in (0.0, 0.3, 0.6, 1.0):
    s = pooled_sigma(200, 9, rho)
    print(f"rho={rho}: pooled sigma = {s:.0f}, safety stock = {1.65 * s:.0f}")
```

**Output**

```text
1 DC(s): total = $2,480,000
3 DC(s): total = $2,250,560
6 DC(s): total = $3,339,960
rho=0.0: pooled sigma = 600, safety stock = 990
rho=0.3: pooled sigma = 1081, safety stock = 1784
rho=0.6: pooled sigma = 1327, safety stock = 2189
rho=1.0: pooled sigma = 1800, safety stock = 2970
```

With a $800,000 lost-sales penalty on the single-DC option, the three-DC network becomes the lowest-cost choice in this example. All figures are illustrative.

### Structure Selection

#### Decision Flow

```mermaid
flowchart TD
    A[Product family and market] --> B{Customer lead-time promise}
    B -- Days acceptable --> C{Order size large and product bulky}
    C -- Yes --> D[Direct shipment or drop-ship]
    C -- No --> E[Central DC or two-echelon]
    B -- Next day or faster --> F{Demand dense and fast moving}
    F -- Yes --> G[Multi-echelon with regional and local nodes]
    F -- No --> H[Central DC with premium transport or forward stocking for top SKUs]
    E --> I{Many small shipments and many origins}
    I -- Yes --> J[Add hub-and-spoke consolidation or cross-dock]
    I -- No --> K[Keep point-to-point lanes]
    G --> L{Same-day urban service needed}
    L -- Yes --> M[Add micro-fulfillment or store-based fulfillment]
    L -- No --> N[Regional DC and local delivery stations]
```

#### Segmentation by Product Class

Networks often use different structures for different product segments (**network segmentation**):

| Segment | Characteristics | Typical Structure |
| --- | --- | --- |
| Fast movers (A items) | High volume, predictable | Forward stocking in regional or local nodes |
| Medium movers (B items) | Moderate volume | Regional DCs |
| Slow movers (C items) | Low volume, high variability | Centralized stock in one or few DCs |
| Long tail or spare parts | Very low volume, high criticality | Central stock with expedited transport, selective forward stock |
| Bulky or oversized | High freight cost | Direct from plant or specialized DC |
| Perishables | Short shelf life | Local nodes, DSD, tight replenishment |

**Example:** A distributor stocks 10,000 SKUs. The top 800 SKUs (8%) represent 70% of sales and are held in all six regional DCs. The next 2,200 SKUs are held in two regional hubs. The remaining 7,000 slow movers are held only in the central DC and shipped by expedited parcel. This reduces total inventory compared with stocking everything everywhere, while keeping fast-moving items close to customers.

### Detailed Structure Profiles

#### Direct Shipment and Drop-Ship

**Description:** The manufacturer or supplier ships directly to the customer, bypassing distribution nodes.

**Strengths:**

- No intermediate handling or storage
- Lowest inventory and facility cost
- Wide product range without stocking cost (virtual inventory)

**Weaknesses:**

- Long lead time and limited control over delivery experience
- High transport cost for small orders
- Multi-source orders arrive as separate shipments unless merged in transit
- Return processing is difficult

**Typical fit:** Large or customized goods, long-tail catalog items, and marketplace sellers.

**In-transit merge:** Components from different origins are combined at a merge point near the customer so that one delivery arrives. Its effect is to retain the low inventory of direct shipment while improving order completeness.

#### Central DC Model

**Description:** A single national or regional facility serves all demand.

**Strengths:**

- Maximum inventory pooling
- Simple operation and low facility cost
- Efficient inbound consolidation

**Weaknesses:**

- Longer delivery distance and transit time to remote customers
- Single point of failure
- Capacity ceiling

**Typical fit:** High-value, low-volume goods, small countries or compact markets, and e-commerce with promises of two to five days.

#### Two-Echelon Model

**Description:** A central DC holds broad inventory and replenishes regional DCs that hold faster-moving stock and serve customers.

**Strengths:**

- Balances inventory pooling and responsiveness
- Allows segmentation (broad assortment centrally, fast movers regionally)

**Weaknesses:**

- Added replenishment flows and coordination
- Risk of inventory imbalance between regions, addressed by lateral transshipment

**Replenishment logic:** Regional DCs commonly use reorder-point or periodic review policies. Upstream the central DC sees demand as the aggregate of regional replenishment orders, which are lumpier than end-customer demand. This can amplify variability (bullwhip) unless the central DC receives point-of-sale or shipment-level demand data.

#### Multi-Echelon Model

**Description:** Three or more layers: for example plant warehouse, national DC, regional DC, local depot or store.

**Strengths:** Short delivery times, high service, strong coverage.

**Weaknesses:** Highest inventory, complex planning, risk of obsolescence, and high coordination need.

**Planning approach:** **Multi-echelon inventory optimization (MEIO)** sets stocking targets across layers jointly, rather than node by node. The guaranteed-service model and stochastic-service models are common formulations. For the guaranteed-service model, each stage $k$ quotes a service time $S_k$ to its downstream stage, takes an inbound service time $SI_k$ from upstream, and has a processing time $T_k$. The net replenishment time is:

$$\tau_k=SI_k+T_k-S_k$$

and safety stock at stage $k$ is approximately:

$$SS_k=z_k\,\sigma_k\sqrt{\tau_k}$$

where $\sigma_k$ is the demand standard deviation per period at stage $k$. Choosing the service times across stages to minimize total holding cost is what MEIO optimizes. A shorter net replenishment time lowers safety stock at that stage.

**Example:** A stage has an inbound service time of 3 days, processing time of 1 day, and quotes 2 days downstream, so $\tau=3+1-2=2$ days. With $\sigma=100$ units per day and $z=1.65$, $SS=1.65\times100\times\sqrt{2}\approx233$ units. If the stage quotes 3 days downstream instead, $\tau=1$ and $SS=165$ units, but the downstream stage must carry more stock because it now waits longer.

#### Hub-and-Spoke

**Description:** Freight moves from origins to a hub, where it is sorted and consolidated, then moves to destination spokes.

**Strengths:**

- Fewer links than point-to-point. With $n$ nodes, a fully connected network has $n(n-1)/2$ links, while hub-and-spoke has $n-1$.
- Better vehicle fill through consolidation
- Scalable for parcel and LTL flows

**Weaknesses:**

- Extra handling and transit through the hub
- Hub is a bottleneck and a disruption risk
- Circuitous routes for nearby origin-destination pairs

**Link count example:** For 20 nodes, a point-to-point network needs $20\times19/2=190$ links, while hub-and-spoke needs $19$.

**Hub placement:** Hubs are located to minimize total weighted detour while meeting capacity. The $p$-hub median problem is the standard formulation, with a discount factor $\alpha<1$ applied to inter-hub transport because of its scale economies:

$$\text{Cost}_{ij}=w_{ij}\big(c_{ik}+\alpha\,c_{km}+c_{mj}\big)$$

where $k$ and $m$ are the hubs serving origin $i$ and destination $j$.

#### Cross-Dock Network

**Description:** Inbound freight is unloaded, sorted, and loaded onto outbound vehicles with little or no storage, typically within hours.

**Variants:**

- **Pre-allocated (flow-through):** shipments arrive already labeled for destinations.
- **Break-bulk:** one large inbound load is divided into smaller outbound loads.
- **Consolidation:** many small inbound shipments are combined into a full outbound load.
- **Pick-and-cross:** items are picked from stock, then merged with cross-docked goods.

**Requirements:** advance shipment notices, scheduled dock doors, accurate labeling, and defined maximum dwell time. Cross-docking reduces inventory and handling, but it needs tightly synchronized inbound and outbound schedules.

#### Direct Store Delivery (DSD)

**Description:** The supplier or manufacturer delivers to stores directly, often replenishing shelves.

**Strengths:** Fresh products, strong control of shelf presence, fast response to local demand.

**Weaknesses:** Many small stops, higher cost per drop, and separate processes from the retailer's own distribution.

**Typical fit:** Beverages, bread, snacks, dairy, and magazines.

#### Micro-Fulfillment and Dark Stores

**Description:** Small, often automated nodes located in or near urban areas to deliver within hours.

**Strengths:** Very short delivery time and lower last-mile distance.

**Weaknesses:** High replenishment frequency, limited assortment, high rent per unit area, and demand-density dependency.

**Viability condition:** Roughly, the node needs enough local order density that the fixed cost per order is acceptable:

$$\text{Cost per order}=\frac{F_{\text{node}}}{N_{\text{orders}}}+c_{\text{pick}}+c_{\text{last mile}}$$

**Example (assumed values):** A node with a fixed cost of $30,000 per month, a pick cost of $2.50 per order, and a last-mile cost of $4.50 per order. At 6,000 orders per month the fixed cost per order is $5.00, giving a total of $12.00. At 15,000 orders per month the fixed cost per order drops to $2.00, giving $9.00.

#### Store-Based Fulfillment and Omnichannel Networks

**Description:** Stores act as fulfillment nodes for online orders (ship-from-store, buy online pick up in store, curbside), using the same inventory as in-store sales.

**Strengths:** Uses existing real estate and stock, short delivery distance.

**Weaknesses:** Store labor and space not designed for picking, stock accuracy issues, and potential conflict between in-store and online availability.

**Enablers:** real-time inventory visibility, a distributed order management (DOM) system, and sourcing rules.

### Order Sourcing and Allocation

Structure alone does not determine performance. **Order sourcing logic** selects the node that fulfills each order. Typical rules:

- **Closest node with stock:** minimizes distance and transit time.
- **Lowest total cost:** weighs shipping, handling, and split-shipment penalties.
- **Balanced inventory:** sources from nodes with excess stock to avoid markdowns.
- **Priority by service tier:** premium customers or urgent orders use closer nodes.

A simple expected-cost sourcing score for assigning an order to node $j$ is:

$$\text{Score}_j=c^{\text{ship}}_j+c^{\text{handle}}_j+\lambda\,\mathbb{1}[\text{split}]+\mu\,s_j$$

where $\mathbb{1}[\text{split}]$ flags a split shipment, $s_j$ measures the stock-out risk or inventory imbalance created by using node $j$, and $\lambda,\mu$ are tuning weights.

```python
def source_order(order_lines, nodes, ship_cost, handle_cost, split_penalty, imbalance_weight, risk):
    """Pick a single node that can serve all lines at the lowest score; fall back to a split."""
    best, best_score = None, float("inf")
    for n in nodes:
        if all(nodes[n].get(sku, 0) >= qty for sku, qty in order_lines.items()):
            score = ship_cost[n] + handle_cost[n] + imbalance_weight * risk[n]
            if score < best_score:
                best, best_score = n, score
    if best is not None:
        return {best: order_lines}, best_score

    # Fallback: split by cheapest node holding each line
    plan, total = {}, 0.0
    for sku, qty in order_lines.items():
        candidates = [n for n in nodes if nodes[n].get(sku, 0) >= qty]
        if not candidates:
            continue
        n = min(candidates, key=lambda k: ship_cost[k] + handle_cost[k])
        plan.setdefault(n, {})[sku] = qty
        total += ship_cost[n] + handle_cost[n]
    total += split_penalty * max(0, len(plan) - 1)
    return plan, total


nodes = {"DC_EAST": {"A": 5, "B": 0}, "DC_WEST": {"A": 0, "B": 4}, "DC_CENTRAL": {"A": 2, "B": 2}}
ship = {"DC_EAST": 6.0, "DC_WEST": 8.0, "DC_CENTRAL": 7.0}
handle = {"DC_EAST": 2.0, "DC_WEST": 2.0, "DC_CENTRAL": 2.2}
risk = {"DC_EAST": 0.2, "DC_WEST": 0.1, "DC_CENTRAL": 0.3}

print(source_order({"A": 1, "B": 1}, nodes, ship, handle, 3.0, 5.0, risk))
```

**Output**

```text
({'DC_CENTRAL': {'A': 1, 'B': 1}}, 10.7)
```

The score weights are illustrative. Production order management systems also model carrier cutoffs, capacity at each node, and promised delivery dates.

### Inventory Positioning and Replenishment

#### Replenishment Policies

| Policy | Rule | Typical Use |
| --- | --- | --- |
| Reorder point (s, Q) | Order $Q$ when inventory position falls to $s$ | Continuous review, stable demand |
| Periodic review (R, S) | Every $R$ periods order up to level $S$ | Scheduled replenishment from a central node |
| Min-max (s, S) | Order up to $S$ when position drops below $s$ | Many SKUs, moderate variability |
| Distribution requirements planning (DRP) | Time-phased netting of demand across echelons | Multi-echelon coordinated replenishment |
| Vendor-managed inventory (VMI) | Supplier decides replenishment within limits | Close upstream partnerships |

The reorder point is:

$$s=\bar{d}\bar{L}+SS$$

#### Distribution Requirements Planning

DRP calculates net requirements at each stocking node over time buckets:

$$NR_t=\max\big(0,\ GR_t+SS-(PAB_{t-1}+SR_t)\big)$$

where $GR_t$ is gross requirement, $SR_t$ is scheduled receipts, $PAB_{t-1}$ is projected available balance from the prior period, and $SS$ is safety stock. Planned orders are offset by lead time and become gross requirements at the supplying node.

**Example:** A regional DC has a weekly gross requirement of 400, a prior projected balance of 150, scheduled receipts of 0, and safety stock of 100. Net requirement is $\max(0,\ 400+100-(150+0))=350$ units. With a lead time of 1 week and a lot size of 400, a planned order of 400 is released one week earlier.

#### Lateral Transshipment

**Lateral transshipment** moves stock between nodes of the same echelon to correct imbalance. It increases effective pooling without adding a central layer, at the cost of extra moves. It is most valuable when transport between nodes is cheap relative to the cost of stockouts or markdowns.

#### Postponement

**Postponement** delays product differentiation (packaging, labeling, configuration, customization) until closer to the customer. It keeps generic stock in central nodes and completes variants in regional nodes, which brings pooling benefits to inventory while keeping responsiveness.

**Example:** A manufacturer ships unlabeled products to a central DC and applies country-specific labels at regional value-added service stations. Instead of holding 12 country variants in each of four regions, it holds 1 generic version centrally and 12 variants in small quantities, reducing the total safety stock needed.

### Transportation Design

| Leg | Typical Mode | Design Considerations |
| --- | --- | --- |
| Plant to central DC | Full truckload, rail, ocean | Large shipments, long distance, scale economies |
| Central DC to regional DC | Full truckload or consolidated LTL | Scheduled replenishment, lane balance |
| Regional DC to local nodes or customers | LTL, parcel, dedicated fleet | Delivery windows, density, route optimization |
| Last mile | Van, bike, locker, crowdsourced, drone (limited use) | Density, failed delivery, time windows |
| Returns | Consolidated reverse flows | Grading, disposition nodes |

**Key concepts:**

- **Lane balance:** matching loaded flows in both directions to reduce empty miles.
- **Consolidation:** merging orders by destination and time to fill vehicles.
- **Multi-modal links:** rail or ocean for long haul, truck for first and last miles.
- **Zone skipping:** bypassing intermediate nodes by trucking consolidated parcels directly to destination regions to cut handling and transit.
- **Delivery window design:** narrower windows raise service but lower route efficiency.

**Distance and time approximation:** Straight-line distance is often scaled by a circuity factor to estimate road distance:

$$d_{\text{road}}\approx\kappa\,d_{\text{straight}},\qquad \kappa\approx1.2\text{ to }1.4\ [\text{Inference: varies by region}]$$

### Facilities and Handling

- **Facility types:** distribution center, cross-dock, fulfillment center, sortation center, delivery station, forward stocking location, returns center.
- **Functional design:** receiving, put-away, storage, picking, packing, shipping, and value-added services.
- **Automation:** conveyors, sortation systems, automated storage and retrieval systems (AS/RS), goods-to-person picking, and autonomous mobile robots. Automation lowers variable labor cost but raises fixed cost, so it fits high, stable volumes.
- **Slotting:** placing fast movers in easy-to-reach locations to reduce travel.
- **Capacity planning:** peak season, throughput by process, and expansion options all affect design.

A basic throughput check for a node with $L$ labor hours per day and a pick rate of $r$ lines per labor hour:

$$\text{Lines per day}=L\cdot r\cdot\eta$$

**Example:** 40 pickers work 7 productive hours each, with a pick rate of 90 lines per hour and efficiency of 0.85. Capacity is $40\times7\times90\times0.85=21{,}420$ lines per day.

### Information Systems and Data

| Function | System | Role |
| --- | --- | --- |
| Demand planning and S&OP | Planning platform | Forecasts and inventory targets by node |
| Network design | Optimization software | Node count, location, and flow assignment |
| MEIO and inventory optimization | Specialized planning engines | Stock levels across echelons |
| Order management (OMS or DOM) | Order orchestration | Sourcing rules and promise dates |
| Warehouse management (WMS) | Warehouse control | Receiving, put-away, picking, shipping |
| Transportation management (TMS) | Transport planning | Carrier selection, routing, tendering |
| Yard and dock management | Scheduling tools | Appointments and dwell time |
| Visibility and control tower | Event and tracking platform | End-to-end shipment status |
| Master data | Product, location, and rate data | Consistency across systems |

Common electronic messages include ANSI X12 850 (purchase order), 856 (ship notice), 940 and 945 (warehouse shipping order and advice), 214 (transportation status), and their UN/EDIFACT equivalents ORDERS, DESADV, and IFTSTA. Usage varies by trading partner.

#### Example Order Promise Payload

The payload below is illustrative.

```json
{
  "messageType": "ORDER_PROMISE",
  "orderId": "SO-2026-004781",
  "customerZone": "ZONE-NE-04",
  "lines": [
    { "sku": "SKU-100234", "qty": 2, "sourceNode": "RDC-NORTHEAST", "available": true },
    { "sku": "SKU-208811", "qty": 1, "sourceNode": "CDC-CENTRAL", "available": true }
  ],
  "splitShipment": true,
  "promisedDelivery": "2026-11-09",
  "carrierService": "GROUND_2DAY",
  "sourcingRule": "LOWEST_TOTAL_COST_WITH_SPLIT_PENALTY"
}
```

### Performance Metrics

| Metric | Definition | Purpose |
| --- | --- | --- |
| Order cycle time | Time from order to delivery | Customer service |
| OTIF | Share of orders on time and complete | Reliability |
| Fill rate | Share of demand served from stock | Inventory effectiveness |
| Inventory turns | Cost of goods sold divided by average inventory | Capital efficiency |
| Days of supply | On-hand inventory divided by daily demand | Coverage |
| Cost to serve | Total fulfillment cost per order or per unit | Profitability |
| Transport cost per unit | Freight spend divided by volume | Lane efficiency |
| Vehicle fill rate | Load as share of capacity | Consolidation efficiency |
| Perfect order rate | Orders with no error in delivery, quantity, condition, or documentation | Quality |
| Split-shipment rate | Share of orders arriving in multiple parcels | Network and sourcing fit |
| Node utilization | Throughput divided by capacity | Facility efficiency |
| Return rate and processing time | Share returned and time to restock | Reverse flow performance |

Key formulas:

$$\text{Inventory turns}=\frac{\text{COGS}}{\bar{I}},\qquad \text{Days of supply}=\frac{\bar{I}}{\text{Daily demand}}$$



$$\text{Cost to serve}=\frac{C_{\text{fac}}+C_{\text{inv}}+C_{\text{trans}}+C_{\text{handle}}}{N_{\text{orders}}}$$

### Risk and Resilience

#### Exposure Types

- **Node failure:** fire, flood, labor action, cyber incident, or equipment breakdown at a key DC or hub.
- **Lane failure:** port congestion, road closure, rail disruption, or carrier capacity shortage.
- **Demand shock:** abrupt spikes or collapses.
- **Upstream shortage:** supply interruptions from manufacturing tiers.
- **Regulatory and trade disruption:** tariffs, customs delays, and border closures.

#### Structure and Risk

| Structure | Resilience Profile |
| --- | --- |
| Single central DC | Highest concentration risk. A failure halts the network unless a backup site exists |
| Two-echelon | Regional DCs can partially cover for each other through lateral flows, but the central DC is a shared dependency |
| Multi-echelon | More redundancy, but more links and inventory to manage |
| Hub-and-spoke | Hub failure can cripple flows, so alternate hubs and bypass routes are needed |
| Distributed micro-fulfillment | Local failures have limited reach, but upstream replenishment disruptions affect many nodes at once |

#### Resilience Measures

- **Redundant capacity:** a secondary DC or contracted overflow site.
- **Dual carrier and multi-modal options:** avoid reliance on one lane or provider.
- **Strategic stock:** buffer inventory at nodes whose failure would be most damaging.
- **Flexible allocation rules:** the ability to reroute orders to alternate nodes.
- **Time-to-Recover and Time-to-Survive:** **Time-to-Recover (TTR)** is how long a node takes to resume function after a disruption. **Time-to-Survive (TTS)** is how long the network can keep serving customers without that node. Risk concentrates where TTR exceeds TTS.
- **Scenario testing:** simulate node and lane outages and measure service and cost impact.

**Example:** A central DC serves 60% of volume. A 10-day outage with inventory at regional nodes covering 4 days of the affected demand leaves a gap of 6 days. Options include bypass shipments from plants, a standby 3PL warehouse, or pre-positioned stock to raise TTS above the expected TTR.

### Governance and Ownership Models

| Model | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Owned and operated | Company owns and runs facilities | Control, customization | Capital, fixed cost, slower to scale |
| Third-party logistics (3PL) | Provider runs facilities and transport under contract | Flexibility, expertise, variable cost | Less control, contract dependency |
| Shared or multi-client | Facilities serve several shippers | Scale economies, lower cost | Peak conflicts, less customization |
| Hybrid | Owned core network plus 3PL overflow or regional nodes | Balance of control and flexibility | Complexity |
| Fourth-party logistics (4PL) | Integrator manages multiple providers | Single point of coordination | Added layer and fee |

**Contract elements:**

- Service level agreements (OTIF, cycle time, accuracy)
- Volume bands and capacity commitments
- Open-book or cost-plus structures
- Data sharing and system integration requirements
- Peak surge rights and priority rules
- Exit and transition terms

### Implementation Roadmap

1. **Define objectives and constraints:** service promises, cost targets, capital limits, and risk tolerance.
2. **Gather data:** demand by location and SKU, order profiles, product attributes, current costs, and lane rates.
3. **Segment products and customers:** by velocity, value, size, and service tier.
4. **Build the baseline model:** replicate current costs and service to validate data.
5. **Generate alternatives:** node counts, locations, and structures, including segmented hybrids.
6. **Optimize and simulate:** solve the location-allocation problem, then test with stochastic demand and disruption scenarios.
7. **Evaluate trade-offs:** compare total cost, service, working capital, resilience, and implementation risk.
8. **Design transition:** phasing, facility ramp-up, inventory migration, and customer communication.
9. **Pilot:** test the new structure on a limited region or product family.
10. **Execute and monitor:** track KPIs, compare to the business case, and adjust.
11. **Review periodically:** revisit the structure when demand, product mix, costs, or service expectations shift materially.

### Failure Modes and Troubleshooting

| Symptom | Likely Cause | Typical Remedy |
| --- | --- | --- |
| High total inventory with frequent stockouts | Stock in wrong nodes, poor segmentation | Re-segment SKUs, apply MEIO, enable lateral transshipment |
| High outbound cost per order | Too few nodes or poor consolidation | Add forward nodes for dense regions, improve consolidation |
| High inbound cost and many partial truckloads | Too many nodes or small replenishments | Consolidate replenishment, use cross-dock or milk runs |
| Frequent split shipments | Inventory dispersed without sourcing logic | Improve order sourcing rules, central stocking of slow movers |
| Long delivery times to remote customers | Insufficient coverage | Add regional or forward stocking, change carrier mix |
| Hub congestion and delays | Overloaded sortation or schedule misalignment | Add capacity, stagger cutoffs, alternate hub or bypass |
| Bullwhip between echelons | Replenishment orders distort demand | Share point-of-sale data, use consumption-based replenishment |
| Dead stock in regional nodes | Overstocking of slow movers | Centralize C items, apply min stock rules, redeploy stock |
| Micro-fulfillment losses | Insufficient order density | Re-evaluate catchment, widen assortment slightly, consolidate nodes |
| Cost increase after network redesign | Underestimated transition and complexity cost | Include one-time costs and complexity in business case |
| Resilience gaps | Single-node dependency | Add backup capacity, dual sourcing of lanes, strategic stock |

### Applications Beyond Retail and Consumer Goods

- **Automotive aftermarket and spare parts:** central stocking of slow-moving parts, regional depots for fast movers, and forward stocking locations for urgent service.
- **Pharmaceuticals and healthcare:** controlled storage, cold chain, serialization, and regulatory requirements favor fewer qualified nodes plus specialty courier distribution. Hospital stock may use consignment or par-level replenishment.
- **Electronics and technology:** high-value, fast-obsolescing products favor centralized stock and fast air or express transport.
- **Industrial distribution and MRO:** broad catalogs with long-tail demand favor central stock with regional branches for common items.
- **Food and grocery:** temperature zones, short shelf life, and frequent replenishment favor regional DCs, cross-dock, DSD, and store-based fulfillment.
- **Fashion and apparel:** seasonality and markdown risk favor postponement, flexible allocation, and late-season redistribution.
- **Energy and heavy equipment:** large, valuable items shipped direct or from regional yards, with parts supplied from central stock.
- **Humanitarian logistics:** pre-positioned regional hubs and forward stock points balance speed of response against cost.

### Emerging Practices

- **Multi-echelon inventory optimization at scale:** wider adoption of MEIO to coordinate stock across layers and reduce total inventory at equal service [Inference: reported benefits vary widely by baseline quality].
- **Dynamic and distributed order orchestration:** real-time sourcing across DCs, stores, and partners using current inventory and capacity data.
- **Network digital twins:** simulation models of nodes, lanes, and demand to test redesigns and disruptions before execution.
- **Automation and robotics in fulfillment:** goods-to-person systems, autonomous mobile robots, and automated sortation to lift productivity in dense nodes.
- **Regionalization and nearshoring:** shorter supply chains with regional distribution to reduce exposure to long-distance disruption [Inference: net cost and resilience effects depend on the product and region].
- **Urban logistics innovation:** micro-hubs, lockers, cargo bikes, and consolidated urban deliveries for density and emissions control.
- **Sustainability-driven design:** network choices increasingly incorporate emissions per order, packaging, and returns, often through carbon cost terms in optimization [Inference: methodologies and cost weights vary by firm].
- **AI-assisted planning:** forecasting, inventory placement, and exception handling with machine learning. Benefits depend on data quality and process integration [Speculation: results differ by implementation].
- **Shared and open logistics networks:** collaborative use of warehousing and transport capacity across companies to raise utilization.

**Conclusion**

Distribution network structures define how finished goods move from manufacturing to customers through nodes, links, and echelons. The main options (direct shipment, central DC, two-echelon, multi-echelon, hub-and-spoke, cross-dock, DSD, and micro-fulfillment) trade off facility cost, inventory, transport, service speed, and resilience. Inventory pooling follows a square-root relationship, so fewer nodes lower safety stock but lengthen delivery distance. Service promises and demand density often determine node count more than pure cost does. Most mature networks are segmented hybrids that centralize slow movers and forward-position fast movers, supported by order sourcing logic, multi-echelon inventory planning, and clear ownership models. Sound design combines optimization with simulation, validates assumptions against real data, tests the network against disruptions, and is revisited as demand and cost conditions change.

**Related Topics**

- Network Design Optimization and Facility Location Models
- Multi-Echelon Inventory Optimization
- Fulfillment Center and Distribution Center Design
- Cross-Docking and Transshipment Operations
- Last-Mile and Urban Delivery Architecture
- Omnichannel and Distributed Order Management
- Postponement and Late-Stage Differentiation
- Distribution Requirements Planning
- Reverse Logistics and Returns Network Design
- Transportation Mode Selection and Lane Design
- Supply Chain Risk Mapping and Resilience Planning