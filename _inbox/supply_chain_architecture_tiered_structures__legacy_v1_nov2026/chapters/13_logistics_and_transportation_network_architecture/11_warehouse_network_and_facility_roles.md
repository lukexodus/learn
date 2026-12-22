## Warehouse Network and Facility Roles


### Overview and Scope

A **warehouse network** is the set of storage, consolidation, sortation, and fulfillment facilities (nodes) and the transportation lanes (arcs) that connect them between points of supply and points of demand. Each facility is assigned a **role**, meaning a defined combination of function, inventory posture, handling unit, throughput profile, and service responsibility. The way roles are arranged into tiers (echelons) determines the network's cost, speed, resilience, and inventory requirement.

In supply chain architecture, "tiers" has two meanings that are easy to confuse:

- **Supplier tiers (upstream):** Tier-1, Tier-2, and Tier-N suppliers that feed manufacturing. Upstream facilities include consolidation hubs, vendor-managed inventory (VMI) hubs, and sequencing centers.
- **Distribution echelons (downstream):** Plant warehouses, national or central distribution centers, regional distribution centers, forward and local facilities, and last-mile nodes. An **echelon** is one stocking level in a multi-level distribution hierarchy.

**Key Points**

- A facility's role is defined by what it decouples (time, volume, variability, or geography), not by its building type.
- Network structure drives three coupled costs: facility cost, inventory cost, and transportation cost. The total is typically U-shaped as facility count grows.
- Consolidating inventory into fewer nodes reduces safety stock (risk pooling), but it lengthens delivery distance and raises outbound transportation cost.
- Role assignment, inventory positioning, and flow design (stock-and-pick versus cross-dock versus direct ship) must be designed together.
- Operating model (owned, leased, 3PL, shared-user) is a separate decision from role, but it constrains the flexibility of roles.

### Foundational Concepts

| Concept | Concise Definition |
| --- | --- |
| Node and arc | A node is a facility. An arc is a transportation lane between two nodes, characterized by cost, transit time, and capacity. |
| Echelon | A stocking level in a distribution hierarchy, for example plant, central DC, regional DC, or local node. |
| Decoupling point | The location in the flow where inventory buffers upstream production or replenishment from downstream demand variability. |
| Risk pooling | Aggregating demand from several locations into one stocking point so that relative demand variability, and therefore safety stock, falls. |
| Service level | The target probability or fraction of demand met from stock, for example cycle service level or fill rate, plus the delivery promise window. |
| Push vs pull | Push replenishes against forecasts. Pull replenishes against actual consumption signals. |
| Postponement | Delaying product differentiation (labeling, kitting, configuring) until demand is known, often performed in a late-stage facility. |
| Echelon stock | The inventory at a node plus all inventory downstream of it (in stock and in transit), less backorders. Used in multi-echelon inventory control. |
| Landed cost | The total cost of delivering a unit to its destination, including freight, handling, storage, duties, and inventory carrying cost. |

### Architecture Overview

The diagram below shows a generic five-echelon warehouse network with reverse flow.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 575" width="900" height="575" role="img" aria-labelledby="net_title">
<title id="net_title">Multi-Echelon Warehouse Network (svg_diagram)</title>
<rect width="900" height="575" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="17" font-weight="bold" fill="#222222">Multi-Echelon Warehouse Network (svg_diagram)</text>
<rect x="10" y="40" width="880" height="100" fill="#fafafa" stroke="#dddddd" />
<rect x="10" y="145" width="880" height="100" fill="#f3f3f3" stroke="#dddddd" />
<rect x="10" y="250" width="880" height="100" fill="#fafafa" stroke="#dddddd" />
<rect x="10" y="355" width="880" height="100" fill="#f3f3f3" stroke="#dddddd" />
<rect x="10" y="460" width="880" height="100" fill="#fafafa" stroke="#dddddd" />
<text x="20" y="56" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#555555">ECHELON 0 - UPSTREAM</text>
<text x="20" y="161" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#555555">ECHELON 1 - NATIONAL</text>
<text x="20" y="266" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#555555">ECHELON 2 - REGIONAL</text>
<text x="20" y="371" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#555555">ECHELON 3 - LOCAL AND FORWARD</text>
<text x="20" y="476" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#555555">ECHELON 4 - LAST MILE AND REVERSE (dashed = reverse flow)</text>
<line x1="170" y1="120" x2="380" y2="175" stroke="#555555" stroke-width="1.5" marker-end="url(#arrowhead)" />
<line x1="450" y1="120" x2="450" y2="175" stroke="#555555" stroke-width="1.5" marker-end="url(#arrowhead)" />
<line x1="730" y1="120" x2="520" y2="175" stroke="#555555" stroke-width="1.5" marker-end="url(#arrowhead)" />
<line x1="400" y1="225" x2="170" y2="280" stroke="#555555" stroke-width="1.5" marker-end="url(#arrowhead)" />
<line x1="450" y1="225" x2="450" y2="280" stroke="#555555" stroke-width="1.5" marker-end="url(#arrowhead)" />
<line x1="500" y1="225" x2="730" y2="280" stroke="#555555" stroke-width="1.5" marker-end="url(#arrowhead)" />
<line x1="170" y1="330" x2="170" y2="385" stroke="#555555" stroke-width="1.5" marker-end="url(#arrowhead)" />
<line x1="450" y1="330" x2="450" y2="385" stroke="#555555" stroke-width="1.5" marker-end="url(#arrowhead)" />
<line x1="730" y1="330" x2="730" y2="385" stroke="#555555" stroke-width="1.5" marker-end="url(#arrowhead)" />
<line x1="170" y1="435" x2="170" y2="490" stroke="#555555" stroke-width="1.5" marker-end="url(#arrowhead)" />
<line x1="450" y1="435" x2="450" y2="490" stroke="#555555" stroke-width="1.5" marker-end="url(#arrowhead)" />
<line x1="730" y1="435" x2="520" y2="490" stroke="#555555" stroke-width="1.5" marker-end="url(#arrowhead)" />
<line x1="280" y1="515" x2="340" y2="515" stroke="#555555" stroke-width="1.5" marker-end="url(#arrowhead)" />
<line x1="560" y1="515" x2="620" y2="515" stroke="#555555" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arrowhead)" />
<rect x="60" y="70" width="220" height="50" rx="6" fill="#e8f0fe" stroke="#4a6fa5" />
<text x="170" y="91" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">Tier-N Suppliers</text>
<text x="170" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">Inbound consolidation hubs</text>
<rect x="340" y="70" width="220" height="50" rx="6" fill="#e8f0fe" stroke="#4a6fa5" />
<text x="450" y="91" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">Plants</text>
<text x="450" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">Finished-goods warehouses</text>
<rect x="620" y="70" width="220" height="50" rx="6" fill="#e8f0fe" stroke="#4a6fa5" />
<text x="730" y="91" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">Ports and Import Hubs</text>
<text x="730" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">Deconsolidation, bonded storage</text>
<rect x="300" y="175" width="300" height="50" rx="6" fill="#fff4e0" stroke="#c98a1b" />
<text x="450" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">Central DC (National)</text>
<text x="450" y="213" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">Full range, slow movers, buffer stock</text>
<rect x="60" y="280" width="220" height="50" rx="6" fill="#e6f4ea" stroke="#3c8d5a" />
<text x="170" y="301" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">RDC West</text>
<text x="170" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">Regional stock, A and B items</text>
<rect x="340" y="280" width="220" height="50" rx="6" fill="#e6f4ea" stroke="#3c8d5a" />
<text x="450" y="301" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">RDC Central</text>
<text x="450" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">Regional stock, A and B items</text>
<rect x="620" y="280" width="220" height="50" rx="6" fill="#e6f4ea" stroke="#3c8d5a" />
<text x="730" y="301" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">RDC East</text>
<text x="730" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">Regional stock, A and B items</text>
<rect x="60" y="385" width="220" height="50" rx="6" fill="#f3e8fd" stroke="#7b4fa3" />
<text x="170" y="406" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">Cross-Dock</text>
<text x="170" y="423" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">Flow-through, under 24 h dwell</text>
<rect x="340" y="385" width="220" height="50" rx="6" fill="#f3e8fd" stroke="#7b4fa3" />
<text x="450" y="406" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">Forward Stocking Location</text>
<text x="450" y="423" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">Fast movers, same-day reach</text>
<rect x="620" y="385" width="220" height="50" rx="6" fill="#f3e8fd" stroke="#7b4fa3" />
<text x="730" y="406" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">Fulfillment Center / Micro-FC</text>
<text x="730" y="423" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">Each-pick e-commerce orders</text>
<rect x="60" y="490" width="220" height="50" rx="6" fill="#fde8e8" stroke="#b04a4a" />
<text x="170" y="511" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">Last-Mile Station</text>
<text x="170" y="528" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">Sortation and route loading</text>
<rect x="340" y="490" width="220" height="50" rx="6" fill="#fde8e8" stroke="#b04a4a" />
<text x="450" y="511" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">Customers and Stores</text>
<text x="450" y="528" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">Points of consumption</text>
<rect x="620" y="490" width="220" height="50" rx="6" fill="#fde8e8" stroke="#b04a4a" />
<text x="730" y="511" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">Returns Center</text>
<text x="730" y="528" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">Inspect, restock, refurbish, dispose</text>
</svg>

The same structure expressed as a flow graph:

```mermaid
flowchart LR
    subgraph UP["Upstream"]
        SUP["Tier-N Suppliers"] --> ICH["Inbound Consolidation Hub"]
        ICH --> PLT["Plant Warehouse"]
        PORT["Port Deconsolidation Hub"]
    end
    subgraph NAT["National Echelon"]
        CDC["Central DC"]
    end
    subgraph REG["Regional Echelon"]
        RDC1["RDC North"]
        RDC2["RDC South"]
        XD["Cross-Dock"]
    end
    subgraph LOC["Local Echelon"]
        FSL["Forward Stocking Location"]
        FC["Fulfillment Center"]
        MFC["Micro-Fulfillment Center"]
    end
    subgraph LM["Last Mile"]
        DS["Delivery Station"]
        CUST["Customers and Stores"]
    end
    RET["Returns Center"]
    PLT --> CDC
    PORT --> CDC
    CDC --> RDC1
    CDC --> RDC2
    PLT -. direct ship .-> RDC1
    RDC1 --> FSL
    RDC1 --> XD
    RDC2 --> FC
    RDC2 --> MFC
    XD --> DS
    FSL --> DS
    FC --> DS
    MFC --> CUST
    DS --> CUST
    CUST -.-> RET
    RET -.-> CDC
```

### Facility Role Taxonomy

#### Upstream (Supplier-Side) Facilities

- **Supplier consolidation hub:** Aggregates small shipments from many Tier-N suppliers into full truckloads or containers bound for a plant or port. Reduces inbound freight cost per unit and lowers receiving workload at the destination.
- **VMI or consignment hub:** A buffer located near a manufacturer's plant. The supplier owns the inventory until consumption, and replenishment is triggered by the consumer's usage data. Decouples supplier batch sizes from plant consumption.
- **Sequencing or JIT/JIS center:** A facility close to an assembly line (common in automotive) that receives parts and delivers them in line-sequence, often within hours. Dwell is measured in hours, and accuracy is critical.
- **Port or inland-port deconsolidation hub:** Receives ocean containers, breaks them down, and cross-docks or stores goods for onward distribution. Often operates under bonded or free-trade-zone status to defer duties.

#### Plant Warehouse (Finished Goods)

Stores output from production. It absorbs production batch sizes and seasonal build-ahead, and feeds the first distribution echelon. It usually holds deep inventory of a limited set of SKUs and ships full pallets or truckloads.

#### Central or National Distribution Center (CDC)

- **Function:** Stocks the full assortment, including slow movers and long-tail items, in one location to exploit risk pooling.
- **Posture:** Deep inventory, long storage dwell, pallet-level handling, often high-bay racking and automation for storage density.
- **Flows:** Inbound full truckloads or containers. Outbound pallet or case replenishment to regional nodes, and direct shipment of low-volume orders.

#### Regional Distribution Center (RDC)

- **Function:** Positions inventory within a defined service radius of customers or stores to meet delivery lead-time targets.
- **Posture:** Selective assortment (all A items, a subset of B items, few or no C items), moderate dwell.
- **Flows:** Receives replenishment from the CDC or plant. Ships case and pallet quantities to retailers, stores, or smaller nodes.

#### Forward Stocking Location (FSL) or Local DC

- **Function:** Holds a small, fast-moving subset very close to demand to enable same-day or next-day response.
- **Posture:** Shallow inventory, high turnover, frequent replenishment. Widely used in spare-parts (service parts) networks, where the stocking hierarchy is typically central, regional, then forward.

#### Cross-Dock and Transshipment Facility

- **Function:** Transfers goods from inbound to outbound transport with little or no storage. Dwell is typically under 24 hours.
- **Variants:**
  - **Direct (flow-through) cross-dock:** Inbound pallets move straight to outbound doors.
  - **Consolidation cross-dock:** Inbound goods from multiple origins are merged into outbound loads for one destination.
  - **Deconsolidation (break-bulk):** One inbound load is split into several outbound loads.
  - **Merge-in-transit:** Components from different origins are combined into one customer shipment at the hub.
- **Requirements:** Synchronized inbound and outbound schedules, advance shipping notices (ASN), accurate labeling, and sufficient door count.

#### Fulfillment Center (FC), Micro-Fulfillment Center, and Dark Store

- **Fulfillment center:** Processes individual customer orders (each-level picking, packing, and parcel shipping). Wide assortment, high order-line volume, high automation potential.
- **Micro-fulfillment center (MFC):** A small, highly automated facility, often in or near urban demand clusters, for very fast delivery of a limited assortment.
- **Dark store:** A retail-format location closed to the public and used only to pick online orders for rapid local delivery.

#### Retail or Store-Replenishment DC

Consolidates mixed-SKU deliveries to stores (store-ready pallets, roll cages, or totes), typically in aisle- or department-sequenced loads.

#### Last-Mile Delivery Station and Sortation Center

Receives bulk line-haul from upstream nodes, sorts parcels by route or delivery area, and loads them onto delivery vehicles. Holds little or no inventory, and design is driven by sort capacity and route density.

#### Returns and Reverse-Logistics Center

Receives returned goods, then inspects, grades, and dispositions them (restock, refurbish, liquidate, recycle, scrap). Throughput is variable and labor intensive, and inventory valuation depends on grade.

#### Specialized Facilities

| Specialization | Distinguishing Requirements |
| --- | --- |
| Cold chain (chilled, frozen) | Temperature-controlled zones, continuous monitoring, validated cold-chain handling, short dwell |
| Hazardous materials | Segregation, ventilation, fire protection, regulatory permits, restricted storage quantities |
| Bonded warehouse / free trade zone | Customs control, deferred duty and tax, strict inventory traceability |
| Pharmaceutical (GDP-compliant) | Quality systems, validated environments, serialization and traceability |
| Kitting and value-added services | Space and labor for assembly, labeling, packaging, postponement |
| Overflow / seasonal | Flexible capacity, usually contracted short term, used during peaks |

#### Role Summary

Ranges below are indicative and vary by industry and network design.

| Role | Primary Function | Inventory Posture | Typical Dwell | Typical Handling Unit | Dominant Design Driver |
| --- | --- | --- | --- | --- | --- |
| Supplier consolidation hub | Aggregate inbound freight | Minimal buffer | Hours to days | Pallet, container | Inbound freight cost |
| Plant warehouse | Stage finished goods | Production buffer | Days to weeks | Pallet | Production rhythm |
| Central DC | Pool full-range inventory | Deep | Weeks | Pallet, case | Inventory pooling and scale |
| Regional DC | Meet regional lead times | Selective | Days to weeks | Pallet, case | Service radius |
| Forward stocking location | Fast local response | Shallow, fast movers | Days | Case, each | Response time |
| Cross-dock | Synchronize flows | Near zero | Under 24 hours | Pallet, case | Door count, schedule sync |
| Fulfillment center | Each-level order fulfillment | Broad assortment | Days to weeks | Each | Order-processing speed |
| Micro-FC / dark store | Urban rapid delivery | Narrow assortment | Days | Each | Proximity, pick density |
| Last-mile station | Sort and dispatch | None or minimal | Hours | Parcel, tote | Route density |
| Returns center | Disposition returns | Graded, variable | Days | Each | Disposition speed and value recovery |

### Network Topologies and Flow Patterns

| Topology | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Direct ship (single echelon) | Plant or supplier ships straight to customers | Few touches, low handling | High transport cost for small orders, long lead times |
| Two-echelon | Plant, then regional DCs, then customers | Simple, good service | Limited pooling benefit, higher regional inventory |
| Multi-echelon | Plant, CDC, RDC, local nodes, customers | Strong pooling at upper tiers, fast local service | Complexity, more handling, harder inventory control |
| Hub-and-spoke | Flows consolidated through hubs and radiated to spokes | Lane consolidation, higher vehicle fill | Extra touch, hub bottleneck risk |
| Point-to-point | Direct lanes between many node pairs | Short transit for high-volume lanes | Many low-utilization lanes |
| Hybrid / multi-channel | Different SKU or customer segments use different paths | Matches service to value and demand profile | Requires strong segmentation and policy governance |

**Fulfillment path selection logic:**

```mermaid
flowchart TD
    A["Inbound shipment arrives"] --> B{"Destination demand known and allocated?"}
    B -- Yes --> C{"Outbound transport ready within 24 hours?"}
    B -- No --> G["Store in stocking location"]
    C -- Yes --> D{"Handling constraints such as quality hold or relabel?"}
    C -- No --> G
    D -- No --> E["Direct cross-dock"]
    D -- Yes --> F["Staged cross-dock with value-added step"]
    G --> H["Put-away, then pick on order"]
```

### Inventory Positioning by Role

Inventory positioning decides which SKUs are held at which echelon. A common approach combines **ABC** classification (by volume or value) and **XYZ** classification (by demand variability).

| SKU Class | Demand Profile | Typical Placement |
| --- | --- | --- |
| A (high volume), X (stable) | Predictable, fast | Forward and regional nodes, replenished frequently |
| A, Z (erratic) | Fast but variable | Regional nodes with higher safety stock, or central pooling with expedite lanes |
| B | Moderate volume | Selected regional nodes, remainder at the central DC |
| C (low volume), any | Slow, sporadic | Central DC only, shipped on demand |
| Slow, high-value, critical | Rare but costly if stocked out | Central or regional pooling with premium transport |

**Related inventory-control concepts:**

- **Postponement:** Hold generic (undifferentiated) stock at upstream or central nodes and finish it (label, package, configure) in a late-stage facility. This lowers the variability that each stock point faces.
- **Multi-echelon inventory optimization (MEIO):** Jointly sets stock levels at all echelons rather than optimizing each node alone. Two well-known model families are the guaranteed-service model and the stochastic-service model. In the guaranteed-service formulation, safety stock at a stage is proportional to the standard deviation of demand over its **net replenishment time**:

$$SS_j = k \, \sigma_j \sqrt{\tau_j}, \qquad \tau_j = SI_j + L_j - S_j$$

where $k$ is the safety factor, $SI_j$ is the inbound service time quoted by the upstream supplier, $L_j$ is the node's processing or transit time, and $S_j$ is the service time the node promises downstream.

- **Replenishment rules:** Common policies include reorder-point or order-up-to (base stock) policies for individual nodes and distribution requirements planning (DRP) for time-phased replenishment across echelons.

### Quantitative Foundations

#### Risk Pooling and the Square Root Law

For $N$ locations with independent, identically distributed demand of standard deviation $\sigma_d$ per period, replenishment lead time $L$, and safety factor $z$, safety stock at one location is:

$$SS = z \, \sigma_d \sqrt{L}$$

If the demand of $N$ locations is pooled in one location, the pooled standard deviation is $\sigma_d \sqrt{N}$ (independent demand), so total safety stock falls from $N \cdot SS$ to $\sqrt{N} \cdot SS$. For correlated demand with correlation $\rho$ between locations, pooled variance is:

$$\sigma_{pooled}^2 = \sum_i \sigma_i^2 + 2\sum_{i<j} \rho_{ij}\sigma_i\sigma_j$$

so the benefit shrinks as $\rho \to 1$. A related heuristic, the **square root law** (Maister), estimates inventory after a change in facility count:

$$\frac{I_{after}}{I_{before}} = \sqrt{\frac{n_{after}}{n_{before}}}$$

Consolidating from 16 to 4 facilities gives $\sqrt{4/16} = 0.5$, a 50% inventory reduction under the law's assumptions. [Inference] The law is a planning heuristic. Real results depend on demand correlation, product mix, and service policy, and should be confirmed with network-specific data.

**Example**

Four regional DCs each face weekly demand with $\sigma_d = 100$ units, lead time $L = 2$ weeks, and $z = 1.645$ (about 95% cycle service level). Unit value is $50 and annual holding rate is 20\%, so holding cost is $10 per unit per year.

```python
import math

def safety_stock(z, sigma_d, lead_time):
    return z * sigma_d * math.sqrt(lead_time)

z = 1.645
n_dcs = 4
sigma_d = 100.0
lead_time = 2.0
unit_cost = 50.0
holding_rate = 0.20

decentralized = n_dcs * safety_stock(z, sigma_d, lead_time)
centralized = safety_stock(z, math.sqrt(n_dcs) * sigma_d, lead_time)
saving = (decentralized - centralized) * unit_cost * holding_rate

print(f"Decentralized safety stock: {decentralized:.2f} units")
print(f"Centralized safety stock:   {centralized:.2f} units")
print(f"Reduction: {100 * (1 - centralized / decentralized):.1f}%")
print(f"Annual holding-cost saving: ${saving:,.2f}")
```

**Output**

```plaintext
Decentralized safety stock: 930.55 units
Centralized safety stock:   465.28 units
Reduction: 50.0%
Annual holding-cost saving: $4,652.76
```

The saving only matters if it exceeds the added outbound transportation cost and any service penalty from longer delivery distance.

#### Total Network Cost Model

$$TC = \sum_{j} F_j y_j + \sum_{j} H_j(I_j) + \sum_{(s,j)} T^{in}_{sj} + \sum_{(j,i)} T^{out}_{ji} + \sum_{j} P_j$$

| Term | Meaning |
| --- | --- |
| $F_j y_j$ | Fixed cost of operating facility $j$ ($y_j = 1$ if open) |
| $H_j(I_j)$ | Inventory carrying cost at facility $j$, a function of average inventory |
| $T^{in}_{sj}$ | Inbound transportation cost from source $s$ to facility $j$ |
| $T^{out}_{ji}$ | Outbound transportation cost from facility $j$ to demand point $i$ |
| $P_j$ | Variable handling and processing cost at facility $j$ |

As facility count increases, outbound transport cost typically falls (shorter distances), while fixed cost and inventory cost rise (more sites, less pooling). Inbound cost may also change as shipment sizes shrink. The sum is typically U-shaped, with the minimum shifting with product value, density, and service requirements.

#### Service Coverage

Coverage within time target $T$ over demand points $i$ with demand $d_i$ and travel time $t_i$ to the nearest suitable facility:

$$\text{Coverage}(T) = \frac{\sum_i d_i \cdot \mathbb{1}[t_i \le T]}{\sum_i d_i}$$

A rough reach radius for a given drive time $t$ at effective speed $v$ and road circuity factor $\kappa$ is $R \approx \frac{v \cdot t}{\kappa}$. With $v = 60$ km/h, $t = 8$ h, and $\kappa = 1.25$ (circuity values around 1.2 to 1.3 are common [Inference]), $R \approx 384$ km.

#### Center of Gravity (Initial Siting)

The weighted center of gravity of demand points gives a starting point for facility siting:

$$x^* = \frac{\sum_i w_i x_i}{\sum_i w_i}, \qquad y^* = \frac{\sum_i w_i y_i}{\sum_i w_i}, \qquad w_i = v_i r_i$$

where $v_i$ is volume and $r_i$ is the transport rate for demand point $i$. The weighted mean minimizes weighted *squared* Euclidean distance, not linear transport cost. For minimum total weighted distance, use iterative methods such as the Weiszfeld algorithm. In practice, road networks, land availability, labor, and regulatory constraints require following up with a fuller optimization.

**Example**

```python
zones = [
    ("Z1", 10, 20, 500, 1.0),
    ("Z2", 40, 60, 300, 1.0),
    ("Z3", 70, 30, 200, 1.0),
]

total_w = sum(v * r for _, _, _, v, r in zones)
x_star = sum(x * v * r for _, x, _, v, r in zones) / total_w
y_star = sum(y * v * r for _, _, y, v, r in zones) / total_w

print(f"Center of gravity: ({x_star:.1f}, {y_star:.1f})")
```

**Output**

```plaintext
Center of gravity: (31.0, 34.0)
```

#### Capacitated Facility Location (Mixed-Integer Formulation)

Let $j$ index candidate facilities and $i$ index demand zones, with $d_i$ demand, $K_j$ capacity, $f_j$ fixed cost, $c_{ij}$ unit cost to serve zone $i$ from facility $j$, $x_{ij}$ the fraction of zone $i$ demand served by $j$, and $y_j$ a binary open decision.

$$\min \sum_j f_j y_j + \sum_i \sum_j c_{ij} d_i x_{ij}$$

Subject to:

$$\sum_j x_{ij} = 1 \;\; \forall i, \qquad \sum_i d_i x_{ij} \le K_j y_j \;\; \forall j, \qquad x_{ij} \le y_j, \qquad y_j \in \{0,1\}, \;\; 0 \le x_{ij} \le 1$$

A service constraint can be added by fixing $x_{ij} = 0$ whenever $t_{ij} > T_{max}$. Single sourcing is enforced by making $x_{ij}$ binary.

**Example** (using the PuLP modeling library with the bundled CBC solver):

```python
import pulp

zones = ["Z1", "Z2", "Z3"]
dcs = ["DC_A", "DC_B", "DC_C"]
demand = {"Z1": 500, "Z2": 300, "Z3": 200}
capacity = {"DC_A": 700, "DC_B": 600, "DC_C": 1000}
fixed = {"DC_A": 3000, "DC_B": 2200, "DC_C": 2500}
unit_cost = {
    ("Z1", "DC_A"): 2.0, ("Z1", "DC_B"): 4.5, ("Z1", "DC_C"): 3.0,
    ("Z2", "DC_A"): 3.0, ("Z2", "DC_B"): 2.0, ("Z2", "DC_C"): 3.5,
    ("Z3", "DC_A"): 5.0, ("Z3", "DC_B"): 2.5, ("Z3", "DC_C"): 3.0,
}

model = pulp.LpProblem("warehouse_location", pulp.LpMinimize)
y = pulp.LpVariable.dicts("open", dcs, cat="Binary")
x = pulp.LpVariable.dicts("share", (zones, dcs), lowBound=0, upBound=1)

model += (
    pulp.lpSum(fixed[j] * y[j] for j in dcs)
    + pulp.lpSum(unit_cost[(i, j)] * demand[i] * x[i][j]
                 for i in zones for j in dcs)
)

for i in zones:
    model += pulp.lpSum(x[i][j] for j in dcs) == 1
for j in dcs:
    model += pulp.lpSum(demand[i] * x[i][j] for i in zones) <= capacity[j] * y[j]
    for i in zones:
        model += x[i][j] <= y[j]

model.solve(pulp.PULP_CBC_CMD(msg=False))

print(pulp.LpStatus[model.status])
print({j: int(round(y[j].value())) for j in dcs})
print(pulp.value(model.objective))
```

**Output**

```plaintext
Optimal
{'DC_A': 0, 'DC_B': 0, 'DC_C': 1}
5650.0
```

For this data, a single facility (DC_C) is cheapest because its fixed-plus-variable cost ($2,500 + $3,150) undercuts the two-facility combinations ($7,300 or more). DC_A and DC_B alone cannot cover total demand of 1,000 units. If a service constraint prevents DC_C from serving a zone, the solution changes. Solver and version behavior may vary, but the optimal objective value does not.

#### Dock Door Sizing with Little's Law

The average number of trucks at the docks equals arrival rate times dwell time ($L = \lambda W$). To keep doors at a target utilization $\rho$:

$$D = \frac{\lambda \cdot t_{dwell}}{\rho}$$

With $\lambda = 10$ trucks per peak hour, dwell $t_{dwell} = 1.5$ h, and target utilization $\rho = 0.7$: $D = \frac{10 \times 1.5}{0.7} \approx 21.4$, so about 22 doors (inbound plus outbound combined). Staging space, yard capacity, and appointment scheduling affect the realized result.

#### Storage Capacity Sizing

**Example**

A regional DC handles 1,200,000 cases per year with 12 inventory turns, a 1.3 peak factor, 60 cases per pallet, 85% positional utilization, and selective racking with 5 levels and 3 pallets per bay width.

1. Average inventory: $1{,}200{,}000 / 12 = 100{,}000$ cases
2. Peak inventory: $100{,}000 \times 1.3 = 130{,}000$ cases
3. Pallets: $130{,}000 / 60 \approx 2{,}167$ pallets
4. Positions at 85% utilization: $2{,}167 / 0.85 \approx 2{,}549$ pallet positions
5. Bays: $2{,}549 / 15 \approx 170$ bays
6. Floor footprints: $2{,}549 / 5 \approx 510$

[Inference] Using about 3 m² of gross floor area per floor-level pallet footprint (including aisles) gives roughly 1,530 m² of storage, and adding about 30% for docks, staging, and offices gives roughly 2,000 m². The area-per-footprint factor depends on rack type, aisle width, and equipment, so treat it as a first-pass estimate.

### Facility Internal Design and Operations

#### Functional Zones and Process Flow

A typical distribution facility is organized around a linear or U-shaped flow:

1. **Receiving:** Unload, verify against ASN or purchase order, inspect, label.
2. **Put-away:** Move goods to reserve (bulk) storage or forward pick locations.
3. **Storage:** Reserve (pallet racking, drive-in, push-back, high-bay, AS/RS) and forward pick areas (carton flow, shelving, totes).
4. **Replenishment:** Move stock from reserve to pick faces.
5. **Picking:** Discrete, batch, wave, zone, cluster, or goods-to-person picking.
6. **Packing and value-added services:** Pack, label, kit, assemble.
7. **Sortation and consolidation:** Group by route, store, or carrier.
8. **Staging and shipping:** Stage, load, document, and dispatch.
9. **Returns and quality handling:** Inspect, grade, and re-enter or dispose.

#### Storage and Picking Technology Options

| Option | Best Fit | Trade-Off |
| --- | --- | --- |
| Selective pallet racking | Broad SKU range, direct access | Lower density |
| Drive-in / push-back / pallet flow | Deep lanes of few SKUs | Lower selectivity |
| AS/RS (pallet or mini-load) | High throughput, dense storage | High capital, less layout flexibility |
| Goods-to-person (shuttle, robotic) | High-volume each picking | Capital, system dependency |
| Autonomous mobile robots (AMR) | Flexible, scalable picking support | Needs congestion management |
| Sortation (tilt-tray, cross-belt, sliding shoe) | High parcel or case volume | Capital, maintenance |

#### Systems Architecture

- **ERP / OMS:** Order and inventory ownership and customer commitments.
- **WMS (warehouse management system):** Inventory location, task generation, putaway, picking, and replenishment logic.
- **WES / WCS (execution and control):** Orchestrates and controls automated equipment such as conveyors, sorters, shuttles, and robots.
- **TMS (transportation management system):** Plans loads, selects carriers, schedules dock appointments.
- **Yard management and dock scheduling:** Controls trailer movements and door assignment.
- **Visibility platform / control tower:** Aggregates events across nodes for tracking and exception management.

### Operating Models

| Model | Description | Advantages | Limitations |
| --- | --- | --- | --- |
| Owned and operated | Company owns the building and runs operations | Control, customization, long-term cost advantage at scale | Capital, fixed-cost risk |
| Leased, self-operated | Leased building, own labor and systems | Location flexibility, lower capital | Lease commitments |
| Public warehouse | Pay per pallet or per transaction | Flexibility, low commitment | Less control, variable service |
| Contract (3PL) | Dedicated or semi-dedicated, operated by a provider | Expertise, scalability | Switching cost, shared governance |
| Shared-user / multi-client | Provider shares space and labor across clients | Cost leverage, quick start | Limited customization |
| Overflow / peak | Temporary contracted capacity | Handles seasonality | Premium cost, onboarding time |

### Site Selection Criteria

- **Market proximity and service radius:** Population or demand density within the target delivery window.
- **Transportation access:** Interstate or highway connectivity, rail, port, and airport proximity, and carrier density.
- **Labor:** Availability, skill, wage levels, and turnover.
- **Real estate and utilities:** Land cost, building availability, power capacity (important for automation and refrigeration), and expansion room.
- **Regulatory and tax context:** Zoning, incentives, customs regimes, and environmental permitting.
- **Risk profile:** Flood, seismic, and weather exposure, plus political and supply continuity risk.
- **Network fit:** How the site interacts with existing nodes, including cannibalization of volume and lane balance.

### KPIs and Governance

| Level | KPI | What It Indicates |
| --- | --- | --- |
| Network | Cost per unit delivered, service coverage within target time, total inventory days | Overall efficiency and responsiveness |
| Network | On-time-in-full (OTIF), perfect order rate | Delivery reliability |
| Facility | Dock-to-stock time, inventory accuracy, storage utilization (cube and position) | Receiving and inventory health |
| Facility | Order cycle time, lines picked per labor hour, cost per order line | Fulfillment productivity |
| Facility | Dock door utilization, trailer dwell | Yard and transport interface performance |
| Inventory | Turns, days of supply, fill rate, stockout frequency | Inventory effectiveness |
| Reverse | Return processing time, recovery value percentage | Reverse-flow performance |

Governance usually includes a regular network review (often annual, or triggered by demand shifts, acquisitions, or service changes) using a baseline model, scenario analysis, and sensitivity testing.

### Resilience, Risk, and Sustainability

- **Redundancy versus efficiency:** Consolidated networks have lower cost but higher exposure to a single-site disruption. Resilience options include dual-node coverage of critical regions, flexible 3PL capacity, and pre-qualified backup lanes.
- **Strategic buffers:** Hold safety stock for high-criticality or long-lead items at nodes that are less exposed to the same disruption as primary supply.
- **Regionalization and nearshoring:** Shifting upstream flows to shorter lanes can reduce transit variability, with trade-offs in unit cost.
- **Capacity flexibility:** Modular automation, contingent labor, and overflow space help absorb peaks.
- **Sustainability:** Facility energy (renewable sourcing, efficient refrigeration and lighting), vehicle electrification at last-mile nodes, and network designs that cut empty miles and improve load factors. Estimated emissions benefits depend heavily on grid mix and vehicle type.

### Common Design Patterns

| Scenario | Typical Network Pattern | Notable Features |
| --- | --- | --- |
| Fast-moving consumer goods | Plant, CDC, RDCs, retailer DCs and cross-docks | Heavy pallet flow, retailer-specific compliance, high turnover |
| E-commerce retail | Inbound DC, regional FCs, sortation centers, delivery stations | Each picking, parcel networks, peak capacity management |
| Automotive manufacturing | Supplier hubs, sequencing centers near assembly plants | Tight JIT/JIS windows, line-sequence delivery |
| Aftermarket / spare parts | Central parts hub, regional hubs, forward stocking locations | Slow-moving, critical items, multi-echelon stocking |
| Pharmaceutical / healthcare | Controlled-environment DCs, cold-chain hubs | Regulatory compliance, serialization, temperature validation |
| Grocery | Ambient, chilled, and frozen DCs, store-delivery cross-docks | Short shelf life, temperature control, store-sequenced loads |

### Common Pitfalls

- Designing facilities for the current peak without modeling growth and flexibility.
- Optimizing each echelon separately, producing excess inventory and duplicated safety stock across echelons.
- Ignoring demand correlation, which overstates risk-pooling savings.
- Treating transport cost as fixed when moving the number or location of nodes changes lane density and mode choice.
- Under-sizing dock doors, yard, or staging, which then bottlenecks an otherwise well-sized building.
- Choosing automation before stabilizing SKU profile, order profile, and process design.
- Assigning roles by building type instead of by the decoupling function the node must serve.
- Neglecting reverse flow capacity, which can consume forward-flow space and labor.

**Conclusion**

Warehouse network design is the allocation of roles, inventory, and flows across echelons so that service targets are met at the lowest total cost with acceptable risk. Facility role (plant warehouse, central DC, regional DC, forward location, cross-dock, fulfillment center, last-mile station, or returns center) determines the inventory posture, handling unit, and design priorities of each node. The quantitative tools that support these decisions are risk pooling, total cost modeling, center-of-gravity analysis, mixed-integer facility location, and capacity sizing. They should be combined with qualitative factors (labor, regulation, risk, and operating model) and validated through scenario analysis.

**Related Topics**

- Multi-echelon inventory optimization (guaranteed-service and stochastic-service models)
- Distribution requirements planning (DRP) and replenishment policies
- Transportation mode selection and lane design (FTL, LTL, intermodal, parcel)
- Cross-docking operations and dock scheduling
- Warehouse layout, slotting, and material handling automation
- Warehouse management and execution system architecture (WMS, WES, WCS)
- Reverse logistics and closed-loop supply chain design
- Network design software and scenario modeling
- Supply chain resilience and dual-sourcing node strategy
- Last-mile delivery network design and micro-fulfillment
- Cold chain and regulated-product facility design
- Third-party and fourth-party logistics (3PL/4PL) sourcing models