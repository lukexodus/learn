## Network Density, Centrality and Connectivity


### Overview

A supply network is a set of firms or facilities (nodes) linked by flows of material, information, or money (edges). Because the arrangement of those links determines how efficiently goods move and how far a disruption can spread, three families of structural metrics are used to describe it:

- **Density** measures how many of the possible links actually exist.
- **Centrality** measures which nodes occupy structurally important positions.
- **Connectivity** measures how robustly the network holds together, and whether supply can still reach the focal firm when nodes or links fail.

Tiered supply networks (focal firm, Tier 1, Tier 2, Tier 3 and so on) add constraints that generic graph theory ignores:

- Edges are directed (supplier to customer).
- Most edges run between adjacent tiers.
- The graph is usually acyclic, so some standard measures behave differently.

**Key Points**

- Density must be reported with its definition: directed or undirected, and over all node pairs or only over tier-feasible pairs.
- Raw density falls as networks grow, so average degree and tier-pair densities are better for comparison across networks of different sizes.
- No single centrality measure is "the" importance score. The right choice depends on what flows (goods, information, risk) and how it moves (shortest paths, any path, random walks).
- Undirected betweenness can credit a focal firm with a brokerage role it does not play in material flow. Use flow-respecting (directed) or source-to-focal measures for goods.
- Undirected connectivity can report a network as robust while a node is functionally starved, because direction matters for supply.
- Capacity-aware connectivity (max-flow/min-cut) finds tier-level bottlenecks that purely topological measures miss.

### Graph Representation of Tiered Supply Networks

**Formal model.** A supply network is a directed graph $G=(V,E)$. Each node is a firm, plant, or site. An edge $(i,j)\in E$ means that $i$ supplies $j$. The adjacency matrix $A=[a_{ij}]$ has $a_{ij}=1$ when $i$ supplies $j$, and $0$ otherwise. The number of nodes is $n=|V|$ and the number of edges is $m=|E|$.

**Tier definition.** With focal firm $f$, the tier of node $v$ is its upstream distance from the focal firm:

$$\text{tier}(v)=d_G(v,f)$$

Here $d_G(v,f)$ is the length of the shortest directed path from $v$ to $f$. The focal firm is Tier 0, direct suppliers are Tier 1, and so on.

**Practical complications:**

- **Tier-skipping edges:** a Tier-2 firm may sell directly to the focal firm. Under the shortest-path definition it is then Tier 1.
- **Multi-tier ambiguity:** one firm can sit at different functional tiers for different products. Product-level or part-level graphs avoid this.
- **Level of aggregation:** firm-level graphs hide facility-level concentration, such as many "different" suppliers sharing one port or one plant.
- **Edge semantics and weights:** edges may carry spend, volume, share-of-wallet, lead time, or capacity. Metrics change meaning depending on whether edges are binary or weighted.
- **Multiple layers:** material, information, and financial flows can form separate layers (a multiplex) with different structures.

**Example: the worked network used throughout this document**

A nine-node network with 13 supplier-to-customer edges, one focal firm (OEM), and one tier-skipping link:

| Node | Tier | Role |
| --- | --- | --- |
| OEM | 0 | Focal firm |
| S1, S2, S3 | 1 | Direct suppliers |
| T1, T2, T3 | 2 | Sub-tier suppliers |
| R1, R2 | 3 | Raw-material sources |

Edges (supplier to customer):

```text
R1→T1  R1→T2  R2→T2  R2→T3
T1→S1  T2→S1  T2→S2  T2→S3  T3→S3
S1→OEM S2→OEM S3→OEM
T3→OEM   (tier-skipping link)
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 450" width="760" height="450" role="img" aria-label="Tiered Supply Network Example (svg_diagram)">
<title>Tiered Supply Network Example (svg_diagram)</title>
<rect width="760" height="450" fill="#ffffff" />
<text x="380" y="22" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#222222">Tiered Supply Network Example (svg_diagram)</text>
<text x="90" y="48" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#555555">Tier 3 (raw)</text>
<text x="260" y="48" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#555555">Tier 2</text>
<text x="430" y="48" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#555555">Tier 1</text>
<text x="630" y="48" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#555555">Tier 0 (focal)</text>
<g stroke="#666666" stroke-width="1.6" fill="none" marker-end="url(#arr)">
<line x1="110" y1="124" x2="238" y2="86.5" marker-end="url(#arr)" />
<line x1="109" y1="139" x2="239" y2="200" marker-end="url(#arr)" />
<line x1="109" y1="281" x2="239" y2="220" marker-end="url(#arr)" />
<line x1="110" y1="296" x2="238" y2="333.5" marker-end="url(#arr)" />
<line x1="281" y1="82.5" x2="407" y2="97" marker-end="url(#arr)" />
<line x1="278" y1="199" x2="411" y2="112.5" marker-end="url(#arr)" />
<line x1="281" y1="210" x2="407" y2="210" marker-end="url(#arr)" />
<line x1="278" y1="221" x2="411" y2="308" marker-end="url(#arr)" />
<line x1="281" y1="337.5" x2="407" y2="322.7" marker-end="url(#arr)" />
<line x1="448" y1="110" x2="610" y2="199" marker-end="url(#arr)" />
<line x1="451" y1="210" x2="607" y2="210" marker-end="url(#arr)" />
<line x1="448" y1="310" x2="610" y2="221" marker-end="url(#arr)" />
</g>
<path d="M 276 354 C 400 430, 570 390, 616 226" fill="none" stroke="#c0392b" stroke-width="1.8" stroke-dasharray="6 4" marker-end="url(#arr2)" />
<g stroke="#444444" stroke-width="1.6" font-family="Arial, sans-serif" text-anchor="middle">
<circle cx="90" cy="130" r="22" fill="#dff3e3" />
<circle cx="90" cy="290" r="22" fill="#dff3e3" />
<circle cx="260" cy="80" r="22" fill="#fff1cc" />
<circle cx="260" cy="210" r="22" fill="#ffc885" stroke="#c0641a" stroke-width="3" />
<circle cx="260" cy="340" r="22" fill="#fff1cc" />
<circle cx="430" cy="100" r="22" fill="#dce9fb" />
<circle cx="430" cy="210" r="22" fill="#dce9fb" />
<circle cx="430" cy="320" r="22" fill="#dce9fb" />
<circle cx="630" cy="210" r="22" fill="#d9d3f3" />
</g>
<g font-family="Arial, sans-serif" text-anchor="middle" fill="#222222" stroke="none">
<text x="90" y="129" font-size="13" font-weight="bold">R1</text><text x="90" y="142" font-size="10">k=2</text>
<text x="90" y="289" font-size="13" font-weight="bold">R2</text><text x="90" y="302" font-size="10">k=2</text>
<text x="260" y="79" font-size="13" font-weight="bold">T1</text><text x="260" y="92" font-size="10">k=2</text>
<text x="260" y="209" font-size="13" font-weight="bold">T2</text><text x="260" y="222" font-size="10">k=5</text>
<text x="260" y="339" font-size="13" font-weight="bold">T3</text><text x="260" y="352" font-size="10">k=3</text>
<text x="430" y="99" font-size="13" font-weight="bold">S1</text><text x="430" y="112" font-size="10">k=3</text>
<text x="430" y="209" font-size="13" font-weight="bold">S2</text><text x="430" y="222" font-size="10">k=2</text>
<text x="430" y="319" font-size="13" font-weight="bold">S3</text><text x="430" y="332" font-size="10">k=3</text>
<text x="630" y="209" font-size="13" font-weight="bold">OEM</text><text x="630" y="222" font-size="10">k=4</text>
</g>
<text x="20" y="438" font-family="Arial, sans-serif" font-size="11" fill="#444444">Solid arrow: tier-adjacent supply flow | Dashed red: tier-skipping flow | k = undirected degree | Orange: highest-betweenness node</text>
</svg>

### Network Density

#### Definition and Formulae

Density is the fraction of possible edges that are present.

For a directed graph without self-loops:

$$D_{dir}=\frac{|E|}{|V|(|V|-1)}$$

For an undirected graph:

$$D_{und}=\frac{2|E|}{|V|(|V|-1)}$$

For undirected graphs, density relates to average degree $\langle k\rangle=\frac{2|E|}{|V|}$ as:

$$D_{und}=\frac{\langle k\rangle}{|V|-1}$$

This relation explains why density falls as a network grows when each firm keeps a roughly fixed number of partners. Average degree is therefore the better statistic for comparing networks of different sizes.

**Example: density of the worked network**

With $n=9$ and $m=13$:

- Directed density: $\frac{13}{9\cdot 8}=\frac{13}{72}\approx 0.181$
- Undirected density, with directions collapsed (no reciprocal pairs here): $\frac{2\cdot 13}{9\cdot 8}=\frac{13}{36}\approx 0.361$
- Average degree: $\frac{26}{9}\approx 2.89$

These values differ by a factor of two because the denominators count ordered versus unordered pairs. A report that gives "density = 0.36" without saying which definition it uses is ambiguous.

#### Tier-Aware Density

In a tiered network, most node pairs cannot be linked. A Tier-3 raw-material source has no reason to buy from the focal firm, and the graph is typically acyclic, so backward edges are structurally absent. Raw density therefore understates how well-connected the network is relative to what is feasible.

Let $n_t$ be the number of nodes in tier $t$, with larger $t$ meaning more upstream. Two tier-aware definitions are:

$$D_{a\to b}=\frac{|E_{a\to b}|}{n_a\,n_b}$$



$$D_{ff}=\frac{|E|}{\sum_{a>b} n_a n_b}$$

- $D_{a\to b}$ is the inter-tier density from tier $a$ to tier $b$.
- $D_{ff}$ is the forward-feasible density: edges present divided by all ordered pairs that point from a more upstream tier to a less upstream tier.

**Example: tier-aware density of the worked network**

Tier sizes are $n_3=2$, $n_2=3$, $n_1=3$, $n_0=1$. The forward-feasible pair count is $6+6+2+9+3+3=29$, so $D_{ff}=\frac{13}{29}\approx 0.448$.

| Upstream → Downstream | Edges present | Possible | Density |
| --- | --- | --- | --- |
| Tier 3 → Tier 2 | 4 | 6 | 0.667 |
| Tier 3 → Tier 1 | 0 | 6 | 0.000 |
| Tier 3 → Tier 0 | 0 | 2 | 0.000 |
| Tier 2 → Tier 1 | 5 | 9 | 0.556 |
| Tier 2 → Tier 0 (tier-skipping) | 1 | 3 | 0.333 |
| Tier 1 → Tier 0 | 3 | 3 | 1.000 |

The adjacent-tier edges number 12 out of 18 possible adjacent-tier pairs (density $0.667$), and the single tier-skipping edge accounts for the remaining link. Tier 1 is fully connected to the focal firm, which is typical when the focal firm tracks its direct suppliers completely. Density falls and visibility degrades further upstream.

**Intra-tier (lateral) density** counts links between nodes of the same tier, for example Tier-1 suppliers co-developing a component. It is zero in the example. In real networks it is a marker of horizontal collaboration or competition.

#### Related Density-Type Indicators

**Sourcing breadth.** The number of suppliers of a node is its in-degree. Two derived ratios are common:

- **Multi-sourcing ratio:** the share of purchasing nodes with in-degree of at least 2.
- **Sole-source ratio:** the share with in-degree exactly 1.

In the example, 4 of the 7 purchasing nodes (OEM, S1, S3, T2) are multi-sourced (ratio $0.571$). The sole-sourced nodes are T1, T3, and S2 (ratio $0.429$).

**Supplier overlap.** Two buyers with the same upstream suppliers share hidden risk even when each looks multi-sourced. The Jaccard overlap of supplier sets $N^{-}(i)$ and $N^{-}(j)$ is:

$$J(i,j)=\frac{|N^{-}(i)\cap N^{-}(j)|}{|N^{-}(i)\cup N^{-}(j)|}$$

In the example, S1 has suppliers $\{T1,T2\}$, S2 has $\{T2\}$, and S3 has $\{T2,T3\}$. This gives $J(S1,S2)=\frac{1}{2}$, $J(S2,S3)=\frac{1}{2}$, and $J(S1,S3)=\frac{1}{3}$. All three Tier-1 suppliers share Tier-2 supplier T2, a dependency invisible to a Tier-1-only view.

**Bipartite density.** For a supplier-to-part (or supplier-to-site) network with two node classes $U$ and $W$:

$$D_{bip}=\frac{|E|}{|U|\,|W|}$$

**Weighted density.** A common form divides total edge weight by the maximum possible weight. Definitions vary by source, so state the normalizer used.

#### Interpreting Density

| Aspect | Higher density | Lower density |
| --- | --- | --- |
| Redundancy | More alternative paths and suppliers | Fewer alternatives, more single points of failure |
| Disruption spread | Faster propagation of shocks and information | Contained, but harder to reroute |
| Coordination cost | More relationships to manage | Lower management overhead |
| Typical drivers | Multi-sourcing strategies, shared sub-tier suppliers | Lean or single-source strategies, vertical integration |

Density is not inherently good or bad. Higher density raises redundancy and also raises the number of channels through which a shock can propagate.

**Caveats:**

- Large empirical supply networks are generally reported as sparse (density far below 1) with heavy-tailed degree distributions, so density alone discriminates poorly between them.
- Measured density depends on data coverage. Visibility beyond Tier 1 is usually incomplete, so upstream density may be underestimated [Inference].
- Snapshots hide change. Density can shift as sourcing strategies change, so time-stamped snapshots are more informative than a single value.

### Degree Measures

Degree measures count a node's direct relationships. In a supply network the direction carries meaning:

- **In-degree** $k_i^{in}$: the number of suppliers (sourcing breadth, substitutability).
- **Out-degree** $k_i^{out}$: the number of customers (market reach, and the number of buyers exposed if this node fails).
- **Total degree** $k_i=k_i^{in}+k_i^{out}$.
- **Strength** $s_i=\sum_j w_{ij}$: the weighted version using spend, volume, or capacity.

**Example: degrees of the worked network**

| Node | In-degree | Out-degree | Total degree |
| --- | --- | --- | --- |
| R1 | 0 | 2 | 2 |
| R2 | 0 | 2 | 2 |
| T1 | 1 | 1 | 2 |
| T2 | 2 | 3 | 5 |
| T3 | 1 | 2 | 3 |
| S1 | 2 | 1 | 3 |
| S2 | 1 | 1 | 2 |
| S3 | 2 | 1 | 3 |
| OEM | 4 | 0 | 4 |

The sorted degree sequence is $[2,2,2,2,3,3,3,4,5]$ and the degrees sum to $26=2m$. The mean degree is $2.89$, the second moment is $\langle k^2\rangle=\frac{84}{9}\approx 9.33$, and the heterogeneity ratio is $\frac{\langle k^2\rangle}{\langle k\rangle}\approx 3.23$.

**Degree heterogeneity.** A high ratio $\langle k^2\rangle/\langle k\rangle$ signals hubs. For large random networks with a given degree sequence, a giant connected component exists when the ratio exceeds 2 (the Molloy–Reed criterion). The critical fraction of randomly removed nodes beyond which the giant component collapses is approximately:

$$f_c=1-\frac{1}{\kappa_0-1},\qquad \kappa_0=\frac{\langle k^2\rangle}{\langle k\rangle}$$

These are asymptotic results for large networks. They are not meaningful for a nine-node illustration.

**Supply-chain reading:**

- High-out-degree upstream nodes are systemic-risk candidates, because one failure reaches many customers. T2 has out-degree 3.
- High-in-degree nodes have resilience through breadth, but also coordination burden. The OEM has in-degree 4.
- Low-in-degree intermediate nodes (T1, T3, S2) are sole-sourced and have no sourcing alternatives.

### Centrality

Centrality assigns each node a score reflecting its structural importance. Different measures encode different assumptions about how things move through the network. Freeman's classical triad (degree, closeness, betweenness) captures connectedness, proximity, and brokerage. Borgatti's flow-based analysis argues that a measure is meaningful only if it matches the actual flow process.

#### Choosing a Measure: The Flow Model Matters

| Flow process | Characteristics | Suitable measures |
| --- | --- | --- |
| Physical goods | Moves along a path, not duplicated, follows sourcing routes | Directed betweenness, path share, max-flow-based measures |
| Information | Can be copied and broadcast to many nodes | Closeness, degree, eigenvector-type measures |
| Risk or disruption contagion | Propagates along dependency edges, can spread in parallel | Out-degree, Katz, PageRank-type, cascade simulation |
| Money | Transferred, but with settlement terms | Weighted degree/strength, flow-based measures |

#### Degree Centrality

$$C_D(i)=\frac{k_i}{n-1}$$

It is the cheapest measure and a good first screen for hubs. In the example, T2 scores $\frac{5}{8}=0.625$ and the OEM scores $0.5$.

#### Closeness and Harmonic Centrality

Closeness is the inverse of a node's average distance to all others:

$$C_C(i)=\frac{n-1}{\sum_{j\neq i}d(i,j)}$$

Harmonic centrality is a variant that remains well-defined on disconnected graphs:

$$C_H(i)=\sum_{j\neq i}\frac{1}{d(i,j)}$$

In supply networks, closeness approximates how quickly information, or a shock, reaches the rest of the network from a node. For weighted networks, convert strength to distance (for example $d_{ij}=1/w_{ij}$) so that strong ties count as short.

#### Betweenness Centrality

Betweenness counts how often a node lies on shortest paths between other nodes:

$$C_B(i)=\sum_{s\neq i\neq t}\frac{\sigma_{st}(i)}{\sigma_{st}}$$

Here $\sigma_{st}$ is the number of shortest paths from $s$ to $t$, and $\sigma_{st}(i)$ is the number of those that pass through $i$. The usual normalization divides by $\frac{(n-1)(n-2)}{2}$ for undirected graphs and by $(n-1)(n-2)$ for directed graphs.

**The undirected-betweenness pitfall.** If the supply graph is collapsed to undirected, a downstream node that many suppliers feed appears as a bridge between those suppliers, even though goods never flow from one supplier through the focal firm to another. In the worked example, undirected betweenness gives the OEM and S1 the same normalized value ($0.185$). Directed betweenness gives the OEM zero, which matches reality: it is a sink, not a conduit. For goods flow, always use direction-respecting measures.

#### Source-to-Focal Path Share

A supply-specific alternative counts the fraction of source-to-focal paths that traverse each node. Let $P$ be the set of simple directed paths from raw-material sources to the focal firm:

$$C_{R\to F}(v)=\frac{|\{p\in P: v\in p\}|}{|P|}$$

This is a flow-specific betweenness that restricts attention to the flows that matter (raw source to focal firm) instead of all node pairs.

**Example: path share in the worked network**

There are 9 simple paths from {R1, R2} to the OEM. T2 lies on 6 of them.

| Node | Paths through node | Path share |
| --- | --- | --- |
| T2 | 6 / 9 | 0.667 |
| S1 | 3 / 9 | 0.333 |
| S3 | 3 / 9 | 0.333 |
| T3 | 2 / 9 | 0.222 |
| S2 | 2 / 9 | 0.222 |
| T1 | 1 / 9 | 0.111 |

Path share counts simple paths, not shortest paths, and treats all paths as equally important. Capacity weighting or flow-based measures refine it.

#### Eigenvector, Katz, and PageRank

These measures give high scores to nodes connected to other high-scoring nodes.

Eigenvector centrality solves:

$$Ax=\lambda_{1}x$$

Here $\lambda_1$ is the largest eigenvalue of $A$ and $x$ the corresponding eigenvector.

Katz centrality adds a baseline score and attenuates longer walks:

$$x_i=\alpha\sum_j a_{ji}x_j+\beta,\qquad \alpha<\frac{1}{\lambda_{max}}$$

PageRank adds a damping factor $d$ (commonly 0.85) and splits each node's score over its out-edges:

$$PR(i)=\frac{1-d}{n}+d\sum_{j\to i}\frac{PR(j)}{k_j^{out}}$$

**Acyclicity caveat.** In a strictly acyclic directed graph, the adjacency matrix is nilpotent (all eigenvalues are zero), so directed eigenvector centrality is degenerate. Use the undirected version, Katz, or PageRank instead. Direction also changes meaning: PageRank on supplier→customer edges rewards downstream accumulation, which is why the OEM scores highest in the example. PageRank on the reversed graph instead rewards upstream suppliers that feed many or important customers.

#### Structural Holes: Effective Size and Constraint

Burt's measures describe brokerage. A node that links otherwise unconnected partners has high effective size and low constraint. Constraint is:

$$c_i=\sum_{j\neq i}\left(p_{ij}+\sum_{q\neq i,j}p_{iq}p_{qj}\right)^2$$

where $p_{ij}$ is the share of node $i$'s relational investment in $j$. In the example (undirected, unweighted), T2 has effective size $5.0$ and the lowest constraint ($0.200$), consistent with its hub-and-broker position. The OEM has effective size $3.5$ and constraint $0.347$.

#### Centralization

Freeman's degree centralization measures how unequally centrality is distributed across the network:

$$C_D=\frac{\sum_{i}(k_{max}-k_i)}{(n-1)(n-2)}$$

It is 1 for a star and 0 when all nodes have equal degree. In the example, $\sum_i(5-k_i)=19$, so $C_D=\frac{19}{56}\approx 0.339$. This indicates moderate concentration around T2.

#### Master Comparison Table

Values are for the worked network (undirected for degree, closeness, undirected betweenness, and eigenvector; directed for directed betweenness and PageRank):

| Node | Tier | Degree | Closeness | Betweenness (undirected) | Betweenness (directed) | Eigenvector | PageRank |
| --- | --- | --- | --- | --- | --- | --- | --- |
| R1 | 3 | 0.250 | 0.500 | 0.060 | 0.000 | 0.202 | 0.050 |
| R2 | 3 | 0.250 | 0.533 | 0.036 | 0.000 | 0.256 | 0.050 |
| T1 | 2 | 0.250 | 0.444 | 0.027 | 0.013 | 0.171 | 0.071 |
| T2 | 2 | 0.625 | 0.727 | 0.414 | 0.103 | 0.466 | 0.092 |
| T3 | 2 | 0.375 | 0.533 | 0.054 | 0.027 | 0.341 | 0.071 |
| S1 | 1 | 0.375 | 0.615 | 0.185 | 0.033 | 0.338 | 0.136 |
| S2 | 1 | 0.250 | 0.533 | 0.021 | 0.010 | 0.283 | 0.076 |
| S3 | 1 | 0.375 | 0.571 | 0.057 | 0.010 | 0.392 | 0.106 |
| OEM | 0 | 0.500 | 0.615 | 0.185 | 0.000 | 0.429 | 0.350 |

T2 ranks first on every measure except PageRank, where the OEM's sink position dominates. This shows how the choice of measure can change the ranking even in a small network. A Tier-2 node outranking every Tier-1 supplier is typical of hidden concentration that a Tier-1-only view would miss.

#### Weighted and Criticality-Adjusted Centrality

Topology alone ignores how much each link matters. Common adaptations:

- Weight edges by spend, volume, or share-of-wallet, and use strength in place of degree.
- Use capacity-aware flow centrality (see the max-flow discussion in the connectivity section).
- Combine structural scores with business attributes into a composite criticality index. An illustrative form is:

$$CI_i=\alpha\,C_{R\to F}(i)+\beta\,\text{SoleSourceDependents}(i)+\gamma\,\text{SpendShare}(i)$$

The weights $\alpha,\beta,\gamma$ and the choice of terms are organization-specific rather than standardized [Inference: this composite is a design pattern, not an established benchmark formula].

### Connectivity

Connectivity describes whether and how robustly nodes can reach each other, and what happens when nodes or links are removed.

#### Paths, Distance, and Diameter

- The **geodesic distance** $d(i,j)$ is the length of the shortest path.
- The **diameter** is the largest geodesic distance in the network.
- The **average path length** is the mean distance over all connected pairs.

In the worked network (undirected view), the diameter is 3 and the average path length is $1.806$. A tier-skipping edge shortens upstream-to-focal distance. R2 reaches the OEM in 2 steps via T3, although tier-wise R2 sits at Tier 3.

#### Components

- A **weakly connected component** is a maximal set of nodes connected when edge directions are ignored.
- A **strongly connected component** is a maximal set in which every node can reach every other along directed edges.

A pure supply DAG has every node as its own strongly connected component. Cycles arise from reverse logistics, closed-loop recycling, reciprocal trade, or intra-group transfers, and they create non-trivial strongly connected components. The worked network is weakly connected, acyclic, and not strongly connected.

#### Vertex and Edge Connectivity

- **Vertex connectivity** $\kappa(G)$ is the minimum number of nodes whose removal disconnects the graph.
- **Edge connectivity** $\lambda(G)$ is the minimum number of edges whose removal disconnects it.
- **Whitney's inequality:** $\kappa(G)\le\lambda(G)\le\delta(G)$, where $\delta(G)$ is the minimum degree.
- **Menger's theorem:** the minimum number of nodes separating two non-adjacent nodes $s$ and $t$ equals the maximum number of internally node-disjoint $s$–$t$ paths.

**Example: connectivity of the worked network**

In the undirected view, $\kappa=\lambda=\delta=2$. There are no articulation points and no bridges, so no single node or link failure disconnects the network. Pairwise, R1 and R2 each have two node-disjoint paths to the OEM, but T1 has only one, because its only outgoing link goes to S1.

An **articulation point** (cut vertex) is a node whose removal increases the number of components. A **bridge** is an edge with the same property. Both are single points of failure for connectivity.

#### Directed Functional Connectivity

Undirected connectivity can be misleading for supply. A node remains "connected" to the network through its customers even when all of its suppliers are gone. A more relevant question is: after a failure, which nodes can still receive supply from the raw-material sources?

Define the supplied set after removing a node set $X$ as the set of nodes reachable by directed paths from the raw sources in $G\setminus X$. Nodes outside it are starved.

**Example: single-node removal**

| Removed node | Starved nodes | Raw→OEM paths remaining (of 9) |
| --- | --- | --- |
| T1 | none | 8 |
| T2 | S2 | 3 |
| T3 | none | 7 |
| S1 | none | 6 |
| S2 | none | 7 |
| S3 | none | 6 |

Removing T2 leaves the undirected graph connected, yet S2 is cut off from all upstream supply because T2 is its only supplier. Path count falls from 9 to 3. This is the discrepancy between topological and functional connectivity. Removing T2, S1, and T3 in sequence (a targeted attack in directed-betweenness order) leaves the OEM unsupplied.

#### Capacity-Aware Connectivity: Max-Flow and Min-Cut

Counting paths ignores capacity. Model each intermediate node with a throughput capacity (via node splitting) and add a super-source connected to the raw sources. The maximum flow $\phi$ from source to focal firm is the largest volume the network can deliver. By the max-flow min-cut theorem, $\phi$ equals the capacity of the minimum cut, which identifies the bottleneck.

**Example: bottleneck in the worked network**

With unit capacity on every intermediate node, the maximum flow to the OEM is 3, limited by the Tier-2 cut {T1, T2, T3}. If T2 is given capacity 2, the maximum flow rises to 4. Even though the focal firm has four incoming links, the tier-level cut is the binding constraint.

#### Algebraic Connectivity

For an undirected graph with Laplacian $L=D-A$ (where $D$ is the diagonal degree matrix), the second-smallest eigenvalue $\lambda_2(L)$ is the algebraic connectivity (Fiedler value).

- $\lambda_2>0$ if and only if the graph is connected.
- For non-complete graphs, $\lambda_2\le\kappa(G)$.
- Larger values indicate a network that is harder to split into separate parts.

For the worked network, $\lambda_2\approx 0.843$.

#### Clustering, Assortativity, and Cores

**Clustering coefficient.** The local clustering of node $i$ is:

$$C_i=\frac{2T_i}{k_i(k_i-1)}$$

where $T_i$ is the number of triangles through $i$. In tiered networks triangles typically come from tier-skipping or shared suppliers. In the example only T3 ($0.333$), S3 ($0.333$), and the OEM ($0.167$) have non-zero clustering, and the average is $0.093$.

**Degree assortativity.** This is the Pearson correlation between the degrees at the two ends of an edge. Negative values mean hubs link to low-degree nodes, which is common in hub-and-spoke supplier structures. Empirical values vary by dataset. The worked network gives $r\approx -0.437$.

**k-core decomposition.** The $k$-core is the maximal subgraph in which every node has degree at least $k$. Nodes in high cores form a densely interlinked backbone, and low-core nodes are peripheral. In the worked network all nodes are in the 2-core.

#### Robustness: Random Failure Versus Targeted Attack

- **Percolation view:** remove a fraction $q$ of nodes and track the size of the largest connected component $S(q)$. A sharp drop at a critical fraction indicates fragility.
- **Heavy-tailed degree distributions** tend to tolerate random failures but are vulnerable to targeted removal of hubs (Albert, Jeong, and Barabási reported this for scale-free networks).
- **Cascade models** such as the Motter–Lai load-redistribution model assign each node a capacity proportional to its initial load and track overload failures. For supply networks, an analogue treats a node's capacity as its ability to absorb rerouted orders.

A standard resilience protocol is:

1. Choose a removal strategy: random, degree-ranked, directed-betweenness-ranked, or tier-targeted.
2. Remove nodes one at a time or in batches.
3. After each step, measure the supplied fraction of nodes, whether the focal firm is still supplied, remaining path count, and max-flow.
4. Compare strategies. A large gap between targeted and random curves indicates hub dependence.

### Analysis Workflow

```mermaid
flowchart LR
    A["Collect supplier-customer data"] --> B["Build tiered directed graph"]
    B --> C["Assign tiers and weights"]
    C --> D["Density: overall, tier-pair, multi-sourcing"]
    C --> E["Centrality: degree, directed betweenness, path share"]
    C --> F["Connectivity: components, cuts, reachability"]
    D --> G["Identify structural risk"]
    E --> G
    F --> G
    G --> H["Simulate removals and max-flow bottlenecks"]
    H --> I["Mitigation: dual-source, remap, buffer"]
    I --> J["Re-measure after changes"]
```

### Implementation

The following Python script (using NetworkX) reproduces every figure in this document. Results below were produced with NetworkX 3.6.1. Default parameters and numerical details (for example PageRank tolerance and dangling-node handling) may vary across library versions, so exact digits may differ.

```python
import random
from collections import Counter
from itertools import product
import networkx as nx

edges = [
    ("R1", "T1"), ("R1", "T2"), ("R2", "T2"), ("R2", "T3"),
    ("T1", "S1"), ("T2", "S1"), ("T2", "S2"), ("T2", "S3"), ("T3", "S3"),
    ("S1", "OEM"), ("S2", "OEM"), ("S3", "OEM"),
    ("T3", "OEM"),  # tier-skipping link
]
tier = {"OEM": 0, "S1": 1, "S2": 1, "S3": 1,
        "T1": 2, "T2": 2, "T3": 2, "R1": 3, "R2": 3}

G = nx.DiGraph(edges)                 # direction: supplier -> customer
nx.set_node_attributes(G, tier, "tier")
U = G.to_undirected()
n, m = G.number_of_nodes(), G.number_of_edges()

# ---- Density ----
print("n, m:", n, m)
print("directed density   :", round(nx.density(G), 4))
print("undirected density :", round(nx.density(U), 4))
print("average degree     :", round(2 * m / n, 3))

sizes = Counter(tier.values())
forward_feasible = sum(sizes[a] * sizes[b] for a in sizes for b in sizes if a > b)
print("forward-feasible density:", round(m / forward_feasible, 4), f"({m}/{forward_feasible})")

pair_edges = Counter((tier[u], tier[v]) for u, v in G.edges())
print("tier-pair densities (upstream tier -> downstream tier):")
for a in sorted(sizes, reverse=True):
    for b in sorted(sizes, reverse=True):
        if a > b:
            poss = sizes[a] * sizes[b]
            print(f"  T{a}->T{b}: {pair_edges[(a, b)]}/{poss} = {pair_edges[(a, b)] / poss:.3f}")

non_raw = [v for v in G if G.in_degree(v) > 0]
multi = [v for v in non_raw if G.in_degree(v) >= 2]
print("multi-sourced:", sorted(multi), f"{len(multi)}/{len(non_raw)}")
print("sole-sourced :", sorted(set(non_raw) - set(multi)))

# ---- Degree ----
degs = dict(U.degree())
k_mean = sum(degs.values()) / n
k2_mean = sum(k * k for k in degs.values()) / n
print("degree sequence:", sorted(degs.values()))
print("<k>, <k^2>, <k^2>/<k>:", round(k_mean, 3), round(k2_mean, 3), round(k2_mean / k_mean, 3))
kmax = max(degs.values())
print("Freeman degree centralization:", round(sum(kmax - k for k in degs.values()) / ((n - 1) * (n - 2)), 3))

# ---- Centrality ----
cd = nx.degree_centrality(U)
cc = nx.closeness_centrality(U)
cb_u = nx.betweenness_centrality(U)
cb_d = nx.betweenness_centrality(G)
ev = nx.eigenvector_centrality(U, max_iter=1000)
pr = nx.pagerank(G)
print(f"{'node':<5}{'deg':>7}{'close':>7}{'bet_u':>7}{'bet_d':>7}{'eig':>7}{'PR':>7}")
for v in sorted(G, key=lambda x: (tier[x], x), reverse=True):
    print(f"{v:<5}{cd[v]:>7.3f}{cc[v]:>7.3f}{cb_u[v]:>7.3f}{cb_d[v]:>7.3f}{ev[v]:>7.3f}{pr[v]:>7.3f}")

# source-to-focal path share
raw = [v for v in G if G.in_degree(v) == 0]
paths = [p for r in raw for p in nx.all_simple_paths(G, r, "OEM")]
print("raw->OEM simple paths:", len(paths))
for v in sorted(set(G) - set(raw) - {"OEM"}):
    c = sum(v in p for p in paths)
    print(f"  path share {v}: {c}/{len(paths)} = {c / len(paths):.3f}")

# ---- Connectivity ----
print("weakly connected :", nx.is_weakly_connected(G))
print("strongly connected:", nx.is_strongly_connected(G), "| is DAG:", nx.is_directed_acyclic_graph(G))
print("diameter, avg path length:", nx.diameter(U), round(nx.average_shortest_path_length(U), 3))
print("node connectivity, edge connectivity, min degree:",
      nx.node_connectivity(U), nx.edge_connectivity(U), min(degs.values()))
print("articulation points:", list(nx.articulation_points(U)), "| bridges:", list(nx.bridges(U)))
print("algebraic connectivity:", round(nx.algebraic_connectivity(U), 4))
print("avg clustering:", round(nx.average_clustering(U), 4))
print("degree assortativity:", round(nx.degree_assortativity_coefficient(U), 3))

# ---- Removal impact (functional connectivity) ----
def supplied_set(H):
    reach = set()
    for r in raw:
        if r in H:
            reach |= nx.descendants(H, r) | {r}
    return reach

print("single-node removal impact:")
for v in sorted(set(G) - set(raw) - {"OEM"}):
    H = G.copy(); H.remove_node(v)
    starved = sorted(set(H) - supplied_set(H))
    left = sum(1 for r in raw for _ in nx.all_simple_paths(H, r, "OEM"))
    print(f"  remove {v}: starved={starved}, raw->OEM paths left={left}/{len(paths)}")

# ---- Node-capacity max-flow (node splitting) ----
def max_flow_with_node_caps(G, sources, sink, cap):
    F = nx.DiGraph()
    for v in G:
        F.add_edge((v, "in"), (v, "out"), capacity=cap.get(v, float("inf")))
    for u, v in G.edges():
        F.add_edge((u, "out"), (v, "in"))     # no capacity attribute = unbounded
    for s in sources:
        F.add_edge("SRC", (s, "in"))
    return nx.maximum_flow_value(F, "SRC", (sink, "out"))

unit = {v: 1 for v in G if v not in raw and v != "OEM"}
print("max flow, unit node capacity (all):", max_flow_with_node_caps(G, raw, "OEM", unit))
cap2 = dict(unit); cap2["T2"] = 2
print("max flow, T2 capacity=2:", max_flow_with_node_caps(G, raw, "OEM", cap2))

# ---- Targeted removal in directed-betweenness order ----
def focal_supply_fraction(H):
    sup = supplied_set(H)
    return len(sup & set(H)) / len(H) if "OEM" in sup else 0.0

order_b = sorted(set(G) - set(raw) - {"OEM"}, key=lambda v: cb_d[v], reverse=True)
H = G.copy()
print("targeted (directed betweenness) removal:")
for i, v in enumerate(order_b[:3], 1):
    H.remove_node(v)
    print(f"  after removing {order_b[:i]}: OEM supplied={'OEM' in supplied_set(H)}, "
          f"supplied fraction={focal_supply_fraction(H):.3f}")
```

**Output**

```text
n, m: 9 13
directed density   : 0.1806
undirected density : 0.3611
average degree     : 2.889
forward-feasible density: 0.4483 (13/29)
tier-pair densities (upstream tier -> downstream tier):
  T3->T2: 4/6 = 0.667
  T3->T1: 0/6 = 0.000
  T3->T0: 0/2 = 0.000
  T2->T1: 5/9 = 0.556
  T2->T0: 1/3 = 0.333
  T1->T0: 3/3 = 1.000
multi-sourced: ['OEM', 'S1', 'S3', 'T2'] 4/7
sole-sourced : ['S2', 'T1', 'T3']
degree sequence: [2, 2, 2, 2, 3, 3, 3, 4, 5]
<k>, <k^2>, <k^2>/<k>: 2.889 9.333 3.231
Freeman degree centralization: 0.339
node     deg  close  bet_u  bet_d    eig     PR
R2     0.250  0.533  0.036  0.000  0.256  0.050
R1     0.250  0.500  0.060  0.000  0.202  0.050
T3     0.375  0.533  0.054  0.027  0.341  0.071
T2     0.625  0.727  0.414  0.103  0.466  0.092
T1     0.250  0.444  0.027  0.013  0.171  0.071
S3     0.375  0.571  0.057  0.010  0.392  0.106
S2     0.250  0.533  0.021  0.010  0.283  0.076
S1     0.375  0.615  0.185  0.033  0.338  0.136
OEM    0.500  0.615  0.185  0.000  0.429  0.350
raw->OEM simple paths: 9
  path share S1: 3/9 = 0.333
  path share S2: 2/9 = 0.222
  path share S3: 3/9 = 0.333
  path share T1: 1/9 = 0.111
  path share T2: 6/9 = 0.667
  path share T3: 2/9 = 0.222
weakly connected : True
strongly connected: False | is DAG: True
diameter, avg path length: 3 1.806
node connectivity, edge connectivity, min degree: 2 2 2
articulation points: [] | bridges: []
algebraic connectivity: 0.8432
avg clustering: 0.0926
degree assortativity: -0.437
single-node removal impact:
  remove S1: starved=[], raw->OEM paths left=6/9
  remove S2: starved=[], raw->OEM paths left=7/9
  remove S3: starved=[], raw->OEM paths left=6/9
  remove T1: starved=[], raw->OEM paths left=8/9
  remove T2: starved=['S2'], raw->OEM paths left=3/9
  remove T3: starved=[], raw->OEM paths left=7/9
max flow, unit node capacity (all): 3
max flow, T2 capacity=2: 4
targeted (directed betweenness) removal:
  after removing ['T2']: OEM supplied=True, supplied fraction=0.875
  after removing ['T2', 'S1']: OEM supplied=True, supplied fraction=0.857
  after removing ['T2', 'S1', 'T3']: OEM supplied=False, supplied fraction=0.000
```

The script imports `random` and `product`, which are unused here; they are included only as scaffolding for extending the script with randomized removal and combinatorial scenario sweeps.

### Metric-to-Decision Guide

| Metric | Question answered | Supply-chain reading | Typical action |
| --- | --- | --- | --- |
| Directed density / average degree | How interlinked is the network? | Overall redundancy versus coordination cost | Benchmark over time or against peers of similar size |
| Tier-pair density | Where are the sparse layers? | Weak upstream visibility or low redundancy in a tier | Target mapping effort or dual-sourcing at the sparse tier |
| Multi-sourcing / sole-source ratio | How many nodes lack alternatives? | Substitutability | Qualify second sources for sole-sourced nodes |
| Supplier overlap (Jaccard) | Do "different" suppliers share inputs? | Hidden concentration | Diversify shared sub-tier suppliers |
| Out-degree | How many customers does a node feed? | Systemic exposure | Prioritize monitoring of high out-degree upstream nodes |
| Directed betweenness / path share | Which nodes carry the most flow? | Bottleneck candidates | Buffer inventory, add parallel capacity |
| Closeness | How quickly does a node reach others? | Speed of information or disruption spread | Place monitoring and alerting at central nodes |
| Eigenvector / Katz / PageRank | Who is connected to important nodes? | Influence and indirect exposure | Assess second-order dependencies |
| Constraint / effective size | Who brokers otherwise unconnected partners? | Dependence on intermediaries | Reduce reliance on single brokers |
| $\kappa$, $\lambda$, articulation points | How many failures disconnect the network? | Topological fragility | Remove single points of failure |
| Starved set / reachability | Who loses supply after a failure? | Functional dependency | Run scenario analysis per critical node |
| Max-flow / min-cut | What is the deliverable volume? | Tier-level capacity bottleneck | Expand capacity at the cut |
| Algebraic connectivity | How hard is the network to split? | Overall cohesion | Track as a summary robustness index |

### Common Pitfalls

- **Ignoring direction.** Undirected metrics can credit sinks with brokerage and hide sole-source dependency.
- **Treating tiers as fixed labels.** Tier-skipping and multi-product firms blur tiers, so state the definition used.
- **Incomplete upstream data.** Metrics computed on a partially mapped network are biased, typically underestimating upstream density and hidden hubs [Inference].
- **Comparing raw density across sizes.** Use average degree or tier-pair densities.
- **Equating degree with criticality.** A low-degree node can be critical if it is the sole link to a downstream node, as T1 and S2 illustrate in the worked network.
- **Aggregation masking.** Firm-level graphs can hide shared facilities, ports, or regions. Add a facility or location layer.
- **Static snapshots.** Networks change as sourcing decisions change, so compare snapshots over time.
- **Unweighted analysis of weighted reality.** A binary edge from a 2%-of-spend supplier and one from a 60%-of-spend supplier are not equivalent.
- **Over-interpreting small examples.** Asymptotic criteria (Molloy–Reed, critical removal fractions) apply to large networks, not to illustrative small ones.

**Conclusion**

Density, centrality, and connectivity answer three complementary questions about a tiered supply network: how interlinked it is, which nodes matter most structurally, and how well it holds together under failure. In the worked network, undirected metrics label the network robust (no articulation points, $\kappa=2$), yet directed and flow-aware analysis shows that T2 carries two-thirds of source-to-focal paths, solely feeds S2, and sits in a Tier-2 cut that caps deliverable volume at 3 units. Reliable assessment therefore combines tier-aware density, flow-respecting centrality, and functional (directed, capacity-aware) connectivity, with a clear statement of definitions and data coverage.

**Related Topics**

- Degree distributions and scale-free structure in supply networks
- Tier visibility and sub-tier mapping methods
- Multiplex and multilayer supply networks (material, information, financial)
- Geographic and facility-level dependency graphs (shared ports, plants, regions)
- Cascading failure and disruption propagation models
- Supply network resilience simulation and stress testing
- Core-periphery and community structure in supplier networks
- Temporal and evolving supply networks
- Single-source, dual-source, and multi-source strategy design
- Supplier risk scoring using network metrics

**Further Reading** (verify citation details before formal use)

- Freeman, L. C. (1978). Centrality in social networks: Conceptual clarification.
- Borgatti, S. P. (2005). Centrality and network flow.
- Burt, R. S. (1992). Structural Holes.
- Albert, R., Jeong, H., Barabási, A.-L. (2000). Error and attack tolerance of complex networks.
- Motter, A. E., Lai, Y.-C. (2002). Cascade-based attacks on complex networks.
- Kim, Y., Choi, T. Y., Yan, T., Dooley, K. (2011). Structural investigation of supply networks: A social network analysis approach.