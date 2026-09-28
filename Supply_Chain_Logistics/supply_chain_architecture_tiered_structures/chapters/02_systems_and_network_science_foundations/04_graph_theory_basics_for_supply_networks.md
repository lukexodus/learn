## Graph Theory Basics for Supply Networks


### Overview

Graph theory provides the formal vocabulary for representing a supply chain as nodes (facilities, suppliers, customers) connected by edges (material, information, or financial flows). This formalization enables quantitative analysis of structure — connectivity, criticality, distance, and robustness — that qualitative process maps cannot support.

**Key Points**

- A supply chain is formally represented as a graph $G = (V, E)$, with nodes as entities and edges as relationships/flows
- Graphs can be directed or undirected, weighted or unweighted, depending on what aspect of the supply chain is being modeled
- Degree, paths, and connectivity are the basic structural metrics that underlie more advanced network-science concepts (centrality, robustness) covered later in this chapter
- Different supply chain questions require different graph representations — there is no single "correct" graph model of a given supply chain

### Formal Definition

A graph is defined as $G = (V, E)$, where $V$ is a set of vertices (nodes) and $E$ is a set of edges (connections between node pairs).

#### Mapping Supply Chain Entities to Graph Elements

| Graph Element | Supply Chain Interpretation |
| --- | --- |
| Vertex/Node | A facility, supplier, distribution center, retail location, or customer |
| Edge | A physical flow (material shipment), information flow (order/forecast data), or financial flow (payment) between two nodes |
| Edge weight | Flow volume, cost, lead time, or capacity on that connection |
| Edge direction | Direction of material/information flow (e.g., supplier → manufacturer) |

### Directed vs. Undirected Graphs

Supply chain flows are almost always directional — material moves from supplier to manufacturer, not the reverse — so supply networks are typically modeled as **directed graphs** (digraphs), where each edge $(u, v)$ is distinct from $(v, u)$.

```mermaid
graph LR
    S1["Supplier A"] --> M["Manufacturer"]
    S2["Supplier B"] --> M
    M --> D1["Distributor 1"]
    M --> D2["Distributor 2"]
    D1 --> R1["Retailer X"]
    D2 --> R2["Retailer Y"]
```

An undirected representation is occasionally used for questions where directionality is not the relevant property — for instance, modeling which facilities share a common transportation corridor or geographic region, where the relationship is symmetric by construction.

### Weighted vs. Unweighted Graphs

An **unweighted** graph captures only the existence of a connection (a supplier ships to a plant, or does not). A **weighted** graph attaches a numeric value to each edge, representing whatever quantity is relevant to the analysis:

- **Flow weight**: units shipped per period
- **Cost weight**: freight cost or landed cost per unit along that edge
- **Lead-time weight**: time required to traverse that edge
- **Capacity weight**: maximum throughput the edge can support

The choice of weight fundamentally changes which questions the graph can answer. A graph weighted by lead time supports shortest-time-path analysis; the same graph weighted by cost supports minimum-cost-path analysis — these are generally different paths through the same topology.

### Degree

The **degree** of a node is the number of edges incident to it. In a directed graph, this splits into two distinct measures:

$$\deg^{in}(v) = \text{number of edges pointing into } v$$



$$\deg^{out}(v) = \text{number of edges pointing out of } v$$

**Supply chain interpretation**: a manufacturer's in-degree is its number of direct suppliers; its out-degree is its number of direct downstream customers or distribution points.

#### Example

A manufacturer sourcing from 4 raw material suppliers and shipping to 12 distribution centers has $\deg^{in} = 4$ and $\deg^{out} = 12$ in the material-flow graph. A node with high in-degree relative to the network average is a potential aggregation point of upstream risk (dependent on many inputs converging); a node with high out-degree is a potential single point of downstream disruption impact if it fails, since many downstream nodes depend on it — this out-degree-based risk concept is formalized later in this chapter under centrality measures.

### Paths and Path Length

A **path** is a sequence of edges connecting one node to another through the graph. **Path length** can be measured in different units depending on the edge weight in use:

- **Hop count**: number of edges traversed (unweighted path length)
- **Cumulative lead time**: sum of lead-time weights along the path
- **Cumulative cost**: sum of cost weights along the path

#### Example: Multiple Path Metrics on the Same Topology

Consider a path from Supplier A to Retailer X passing through a Manufacturer and one Distributor: 3 hops. If each edge is weighted by lead time (5 days, 10 days, 3 days respectively), the cumulative lead-time path length is 18 days. If the same edges are instead weighted by cost ($50, $120, $15), the cumulative cost is $185. The hop count (3) stays fixed regardless of which weighting is applied, but the "shortest path" under a lead-time objective can be a structurally different path than the "shortest path" under a cost objective if alternate routes exist — a distributor node might offer a cheaper but slower path, for instance.

### Connectivity

#### Reachability

A node $v$ is **reachable** from node $u$ if a directed path exists from $u$ to $v$. In supply chain terms: can material or information, given the current network topology, actually get from this origin to this destination, following only existing directed edges?

#### Connected Components

A **connected component** (in the undirected sense, or a **weakly connected component** in a directed graph, which ignores edge direction for the purpose of grouping) is a maximal subset of nodes where every node can reach every other node through some path.

A supply network with an isolated regional cluster — a set of suppliers and plants serving only a local market with no shipping lanes connecting to the rest of the company's network — forms a separate weakly connected component from the main network. Identifying disconnected or weakly connected components is a basic diagnostic for finding structurally isolated segments of a supply network, which may represent either intentional regional independence or an unintentional integration gap.

#### Strongly Connected Components

A **strongly connected component** is a stricter notion applicable to directed graphs: a maximal set of nodes where every node can reach every other node *following edge direction*. In a pure forward-flow supply chain (raw material → finished good → customer), strongly connected components are rare, since flow is generally one-directional; they become relevant when reverse logistics (returns) edges are included, since a returns edge can close a cycle back toward an upstream node. [Inference: whether a given real supply network exhibits nontrivial strongly connected components depends entirely on whether reverse/returns flows are included in the graph model and how they are directed — this is not a universal property of supply networks, only a structural possibility worth checking for.]

### Cycles

A **cycle** is a path that starts and ends at the same node. In forward material-flow graphs, cycles are generally structurally undesirable or absent — material should not loop back to an earlier stage in normal operation. Cycles are more commonly meaningful in:

- **Information-flow graphs**: order and forecast information legitimately flows in feedback loops (as covered under feedback loops and delays)
- **Returns/reverse-logistics graphs**: a product returned to a redistribution point, which then reships it, forms a legitimate cycle in the combined forward-and-reverse graph

Detecting unintended cycles in a *material* flow graph (e.g., a data or configuration error causing a facility to appear to ship to itself indirectly) is a useful data-validation application of basic graph algorithms.

### Subgraphs and Tiers

A **subgraph** is a subset of a graph's nodes and edges. Supply chain "tier" language maps naturally onto subgraph and path-distance concepts:

$$\text{Tier-}n\text{ supplier of } v = \{u : \text{shortest hop-count path from } u \text{ to } v = n\}$$

- Tier-1 suppliers: direct in-neighbors (hop distance 1) of the focal manufacturer
- Tier-2 suppliers: nodes at hop distance 2 (suppliers of the Tier-1 suppliers)
- Tier-$n$ generalizes accordingly

```mermaid
graph RL
    T3["Tier-3 Supplier"] --> T2["Tier-2 Supplier"]
    T2 --> T1["Tier-1 Supplier"]
    T1 --> F["Focal Manufacturer"]
```

This graph-distance definition of "tier" is precise where informal usage is often ambiguous — it makes clear, for instance, that a single company can simultaneously be a Tier-1 supplier via one path and a Tier-3 supplier via a different, longer path to the same focal node, if both paths exist in the network. In that case the node's tier classification depends on which path is under consideration, not a single fixed label.

### Example: Building a Minimal Supply Network Graph

Consider a small network: two raw material suppliers (S1, S2), one manufacturer (M), two distribution centers (D1, D2), and three retailers (R1, R2, R3), with the following directed, weighted (lead-time, in days) edges:

| Edge | Lead Time (days) |
| --- | --- |
| S1 → M | 7 |
| S2 → M | 5 |
| M → D1 | 2 |
| M → D2 | 3 |
| D1 → R1 | 1 |
| D1 → R2 | 1 |
| D2 → R3 | 1 |

- $\deg^{in}(M) = 2$, $\deg^{out}(M) = 2$
- Shortest lead-time path from S2 to R3: S2 → M → D2 → R3, cumulative 5+3+1 = 9 days
- All seven nodes lie in a single weakly connected component — no isolated clusters
- No cycles exist in this pure forward-flow graph

This minimal example illustrates how the formal definitions above compose into a computable representation, forming the basis for the centrality, criticality, and robustness metrics addressed later in this chapter.

**Conclusion**

Representing a supply chain as a directed, weighted graph makes network structure precise and computable: degree quantifies local connectivity, paths and path length quantify reachability and distance under a chosen cost dimension, and connected components reveal structural fragmentation. These basic constructs are the prerequisite vocabulary for the more advanced structural analyses — node centrality, network robustness, and cascading-failure modeling — that build directly on this graph representation.

### Related Topics

- Centrality Measures for Identifying Critical Supply Chain Nodes
- Network Robustness and Cascading Failure Analysis
- Shortest-Path Algorithms Applied to Multi-Criteria Routing
- Small-World and Scale-Free Properties in Supply Networks
- Graph-Based Risk Mapping and Tier Visibility