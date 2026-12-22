## Nodes, Links and Network Graphs


### Introduction and Scope

A **supply network** is a set of organizations, facilities, and flows that together move materials, information, and money from origin to consumption. Modeling it as a **graph** gives a precise, computable representation: **nodes** (also called vertices) represent entities or locations, and **links** (also called edges or arcs) represent the relationships or flows between them. This graph abstraction underpins network design, risk analysis, visibility platforms, and digital twins.

The graph model is useful in supply chain architecture because it:

- Separates *structure* (who connects to whom) from *behavior* (how much flows, how fast, at what cost).
- Supports quantitative analysis such as shortest paths, concentration, centrality, and connectivity under failure.
- Maps naturally onto **tiers**: Tier-1 suppliers deliver directly to the focal company (the OEM or brand owner), Tier-2 suppliers deliver to Tier-1, and Tier-n suppliers sit further upstream.
- Provides a basis for data architecture, since graph databases and master data models mirror the same node-and-link structure.

**Key Points**

- A graph is formally defined as $G = (V, E)$, where $V$ is the set of nodes and $E$ is the set of links.
- Real supply networks are typically **directed**, **weighted**, **multi-layered**, and **time-varying**, which makes a plain undirected graph an oversimplification.
- Node and link definitions are modeling choices. The same network can be drawn at the legal-entity, site, or product-part level, and each choice answers different questions.
- Metric interpretations depend on data quality and network context, so all numeric examples here are illustrative.

---

### Formal Graph Foundations

A graph is written:

$$G = (V, E), \qquad E \subseteq V \times V$$

with $n = |V|$ nodes and $m = |E|$ links.

| Concept | Definition | Supply Chain Meaning |
| --- | --- | --- |
| **Undirected graph** | Links have no direction | A partnership or contractual relationship without a flow direction |
| **Directed graph (digraph)** | Link $(u, v)$ goes from $u$ to $v$ | Material flows from supplier $u$ to customer $v$ |
| **Weighted graph** | Each link carries a weight $w_{uv}$ | Volume, spend, lead time, cost, or capacity |
| **Multigraph** | Multiple parallel links between the same pair | Several transport modes between the same two sites |
| **Self-loop** | A link from a node to itself | Internal transfer within a site or rework loop |
| **Bipartite graph** | Nodes split into two sets with links only across sets | Suppliers connected to parts they supply |
| **Multilayer graph** | Several link types over a shared node set | Physical, financial, and information flows on the same entities |
| **Temporal graph** | Nodes or links change over time | Seasonal lanes, supplier onboarding and exit |
| **Subgraph** | A subset of nodes and links | A single product family's supply path |
| **Path** | A sequence of linked nodes | A route from a Tier-3 mine to a retail store |
| **Cycle** | A path that returns to its start | Reverse logistics loops, returnable packaging |
| **DAG** | Directed acyclic graph | A pure bill-of-materials structure with no loops |

#### Representations

A graph can be stored in several forms, with different trade-offs.

**Adjacency matrix.** An $n \times n$ matrix $A$ where $A_{ij} = 1$ if a link from $i$ to $j$ exists (or $A_{ij} = w_{ij}$ for weighted graphs), otherwise 0.

$$A_{ij} = \begin{cases} w_{ij} & \text{if } (i, j) \in E \\ 0 & \text{otherwise} \end{cases}$$

**Adjacency list.** For each node, a list of its neighbors (and weights). This is efficient for sparse graphs, which most supply networks are.

**Edge list.** A flat table of `(source, target, attributes)` records, which maps directly onto relational tables, CSV files, and event streams.

| Representation | Memory | Neighbor Lookup | Best For |
| --- | --- | --- | --- |
| Adjacency matrix | $O(n^2)$ | $O(1)$ edge test | Dense networks, linear-algebra analysis |
| Adjacency list | $O(n + m)$ | Proportional to node degree | Sparse networks, traversal |
| Edge list | $O(m)$ | Requires scan or index | Data exchange, ingestion pipelines |

---

### Nodes in Supply Networks

A **node** is any entity or location that holds, transforms, transfers, or decides on flow. Node granularity is a design decision.

#### Node Categories

| Node Type | Function | Example Attributes |
| --- | --- | --- |
| **Raw material source** | Extraction or primary production | Location, output capacity, certification status |
| **Supplier (Tier-n)** | Manufactures components or subassemblies | Tier level, capacity, lead time, quality rating |
| **Manufacturing plant** | Converts inputs to products | Capacity, utilization, setup time, bill of materials |
| **Distribution center / warehouse** | Stores and consolidates inventory | Storage capacity, throughput rate, service area |
| **Cross-dock** | Transfers goods with minimal storage | Dock doors, dwell time |
| **Port, airport, rail terminal** | Mode-change and border-crossing points | Throughput, congestion, customs processing time |
| **Retail or customer node** | Final demand point | Demand profile, service-level requirement |
| **Service provider** | Third-party logistics, contract manufacturer | Scope of service, contract terms |
| **Information node** | System or platform that holds supply chain data | ERP, transportation management, control tower |
| **Financial node** | Bank, insurer, or payment intermediary | Credit terms, insurance coverage |

#### Node Roles in the Flow

| Role | Definition | Example |
| --- | --- | --- |
| **Source** | Originates flow, no incoming material links | Mine, farm |
| **Sink** | Absorbs flow, no outgoing material links | End customer |
| **Transshipment node** | Receives and forwards flow | Warehouse, hub |
| **Transformation node** | Changes the form of flow | Factory |

#### Node Attributes

Every node benefits from a consistent attribute schema, since analysis depends on attribute completeness.

- **Identity:** unique identifier, legal entity, site code.
- **Location:** coordinates, region, country, jurisdiction.
- **Tier:** distance from the focal company along the supply path.
- **Capacity:** maximum throughput per period.
- **Cost:** fixed and variable operating cost.
- **Time:** processing time, queue time, setup time.
- **Risk:** exposure to hazards, financial health, geopolitical factors.
- **Compliance:** certifications and audit status.

#### Node Granularity Levels

| Level | Node Represents | Useful For | Limitation |
| --- | --- | --- | --- |
| Legal entity | Company | Contracts, ownership, financial exposure | Hides multi-site structure |
| Site / facility | A physical location | Geographic risk, logistics, capacity | Larger data volume |
| Process / line | A production line or process step | Bottleneck analysis | Requires detailed operational data |
| Part / SKU | A specific item | Bill-of-materials traceability | Very large graphs |

[Inference] The most informative models often combine levels, for example site-level nodes for geographic risk analysis linked to part-level nodes for traceability.

---

### Links in Supply Networks

A **link** represents a relationship or flow between two nodes. A single pair of nodes can be connected by several link types at once.

#### Link Categories

| Link Type | What It Carries | Direction | Example Weights |
| --- | --- | --- | --- |
| **Material flow** | Goods, parts, finished products | Upstream to downstream | Volume, lead time, unit cost |
| **Information flow** | Orders, forecasts, inventory signals, shipment status | Both directions | Message frequency, latency |
| **Financial flow** | Payments, credit, invoices | Downstream to upstream (payments) | Payment amount, payment terms |
| **Contractual / ownership** | Legal agreements, equity relationships | Often undirected | Contract duration, exclusivity |
| **Reverse flow** | Returns, recycling, remanufacturing | Downstream to upstream | Return rate, recovery yield |
| **Dependency (logical)** | Component A requires component B | Directed | Quantity per unit (bill of materials) |

#### Link Attributes

- **Capacity** $c_{uv}$: maximum flow per period.
- **Cost** $\kappa_{uv}$: transportation or transaction cost per unit.
- **Lead time** $\tau_{uv}$: elapsed time to traverse the link, including transit and handling.
- **Reliability** $r_{uv}$: probability that the link functions in a given period.
- **Mode:** road, rail, sea, air, pipeline, digital channel.
- **Share:** fraction of the downstream node's input sourced through this link.
- **Status and dates:** active, suspended, or planned; effective periods.

#### Link Strength

The importance of a link is often captured by a normalized weight. For a downstream node $v$ with incoming links from set $\mathcal{N}^{-}(v)$, the **sourcing share** of supplier $u$ is:

$$s_{uv} = \frac{f_{uv}}{\sum_{k \in \mathcal{N}^{-}(v)} f_{kv}}$$

where $f_{uv}$ is the flow (volume or spend) from $u$ to $v$. These shares feed concentration measures and dependency analysis.

---

### Network Graphs for Tiered Structures

In a tiered supply network, nodes are assigned to **tier levels** by their shortest path distance to the focal company along material links. For node $u$ and focal node $f$:

$$\text{tier}(u) = d(u, f)$$

where $d$ is the number of links on the shortest directed path from $u$ to $f$. A direct supplier has $\text{tier} = 1$.

Real networks differ from tidy pyramids:

- **Skip-tier links:** a Tier-3 supplier may sell directly to the focal company.
- **Cross-tier and lateral links:** suppliers at the same tier may trade with each other.
- **Multi-tier membership:** a firm can be Tier-1 for one product and Tier-2 for another, so tier is product-specific.
- **Shared upstream nodes:** many Tier-1 suppliers may depend on the same Tier-3 source, which creates hidden concentration.

```mermaid
flowchart LR
    M1["Tier-3: Raw material A"] --> S1["Tier-2: Foundry"]
    M1 --> S2["Tier-2: PCB maker"]
    M2["Tier-3: Raw material B"] --> S2
    S1 --> T1["Tier-1: Module assembler X"]
    S2 --> T1
    S2 --> T2["Tier-1: Module assembler Y"]
    M2 -->|"skip-tier link"| T2
    T1 --> OEM["Focal company: OEM"]
    T2 --> OEM
    OEM --> DC["Distribution center"]
    DC --> C1["Customer region 1"]
    DC --> C2["Customer region 2"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 460" width="800" height="460" role="img" aria-label="Supply Network Graph with Tiers (svg_diagram)">
<title>Supply Network Graph with Tiers (svg_diagram)</title>
<rect x="0" y="0" width="800" height="460" fill="#ffffff" />
<text x="400" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Supply Network Graph with Tiers (svg_diagram)</text>
<text x="70" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#374151">Tier-3</text>
<text x="230" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#374151">Tier-2</text>
<text x="400" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#374151">Tier-1</text>
<text x="570" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#374151">Focal company</text>
<text x="730" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#374151">Customers</text>
<line x1="150" y1="130" x2="195" y2="130" stroke="#374151" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="100" y1="150" x2="198" y2="298" stroke="#374151" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="100" y1="318" x2="198" y2="318" stroke="#374151" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="265" y1="120" x2="360" y2="130" stroke="#374151" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="262" y1="300" x2="362" y2="160" stroke="#374151" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="262" y1="318" x2="362" y2="318" stroke="#374151" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="100" y1="338" x2="360" y2="360" stroke="#b91c1c" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arrowhead)" />
<line x1="440" y1="130" x2="520" y2="210" stroke="#374151" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="440" y1="318" x2="520" y2="250" stroke="#374151" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="440" y1="360" x2="525" y2="260" stroke="#b91c1c" stroke-width="0" />
<line x1="620" y1="220" x2="690" y2="160" stroke="#374151" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="620" y1="240" x2="690" y2="320" stroke="#374151" stroke-width="2" marker-end="url(#arrowhead)" />
<rect x="20" y="100" width="130" height="50" rx="8" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<text x="85" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Raw material A</text>
<rect x="20" y="300" width="130" height="50" rx="8" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<text x="85" y="330" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Raw material B</text>
<rect x="195" y="100" width="70" height="60" rx="8" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="230" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Foundry</text>
<rect x="195" y="290" width="70" height="60" rx="8" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="230" y="324" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">PCB maker</text>
<rect x="360" y="100" width="80" height="60" rx="8" fill="#dbeafe" stroke="#1e40af" stroke-width="2" />
<text x="400" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Assembler X</text>
<rect x="360" y="290" width="80" height="60" rx="8" fill="#dbeafe" stroke="#1e40af" stroke-width="2" />
<text x="400" y="324" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Assembler Y</text>
<circle cx="570" cy="230" r="48" fill="#e0e7ff" stroke="#3730a3" stroke-width="3" />
<text x="570" y="235" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">OEM</text>
<rect x="690" y="130" width="90" height="50" rx="8" fill="#fce7f3" stroke="#9d174d" stroke-width="2" />
<text x="735" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Region 1</text>
<rect x="690" y="300" width="90" height="50" rx="8" fill="#fce7f3" stroke="#9d174d" stroke-width="2" />
<text x="735" y="330" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Region 2</text>
<text x="400" y="400" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#b91c1c">Dashed red link: skip-tier flow (Tier-3 supplying Tier-1 directly)</text>
<text x="400" y="425" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#374151">Solid arrows: material flow direction, upstream to downstream</text>
</svg>

---

### Structural Metrics

Graph metrics turn the topology into measurable properties. The formulas below use $n = |V|$ and $m = |E|$.

#### Density

For a directed graph without self-loops, density is the fraction of possible links that exist:

$$D = \frac{m}{n(n-1)}$$

Supply networks are typically sparse, so $D$ is small. Dense sub-regions often indicate tightly coupled clusters, such as an industrial park.

#### Degree

The **degree** of a node counts its links. In a directed graph:

- **In-degree** $k_i^{in}$: number of incoming links (number of suppliers).
- **Out-degree** $k_i^{out}$: number of outgoing links (number of customers).

$$k_i = k_i^{in} + k_i^{out}$$

The **average degree** is $\langle k \rangle = \frac{1}{n}\sum_i k_i$, which for a directed graph equals $\frac{m}{n}$ for in-degree or out-degree separately.

A node with high out-degree is a **hub** supplying many customers. A node with high in-degree is a **complex assembly point** depending on many suppliers.

#### Degree Distribution

The **degree distribution** $P(k)$ gives the fraction of nodes with degree $k$. Many empirical networks show a **heavy-tailed** (often described as scale-free) distribution, where a few hubs have very high degree:

$$P(k) \sim k^{-\gamma}$$

[Inference] Some studies of supply networks report heavy-tailed degree patterns, but the fit to a strict power law varies by dataset and industry, so this should be tested for each network rather than assumed.

#### Paths and Distance

The **shortest path length** $d(u, v)$ is the minimum number of links (or minimum total weight) from $u$ to $v$. For weighted links with lead times, the shortest weighted path gives the fastest route:

$$d_w(u, v) = \min_{P: u \to v} \sum_{(i,j) \in P} \tau_{ij}$$

The **average path length** is:

$$L = \frac{1}{n(n-1)} \sum_{u \neq v} d(u, v)$$

and the **diameter** is the largest shortest path length in the graph, $\max_{u,v} d(u, v)$. A large diameter means disturbances and signals take longer to propagate.

#### Clustering Coefficient

The local clustering coefficient measures how interconnected a node's neighbors are. For an undirected view, with $e_i$ the number of links among the $k_i$ neighbors of node $i$:

$$C_i = \frac{2 e_i}{k_i(k_i - 1)}$$

High clustering indicates local groupings, such as supplier clusters in a region.

#### Centrality Measures

Centrality quantifies a node's importance. Different definitions capture different kinds of importance.

| Measure | Formula | Supply Chain Interpretation |
| --- | --- | --- |
| **Degree centrality** | $C_D(i) = \frac{k_i}{n-1}$ | Number of direct relationships |
| **Betweenness centrality** | $C_B(i) = \sum_{s \neq i \neq t} \frac{\sigma_{st}(i)}{\sigma_{st}}$ | Share of shortest paths passing through the node; identifies chokepoints such as ports and hubs |
| **Closeness centrality** | $C_C(i) = \frac{n-1}{\sum_{j \neq i} d(i, j)}$ | How quickly the node can reach all others |
| **Eigenvector centrality** | $\lambda x_i = \sum_j A_{ij} x_j$ | Importance derived from being connected to other important nodes |
| **PageRank** | $PR(i) = \frac{1-\alpha}{n} + \alpha \sum_{j \to i} \frac{PR(j)}{k_j^{out}}$ | Importance in a directed flow, with damping factor $\alpha$ (commonly 0.85) |

In the betweenness formula, $\sigma_{st}$ is the total number of shortest paths from $s$ to $t$, and $\sigma_{st}(i)$ is the number of those that pass through $i$.

#### Concentration

For a node with $p$ suppliers and sourcing shares $s_j$, the **Herfindahl–Hirschman Index** measures source concentration:

$$HHI = \sum_{j=1}^{p} s_j^2$$

An $HHI$ near 1 signals dependence on a single source. For shares 0.70, 0.20, and 0.10, $HHI = 0.49 + 0.04 + 0.01 = 0.54$.

#### Connectivity and Robustness

- **Connected component:** a maximal set of nodes where every pair is joined by some path (ignoring direction for a weak component).
- **Articulation point (cut vertex):** a node whose removal disconnects the graph.
- **Bridge:** a link whose removal disconnects the graph.
- **Node connectivity:** the minimum number of nodes whose removal disconnects the graph.

Articulation points and bridges identify **single points of failure**.

#### Structural Dimensions of Supply Networks

These graph measures map onto the three classic structural dimensions used to describe supply networks.

| Dimension | Meaning | Graph Interpretation |
| --- | --- | --- |
| **Horizontal structure** | Number of tiers across the network | Longest or typical path length from sources to the focal company |
| **Vertical structure** | Number of suppliers or customers within each tier | Layer width, in-degree and out-degree of nodes |
| **Horizontal position of the focal company** | Where the focal firm sits between raw material and end customer | Position of the focal node along the source-to-sink path |

---

### Worked Example: Metrics on a Small Network

#### Network Definition

Consider ten nodes: two Tier-3 sources (R1, R2), two Tier-2 suppliers (S1, S2), two Tier-1 suppliers (T1, T2), the OEM (O), a distribution center (D), and two customers (C1, C2).

Directed material links (with illustrative monthly volume in thousand units):

| From | To | Volume |
| --- | --- | --- |
| R1 | S1 | 40 |
| R1 | S2 | 30 |
| R2 | S2 | 30 |
| R2 | T2 | 10 |
| S1 | T1 | 40 |
| S2 | T1 | 20 |
| S2 | T2 | 40 |
| T1 | O | 60 |
| T2 | O | 50 |
| O | D | 110 |
| D | C1 | 70 |
| D | C2 | 40 |

Here $n = 10$ and $m = 12$.

#### Density

$$D = \frac{12}{10 \times 9} = \frac{12}{90} \approx 0.133$$

#### Degree

| Node | In-degree | Out-degree |
| --- | --- | --- |
| R1 | 0 | 2 |
| R2 | 0 | 2 |
| S1 | 1 | 1 |
| S2 | 2 | 2 |
| T1 | 2 | 1 |
| T2 | 2 | 1 |
| O | 2 | 1 |
| D | 1 | 2 |
| C1 | 1 | 0 |
| C2 | 1 | 0 |

The sum of in-degrees is 12, equal to $m$, as expected. Average in-degree is $12/10 = 1.2$.

#### Tier Assignment

Using shortest directed path distance to the OEM:

| Node | $\text{tier}$ |
| --- | --- |
| T1, T2 | 1 |
| S1, S2 | 2 |
| R1 | 3 |
| R2 | 2 (via the skip-tier link R2 → T2) |

R2 is Tier-2 despite being a raw material source, because of its direct link to T2.

#### Concentration at T1

T1 receives 40 from S1 and 20 from S2, so shares are $40/60 = 0.667$ and $20/60 = 0.333$:

$$HHI_{T1} = 0.667^2 + 0.333^2 \approx 0.444 + 0.111 = 0.556$$

#### Concentration at T2

T2 receives 40 from S2 and 10 from R2, so shares are 0.80 and 0.20:

$$HHI_{T2} = 0.64 + 0.04 = 0.68$$

#### Structural Observations

| Finding | Evidence | Implication |
| --- | --- | --- |
| S2 is a hub | In-degree 2, out-degree 2, feeds both Tier-1 suppliers | **Risk:** failure of S2 affects both T1 and T2 |
| O is an articulation point for downstream flow | All Tier-1 flow converges on O, and D depends only on O | Expected for a focal company, but marks total dependence on the OEM node |
| D is a single point of failure to customers | Both customers are reached only via D | A second distribution path would reduce exposure |
| Shared upstream dependency | R1 and R2 each feed S2 | Hidden concentration beyond Tier-1 |

**Output**

```text
Summary of the example network
------------------------------
Nodes: 10   Links: 12   Density: 0.133
Average in-degree: 1.2
Highest betweenness candidates: S2, O, D
Concentration: HHI(T1) = 0.556, HHI(T2) = 0.680
Single points of failure: O (focal), D (distribution), S2 (partial)
```

The "highest betweenness candidates" entry is a qualitative reading from the path structure. A full computation requires the algorithms shown in the next section.

---

### Implementation

#### Python with NetworkX

NetworkX is a widely used open-source Python library for graph analysis. Function behavior may vary slightly between versions, so consult the documentation for the installed release.

```python
import networkx as nx

# Build a directed, weighted graph
G = nx.DiGraph()
edges = [
    ("R1", "S1", 40), ("R1", "S2", 30), ("R2", "S2", 30), ("R2", "T2", 10),
    ("S1", "T1", 40), ("S2", "T1", 20), ("S2", "T2", 40),
    ("T1", "O", 60), ("T2", "O", 50),
    ("O", "D", 110), ("D", "C1", 70), ("D", "C2", 40),
]
for u, v, w in edges:
    G.add_edge(u, v, volume=w)

# Node attributes
nx.set_node_attributes(G, {
    "R1": "source", "R2": "source", "S1": "supplier", "S2": "supplier",
    "T1": "supplier", "T2": "supplier", "O": "focal",
    "D": "warehouse", "C1": "customer", "C2": "customer",
}, name="role")

# Basic structure
print("Nodes:", G.number_of_nodes(), "Links:", G.number_of_edges())
print("Density:", round(nx.density(G), 3))

# Tier assignment: shortest path distance to the focal node
reverse = G.reverse()
dist = nx.single_source_shortest_path_length(reverse, "O")
tiers = {n: d for n, d in dist.items() if n not in ("O", "D", "C1", "C2")}
print("Tiers:", tiers)

# Centrality
betweenness = nx.betweenness_centrality(G, normalized=True)
pagerank = nx.pagerank(G, alpha=0.85, weight="volume")
print("Top betweenness:", sorted(betweenness.items(), key=lambda x: -x[1])[:3])

# Sourcing concentration (HHI) per node with incoming links
def hhi(graph, node):
    inflow = [d["volume"] for _, _, d in graph.in_edges(node, data=True)]
    total = sum(inflow)
    return sum((f / total) ** 2 for f in inflow) if total else None

for n in ("T1", "T2", "O"):
    print(n, "HHI =", round(hhi(G, n), 3))

# Single points of failure on the undirected view
UG = G.to_undirected()
print("Articulation points:", list(nx.articulation_points(UG)))
```

Tier values depend on how the reverse-path distance is computed. In this code, shortest distance to the focal node `O` defines the tier, consistent with the definition above.

#### Resilience Simulation

A common analysis removes each node in turn and measures the effect on the ability to reach customers.

```python
def customer_reachability(graph, sources, customers):
    """Fraction of customers still reachable from at least one source."""
    reachable = 0
    for c in customers:
        if any(nx.has_path(graph, s, c) for s in sources if s in graph):
            reachable += 1
    return reachable / len(customers)

sources = ["R1", "R2"]
customers = ["C1", "C2"]
baseline = customer_reachability(G, sources, customers)

for node in G.nodes:
    if node in sources or node in customers:
        continue
    H = G.copy()
    H.remove_node(node)
    score = customer_reachability(H, sources, customers)
    print(f"Remove {node}: reachability {baseline} -> {score}")
```

In this example, removing `O` or `D` drops reachability to 0, while removing a single Tier-2 or Tier-1 node does not, because alternative paths exist. Reachability is a binary connectivity measure and ignores capacity. A flow-based model (for example, maximum flow) gives a more realistic picture.

#### Maximum Flow

The **maximum flow** between a source and a sink is limited by link capacities. By the max-flow min-cut theorem, it equals the capacity of the minimum cut separating them:

$$\max |f| = \min_{(S, T)} \sum_{u \in S,\, v \in T} c_{uv}$$

This identifies the capacity bottleneck of the network.

#### Graph Database Representation (Cypher-style)

Graph databases store nodes and links natively and suit multi-tier traversal queries. The syntax below is Cypher, used by Neo4j and several other graph databases. Exact syntax varies by product and version.

```cypher
// Create nodes and links
CREATE (r1:Source {id:"R1", country:"AU"})
CREATE (s2:Supplier {id:"S2", tier:2, country:"TW"})
CREATE (t1:Supplier {id:"T1", tier:1, country:"MY"})
CREATE (o:Focal {id:"O"})
CREATE (r1)-[:SUPPLIES {volume:30, leadTimeDays:21}]->(s2)
CREATE (s2)-[:SUPPLIES {volume:20, leadTimeDays:14}]->(t1)
CREATE (t1)-[:SUPPLIES {volume:60, leadTimeDays:7}]->(o);

// Find every upstream supplier of the focal company up to 4 tiers away
MATCH path = (up)-[:SUPPLIES*1..4]->(:Focal {id:"O"})
RETURN DISTINCT up.id AS supplier, length(path) AS tier;

// Identify upstream nodes shared by more than one Tier-1 supplier
MATCH (shared)-[:SUPPLIES*1..3]->(t:Supplier {tier:1})
WITH shared, count(DISTINCT t) AS dependents
WHERE dependents > 1
RETURN shared.id, dependents
ORDER BY dependents DESC;
```

#### Data Model Considerations

| Concern | Guidance |
| --- | --- |
| **Entity resolution** | The same company may appear under several names or identifiers across systems. Resolve duplicates before analysis, or metrics such as concentration will be wrong. |
| **Identifiers** | Use stable keys, such as a legal-entity identifier plus a site code, rather than names. |
| **Temporal validity** | Store effective-from and effective-to dates on links so historical and planned states can be reconstructed. |
| **Provenance** | Record the source of each node and link (supplier declaration, ERP record, third-party data) and its confidence level. |
| **Completeness** | Sub-tier data is frequently missing or self-reported, so metrics computed on incomplete graphs understate hidden dependencies. |
| **Versioning** | Snapshot the graph periodically so changes in structure can be compared. |

---

### Network Archetypes and Topological Patterns

| Pattern | Structure | Characteristics | Typical Trade-off |
| --- | --- | --- | --- |
| **Linear chain** | Sequence of single nodes | Simple, low coordination cost | Any failure halts the flow |
| **Convergent (assembly)** | Many sources feed one node (V-shape) | Common in assembly of many components | High in-degree at the assembler, exposure to any missing part |
| **Divergent (distribution)** | One source feeds many nodes (A-shape) | Common in distribution and commodity processing | A single hub failure affects many customers |
| **Hub and spoke** | Central hub connects peripheral nodes | Consolidation economies, simple routing | Hub is a chokepoint |
| **Point to point** | Direct links between many pairs | Fast delivery, less consolidation | Many links, higher transport cost |
| **Mesh / networked** | Many alternative paths | High redundancy and flexibility | Higher coordination and complexity |
| **Hierarchical (tiered)** | Layers of nodes with mostly adjacent-tier links | Clear structure and governance | Limited visibility below Tier-1 |

```mermaid
flowchart TD
    subgraph Chain["Linear chain"]
        a1["A"] --> a2["B"] --> a3["C"]
    end
    subgraph Hub["Hub and spoke"]
        h["Hub"] --- h1["Node 1"]
        h --- h2["Node 2"]
        h --- h3["Node 3"]
    end
    subgraph Mesh["Mesh"]
        m1["M1"] --- m2["M2"]
        m2 --- m3["M3"]
        m3 --- m1
        m1 --- m4["M4"]
        m3 --- m4
    end
```

---

### Multilayer and Dynamic Graphs

#### Multilayer Representation

A single set of entities can participate in several layers of links at once. A multilayer network is written as $M = (V, \{E_\ell\})$, where each layer $\ell$ has its own link set $E_\ell$ over the shared nodes $V$.

| Layer | Links Represent | Analytical Use |
| --- | --- | --- |
| Material | Physical goods flow | Capacity, lead time, disruption propagation |
| Information | Data exchange and visibility | Bullwhip effect, signal latency |
| Financial | Payments and credit | Liquidity risk, supplier financial contagion |
| Contractual | Agreements, ownership | Legal exposure, concentration by parent company |

A node that looks diversified in the material layer may be concentrated in the contractual layer, for example when two suppliers share a parent company. Analyzing layers separately and jointly exposes such hidden dependencies.

#### Temporal Dynamics

Supply networks evolve through supplier onboarding and exit, seasonal lane changes, capacity expansions, and disruptions. A **temporal graph** attaches time intervals to nodes and links, so a snapshot $G_t = (V_t, E_t)$ exists for each period $t$. Typical analyses include:

- **Churn rate:** the fraction of links added or removed per period.
- **Network evolution:** whether concentration is rising or falling over time.
- **Time-expanded graph:** copies each node for each time step, with links representing both transport and storage (waiting) over time. This allows flow optimization that respects lead times and inventory carrying.

#### Propagation of Disruption

Disturbance spreading through links can be modeled with a simple cascade rule. Node $i$ fails if the fraction of its inflow lost exceeds a tolerance threshold $\theta_i$:

$$\text{fail}(i) \iff \frac{\sum_{j \in F} f_{ji}}{\sum_{j} f_{ji}} > \theta_i$$

where $F$ is the set of already-failed suppliers. Nodes with buffers, alternate sources, or flexible capacity have higher $\theta_i$. [Inference] Threshold-style cascade models are simplifications. Real propagation also depends on inventory buffers, substitution speed, and managerial response.

---

### Practical Applications

| Application | Graph Technique | Outcome |
| --- | --- | --- |
| **Network design** | Facility-location and flow optimization on a candidate graph | Placement of plants and warehouses |
| **Risk identification** | Articulation points, centrality, shared-upstream detection | Ranked list of critical nodes and links |
| **Multi-tier visibility** | Graph traversal beyond Tier-1 | Mapping of sub-tier dependencies |
| **Traceability and recall** | Upstream and downstream traversal from a defective lot | Fast identification of affected sources and customers |
| **Compliance due diligence** | Path queries to high-risk regions or sources | Evidence for regulatory reporting |
| **Scenario simulation** | Node and link removal, capacity reduction | Estimated time-to-recover and impact |
| **Supplier consolidation** | Concentration and overlap analysis | Evidence for dual-sourcing decisions |
| **Digital twin** | Graph as the structural backbone with live data on nodes and links | Monitoring and what-if analysis |

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating the network as undirected | Wrong flow, dependency, and tier conclusions | Preserve direction for material and financial links |
| Mixing node granularity | Metrics are not comparable | Fix the level of abstraction for each analysis |
| Ignoring link weights | Equal importance is assumed for a minor and a dominant supplier | Use volume, spend, or criticality weights |
| Incomplete sub-tier data | Hidden concentration remains invisible | Track data completeness and confidence, and treat metrics as lower bounds |
| Duplicate entities | Inflated node counts, understated concentration | Entity resolution and master data governance |
| Reading centrality as criticality | A central node may be easily substitutable | Combine centrality with substitutability, capacity, and recovery time |
| Static snapshots only | Missed trends and seasonal patterns | Maintain versioned or temporal graphs |
| Ignoring non-material layers | Missed financial and contractual dependencies | Model multiple layers where relevant |

**Conclusion**

Nodes, links, and network graphs provide the formal vocabulary for describing supply network topology. Nodes capture facilities, organizations, and decision points, and links capture material, information, financial, and contractual relationships. By representing the network as a directed, weighted, and potentially multilayer graph, architects can compute structural metrics such as density, degree, path length, centrality, concentration, and connectivity, and use them to locate hubs, chokepoints, hidden dependencies, and single points of failure. These measures describe structure rather than outcomes, so they are most valuable when combined with capacity, lead time, and recovery data, and when built on well-governed, complete, and versioned network data.

**Next Steps**

- Build a node and link schema for a real product family, including identity, location, tier, capacity, and provenance attributes.
- Construct a graph for one product from the bill of materials and supplier records, and compute tier assignments, degree, and $HHI$ per node.
- Run a node-removal and maximum-flow analysis to identify single points of failure and capacity bottlenecks.
- Extend the model with a financial and contractual layer to detect hidden concentration through shared ownership.
- Load the graph into a graph database and write traversal queries for traceability and shared-upstream detection.

**Related Topics**

- Horizontal, vertical, and focal-company positioning in supply network structure
- Tiered supplier visibility and sub-tier mapping
- Network centrality and supplier criticality scoring
- Network resilience, robustness, and cascade modeling
- Graph databases and knowledge graphs for supply chain data
- Bill of materials as a dependency graph
- Supply network design and facility-location optimization
- Digital twins of supply networks
- Entity resolution and master data management for supplier data
- Bullwhip effect and information flow analysis