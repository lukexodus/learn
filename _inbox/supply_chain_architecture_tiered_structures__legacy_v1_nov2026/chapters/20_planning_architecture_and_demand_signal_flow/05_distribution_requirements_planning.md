## Distribution Requirements Planning


### Definition and Purpose

**Distribution Requirements Planning (DRP)** is a time-phased planning method that calculates when and how much inventory must be replenished at each stocking location in a distribution network. It carries those requirements upstream, echelon by echelon, until they reach the source of supply (a plant, a co-packer, or an external vendor).

DRP applies the logic of **Materials Requirements Planning (MRP)** to a distribution network instead of a product structure. MRP is a gross-to-net calculation that turns demand for a parent item into time-phased requirements for its components. DRP does the same for a finished item as it moves through warehouses. The "parent" is a downstream stocking location, and the "component" is the same item supplied by an upstream location.

DRP answers four questions for every item-location combination:

1. **How much** will be consumed at each location, period by period?
2. **Will projected inventory** stay at or above the safety stock target?
3. **When must a replenishment shipment leave** its source so that it arrives in time?
4. **What aggregate supply requirement** do the replenishment orders place on the source of supply?

The demand at the customer-facing edge is independent: it is forecast or derived from customer orders. Everything upstream of that edge is dependent demand, calculated from the planned shipments of the downstream locations.

**Key Points**

- DRP is deterministic. Given the same forecasts, inventory, lead times, and rules, it produces the same plan.
- It provides a single, time-phased view of future inventory for every stocking location.
- Its output feeds production planning, so it links distribution-network planning to manufacturing planning.
- Time-phased planning is its main advantage over static reorder points, because it reflects known future events such as promotions, seasonality, scheduled receipts, and shipping calendars.

### Position in the Planning Architecture

DRP sits between demand planning and supply execution, on the distribution side of the supply chain.

- **Demand planning and forecasting** produce unconstrained or consensus forecasts by item and location.
- **Sales and Operations Planning (S&OP)** reconciles demand with supply capability at an aggregate level. It sets inventory and service policies that DRP then executes at the item-location level.
- **DRP** converts forecasts and inventory policies into planned transfer orders between locations.
- **Master Production Schedule (MPS)** is the time-phased plan of end-item production. The requirements DRP generates against a plant become independent demand on that plant's MPS.
- **MRP** explodes the MPS through the Bill of Materials into component and raw material requirements.
- **Transportation planning and warehouse execution** consolidate, tender, and ship the released transfers.

```mermaid
flowchart TD
    FC["Statistical forecast and customer orders per stocking location"] --> GR["Gross requirements at customer-facing DCs"]
    INV["On hand, in-transit, and scheduled receipts"] --> NET
    GR --> NET["Net against projected inventory and safety stock"]
    NET --> LOT["Apply transport lot rules and order multiples"]
    LOT --> OFF["Offset by transit lead time"]
    OFF --> REL["Planned transfer order releases"]
    REL --> UP["Releases become gross requirements at the supplying node"]
    UP --> CHK{"Supplying node is a plant?"}
    CHK -- No --> NET
    CHK -- Yes --> MPS["Plant MPS then MRP"]
```

### Distribution Network Structure

A distribution network is a directed graph. **Nodes** are stocking or handling locations, and **arcs** are sourcing relationships with a transit lead time.

**Node types**

| Node Type | Role |
| --- | --- |
| Plant or source of supply | Produces or procures the item. Receives the aggregate supply requirement. |
| Central or national distribution center (CDC) | Holds bulk inventory and replenishes downstream nodes. |
| Regional distribution center (RDC) | Stocks inventory closer to customers. |
| Forward stocking location or cross-dock | Handles fast-moving or time-critical flow with little or no storage. |
| Store or customer location | Consumes the item. This is where independent demand originates. |

**Echelons** are the tiers of stocking locations between the source and the customer. A network with a plant, a central warehouse, and regional DCs has two stocking echelons.

**Sourcing rule attributes**

| Attribute | Meaning |
| --- | --- |
| Source node | Which location supplies the item |
| Lead time | Order processing, pick and pack, ship calendar wait, transit, receiving, and put-away |
| Priority or split ratio | Share of requirements sourced from each of several alternate sources |
| Lot rules | Minimum order quantity, order multiples (case, pallet, layer, truckload) |
| Ship calendar | Days of the week the source can dispatch |
| Effectivity dates | Period during which the rule is valid |

**Network level code.** MRP assigns each item a low-level code so every item is netted only after all demand for it has accumulated. DRP needs the equivalent for locations. The **network level code (NLC)** is the longest downstream path length from a node to a customer-facing node. Nodes are processed in ascending NLC order.

$$NLC(n) = \begin{cases} 0 & \text{if } D(n) = \emptyset \\ 1 + \max_{d \in D(n)} NLC(d) & \text{otherwise} \end{cases}$$

Here $D(n)$ is the set of nodes that are replenished from node $n$. Processing in this order guarantees that all planned shipments from downstream nodes are known before the supplying node is netted.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 390" width="600" height="390" role="img">
<title>Tiered Distribution Network with Network Level Codes (svg_diagram)</title>
<rect width="600" height="390" fill="#ffffff" />
<text x="300" y="22" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#222222">Tiered Distribution Network with Network Level Codes (svg_diagram)</text>
<g stroke="#555555" stroke-width="1.5" fill="none" marker-end="url(#arr)">
<line x1="300" y1="84" x2="300" y2="138" />
<line x1="290" y1="184" x2="165" y2="238" />
<line x1="310" y1="184" x2="435" y2="238" />
<line x1="155" y1="284" x2="155" y2="328" />
<line x1="445" y1="284" x2="445" y2="328" />
</g>
<g stroke="#333333" stroke-width="1.5">
<rect x="225" y="40" width="150" height="44" rx="6" fill="#dbeafe" />
<rect x="225" y="140" width="150" height="44" rx="6" fill="#dcfce7" />
<rect x="80" y="240" width="150" height="44" rx="6" fill="#fef9c3" />
<rect x="370" y="240" width="150" height="44" rx="6" fill="#fef9c3" />
<rect x="80" y="330" width="150" height="36" rx="6" fill="#fee2e2" />
<rect x="370" y="330" width="150" height="36" rx="6" fill="#fee2e2" />
</g>
<g font-family="sans-serif" font-size="12" text-anchor="middle" fill="#222222">
<text x="300" y="59" font-weight="bold">Plant</text><text x="300" y="75">NLC 2</text>
<text x="300" y="159" font-weight="bold">Central Warehouse</text><text x="300" y="175">NLC 1</text>
<text x="155" y="259" font-weight="bold">DC-East</text><text x="155" y="275">NLC 0</text>
<text x="445" y="259" font-weight="bold">DC-West</text><text x="445" y="275">NLC 0</text>
<text x="155" y="352">Customer demand</text>
<text x="445" y="352">Customer demand</text>
</g>
<g font-family="sans-serif" font-size="11" fill="#444444">
<text x="312" y="116">LT 2 wk</text>
<text x="185" y="208" text-anchor="middle">LT 1 wk</text>
<text x="415" y="208" text-anchor="middle">LT 2 wk</text>
</g>
<text x="300" y="383" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">Arrows show product flow. Planned releases travel upstream as demand signals.</text>
</svg>

### Comparison with MRP

| Dimension | MRP | DRP |
| --- | --- | --- |
| Structure | Product tree (Bill of Materials) | Network of locations and sourcing rules |
| Transformation | Assembly, fabrication, yield, scrap | None. The item is unchanged and only its location changes. |
| Independent demand | End items from the MPS | Forecasts and customer orders at customer-facing nodes |
| Dependent demand | Component requirements | Replenishment requirements at upstream nodes |
| Quantity per parent | Often greater than 1 | Normally 1:1, since a unit shipped is a unit received |
| Lead time | Queue, setup, run, move | Order handling, ship calendar, transit, receiving |
| Lot sizing drivers | Setup cost, holding cost | Transport units (case, pallet, truckload), supplier minimums |
| Sharing | An item appears under many parents | A node can be supplied by many sources, or supply many nodes |
| Level coding | Low-level code | Network level code |
| Principal uncertainty | Master data accuracy | Forecast error and transit variability |

### Required Inputs

| Input | Content |
| --- | --- |
| Demand | Forecast and confirmed customer orders by item and location and period |
| Inventory status | On-hand, allocated, quality hold, and damaged stock by location |
| In-transit and open orders | Scheduled receipts with committed due dates |
| Network definition | Nodes, sourcing rules, lead times, split ratios, ship calendars |
| Policy parameters | Safety stock, order multiples, minimum quantities, review period, time fences |
| Calendars | Working days, ship days, receiving days, holidays |
| Source constraints | Plant or vendor supply plans, available-to-promise quantities, allocation limits |

**Key parameter definitions**

- **Lead time ($L$):** time from order release at the source to availability for shipment from the receiving location's shelf.
- **Safety stock ($SS$):** the inventory buffer the plan tries to preserve against forecast error and supply variability.
- **Scheduled receipt ($SR$):** a released transfer or purchase order, including in-transit stock, with a committed due date.
- **Review period ($R$):** the interval between planning decisions, which is also the replenishment frequency.

### DRP Calculation Logic

#### The Time-Phased Record

Each item-location pair maintains a time-phased record with these rows:

| Row | Meaning |
| --- | --- |
| Gross Requirements ($GR$) | Forecast and customer demand at a customer-facing node, or downstream releases at an upstream node |
| Scheduled Receipts ($SR$) | Open orders and in-transit stock due in the period |
| Projected On Hand ($POH$) | Expected ending inventory in the period |
| Net Requirements ($NR$) | Shortfall that must be covered to maintain safety stock |
| Planned Order Receipts ($PORec$) | Planned supply arriving in the period |
| Planned Order Releases ($PORel$) | Planned transfer order release dates, offset by lead time |

#### Gross Requirements and Forecast Consumption

At a customer-facing node, gross requirements combine forecast $F_t$ and customer orders $CO_t$. A common convention uses a **demand time fence (DTF)**:

$$GR_t = \begin{cases} CO_t & t \le DTF \\ \max(F_t,\; CO_t) & t > DTF \end{cases}$$

Within the fence, only firm orders count, and the forecast is ignored. Beyond it, orders consume the forecast, which is equivalent to $CO_t + \max(0, F_t - CO_t)$. Exact consumption logic varies by system and configuration.

#### Netting, Inventory Balance, and Offsetting

$$NR_t = \max\left(0,\; GR_t + SS - \left(POH_{t-1} + SR_t\right)\right)$$



$$PORec_t = \left\lceil \frac{NR_t}{Q} \right\rceil \cdot Q$$



$$POH_t = POH_{t-1} + SR_t + PORec_t - GR_t$$



$$PORel_{t-L} = PORec_t$$

Here $Q$ is the order multiple. When $Q = 1$, the rule is lot-for-lot. The first equation says a replenishment is needed in period $t$ only when available stock cannot cover demand while holding the safety stock.

#### Time-Phased Order Point

A traditional **reorder point (ROP)** policy assumes a constant demand rate $d$:

$$ROP = d \cdot L + SS$$

DRP generalizes this into a **time-phased order point (TPOP)**. The order point is a projection rather than a constant, and replenishment is released when projected inventory would otherwise breach the safety stock:

$$POH_{t-1} + SR_t - GR_t < SS \;\Rightarrow\; \text{replenishment required in period } t$$

When the forecast steps up, say from 30 to 40 units per week, the TPOP triggers earlier than a fixed reorder point. A fixed reorder point reacts only after the actual stock level falls to the threshold. The TPOP also accounts for known scheduled receipts and planned events, which a static threshold ignores.

#### Lot Sizing and Transport Rules

DRP lot sizes are driven by logistics units, not setup economics.

| Rule | Logic |
| --- | --- |
| Lot-for-lot | Ship exactly the net requirement |
| Order multiple | Round up to a case, pallet, layer, or container quantity |
| Minimum order quantity | Enforce a floor imposed by the supplier or lane |
| Periodic order quantity | Cover net requirements across several periods to consolidate shipments |
| Full truckload / container | Round or consolidate releases to fill transport capacity |
| Ship-day alignment | Move releases earlier so they fall on valid ship days |

Order rounding creates excess inventory in the receiving node's projected balance. That excess is carried forward and reduces later net requirements.

### Multi-Echelon Explosion

The upstream node's gross requirement is the sum of downstream planned releases that it must supply, plus any direct independent demand it serves.

$$GR_{n,t} = IND_{n,t} + \sum_{d \in D(n)} \alpha_{d,n} \cdot PORel_{d,t}$$

Here:

- $IND_{n,t}$ is the direct customer or forecast demand at node $n$, if any.
- $D(n)$ is the set of downstream nodes sourced from $n$.
- $\alpha_{d,n}$ is the fraction of node $d$'s replenishment sourced from node $n$. For each $d$, the split ratios across its sources sum to 1.

Quantity per parent is 1 because distribution does not change the item. A node with a single source has $\alpha = 1$.

**Cumulative replenishment lead time.** The pipeline from the plant to a given shelf is the sum of lead times along the path:

$$CLT_n = L_n + CLT_{source(n)}$$

A node replenished with 2 weeks of transit from a central warehouse that is itself 2 weeks from the plant sits 4 weeks from the plant, plus the plant's own production or procurement lead time. This is the minimum horizon over which demand must be anticipated.

**Where-used and pegging.** The reverse of explosion traces a requirement at an upstream node back to the downstream demand that generated it. Multilevel pegging links, for example, a plant shipment request to the specific regional DC replenishments behind it. It supports shortage prioritization, customer allocation, and expediting decisions.

### Worked Example

**Assumptions**

- Single item, weekly buckets, weeks 1 to 8.
- Network: Plant supplies the Central Warehouse (CW), and CW supplies DC-East and DC-West. All demand is customer demand at the two DCs.
- No customer demand is served directly from CW.
- Safety stock is applied at each node.

| Parameter | DC-East | DC-West | CW |
| --- | --- | --- | --- |
| Source | CW | CW | Plant |
| Lead time (weeks) | 1 | 2 | 2 |
| Starting on hand | 70 | 50 | 120 |
| Safety stock | 20 | 10 | 30 |
| Order multiple | 50 | 40 | 100 |
| Scheduled receipts | 50 in week 2 | none | none |

Forecast demand (weeks 1 to 8): DC-East = 30, 30, 30, 30, 40, 40, 40, 40. DC-West = 20, 20, 20, 20, 30, 30, 30, 30.

Processing order by network level code: DC-East and DC-West (NLC 0), then CW (NLC 1).

**DC-East (LT = 1, SS = 20, multiple = 50)**

| Row | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Gross Req | 30 | 30 | 30 | 30 | 40 | 40 | 40 | 40 |
| Sched Rec | – | 50 | – | – | – | – | – | – |
| Proj On Hand | 40 | 60 | 30 | 50 | 60 | 20 | 30 | 40 |
| Net Req | – | – | – | 20 | 10 | – | 40 | 30 |
| Planned Rec | – | – | – | 50 | 50 | – | 50 | 50 |
| Planned Rel | – | – | 50 | 50 | – | 50 | 50 | – |

Week 4 is the first period where $30 + 20 - 30 = 20 > 0$, so a shipment is needed. The 20-unit net requirement rounds up to 50.

**DC-West (LT = 2, SS = 10, multiple = 40)**

| Row | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Gross Req | 20 | 20 | 20 | 20 | 30 | 30 | 30 | 30 |
| Proj On Hand | 30 | 10 | 30 | 10 | 20 | 30 | 40 | 10 |
| Net Req | – | – | 20 | – | 30 | 20 | 10 | – |
| Planned Rec | – | – | 40 | – | 40 | 40 | 40 | – |
| Planned Rel | 40 | – | 40 | 40 | 40 | – | – | – |

The week 1 release is a current-period action. A release dated before week 1 would be past due.

**Central Warehouse (LT = 2, SS = 30, multiple = 100)**

Gross requirements are the sum of both DCs' planned releases (with $\alpha = 1$ for each).

| Row | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| From DC-East | – | – | 50 | 50 | – | 50 | 50 | – |
| From DC-West | 40 | – | 40 | 40 | 40 | – | – | – |
| Gross Req | 40 | – | 90 | 90 | 40 | 50 | 50 | – |
| Proj On Hand | 80 | 80 | 90 | 100 | 60 | 110 | 60 | 60 |
| Net Req | – | – | 40 | 30 | – | 20 | – | – |
| Planned Rec | – | – | 100 | 100 | – | 100 | – | – |
| Planned Rel (to Plant) | 100 | 100 | – | 100 | – | – | – | – |

The plant's supply requirement is therefore 100 units in each of weeks 1, 2, and 4, which is 300 units in total.

**Reconciliation checks**

- DC-East: $70 + 50 + 200 - 280 = 40$, which matches the week 8 projected on hand.
- DC-West: $50 + 160 - 200 = 10$, which matches the week 8 projected on hand.
- CW: $120 + 300 - 360 = 60$, which matches the week 8 projected on hand.

**Signal distortion visible in the example**

| Stream | Peak | Average | Peak / Average |
| --- | --- | --- | --- |
| Customer demand (both DCs combined) | 70 | 60.0 | 1.17 |
| CW gross requirements | 90 | 45.0 | 2.00 |
| Plant supply requests | 100 | 37.5 | 2.67 |

Customer demand moves smoothly between 50 and 70 units per week. Order multiples, lead-time offsets, and safety stock rebalancing turn it into a lumpy request upstream. The figures reflect a short horizon and initial inventory drawdown, so they illustrate the mechanism and are not a general estimate.

### Safety Stock and Inventory Positioning

Safety stock protects against forecast error and lead-time variability. For normally distributed demand error and a fixed lead time, a standard approximation is:

$$SS = z \cdot \sigma_d \cdot \sqrt{L + R}$$

where $z$ is the service factor for the target cycle service level, $\sigma_d$ is the standard deviation of per-period forecast error, $L$ is lead time, and $R$ is the review period. With variable lead time (standard deviation $\sigma_L$) and mean demand $\bar d$:

$$SS = z \cdot \sqrt{(L + R)\,\sigma_d^2 + \bar d^2\,\sigma_L^2}$$

These formulas assume independent, roughly normal errors. Real behavior varies with demand patterns, intermittency, and policy.

**Risk pooling.** Holding stock centrally needs less total safety stock than holding it at several DCs. For $n$ identical DCs with independent demand:

$$SS_{central} = \frac{SS_{local\,total}}{\sqrt{n}}$$

**Example:** Four DCs each with $\sigma_d = 20$ units/week, $L + R = 4$ weeks, and $z = 1.645$:

- Local safety stock per DC: $1.645 \times 20 \times 2 = 65.8$. Across four DCs: $263.2$.
- Central safety stock: $\sigma_c = 20 \times \sqrt{4} = 40$, giving $1.645 \times 40 \times 2 = 131.6$.

The central option halves the safety stock, but it lengthens the delivery path to customers. Positioning is therefore a trade-off between inventory cost and response time and transport cost. Basic DRP sets safety stock independently by node. Multi-echelon inventory optimization sets it jointly across nodes.

### Allocation Under Shortage

When the source cannot supply all net requirements, DRP must allocate scarce supply. Simple rules such as first-come-first-served or pro-rata by requirement can leave one location out of stock while another holds surplus.

**Fair share allocation** equalizes projected days of supply (DOS) across locations. For available supply $A$, each location $i$ has on-hand $O_i$ and a demand rate $d_i$:

$$DOS^{*} = \frac{A + \sum_i O_i}{\sum_i d_i}$$



$$a_i = \max\left(0,\; DOS^{*} \cdot d_i - O_i\right)$$

If some $a_i$ would be negative, those locations already hold more than their share. They are removed, and the calculation repeats for the remaining locations with the same $A$.

**Example:** $A = 100$ units. DC-East has $O = 40$ and $d = 35$ per week. DC-West has $O = 10$ and $d = 25$ per week.

- $DOS^{*} = (100 + 50) / 60 = 2.5$ weeks.
- DC-East: $2.5 \times 35 - 40 = 47.5$ units.
- DC-West: $2.5 \times 25 - 10 = 52.5$ units.
- Total allocated: $100$ units. Both locations end at 2.5 weeks of supply.

```mermaid
flowchart TD
    A["Compute net requirements at all DCs for the period"] --> B{"Supply at source sufficient?"}
    B -- Yes --> C["Release planned transfers as calculated"]
    B -- No --> D["Run fair share allocation across DCs"]
    D --> E["Release allocated quantities"]
    E --> F["Flag shortfall to planner and MPS"]
```

### Transportation and Load Building

Planned releases are shipment requirements, not shipments. **Load building** consolidates releases into economical transport loads. This is where DRP connects to transportation planning.

**Trucks required** for a set of planned releases with total weight $W$ and volume $V$, against truck capacities $W_{cap}$ and $V_{cap}$:

$$N_{trucks} = \left\lceil \max\left(\frac{W}{W_{cap}},\; \frac{V}{V_{cap}}\right) \right\rceil$$

**Example:** A release set totals 58 pallets weighing 23,200 kg. A truck holds 24 pallets and 18,000 kg.

- Volume check: $58 / 24 = 2.42$, so 3 trucks. Weight check: $23{,}200 / 18{,}000 = 1.29$, so 2 trucks. The binding constraint is volume, so 3 trucks are needed.
- Utilization: $58 / 72 = 80.6\%$.
- Options: top up to 72 pallets (3 full trucks) at the cost of 14 extra pallets of inventory, or ship 48 pallets (2 full trucks) and defer 10 pallets to the next cycle.

Common load-building adjustments include pulling releases forward to fill a truck, deferring non-urgent releases, mixing items on the same lane, and aligning to ship days. Pulling forward trades inventory holding against freight cost.

### Reference Implementation

The following Python sketch implements network level coding, time-phased netting with order multiples, lead-time offsetting, and upstream explosion for the worked example. It also includes a fair share allocator.

**Example**

```python
import math
from collections import defaultdict

HORIZON = 8  # weekly buckets 1..8

# Network definition: node -> sourcing and policy parameters
NODES = {
    "DC-East": {
        "source": "CW", "lead_time": 1, "on_hand": 70,
        "safety_stock": 20, "multiple": 50,
        "sched_receipts": {2: 50},
        "forecast": {1: 30, 2: 30, 3: 30, 4: 30, 5: 40, 6: 40, 7: 40, 8: 40},
    },
    "DC-West": {
        "source": "CW", "lead_time": 2, "on_hand": 50,
        "safety_stock": 10, "multiple": 40,
        "sched_receipts": {},
        "forecast": {1: 20, 2: 20, 3: 20, 4: 20, 5: 30, 6: 30, 7: 30, 8: 30},
    },
    "CW": {
        "source": "PLANT", "lead_time": 2, "on_hand": 120,
        "safety_stock": 30, "multiple": 100,
        "sched_receipts": {},
        "forecast": {},
    },
}


def network_level_code(node):
    """Longest downstream path to a customer-facing node.
    Note: recurses infinitely on cyclic sourcing; validate the network first."""
    children = [n for n, p in NODES.items() if p["source"] == node]
    if not children:
        return 0
    return 1 + max(network_level_code(c) for c in children)


def run_drp():
    gross = {n: defaultdict(int) for n in NODES}
    for n, p in NODES.items():
        for week, qty in p["forecast"].items():
            gross[n][week] += qty

    plant_gross = defaultdict(int)
    results = {}

    # Ascending NLC: all downstream releases are known before a node is netted
    for node in sorted(NODES, key=network_level_code):
        p = NODES[node]
        poh = p["on_hand"]
        receipts, releases = defaultdict(int), defaultdict(int)

        for week in range(1, HORIZON + 1):
            sr = p["sched_receipts"].get(week, 0)
            net = max(0, gross[node][week] + p["safety_stock"] - (poh + sr))
            if net > 0:
                qty = math.ceil(net / p["multiple"]) * p["multiple"]
                receipts[week] += qty
                releases[week - p["lead_time"]] += qty
            poh = poh + sr + receipts[week] - gross[node][week]

        # Explode releases into the supplying node's gross requirements
        target = gross[p["source"]] if p["source"] in NODES else plant_gross
        for week, qty in releases.items():
            target[max(week, 1)] += qty  # past-due collapses into week 1

        results[node] = {
            "nlc": network_level_code(node),
            "releases": {w: q for w, q in sorted(releases.items()) if q},
        }
    return results, dict(sorted(plant_gross.items()))


def fair_share(available, nodes):
    """nodes: {name: (on_hand, weekly_rate)}. Equalizes days of supply."""
    active, alloc = dict(nodes), {n: 0.0 for n in nodes}
    while active:
        dos = (available + sum(o for o, _ in active.values())) / \
              sum(r for _, r in active.values())
        trial = {n: dos * r - o for n, (o, r) in active.items()}
        negatives = [n for n, a in trial.items() if a < 0]
        if not negatives:
            alloc.update(trial)
            break
        for n in negatives:
            del active[n]
    return alloc


if __name__ == "__main__":
    res, plant = run_drp()
    for node, r in res.items():
        print(f"{node} (NLC {r['nlc']}): releases = {r['releases']}")
        late = [w for w in r["releases"] if w < 1]
        if late:
            print("  WARNING: past-due releases in weeks", late)
    print(f"Plant supply requirement: {plant}")
    print(fair_share(100, {"DC-East": (40, 35), "DC-West": (10, 25)}))
```

**Output**



```
DC-East (NLC 0): releases = {3: 50, 4: 50, 6: 50, 7: 50}
DC-West (NLC 0): releases = {1: 40, 3: 40, 4: 40, 5: 40}
CW (NLC 1): releases = {1: 100, 2: 100, 4: 100}
Plant supply requirement: {1: 100, 2: 100, 4: 100}
{'DC-East': 47.5, 'DC-West': 52.5}
```

This sketch is illustrative. Production systems add calendars, split sourcing, ship-day logic, time fences, load building, multiple items, and capacity checks. Exact behavior varies by product and configuration.

### Outputs and Exception Management

**Primary outputs**

- **Planned transfer orders** by item, source, destination, quantity, and release date.
- **Aggregate supply requirements** passed to plants or vendors, which become independent demand for the MPS or purchasing.
- **Projected inventory profiles** by item and location, usually with days-of-supply and projected stock-out dates.
- **Action messages** on open orders.
- **Pegging data** linking upstream requirements to downstream demand.

**Common action messages**

| Message | Meaning |
| --- | --- |
| Release | A planned transfer has reached its release date |
| Expedite (reschedule in) | An open transfer arrives later than needed |
| De-expedite (reschedule out) | An open transfer arrives earlier than needed |
| Cancel | An open transfer is no longer required |
| Past due | A required release date is earlier than the current date |
| Projected stock-out | Projected on hand falls below zero or below safety stock |

**Performance metrics**

- **Days of supply:** $DOS = \dfrac{POH}{\bar d}$
- **Fill rate:** the share of demand units served from stock without delay.
- **Forecast accuracy:** $MAPE = \dfrac{100}{n}\sum_{t=1}^{n}\dfrac{|A_t - F_t|}{A_t}$ where $A_t$ is actual and $F_t$ is forecast. Forecast bias, the signed average error, is tracked alongside it.
- **Inventory turns:** annual cost of goods sold divided by average inventory.
- **Schedule adherence:** the share of releases shipped and received on time.

### Demand Signal Flow and Tier Dynamics

Each node in a tiered distribution network turns the plan of the node below it into its own order stream. The signal reaching the plant therefore differs from the customer signal in timing and variability.

```mermaid
flowchart LR
    CUST["Customer demand"] -->|"forecast and orders"| DC["Regional DC: DRP"]
    DC -->|"planned transfer releases"| CDC["Central DC: DRP"]
    CDC -->|"aggregate supply requirement"| MPS["Plant MPS"]
    MPS -->|"production plan explodes through BOM"| MRP["MRP"]
    MRP ==>|"purchase and production orders"| SUP["Suppliers"]
    CDC ==>|"product"| DC
    DC ==>|"product"| CUST
```

**The bullwhip effect** is the growth in order variability as signals move upstream:

$$BWE = \frac{Var(O)}{Var(D)}$$

where $O$ is the order stream placed upstream and $D$ is the demand stream received from downstream. A value above 1 indicates amplification. The four classic causes are demand signal processing, order batching, price fluctuation, and rationing and shortage gaming.

For an order-up-to policy with a moving average forecast over $p$ periods and lead time $L$, a well-known lower bound for independent, identically distributed demand is:

$$\frac{Var(O)}{Var(D)} \ge 1 + \frac{2L}{p} + \frac{2L^2}{p^2}$$

For $L = 2$ and $p = 4$, this gives $1 + 1 + 0.5 = 2.5$. Longer lead times and shorter averaging windows both raise the bound.

DRP contributes through three mechanisms, all visible in the worked example:

- **Order multiples and truckload rounding** convert smooth demand into batches.
- **Lead-time offsetting** shifts different downstream releases onto the same upstream week.
- **Aggregation** at the central node adds the lumps of several regions together.

**Mitigation practices**

- Share end-customer demand (point-of-sale or consumption data) with upstream nodes so they plan from the original signal.
- Replenish more often in smaller batches. This generally reduces amplification, although it raises transport and handling cost per unit [Inference].
- Use the same time buckets, calendars, and forecast across nodes.
- Apply vendor-managed inventory or collaborative planning to make requirements visible.
- Give upstream nodes visibility of downstream projected inventory, not only of orders.
- Smooth releases through frozen horizons and firm planned transfers.

### Limitations and Pitfalls

- **Forecast dependence:** projected inventory is only as good as the forecast. Systematic bias propagates through every echelon.
- **Fixed lead times:** real transit times vary with congestion and carrier performance. A single value can be optimistic or conservative.
- **No capacity feasibility:** basic DRP does not check warehouse, labor, dock, or transport capacity. The plan can be infeasible.
- **Independent safety stocks:** setting them node by node can overstate total inventory relative to a multi-echelon approach.
- **Nervousness:** small forecast changes can shift planned releases across several echelons. Time fences, firm planned transfers, and change thresholds reduce this.
- **Inventory accuracy:** unrecorded losses or miscounts at a node cause false availability or false shortages.
- **Cyclic sourcing:** lateral transfers or sourcing loops break the level-code ordering and require explicit handling.
- **Single-source assumption:** split sourcing and dynamic sourcing need explicit split ratios and priorities.

### Extensions and Alternatives

- **Distribution Resource Planning (DRP II):** extends DRP to plan resources such as warehouse space, labor, transportation, and cash.
- **Multi-Echelon Inventory Optimization (MEIO):** sets safety stock jointly across the network to meet service targets at the lowest total inventory.
- **Supply network planning and advanced planning systems:** add constraint-based optimization across plants, lanes, and capacity. Product names for these modules vary by vendor.
- **Demand Driven MRP and Demand Driven DRP:** place strategic buffers at decoupling points and use net flow equations for replenishment. This limits propagation of variability between echelons.
- **Reorder-point and min/max replenishment:** simple pull-based alternatives that suit stable, low-value items.
- **Vendor-managed inventory and collaborative planning, forecasting, and replenishment (CPFR):** share planning data between trading partners.
- **Cross-docking and flow-through distribution:** reduce stocking and shorten pipeline lead time for suitable items.

**Key Points**

- DRP applies MRP's netting and lead-time offsetting to a network of stocking locations.
- Network level coding ensures each node is netted only after all downstream releases are known.
- The upstream gross requirement is the sum of downstream planned releases, weighted by sourcing split ratios.
- Time-phased order points react to known future demand and receipts better than fixed reorder points.
- Order multiples, lead-time offsets, and aggregation reshape smooth customer demand into lumpy upstream requests, which is the mechanism behind the bullwhip effect.
- Fair share allocation equalizes days of supply when upstream supply is short.
- DRP output feeds the plant MPS and MRP, which links distribution planning to manufacturing planning.

**Conclusion**

Distribution Requirements Planning gives a deterministic, time-phased view of inventory and replenishment across a tiered distribution network. Forecasts at customer-facing nodes become planned transfers, those transfers become requirements at upstream nodes, and the chain ends in a supply request on the plant's master schedule. The method's value depends on forecast quality, realistic lead times, accurate inventory records, and visibility of demand across tiers. Where capacity limits, variable transit, or amplification dominate, it is typically combined with constraint-based planning and inventory optimization.

**Related Topics**

- Demand forecasting and forecast consumption logic
- Sales and Operations Planning and policy setting for inventory targets
- Multi-Echelon Inventory Optimization and safety stock placement
- Master Production Schedule development and time fences
- Transportation planning, load building, and lane consolidation
- Vendor-Managed Inventory and consignment models
- Collaborative Planning, Forecasting, and Replenishment (CPFR)
- Demand Driven MRP and decoupling point positioning
- Bullwhip effect measurement and mitigation
- Network design and facility location
- Allocation and available-to-promise logic