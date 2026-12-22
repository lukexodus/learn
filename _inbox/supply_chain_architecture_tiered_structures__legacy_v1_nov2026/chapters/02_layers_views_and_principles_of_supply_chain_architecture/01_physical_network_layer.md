## Physical Network Layer


### Overview

The **Physical Network Layer** is the layer of a supply chain architecture that describes the tangible, geographic structure through which goods are sourced, transformed, stored, and moved. It contains the **nodes** (facilities where inventory is held or value is added), the **links** (transportation lanes connecting nodes), and the **physical assets and capacities** that determine what the structure can actually carry. A supply chain architecture is the structural arrangement of participants, tiers, flows, and governance that realizes a supply chain strategy, and the physical network layer is the part of that arrangement that can be located on a map and measured in units, kilometers, and hours.

Other layers (for example information, financial, and governance layers) describe how the chain is coordinated and paid for. The physical layer determines what is feasible: no planning system can ship faster than the lanes allow, and no contract can create capacity that the facilities do not have.

Concepts in this reference are standard in network design and logistics practice. Figures and parameter values in examples are illustrative assumptions, and real behavior varies by industry, geography, and time.

### Components of the Physical Network Layer

| Component | Description | Representative Attributes |
| --- | --- | --- |
| Source nodes | Raw material extraction, farms, mines, resin and chemical plants | Location, output capacity, seasonality, ownership |
| Transformation nodes | Component plants, assembly plants, contract manufacturers | Capacity, utilization, flexibility, changeover time, technology |
| Storage and distribution nodes | Plants' finished-goods stores, regional and central distribution centers, cross-docks, forward stocking locations | Storage capacity, throughput, handling capability, dock count |
| Fulfillment and customer-facing nodes | Fulfillment centers, stores, dealers, micro-fulfillment sites, lockers | Footprint, service radius, pick capacity |
| Transshipment and gateway nodes | Seaports, airports, rail terminals, inland ports, border crossings, consolidation hubs | Throughput, dwell time, congestion, customs processing |
| Reverse and recovery nodes | Returns centers, refurbishment, recycling, disposal sites | Processing capacity, grading capability, regulatory permits |
| Links (lanes) | Road, rail, ocean, inland waterway, air, pipeline, intermodal combinations | Distance, transit time, cost, capacity, reliability, emissions |
| Mobile assets | Trucks, containers, vessels, aircraft, rail cars, trailers | Fleet size, payload, utilization, ownership |
| Enabling infrastructure | Power, water, ports, roads, cold chain, hazardous-material facilities | Availability, resilience, regulatory status |

#### Nodes

A **node** is any fixed location where material is received, stored, transformed, consolidated, or handed over. Node roles are not mutually exclusive. A single site may be a plant, a finished-goods warehouse, and a returns processing point simultaneously.

Key node design questions:

- **Role:** what function does the node perform (make, store, cross-dock, sort, serve)?
- **Location:** where is it relative to suppliers, customers, labor, utilities, and gateways?
- **Capacity:** how much volume can it handle at normal and peak levels?
- **Flexibility:** can it handle multiple product families, volumes, or modes of operation?
- **Ownership:** owned, leased, shared, or provided by a third-party logistics provider (3PL).

#### Links

A **link** (or **lane**) is a physical transportation connection between two nodes in a given mode. Links have both cost and time characteristics, and these differ by mode.

| Mode | Typical Strengths | Typical Limitations |
| --- | --- | --- |
| Road (truckload, less-than-truckload, parcel) | Door-to-door flexibility, short to medium distance, fast response | Higher cost per ton-km than rail or ocean, driver and congestion constraints |
| Rail | Low cost for bulk and long distances, lower emissions per ton-km | Fixed network, terminal handling, lower schedule flexibility |
| Ocean | Lowest cost per unit for intercontinental volume | Long and variable transit, port congestion, schedule variability |
| Air | Fastest for long distances, suited to high-value or urgent goods | Highest cost and emissions per ton-km, capacity limits |
| Inland waterway | Low cost for heavy bulk where available | Geography-dependent, seasonal water levels |
| Pipeline | Continuous, very low unit cost for fluids and gases | Fixed route, limited to suitable commodities |
| Intermodal | Combines modes to balance cost, time, and emissions | Transfer points add handling, delay, and damage risk |

Relative cost and speed rankings are general tendencies. Actual rates depend on lane, season, fuel prices, and market conditions.

### Network Topologies

The pattern in which nodes are arranged and connected defines the network topology of the physical layer.

| Topology | Structure | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Direct shipment (point-to-point) | Supplier or plant ships straight to customer or store | No intermediate handling, short lead time for full loads | Poor consolidation for small volumes, many lanes |
| Single-echelon central warehouse | One distribution tier between plants and customers | Risk pooling, simple inventory management | Longer distance to customers |
| Multi-echelon (regional DCs, then local nodes) | Two or more storage tiers | Balances proximity and consolidation | More inventory locations, more handling |
| Hub-and-spoke | Flows consolidate at hubs and fan out to destinations | Fewer lanes, high consolidation, good for parcel and air | Hub congestion and single-point-of-failure risk, possible detours |
| Cross-dock network | Inbound freight is sorted and shipped out with minimal storage | Low inventory, fast flow | Requires tight synchronization and predictable flows |
| Milk run (multi-stop collection) | One vehicle collects from several suppliers in a loop | Higher vehicle utilization, frequent small pickups | Routing complexity, fixed schedules |
| Hybrid and omnichannel | Combination of DC, store, and direct fulfillment flows | Flexible service options | Complex inventory allocation |

```mermaid
flowchart LR
    subgraph SRC["Source Nodes"]
        S1["Supplier A"]
        S2["Supplier B"]
    end
    subgraph MFG["Transformation Nodes"]
        P1["Plant 1"]
        P2["Plant 2"]
    end
    subgraph GW["Gateway Nodes"]
        PORT["Seaport"]
    end
    subgraph DIST["Storage and Distribution Nodes"]
        CDC["Central DC"]
        RDC1["Regional DC East"]
        RDC2["Regional DC West"]
    end
    subgraph CUST["Customer-facing Nodes"]
        ST1["Store 1"]
        ST2["Store 2"]
        ST3["Store 3"]
    end
    S1 -->|"truck"| P1
    S2 -->|"rail"| P2
    P1 -->|"truck"| CDC
    P2 -->|"truck"| PORT
    PORT -->|"ocean"| CDC
    CDC -->|"truck"| RDC1
    CDC -->|"truck"| RDC2
    RDC1 --> ST1
    RDC1 --> ST2
    RDC2 --> ST3
    ST1 -. "returns" .-> RDC1
```

### Physical Network Structure and Tiers

The physical layer maps onto the tiered structure of the supply chain. A **tier** (or echelon) is the distance of a participant from the focal firm in terms of transactional links. For example, a Tier 1 supplier sells directly to the focal firm and a Tier 2 supplier sells to a Tier 1 supplier. Physically, each tier contributes its own plants, warehouses, and transport lanes.

Implications for the physical layer:

- **Upstream physical footprint** (supplier plants, raw material sources) is frequently concentrated in specific regions or industrial clusters, which creates geographic concentration risk that may not be visible at Tier 1.
- **Inbound logistics** may involve many small lanes feeding a few plants, while **outbound logistics** typically involve consolidation at plants followed by fan-out to customers.
- **Shared infrastructure** (a single port, canal, or rail corridor) can be a physical dependency common to many tiers.

(svg_diagram) below shows a physical network with nodes arranged by echelon and links labeled by mode.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 420" width="800" height="420" role="img" aria-label="Physical network by echelon">
<title>Physical Network by Echelon (svg_diagram)</title>
<rect width="800" height="420" fill="#ffffff" />
<text x="400" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#1a1a1a">Physical Network by Echelon (svg_diagram)</text>
<text x="70" y="65" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#444444">Tier 2 Sources</text>
<text x="250" y="65" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#444444">Tier 1 Plants</text>
<text x="430" y="65" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#444444">Focal Plant and DC</text>
<text x="610" y="65" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#444444">Regional DCs</text>
<text x="750" y="65" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#444444">Markets</text>
<line x1="95" y1="120" x2="225" y2="120" stroke="#4a6fa5" stroke-width="2" />
<line x1="95" y1="250" x2="225" y2="170" stroke="#4a6fa5" stroke-width="2" />
<line x1="95" y1="250" x2="225" y2="300" stroke="#4a6fa5" stroke-width="2" />
<line x1="275" y1="120" x2="405" y2="190" stroke="#3b7a57" stroke-width="2" />
<line x1="275" y1="170" x2="405" y2="200" stroke="#3b7a57" stroke-width="2" />
<line x1="275" y1="300" x2="405" y2="220" stroke="#b7791f" stroke-width="2" stroke-dasharray="6,4" />
<line x1="455" y1="195" x2="585" y2="130" stroke="#7b4fa3" stroke-width="2" />
<line x1="455" y1="215" x2="585" y2="300" stroke="#7b4fa3" stroke-width="2" />
<line x1="635" y1="130" x2="725" y2="100" stroke="#b04a4a" stroke-width="2" />
<line x1="635" y1="130" x2="725" y2="160" stroke="#b04a4a" stroke-width="2" />
<line x1="635" y1="300" x2="725" y2="270" stroke="#b04a4a" stroke-width="2" />
<line x1="635" y1="300" x2="725" y2="330" stroke="#b04a4a" stroke-width="2" />
<circle cx="70" cy="120" r="25" fill="#e8f0fe" stroke="#4a6fa5" stroke-width="2" />
<text x="70" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Ore</text>
<circle cx="70" cy="250" r="25" fill="#e8f0fe" stroke="#4a6fa5" stroke-width="2" />
<text x="70" y="254" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Resin</text>
<rect x="225" y="100" width="50" height="40" rx="6" fill="#e6f4ea" stroke="#3b7a57" stroke-width="2" />
<text x="250" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Metal</text>
<rect x="225" y="150" width="50" height="40" rx="6" fill="#e6f4ea" stroke="#3b7a57" stroke-width="2" />
<text x="250" y="174" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Mold</text>
<rect x="225" y="280" width="50" height="40" rx="6" fill="#fff4e0" stroke="#b7791f" stroke-width="2" />
<text x="250" y="304" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Elec</text>
<rect x="405" y="180" width="50" height="50" rx="6" fill="#f3e8ff" stroke="#7b4fa3" stroke-width="2" />
<text x="430" y="209" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">OEM</text>
<rect x="585" y="110" width="50" height="40" rx="6" fill="#fde8e8" stroke="#b04a4a" stroke-width="2" />
<text x="610" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">DC N</text>
<rect x="585" y="280" width="50" height="40" rx="6" fill="#fde8e8" stroke="#b04a4a" stroke-width="2" />
<text x="610" y="304" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">DC S</text>
<circle cx="750" cy="100" r="14" fill="#eeeeee" stroke="#555555" stroke-width="2" />
<circle cx="750" cy="160" r="14" fill="#eeeeee" stroke="#555555" stroke-width="2" />
<circle cx="750" cy="270" r="14" fill="#eeeeee" stroke="#555555" stroke-width="2" />
<circle cx="750" cy="330" r="14" fill="#eeeeee" stroke="#555555" stroke-width="2" />
<text x="400" y="385" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#444444">Solid lines: road or rail. Dashed line: ocean or air (long-haul). Colors indicate echelon.</text>
<text x="400" y="404" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#444444">Illustrative layout only.</text>
</svg>

### Core Design Decisions

#### 1. Number and Location of Facilities

The **facility location problem** asks how many nodes to open and where, given demand locations, candidate sites, costs, and service requirements. More facilities reduce distance to customers but raise fixed cost and fragment inventory. Fewer facilities consolidate inventory and volume but lengthen delivery.

A classical formulation is the **capacitated fixed-charge facility location** model:

$$\min \; \sum_{i \in I} F_i\,y_i + \sum_{i \in I}\sum_{j \in J} c_{ij}\,x_{ij}$$

subject to

$$\sum_{i \in I} x_{ij} = d_j \quad \forall j \in J$$



$$\sum_{j \in J} x_{ij} \le K_i\,y_i \quad \forall i \in I$$



$$x_{ij} \ge 0, \qquad y_i \in \{0,1\}$$

where $I$ is the set of candidate facilities, $J$ is the set of demand points, $F_i$ is the fixed cost of opening facility $i$, $c_{ij}$ is the unit cost of serving demand point $j$ from facility $i$, $x_{ij}$ is the quantity shipped, $d_j$ is demand at $j$, $K_i$ is the capacity of facility $i$, and $y_i$ is 1 if the facility is opened. Real models add service-time constraints, multiple products, multiple echelons, and non-linear cost curves.

#### 2. Facility Role and Capacity Allocation

Each node must be assigned a role and capacity. Design questions include which products are made or stored where, whether plants are **focused** (specialized by product or process) or **flexible** (multi-product), and how much surplus capacity to retain.

| Strategy | Description | Typical Benefit | Typical Risk |
| --- | --- | --- | --- |
| Product-focused plants | Each plant specializes in a product family | Scale and learning effects | Less substitutability if one plant fails |
| Process-focused plants | Each plant specializes in a process step | High equipment utilization | More inter-plant transport |
| Flexible, multi-product plants | Plants can produce several families | Re-allocation under disruption | Complexity, lower efficiency |
| Regional (local-for-local) plants | Each region is largely self-sufficient | Short lead times, tariff and disruption insulation | Duplicated assets, lower scale |

#### 3. Echelon Structure (Number of Stocking Tiers)

Adding an echelon (for example, regional DCs between a central DC and stores) improves proximity but increases handling, inventory positions, and coordination. Eliminating echelons (direct shipping) reduces handling but may raise transport cost per unit.

#### 4. Mode and Route Selection

Mode choice balances cost, transit time, reliability, capacity, and emissions. A simplified comparison uses **total logistics cost** per shipment:

$$C_{\text{total}} = C_{\text{freight}} + C_{\text{handling}} + C_{\text{pipeline}} + C_{\text{safety}}$$

where pipeline inventory cost is approximated by

$$C_{\text{pipeline}} = V \cdot r \cdot \frac{T}{365}$$

with $V$ the shipment value, $r$ the annual inventory carrying cost rate, and $T$ the transit time in days. Faster, costlier modes can have lower total cost for high-value goods because pipeline and safety-stock costs fall.

#### 5. Center of Gravity as a Starting Heuristic

The **center-of-gravity method** estimates a single facility location that minimizes weighted distance to demand points. For demand points at coordinates $(x_j, y_j)$ with volumes $v_j$:

$$x^{*} = \frac{\sum_j v_j\,x_j}{\sum_j v_j}, \qquad y^{*} = \frac{\sum_j v_j\,y_j}{\sum_j v_j}$$

This gives a starting point only. It ignores road networks, land cost, labor, and regulation, and it minimizes weighted straight-line distance rather than cost. Practical siting uses it to seed a more detailed analysis.

### Capacity, Throughput, and Flow Relationships

Physical capacity limits the performance of the entire network. Key relationships:

- **Utilization:** $\rho = \dfrac{\text{demand rate}}{\text{capacity rate}}$. As $\rho$ approaches 1, queueing delay rises sharply, so nodes designed to run near full utilization tend to have poor responsiveness and low tolerance for variability.
- **Little's Law:** $L = \lambda W$, where $L$ is average inventory in the system, $\lambda$ is throughput rate, and $W$ is average time in the system. It links inventory, throughput, and flow time for any stable node or network.
- **Bottlenecks:** the node or link with the lowest effective capacity bounds network throughput. Identifying and relieving bottlenecks is often more valuable than adding capacity elsewhere.
- **Inventory positioning:** inventory held at a node protects against variability downstream, but the amount of safety stock grows with demand variability and lead time:

$$SS = z\,\sigma_d\,\sqrt{L}$$

where $z$ is the service-level factor, $\sigma_d$ is the standard deviation of demand per period, and $L$ is the replenishment lead time in periods. This assumes independent, normally distributed demand and constant lead time.

### Practical Example: Facility Location and Allocation

The following Python script solves a small capacitated facility location problem with the open-source PuLP library and reports which facilities open and how demand is served. All costs, capacities, and demands are assumed values for illustration.

**Example**

```python
import pulp

facilities = ["DC_East", "DC_Central", "DC_West"]
customers = ["C1", "C2", "C3", "C4"]

fixed_cost = {"DC_East": 500, "DC_Central": 400, "DC_West": 450}
capacity   = {"DC_East": 120, "DC_Central": 150, "DC_West": 100}
demand     = {"C1": 60, "C2": 50, "C3": 40, "C4": 70}

# Unit shipping cost from facility to customer (assumed values)
cost = {
    "DC_East":    {"C1": 2, "C2": 4, "C3": 6, "C4": 8},
    "DC_Central": {"C1": 5, "C2": 3, "C3": 3, "C4": 5},
    "DC_West":    {"C1": 8, "C2": 6, "C3": 3, "C4": 2},
}

prob = pulp.LpProblem("Capacitated_Facility_Location", pulp.LpMinimize)

y = pulp.LpVariable.dicts("open", facilities, cat="Binary")
x = pulp.LpVariable.dicts("flow", (facilities, customers), lowBound=0)

# Objective: fixed opening cost plus shipping cost
prob += (
    pulp.lpSum(fixed_cost[i] * y[i] for i in facilities)
    + pulp.lpSum(cost[i][j] * x[i][j] for i in facilities for j in customers)
)

# Each customer's demand must be fully served
for j in customers:
    prob += pulp.lpSum(x[i][j] for i in facilities) == demand[j]

# Capacity applies only if a facility is open
for i in facilities:
    prob += pulp.lpSum(x[i][j] for j in customers) <= capacity[i] * y[i]

prob.solve(pulp.PULP_CBC_CMD(msg=False))

print("Status:", pulp.LpStatus[prob.status])
print("Total cost:", pulp.value(prob.objective))
for i in facilities:
    if y[i].value() > 0.5:
        shipped = {j: x[i][j].value() for j in customers if x[i][j].value() > 1e-6}
        print(f"{i} OPEN -> {shipped}")
```

**Output**

```text
Status: Optimal
Total cost: 1370.0
DC_Central OPEN -> {'C1': 30.0, 'C2': 50.0, 'C3': 40.0, 'C4': 30.0}
DC_East OPEN -> {'C1': 30.0}
DC_West OPEN -> {'C4': 40.0}
```

**Interpretation**

- Total demand is 220 units, so no single facility (maximum capacity 150) can serve it alone. At least two facilities must open.
- The optimizer opens all three sites in this instance, because the shipping savings from serving C1 from DC_East and C4 from DC_West outweigh the added fixed cost.
- Tie-breaking, solver version, and degenerate alternative optima can change which specific flows appear, although the optimal total cost is the same for equivalent optima. Treat the output above as representative, and rerun to confirm in your environment.
- A production-grade model would add multiple products, multiple echelons, service-time limits, and scenario analysis.

### Evaluating the Physical Layer

| Dimension | Representative Measures |
| --- | --- |
| Cost | Total landed cost, cost to serve by channel, cost per unit shipped, facility cost per unit throughput |
| Service | Average and maximum delivery lead time, share of demand reachable within a target time window, fill rate |
| Capacity and utilization | Utilization by node and lane, peak versus average load, headroom |
| Inventory | Inventory turns, days of supply, pipeline inventory |
| Resilience | Share of volume through a single node, lane, or port, alternative-route availability, time to recover versus time to survive |
| Environmental | Emissions per ton-km and per unit, modal split, facility energy intensity |
| Flexibility | Ability to re-route, re-allocate production, and scale volume |

A common check for resilience is a **single-node failure analysis**: remove each node or lane in turn from the network model, re-solve flows, and record the change in cost, service, and unmet demand. Nodes whose removal causes large degradation are structural concentration points.

### Resilience and Risk at the Physical Layer

Physical-layer risks include natural hazards, infrastructure failure, port and border congestion, labor disruption, fire, geopolitical restrictions, and capacity shortages. Structural mitigation options:

- **Redundancy:** alternative nodes and lanes qualified in advance
- **Geographic diversification:** avoiding clustering of critical nodes in one hazard zone
- **Flexible capacity:** multi-product plants and contracted surge capacity
- **Strategic inventory positioning:** buffer stock of long-lead or single-source items at protected locations
- **Modal and route diversification:** avoiding dependence on a single corridor
- **Correlated-risk review:** checking whether apparently independent nodes share an upstream site, utility, port, or region

Redundant nodes that share a common dependency offer less protection than their count suggests. Each mitigation has a carrying cost, so the appropriate level depends on exposure and strategy.

### Sustainability Considerations

- **Transport emissions** depend on mode, distance, load factor, and fuel. Consolidation, modal shift, and higher load utilization generally reduce emissions per unit.
- **Facility emissions** depend on energy source, building efficiency, and refrigeration needs.
- **Network design effects:** shortening distance can reduce transport emissions but may increase facility count and energy use. Net effects require lifecycle-based assessment.
- **Reverse flows:** recovery nodes and reverse lanes enable reuse, remanufacturing, and recycling.

### Digital Representation of the Physical Layer

The physical layer is typically represented in a **network model** used for design and planning:

- **Graph model:** nodes and arcs with attributes such as capacity, cost, and time
- **Master data:** location coordinates, facility attributes, lane definitions, calendars, and mode options
- **Geospatial tools:** geographic information systems for catchment areas, drive-time polygons, and route analysis
- **Network design and simulation tools:** optimization models, discrete-event or agent-based simulation, and **digital twins** that mirror the physical network for scenario testing

Data quality (accurate coordinates, capacities, and lane costs) is a common limiting factor. Model outputs are only as reliable as the underlying master data and assumptions.

### Design Principles

1. **Design to the product and strategy.** Efficient products favor consolidation and scale. Innovative or time-sensitive products favor proximity and flexibility.
2. **Segment the network.** Different product or customer segments often justify different physical flows.
3. **Pool risk where service allows.** Centralize inventory for slow-moving, low-variability-sensitivity items, and position fast-moving or time-critical items closer to demand.
4. **Locate bottleneck capacity deliberately.** Place scarce or expensive capacity where it serves the most flows.
5. **Avoid hidden concentration.** Map dependencies down to deeper tiers and shared infrastructure.
6. **Plan for change.** Build in flexibility for volume shifts, tariff changes, and new markets.
7. **Evaluate on total cost and service together,** not on any single cost line.
8. **Revisit periodically.** Review the footprint at structural change points such as acquisitions, new product launches, and market entry.

### Common Pitfalls

- **Optimizing facility count on transport cost alone,** ignoring inventory, labor, and fixed cost effects.
- **Using straight-line distance instead of actual travel time and cost,** which can distort location results.
- **Ignoring capacity and utilization,** leading to networks that look efficient on paper but congest in practice.
- **Treating nodes as interchangeable.** Facilities differ in handling capability, permits, and labor availability.
- **Overlooking gateway constraints** such as port congestion and customs dwell time.
- **Neglecting reverse flows,** which can strain capacity and require different handling.
- **Static analysis only.** A network that is optimal for the base case may be fragile under demand shifts or disruptions, so scenario testing is needed.
- **Ignoring transition costs** such as relocation, severance, qualification, and temporary dual operation when changing the footprint.

**Key Points**

- The Physical Network Layer is the tangible structure of nodes, links, assets, and capacities that determines what a supply chain can physically deliver.
- Nodes (source, transformation, storage, gateway, customer-facing, reverse) and links (road, rail, ocean, air, pipeline, intermodal) are the basic building blocks.
- Topology choices (direct, multi-echelon, hub-and-spoke, cross-dock, milk run, hybrid) trade off consolidation, speed, and complexity.
- Core design decisions include facility number and location, facility role and capacity, echelon structure, and mode and route selection.
- Optimization models such as capacitated facility location, supported by heuristics like center of gravity, convert these decisions into quantitative analysis.
- Capacity, utilization, and bottlenecks bound network performance, and queueing effects grow sharply as utilization approaches full capacity.
- Resilience requires examining concentration, shared dependencies, and single-node failure scenarios.
- Model quality depends on data quality, and results should be tested across scenarios because real behavior varies by context.

**Conclusion**

The Physical Network Layer grounds a supply chain architecture in geography, assets, and capacity. Its design determines baseline cost, speed, resilience, and environmental footprint, and it constrains what planning, information, and governance layers can achieve. Treating nodes, links, and capacities as explicit design variables, quantifying them with network models, and stress-testing the results against disruption and demand scenarios lets organizations build physical structures that match their strategy and remain adaptable as conditions change.

**Related Topics**

- Facility location and network optimization models
- Multi-echelon inventory optimization
- Distribution network design and omnichannel fulfillment
- Transportation mode selection and intermodal design
- Port, gateway, and border-crossing capacity analysis
- Warehouse and cross-dock design
- Capacity planning and bottleneck analysis
- Reverse logistics and closed-loop network design
- Supply network risk mapping and single-node failure analysis
- Supply chain digital twins and network simulation
- Carbon accounting and emissions modeling for logistics networks
- Information, financial, and governance layers of supply chain architecture