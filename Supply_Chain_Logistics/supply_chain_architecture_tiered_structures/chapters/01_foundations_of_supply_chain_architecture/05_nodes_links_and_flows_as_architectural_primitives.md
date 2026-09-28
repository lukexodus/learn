## Nodes, Links, and Flows as Architectural Primitives


### Overview

Every supply chain, regardless of industry or scale, can be decomposed into three fundamental architectural primitives: **nodes** (entities that perform transformation, storage, or decision-making), **links** (the connections across which movement occurs), and **flows** (the actual content moving through links). This node-link-flow abstraction is the graph-theoretic foundation used across network design, simulation, and optimization models in supply chain engineering.

**Key Points**

- Nodes = **where** things happen (points of transformation or accumulation).
- Links = **how** nodes are connected (the pathways).
- Flows = **what** moves and in **which direction**, with associated volume, velocity, and variability.
- Together they form a directed, often cyclic, multi-echelon graph structure.

---

### Nodes

A node is any discrete entity in the network where material, information, or capital is received, transformed, stored, or dispatched.

#### Types of Nodes by Function

- **Source nodes**: raw material extraction or supplier facilities.
- **Transformation nodes**: manufacturing plants, assembly lines, processing centers.
- **Storage/consolidation nodes**: warehouses, distribution centers (DCs), cross-dock facilities.
- **Decision nodes**: planning hubs, control towers — not always physical, but structurally significant since they govern flow-routing logic.
- **Demand/sink nodes**: retail stores, end customers, service points.

#### Node Attributes

Each node typically carries a set of parameters relevant to modeling and optimization:

| Attribute | Description |
| --- | --- |
| Capacity | Maximum throughput or storage volume per period |
| Processing/dwell time | Time required to transform or hold flow |
| Cost structure | Fixed (facility) and variable (per-unit) costs |
| Location | Geographic coordinates, affecting link distances |
| Echelon/tier | Position in the network hierarchy (see Tiered Structures) |

#### Node Behavior

Nodes are not passive pass-throughs; they impose delay, cost, and often variability (e.g., yield loss in manufacturing nodes, order-picking errors in DC nodes). In queueing-theoretic treatments of supply networks, nodes are frequently modeled as **service stations** with arrival and service rate distributions.

---

### Links

A link (or arc/edge) represents the pathway connecting two nodes across which a flow travels.

#### Types of Links

- **Physical transportation links**: truck routes, rail lines, ocean freight lanes, air corridors — each with distinct cost, speed, capacity, and reliability profiles.
- **Information links**: EDI channels, API connections, order-transmission pathways.
- **Financial links**: payment and invoicing pathways (often lagging physical flow — a source of the cash-to-cash cycle gap).

#### Link Attributes

| Attribute | Description |
| --- | --- |
| Lead time | Transit time, often stochastic (mean + variance) |
| Capacity | Maximum flow volume per period (e.g., truckload limits) |
| Cost function | Often piecewise (e.g., LTL vs. FTL pricing breakpoints) |
| Mode | Truck, rail, ship, air, pipeline, or digital channel |
| Directionality | Unidirectional (most physical flows) vs. bidirectional (information/returns) |

#### Link Topology Patterns

- **Direct ship**: single link from source to destination, bypassing intermediate nodes.
- **Hub-and-spoke**: links converge at a consolidation node before radiating outward — reduces link count from $O(n^2)$ to $O(n)$ at the cost of added dwell time.
- **Point-to-point mesh**: every node linked to every other — minimizes lead time but maximizes link management complexity and cost.

---

### Flows

A flow is the actual content transiting a link between nodes. Supply chain architecture typically recognizes three coupled but distinct flow types.

#### 1. Material (Physical) Flow

- Moves predominantly **downstream** (supplier → manufacturer → distributor → retailer → customer), with a **reverse logistics** component moving upstream (returns, recycling, repairs).
- Characterized by volume, weight, perishability, and handling requirements.

#### 2. Information Flow

- Moves **bidirectionally**: demand signals travel upstream (POS data, orders, forecasts), while status signals travel downstream (order confirmations, shipment tracking, ETAs).
- Information flow velocity and fidelity directly affect the **bullwhip effect** — delayed or distorted upstream information amplifies variability at each preceding tier.

#### 3. Financial Flow

- Predominantly moves **upstream** (payments for goods/services), though incentives, rebates, and consignment arrangements can move it downstream.
- Governed by payment terms (e.g., Net-30, Net-60), which structurally affect working capital positions across the chain.

```mermaid
flowchart LR
    subgraph Tier2["Tier-2 Supplier (Node)"]
        S2[Raw Material Source]
    end
    subgraph Tier1["Tier-1 Supplier (Node)"]
        S1[Component Manufacturer]
    end
    subgraph OEM["OEM Plant (Node)"]
        M[Assembly]
    end
    subgraph DC["Distribution Center (Node)"]
        D[Storage & Consolidation]
    end
    subgraph Retail["Retail (Node)"]
        R[Point of Sale]
    end

    S2 -- Material Flow --> S1
    S1 -- Material Flow --> M
    M -- Material Flow --> D
    D -- Material Flow --> R

    R -. Information Flow (Demand Signal) .-> D
    D -. Information Flow .-> M
    M -. Information Flow .-> S1
    S1 -. Information Flow .-> S2

    R == Financial Flow ==> D
    D == Financial Flow ==> M
    M == Financial Flow ==> S1
    S1 == Financial Flow ==> S2
```

---

### Composability: From Primitives to Network Architecture

The node-link-flow abstraction is compositional — larger architectural patterns (tiered structures, hub-and-spoke networks, hybrid push-pull systems) are all describable as specific arrangements of these primitives.

- **Echelon depth** = number of node layers a flow crosses from source to sink.
- **Network density** = ratio of actual links to possible links among nodes.
- **Flow velocity** = inverse function of cumulative node dwell time and link lead time along a path.
- **Bottleneck identification**: in graph terms, the node or link with the lowest capacity relative to demand along the **critical path** constrains total network throughput (analogous to the theory of constraints).

---

### Practical Example: Simplified Retail Supply Chain Graph

```mermaid
flowchart TD
    A[Node: Overseas Factory] -->|Link: Ocean Freight, 30-day lead time| B[Node: Port DC]
    B -->|Link: Rail, 5-day lead time| C[Node: Regional DC]
    C -->|Link: Truck, 1-day lead time| D[Node: Retail Store]
    D -->|Flow: Customer Purchase| E[Node: Customer]
```

**Example (Quantitative)**: If the overseas factory node has a maximum monthly capacity of 50,000 units, and the ocean freight link has a fixed sailing schedule (weekly departures, 2,000-unit vessel capacity per sailing), the **link capacity** ($4 \times 2000 = 8000$ units/month) — not the node capacity — becomes the binding constraint on flow, illustrating that architecture-level bottleneck analysis must evaluate both node and link constraints jointly.

---

### [Inference] Modeling Implications

Because nodes and links each carry independent capacity, cost, and time attributes, most formal network design models (e.g., mixed-integer linear programs for facility location) represent the system explicitly as a graph $G = (N, L)$ with flow variables $x_{ij}$ per link. This formalization is standard in the operations research literature, though the specific attributes modeled (e.g., whether lead-time variance is included) vary by the sophistication and purpose of the model.

---

**Related Topics**

- Tiered Structures and Echelon Design
- The Bullwhip Effect: Information Flow Distortion Across Nodes
- Network Design Optimization (Facility Location, Flow Assignment Models)
- Hub-and-Spoke vs. Point-to-Point Network Topologies
- Reverse Logistics as a Distinct Flow Category
- Capacity and Bottleneck Analysis Across Node-Link Systems