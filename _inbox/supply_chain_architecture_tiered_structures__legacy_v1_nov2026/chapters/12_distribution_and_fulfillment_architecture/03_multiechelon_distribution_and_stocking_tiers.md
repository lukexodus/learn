## Multiechelon Distribution and Stocking Tiers


### Overview

A **multiechelon distribution system** holds inventory at more than one layer between the point of supply and the customer. An **echelon** is one such layer, and a **stocking tier** is the role a stocking node plays within it: central, regional, local, or point of use. Here "tier" refers to **stocking** tiers in the distribution network. This is distinct from supplier tiers (Tier 1, Tier 2, Tier 3) in the manufacturing base, which sit upstream of the first stocking node.

Multiechelon design answers four linked questions:

1. How many layers of stock should exist?
2. How many nodes belong in each layer?
3. Which items, and how many units of each, should each tier hold?
4. How are stock, orders, and shortages coordinated between tiers?

Each added tier shortens delivery distance and lets freight consolidate on upstream legs, but it adds handling, pipeline inventory, lead time, and planning complexity. Inventory theory gives guidance through risk pooling, echelon stock accounting, guaranteed-service and stochastic-service models, and allocation rules.

**Key Points**

- Each tier serves a distinct purpose: upstream tiers pool inventory and consolidate inbound freight, and downstream tiers provide speed and local availability.
- Stock should be positioned by item, not uniformly. Fast, predictable items are typically stocked in all tiers, and slow, erratic items are concentrated upstream.
- **Echelon stock** (all stock at a node and downstream of it) is the correct basis for upstream replenishment decisions, because it avoids double counting and hidden shortages.
- Total safety stock falls when lead-time risk is pooled upstream, but only if the upstream tier can respond quickly enough to downstream needs.
- The guaranteed-service model (GSM) and stochastic-service models (Clark-Scarf, METRIC) are the main analytical frameworks. GSM is widely used for fast-moving goods, and METRIC-type models are standard for slow-moving spare parts.
- Coordination mechanisms (allocation, lateral transshipment, emergency shipment, and demand-signal sharing) matter as much as stock levels.
- Designs should be stress-tested for node outages, demand shifts, and bullwhip amplification between tiers.

### Foundational Concepts

#### Terminology

| Term | Definition |
| --- | --- |
| Echelon | A layer of stocking or transfer nodes between supply and customers |
| Stocking tier | The functional role of a node within the network (central, regional, local) |
| Installation stock | Inventory physically on hand at one node |
| Echelon stock | On-hand stock at a node, plus stock in transit to and on hand at all nodes it supplies (directly or indirectly), minus backorders at the final demand points |
| Echelon inventory position | Echelon stock plus quantities on order from the upstream supplier |
| Pipeline stock | Inventory in transit or in processing between nodes |
| Net replenishment time | Time a stage must cover with safety stock after accounting for what its supplier and its own customers allow |
| Service time | Time a stage quotes between receiving a demand and delivering the item |
| Depth | Units of an item held at a node |
| Breadth | Number of distinct items held at a node |
| Forward stocking location (FSL) | A small stock point close to demand for urgent or fast items |
| Lateral transshipment | Stock movement between nodes at the same echelon |
| Emergency shipment | Expedited movement from an upstream node (or bypassing a tier) to cover a shortage |
| Allocation | Rule for dividing scarce upstream stock among downstream nodes |

#### Network Topologies

| Topology | Structure | Typical Setting | Analytical Status |
| --- | --- | --- | --- |
| Serial | Each stage has one supplier and one customer stage | Plant warehouse, then DC, then local depot | Echelon base-stock policies are optimal for the stochastic multiechelon serial system (Clark and Scarf, 1960) |
| Assembly | Several suppliers feed one node | Components feeding an assembly point | Solved by reduction to serial for the standard model (Rosling, 1989) |
| Distribution (divergent) | One node feeds several downstream nodes | Central DC feeding regional DCs | Exact solutions are difficult. Standard approximations use the "balance assumption" for allocation |
| General network | Mixed convergent and divergent flows | Real-world networks | Heuristics, simulation, and guaranteed-service formulations |

```mermaid
flowchart LR
    subgraph SERIAL[Serial system]
        S1[Stage 1] --> S2[Stage 2] --> S3[Stage 3]
    end
    subgraph ASSEMBLY[Assembly system]
        A1[Input A] --> AM[Assembly node]
        A2[Input B] --> AM
    end
    subgraph DIVERGENT[Distribution or divergent system]
        D0[Central DC] --> D1[Regional DC 1]
        D0 --> D2[Regional DC 2]
        D1 --> D11[Local 1a]
        D1 --> D12[Local 1b]
        D2 --> D21[Local 2a]
    end
```

#### Installation Versus Echelon Inventory

Replenishment at an upstream node must reflect all demand it will eventually serve, including stock already pushed downstream. Echelon quantities capture this.

$$IP^{e}_j=\underbrace{I_j+\sum_{i\in D(j)}\big(I_i+T_i\big)-B}_{\text{echelon stock}}+O_j$$

where $I_j$ is on-hand stock at node $j$, $D(j)$ is the set of all nodes downstream of $j$, $T_i$ is stock in transit to node $i$, $B$ is backorders at final demand points, and $O_j$ is the quantity on order from the upstream supplier.

**Example:** A central DC holds 500 units. Two regional DCs hold 200 and 150 units. A further 100 units are in transit to the regionals, customer backorders total 30, and the central DC has 400 units on order from the plant.

- Installation stock at the central DC is 500.
- Echelon stock is $500+200+150+100-30=920$.
- Echelon inventory position is $920+400=1{,}320$.

An order decision based on the central installation stock alone (500) would see a far lower position than the true network position and would over-order.

#### Depth and Breadth

Stock placement has two dimensions. **Breadth** is how many items a node carries, and **depth** is how many units of each. Forward tiers are usually narrow (few items) and deep for those items. Central tiers are broad and shallow per item, because pooled demand needs less safety stock per unit sold.

#### Multiechelon Cost Structure

$$TC=\sum_{k}\Big(F_k+h_k\bar I_k+c^{\text{handle}}_kQ_k\Big)+\sum_{(a,b)}c_{ab}\,x_{ab}+C_{\text{lost}}$$

where $F_k$ is the fixed cost of node $k$, $h_k\bar I_k$ is holding cost on its average inventory, $c^{\text{handle}}_kQ_k$ is handling cost on throughput $Q_k$, $c_{ab}x_{ab}$ is transport cost on the lane from $a$ to $b$, and $C_{\text{lost}}$ is the cost of lost sales or service failure. Adding a tier raises the fixed and handling terms and lowers the transport and lost-sales terms.

### Stocking Tier Architecture

#### Tier Roles

| Tier | Typical Node | Typical Assortment | Typical Delivery Horizon | Replenished From | Typical Transport |
| --- | --- | --- | --- | --- | --- |
| Supply | Plant warehouse or supplier hub | Full output | Not applicable | Production | Not applicable |
| Echelon 1 | Central or national DC | Full assortment | Days to a week | Plants and suppliers | Full truckload, rail, ocean |
| Echelon 2 | Regional DC | Fast and medium movers | One to two days | Central DC | Full truckload, consolidated LTL |
| Echelon 3 | Local depot, forward stocking location, store | Fast movers and urgent items | Same day to next morning | Regional DC | Scheduled routes, LTL, van |
| Echelon 4 | Point of use at the customer (consignment, vending, par level) | Critical consumables and spares | Immediate | Local depot or regional DC | Scheduled replenishment rounds |

Horizons and assortments in the table are typical patterns, and actual values depend on the industry and market.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 470" width="900" height="470" role="img" aria-labelledby="mt1">
<title id="mt1">Multiechelon Stocking Tiers and Flows (svg_diagram)</title>
<rect x="0" y="0" width="900" height="470" fill="#ffffff" stroke="#cbd5e1" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#0f172a">Multiechelon Stocking Tiers and Flows (svg_diagram)</text>

<text x="80" y="58" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="`#0f172a`">Supply</text>

<text x="270" y="58" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="`#0f172a`">Echelon 1</text>

<text x="490" y="58" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="`#0f172a`">Echelon 2</text>

<text x="680" y="58" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="`#0f172a`">Echelon 3</text>

<text x="835" y="58" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="`#0f172a`">Demand</text>

<rect x="20" y="190" width="120" height="60" rx="8" fill="#fef3c7" stroke="#334155" stroke-width="1.5" />
<text x="80" y="217" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Supplier or</text>
<text x="80" y="234" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">plant</text>
<rect x="200" y="190" width="140" height="60" rx="8" fill="#dcfce7" stroke="#334155" stroke-width="1.5" />
<text x="270" y="216" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#0f172a">Central DC</text>
<text x="270" y="234" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#0f172a">full assortment</text>
<rect x="420" y="100" width="140" height="60" rx="8" fill="#e0f2fe" stroke="#334155" stroke-width="1.5" />
<text x="490" y="126" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#0f172a">Regional DC A</text>
<text x="490" y="144" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#0f172a">fast and medium</text>
<rect x="420" y="280" width="140" height="60" rx="8" fill="#e0f2fe" stroke="#334155" stroke-width="1.5" />
<text x="490" y="306" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#0f172a">Regional DC B</text>
<text x="490" y="324" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#0f172a">fast and medium</text>
<rect x="620" y="70" width="120" height="40" rx="8" fill="#ede9fe" stroke="#334155" stroke-width="1.5" />
<text x="680" y="95" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Local stock A1</text>
<rect x="620" y="135" width="120" height="40" rx="8" fill="#ede9fe" stroke="#334155" stroke-width="1.5" />
<text x="680" y="160" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Local stock A2</text>
<rect x="620" y="265" width="120" height="40" rx="8" fill="#ede9fe" stroke="#334155" stroke-width="1.5" />
<text x="680" y="290" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Local stock B1</text>
<rect x="620" y="330" width="120" height="40" rx="8" fill="#ede9fe" stroke="#334155" stroke-width="1.5" />
<text x="680" y="355" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Local stock B2</text>
<rect x="790" y="190" width="90" height="60" rx="8" fill="#fee2e2" stroke="#334155" stroke-width="1.5" />
<text x="835" y="225" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Customers</text>
<line x1="140" y1="220" x2="196" y2="220" stroke="#334155" stroke-width="2" marker-end="url(#m1)" />
<line x1="340" y1="205" x2="416" y2="140" stroke="#334155" stroke-width="2" marker-end="url(#m1)" />
<line x1="340" y1="235" x2="416" y2="300" stroke="#334155" stroke-width="2" marker-end="url(#m1)" />
<line x1="560" y1="120" x2="616" y2="92" stroke="#334155" stroke-width="2" marker-end="url(#m1)" />
<line x1="560" y1="142" x2="616" y2="155" stroke="#334155" stroke-width="2" marker-end="url(#m1)" />
<line x1="560" y1="298" x2="616" y2="285" stroke="#334155" stroke-width="2" marker-end="url(#m1)" />
<line x1="560" y1="320" x2="616" y2="350" stroke="#334155" stroke-width="2" marker-end="url(#m1)" />
<line x1="740" y1="90" x2="786" y2="200" stroke="#334155" stroke-width="2" marker-end="url(#m1)" />
<line x1="740" y1="155" x2="786" y2="212" stroke="#334155" stroke-width="2" marker-end="url(#m1)" />
<line x1="740" y1="285" x2="786" y2="230" stroke="#334155" stroke-width="2" marker-end="url(#m1)" />
<line x1="740" y1="350" x2="786" y2="242" stroke="#334155" stroke-width="2" marker-end="url(#m1)" />
<line x1="490" y1="162" x2="490" y2="278" stroke="#0f766e" stroke-width="2" stroke-dasharray="6 4" marker-start="url(#m2)" marker-end="url(#m2)" />
<text x="500" y="224" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#0f766e">Lateral transshipment</text>
<path d="M 270 250 L 270 415 L 835 415 L 835 254" fill="none" stroke="#9a3412" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#m3)" />
<text x="552" y="407" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#9a3412">Emergency shipment from an upstream tier</text>
<line x1="30" y1="448" x2="70" y2="448" stroke="#334155" stroke-width="2" />
<text x="78" y="452" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Replenishment and delivery flow</text>
<line x1="320" y1="448" x2="360" y2="448" stroke="#0f766e" stroke-width="2" stroke-dasharray="6 4" />
<text x="368" y="452" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Lateral transshipment</text>
<line x1="560" y1="448" x2="600" y2="448" stroke="#9a3412" stroke-width="2" stroke-dasharray="6 4" />
<text x="608" y="452" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Emergency shipment</text>
</svg>

#### Push-Pull Boundary Across Tiers

The **push-pull boundary** (closely related to the **customer order decoupling point**) marks where forecast-driven flow becomes order-driven flow. A common arrangement is:

- **Push** from plants to the central DC, and often from the central DC to regional DCs, using forecasts and allocation.
- **Pull** from local stock points to regional DCs, triggered by consumption through reorder points, min-max levels, or kanban-type signals.

Moving the boundary downstream raises responsiveness but needs more downstream stock and better forecasts. Moving it upstream lowers inventory risk and lengthens customer lead time.

#### Choosing the Number of Tiers

Each tier changes end-to-end lead time and pipeline inventory. Pipeline stock for a flow of $\lambda$ units per day is:

$$I_{\text{pipe}}=\lambda\sum_{k}\big(T^{\text{transit}}_k+T^{\text{dwell}}_k\big)$$

**Example:** A flow of 1,000 units per day passes through a regional tier that adds 2 days of transit and dwell. Removing that tier cuts pipeline stock by $1000\times2=2{,}000$ units. At a unit value of $30 and a 20\% annual holding rate, the saving is $2000\times30\times0.20=\$12{,}000$ per year. The saving is weighed against the extra transport cost and slower service of serving the same customers from further away.

#### Number of Nodes in a Tier

A first-pass bound for the node count needed to cover a market of area $A$ within a service radius $r$ is:

$$n\ge\frac{A}{\pi r^2},\qquad n\approx1.21\cdot\frac{A}{\pi r^2}\ \text{(hexagonal covering of a uniform plane)}$$

**Example:** A market of 300,000 km² requires delivery within 150 km. The bound is $300000/(\pi\times150^2)\approx4.24$, and the hexagonal covering estimate is about 5.1, so six nodes. Real geography, roads, and demand clustering usually raise this, so the figure is a screening heuristic only.

### Inventory Theory for Multiechelon Systems

#### Risk Pooling Across Tiers

The **square-root law of pooling** states that combining $n$ independent demands, each with standard deviation $\sigma$, produces a pooled standard deviation of $\sqrt{n}\,\sigma$ rather than $n\sigma$. With correlation $\rho$ between equal-variance demands:

$$\sigma_{\text{pooled}}=\sigma\sqrt{n+n(n-1)\rho}$$

In a two-tier system, the central tier pools demand from all regions over the long upstream lead time, and each regional tier covers only the short central-to-regional lead time.

**Example:** Four regions each have weekly demand with standard deviation 100. The supplier-to-central lead time is 3 weeks, the central-to-regional lead time is 1 week, and $z=1.65$.

- Without a central stocking tier, each region covers $3+1=4$ weeks: $SS=1.65\times100\times\sqrt4=330$ per region, or 1,320 in total.
- With a central tier, regions cover 1 week: $1.65\times100\times1=165$ each, or 660 in total.
- The central tier covers 3 weeks of pooled demand with $\sigma_c=100\sqrt4=200$: $SS_c=1.65\times200\times\sqrt3\approx572$.
- The two-tier total is $660+572=1{,}232$ units, about 7% lower than 1,320.

Positive correlation between regions reduces the benefit. The central tier also adds handling and pipeline, so the gain must exceed those costs.

#### Variability Seen by Upstream Tiers

Upstream nodes do not see end-customer demand. They see the replenishment orders of downstream nodes, which are lumpier. This is the **bullwhip effect**. For a single stage with lead time $L$, a $p$-period moving-average forecast, and independent identically distributed demand, a lower bound on order variance relative to demand variance is (Chen, Drezner, Ryan, and Simchi-Levi, 2000):

$$\frac{\text{Var}(q)}{\text{Var}(D)}\ge1+\frac{2L}{p}+\frac{2L^2}{p^2}$$

**Example:** With $L=2$ and $p=4$ the ratio is at least $1+1+0.5=2.5$. Across two similar echelons, the simplified model compounds to about $2.5^2=6.25$. Sharing downstream consumption data with upstream tiers, shortening lead times, and using echelon-based ordering reduce the amplification. Real systems vary with policy and demand pattern.

#### Echelon Base-Stock Policies

Clark and Scarf (1960) showed that for a serial multiechelon system, an **echelon base-stock policy** is optimal. Each stage $k$ orders up to a target $S^e_k$ based on its echelon inventory position:

$$\text{order quantity}=\max\big(0,\ S^e_k-IP^e_k\big)$$

The costs use **echelon holding cost**, the holding cost of the value added at that stage:

$$e_k=h_k-h_{u(k)}$$

where $h_k$ is the installation holding cost per unit at stage $k$ and $u(k)$ is the immediate upstream stage.

**Example:** A product is valued at $40 at the central DC, $42 at the regional DC (after transport and handling), and $46 at the local tier. With a 20\% holding rate, installation costs are $8.00, $8.40, and $9.20 per unit-year. Echelon costs are $8.00, $0.40 (that is, $8.40-8.00$), and $0.80 (that is, $9.20-8.40$). Holding a unit one tier further downstream costs little more than holding it upstream, but it commits that unit to a location and removes the flexibility to reroute it.

For divergent systems, exact optimal policies are not generally available. A standard approach is the **balance assumption** (Eppen and Schrage, 1981; Federgruen and Zipkin, 1984), which presumes the upstream node can allocate stock so that downstream nodes stay balanced. Policies derived this way are approximations.

#### Guaranteed-Service Model (GSM)

The **guaranteed-service model** (Simpson, 1958; Graves and Willems, 2000, for tree networks) assumes demand is bounded and that each stage quotes a deterministic service time to its downstream customer. For stage $k$:

- $SI_k$ is the inbound service time from its supplier.
- $T_k$ is its own processing or transit time.
- $S_k$ is the outbound service time it quotes downstream.

The net replenishment time and safety stock are:

$$\tau_k=SI_k+T_k-S_k\ \ge0,\qquad SS_k=z\,\sigma_k\sqrt{\tau_k}$$

The optimization chooses the service times $S_k$ to minimize total holding cost subject to $SI_k=S_{u(k)}$ and the customer service promise:

$$\min\ \sum_k h_k\,z\,\sigma_k\sqrt{\tau_k}\quad\text{subject to}\quad S_k\le SI_k+T_k,\ \ S_N=S^{\text{customer}}$$

The objective is concave in the service times, so optimal solutions sit at extreme points. Depending on cost ratios, safety stock may be concentrated at a few strategic decoupling stages or spread across all stages.

**Example:** A serial system has three stages: central DC, regional DC, and local node. Processing and transit times are $T=(4,2,1)$ days, installation holding costs are $h=(4,8,20)$ per unit-year, the supplier quotes $SI_1=2$ days, customers are promised $S_3=0$, demand has $\sigma=100$ units per day, and $z=1.65$.

- Net replenishment times are $\tau_1=6-S_1$, $\tau_2=S_1+2-S_2$, and $\tau_3=S_2+1$.
- Holding stock at every stage ($S=(0,0,0)$) gives $\tau=(6,2,1)$, safety stocks of about 404, 233, and 165 units, and a cost of about $6,783 per year.
- Holding stock only at the local node ($S=(6,8,0)$) gives $\tau=(0,0,9)$, 495 units at the local node, and a cost of $9,900 per year.
- Holding at central and local nodes only ($S=(0,2,0)$) gives about 404 and 286 units and a cost of about $7,332 per year.

When holding costs rise steeply downstream, as here, the model prefers stock at every stage because upstream stock is cheap. Re-running with holding costs of $(20,24,30)$ moves the optimum to $S=(6,8,0)$ and concentrates all 495 units at the local tier.

The script below enumerates integer service times for this example.

```python
import math

Z, SIGMA = 1.65, 100.0      # service factor and daily demand standard deviation (units)
T = [4, 2, 1]               # processing or transit time of central, regional, local stage (days)
H = [4.0, 8.0, 20.0]        # installation holding cost per unit-year
SI_SUPPLIER = 2             # service time quoted by the supplier to the central DC (days)
S_CUSTOMER = 0              # service time promised to customers (days)


def evaluate(S):
    """S = quoted service times [S1, S2, S3]. Returns (tau, safety stocks, cost) or None."""
    SI = [SI_SUPPLIER, S[0], S[1]]
    tau = [SI[k] + T[k] - S[k] for k in range(3)]
    if min(tau) < 0:
        return None
    ss = [Z * SIGMA * math.sqrt(t) for t in tau]
    cost = sum(h * s for h, s in zip(H, ss))
    return tau, ss, cost


best = None
for s1 in range(SI_SUPPLIER + T[0] + 1):
    for s2 in range(21):
        S = [s1, s2, S_CUSTOMER]
        r = evaluate(S)
        if r and (best is None or r[2] < best[1][2]):
            best = (S, r)


def show(label, S, r):
    tau, ss, cost = r
    print(f"{label}: S={S} tau={tau} SS={[round(x) for x in ss]} cost=${cost:,.0f}")


show("Optimal", *best)
for label, S in [("Stock at all stages", [0, 0, 0]),
                 ("Stock at local only", [6, 8, 0]),
                 ("Stock at central and local", [0, 2, 0])]:
    show(label, S, evaluate(S))
```

**Output**

```text
Optimal: S=[0, 0, 0] tau=[6, 2, 1] SS=[404, 233, 165] cost=$6,783
Stock at all stages: S=[0, 0, 0] tau=[6, 2, 1] SS=[404, 233, 165] cost=$6,783
Stock at local only: S=[6, 8, 0] tau=[0, 0, 9] SS=[0, 0, 495] cost=$9,900
Stock at central and local: S=[0, 2, 0] tau=[6, 0, 3] SS=[404, 0, 286] cost=$7,332
```

GSM assumes bounded demand, no capacity limits, and deterministic service times, and real systems may deviate from these assumptions. Production tools use tree-structured algorithms for general networks.

#### Stochastic-Service Models and Slow-Moving Items

For slow-moving, high-value items, demand is sparse and best described by a Poisson process, and one-for-one ordering (base-stock policy with $S$ units) is common. If lead-time demand $X$ is Poisson with mean $\mu$, then:

$$E[(S-X)^+]=\text{expected on-hand},\qquad E[(X-S)^+]=\mu-S+E[(S-X)^+]=\text{expected backorders}$$

The fraction of demand met from stock is approximately $1-E[(X-S)^+]/\mu$.

**Example:** A part has lead-time demand with $\mu=0.5$ units.

| Base stock $S$ | Expected on-hand | Expected backorders | Fill rate |
| --- | --- | --- | --- |
| 0 | 0 | 0.500 | 0.0% |
| 1 | 0.607 | 0.107 | 78.7% |
| 2 | 1.516 | 0.016 | 96.7% |
| 3 | 2.502 | 0.002 | 99.6% |

Going from 1 to 2 units adds about 0.91 units of expected on-hand stock and raises the fill rate by about 18 points. Going from 2 to 3 adds about 0.99 units of stock for under 3 points. Stocking depth has strongly diminishing returns for sparse demand.

#### METRIC for Multiechelon Spare Parts

The **METRIC** model (Sherbrooke, 1968) is the classic two-echelon model for repairable and consumable spare parts with a central depot and several bases. Its key steps are:

1. The depot sees total demand $\lambda_0=\sum_j\lambda_j$. Its expected backorders $EBO_0(s_0)$ follow from a Poisson pipeline with mean $\lambda_0T_0$.
2. Each unit of depot backorder delays resupply. The expected delay per demand is $\delta=EBO_0(s_0)/\lambda_0$ (Little's law).
3. At base $j$ the mean pipeline is $\lambda_j\,(T_j+\delta)$, and base backorders $EBO_j(s_j)$ follow from that mean.
4. A greedy marginal-analysis algorithm adds stock units, at the depot or at bases, where backorder reduction per dollar is greatest, subject to a budget.

**Example:** Three bases each have demand $\lambda_j=2$ per year, so $\lambda_0=6$. The depot resupply time is 0.25 year, giving a depot pipeline mean of $6\times0.25=1.5$. The depot-to-base time is $T_j=0.02$ year.

- With depot stock $s_0=2$, $EBO_0=1.5-2+0.781=0.281$, and $\delta=0.281/6\approx0.047$ year (about 17 days).
- Base pipeline mean is $2\times(0.02+0.047)=0.134$. With $s_j=1$, $EBO_j=0.134-1+e^{-0.134}\approx0.0085$.
- With no depot stock, $\delta=1.5/6=0.25$ year and the base pipeline mean is $2\times(0.02+0.25)=0.54$, giving $EBO_j=0.54-1+e^{-0.54}\approx0.123$.

Holding two units at the depot cuts expected backorders at each base by a factor of about 14. This is a depot-and-base effect that single-node analysis would miss. METRIC uses a mean-based Poisson approximation. Later refinements such as VARI-METRIC (Graves, 1985; Sherbrooke, 1986) use a negative binomial approximation to account for pipeline variance.

#### Model Comparison

| Model | Demand Assumption | Service Concept | Typical Use |
| --- | --- | --- | --- |
| Clark-Scarf echelon base-stock | Stochastic, serial structure | Expected cost with backorder penalty | Theoretical benchmark, serial chains |
| Guaranteed-service model | Bounded demand | Deterministic service times between stages | Fast-moving goods, large networks, practical MEIO engines |
| Stochastic-service MEIO | Stochastic | Service from stock with random delay | Moderate-volume goods with service-level targets |
| METRIC family | Poisson, sparse | Backorders and fill rate | Spare parts, repairables, slow movers |
| Simulation | Any | Any | Validation and policy testing |

### Stocking Policy by Tier

#### Assigning Items to Tiers

Stocking decisions are made per item, using velocity, variability, value, size, shelf life, and criticality.

| Segment | Characteristics | Typical Stocking Pattern |
| --- | --- | --- |
| Fast, stable (AX) | High volume, predictable | All tiers, local depth sized to variability |
| Fast, variable (AY, AZ) | High volume, erratic | Regional depth plus central buffer, forward stock for top lines |
| Medium (B) | Moderate volume | Central and regional tiers |
| Slow, low value (C) | Low volume | Central, or central plus a few regional nodes |
| Slow, critical, high value | Sparse, high cost of stockout | Central stock, one-for-one depth, emergency shipment arrangements |
| Bulky, perishable, or customized | Handling constraints | Special flows (direct, local, or build to order) |

**Example:** A distributor stocks 10,000 SKUs. The top 800 (8%) account for 70% of lines and are stocked in all three tiers. The next 2,200 SKUs are stocked in the central DC and two regional DCs. The remaining 7,000 slow movers are stocked only at the central DC and shipped by expedited parcel.

```mermaid
flowchart TD
    A[SKU or part family] --> B{Annual demand at node above local threshold?}
    B -- Yes --> C{Demand variability and lead time manageable?}
    C -- Yes --> D[Stock at local tier with base-stock or min-max]
    C -- No --> E[Stock at regional tier and serve local by short transfer]
    B -- No --> F{Stockout cost very high or part critical?}
    F -- Yes --> G[Central stock, one-for-one depth, emergency shipment plan]
    F -- No --> H[Central stock only and ship on demand]
```

#### Local Stocking Break-Even

Stocking an item at a forward node is justified when the avoided service cost exceeds the cost of holding it there:

$$\lambda_j\,\Delta c>h\,\bar I_j+c^{\text{fix}}$$

where $\lambda_j$ is annual demand at the node, $\Delta c$ is the cost saved per unit by serving from the forward node (for example avoided expedited freight and lost-sale risk), $h$ is the annual holding cost per unit of inventory, $\bar I_j$ is average units held, and $c^{\text{fix}}$ is the annual fixed cost of carrying the SKU at the node (slotting, counting, administration).

**Example (illustrative values):** $\Delta c=\$6$ per unit, average stock is 4 units at a unit value of $30 with a 25% holding rate, so $h\bar I_j=4\times30\times0.25=\$30$, and the fixed cost is $200. The break-even demand is $(30+200)/6\approx38$ units per year.

- At 120 units per year, savings of $720 exceed the $230 cost, so the item is stocked locally.
- At 20 units per year, savings of $120 are below the $230 cost, so the item is served from upstream.

This assumes average stock is constant. In practice, depth rises with demand.

#### Allocation of Scarce Upstream Stock

When the upstream node cannot fill all downstream replenishment requests, allocation rules decide who gets what.

| Rule | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Proportional to requests | Fill each order by the same percentage | Simple | Rewards order inflation |
| Proportional to historical share | Fill by past demand shares | Resists gaming | Ignores current imbalances |
| Fair share or days-of-supply balancing | Equalize post-allocation coverage across nodes | Reduces regional stockouts | Needs accurate demand and stock data |
| Priority by criticality or contract | Serve designated customers or items first | Protects key service | May starve other nodes |

The fair-share rule allocates to node $j$:

$$x_j=d_j\cdot\frac{I_0+\sum_i I_i}{\sum_i d_i}-I_j\quad(\text{set to 0 if negative, then re-solve})$$

where $d_j$ is demand rate at node $j$, $I_j$ is its on-hand stock, and $I_0$ is the stock available to allocate.

**Example:** The central DC has 600 units to allocate. Regional on-hand stocks are 100, 50, and 250 units, with weekly demands of 200, 100, and 150. Total stock is $600+400=1000$ and total demand is 450 per week, so the common coverage target is $1000/450\approx2.22$ weeks.

- Region 1 target: $2.22\times200=444$, so allocate $444-100=344$.
- Region 2 target: $2.22\times100=222$, so allocate $222-50=172$.
- Region 3 target: $2.22\times150=333$, so allocate $333-250=83$ (rounded to 84 so the total is 600).

All three regions end with about 2.2 weeks of cover.

#### Lateral Transshipment and Emergency Shipment

**Lateral transshipment** moves stock between nodes of the same echelon to correct imbalances after demand has been realized. It acts like partial pooling without adding a tier. A simple decision rule is to transship one unit from donor $i$ to receiver $j$ when:

$$\Delta P_j\cdot p-\Delta P_i\cdot p-c^{\text{lat}}>0$$

where $\Delta P_j$ is the reduction in stockout probability at the receiver, $\Delta P_i$ is the increase in stockout probability at the donor, $p$ is the shortage penalty per unit, and $c^{\text{lat}}$ is the transfer cost.

**Example:** A shortage costs $30 per unit. A transfer cuts the receiver's stockout probability by 0.40, raises the donor's by 0.08, and costs $5. Net benefit is $0.40\times30-0.08\times30-5=\$4.60$, so the transfer is worthwhile.

**Emergency shipments** from an upstream tier (or directly from the central DC to the customer) cover urgent shortages at premium cost. They are most valuable for high-cost-of-stockout items with low forward stock.

#### Postponement Across Tiers

**Postponement** delays product differentiation (labeling, packaging, configuration) until the downstream tier. Generic stock is held upstream, where pooling is strongest, and variants are finalized close to the customer. This reduces total safety stock and obsolescence risk.

**Example:** Instead of holding 12 country-specific variants in each of four regions (48 stocked variants), a manufacturer holds one generic item at the central DC and finalizes variants at regional value-added stations on demand.

### Replenishment Planning and Coordination

#### Distribution Requirements Planning

**Distribution requirements planning (DRP)** nets requirements by time period at each stocking node. The planned order releases of a downstream node become dependent gross requirements for its supplying node.

$$NR_t=\max\big(0,\ GR_t+SS-(PAB_{t-1}+SR_t)\big)$$

where $GR_t$ is gross requirement, $SS$ is safety stock, $PAB_{t-1}$ is projected available balance from the prior period, and $SR_t$ is scheduled receipts.

**Example:** A regional DC begins with 500 units, holds safety stock of 100, has a lot size of 400, and a replenishment lead time of 1 week.

| Week | 1 | 2 | 3 | 4 |
| --- | --- | --- | --- | --- |
| Gross requirement | 300 | 300 | 400 | 300 |
| Net requirement | 0 | 200 | 200 | 100 |
| Planned receipt | 0 | 400 | 400 | 400 |
| Projected available balance (end of week) | 200 | 300 | 300 | 400 |
| Planned order release | 400 | 400 | 400 | beyond horizon |

The planned order releases for weeks 1 to 3 become gross requirements at the central DC, added to those from other regions.

#### Review Periods and Nesting

Review intervals between tiers should nest. For example, the central DC reviews weekly, regional DCs review daily, and local nodes replenish by continuous signal. Lot sizes at upstream tiers are often set as integer multiples of downstream cycles, and **power-of-two policies** (Roundy) are a widely used practical rule for coordinating reorder intervals across echelons with known cost-effectiveness bounds.

#### Transport Economies Between Tiers

The economic order quantity governs replenishment between tiers:

$$Q^*=\sqrt{\frac{2DS}{H}}$$

where $D$ is annual demand, $S$ is cost per replenishment (for example, a truck), and $H$ is annual holding cost per unit.

**Example:** $D=100{,}000$, $S=\$300$, and $H=\$6$ give $Q^*=\sqrt{10{,}000{,}000}\approx3{,}162$ units, about 32 replenishments per year or one every 11.5 days. A cheaper or consolidated transport option lowers $S$, which shrinks $Q^*$ and enables more frequent, smaller replenishments.

#### Demand Signal Sharing

Providing downstream consumption data (point-of-sale, withdrawals, or shipment data) to upstream tiers reduces bullwhip and improves upstream forecasts. Useful practices include shared dashboards of echelon stock, consumption-based replenishment, and order validation against actual consumption.

### Information Systems and Data

| Function | Typical System | Role |
| --- | --- | --- |
| Multiechelon inventory optimization (MEIO) | Planning engine | Sets target stock by item and tier |
| Demand planning and S&OP | Forecasting and consensus platform | Forecasts by node and tier |
| DRP and replenishment | Planning module | Time-phased netting and planned orders |
| Order management (OMS or DOM) | Orchestration | Sources orders to the best tier and node |
| WMS | Warehouse control | Node-level stock, receiving, picking |
| TMS | Transport planning | Lane scheduling, consolidation, emergency routing |
| Visibility and control tower | Event platform | Echelon inventory visibility and exception alerts |
| Master data | Product, location, network data | Single definition of nodes, lead times, and parameters |

Common electronic messages include ANSI X12 846 (inventory inquiry and advice), 852 (product activity data), 856 (ship notice), 940 and 945 (warehouse shipping order and advice), and 830 and 862 (planning and shipping schedules). UN/EDIFACT equivalents include INVRPT (inventory report), SLSRPT (sales data report), DESADV, and DELFOR. Usage varies by trading partner.

#### Example Echelon Inventory Position Message

The payload below is illustrative.

```json
{
  "messageType": "ECHELON_INVENTORY_POSITION",
  "sku": "SKU-100234",
  "asOf": "2026-11-05T06:00:00Z",
  "node": "CDC-CENTRAL",
  "installationOnHand": 500,
  "downstream": [
    { "node": "RDC-NORTH", "onHand": 200, "inTransit": 60 },
    { "node": "RDC-SOUTH", "onHand": 150, "inTransit": 40 }
  ],
  "customerBackorders": 30,
  "onOrderFromSupplier": 400,
  "echelonStock": 920,
  "echelonInventoryPosition": 1320,
  "orderUpToLevel": 1500,
  "recommendedOrderQty": 180
}
```

### Performance Metrics

| Metric | Definition | Purpose |
| --- | --- | --- |
| Fill rate by tier | Share of demand met from stock at that tier | Service by layer |
| Echelon fill rate | Share of demand met from the nearest available tier within the promised time | End-to-end service |
| Inventory turns by tier | Cost of goods sold divided by average inventory at the tier | Capital efficiency |
| Days of supply by tier | On-hand stock divided by daily demand | Coverage and balance |
| Forward inventory share | Inventory at forward tiers divided by total network inventory | Placement posture |
| Pipeline ratio | Pipeline stock divided by total inventory | Lead-time burden |
| Lateral and emergency share | Orders served by lateral or emergency moves divided by total orders | Stock placement quality |
| Allocation fairness | Dispersion of days of supply across nodes after allocation | Balance |
| Replenishment lead-time adherence | Actual versus planned inter-tier lead time | Reliability |
| Stockout rate by tier | Share of order lines or periods with stockouts | Risk indicator |
| Cost to serve | Total fulfillment cost per order or unit | Profitability |
| Dead stock rate | Share of inventory with no demand in a defined period | Obsolescence |

Key formulas:

$$\text{Days of supply}=\frac{\bar I}{d},\qquad \text{Forward share}=\frac{I_{\text{forward}}}{I_{\text{total}}}$$



$$\text{Cost to serve}=\frac{C_{\text{fac}}+C_{\text{inv}}+C_{\text{trans}}+C_{\text{handle}}}{N_{\text{orders}}}$$

### Risk and Resilience

#### Exposure by Tier

| Tier | Principal Exposure | Mitigation |
| --- | --- | --- |
| Central DC | Single-site outage affecting all downstream tiers | Backup site, strategic stock at regions, cross-training and cyber protection |
| Regional DC | Regional shock (weather, labor, lane failure) | Lateral transshipment, mutual backup between regions, alternate carriers |
| Local node | Small buffers, space limits, stock inaccuracy | Frequent replenishment, cycle counting, emergency shipping |
| Inter-tier lanes | Carrier failure, congestion, border delay | Dual carriers, alternate modes, buffer in transit time |
| Information layer | Data delays or errors causing wrong allocation | Event monitoring, fallback manual rules |

**Time-to-Recover (TTR)** is the time a node takes to resume function after a disruption, and **Time-to-Survive (TTS)** is how long the network can keep serving demand without that node. Risk concentrates where TTR exceeds TTS.

**Example:** A central DC outage is expected to last 20 days. Regional and local tiers together hold about 12 days of cover for the affected items, so the gap is 8 days. Options include pre-positioned strategic stock to extend TTS, direct plant-to-region shipments to shorten effective TTR, or a standby third-party warehouse.

#### Resilience Design Practices

- Hold strategic buffers for single-source or long-lead items at tiers that cannot be bypassed.
- Maintain alternate replenishment paths so regions can be served by another node or directly from the supplier.
- Test GSM and simulation models with node-outage and demand-surge scenarios, since deterministic service times can understate real disruption.
- Monitor inter-tier lead-time variability, since it often drives safety stock more than demand variability.

### Governance and Ownership

| Model | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Owned network | Company owns and operates all tiers | Control and customization | Capital and fixed cost |
| Third-party logistics (3PL) | Provider operates nodes under contract | Flexibility and variable cost | Less control, contract dependence |
| Hybrid | Owned central tier, 3PL regional or local tiers | Balance of control and flexibility | Interface complexity |
| Consignment or vendor-managed stock at point of use | Supplier owns stock held at the customer site | Customer capital relief, high availability | Data-sharing and title tracking needs |

**Governance elements:**

- **Internal service agreements** between tiers (for example, central DC commits to regional fill rate and delivery time).
- **Allocation policy** published in advance, including shortage rules and priority tiers.
- **Transfer pricing and title** rules at each tier boundary.
- **Parameter ownership:** who sets and reviews target stock levels, lead times, and service times.
- **Exception rules** for lateral and emergency moves, including who approves and who pays.

### Implementation Roadmap

1. **Define service promises and constraints:** delivery times, fill rates, capital limits, and risk tolerance.
2. **Gather data:** demand by SKU and location, lead times and their variability, lane costs, facility costs, and node capacities.
3. **Segment items and customers** by velocity, variability, value, and criticality.
4. **Design the tier structure:** number of echelons and nodes using location and coverage analysis.
5. **Set stocking policies:** choose which items stock at which tier, then set depth using MEIO, GSM, or METRIC-type models.
6. **Define coordination rules:** allocation, lateral transshipment, emergency shipment, and review nesting.
7. **Simulate and stress-test:** run demand variation, outage, and lead-time disruption scenarios.
8. **Integrate systems:** DRP, WMS, TMS, and visibility tools with shared master data.
9. **Pilot:** start with one region or product family, with extra buffers and daily review.
10. **Scale and govern:** extend rollout, review parameters regularly, and manage exceptions.
11. **Recalibrate periodically:** update lead times, demand distributions, and service targets as conditions change.

### Failure Modes and Troubleshooting

| Symptom | Likely Cause | Typical Remedy |
| --- | --- | --- |
| Stockouts at local tiers while central stock is high | Stock in the wrong tier, slow downstream replenishment | Rebalance placement, shorten inter-tier lead time, forward-position fast items |
| Excess stock at several nodes with stockouts elsewhere | Static allocation, lack of lateral moves | Fair-share allocation, lateral transshipment rules |
| Upstream order volatility much higher than end demand | Bullwhip effect, batching, poor visibility | Share consumption data, use echelon-based ordering, smooth order releases |
| Safety stock too high at every tier | Parameters set node by node, no joint optimization | Apply MEIO or GSM, review service times between tiers |
| Central DC double counts or over-orders | Ordering on installation stock | Use echelon inventory position |
| Safety stock insufficient despite policy | Lead-time variability ignored | Include lead-time variance in safety stock, improve inbound reliability |
| Frequent emergency shipments | Stock too thin for critical items, forecast errors | Raise depth for critical items, improve forecasts |
| Dead stock at forward nodes | Over-stocking slow items locally | Apply stocking thresholds, redeploy or centralize slow items |
| Allocation disputes between regions | Opaque rules | Publish allocation policy and metrics |
| Model results not matching reality | Assumptions (bounded demand, deterministic service) violated | Validate by simulation, adjust service time guard bands |
| Added tier increases total cost | Extra handling and pipeline outweigh benefits | Reassess tier count with total-cost analysis |

### Applications Beyond Retail and Consumer Goods

- **Spare parts and aftermarket service:** METRIC-type models set stock at central depots, regional depots, and field stocking locations for repairables and low-demand parts.
- **Pharmaceuticals and healthcare:** central and regional distribution with hospital par levels, controlled by storage and cold-chain rules and expiry management.
- **Automotive aftermarket:** central parts DC, regional distribution centers, and local dealer or warehouse stock, with emergency shipment for urgent repairs.
- **Industrial distribution and MRO:** wide catalogs with fast movers at branches and slow items centralized.
- **Electronics and technology services:** global spare parts depots feeding regional hubs and field engineers.
- **Energy and utilities:** strategic spares held centrally with regional depots for common items.
- **Defense and humanitarian logistics:** pre-positioned regional stock with forward nodes, balancing readiness against cost.
- **Retail and grocery:** central DCs feeding regional DCs and stores, with store-level replenishment using sales data.

### Emerging Practices

- **Wider adoption of MEIO engines** based on guaranteed-service and stochastic-service models, integrated with planning systems [Inference: reported inventory reductions vary widely by baseline quality and data].
- **Probabilistic and machine learning demand sensing** that feed distributions, not point forecasts, into stock calculations [Speculation: benefits depend on data quality and integration].
- **Digital twins of the distribution network** for testing tier structure, stock policy, and disruptions before execution.
- **Dynamic stock positioning:** periodic rebalancing of stock between tiers using near-real-time demand and inventory data.
- **Shared and pooled inventory** across companies or business units at common regional or local nodes.
- **Micro-fulfillment and urban forward nodes** as an additional downstream tier for rapid delivery, with trade-offs in density and cost.
- **Regionalization and nearshoring** shortening upstream lead times and lowering the stock needed at upstream tiers [Inference: net effects depend on product and region].
- **Resilience-aware optimization:** adding disruption scenarios and TTR and TTS measures to stock-placement models.

**Conclusion**

Multiechelon distribution places inventory in several tiers so that upstream nodes pool risk and consolidate freight while downstream nodes deliver speed and local availability. The key analytical ideas are echelon stock accounting, the square-root pooling effect, echelon base-stock policies, guaranteed-service models for fast-moving goods, and METRIC-type models for sparse spare-parts demand. Good designs segment items by tier, set stock depth by variability and cost, and coordinate tiers through allocation rules, lateral transshipment, emergency shipments, shared demand signals, and nested review periods. Each added tier trades handling, pipeline, and complexity against distance, consolidation, and responsiveness, so the number of tiers and nodes should be validated by total-cost analysis, simulation, and disruption testing, then revisited as demand, lead times, and service promises change.

**Related Topics**

- Multiechelon Inventory Optimization Engines
- Guaranteed-Service Model Network Optimization
- Spare Parts Inventory and METRIC Models
- Distribution Requirements Planning
- Inventory Allocation and Fair-Share Rules
- Lateral Transshipment Policies
- Bullwhip Effect and Demand Signal Sharing
- Postponement and Late-Stage Differentiation
- Network Design and Facility Location Models
- Forward Stocking Locations and Micro-Fulfillment
- Supply Chain Risk Mapping and Time-to-Recover Analysis