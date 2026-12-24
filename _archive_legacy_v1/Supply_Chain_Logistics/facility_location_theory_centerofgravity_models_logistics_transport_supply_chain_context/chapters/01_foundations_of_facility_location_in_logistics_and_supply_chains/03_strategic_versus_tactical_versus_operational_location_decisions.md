## Strategic Versus Tactical Versus Operational Location Decisions


### Definition and Core Distinction

Location-related decisions in logistics and supply chains are made at three planning levels, which differ in **time horizon, reversibility, capital commitment, scope, and the type of model used**:

- **Strategic location decisions** determine the *physical footprint*: which sites exist, how many, what role and size each has, and who owns or leases them. They are long-lived and costly to reverse.
- **Tactical location decisions** operate *within the fixed footprint*, or flex it modestly: which customers or regions each facility serves, which products and how much inventory sit where, when to add temporary space, and how sourcing flows are balanced. They are revisited monthly or quarterly.
- **Operational location decisions** concern *where things and mobile resources are placed or sourced right now*: which node fulfills an order, where waiting vehicles or ambulances are positioned, where a SKU is slotted in a warehouse, which dock door or yard slot a trailer uses. They are made in hours to days, often in real time.

Three terms are used throughout:

- **Center of gravity (CoG):** the volume-weighted centroid of demand and supply points, $\bar{x}=\sum_i w_i x_i/\sum_i w_i$ and $\bar{y}=\sum_i w_i y_i/\sum_i w_i$. It is a closed-form starting location for one facility.
- **Fixed-charge facility location:** choosing which candidate sites to open, with a fixed cost per opened site plus transport cost per unit shipped, to minimize total cost.
- **Transportation problem:** minimizing shipping cost to meet demand at destinations from sources with limited capacity, when the sources are already fixed.

**Key Points**

- The three levels form a **hierarchy**: strategic choices become fixed constraints for tactical planning, and tactical plans become constraints for operational execution. Feedback from performance flows back up.
- The same word, "location," means different things at each level: *where to build*, *where to allocate flows and stock*, and *where to place or source from at this moment*.
- Misplacing a decision at the wrong level (for example, trying to fix a siting error with daily dispatch rules) produces cost that no lower-level optimization can remove.

### Comparison Across Levels

| Attribute | Strategic | Tactical | Operational |
| --- | --- | --- | --- |
| Typical horizon [Unverified: ranges vary by industry and firm] | Roughly 3 to 15+ years | Roughly 1 month to 1 to 2 years | Hours to weeks |
| Review cadence | Every few years or at trigger events (merger, major demand shift, disruption) | Monthly or quarterly planning cycle | Continuous or per order, per shift, per day |
| Decision object | Facility sites, number, roles, capacity, technology, ownership | Customer-to-facility allocation, product-to-site assignment, inventory deployment, flex capacity, seasonal sites | Order source selection, fleet or asset repositioning, slotting, dock and yard assignment |
| Reversibility | Low; large sunk cost | Moderate; contracts and leases are limiting | High; easily changed |
| Capital intensity | High (land, build, equipment, lease commitments) | Low to moderate (short leases, 3PL contracts, inventory) | Minimal |
| Data resolution | Aggregated demand zones, product families, annualized costs | Monthly or weekly forecasts by region and product group | Individual orders, SKUs, vehicles, timestamps |
| Uncertainty handling | Scenarios, robust and stochastic design, sensitivity analysis | Rolling-horizon, stochastic programs, safety capacity | Real-time rules, online or myopic optimization, buffers |
| Typical models | CoG, Weber, $p$-median, covering, fixed-charge (UFLP, CFLP), multi-echelon design, NPV | Transportation and assignment LPs, multi-commodity flow, aggregate planning, inventory deployment | Order-allocation and fulfillment optimization, dispatch heuristics, dynamic coverage and relocation, slotting algorithms |
| Decision owners | Executive, supply chain strategy, finance | Supply chain planning, S&OP, logistics management | Warehouse, transport, and fulfillment control towers |
| Main KPIs | Total cost of ownership or NPV, coverage, resilience, capacity headroom | Cost per unit, utilization, overflow spend, inventory turns, forecast error | Order cycle time, on-time-in-full, split-shipment rate, travel distance, stockouts |

### Hierarchy and Feedback

```mermaid
flowchart TD
    S["Strategic: sites, number, capacity, roles (years)"]
    T["Tactical: allocation, inventory deployment, flex capacity (months)"]
    O["Operational: order sourcing, repositioning, slotting (hours to weeks)"]
    S -->|"fixed network and capacity envelope"| T
    T -->|"allocation targets and inventory policies"| O
    O -->|"actual service, cost, stockouts"| T
    T -->|"persistent gaps and forecast drift"| S
    E["External triggers: merger, demand shift, disruption, regulation"] -.-> S
    E -.-> T
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 320" width="720" height="320" role="img" aria-label="Planning horizons of location decisions">
<title>Planning Horizons of Location Decisions (svg_diagram)</title>
<rect x="0" y="0" width="720" height="320" fill="#ffffff" />
<text x="360" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Planning Horizons of Location Decisions (svg_diagram)</text>
<text x="20" y="76" font-family="sans-serif" font-size="14" font-weight="bold" fill="`#111111`">Strategic</text>

<rect x="180" y="48" width="500" height="44" rx="6" fill="`#cfe8ff`" stroke="`#1f5f99`" stroke-width="1.5" />

<text x="430" y="75" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111111`">Years: sites, number, capacity, roles</text>

<text x="20" y="136" font-family="sans-serif" font-size="14" font-weight="bold" fill="`#111111`">Tactical</text>

<rect x="180" y="108" width="330" height="44" rx="6" fill="`#d8f3dc`" stroke="`#2d6a4f`" stroke-width="1.5" />

<text x="345" y="135" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111111`">Months: allocation, inventory, flex space</text>

<text x="20" y="196" font-family="sans-serif" font-size="14" font-weight="bold" fill="`#111111`">Operational</text>

<rect x="180" y="168" width="220" height="44" rx="6" fill="`#fff3bf`" stroke="`#946c00`" stroke-width="1.5" />

<text x="290" y="195" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111111`">Hours to days: order sourcing</text>

<line x1="160" y1="50" x2="160" y2="212" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="700" y1="212" x2="700" y2="50" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />

<text x="20" y="250" font-family="sans-serif" font-size="12" fill="`#111111`">Reversal cost: very high (strategic), moderate (tactical), low (operational)</text>

<text x="20" y="272" font-family="sans-serif" font-size="12" fill="`#111111`">Left arrow: sites and capacity become fixed constraints for the level below</text>

<text x="20" y="294" font-family="sans-serif" font-size="12" fill="`#111111`">Right arrow: observed cost, service, and stockout data trigger re-planning above</text>

</svg>

### Strategic Location Decisions

#### Scope

- Number, location, and type of plants, distribution centers (DCs), cross-docks, hubs, ports, and service depots.
- Facility size, capacity tiers, automation level, and ownership (own, lease, outsource to a third-party logistics provider).
- Market entry, near-shoring or off-shoring, network consolidation after mergers, and long-term closure or relocation.
- Roles: which sites are production, regional stocking, forward stocking, or return processing.

#### Drivers and Criteria

| Driver | Examples |
| --- | --- |
| Cost | Land, construction, labor, utilities, taxes, incentives, transport rates |
| Service | Distance or transit time to customers, coverage standard (for example next-day reach) |
| Market and demand | Growth regions, customer concentration, competitor presence |
| Infrastructure | Road, rail, port, and airport access, utility reliability |
| Risk | Natural hazards, political and regulatory stability, single-point-of-failure exposure |
| Flexibility | Expansion room, modular capacity, lease terms, labor availability |
| Sustainability | Emissions, energy mix, community acceptance |

#### Models

- **Center of gravity and Weber:** screening a single-facility area. The centroid exactly minimizes the weighted sum of *squared* Euclidean distances, which is not the Weber objective (weighted sum of unsquared distances).
- **$p$-median, $p$-center, covering (LSCP, MCLP):** network-based choices of where $p$ facilities go for total-distance, worst-case, or coverage objectives.
- **Fixed-charge location (UFLP, CFLP):** the number of facilities is an output of the trade-off between fixed and transport cost.
- **Multi-echelon, multi-commodity network design:** couples plants, DCs, and customers, adding capacity, sourcing, and inventory.
- **Weighted-factor scoring and multi-criteria methods:** screens regions on qualitative factors.

The annualized single-period fixed-charge form, with investment $I_j$ converted to an annual charge through the capital recovery factor, is:

$$\min \sum_{j\in J}\left(F_j + I_j\cdot CRF\right)y_j+\sum_{i\in I}\sum_{j\in J} d_i\,c_{ij}\,x_{ij}$$

subject to

$$\sum_{j}x_{ij}=1\ \ \forall i,\qquad x_{ij}\le y_j\ \ \forall i,j,\qquad \sum_i d_i x_{ij}\le K_j y_j\ \ \forall j,\qquad y_j\in\{0,1\},\ x_{ij}\ge 0$$

where $F_j$ is annual fixed operating cost, $d_i$ is demand, $c_{ij}$ is unit transport cost, $K_j$ is capacity, and

$$CRF=\frac{r(1+r)^n}{(1+r)^n-1}$$

with discount rate $r$ and asset life $n$ years. The reciprocal $1/CRF=\left(1-(1+r)^{-n}\right)/r$ is the **annuity factor**, used to convert a constant annual cost into present value.

For a multi-year appraisal, net present value is:

$$NPV=-I_0+\sum_{t=1}^{T}\frac{CF_t}{(1+r)^t}$$

#### Handling Uncertainty

Because the decision is long-lived and uncertain, strategic studies commonly use:

- **Scenario analysis:** testing demand, cost, tariff, and service-level scenarios.
- **Two-stage stochastic design:** opening decisions $y$ are first-stage, flows $x^{\omega}$ are second-stage per scenario $\omega$, minimizing $\sum_j f_j y_j+\sum_{\omega}\pi_\omega Q(y,\omega)$.
- **Robust or min-max regret criteria**, and a search for **no-regret** choices that perform acceptably across scenarios.
- **Flexibility options** (modular expansion, short-term leases, multiple sourcing) that cap the cost of being wrong.

### Tactical Location Decisions

#### Scope

With the footprint fixed or only modestly adjustable, tactical planning decides:

- **Customer-to-facility allocation:** which DC serves which region this season or quarter.
- **Product-to-site assignment:** which sites stock or produce which product families.
- **Inventory deployment:** how much stock to hold at each node and which items to hold centrally versus regionally.
- **Flexible capacity:** short-term or on-demand warehousing, third-party overflow space, seasonal or pop-up sites, temporary cross-docks.
- **Pre-positioning:** placing stock or assets ahead of known peaks or forecast risks (for example storm season relief stock).
- **Sourcing and lane plans:** which plant supplies which DC, transport contracts and mode mix.
- **Network rebalancing:** shifting volume between sites when forecasts or costs drift.

[Inference] Flexible and short-lease warehousing blurs the boundary between strategic and tactical, because a site can be opened and closed within a year or two. The classification then depends on the commitment length and the cost of reversal, not on the type of facility.

#### Models

With the open set $J^{*}$ fixed, allocation is a **transportation or multi-commodity flow problem**. Adding an optional flexible site $j\in J^{flex}$ with lease binary $\ell_j$, fixed lease cost $L_j$, and unmet-demand variable $u_i$ with penalty $p_i$:

$$\min \sum_{j\in J^{*}\cup J^{flex}}\sum_{i\in I}c_{ji}\,x_{ji}+\sum_{j\in J^{flex}}L_j\,\ell_j+\sum_{i\in I}p_i\,u_i$$

subject to

$$\sum_{j}x_{ji}+u_i=d_i\ \ \forall i,\qquad \sum_i x_{ji}\le K_j\ \ \forall j\in J^{*},\qquad \sum_i x_{ji}\le K_j\,\ell_j\ \ \forall j\in J^{flex}$$

Related tools include aggregate planning, sales and operations planning (S&OP), inventory positioning models, and **rolling-horizon re-optimization** (re-solving every period with updated forecasts, executing only the first period's decisions).

#### Typical Tactical Re-Centering with CoG

CoG can be recomputed with seasonal weights to position a temporary hub or to test whether a flexible site should lie closer to the peak-season demand center. Using four demand points $A(2,8)$, $B(6,2)$, $C(9,7)$, $D(4,5)$:

| Weights | $w_A$ | $w_B$ | $w_C$ | $w_D$ | Centroid |
| --- | --- | --- | --- | --- | --- |
| Baseline | 100 | 200 | 150 | 50 | $(5.90,\ 5.00)$ |
| Peak season | 100 | 100 | 300 | 50 | $(6.73,\ 6.09)$ |

For the peak weights, $\bar{x}=3700/550\approx 6.73$ and $\bar{y}=3350/550\approx 6.09$. The shift of about 1.4 grid units shows how a seasonal demand mix moves the best single-point location. Straight-line distance and linear cost are assumed, and the result must be checked against the road network and feasible sites.

### Operational Location Decisions

#### Scope

"Location" at this level concerns *where goods, resources, or work are placed or sourced* using the existing network:

| Decision | Description |
| --- | --- |
| Order source selection (ship-from) | Which node fulfills each order or order line, given live inventory, cost, and delivery promise |
| Dynamic fleet or asset repositioning | Where to hold waiting vehicles, drivers, ambulances, or shared bikes given short-term demand forecasts |
| Empty equipment repositioning | Where to send empty containers, trailers, or pallets |
| Storage location assignment (slotting) | Which warehouse slot each SKU occupies to reduce travel and congestion |
| Dock-door, staging, and yard assignment | Which door or yard slot a trailer or order uses |
| Transshipment and stock rebalancing | Moving stock between nodes to cover local shortages |
| Dynamic relocation under coverage standards | Moving mobile servers to maintain coverage as units become busy |

#### Order Source Selection Formulation

For an order $o$ with lines $l$, nodes $j$, and inventory availability $A_{lj}$:

$$\min \sum_{o,j}s_{oj}\,z_{oj}+\sum_{o,l,j}h_{lj}\,x_{olj}$$

subject to

$$\sum_j x_{olj}=1\ \ \forall o,l,\qquad x_{olj}\le z_{oj},\qquad x_{olj}\le \mathbb{1}[A_{lj}\ge 1],\qquad x_{olj},z_{oj}\in\{0,1\}$$

where $x_{olj}=1$ if line $l$ of order $o$ ships from node $j$, $z_{oj}=1$ if node $j$ sends a parcel for order $o$, $s_{oj}$ is the cost of one parcel (including any late-delivery penalty), and $h_{lj}$ is handling cost. The linking constraint $x_{olj}\le z_{oj}$ makes each extra shipment from a different node incur another parcel charge, which is why **split shipments** are penalized.

#### Solution Characteristics

- Decisions are made online with incomplete information, so rules (nearest-with-stock, minimize splits, priority by margin) and fast heuristics dominate.
- The key value drivers are **data freshness** (accurate inventory and capacity status) and **cycle time of the decision**.
- Operational decisions cannot fix a poorly sited network. They can only choose the best option among those the strategic and tactical levels left available.

### Interdependencies and Flexibility

**Top-down constraints**

- Strategic sites and capacity fix the feasible set for tactical allocation. Capacity shortfalls surface as overflow cost, lost sales, or late delivery.
- Tactical allocation and inventory policy fix the stock available to operational sourcing. A stockout at the nearest node forces costly cross-region or split shipments.

**Bottom-up feedback**

- Persistent operational symptoms (frequent split shipments, repeated overflow leasing, chronic stockouts at one node) signal that tactical settings or the strategic footprint are wrong.
- Operational and tactical data (actual lane costs, true order profiles) calibrate the aggregated parameters used in the next strategic study.

**Flexibility links the levels**

| Strategic hedge | Effect on tactical and operational levels |
| --- | --- |
| Modular capacity with expansion options | Capacity can follow demand without a new site |
| Short-term and on-demand warehouse access | Tactical peaks are absorbed without permanent cost |
| Multi-sourcing and dual-site capability | Operational re-routing during disruptions |
| Postponement and central stock with regional forward points | Fewer sites and lower inventory, with fast response from forward nodes |

Hedges have a cost (higher unit cost, premium rates, or unused capacity), so the value of flexibility is weighed against the uncertainty it covers.

### Boundary Cases and Classification

The labels are conventions, and real decisions often straddle levels:

- **Lease length:** a 3-year warehouse lease is neither purely strategic nor tactical [Inference]. A useful test is the **cost and time to reverse**, and whether the decision changes the set of available nodes or only how they are used.
- **Dark stores and micro-fulfillment nodes:** quickly set up and relocated, so the siting decision may be reviewed more often than traditional DC siting.
- **Emergency and humanitarian logistics:** pre-positioning is tactical, deployment after an event is operational, and depot network design is strategic.
- **Mobile assets:** where fleets or ambulances wait is operational, while base-station network design is strategic.
- **Slotting versus layout:** assigning SKUs to slots is operational, whereas internal facility layout is a separate design problem usually decided once at build or redesign.

### Worked Example Across the Three Levels

All costs are in monetary units (MU), and the numbers are illustrative.

#### Strategic: Central DC versus Two Regional DCs

A company evaluates a 10-year horizon at a discount rate of 8 percent. Option 1 is one central DC with investment 12.0 million MU and annual operating cost (facility plus transport) of 5.0 million MU. Option 2 is two regional DCs with investment 16.0 million MU and annual operating cost of 4.2 million MU.

The annuity factor is $\left(1-1.08^{-10}\right)/0.08\approx 6.7101$.

**Example**

```python
r, n = 0.08, 10
af = (1 - (1 + r) ** -n) / r  # annuity factor = 1 / capital recovery factor

# (investment, annual cost) in millions of MU
options = {"One central DC": (12.0, 5.0), "Two regional DCs": (16.0, 4.2)}

pv = {name: capex + annual * af for name, (capex, annual) in options.items()}
for name, v in pv.items():
    print(f"{name}: PV of cost = {v:.2f}")

breakeven = (pv["One central DC"] - 16.0) / af
print(f"annuity factor = {af:.4f}")
print(f"break-even annual cost for two DCs = {breakeven:.2f}")
```

**Output**

```text
One central DC: PV of cost = 45.55
Two regional DCs: PV of cost = 44.18
annuity factor = 6.7101
break-even annual cost for two DCs = 4.40
```

The two-DC option is cheaper by about 1.37 million MU in present value. The break-even annual cost for the two-DC option is about 4.40 million MU, only about 5 percent above the assumed 4.2. If scenario analysis shows annual cost could reach 4.5 million MU (present value 46.20), the ranking reverses. This sensitivity is why strategic studies test scenarios before committing.

#### Tactical: Monthly Allocation with an Overflow Lease

Suppose the two-DC network (D1, D2) is built. Demand (thousand units per month) arises in regions R1, R2, R3. Unit costs (MU per thousand units) and capacities are:

|  | R1 | R2 | R3 | Capacity |
| --- | --- | --- | --- | --- |
| D1 | 2 | 4 | 6 | 60 |
| D2 | 5 | 3 | 2 | 50 |
| D3 (temporary overflow warehouse) | 5 | 5 | 5 | 20 (fixed lease cost 15 MU for the month) |

A normal month has demand $(30, 40, 30)$. A peak month has demand $(36, 48, 36)$, which is 120 against a fixed capacity of 110.

**Example**

```python
import pulp

cost = {
    "D1": {"R1": 2, "R2": 4, "R3": 6},
    "D2": {"R1": 5, "R2": 3, "R3": 2},
    "D3": {"R1": 5, "R2": 5, "R3": 5},  # temporary overflow warehouse
}

def solve(label, demand, capacity):
    DCs, regions = list(capacity), list(demand)
    prob = pulp.LpProblem("tactical_allocation", pulp.LpMinimize)
    x = pulp.LpVariable.dicts("x", (DCs, regions), lowBound=0)
    prob += pulp.lpSum(cost[j][r] * x[j][r] for j in DCs for r in regions)
    for r in regions:
        prob += pulp.lpSum(x[j][r] for j in DCs) == demand[r]
    for j in DCs:
        prob += pulp.lpSum(x[j][r] for r in regions) <= capacity[j]
    prob.solve(pulp.PULP_CBC_CMD(msg=False))
    status = pulp.LpStatus[prob.status]
    print(f"[{label}] status={status}")
    if status == "Optimal":
        print(f"  cost={pulp.value(prob.objective):.1f}")
        for j in DCs:
            for r in regions:
                q = x[j][r].value()
                if q and q > 1e-6:
                    print(f"  {j}->{r}: {q:.0f}")

solve("normal", {"R1": 30, "R2": 40, "R3": 30}, {"D1": 60, "D2": 50})
solve("peak, no overflow", {"R1": 36, "R2": 48, "R3": 36}, {"D1": 60, "D2": 50})
solve("peak, overflow lease", {"R1": 36, "R2": 48, "R3": 36}, {"D1": 60, "D2": 50, "D3": 20})
```

**Output**

```text
[normal] status=Optimal
  cost=260.0
  D1->R1: 30
  D1->R2: 20
  D2->R2: 20
  D2->R3: 30
[peak, no overflow] status=Infeasible
[peak, overflow lease] status=Optimal
  cost=332.0
  D1->R1: 36
  D1->R2: 24
  D2->R2: 14
  D2->R3: 36
  D3->R2: 10
```

Solver status strings and output formatting can vary by library version. In the normal month, D2 fills up serving R3 and part of R2, so 20 units of R2 shift to D1, because moving R2 volume costs only 1 extra per unit versus 4 for R3.

For the peak month, the lease option costs $332+15=347$ MU. The alternative is to serve only the 110 units that fit in D1 and D2 and leave 10 units of R2 unmet. That has variable cost 282, and with a shortfall penalty of 8 per unit it totals $282+80=362$ MU. The lease therefore wins when its fixed charge is below $362-332=30$ MU. This is a tactical decision: it changes no permanent site and is revisited as forecasts update.

#### Operational: Order Source Selection

A customer in R2 orders one unit each of items A and B. D1 holds both items. D2 holds item A only. A parcel from D1 to R2 costs 4, and from D2 costs 3.

**Example**

```python
from itertools import product

stock = {"D1": {"A": 5, "B": 3}, "D2": {"A": 4, "B": 0}}
parcel_cost = {"D1": 4.0, "D2": 3.0}  # cost of one parcel to the customer zone

def best_fulfilment(order):
    best = None
    nodes = list(stock)
    for assign in product(nodes, repeat=len(order)):
        if any(stock[n][item] < 1 for n, item in zip(assign, order)):
            continue  # node cannot supply that line
        cost = sum(parcel_cost[n] for n in set(assign))  # one charge per parcel
        if best is None or cost < best[0]:
            best = (cost, assign)
    return best

print(best_fulfilment(["A", "B"]))
```

**Output**

```text
(4.0, ('D1', 'D1'))
```

Although D2 is cheaper per parcel, it cannot supply item B. Splitting the order (A from D2, B from D1) would cost $3+4=7$, so shipping both lines from D1 as one parcel at 4 is best. The operational choice depends on live inventory set at the tactical level, and on the node set set at the strategic level.

### Role of Center of Gravity and Core Models by Level

| Level | Use of CoG and related models | Limitation to keep in mind |
| --- | --- | --- |
| Strategic | Region screening, seeding candidate sites, cluster centers, baseline sanity checks | Assumes straight-line distance, linear cost, one facility, no fixed cost or capacity |
| Tactical | Re-centering a temporary or flexible node with seasonal demand weights; testing allocation shifts | Static weights; must be checked against feasible sites and lanes |
| Operational | Heuristic waiting positions for mobile assets at the centroid of short-term forecast demand [Inference] | Demand forecasts are noisy; road-network travel time matters more than straight-line distance |

### Metrics by Level

| Level | Example metrics |
| --- | --- |
| Strategic | Present value of total cost, coverage within a service standard, capacity headroom, expected disruption loss, emissions per unit |
| Tactical | Allocation cost per unit, capacity utilization, overflow spend, inventory turns and days of supply, forecast bias |
| Operational | Order cycle time, on-time-in-full rate, split-shipment rate, average pick travel distance, stockout and backorder rate, empty-mile share |

### Common Pitfalls

**Key Points**

- **Treating a strategic result as permanent.** Demand, cost, and regulation change, so scenario testing and review triggers are needed.
- **Optimizing at the wrong level.** Heavy operational tuning cannot offset a poorly sited or undersized network.
- **Ignoring switching costs.** Closure, relocation, severance, lease penalties, and service disruption can exceed steady-state savings.
- **Mismatched data granularity.** Strategic models use aggregated data, while operational decisions need order-level data. Aggregation errors bias distance-based and coverage measures.
- **Local suboptimization.** A tactical or operational rule that minimizes local cost (for example always shipping from the nearest node) can raise network cost through splits or stockouts.
- **Over-buying flexibility.** Excess slack capacity and premium leases have a cost, so flexibility should match the uncertainty it covers.
- **Static assumptions in a dynamic setting.** One-period strategic models miss demand shifts. Multi-period and robust formulations reduce this risk.
- **Weak feedback loops.** If operational and tactical performance data do not reach strategic planners, the next design repeats earlier errors.

**Conclusion**

Strategic, tactical, and operational location decisions form a planning hierarchy distinguished by horizon, reversibility, capital, data resolution, and model type. Strategic decisions fix the physical footprint and are appraised with network design models, scenarios, and NPV. Tactical decisions allocate demand, stock, and flexible capacity within that footprint, usually as transportation or flow models re-solved on a rolling basis. Operational decisions place or source resources in real time, using rules and fast optimization. Constraints flow down the hierarchy and performance feedback flows up, so errors at a higher level cannot be corrected below it. The worked example shows the pattern: a 10-year decision can hinge on a roughly 5 percent cost swing, a monthly overflow lease is justified by a cost threshold, and a single order's source depends on live stock. Good practice assigns each decision to its proper level and keeps the levels consistent through shared data and regular review.

**Related Topics**

- Supply chain network design as the spatial and flow framework for strategic location
- Center-of-gravity method and the Weber problem (Weiszfeld algorithm)
- Fixed-charge facility location (uncapacitated and capacitated) and number-of-facilities trade-offs
- $p$-median, $p$-center, and covering location models
- Transportation problem and multi-commodity network flow
- Multi-period, rolling-horizon, and dynamic location models
- Stochastic, robust, and scenario-based location under uncertainty
- Net present value, total cost of ownership, and capital recovery in site appraisal
- Flexible and on-demand warehousing, real-options thinking, and capacity hedging
- Inventory positioning, risk pooling, and the square-root law
- Order fulfillment optimization and ship-from-store or distributed order management
- Dynamic vehicle and ambulance relocation, and coverage models
- Empty container and fleet repositioning
- Storage location assignment (slotting) and warehouse layout planning
- Sales and operations planning (S&OP) and its link to network decisions
- Disruption resilience and pre-positioning in humanitarian logistics