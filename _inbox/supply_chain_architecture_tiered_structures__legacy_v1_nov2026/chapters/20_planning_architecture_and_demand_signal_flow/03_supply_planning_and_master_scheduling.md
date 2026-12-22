## Supply Planning and Master Scheduling


Supply planning determines how projected and committed demand will be met through production, procurement, and inter-site transfers, subject to capacity, material, and policy constraints. Master scheduling is the discipline within supply planning that converts the demand plan into a time-phased, item-level commitment (the **Master Production Schedule**, MPS) for the items that drive the business, normally end items or key planning-bill items. In a tiered supply chain, the master schedule of one tier is the demand signal for the next tier upstream, so the quality of each schedule determines how stable the whole network is.

Behavior described below is generic. Exact semantics, field names, and defaults vary by ERP/APS product, version, and configuration.

### Definitions and Scope

| Term | Definition |
| --- | --- |
| **Supply Planning** | The process of balancing demand against supply across the network, producing planned production, purchase, and transfer orders. |
| **Master Production Schedule (MPS)** | A time-phased plan of quantities and dates for specific end items (or planning items) the organization commits to produce or procure. |
| **Master Scheduling** | The activity of creating, validating, and maintaining the MPS, including time fences, capacity checks, and order promising. |
| **Material Requirements Planning (MRP)** | A logic that explodes the MPS through the Bill of Materials (BOM) to compute time-phased net requirements for components and raw materials. |
| **Rough-Cut Capacity Planning (RCCP)** | A coarse check of the MPS against critical resources (bottlenecks) before the schedule is released to MRP. |
| **Available-to-Promise (ATP)** | The uncommitted portion of planned supply that can be promised to new customer orders. |
| **Capable-to-Promise (CTP)** | An extension of ATP that also considers unplanned but feasible production capacity and materials. |
| **Distribution Requirements Planning (DRP)** | MRP-style logic applied to a multi-echelon distribution network, driving transfers from supply nodes to demand nodes. |

### Position in the Planning Architecture

Planning is layered by horizon and granularity. Each layer accepts a demand signal from the layer above, tests feasibility, and sends supply commitments or exceptions back up.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 360" width="100%" role="img" aria-labelledby="t1">
<title id="t1">Planning Architecture: Demand Signal to Execution (svg_diagram)</title>
<rect width="960" height="360" fill="#ffffff" />
<text x="480" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1f2937">Planning Architecture: Demand Signal to Execution (svg_diagram)</text>
<rect x="45" y="70" width="150" height="110" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="120" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1e3a8a">Demand Planning</text>
<text x="120" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1f2937">Statistical forecast</text>
<text x="120" y="144" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1f2937">Consensus + orders</text>
<rect x="225" y="70" width="150" height="110" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="300" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#14532d">S&amp;OP / IBP</text>
<text x="300" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1f2937">Volume and mix</text>
<text x="300" y="144" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1f2937">Aggregate supply plan</text>
<rect x="405" y="70" width="150" height="110" rx="8" fill="#fef9c3" stroke="#a16207" stroke-width="1.5" />
<text x="480" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#713f12">Master Schedule</text>
<text x="480" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1f2937">MPS for end items</text>
<text x="480" y="144" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1f2937">ATP, time fences</text>
<rect x="585" y="70" width="150" height="110" rx="8" fill="#fae8ff" stroke="#a21caf" stroke-width="1.5" />
<text x="660" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#701a75">MRP / DRP</text>
<text x="660" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1f2937">Netting, lot sizing</text>
<text x="660" y="144" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1f2937">Offsetting, explosion</text>
<rect x="765" y="70" width="150" height="110" rx="8" fill="#fee2e2" stroke="#b91c1c" stroke-width="1.5" />
<text x="840" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#7f1d1d">Execution</text>
<text x="840" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1f2937">Production orders</text>
<text x="840" y="144" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1f2937">Purchase / transfer orders</text>
<line x1="195" y1="125" x2="223" y2="125" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<line x1="375" y1="125" x2="403" y2="125" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<line x1="555" y1="125" x2="583" y2="125" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<line x1="735" y1="125" x2="763" y2="125" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<rect x="405" y="230" width="330" height="56" rx="8" fill="#f3f4f6" stroke="#4b5563" stroke-width="1.5" />
<text x="570" y="254" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111827">Capacity Check (RCCP / CRP)</text>
<text x="570" y="274" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1f2937">Critical resources, material availability</text>
<line x1="480" y1="228" x2="480" y2="182" stroke="#374151" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<line x1="660" y1="228" x2="660" y2="182" stroke="#374151" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<path d="M840,182 L840,318 L120,318 L120,182" fill="none" stroke="#374151" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arr)" />
<text x="480" y="340" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#374151">Feedback: actuals, exceptions, constraints, commit responses</text>
</svg>

### Planning Horizon Hierarchy

| Layer | Typical Horizon | Granularity | Time Bucket | Primary Question |
| --- | --- | --- | --- | --- |
| Strategic network design | 3 to 10 years | Network, product families | Year / quarter | Where should plants, DCs, and suppliers be? |
| Sales and Operations Planning (S&OP) / Integrated Business Planning (IBP) | 12 to 36 months | Product families, regions | Month | Can aggregate supply meet the consensus demand plan? |
| Supply network planning | 3 to 18 months | Product groups, sites | Week / month | Which site or supplier should supply which demand? |
| Master scheduling (MPS) | Cumulative lead time or more (weeks to months) | End items, planning items | Week (day near term) | What exactly will be built, and when? |
| MRP / DRP | Same as MPS | Every BOM level | Day / week | What components must be ordered or moved? |
| Production and procurement execution | Days to weeks | Orders, work centers | Shift / hour | How is today's schedule sequenced and executed? |

A fundamental rule is that the MPS horizon must be at least as long as the **cumulative lead time** of the item, which is the longest path of sequential lead times from raw material to finished item. Otherwise MRP generates planned orders with past-due release dates.

### Demand Signal Inputs to the Master Schedule

The MPS consumes several demand streams:

- **Statistical or consensus forecast:** the unconstrained demand estimate from demand planning.
- **Customer orders (firm demand):** confirmed sales orders and customer releases.
- **Dependent demand from other plants:** inter-plant transfers or sister-site schedules.
- **Service/spares demand and promotions:** often forecast separately and merged.
- **Planning-bill derived demand:** option and mix forecasts used for configurable products.

#### Forecast Consumption

To avoid counting the same demand twice (once as forecast, once as an order), booked orders consume the forecast within a consumption window (backward, forward, or both):

$$F^{rem}_t = \max(F_t - C_t, 0)$$

where $F_t$ is the original forecast and $C_t$ is the quantity of customer orders that consumed it in period $t$.

#### Demand Used by the MPS

With a Demand Time Fence (DTF) at period $\tau_{DTF}$, one common rule is:

$$D_t = \begin{cases} CO_t & t \le \tau_{DTF} \\ \max(F_t, CO_t) & t > \tau_{DTF} \end{cases}$$

where $CO_t$ is the customer-order quantity in period $t$. Other rules exist (forecast plus orders, or only the remaining forecast after consumption). The rule is a configuration choice in most systems.

### Master Production Schedule Mechanics

#### Record Structure

An MPS record is a time-phased grid per item and site, containing at least these rows:

| Row | Meaning |
| --- | --- |
| Forecast | Demand estimate per bucket |
| Customer orders | Firm committed demand |
| Projected on-hand (POH) | Expected ending inventory |
| MPS (planned supply) | Quantities and dates of planned production or purchase receipts |
| ATP | Uncommitted supply available for new orders |

#### Projected On-Hand Logic

$$POH_t = POH_{t-1} + MPS_t - D_t$$

An MPS quantity is scheduled in period $t$ when the projected balance before supply would fall below safety stock $SS$:

$$POH_{t-1} - D_t < SS \;\Rightarrow\; MPS_t = \left\lceil \frac{SS - (POH_{t-1} - D_t)}{Q} \right\rceil Q$$

where $Q$ is the lot size (fixed-multiple lot sizing is assumed here).

#### Available-to-Promise

ATP is computed only in periods where an MPS receipt exists (and in the first period). Between two MPS receipts, firm orders consume the earlier receipt:

$$ATP_b = \left(MPS_b + \mathbb{1}_{b=1}\,OH_0\right) - \sum_{t=b}^{b'-1} CO_t$$

where $b$ is a period with MPS receipt (or the first period), $b'$ is the next MPS period, and $OH_0$ is beginning on-hand inventory. Cumulative ATP is the running sum of these values.

#### Time Fences

Two fences control schedule stability:

- **Demand Time Fence (DTF):** inside it, the MPS responds to actual orders and ignores forecast. Forecast is unreliable for the near term and orders are real.
- **Planning Time Fence (PTF):** inside it, the planning system does not automatically add, cancel, or reschedule MPS orders. Changes need planner approval.

| Zone | Location | System Behavior | Change Policy |
| --- | --- | --- | --- |
| Frozen | Inside DTF | Demand = orders only | Changes by master scheduler with management approval |
| Slushy | Between DTF and PTF | Demand = max or sum of forecast and orders | System proposes, planner decides; trade-offs allowed |
| Liquid | Beyond PTF | System freely creates and reschedules orders | Automatic |

Typically $DTF \le PTF$. Setting the DTF near the final-assembly or shortest manufacturing lead time is a common starting heuristic [Inference: the appropriate value depends on product, process, and policy].

#### Worked Example

**Example**

Item: finished product A. Parameters: beginning on-hand $OH_0 = 30$, safety stock $SS = 0$, fixed lot size $Q = 50$, $DTF = 2$ weeks.

| Week | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Forecast | 20 | 20 | 20 | 20 | 25 | 25 | 25 | 25 |
| Customer orders | 22 | 18 | 15 | 10 | 5 | 0 | 0 | 0 |
| Demand used | 22 | 18 | 20 | 20 | 25 | 25 | 25 | 25 |
| MPS | 0 | 50 | 0 | 0 | 50 | 0 | 50 | 0 |
| Projected on-hand | 8 | 40 | 20 | 0 | 25 | 0 | 25 | 0 |
| ATP | 8 | 7 | - | - | 45 | - | 50 | - |
| Cumulative ATP | 8 | 15 | - | - | 60 | - | 110 | - |

Reasoning for selected weeks:

- Week 2: $8 - 18 = -10 < 0$, so one lot of 50 is scheduled, giving $POH = 8 + 50 - 18 = 40$.
- Week 3: demand is $\max(20, 15) = 20$ because week 3 is beyond the DTF.
- ATP week 2: the MPS of 50 covers orders in weeks 2 to 4 (18 + 15 + 10 = 43), so $ATP_2 = 50 - 43 = 7$.

#### Reference Implementation

```python
import math

def build_mps(on_hand, safety_stock, lot_size, forecast, orders, dtf):
    poh = on_hand
    mps, demand, ending = [], [], []
    for t, (f, co) in enumerate(zip(forecast, orders), start=1):
        d = co if t <= dtf else max(f, co)
        projected = poh - d
        qty = 0
        if projected < safety_stock:
            qty = math.ceil((safety_stock - projected) / lot_size) * lot_size
        poh = projected + qty
        demand.append(d)
        mps.append(qty)
        ending.append(poh)
    return demand, mps, ending

def compute_atp(on_hand, mps, orders):
    n = len(mps)
    bounds = sorted(set([0] + [i for i, q in enumerate(mps) if q > 0]))
    atp = [None] * n
    for k, b in enumerate(bounds):
        nxt = bounds[k + 1] if k + 1 < len(bounds) else n
        base = mps[b] + (on_hand if b == 0 else 0)
        atp[b] = base - sum(orders[b:nxt])
    return atp

forecast = [20, 20, 20, 20, 25, 25, 25, 25]
orders   = [22, 18, 15, 10, 5, 0, 0, 0]

demand, mps, poh = build_mps(30, 0, 50, forecast, orders, dtf=2)
atp = compute_atp(30, mps, orders)

print("Week  Fcst  Orders  Demand  MPS  POH  ATP")
for i in range(8):
    a = "-" if atp[i] is None else atp[i]
    print(f"{i+1:<5} {forecast[i]:<5} {orders[i]:<7} {demand[i]:<7} {mps[i]:<4} {poh[i]:<4} {a}")
```

**Output**

```text
Week  Fcst  Orders  Demand  MPS  POH  ATP
1     20    22      22      0    8    8
2     20    18      18      50   40   7
3     20    15      20      0    20   -
4     20    10      20      0    0    -
5     25    5       25      50   25   45
6     25    0       25      0    0    -
7     25    0       25      50   25   50
8     25    0       25      0    0    -
```

### Rough-Cut Capacity Planning

RCCP validates the MPS against critical resources before MRP explosion. Resource load:

$$L_{r,t} = \sum_{i} MPS_{i,t}\, h_{i,r}$$



$$U_{r,t} = \frac{L_{r,t}}{C_{r,t}}$$

where $h_{i,r}$ is the hours of resource $r$ per unit of item $i$ (from a bill of resources or load profile), $C_{r,t}$ is available capacity, and $U_{r,t}$ is utilization.

**Example**

Resource: final assembly line, $C = 30$ hours/week. Product A uses 0.4 h/unit (MPS from the previous example). Product B uses 0.3 h/unit with MPS of 30, 60, and 40 units in weeks 2, 5, and 7.

| Week | A Load (h) | B Load (h) | Total (h) | Utilization |
| --- | --- | --- | --- | --- |
| 2 | 20 | 9 | 29 | 96.7% |
| 5 | 20 | 18 | 38 | 126.7% (overload) |
| 7 | 20 | 12 | 32 | 106.7% (overload) |

Typical remedies: pre-build earlier (for example, shifting 30 units of B from week 5 to week 4 reduces week 5 load to 29 h at the cost of extra inventory carrying), add overtime or shifts, outsource, or renegotiate customer dates. Remedies are evaluated against service and cost impact before the MPS is released.

### Master Scheduling Strategies by Production Environment

The master scheduling level is chosen at the point where the product structure is narrowest and most stable, which is often the **decoupling point** (the inventory or schedule point separating forecast-driven from order-driven activity).

| Environment | MPS Level | Demand Driver Past Decoupling Point | Notes |
| --- | --- | --- | --- |
| Make-to-Stock (MTS) | Finished goods | Forecast | High service from inventory; DRP drives distribution |
| Assemble-to-Order (ATO) | Options and modules (planning bill) | Customer orders for final assembly | Final Assembly Schedule (FAS) is separate from the MPS |
| Make-to-Order (MTO) | Components or raw material; orders directly scheduled | Customer orders | Requires capacity and lead-time quoting (CTP) |
| Engineer-to-Order (ETO) | Project milestones, long-lead items | Project plan | Often project-based planning instead of classical MPS |

In some ERP products, these environments map to named planning strategies. For example, SAP planning strategies 10 (net requirements planning, make-to-stock), 20 (make-to-order), 40 (planning with final assembly), 50 (planning without final assembly), and 70 (planning with planning material) exist, though availability and names vary by release.

#### Planning Bills for Assemble-to-Order

A planning bill distributes the forecast of a product family into option mix percentages, with overplanning to protect against mix uncertainty:

| Component | Planning Percentage | Rationale |
| --- | --- | --- |
| Base module (common) | 100% | Used in every unit |
| Option X | 60% | Forecast take rate |
| Option Y | 40% | Forecast take rate |
| Option Z (premium) | 15% | Low-volume option |
| Total option demand | 115% | Includes 15% overplan on mix |

The sum may exceed 100% when options are not mutually exclusive or when overplanning is intentional. Overplanning raises inventory risk but protects service when mix deviates from forecast.

### Lot Sizing and Safety Stock

**Lot sizing rules** determine MPS and planned-order quantities:

| Rule | Logic | Best Fit |
| --- | --- | --- |
| Lot-for-lot (L4L) | Order exactly net requirement | High-value, low-volume, or JIT environments |
| Fixed order quantity (FOQ) | Fixed quantity per order | Process constraints, batch sizes |
| Period order quantity (POQ) | Cover $n$ periods of demand | Smoothing frequency |
| Economic order quantity (EOQ) | Minimize ordering plus holding cost | Stable, continuous demand |
| Silver-Meal, Wagner-Whitin | Dynamic lot sizing for time-varying demand | Lumpy demand, high setup cost |

The EOQ is:

$$Q^* = \sqrt{\frac{2DS}{H}}$$

where $D$ is annual demand, $S$ is cost per order or setup, and $H$ is holding cost per unit per year.

**Safety stock** under demand and lead-time variability:

$$SS = z\sqrt{L\sigma_d^2 + \bar{d}^2\sigma_L^2}$$

where $z$ is the service-level factor, $L$ is mean lead time, $\sigma_d$ is demand standard deviation per period, $\bar{d}$ is mean demand per period, and $\sigma_L$ is lead-time standard deviation. The formula assumes independent, approximately normal demand and lead time.

In multi-tier networks, safety stock is placed deliberately at selected nodes. Independent buffering at every tier compounds inventory without improving service (see multi-echelon inventory optimization).

### Supply Planning Beyond the MPS

#### Planning Approaches

| Approach | Capacity Treatment | Method | Typical Use |
| --- | --- | --- | --- |
| MRP-style (infinite capacity) | Ignored during explosion; checked afterward (CRP) | Netting and offsetting | Detailed component planning |
| Heuristic constrained planning | Finite, priority-driven | Rules, level-loading, pegging | Plant and network scheduling |
| Optimization-based planning | Finite, simultaneous | Linear/mixed-integer programming | Network supply and allocation |
| Rule-based allocation | Quota or priority | Sourcing rules | Multi-supplier or multi-site sourcing |

#### Optimization Formulation

A simplified multi-item, multi-period supply planning model:

$$\min \sum_{i,t}\left(c^{p}_{i}x_{i,t} + c^{h}_{i}I_{i,t} + c^{b}_{i}B_{i,t} + c^{s}_{i}y_{i,t}\right)$$

subject to:

$$I_{i,t} - B_{i,t} = I_{i,t-1} - B_{i,t-1} + x_{i,t-L_i} - d_{i,t}$$



$$\sum_{i} a_{i,r}\,x_{i,t} \le C_{r,t}$$



$$x_{i,t} \le M\,y_{i,t}, \quad y_{i,t}\in\{0,1\}$$

where $x_{i,t}$ is production or procurement quantity, $I_{i,t}$ is inventory, $B_{i,t}$ is backlog, $y_{i,t}$ is a setup indicator, $a_{i,r}$ is resource consumption, and $L_i$ is lead time. Real models add supplier capacities, transport lanes, minimum lots, shelf life, and priority-weighted backlog penalties.

#### Sourcing Rules and Quotas

Multi-source items use **quota arrangements**. One standard allocation heuristic selects the source with the lowest ratio of allocated quantity to quota share, which keeps cumulative allocation close to target percentages (for example, Supplier A 70% and Supplier B 30%).

#### Order Promising

- **ATP:** checks uncommitted MPS quantities (as in the worked example).
- **CTP:** additionally checks capacity and materials to build more than the current MPS, returning a feasible date.
- **Allocation-based ATP:** reserves supply by customer segment or priority before general promising.

### From MPS to MRP

MRP takes the MPS as independent demand for end items and executes four steps per BOM level, from the top (low-level code) down:

1. **Explosion:** convert parent planned orders into gross requirements for components using BOM quantities.
2. **Netting:** subtract on-hand and scheduled receipts to compute net requirements.
3. **Lot sizing:** convert net requirements into planned order quantities.
4. **Offsetting:** shift planned receipts earlier by the lead time to give planned order release dates.

Netting is:

$$NR_t = \max\left(GR_t - POH_{t-1} - SR_t + SS,\ 0\right)$$

where $GR_t$ is gross requirement and $SR_t$ is scheduled receipts.

**Example**

Component C is used at 2 per unit of product A. Final assembly lead time is 1 week, so planned releases of A (MPS receipts of 50 in weeks 2, 5, and 7) occur in weeks 1, 4, and 6. Component C parameters: on-hand 120, lead time 2 weeks, fixed lot size 100, safety stock 0.

| Week | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Gross requirements | 100 | 0 | 0 | 100 | 0 | 100 | 0 | 0 |
| Projected on-hand | 20 | 20 | 20 | 20 | 20 | 20 | 20 | 20 |
| Planned receipts | 0 | 0 | 0 | 100 | 0 | 100 | 0 | 0 |
| Planned order releases | 0 | 100 | 0 | 100 | 0 | 0 | 0 | 0 |

Planned receipts in weeks 4 and 6 are released 2 weeks earlier (weeks 2 and 4). A change in the MPS (for example, moving one lot of A) propagates through this logic to every component, which is why frozen MPS zones protect supplier schedules.

### Multi-Tier Propagation of Schedules

In a tiered structure, each tier runs its own planning cycle. The upstream tier's planned order releases and forecasts become the downstream tier's demand signal.

```mermaid
flowchart LR
    C["End Customer Demand"] --> O1["OEM Demand Plan"]
    O1 --> O2["OEM Master Schedule"]
    O2 --> O3["OEM MRP"]
    O3 -->|"Release and forecast schedule"| T1["Tier 1 Demand Plan"]
    T1 --> T1M["Tier 1 Master Schedule"]
    T1M --> T1R["Tier 1 MRP"]
    T1R -->|"Release and forecast schedule"| T2["Tier 2 Demand Plan"]
    T2 --> T2M["Tier 2 MRP"]
    T2M -->|"Release schedule"| T3["Tier 3 Raw Material Supply"]
    T3 -.->|"Capacity and commit response"| T2M
    T2M -.->|"Commit response"| T1R
    T1R -.->|"Commit response"| O3
```

#### Schedule Exchange Mechanisms

| Mechanism | Purpose | Examples |
| --- | --- | --- |
| Planning schedule / forecast | Long-horizon, non-binding demand visibility | ANSI X12 830, UN/EDIFACT DELFOR |
| Shipping / delivery schedule | Short-horizon, binding releases | ANSI X12 862, UN/EDIFACT DELJIT |
| Purchase order and confirmation | Commercial commitment | X12 850 and 855 |
| Advance ship notice | Shipment-level execution signal | X12 856 |
| Pull signals | Replenishment without forecast | Kanban, supplier-managed inventory |
| Collaborative planning | Joint forecast and constraint negotiation | CPFR, supplier portals |

Many industries, especially automotive, categorize release horizons into firm, material-authorization, and fabrication-authorization zones that tell the supplier what it may ship, buy materials for, or build. Exact semantics are contract-specific.

#### Cumulative Lead Time Across Tiers

Because each tier plans with its own lead time, end-to-end responsiveness is bounded by the critical path:

$$LT_{cum} = \sum_{k \in \text{critical path}} LT_k$$

For example, with final assembly of 1 week, Tier 1 module build of 2 weeks, Tier 2 component manufacturing of 4 weeks, and Tier 3 raw material of 6 weeks, the cumulative lead time is 13 weeks if no inventory buffers exist. Strategic buffers at selected tiers shorten the effective customer-facing lead time.

#### The Bullwhip Effect

Variability amplifies upstream when each tier forecasts from the orders it receives and batches its replenishment. For an order-up-to policy with a moving-average forecast over $p$ periods, lead time $L$, and independent, identically distributed demand, a known lower bound on the order-to-demand variance ratio is:

$$\frac{\operatorname{Var}(q)}{\operatorname{Var}(D)} \ge 1 + \frac{2L}{p} + \frac{2L^2}{p^2}$$

Established causes include demand-signal processing, order batching, price fluctuations, and rationing and shortage gaming. Countermeasures include sharing end-customer demand (point-of-sale or release data), reducing lead times, smaller or more frequent batches, stable pricing, and allocation based on historical sales rather than on orders placed.

#### Handling Constraints Back-Propagation

Constraint feedback runs opposite to demand flow. A Tier 2 capacity shortfall must reach the OEM's master scheduler in time to act. Standard patterns:

- **Commit response:** the supplier answers each release with confirmed, partial, or declined quantities and dates.
- **Capacity reservations:** pre-agreed capacity corridors (minimum and maximum volumes) per supplier.
- **Pegging and where-used tracing:** identify which customer orders are at risk from a supplier delay.
- **Exception messages:** reschedule-in, reschedule-out, cancel, and expedite messages to affected planners.

### System Architecture and Data Model

#### Core Master Data

| Entity | Role in Planning |
| --- | --- |
| Item / material master | Planning policy, lot size, safety stock, lead time, planning time fence |
| Bill of materials (BOM) | Structure for explosion; planning bills for option mix |
| Routing / resource (bill of resources) | Capacity consumption for RCCP and CRP |
| Calendar | Working days, shutdowns, supplier calendars |
| Sourcing rules / source lists | Make, buy, or transfer; quotas and priorities |
| Inventory and open orders | Starting balances, scheduled receipts |
| Demand streams | Forecast, customer orders, dependent demand, releases |

#### Planning Run Types

| Run Type | Behavior | Trade-off |
| --- | --- | --- |
| Regenerative (full) | Recalculates all items | Complete but slow |
| Net change | Recalculates items with changes since the last run | Fast; relies on correct change tracking |
| Simulation / what-if | Runs on a copy of the plan | No execution impact; useful for S&OP scenarios |

Product examples in this domain include ERP production planning modules, MPS functions in ERP suites, and dedicated Advanced Planning Systems (APS) or concurrent-planning platforms. Specific capabilities depend on vendor and release.

### Exception Management and Plan Stability

Planning systems generate action messages; the master scheduler reviews them against the time fences.

| Exception | Meaning | Typical Response |
| --- | --- | --- |
| Reschedule-in | Supply can be moved earlier to meet demand | Expedite or pull in order |
| Reschedule-out | Supply arrives before needed | Postpone to reduce inventory |
| Cancel | No remaining demand for the order | Cancel or repurpose |
| Past due | Receipt date already passed | Investigate supplier or production delay |
| Capacity overload | Resource load exceeds capacity | Level-load, overtime, or renegotiate |
| Shortage | Projected balance below safety stock | Expedite, substitute, or reallocate |

**Nervousness** (frequent, small changes to planned orders because of minor demand changes) is controlled by time fences, firming of planned orders, and change-size thresholds. Excessive nervousness erodes supplier trust and disrupts shop-floor sequences.

### Metrics

| Metric | Formula / Definition | Purpose |
| --- | --- | --- |
| Forecast accuracy (MAPE) | $\frac{1}{n}\sum_{t}\frac{\lvert A_t-F_t\rvert}{A_t}$ | Quality of the demand signal |
| Forecast bias | $\frac{1}{n}\sum_{t}(F_t-A_t)$ | Systematic over- or under-forecasting |
| MPS attainment | Actual completed / MPS planned (per period) | Schedule performance |
| Schedule adherence | Share of orders completed on the planned date | Execution reliability |
| Plan stability | Share of MPS lines unchanged inside the frozen zone | Supplier and shop-floor trust |
| Service level (OTIF) | On-time in-full order lines / total lines | Customer outcome |
| Capacity utilization | $L_{r,t}/C_{r,t}$ | Feasibility and efficiency |
| Inventory turns | Cost of goods sold / average inventory | Working-capital efficiency |
| Supplier commit rate | Confirmed quantity / requested quantity | Upstream feasibility |

### Common Failure Modes

- **Double-counting demand:** adding forecast and customer orders without consumption inflates the MPS.
- **Planning-fence misuse:** frequent manual changes inside the frozen zone cause chaos at suppliers.
- **Unrealistic lead times:** stale lead-time master data produces plans that cannot be executed on time.
- **Infinite-capacity MPS:** releasing a schedule without RCCP leads to chronic overload and expediting.
- **Stacked safety stock:** each tier buffers independently against the same variability.
- **MPS at the wrong level:** scheduling configurable end items instead of modules or options multiplies forecast error.
- **Ignoring supplier constraints:** sending releases that exceed supplier capacity corridors without a commit loop.
- **Poor data hygiene:** inaccurate on-hand balances, BOM errors, and unvalidated scrap factors distort netting.

### Implementation Checklist

1. Define planning items and the MPS level for each product family (end item, module, or planning bill).
2. Validate master data: lead times, lot sizes, safety stock, BOM accuracy, calendars, and sourcing rules.
3. Set time fences (DTF and PTF) and publish change-authorization rules per zone.
4. Configure demand streams and forecast consumption rules.
5. Run the MPS, then RCCP on critical resources; resolve overloads before release.
6. Review exceptions with sales, operations, and procurement in a regular scheduling meeting.
7. Release the MPS to MRP and distribute schedules to suppliers with a commit-response loop.
8. Monitor metrics (attainment, stability, service, bias) and adjust parameters in the S&OP cycle.

**Key Points**

- Supply planning balances demand and supply across the network; the MPS is the item-level commitment that drives MRP.
- The MPS horizon must cover cumulative lead time, and its record structure includes forecast, orders, projected on-hand, MPS quantity, and ATP.
- Time fences (DTF and PTF) separate forecast-driven from order-driven demand and control who may change the plan.
- RCCP validates the MPS against critical resources before MRP explosion.
- The master scheduling level should sit at the decoupling point of the product structure, using planning bills for configurable products.
- In multi-tier chains, each tier's planned releases become the next tier's demand signal; commit responses carry constraints back upstream.
- The bullwhip effect amplifies variability upstream; shared demand visibility, shorter lead times, and stable schedules reduce it.
- Plan stability, forecast bias, and schedule adherence are as important as service level for network health.

**Related Topics**

- Sales and Operations Planning (S&OP) and Integrated Business Planning (IBP)
- Demand Planning, Forecasting, and Forecast Value Added
- Material Requirements Planning (MRP II) and Closed-Loop MRP
- Distribution Requirements Planning and Multi-Echelon Inventory Optimization
- Demand-Driven MRP (DDMRP) and Decoupling Point Design
- Advanced Planning and Scheduling (APS) and Constraint-Based Planning
- Collaborative Planning, Forecasting, and Replenishment (CPFR)
- Supplier Release Management, EDI Schedules, and Vendor-Managed Inventory
- Bullwhip Effect Mitigation and Demand Signal Sharing
- Capacity Requirements Planning and Finite Scheduling
- Available-to-Promise and Capable-to-Promise Order Promising