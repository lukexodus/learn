## Network Percolation and Robustness Analysis


### Overview and Scope

**Network percolation** studies how the connectivity of a network changes as nodes or edges are removed (or added) at random or by design. **Robustness analysis** applies this idea to ask how well a system keeps functioning when components fail or are attacked. In a **tiered supply chain**, Tier-3 raw material suppliers feed Tier-2 component makers, who feed Tier-1 module suppliers, who feed OEMs and distribution networks. The supply chain is therefore a directed, layered network whose nodes are facilities, suppliers, and logistics hubs, and whose edges are material, information, or financial flows.

Percolation and robustness models turn the following questions into computations:

- At what fraction of supplier or link failures does the network fragment, so that end customers can no longer be served?
- Which nodes are structurally critical (single points of failure), and how much damage does their loss cause?
- How does the tiered topology (hub-and-spoke concentration, dual sourcing, regional clustering) change resilience to random disruption versus targeted disruption?
- How far can a failure cascade through the tiers once capacity limits and dependencies are included?

The topic is broad. This reference covers graph representation, percolation theory, structural metrics, attack and failure models, cascade models, supply-chain-specific adaptations, simulation workflows, and design implications.

### Graph Representation of Tiered Supply Chains

#### Nodes, Edges, and Attributes

| Element | Supply chain meaning | Typical attributes |
| --- | --- | --- |
| Node | Supplier plant, factory, warehouse, port, DC | Tier, capacity, location, inventory, sector |
| Directed edge | Flow from supplier to buyer | Volume, share of buyer's input, lead time, mode |
| Layer | Tier (Tier-3, Tier-2, Tier-1, OEM, customer) | Index $\ell$ |
| Edge weight | Dependency strength | Fraction of buyer's input of a given part supplied by the edge |
| Node state | Operating, degraded, failed | Remaining capacity fraction |

Representations in common use:

- **Simple undirected graph** $G=(V,E)$: suited to classical percolation results and connectivity analysis.
- **Directed graph:** captures that failure propagates downstream (supplier to buyer) for material flow, and that demand shocks propagate upstream.
- **Multilayer or multiplex network:** layers for material flow, information flow, logistics, and finance, with interdependence links between layers.
- **Bipartite network:** products (parts) versus suppliers, used to study single-source and multi-source dependence.
- **Hypergraph or bill-of-materials (BOM) tree:** each finished product requires a *set* of inputs (AND logic), unlike simple connectivity, where a node needs only one connected neighbor (OR logic).

#### Key Structural Descriptors

For an undirected graph with $N$ nodes and $M$ edges:

$$\langle k\rangle=\frac{2M}{N},\qquad P(k)=\frac{N_k}{N},\qquad \langle k^2\rangle=\sum_k k^2P(k)$$

- **Degree distribution** $P(k)$: homogeneous (Poisson-like) versus heavy-tailed (scale-free-like). Empirical supply networks frequently show heavy-tailed degree distributions, with a few highly connected hubs [Inference: the exact exponent varies by industry and data source].
- **Clustering coefficient:** the fraction of a node's neighbor pairs that are themselves connected.
- **Average shortest path length** $\langle \ell\rangle$ and **diameter**.
- **Assortativity:** the correlation between degrees of connected nodes.
- **Betweenness, closeness, and eigenvector centrality** (defined below).

### Percolation Theory Fundamentals

#### Site and Bond Percolation

- **Site percolation:** each node is retained with probability $p$ (removed with probability $1-p$). Models random facility failure.
- **Bond percolation:** each edge is retained with probability $p$. Models random link or lane disruption.

The order parameter is the relative size of the **giant connected component** (GCC):

$$P_\infty(p)=\frac{S_{max}(p)}{N}$$

Below a **critical threshold** $p_c$, $P_\infty\to0$ in the large-$N$ limit and only small fragments remain. Above $p_c$, a giant component of size proportional to $N$ exists. The transition is continuous (second-order) for classical random removal, with critical behavior near the threshold:

$$P_\infty(p)\sim (p-p_c)^{\beta}\quad\text{for } p>p_c$$

Mean-field exponents apply for random graphs (for example, $\beta=1$ for Erdős–Rényi networks).

```mermaid
flowchart LR
    A[Intact network<br/>p = 1] --> B[Random node or edge removal<br/>retain with probability p]
    B --> C{p above p_c?}
    C -->|Yes| D[Giant component persists<br/>most nodes connected]
    C -->|No| E[Network fragments<br/>only small clusters]
    D --> F[Measure P_inf, cluster sizes, path lengths]
    E --> F
```

#### Molloy–Reed Criterion and Random Removal Threshold

For a network with a given degree distribution (configuration model, no degree correlations), a giant component exists if (Molloy–Reed criterion):

$$\kappa\equiv\frac{\langle k^2\rangle}{\langle k\rangle}>2$$

Under random removal of a fraction $f$ of nodes, the critical removal fraction is:

$$f_c=1-\frac{1}{\kappa-1}=1-\frac{1}{\dfrac{\langle k^2\rangle}{\langle k\rangle}-1}$$

The retained fraction at the threshold is $p_c=1-f_c=\dfrac{1}{\kappa-1}$ (equivalently $p_c=\dfrac{\langle k\rangle}{\langle k^2\rangle-\langle k\rangle}$).

**Key consequences:**

- For Erdős–Rényi (Poisson) networks, $\langle k^2\rangle=\langle k\rangle^2+\langle k\rangle$, so $\kappa=\langle k\rangle+1$ and $p_c=1/\langle k\rangle$.
- For scale-free networks with degree exponent $\gamma\le3$, $\langle k^2\rangle$ diverges as $N\to\infty$. Then $f_c\to1$, meaning the network is extremely robust to random failures in the thermodynamic limit. Finite supply networks (hundreds to thousands of nodes) show finite thresholds, so this limit is only a qualitative guide.
- The same networks are highly *fragile* to targeted removal of hubs (see below).

**Example: Threshold for a Tier-2 supplier pool (configuration-model approximation)**

A sample network has 1,000 suppliers with degree counts: 400 nodes of degree 1, 300 of degree 2, 200 of degree 3, 100 of degree 10.

- $\langle k\rangle=(400\times1+300\times2+200\times3+100\times10)/1000=(400+600+600+1000)/1000=2.6$
- $\langle k^2\rangle=(400\times1+300\times4+200\times9+100\times100)/1000=(400+1200+1800+10000)/1000=13.4$
- $\kappa=13.4/2.6\approx5.15>2$, so a giant component exists.
- $f_c=1-1/(\kappa-1)=1-1/4.15\approx0.759$

Under the configuration-model approximation, about 76% of nodes would have to fail randomly before the giant component disappears. The few degree-10 hubs carry a large share of $\langle k^2\rangle$, which shows that the hubs both sustain connectivity and concentrate risk (see targeted attack).

#### Generating-Function Approach

Let $G_0(x)=\sum_k P(k)x^k$ be the degree generating function and $G_1(x)=G_0'(x)/G_0'(1)$ the excess-degree generating function. Under random site removal with retention probability $p$, define $u$ as the probability that an edge does not lead to the giant component. Then $u$ solves:

$$u=1-p+p\,G_1(u)$$

and the giant component fraction is:

$$P_\infty=p\bigl[1-G_0(u)\bigr]$$

A nontrivial solution ($u<1$) appears when $p\,G_1'(1)>1$, which reproduces the threshold $p_c=1/G_1'(1)=\langle k\rangle/(\langle k^2\rangle-\langle k\rangle)$.

#### Finite-Size Effects

Real supply chains are finite, clustered, geographically embedded, and have degree correlations, so formulas based on the configuration model are approximations. In finite networks the sharp threshold becomes a smooth crossover, and $p_c$ is typically estimated numerically, for example from the point of maximum variance of $S_{max}$ or maximum growth of the second-largest component.

### Failure and Attack Models

#### Random Failure

Nodes (or edges) fail independently with a uniform probability. This models diffuse events such as equipment breakdowns or isolated supplier bankruptcies.

#### Targeted Attack

Nodes are removed in order of a metric. The attack is **static** (ranking computed once on the intact network) or **adaptive** (ranking recomputed after each removal, which is typically more damaging).

Common removal criteria:

| Strategy | Ranking metric | Supply chain interpretation |
| --- | --- | --- |
| Degree-based | Number of connections | Highly connected suppliers or hubs |
| Betweenness-based | Share of shortest paths through node | Logistics chokepoints (ports, cross-docks) |
| Capacity-based | Production capacity or throughput | Largest producers |
| Tier-restricted | Highest-degree node within a given tier | Disruption at a specific tier |
| Geographic or regional | All nodes in a region | Flood, earthquake, port closure, sanctions |
| Sector-wide | All nodes of a given type | Material shortage |

For heavy-tailed networks, targeted removal of the top hubs can destroy the giant component after removing a small fraction of nodes, while random removal of the same fraction leaves it largely intact. This "robust yet fragile" property is the central design tension in hub-dominated supply networks.

**Example: Random versus targeted removal on a small tiered network**

Consider a network with one hub supplier $H$ connected to 9 leaf suppliers (a star), plus each leaf also connected to one other leaf in pairs (so 4 pairs plus one leftover). Removing a random node most likely removes a leaf, and the giant component stays at roughly $N-1$ nodes. Removing $H$ breaks the star into small isolated components (pairs and singles). The same count of removals (one node) has very different consequences depending on whether it is chosen at random or by degree.

#### Regional (Geographically Correlated) Failure

Failures are correlated within a spatial radius $r$ around an epicenter:

$$\text{fail}(i)=\mathbf{1}\bigl[d(i,x_0)\le r\bigr]$$

where $d$ is geographic distance and $x_0$ is the event location. For regional events, the relevant output is the **fraction of end demand lost** versus $r$, and the analysis often finds that clustering of Tier-2 and Tier-3 suppliers in a few regions creates correlated exposure not visible in a topological view.

### Robustness Metrics

#### Connectivity-Based Metrics

| Metric | Definition | Use |
| --- | --- | --- |
| Giant component fraction $P_\infty$ | $S_{max}/N$ | Core percolation order parameter |
| Critical fraction $f_c$ | Removal fraction at which $P_\infty\to0$ | Threshold robustness |
| Robustness index $R$ (Schneider et al.) | $R=\dfrac{1}{N}\sum_{q=1}^{N}s(q)$, where $s(q)$ is the GCC fraction after removing $q$ nodes | Single number summarizing the whole attack curve |
| Average path length change | $\Delta\langle\ell\rangle$ after removal | Added lead time and rerouting cost |
| Node or edge connectivity | Minimum number of nodes or edges whose removal disconnects the graph | Worst-case redundancy |

$R$ ranges from near $0$ (collapses instantly) to $0.5$ (an upper bound reached by a fully connected structure under optimal conditions, since $s(q)$ declines linearly in the best case). Higher is more robust.

#### Flow-Based and Service-Based Metrics

Connectivity alone ignores capacity and demand. Supply-chain practice favors service metrics:

- **Demand satisfaction ratio:** $\text{DSR}=\dfrac{\text{demand served}}{\text{total demand}}$ after disruption, computed with a max-flow or min-cost-flow model.
- **Time to recovery (TTR)** and **time to survive (TTS)** (how long inventory buffers keep downstream production alive after upstream failure).
- **Expected loss:** $\mathbb{E}[\text{Loss}]=\sum_{s} P(s)\cdot \text{Loss}(s)$ over disruption scenarios $s$.
- **Resilience triangle area:** the integral of lost performance over time.

$$\text{Loss}_{\text{resilience}}=\int_{t_0}^{t_1}\bigl[Q(t_0)-Q(t)\bigr]\,dt$$

where $Q(t)$ is the system performance level (for example, fill rate or output) and $[t_0,t_1]$ spans disruption and recovery.

#### Max-Flow Based Connectivity

For a source set $S$ (Tier-3 suppliers) and sink set $T$ (customers), add a super-source and super-sink and compute the maximum flow. The **max-flow min-cut theorem** gives:

$$\max\text{-flow}=\min_{\text{cut}}\ \text{capacity}(\text{cut})$$

The min-cut identifies the cheapest set of arcs or nodes whose failure limits total throughput, which is directly interpretable as the structural bottleneck of the supply network.

#### Centrality Measures

For node $i$:

$$C_B(i)=\sum_{s\ne i\ne t}\frac{\sigma_{st}(i)}{\sigma_{st}}\quad\text{(betweenness)}$$



$$C_C(i)=\frac{N-1}{\sum_{j}d(i,j)}\quad\text{(closeness)}$$



$$x_i=\frac{1}{\lambda_{max}}\sum_j A_{ij}x_j\quad\text{(eigenvector centrality)}$$

where $\sigma_{st}$ is the number of shortest paths from $s$ to $t$ and $\sigma_{st}(i)$ those passing through $i$. For supply chains, **articulation points** (cut vertices) and **bridges** (cut edges) flag single points of failure, and betweenness weighted by flow volume flags the nodes whose loss affects the most material.

#### Spectral Robustness

The **natural connectivity** is a spectral measure of redundant paths:

$$\bar\lambda=\ln\left(\frac{1}{N}\sum_{i=1}^{N}e^{\lambda_i}\right)$$

where $\lambda_i$ are eigenvalues of the adjacency matrix. It increases with the number and shortness of alternative paths and varies smoothly under node or edge removal. The **algebraic connectivity** (second-smallest eigenvalue of the graph Laplacian) is another common spectral indicator; larger values indicate a network harder to disconnect.

### Cascading Failure Models

Percolation with independent removal ignores the fact that failures propagate through dependency and load. Supply chains exhibit both.

#### Dependency (Interdependence) Cascades

In an **interdependent network** model (Buldyrev et al.), a node functions only if it is both connected to the giant component of its own layer and supported by a functioning dependency partner in another layer (for example, a plant needs its power supplier, and a supplier needs its logistics provider). A small initial failure triggers iterative removal. For interdependent networks, the transition is typically **abrupt (first-order)**, which means collapse occurs suddenly instead of gradually, and heavy-tailed degree distributions can make them *less* robust than homogeneous ones, reversing the single-layer result.

#### Threshold Cascade (Watts-Type Model)

Each node $i$ fails when the fraction of its failed suppliers reaches a threshold $\phi_i$:

$$\text{fail}(i)\iff\frac{\#\text{failed suppliers of }i}{\#\text{suppliers of }i}\ge\phi_i$$

The process iterates until no new failures occur. Low thresholds model buyers that depend on a single input.

#### AND/OR Logic for Bill-of-Materials Dependence

- A **component (part) is available** if *at least one* of its qualified suppliers is operating (OR across suppliers of the same part).
- A **product can be built** only if *all* of its required parts are available (AND across parts in the BOM).

$$\text{Operational}(j)=\bigwedge_{p\in BOM(j)}\Bigl[\bigvee_{i\in Suppliers(p)}\text{Operational}(i)\Bigr]$$

Because of the AND across parts, the BOM structure makes real supply chains more fragile than OR-only connectivity analysis implies, and a missing single part can halt a product that has hundreds of other parts available.

#### Load-Redistribution Cascade (Motter–Lai Type)

Each node has load $L_i$ (for example, throughput or betweenness) and capacity:

$$C_i=(1+\alpha)L_i$$

where $\alpha\ge0$ is the tolerance parameter (excess capacity margin). When node $j$ fails, its load is redistributed to surviving neighbors or reroutes along new shortest paths. Any node whose load exceeds $C_i$ fails, and the process iterates.

- Small $\alpha$: initial failure of a single high-load node may cascade across the network.
- Large $\alpha$: the system absorbs rerouted load.

This links directly to the **cost of redundancy**: raising $\alpha$ (spare capacity) buys resilience at the price of lower utilization.

**Example: Cascade through a three-tier chain**

Suppose three Tier-1 suppliers (A, B, C) each currently carry loads of 100, 80, 60 units/week with capacity margin $\alpha=0.25$, so capacities are 125, 100, 75. If supplier A fails, its 100 units redistribute equally to B and C (50 each):

- B load becomes $80+50=130>100$ (fails)
- C load becomes $60+50=110>75$ (fails)

All three fail. With $\alpha=1.0$, capacities would be 200, 160, 120, so B (130) and C (110) survive. The example shows that a single failure can bring down the entire tier when spare capacity is thin, and that the threshold margin needed depends on how load is split.

```mermaid
flowchart TD
    A[Initial shock<br/>node or region fails] --> B[Remove failed nodes and edges]
    B --> C[Redistribute load or check dependencies]
    C --> D{Any node exceeds capacity<br/>or loses required inputs?}
    D -->|Yes| E[Mark newly failed nodes]
    E --> B
    D -->|No| F[Cascade stops<br/>record surviving service level]
```

#### Epidemic-Style Propagation

Financial distress or disruption can also be modeled as contagion (SIR/SIS-type dynamics) on the network, with transmission along buyer-supplier links. The epidemic threshold for SIS on a network depends on the largest eigenvalue of the adjacency matrix, with $\tau_c\approx1/\lambda_{max}(A)$ in the quenched mean-field approximation. This is a heuristic result and its accuracy depends on network structure [Inference].

### Applying Percolation to Supply Chain Design

#### Effect of Topology on Robustness

| Topology | Random failure | Targeted attack | Notes |
| --- | --- | --- | --- |
| Hub-and-spoke (centralized) | Robust (most nodes are leaves) | Highly fragile (hub loss disconnects) | Cost-efficient, common in practice |
| Random (Erlang-like, homogeneous) | Moderate | Moderate | No dominant hubs |
| Scale-free-like | Very robust | Very fragile | "Robust yet fragile" |
| Regular, high redundancy | Robust | Robust | Costly to build and run |
| Modular or regional clusters | Local failures contained | Bridge nodes between clusters are critical | Resilient to localized shocks if inter-cluster links are redundant |
| Small-world | Short paths, moderate robustness | Depends on shortcuts | Shortcuts (air freight links) add path redundancy |

#### Redundancy Strategies and Their Percolation Effect

- **Dual or multi-sourcing:** increases the minimum degree of buyer nodes for each part, lowering the effective $p_c$. In BOM terms, it increases the number of OR options per part.
- **Edge addition (rewiring):** adding links between lower-degree nodes often improves robustness more per link than reinforcing hubs.
- **Inventory buffers:** lengthen the time to survive (TTS), shifting the problem from structural connectivity to temporal recovery.
- **Hardening hubs:** protect the highest-betweenness or highest-degree nodes (higher capacity margin $\alpha$, alternative sites).
- **Geographic diversification:** reduces spatial correlation between sources of the same part.
- **Flexible capacity and postponement:** allow flow to be rerouted across product families.

**Example: Effect of dual-sourcing on a single-part availability**

For a part with a single supplier of availability $a=0.95$, part availability is $0.95$. With two independent suppliers (OR logic):

$$A_{part}=1-(1-0.95)^2=0.9975$$

If a product requires 20 such parts (AND logic) and each is single-sourced, product availability is $0.95^{20}\approx0.358$. If every part is dual-sourced, availability is $0.9975^{20}\approx0.951$. Independence is assumed here, which can overstate the benefit when suppliers share a region, sub-supplier, or logistics lane (common-cause failure).

#### Identifying Single Points of Failure

Procedure:

1. Build the directed BOM-aware graph with tier labels.
2. Compute articulation points and bridges on the undirected projection; compute node-removal impact on max-flow or DSR on the directed model.
3. Rank nodes by **impact** (demand lost if removed alone) and by **probability of failure**.
4. Combine into a risk score:

$$\text{Risk}(i)=P_{fail}(i)\times\text{Impact}(i)$$

5. Flag nodes that are both high-impact and with no qualified alternate (a $k$-cut of size 1).

Hidden dependencies matter most at deeper tiers: Tier-1 suppliers often know their direct suppliers, while shared Tier-3 sources (for example, one raw material refiner feeding several Tier-2 firms) are frequently invisible without multi-tier mapping.

### Simulation Workflow for Robustness Analysis

```mermaid
flowchart TD
    A[Collect multi-tier data<br/>suppliers, parts, volumes, locations] --> B[Build graph<br/>nodes, edges, BOM logic]
    B --> C[Define failure scenarios<br/>random, targeted, regional, cascade]
    C --> D[Run Monte Carlo trials<br/>remove nodes or edges]
    D --> E[Compute metrics<br/>P_inf, DSR, R, time to survive]
    E --> F[Aggregate across trials<br/>mean, percentiles]
    F --> G[Rank critical nodes and compare mitigations]
    G --> H[Select design changes and re-evaluate]
```

#### Monte Carlo Percolation

1. For retention probability $p$ from $0$ to $1$ in steps, repeat $T$ trials.
2. In each trial, retain each node independently with probability $p$.
3. Compute the largest connected component of the remaining subgraph.
4. Average $S_{max}/N$ across trials; estimate $p_c$ from the steepest rise or peak of the variance of $S_{max}$.

#### Python Implementation

```python
import random
import networkx as nx

def giant_fraction(G):
    if G.number_of_nodes() == 0:
        return 0.0
    return len(max(nx.connected_components(G), key=len)) / N0

def random_percolation(G, p_values, trials=100, seed=0):
    rng = random.Random(seed)
    nodes = list(G.nodes())
    curve = []
    for p in p_values:
        vals = []
        for _ in range(trials):
            keep = [n for n in nodes if rng.random() < p]
            vals.append(giant_fraction(G.subgraph(keep)))
        curve.append(sum(vals) / trials)
    return curve

def targeted_attack(G, metric="degree", adaptive=False):
    H = G.copy()
    sizes = [giant_fraction(H)]
    order = None
    if not adaptive:
        order = sorted(H.nodes(), key=lambda n: H.degree(n), reverse=True) \
            if metric == "degree" else \
            sorted(nx.betweenness_centrality(H).items(),
                   key=lambda kv: kv[1], reverse=True)
        if metric != "degree":
            order = [n for n, _ in order]
    for step in range(G.number_of_nodes()):
        if adaptive:
            target = max(H.degree(), key=lambda kv: kv[1])[0] \
                if metric == "degree" else \
                max(nx.betweenness_centrality(H).items(), key=lambda kv: kv[1])[0]
        else:
            target = order[step]
        H.remove_node(target)
        sizes.append(giant_fraction(H))
        if H.number_of_nodes() == 0:
            break
    return sizes

def robustness_index(sizes, N):
    return sum(sizes[1:]) / N

G = nx.barabasi_albert_graph(1000, 2, seed=1)
N0 = G.number_of_nodes()

k = [d for _, d in G.degree()]
mean_k = sum(k) / len(k)
mean_k2 = sum(d * d for d in k) / len(k)
kappa = mean_k2 / mean_k
f_c = 1 - 1 / (kappa - 1)
print(f"<k>={mean_k:.2f}  <k^2>={mean_k2:.2f}  kappa={kappa:.2f}  f_c(random, theory)={f_c:.3f}")

ps = [0.2, 0.4, 0.6, 0.8, 1.0]
print("Random removal curve:", [round(x, 3) for x in random_percolation(G, ps, trials=30)])

deg_curve = targeted_attack(G, "degree", adaptive=False)
print(f"R (degree attack) = {robustness_index(deg_curve, N0):.3f}")
```

**Output**

Exact values depend on the random seed, library version, and graph generator, so only qualitative patterns should be relied on. For the Barabási–Albert graph above, expect:

- $\langle k\rangle\approx4$ and $\kappa$ noticeably above $\langle k\rangle+1$ because of hub-driven degree variance.
- A random-removal curve that stays high as $p$ decreases (the giant component persists at moderate $p$).
- A much lower robustness index $R$ under degree-targeted attack than under random removal.

#### Flow-Based Disruption Simulation (Sketch)

```python
import networkx as nx

def demand_served(G, supply_nodes, demand_nodes, failed):
    H = G.copy()
    H.remove_nodes_from(failed)
    H.add_node("SRC"); H.add_node("SNK")
    for s in supply_nodes:
        if s in H:
            H.add_edge("SRC", s, capacity=H.nodes[s].get("cap", 1e9))
    for d in demand_nodes:
        if d in H:
            H.add_edge(d, "SNK", capacity=H.nodes[d].get("demand", 0))
    flow_value, _ = nx.maximum_flow(H, "SRC", "SNK")
    return flow_value

# DSR = demand_served(G, sources, customers, failed_set) / total_demand
```

The function assumes a directed graph with `capacity` attributes on edges and `cap` and `demand` attributes on nodes. Looping it over failure scenarios yields the distribution of DSR and the marginal impact of each node.

### Interpreting Results and Decision Analytics

#### From Curves to Decisions

- **Compare attack curves.** A large gap between random and targeted curves signals hub dependence and a payoff for protecting or duplicating hubs.
- **Marginal value of redundancy.** Compute $\Delta R$ or $\Delta\text{DSR}$ per added link or alternate supplier, and compare with cost to rank investments.
- **Scenario-weighted loss.** Combine DSR with scenario probabilities and financial impact to compute expected and tail loss (for example, value at risk across scenarios).
- **Stress-test across tiers.** Test failures at each tier separately, since the tier at which a shock lands changes how many downstream nodes it reaches.

#### Optimization Formulations

A resilient network design can be framed as a budgeted optimization:

$$\max_{x}\ \ \mathbb{E}_{s}\bigl[\text{DSR}(x,s)\bigr]\quad\text{s.t.}\quad\sum_j c_jx_j\le B,\ \ x_j\in\{0,1\}$$

where $x_j$ selects whether to add a redundant supplier, link, or buffer $j$ at cost $c_j$, and $B$ is the budget. Related formulations include minimizing worst-case loss (robust optimization) and the **interdiction problem** (a defender chooses protections, and an adversary then removes the nodes that cause maximum damage). Exact solution is computationally hard at realistic scale [Inference: practical studies generally use heuristics, scenario sampling, or decomposition].

### Data Challenges and Limitations

- **Visibility into deep tiers.** Sub-tier relationships are often undocumented, so the graph is typically incomplete; metrics computed on a partially observed network can mislead [Inference: the direction of bias depends on which links are missing].
- **Simplified dynamics.** Static percolation ignores inventory buffers, lead times, recovery, and re-sourcing delays; use flow- and time-based simulation for operational conclusions.
- **Independence assumption.** Classical percolation treats failures as independent, while real disruptions are often correlated (shared region, shared parent firm, shared logistics).
- **Configuration-model assumptions.** The Molloy–Reed result assumes no degree correlation and large $N$; clustering, assortativity, and geography can shift thresholds.
- **Model uncertainty.** Cascade parameters ($\alpha$, $\phi_i$) are rarely observed and are typically calibrated by assumption, so report sensitivity ranges.
- **Behavior may vary.** Numerical results depend on the generator, seed, graph size, and library version.

### Key Points

- A supply chain is a layered network; percolation theory quantifies when removals fragment it into components too small to serve demand.
- The giant component fraction $P_\infty$ is the main order parameter, and the threshold under random removal follows the Molloy–Reed ratio $\kappa=\langle k^2\rangle/\langle k\rangle$.
- Heavy-tailed networks resist random failure but are vulnerable to targeted hub removal ("robust yet fragile").
- Connectivity alone is insufficient; BOM AND/OR logic, capacity limits, and demand must be included through flow-based metrics such as DSR and max-flow min-cut.
- Cascades (dependency, threshold, load-redistribution) can make collapse sudden; spare capacity $\alpha$ and independent sourcing set the tolerance.
- Robustness metrics include $P_\infty$, $f_c$, the robustness index $R$, natural connectivity, path-length change, and service-level loss integrals.
- Mitigations (multi-sourcing, edge addition, hub hardening, geographic diversification, buffers) can be compared by marginal gain per cost.
- Results depend on data completeness, independence assumptions, and calibration, so validate with Monte Carlo and sensitivity analysis.

### Conclusion

Network percolation and robustness analysis gives supply chain architects a rigorous way to translate topology, dependency structure, and capacity into measurable resilience. Percolation thresholds and degree-distribution results explain why concentrated hub structures are both efficient and fragile, while flow-based metrics, BOM logic, and cascade models extend the analysis to realistic operational behavior. Combined with Monte Carlo simulation and cost-aware optimization, these tools support defensible decisions on dual sourcing, hub protection, regional diversification, and buffer placement across a tiered supply network.

### Related Topics

- Multi-tier supply network mapping and visibility
- Interdependent and multilayer network models
- Cascading failure and contagion models in financial and operational networks
- Resilience triangle, time to recover, and time to survive analysis
- Network interdiction and robust optimization
- Stress testing and scenario-based risk analysis
- Systemic risk and common-cause failure modeling
- Graph analytics tooling (NetworkX, igraph, graph databases)
- Agent-based and discrete-event simulation of disruptions
- Queueing and inventory models for buffer sizing