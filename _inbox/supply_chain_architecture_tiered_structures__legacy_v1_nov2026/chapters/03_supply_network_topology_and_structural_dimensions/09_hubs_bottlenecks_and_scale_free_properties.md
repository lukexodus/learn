## Hubs, Bottlenecks and Scale Free Properties


### Foundations: Supply Networks as Graphs

A **supply network** can be modeled as a directed graph $G = (V, E)$. Each node $v \in V$ is a firm, facility, or site, and each directed edge $(u, v) \in E$ means that $u$ supplies $v$ (material, component, or service flow). Edges can carry weights $w_{uv}$ such as spend, volume, or lead time.

Three structural ideas are central:

- **Hub:** a node with unusually many connections relative to the typical node.
- **Bottleneck:** a node, edge, or tier through which a disproportionate share of flow or paths must pass, or whose capacity limits the throughput of the whole network.
- **Scale-free property:** a degree distribution with a heavy (power-law) tail, so a few hubs coexist with a very large number of low-degree nodes.

A hub is defined by **connectivity**. A bottleneck is defined by **dependence** (path or capacity concentration). The two concepts overlap but are not the same: a hub can be harmless if its neighbors have alternative routes, and a low-degree node can be a severe bottleneck if it is the only link between two parts of the network.

**Key Points**

- Hubs are a topological notion (degree); bottlenecks are a flow, path, or capacity notion.
- Scale-free structure implies robustness to random failure but fragility to targeted failure of hubs, as a general result in network science.
- Empirical supply networks are only approximately scale-free. Fitting a power law requires statistical testing, and many real networks are better described by log-normal or truncated power-law forms.
- Direction matters. Supply networks should be analyzed with in-degree (number of suppliers) and out-degree (number of customers) separately.

### Degree Measures and Hub Identification

For a directed network:

$$k_i^{in} = \sum_j A_{ji} \qquad k_i^{out} = \sum_j A_{ij}$$

where $A_{ij} = 1$ if node $i$ supplies node $j$. Here $k_i^{in}$ is the number of suppliers of $i$, and $k_i^{out}$ is the number of customers of $i$.

For weighted networks, **strength** replaces degree:

$$s_i^{out} = \sum_j w_{ij} \qquad s_i^{in} = \sum_j w_{ji}$$

**Hub types in supply networks**

| Hub type | Dominant measure | Typical example | Structural meaning |
| --- | --- | --- | --- |
| Supply hub (out-hub) | High $k^{out}$ | Commodity materials producer, distributor, foundry | Serves many customers |
| Assembly hub (in-hub) | High $k^{in}$ | Final assembler, OEM, systems integrator | Aggregates many suppliers |
| Intermediary hub | High $k^{in}$ and $k^{out}$ | Distributor, logistics node, cross-dock, port | Connects many suppliers to many customers |
| Logistics hub | High edge-flow concentration | Port, airport, rail terminal | Physical transit concentration |

**Hub identification thresholds.** A common heuristic labels a node as a hub when its degree exceeds the mean plus a multiple of the standard deviation, or when it lies in the top percentile of the degree distribution:

$$k_i > \langle k \rangle + c\,\sigma_k$$

[Inference] The choice of $c$ (often 2 or 3) and of percentile cutoffs is a convention, not a standard.

### Scale-Free Degree Distributions

A network is called **scale-free** when its degree distribution follows a power law in the tail:

$$P(k) \sim k^{-\gamma} \qquad k \ge k_{min}$$

The exponent $\gamma$ controls how heavy the tail is. On a log-log plot, $P(k)$ against $k$ appears approximately linear with slope $-\gamma$.

**Moments and the exponent.** For a continuous power law with $\gamma > 1$:

$$\langle k \rangle = \frac{\gamma - 1}{\gamma - 2}\,k_{min} \quad (\gamma > 2) \qquad \langle k^2 \rangle \text{ diverges for } \gamma \le 3 \text{ in the infinite-size limit}$$

Many real networks are reported with $2 < \gamma < 3$, a regime where the mean degree is finite but the variance grows with network size. The expected maximum degree scales as:

$$k_{max} \sim k_{min}\,N^{\frac{1}{\gamma - 1}}$$

**Maximum likelihood estimate of the exponent** (continuous approximation, Clauset-Shalizi-Newman style):

$$\hat\gamma = 1 + n\left[\sum_{i=1}^{n}\ln\frac{k_i}{k_{min}}\right]^{-1}$$

where the sum runs over the $n$ nodes with $k_i \ge k_{min}$. For discrete degrees, the continuous estimator is an approximation, and the discrete form with $k_{min} - \tfrac{1}{2}$ is often used instead.

**Generative mechanisms that produce hubs**

| Mechanism | Description | Supply-chain interpretation |
| --- | --- | --- |
| Preferential attachment (Barabasi-Albert) | New nodes link to existing nodes with probability proportional to degree | Buyers choose suppliers that already serve many customers, because of reputation, qualification, or scale |
| Fitness models | Node attractiveness differs by intrinsic quality | Technological capability or cost advantage |
| Economies of scale | Unit cost falls with volume | Large processors win more customers |
| Geographic clustering | Resources or ports are spatially concentrated | Mines, refineries, ports, industrial clusters |
| Standardization and qualification lock-in | Certified suppliers are reused | Aerospace and medical qualification, platform standards |

Preferential attachment gives the attachment probability:

$$\Pi(k_i) = \frac{k_i}{\sum_j k_j}$$

and generates a tail exponent of $\gamma = 3$ in the basic model. Variants with fitness, aging, or nonlinear attachment produce other exponents.

**Example**

A minimal growing-network simulation to produce hubs, estimate the exponent, and identify the top hubs:

```python
import random
from collections import Counter
import math


def preferential_attachment(n_nodes, m=2, seed=7):
    """Barabasi-Albert style growth. Each new node attaches to m
    existing nodes with probability proportional to degree."""
    random.seed(seed)
    edges = [(0, 1), (1, 2), (2, 0)]
    # 'targets' list holds each node once per incident edge endpoint,
    # so uniform sampling from it is degree-proportional sampling.
    targets = [0, 1, 1, 2, 2, 0]
    for new in range(3, n_nodes):
        chosen = set()
        while len(chosen) < m:
            chosen.add(random.choice(targets))
        for t in chosen:
            edges.append((new, t))
            targets.extend([new, t])
    return edges


def degrees(edges):
    c = Counter()
    for u, v in edges:
        c[u] += 1
        c[v] += 1
    return c


def mle_gamma(deg_values, k_min):
    tail = [k for k in deg_values if k >= k_min]
    n = len(tail)
    s = sum(math.log(k / (k_min - 0.5)) for k in tail)  # discrete approx.
    return 1 + n / s


edges = preferential_attachment(5000, m=2)
deg = degrees(edges)
vals = list(deg.values())

print("nodes:", len(deg), "edges:", len(edges))
print("mean degree:", round(sum(vals) / len(vals), 2))
print("max degree:", max(vals))
print("estimated gamma (k_min=5):", round(mle_gamma(vals, 5), 2))
print("top 5 hubs:", deg.most_common(5))
```

**Output**

```text
nodes: 5000 edges: 9997
mean degree: 4.0
max degree: ~150-250 (varies by seed)
estimated gamma (k_min=5): ~2.8-3.1
top 5 hubs: [(node_id, degree), ...]
```

Exact values depend on the random seed and implementation. The estimated exponent is expected to be near 3 for the basic model, and finite-size effects and the choice of $k_{min}$ will shift the estimate. [Inference] The mean-degree figure follows from $2m$ for this construction; other quantities are stochastic.

### Hub Concentration Measures

To quantify how unequal connectivity or flow is, several measures are used.

**Gini coefficient of degree** (or strength), for sorted values $x_1 \le x_2 \le \dots \le x_N$:

$$G = \frac{2\sum_{i=1}^{N} i\,x_i}{N\sum_{i=1}^{N}x_i} - \frac{N+1}{N}$$

**Top-$q$ share:**

$$T_q = \frac{\sum_{i \in \text{top } q\%} k_i}{\sum_{i} k_i}$$

**Herfindahl-Hirschman Index** for flow share $s_i$:

$$HHI = \sum_i s_i^2$$

**Hub dominance** (Freeman-style centralization) compares the highest-degree node with the others:

$$C_D = \frac{\sum_i \left(k_{max} - k_i\right)}{(N-1)(N-2)}$$

for an undirected simple graph, where the denominator is the value attained by a star graph.

### Bottleneck Concepts

A bottleneck can be structural (topological) or capacity-based (flow). Classifying them avoids conflating different phenomena.

| Bottleneck type | Definition | Detection approach |
| --- | --- | --- |
| Articulation point (cut vertex) | A node whose removal disconnects the graph | Biconnected component analysis |
| Bridge (cut edge) | An edge whose removal disconnects the graph | Bridge-finding algorithms |
| Betweenness bottleneck | A node on a large share of shortest paths | Betweenness centrality |
| Min-cut bottleneck | The smallest set of nodes or edges whose removal separates sources from the focal firm | Max-flow min-cut |
| Capacity bottleneck | The stage with the lowest effective throughput | Theory of Constraints, capacity analysis |
| Tier bottleneck (waist) | A tier with few firms between wide tiers | Width profile (hourglass shape) |
| Single-source dependency | A part or material with exactly one qualified supplier | BOM sourcing analysis |
| Logistics chokepoint | A port, strait, or transit hub shared by many routes | Route-overlap analysis |

#### Betweenness Centrality

**Betweenness centrality** measures how often a node lies on shortest paths between other node pairs:

$$C_B(v) = \sum_{s \ne v \ne t} \frac{\sigma_{st}(v)}{\sigma_{st}}$$

where $\sigma_{st}$ is the number of shortest paths from $s$ to $t$ and $\sigma_{st}(v)$ is the number of those passing through $v$. The normalized form divides by $(N-1)(N-2)$ for directed graphs.

For supply networks, a more relevant variant restricts pairs to **source-to-focal-firm** paths. Using the set $S$ of raw-material or upstream source nodes and the focal firm $f$:

$$C_B^{S \to f}(v) = \sum_{s \in S} \frac{\sigma_{sf}(v)}{\sigma_{sf}}$$

This is the fraction of source-to-focal-firm shortest paths that pass through $v$, which resembles the **path share** measure used for tier waists.

[Inference] Shortest-path betweenness assumes flow follows geodesics. Physical goods follow contracts, capacity, and cost, so flow-based or random-walk betweenness may reflect reality better for some networks.

#### Max-Flow Min-Cut

For a capacity-weighted network with source set $S$ (merged into a super-source) and focal sink $f$, the **maximum deliverable flow** equals the **minimum cut capacity**:

$$\max \text{flow}(S \to f) = \min_{C \subset V,\ S \subseteq C,\ f \notin C} \sum_{(u,v):\,u \in C,\ v \notin C} c_{uv}$$

The edges (or nodes, via node splitting) in the minimum cut are the **capacity bottlenecks** of the network. Increasing capacity elsewhere does not raise throughput.

**Node splitting** converts node capacities into edge capacities by replacing each node $v$ with $v_{in} \to v_{out}$ with capacity $c_v$.

#### Theory of Constraints Link

In a serial production-flow view, throughput is bounded by the slowest stage:

$$\Theta = \min_i \mu_i$$

where $\mu_i$ is the effective capacity of stage $i$. For a node with parallel suppliers, effective capacity is the sum over suppliers who can deliver the required specification, subject to qualification and contractual limits.

#### Articulation Points and Bridges

Articulation points can be found in linear time with a depth-first-search lowpoint algorithm (Tarjan-style). In a directed supply network, the more relevant notion is the **dominator**: a node $d$ dominates a node $v$ if every path from the sources to $v$ passes through $d$. Dominator analysis exposes true single points of failure for a given product.

**Example**

A script that builds a small supply network, finds degree hubs, betweenness bottlenecks, articulation points, and the max-flow min-cut. It uses the `networkx` library:

```python
import networkx as nx

# Supplier -> customer edges with capacities (units per week)
edges = [
    ("Mine1", "Refiner", 40), ("Mine2", "Refiner", 40), ("Mine3", "Refiner", 40),
    ("Refiner", "FabA", 60), ("Refiner", "FabB", 60),
    ("PkgCo", "FabA", 30),
    ("FabA", "Assembler", 50), ("FabB", "Assembler", 50),
    ("Assembler", "OEM", 90),
]

G = nx.DiGraph()
for u, v, c in edges:
    G.add_edge(u, v, capacity=c)

# 1. Degree hubs
print("out-degree:", dict(G.out_degree()))
print("in-degree :", dict(G.in_degree()))

# 2. Betweenness (shortest-path based)
bc = nx.betweenness_centrality(G, normalized=True)
top = sorted(bc.items(), key=lambda x: -x[1])[:3]
print("betweenness top3:", [(n, round(v, 3)) for n, v in top])

# 3. Articulation points (undirected view)
print("articulation points:", sorted(nx.articulation_points(G.to_undirected())))

# 4. Max-flow / min-cut from merged sources to the focal firm
H = G.copy()
H.add_node("SRC")
for s in ["Mine1", "Mine2", "Mine3", "PkgCo"]:
    H.add_edge("SRC", s, capacity=10**6)   # effectively unlimited source
flow_value, (S_side, T_side) = nx.minimum_cut(H, "SRC", "OEM")
cut_edges = [(u, v) for u in S_side for v in H[u] if v in T_side]
print("max flow to OEM:", flow_value)
print("min-cut edges:", cut_edges)
```

**Output**

```text
out-degree: {'Mine1': 1, 'Refiner': 2, 'Mine2': 1, 'Mine3': 1, 'FabA': 1, 'FabB': 1, 'PkgCo': 1, 'Assembler': 1, 'OEM': 0}
in-degree : {'Mine1': 0, 'Refiner': 3, 'Mine2': 0, 'Mine3': 0, 'FabA': 2, 'FabB': 1, 'PkgCo': 0, 'Assembler': 2, 'OEM': 1}
betweenness top3: [('Assembler', ...), ('Refiner', ...), ('FabA' or 'FabB', ...)]
articulation points: ['Assembler', 'FabA', 'Refiner']  (approximate; verify on run)
max flow to OEM: 90
min-cut edges: [('Assembler', 'OEM')]
```

Dictionary ordering, tie-breaking, and exact betweenness values may differ by `networkx` version. In this example the Assembler-to-OEM edge (capacity 90) is the min-cut because upstream capacity (Refiner 120 plus PkgCo 30, limited by FabA and FabB at 50 each) sums to 100 before the assembler edge. The 90-unit final link is therefore the binding constraint. Relaxing it would shift the bottleneck to the FabA and FabB stage at 100 combined.

### Robustness: Random Failure vs. Targeted Attack

A defining consequence of scale-free structure is an asymmetry in resilience.

- **Random failure:** most nodes have low degree, so a randomly removed node rarely affects the network's connectivity.
- **Targeted attack:** removing the highest-degree or highest-betweenness nodes fragments the network quickly.

**Percolation view.** For a network with degree distribution $P(k)$, the **Molloy-Reed criterion** states that a giant connected component exists when:

$$\kappa = \frac{\langle k^2 \rangle}{\langle k \rangle} > 2$$

When a fraction $f$ of nodes is removed at random, the critical fraction at which the giant component collapses is:

$$f_c = 1 - \frac{1}{\kappa - 1}$$

For scale-free networks with $\gamma \le 3$, $\kappa$ grows without bound as $N \to \infty$, so $f_c \to 1$ under random removal. Targeted removal of the highest-degree nodes drives $f_c$ far lower. These are asymptotic results for uncorrelated random networks. Real supply networks are finite, directed, correlated, and subject to capacity constraints, so observed thresholds differ.

**Supply-network cautions**

- Connectivity is not the same as function. A supply network can remain connected yet deliver too little capacity or be disconnected for a specific specification.
- Failures are not uniform in reality: hubs may be more robust (better-capitalized) or more exposed (geographic concentration).
- [Inference] Cascading failure dynamics (inventory depletion, load redistribution) usually worsen the outcome relative to pure connectivity percolation.

**Example**

A simulation comparing random and targeted removal on a preferential-attachment graph:

```python
import random
import networkx as nx

random.seed(1)
G0 = nx.barabasi_albert_graph(2000, 2, seed=1)


def giant_fraction(G):
    if G.number_of_nodes() == 0:
        return 0.0
    return len(max(nx.connected_components(G), key=len)) / G0.number_of_nodes()


def remove_and_measure(order, steps=10):
    G = G0.copy()
    n = G.number_of_nodes()
    out = []
    for i in range(1, steps + 1):
        to_remove = order[: int(n * i / (steps * 10))]  # remove up to 10%
        H = G.copy()
        H.remove_nodes_from(to_remove)
        out.append(round(giant_fraction(H), 3))
    return out


random_order = random.sample(list(G0.nodes()), G0.number_of_nodes())
degree_order = [n for n, _ in sorted(G0.degree(), key=lambda x: -x[1])]

print("random removal  :", remove_and_measure(random_order))
print("targeted removal:", remove_and_measure(degree_order))
```

**Output**

```text
random removal  : [0.99, 0.98, 0.97, ... ]   (declines slowly)
targeted removal: [0.93, 0.85, 0.75, ... ]   (declines faster)
```

The values are illustrative of the general pattern. Exact numbers vary with the seed and graph size.

### Empirical Supply Network Properties

Studies of production networks and firm-level supplier-customer datasets (for example, national firm-to-firm transaction datasets and commercial multi-tier supply-chain data) generally report:

- **Heavy-tailed degree distributions** for customer counts and supplier counts, often described as power-law-like in the tail. [Inference] Exact exponents differ by dataset, definition of a link, and fitting method.
- **Disassortative or mixed mixing patterns** in some datasets, in which high-degree suppliers connect to many low-degree customers.
- **Short average path length** and high clustering in some industrial clusters, consistent with small-world structure.
- **Hierarchical or core-periphery organization**, with a dense core of large firms and a sparse periphery.
- **Sector-specific hubs** such as commodity processors, distributors, and logistics operators.

**Caveats on scale-free claims**

- Many networks labeled scale-free do not pass rigorous goodness-of-fit tests against alternatives such as the log-normal or stretched exponential distributions.
- Datasets are samples. Incomplete coverage, mapping truncation, and entity-resolution errors distort degree distributions.
- A heavy tail in degree does not by itself prove preferential attachment as the generating mechanism.

**Statistical testing workflow for a power law**

```mermaid
flowchart TD
    A["Collect degree or strength data"] --> B["Choose k_min by minimizing KS distance"]
    B --> C["Estimate gamma by maximum likelihood"]
    C --> D["Goodness-of-fit test via bootstrap p-value"]
    D --> E{"p-value acceptable?"}
    E -->|"yes"| F["Compare against log-normal, exponential, truncated power law"]
    E -->|"no"| G["Reject pure power law, consider alternatives"]
    F --> H{"Likelihood ratio favors power law?"}
    H -->|"yes"| I["Report as power-law-like tail with caveats"]
    H -->|"no"| J["Report heavy-tailed but not scale-free"]
```

### Hubs vs. Bottlenecks: Distinguishing the Two

```mermaid
flowchart LR
    A["Node of interest"] --> B{"High degree?"}
    B -->|"yes"| C{"Sole route for flows or paths?"}
    B -->|"no"| D{"Sole route for flows or paths?"}
    C -->|"yes"| E["Hub AND bottleneck: highest priority"]
    C -->|"no"| F["Hub, not a bottleneck: efficient, redundant paths exist"]
    D -->|"yes"| G["Hidden bottleneck: low visibility, high risk"]
    D -->|"no"| H["Ordinary node"]
```

| Property | Hub | Bottleneck |
| --- | --- | --- |
| Defining metric | Degree, strength | Betweenness, path share, min-cut, dominator, capacity |
| Question answered | How many connections? | What fraction of flow or capacity depends on it? |
| Can exist without the other? | Yes | Yes |
| Typical detection | Degree rank, top-percentile | Max-flow, dominator analysis, articulation points |
| Risk character | Broad exposure (many dependents) | Systemic constraint (limits whole-network flow) |
| Often missed because | Easy to see once data exist | Low-degree nodes that carry critical paths are easy to overlook |

### Hub-and-Bottleneck Patterns in Supply Architectures

| Pattern | Description | Example context | Typical risk |
| --- | --- | --- | --- |
| Star (hub-and-spoke) | One central node connects many peripheral nodes | Distribution center serving stores, consolidator ports | Single-hub dependency |
| Hourglass waist | One narrow tier between wide tiers | Specialized process step (advanced refining, fabrication) | Systemic chokepoint |
| Core-periphery | Dense core of major firms, sparse periphery | Automotive Tier-1 ecosystems | Core contagion |
| Shared sub-tier supplier | Many Tier-1 firms rely on the same Tier-2 or Tier-3 firm | Specialty chemicals, rare materials, legacy components | Hidden concentration |
| Single-source part | A BOM item with one qualified supplier | Custom components, regulated parts | Qualification lock-in |
| Logistics chokepoint | Many routes share one port, canal, strait, or airport | Maritime trade lanes | Geographic exposure |

```mermaid
flowchart BT
    S1["Supplier S1"] --> T1["Tier-1 A"]
    S2["Supplier S2"] --> T1
    S3["Supplier S3"] --> T2["Tier-1 B"]
    S4["Supplier S4"] --> T2
    T1 --> H["Hidden shared Tier-2 node"]
    T2 --> H
    H --> F["Focal firm"]
```

The diagram shows a **hidden shared sub-tier dependency**: two apparently independent Tier-1 branches converge on one node, which is invisible if the analysis stops at the first tier.

### Computing Exposure Metrics

**Node criticality (dependency share).** For each node $v$ and the focal firm $f$:

$$D(v) = \frac{\text{demand-weighted flow to } f \text{ that depends on } v}{\text{total flow to } f}$$

A node with $D(v) = 1$ is a **total single point of failure** (it dominates every path).

**Time to Recover (TTR) and Time to Survive (TTS).** A bottleneck's practical risk depends on how long a disruption lasts versus how long the focal firm can continue operating without it:

$$\text{Exposure}(v) \propto \max\big(0,\ TTR_v - TTS_v\big)$$

where $TTR_v$ is the time to restore the node's function and $TTS_v$ is the time the firm can operate on inventory or alternate supply. [Inference] The proportionality constant (financial impact per unit of unsupported time) must be calibrated per firm.

**Composite risk score.** One practical approach combines normalized indicators:

$$R_v = \alpha\,\tilde{k}_v + \beta\,\tilde{C}_B(v) + \delta\,D(v) + \eta\,\tilde{E}_v$$

with $\tilde{\cdot}$ denoting normalization to $[0,1]$, $\tilde{E}_v$ the normalized exposure above, and weights $\alpha, \beta, \delta, \eta$ set by management judgment. [Inference] Weighting schemes are subjective and should be validated against historical disruptions.

### Practical Workflow

1. Build the multi-tier graph from ERP data, supplier declarations, trade and customs data, and commercial datasets. Include edge direction and weights.
2. Resolve entities and deduplicate subsidiaries, since duplicated nodes distort degree and betweenness.
3. Compute in- and out-degree, strength, and distribution statistics. Test heavy-tail claims statistically.
4. Compute betweenness (source-to-focal-firm variant), dominators, articulation points, and path shares.
5. Run max-flow and min-cut for each critical product or BOM branch.
6. Run failure simulations: random, targeted by degree, targeted by betweenness, and scenario-based (geographic or sector shocks).
7. Rank nodes by composite risk and validate against known single-source items.
8. Apply mitigations and re-measure on a regular cycle.

**Mitigation strategies by finding**

| Finding | Mitigation |
| --- | --- |
| Hub supplier with many dependents | Diversify customers across supplier alternatives, contractual capacity reservation, financial health monitoring |
| Articulation point or dominator | Qualify alternate source or route, design for substitutable inputs |
| Min-cut capacity bottleneck | Expand capacity at the cut, add parallel nodes, buffer inventory |
| Hourglass waist tier | Maintain secondary suppliers at the waist, recycling or alternate-process loops |
| Shared hidden sub-tier node | Extend mapping depth, require sub-tier disclosure, dual-source below the shared node |
| Logistics chokepoint | Alternate routes, multimodal options, regional buffers |
| Single-source part | Redesign, second-source qualification, last-time buys, escrowed IP or tooling |

**Common pitfalls**

- Treating degree as risk without examining path dependence.
- Fitting a power law by a straight line on a log-log plot instead of using maximum likelihood and goodness-of-fit testing.
- Analyzing only undirected structure and losing the upstream/downstream distinction.
- Ignoring capacity, so that a topologically redundant network looks safe while a capacity min-cut binds.
- Stopping the mapping too shallow, which hides shared lower-tier bottlenecks.
- Assuming a hub is a weakness; hubs can bring scale efficiencies and resilience if well-managed.

**Conclusion**

Hubs, bottlenecks, and scale-free structure describe different facets of supply-network topology. Scale-free degree distributions explain why a few highly connected firms coexist with a large peripheral base and why such networks are robust to random disruption but vulnerable to targeted disruption. Bottlenecks identify where flow or capacity concentrates, whether or not the node is a hub. Practical analysis combines degree statistics, betweenness and dominator analysis, max-flow min-cut, and failure simulation, then converts the findings into redundancy, buffering, and visibility actions.

**Related Topics**

- Bow-tie network architecture and core-periphery structure
- Small-world properties and clustering in production networks
- Assortativity and degree correlations
- Centrality measures (eigenvector, PageRank, closeness) for supply networks
- Cascading failure and ripple-effect propagation models
- Network resilience metrics and recovery-time modeling
- Single-source and sole-source dependency analysis
- Multi-tier visibility and sub-tier mapping
- Dominator trees and critical-path analysis in bills of materials
- Geographic concentration and logistics chokepoint analysis