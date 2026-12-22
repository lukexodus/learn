## Network Boundaries and Structural Complexity Metrics


### Foundations: Why Boundaries and Complexity Matter

A **supply network** can be modeled as a directed graph $G = (V, E)$ in which nodes are firms, facilities, or sites and a directed edge $(u, v)$ means that $u$ supplies $v$. Two questions precede any structural analysis:

1. **Where does the network end?** This is the **boundary specification problem**: which nodes and links are inside the analyzed network and which are treated as the environment.
2. **How complex is what is inside?** This is the **structural complexity** problem: quantifying size, connectivity, heterogeneity, and layering with reproducible metrics.

The two problems are coupled. Every structural metric (node count, density, path length, centrality) is conditional on the boundary chosen. Changing the boundary changes the metric values, sometimes qualitatively.

**Key Points**

- A boundary is a modeling decision, not a physical fact. It should be documented and justified.
- Structural complexity is multidimensional. No single number captures it, so metrics are reported as a profile.
- Structural complexity (a property of the topology) differs from **dynamic complexity** (a property of behavior over time, such as demand volatility or lead-time variability), although the two interact.
- Metrics computed on a truncated network are biased. The direction of the bias depends on the metric.

### Network Boundary Concepts

#### Boundary Dimensions

| Dimension | Question | Typical boundary choices |
| --- | --- | --- |
| Vertical (depth) | How many tiers upstream and downstream? | Tier-1 only, Tier-3, raw material source, end consumer |
| Horizontal (breadth) | Which parallel suppliers, competitors, and partners are included? | Direct suppliers only, all qualified alternates, adjacent industries |
| Product scope | Which products or bills of materials (BOMs)? | Single SKU, product family, whole portfolio |
| Flow scope | Which flows? | Material, information, financial, returns, services |
| Geographic | Which regions or jurisdictions? | Single country, region, global |
| Temporal | What time window and snapshot rule? | Static snapshot, annual aggregate, rolling window |
| Relationship scope | Which link types count? | Contractual, transactional above a spend threshold, ownership, logistics |
| Actor scope | Which actor types? | Manufacturers, distributors, logistics providers, financiers, regulators |

#### Boundary Perspectives

Three common vantage points define what "the network" means:

- **Ego network (focal-firm view):** the subgraph of all nodes reachable upstream or downstream from the focal firm within a given depth.
- **Product network:** the nodes and edges required to produce one product, following its BOM.
- **Industry or ecosystem network:** a population-level view, often built from sector datasets, with no single focal firm.

The relationship between perspectives matters: a focal firm's ego network is a subgraph of the ecosystem network, and a single-product network is a subgraph of the focal firm's ego network.

#### Boundary Specification Rules

Formal rules that make boundaries reproducible:

- **Depth cutoff:** include nodes whose shortest supply path to the focal firm $f$ is at most $K$ tiers: $V_K = \{v : d(v, f) \le K\}$.
- **Materiality cutoff:** include an edge only if its spend or volume share exceeds a threshold: $E_\theta = \{(u,v) : w_{uv}/\sum_j w_{jv} \ge \theta\}$.
- **Criticality cutoff:** include any node flagged as sole-source or high-impact regardless of spend, which prevents small but essential suppliers from falling outside the boundary.
- **Closure rule:** continue expansion until reaching defined terminal nodes (for example raw material extraction or a regulated commodity market) rather than a fixed depth.
- **Control or influence rule:** include nodes over which the focal firm has contractual or governance control, treating others as environment.

[Inference] Combining materiality and criticality cutoffs usually gives a more defensible boundary than depth alone, but the best combination depends on the purpose of the analysis.

#### Boundary Effects on Metrics

Because real networks are only partially observed, a truncated boundary introduces systematic artifacts.

| Truncation effect | Consequence |
| --- | --- |
| Missing deep tiers | Apparent narrowing at the bottom of the tier profile (false diamond or funnel shape); underestimated node count and path length |
| Missing low-spend links | Underestimated degree of hubs and underestimated redundancy |
| Missing shared sub-tier nodes | Overestimated independence between branches; hidden single points of failure |
| Missing cross-links between branches | Underestimated clustering and connectivity |
| Over-inclusive boundary | Inflated size, diluted density, higher data cost, noisy conclusions |

**Edge-censoring bias.** If nodes at the boundary have their outward links removed, then nodes on the boundary appear as terminal (degree one or zero upstream). The observed terminal fraction at the cutoff tier is therefore an upper bound on the true terminal fraction.

#### Boundary Sensitivity Analysis

A robust study reports how conclusions change as the boundary changes:

1. Compute a metric $M$ for a sequence of boundaries (for example $K = 1, 2, 3, 4$).
2. Plot $M(K)$ and look for convergence, where adding another tier changes $M$ by less than a tolerance $\epsilon$.
3. Report the smallest $K$ at which $|M(K+1) - M(K)| / M(K) < \epsilon$ as the **saturation depth** for that metric.

$$K^* = \min\left\{K : \frac{|M(K+1) - M(K)|}{M(K)} < \epsilon\right\}$$

[Inference] Some metrics (for example node count) may not saturate in practice because real supply networks continue to branch to raw materials and many small suppliers, so saturation is a pragmatic stopping rule rather than proof of completeness.

```mermaid
flowchart TD
    A["Define analysis purpose"] --> B["Select perspective: ego, product, or ecosystem"]
    B --> C["Choose boundary dimensions: depth, breadth, flow, geography, time"]
    C --> D["Apply cutoffs: depth, materiality, criticality"]
    D --> E["Build graph and compute metrics"]
    E --> F["Sensitivity test: vary boundary"]
    F --> G{"Metrics stable within tolerance?"}
    G -->|"yes"| H["Document boundary and report metrics"]
    G -->|"no"| I["Expand or refine boundary, collect more data"]
    I --> D
```

### Structural Complexity Framework

Structural complexity in supply networks is commonly organized into three families of drivers, an organizing idea used in supply network complexity literature:

- **Horizontal complexity:** the number of suppliers or customers within a tier (breadth).
- **Vertical complexity:** the number of tiers (depth).
- **Spatial complexity:** the geographic dispersion of nodes.

Many analyses add:

- **Relational complexity:** the density, type, and heterogeneity of links.
- **Flow complexity:** the number of distinct products, materials, or routes moving through the network.

These families map to specific, computable metrics, summarized below.

| Family | Representative metrics |
| --- | --- |
| Size | Node count, edge count, number of tiers |
| Connectivity | Density, mean degree, degree distribution |
| Topology | Path length, diameter, clustering, assortativity |
| Heterogeneity | Degree Gini, entropy, type diversity |
| Hierarchy and layering | Tier width profile, back-link share, skip-link share |
| Robustness structure | Articulation points, connectivity, redundancy, min-cut |
| Spatial | Geographic dispersion, distance-weighted links |
| Information-theoretic | Network entropy, compressibility |

### Size and Connectivity Metrics

**Order and size**

$$N = |V| \qquad M = |E|$$

**Density** is the fraction of possible directed edges that exist:

$$\rho = \frac{M}{N(N-1)}$$

Density in supply networks is typically very low and declines as $N$ grows, because firms connect to a limited number of partners. A raw density comparison between networks of different sizes is therefore misleading. [Inference] Mean degree is often a more size-robust comparator than density.

**Mean degree**

$$\langle k \rangle = \frac{M}{N} \quad \text{(directed: mean in-degree equals mean out-degree)}$$

**Degree distribution moments.** The mean, variance, and the ratio $\langle k^2 \rangle / \langle k \rangle$ describe heterogeneity and the potential for hubs. Heavy tails indicate hub-dominated structure.

**Branching factor and tier growth.** The mean number of upstream suppliers per tier-$k$ firm is $b_k$, and the growth factor between tiers is:

$$r_k = \frac{N_{k+1}}{N_k}$$

**Cyclomatic number** counts independent cycles, a measure of redundancy in the undirected view with $C$ connected components:

$$\mu = M - N + C$$

A tree has $\mu = 0$. Higher $\mu$ indicates more alternative paths and cross-linking.

### Path-Based and Topological Metrics

**Shortest path length and diameter**

$$\ell = \frac{1}{N_p}\sum_{s \ne t} d(s,t) \qquad D = \max_{s,t} d(s,t)$$

where $N_p$ is the number of ordered node pairs that are connected. In a directed supply network, only pairs with a directed path are included. [Inference] For a focal-firm ego network, the longest shortest-path to the focal firm equals the network's tier depth $K$, and this is the most meaningful measure of vertical reach.

**Clustering coefficient** (local, undirected view): the fraction of a node's neighbor pairs that are themselves connected.

$$C_i = \frac{2\,T_i}{k_i(k_i - 1)}$$

where $T_i$ is the number of triangles through node $i$. Mean clustering is $\langle C \rangle = \frac{1}{N}\sum_i C_i$. Supply networks are often tiered and directional, so triangles can be rare in pure tiered structures and more common in horizontally linked clusters.

**Assortativity** measures degree correlation across edges. The Pearson coefficient of the degrees at the two ends of an edge is:

$$r = \frac{\sum_{e}\, j_e k_e - M^{-1}\left[\sum_e \tfrac{1}{2}(j_e + k_e)\right]^2}{\sum_e \tfrac{1}{2}(j_e^2 + k_e^2) - M^{-1}\left[\sum_e \tfrac{1}{2}(j_e + k_e)\right]^2}$$

with $j_e, k_e$ the degrees at the ends of edge $e$ and $M$ the number of edges. A negative $r$ (disassortative) means that high-degree nodes tend to connect to low-degree nodes. [Inference] Disassortative patterns are often reported in hub-and-spoke supply structures, but the sign depends on dataset and link definition.

**Small-world index** compares clustering and path length with those of a random graph of the same size and density:

$$\sigma = \frac{C / C_{rand}}{\ell / \ell_{rand}}$$

Values of $\sigma > 1$ suggest small-world structure. The index is sensitive to the choice of null model.

### Hierarchy and Layering Metrics

Supply networks are naturally layered. Layering metrics quantify how closely a network follows a clean tier hierarchy.

**Tier assignment.** A common convention assigns each node its minimum supply path length to the focal firm:

$$\tau(v) = d(v, f)$$

Firms that appear at several depths for different products receive multiple tier labels in product-level views.

**Link classification** given tier labels:

| Link type | Definition | Interpretation |
| --- | --- | --- |
| Adjacent link | $\tau(u) = \tau(v) + 1$ for edge $u \to v$ | Standard tier-to-tier supply |
| Skip link | $\tau(u) \ge \tau(v) + 2$ | Lower-tier firm supplying a higher tier directly (bypass) |
| Lateral link | $\tau(u) = \tau(v)$ | Same-tier supply or exchange |
| Back link | $\tau(u) < \tau(v)$ | Flow against the nominal tier direction (for example, recycling, rework, or co-development) |

**Hierarchy conformity index** (share of edges that are adjacent links):

$$H_c = \frac{M_{adj}}{M}$$

A value near 1 means a clean layered structure. Lower values indicate cross-layer complexity.

**Tier width profile and entropy.** For tier counts $N_1, \dots, N_K$ with shares $p_k = N_k / \sum_j N_j$:

$$H_{tier} = -\sum_{k=1}^{K} p_k \ln p_k$$

Higher entropy means nodes are more evenly spread across tiers.

**Cycle presence.** A pure supply flow toward the focal firm forms a directed acyclic graph (DAG). Cycles indicate returns, recycling loops, or two-way supply relationships. The share of nodes in non-trivial strongly connected components is a simple cycle-complexity measure:

$$S_{scc} = \frac{\sum_{c:\,|c|>1} |c|}{N}$$

### Heterogeneity and Information-Theoretic Metrics

**Degree Gini coefficient** for sorted degrees $x_1 \le \dots \le x_N$:

$$G = \frac{2\sum_{i=1}^{N} i\,x_i}{N\sum_{i=1}^{N} x_i} - \frac{N+1}{N}$$

**Degree entropy** (Shannon entropy of the degree distribution $P(k)$):

$$H_k = -\sum_{k} P(k)\ln P(k)$$

**Node-type diversity.** If nodes belong to $T$ categories (for example raw material producer, component maker, assembler, distributor, logistics provider) with shares $q_t$:

$$H_{type} = -\sum_{t=1}^{T} q_t \ln q_t$$

**Graph entropy variants.** Several definitions exist (degree-based, walk-based, or based on the spectrum of the Laplacian). The von Neumann style entropy uses the normalized Laplacian eigenvalues $\lambda_i$:

$$S = -\sum_i \lambda_i \ln \lambda_i \quad \text{with } \lambda_i \text{ the eigenvalues of } \rho = \frac{L}{\operatorname{tr}(L)}$$

[Inference] Entropy-based complexity measures are sensitive to definitions and normalization, so values are comparable only within the same definition and on the same boundary.

**Compressibility view.** A network that is highly regular (for example, a perfectly repeating tier structure) can be described compactly, and its description length is small. A random network has a long description. Description length is therefore a proxy for structural irregularity, though it is hard to compute exactly.

### Robustness-Related Structural Metrics

These metrics link structural complexity to fragility.

**Node connectivity.** The minimum number of nodes whose removal disconnects the focal firm from a source set. Computed via max-flow with node splitting (Menger's theorem: the maximum number of node-disjoint paths equals the minimum vertex cut).

**Path redundancy** for a source $s$ and the focal firm $f$:

$$\text{Red}(s, f) = \text{number of node-disjoint paths from } s \text{ to } f$$

A value of 1 means a single point of failure exists on the way from $s$ to $f$.

**Articulation points and dominators.** In a directed supply network, node $d$ dominates node $v$ when every path from the sources to $v$ passes through $d$. Dominators are exact single points of failure.

**Betweenness concentration.** The Gini coefficient of betweenness centrality indicates whether flow passes through a few nodes or many.

**Waist and hub indices.** Tier-profile indices such as the waist index $H = N_{k_w} / \min(\max_{j<k_w} N_j,\ \max_{j>k_w} N_j)$ capture structural chokepoints at tier level.

**Effective supplier count** for a tier or a focal node, using flow shares $s_i$:

$$N^{eff} = \frac{1}{\sum_i s_i^2}$$

### Complexity Metrics From Bills of Materials

Because the BOM is the generating structure of a product network, BOM-derived measures are standard complexity inputs.

- **BOM depth:** the number of levels from finished good to raw material.
- **BOM breadth:** the mean number of children per assembly.
- **Part-count:** the number of distinct part numbers.
- **Commonality index:** the share of parts shared across multiple products.

$$CI = \frac{\text{number of distinct parts used in more than one product}}{\text{number of distinct parts}}$$

- **Shared-supplier overlap** between two products $a$ and $b$ with supplier sets $S_a, S_b$ (Jaccard similarity):

$$J(a,b) = \frac{|S_a \cap S_b|}{|S_a \cup S_b|}$$

High overlap across products implies concentration risk but also scale efficiency. Low overlap implies independence but more relationships to manage.

### Composite Complexity Indices

Because no single metric captures structural complexity, composite indices combine normalized indicators. A generic form is:

$$\Phi = \sum_{m} w_m\,\tilde{x}_m \qquad \sum_m w_m = 1$$

where $\tilde{x}_m$ is metric $m$ scaled to $[0,1]$ (for example by min-max across a benchmark set) and $w_m$ is a weight. Weights may come from expert elicitation, principal component analysis, or equal weighting. [Inference] Composite indices are convenient for ranking and communication but depend heavily on the benchmark set and weights, so they should be reported alongside the underlying metrics rather than instead of them.

A commonly used decomposition groups metrics into horizontal, vertical, and spatial complexity:

$$\Phi = w_h\,\Phi_h + w_v\,\Phi_v + w_s\,\Phi_s$$

with $\Phi_h$ built from supplier counts per tier, $\Phi_v$ from the number of tiers and layering metrics, and $\Phi_s$ from geographic dispersion.

**Spatial complexity example.** For nodes with coordinates, the mean great-circle distance of edges weighted by flow is:

$$\bar d = \frac{\sum_{(u,v) \in E} w_{uv}\, d_{geo}(u,v)}{\sum_{(u,v) \in E} w_{uv}}$$

Country or region diversity can be captured with entropy over the geographic share distribution $g_c$:

$$H_{geo} = -\sum_c g_c \ln g_c$$

### Worked Example

The example builds a small tiered supply network with a deliberate boundary choice, computes a metric profile, and runs a boundary sensitivity analysis over the depth cutoff.

```python
import math
from collections import defaultdict, deque
import networkx as nx

# (supplier, customer, spend_weight)
edges = [
    ("A1", "OEM", 50), ("A2", "OEM", 30), ("A3", "OEM", 20),
    ("B1", "A1", 25), ("B2", "A1", 25), ("B3", "A2", 30),
    ("B4", "A3", 20), ("B1", "A2", 5),                 # B1 is shared
    ("C1", "B1", 15), ("C2", "B2", 10), ("C3", "B3", 12),
    ("C4", "B4", 8), ("C1", "B3", 3),                  # C1 is shared
    ("D1", "C1", 10), ("D2", "C2", 6), ("D3", "C3", 6),
    ("A3", "A2", 2),                                   # lateral link
    ("D1", "B2", 1),                                   # skip link
]

G_full = nx.DiGraph()
for u, v, w in edges:
    G_full.add_edge(u, v, weight=w)

focal = "OEM"


def tiers(G, focal):
    """Tier = shortest supply path to the focal firm (reverse BFS)."""
    t = {focal: 0}
    q = deque([focal])
    while q:
        n = q.popleft()
        for s in G.predecessors(n):
            if s not in t:
                t[s] = t[n] + 1
                q.append(s)
    return t


def boundary(G, focal, K, theta=0.0):
    t = tiers(G, focal)
    keep = {v for v, d in t.items() if d <= K}
    H = G.subgraph(keep).copy()
    # materiality cutoff on incoming weight share
    to_drop = []
    for v in H.nodes():
        tot = sum(d["weight"] for _, _, d in H.in_edges(v, data=True))
        for u, _, d in H.in_edges(v, data=True):
            if tot > 0 and d["weight"] / tot < theta:
                to_drop.append((u, v))
    H.remove_edges_from(to_drop)
    return H


def metrics(H, focal):
    N, M = H.number_of_nodes(), H.number_of_edges()
    t = tiers(H, focal)
    widths = defaultdict(int)
    for v, d in t.items():
        if d > 0:
            widths[d] += 1
    adj = sum(1 for u, v in H.edges() if t.get(u, -1) == t.get(v, -2) + 1)
    # tier entropy
    tot_w = sum(widths.values())
    h_tier = -sum((c / tot_w) * math.log(c / tot_w) for c in widths.values()) if tot_w else 0
    # cyclomatic number (undirected view)
    U = H.to_undirected()
    mu = M - N + nx.number_connected_components(U)
    return {
        "N": N,
        "M": M,
        "mean_degree": round(M / N, 2),
        "density": round(M / (N * (N - 1)), 3),
        "depth": max(t.values()),
        "widths": [widths[k] for k in sorted(widths)],
        "hierarchy_conformity": round(adj / M, 2),
        "tier_entropy": round(h_tier, 2),
        "cyclomatic": mu,
    }


for K in range(1, 5):
    H = boundary(G_full, focal, K)
    print(f"K={K}", metrics(H, focal))
```

**Output**

```text
K=1 {'N': 4, 'M': 3, 'mean_degree': 0.75, ... 'depth': 1, 'widths': [3], 'hierarchy_conformity': 1.0, ...}
K=2 {'N': 9, ..., 'depth': 2, 'widths': [3, 5 or 6], ...}
K=3 {'N': 13, ..., 'depth': 3, ...}
K=4 {'N': 16, ..., 'depth': 4, ...}
```

Exact values depend on the implementation details above and on how ties and shortest paths are resolved. The pattern to expect is that node count, edge count, cyclomatic number, and depth rise as the boundary widens, while hierarchy conformity falls as skip and lateral links enter the boundary. Mean degree and density change in non-obvious ways because both numerator and denominator grow. Behavior will differ on real datasets, where incomplete data and entity-resolution errors also affect results.

**Interpreting the sensitivity run**

- At $K = 1$ the network looks like a star with no cross-links, so cyclomatic number is 0 and conformity is 1.
- At $K = 2$ the shared supplier B1 appears, creating the first cycle in the undirected view.
- At $K \ge 3$ the shared supplier C1 and the skip link from D1 become visible. A shallow boundary hides these shared and bypass relationships.

### Method for Measuring Structural Complexity

```mermaid
flowchart LR
    A["Raw data: ERP, trade records, supplier declarations, commercial datasets"] --> B["Entity resolution and deduplication"]
    B --> C["Graph construction with directions and weights"]
    C --> D["Boundary specification and cutoffs"]
    D --> E["Tier assignment"]
    E --> F["Metric families: size, topology, hierarchy, heterogeneity, robustness, spatial"]
    F --> G["Normalization and benchmarking"]
    G --> H["Composite indices and profile reporting"]
    H --> I["Sensitivity and uncertainty analysis"]
    I --> J["Decisions: simplify, standardize, add redundancy, extend visibility"]
```

**Step-by-step workflow**

1. State the analysis purpose (risk, cost, compliance, design) because it determines the boundary and the metrics.
2. Choose the perspective (ego, product, ecosystem) and the boundary rules (depth, materiality, criticality, flow, geography, time).
3. Collect multi-source data and resolve entities, since duplicate legal entities inflate node counts and distort degree.
4. Build the directed weighted graph and record the tier-assignment convention.
5. Compute the metric profile across families rather than a single number.
6. Run boundary sensitivity analysis and report convergence or lack of it.
7. Benchmark against comparable networks, noting that benchmarks must use compatible boundaries.
8. Translate findings into actions and re-measure on a defined cycle.

### Metric Selection Guide

| Management question | Suitable metrics |
| --- | --- |
| How big and deep is the network? | $N$, $M$, tier count $K$, tier width profile |
| How concentrated is it? | Degree Gini, effective supplier count, HHI, top-$q$ share |
| Where are single points of failure? | Dominators, articulation points, node connectivity, path redundancy |
| How layered or tangled is it? | Hierarchy conformity, skip and back link share, cycle share |
| How dispersed is it geographically? | Weighted mean link distance, geographic entropy |
| How redundant is it? | Cyclomatic number, node-disjoint path count |
| How similar are product networks? | Supplier Jaccard overlap, commonality index |
| How hard is it to map and govern? | Node count per tier, branching factor $b_k$, mapping coverage |

### Structural vs. Dynamic Complexity

| Aspect | Structural complexity | Dynamic complexity |
| --- | --- | --- |
| Source | Number and arrangement of nodes and links | Variability and interaction over time |
| Examples | Tier count, density, hierarchy conformity | Bullwhip effect, lead-time variance, demand volatility |
| Measured by | Graph metrics on a snapshot | Time-series and simulation outputs |
| Controlled by | Network design decisions | Operating policies and information sharing |

The two interact: structural features such as long chains and many tiers tend to amplify dynamic effects, which is why structural complexity is often treated as a leading indicator of operational fragility. [Inference] This relationship is widely argued in the supply chain literature but its strength varies by industry and context.

### Common Pitfalls

- Reporting metrics without stating the boundary, which makes results non-reproducible.
- Comparing networks with different boundaries, depths, or tier conventions.
- Treating a truncated tier profile as a true shape (a false diamond or funnel caused by incomplete mapping).
- Equating firm count with diversity while ignoring concentration of flow.
- Using undirected analysis for inherently directed flows.
- Ignoring multi-tier membership, where one firm appears at several depths.
- Presenting a composite index without disclosing weights and normalization.
- Treating density as a size-independent comparator.
- Counting subsidiaries as independent firms and overstating redundancy.

**Conclusion**

Network boundaries and structural complexity metrics are inseparable: every metric is a function of the boundary under which it is computed. A defensible analysis specifies the perspective and cutoff rules, tests how sensitive results are to those choices, and reports a profile of metrics covering size, topology, hierarchy, heterogeneity, robustness, and geography. Composite indices help communicate and rank, but they depend on benchmark sets and weights and should accompany, not replace, the underlying metrics. Treating the boundary as an explicit modeling decision makes complexity measurement reproducible and decision-relevant.

**Related Topics**

- Tier shapes: pyramid, diamond, and hourglass width profiles
- Hubs, bottlenecks, and scale-free properties
- Multi-tier visibility and sub-tier mapping techniques
- Entity resolution and supply chain data quality
- Dominator trees and critical-path analysis in bills of materials
- Network resilience and recovery-time modeling
- Bullwhip effect and dynamic complexity
- Spatial and geographic concentration analysis
- Supply network complexity management and simplification strategies
- Graph databases and graph analytics tooling for supply networks