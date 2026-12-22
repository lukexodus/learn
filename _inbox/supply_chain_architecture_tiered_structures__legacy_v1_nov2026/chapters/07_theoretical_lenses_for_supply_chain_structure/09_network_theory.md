## Network Theory


### Overview

**Network theory** is the mathematical and empirical study of systems represented as graphs: sets of entities (nodes) connected by relationships (edges). Applied to supply chains, nodes are firms, plants, warehouses, ports, or products, and edges are material, information, or financial flows between them.

The network lens replaces the picture of a linear "chain" (supplier → manufacturer → distributor → customer) with a **supply network**. In a supply network:

- Firms have multiple suppliers and multiple customers.
- The same firm can appear at several positions simultaneously.
- Indirect, many-hop dependencies determine system behavior.

This lens matters most for **tiered structures**. A **tier** is a supplier's position relative to a focal firm:

- **Tier-1**: suppliers that sell directly to the focal firm.
- **Tier-2**: suppliers of Tier-1 suppliers.
- **Tier-n**: the same relation repeated $n$ links upstream.

In network terms, a tier is not an intrinsic property of a firm. It is a **relational property**, a function of path distance from a chosen focal node.

**Key Points**

- A supply chain is a special case of a supply network, namely a path graph.
- Tier labels depend on the observer (the focal firm), so the same firm can be Tier-1 for one buyer and Tier-3 for another.
- Network theory supplies measurable quantities (centrality, density, path length, clustering, robustness thresholds) for properties that supply chain practitioners otherwise describe qualitatively (complexity, criticality, concentration, visibility).

### Formal Foundations

#### Graph Definition

A supply network is a graph $G=(V,E)$ where $V$ is the set of nodes and $E\subseteq V\times V$ is the set of edges.

| Graph type | Definition | Supply chain use |
| --- | --- | --- |
| Undirected | Edge $\{i,j\}$ has no direction | Relationship or collaboration ties |
| Directed | Edge $(i,j)$ means flow from $i$ to $j$ | Material flow (supplier → buyer) |
| Weighted | Each edge has weight $w_{ij}$ | Spend, volume, share of input, lead time |
| Bipartite | Two node classes, edges only between classes | Firms ↔ components, plants ↔ products |
| Multilayer / multiplex | Several edge types over the same nodes | Material, information, and financial layers |
| Temporal | Edges have time stamps or validity windows | Supplier switching, seasonal sourcing |
| Directed acyclic graph (DAG) | Directed, no cycles | Idealized one-way tiered flow |

Real supply networks are rarely strict DAGs. Returns, remanufacturing, and reverse logistics create cycles, as do bilateral trade between firms and intra-group transfers.

#### Matrix Representation

The **adjacency matrix** $A$ has $A_{ij}=1$ if there is an edge from $i$ to $j$, and $0$ otherwise. In weighted form, $A_{ij}=w_{ij}$.

Tiered structure appears as a **block pattern**. If nodes are ordered by tier, a strictly layered network has non-zero entries only in the blocks linking adjacent tiers.

$$A=\begin{pmatrix}0&A_{3\to2}&0&0\\0&0&A_{2\to1}&0\\0&0&0&A_{1\to F}\\0&0&0&0\end{pmatrix}$$

Edges that skip tiers, such as a Tier-3 firm selling directly to the focal firm, appear as entries outside these blocks. They indicate that the tier labels are ambiguous for that node.

#### Fundamental Quantities

- **Degree** $k_i$: the number of edges at node $i$. In directed graphs, in-degree $k_i^{in}$ counts suppliers and out-degree $k_i^{out}$ counts customers.
- **Strength** $s_i=\sum_j w_{ij}$: the weighted analogue of degree.
- **Path**: a sequence of edges connecting two nodes.
- **Geodesic**: a shortest path, with length $d(i,j)$.
- **Connected component**: a maximal set of mutually reachable nodes.
- **Giant component**: a component containing a finite fraction of all nodes.

### Mapping Tiered Supply Structures onto Networks

#### Defining Tiers Computationally

For focal firm $F$ in a directed flow graph, two common definitions are:

$$\text{tier}_{short}(i)=d(i,F)\qquad\text{tier}_{long}(i)=\max_{p\in P(i,F)}|p|$$

where $P(i,F)$ is the set of directed paths from $i$ to $F$.

- The **shortest-path** definition gives each firm the closest tier at which it touches the focal firm.
- The **longest-path** definition is useful for lead-time analysis, because the longest path bounds the end-to-end time through the network.

A firm whose shortest and longest path lengths differ is a **multi-tier node**. Such firms are structurally important because they bridge tiers.

#### Structural Dimensions of a Supply Network

Lambert, Cooper, and Pagh (1998) described three structural dimensions that map directly onto graph properties:

| Dimension | Meaning | Graph analogue |
| --- | --- | --- |
| Horizontal structure | Number of tiers | Longest geodesic from the focal firm (eccentricity) |
| Vertical structure | Number of suppliers or customers per tier | Tier-wise degree and width |
| Horizontal position of the focal firm | Closeness to the source or to the end customer | Position along the flow direction |

Choi and Hong (2002) studied three automotive supply networks and analyzed structure through **complexity**, **formalization**, and **centralization**. These concepts are borrowed from organization theory and are close to graph notions of size and density, edge-type regularity, and centralization.

#### The Visibility Problem

Most firms observe only their Tier-1 relationships directly, so the observable graph is a small ego network of the real one. Mena, Humphries, and Choi (2013) discussed multi-tier supply chain management in this context. Sub-tier links must be inferred, disclosed by suppliers, or reconstructed from transaction data.

The consequence is a **hidden-hub** problem. Several apparently independent Tier-1 suppliers may depend on the same Tier-3 firm. Publicly reported examples include automotive microcontroller supply after the 2011 Tōhoku earthquake and hard disk drive supply after the 2011 Thailand floods.

**Key Points**

- Tier is relative to the observer and is not stable across focal firms.
- Skip-tier edges and multi-tier firms are normal in real networks.
- Depth of visibility (how many tiers are mapped) is a measurement parameter that biases every metric computed afterward.

### Structural Metrics

#### Network-Level Metrics

**Density** is the fraction of possible edges that exist:

$$\rho_{undirected}=\frac{2|E|}{|V|(|V|-1)}\qquad\rho_{directed}=\frac{|E|}{|V|(|V|-1)}$$

**Average path length** is the mean geodesic distance over reachable pairs:

$$L=\frac{1}{N(N-1)}\sum_{i\neq j}d(i,j)$$

**Diameter** is the largest geodesic distance. In a tiered network it is closely related to the number of tiers.

**Clustering coefficient** measures how often neighbors of a node are also neighbors of each other:

$$C_i=\frac{2T_i}{k_i(k_i-1)}$$

where $T_i$ is the number of triangles through node $i$. Strictly layered tiered networks have low clustering by construction, because edges connect adjacent tiers and few triangles form.

**Degree assortativity** $r$ is the Pearson correlation between the degrees at the two ends of an edge. A negative $r$ means high-degree hubs tend to connect to low-degree nodes, a pattern commonly reported for technological and production networks.

**Degree distribution** $P(k)$ is the probability that a random node has degree $k$. Heavy-tailed distributions imply the presence of hubs.

#### Node-Level Centrality

| Measure | Formula | Supply chain interpretation |
| --- | --- | --- |
| Degree | $C_D(i)=\dfrac{k_i}{N-1}$ | Number of direct partners, a proxy for exposure or influence |
| Closeness | $C_C(i)=\dfrac{N-1}{\sum_{j\neq i}d(i,j)}$ | How quickly a disruption or information reaches the rest of the network |
| Betweenness | $C_B(i)=\sum_{s\neq i\neq t}\dfrac{\sigma_{st}(i)}{\sigma_{st}}$ | Share of shortest flow paths passing through $i$, a proxy for bottleneck load |
| Eigenvector | $\lambda x_i=\sum_j A_{ij}x_j$ | Importance derived from importance of neighbors |
| PageRank | $PR(i)=\dfrac{1-\alpha}{N}+\alpha\sum_{j\to i}\dfrac{PR(j)}{k_j^{out}}$ | Importance in directed flow, discounting suppliers that serve many buyers |
| Articulation point | Node whose removal disconnects the graph | Structural single point of failure |

Here $\sigma_{st}$ is the number of shortest paths from $s$ to $t$, and $\sigma_{st}(i)$ is the number of those passing through $i$.

#### Concentration and Dependence Metrics

For a buyer $i$, let $w_{ji}$ be the spend or input volume from supplier $j$ and $s_i^{in}=\sum_j w_{ji}$ the total. The **Herfindahl–Hirschman concentration** of the buyer's supply base is

$$HHI_i=\sum_j\left(\frac{w_{ji}}{s_i^{in}}\right)^2$$

with $HHI_i=1$ for single sourcing and $HHI_i=1/k_i^{in}$ for perfectly even sourcing across $k_i^{in}$ suppliers.

**Core-periphery measures** such as $k$-core decomposition separate a densely interconnected core from sparsely linked peripheral suppliers. The $k$-core is the maximal subgraph in which every node has degree at least $k$.

**Key Points**

- Degree measures exposure, betweenness measures flow load, and articulation points measure strict connectivity dependence. These are different notions of "critical" and need not agree.
- For directed material flow, compute centralities on the directed graph. Undirected shortcuts can misrepresent who depends on whom.
- Weighted versions are generally more informative than binary ones, because a 2% input supplier and a 90% input supplier are not equivalent.

### Canonical Network Models

Generative models explain where observed structures might come from and provide null models for comparison.

| Model | Generative rule | Degree distribution | Clustering | Path length | Supply chain relevance |
| --- | --- | --- | --- | --- | --- |
| Erdős–Rényi random | Each pair linked with probability $p$ | Poisson, $\langle k\rangle=p(N-1)$ | Low, $\approx p$ | $\approx\ln N/\ln\langle k\rangle$ | Baseline null model |
| Watts–Strogatz small-world | Ring lattice with random rewiring | Narrow | High | Short | Regional clusters with a few long-distance links |
| Barabási–Albert scale-free | Growth plus preferential attachment, $\Pi(k_i)=k_i/\sum_jk_j$ | Power law $P(k)\sim k^{-\gamma}$, $\gamma=3$ | Low | Very short, $\sim\ln N/\ln\ln N$ | Hub suppliers, rich-get-richer sourcing |
| Core-periphery | Dense core, sparse periphery | Varies | High in core | Short via core | Platform or system integrators with long supplier tails |
| Layered / hierarchical | Edges only between adjacent tiers | Tier-dependent | Low | $\approx$ number of tiers | Idealized tiered supply structure |

Empirical studies of supply and production networks (for example Surana et al., 2005; Kim, Choi, Yan, and Dooley, 2011; Acemoglu et al., 2012) commonly report heavy-tailed degree distributions and hub-and-spoke structures. Exact power-law fits are statistically contested, and the generative mechanism is not settled [Inference: strategic and cost-driven sourcing decisions plausibly produce preferential-attachment-like growth].

**Key Points**

- Small-world structure means disturbances can cross the network in few hops, even when it looks locally clustered.
- Scale-free-like structure means a small number of firms carry a disproportionate share of connections.
- A strictly layered model is a useful planning abstraction but understates cross-tier links.

### Social Network and Organizational Perspectives

Network theory also covers relational structure between organizations, not only physical flows. Borgatti and Li (2009) set out how social network analysis applies in a supply chain context.

- **Strength of weak ties** (Granovetter, 1973): loosely connected partners can supply novel information and access that dense, redundant ties do not.
- **Structural holes** (Burt, 1992): a firm that bridges otherwise unconnected groups gains information and control advantages. In a supply network this is a broker, such as a distributor linking separate supplier and buyer clusters.
- **Embeddedness** (Gulati and others): repeated ties build trust and reduce monitoring cost, but can also lock firms into relationships.
- **Triads**: Choi and Hong (2002) emphasized that a focal firm's influence on relationships it is not directly part of (for example, between its Tier-1 supplier and that supplier's own supplier) shapes network behavior. Triadic structures are therefore a unit of analysis in tiered systems.
- **Complex adaptive systems view** (Choi, Dooley, and Rungtusanatham, 2001; Surana et al., 2005): supply networks self-organize through local decisions by autonomous firms, so global structure is emergent and only partly controllable.

### Dynamics on Networks

#### Flow Propagation in Input-Output Form

If firm $j$ requires $a_{ij}$ units of firm $i$'s output per unit of its own output, the technical coefficient matrix $A$ governs how final demand $d$ propagates upstream. Gross output $x$ solves

$$x=Ax+d\;\Rightarrow\;x=(I-A)^{-1}d=\left(I+A+A^2+\cdots\right)d$$

The power $A^m$ captures $m$-hop indirect requirements. The series converges when the spectral radius of $A$ is below $1$, which is why cyclical flows such as remanufacturing loops need care.

**Example**

Take three firms: Tier-2 supplier $T$, Tier-1 supplier $S$, and focal firm $F$. Let $a_{TS}=0.4$ (each unit of $S$ needs 0.4 units from $T$) and $a_{SF}=0.5$.

$$A=\begin{pmatrix}0&0.4&0\\0&0&0.5\\0&0&0\end{pmatrix},\qquad d=\begin{pmatrix}0\\0\\100\end{pmatrix}$$

```python
import numpy as np

A = np.array([[0, 0.4, 0],
              [0, 0,   0.5],
              [0, 0,   0]])
d = np.array([0, 0, 100])
x = np.linalg.solve(np.eye(3) - A, d)
print(x)
```

**Output**

```text
[ 20.  50. 100.]
```

A demand of 100 units at the focal firm requires 50 units from the Tier-1 supplier and $0.4\times0.5\times100=20$ units from the Tier-2 supplier. The Tier-2 requirement exists only through the two-hop term $A^2$.

#### Cascading Failure Models

A common abstraction is a **fractional-threshold cascade**. Let $f_j(t)\in\{0,1\}$ indicate whether firm $j$ has failed at step $t$, and let $\theta_i$ be firm $i$'s tolerance. Firm $i$ fails at step $t+1$ if

$$\sum_jw_{ji}f_j(t)\geq\theta_i$$

where $w_{ji}$ is the share of $i$'s inputs supplied by $j$. A single-sourced input ($w_{ji}=1$) can trigger failure alone, while a diversified buyer tolerates the loss of several suppliers.

Empirical work supports the importance of indirect propagation. Carvalho, Nirei, Saito, and Tahbaz-Salehi (2021) found that after the 2011 Great East Japan Earthquake, firms not directly hit still suffered output losses through their supplier and customer links. Acemoglu, Carvalho, Ozdaglar, and Tahbaz-Salehi (2012) showed theoretically that when some firms are major suppliers to many others, firm-level shocks do not average out and can drive aggregate fluctuations.

#### Bullwhip Effect

The **bullwhip effect** is the amplification of demand-order variance as orders move upstream through tiers. In network terms it is a dynamic phenomenon whose severity depends on:

- The number of tiers (path length).
- The ordering and forecasting policies at each node.
- The degree of information sharing across edges.

Mapping the topology tells where amplification can accumulate, but quantifying it requires a dynamic model of each node's inventory and ordering rule.

#### Multilayer and Interdependent Networks

Material, information, and financial layers can be interdependent. Buldyrev et al. (2010) showed that failures in one layer of interdependent networks can trigger catastrophic cascades that are not predicted by analyzing each layer alone. For supply chains this means a financial or IT failure can disrupt physical flow even when the physical network is intact [Inference: the direct quantitative transfer of these results to supply networks depends on how tightly the layers are coupled].

### Robustness, Resilience, and Vulnerability

#### Percolation View of Failure

Robustness is studied by removing nodes and tracking the **giant component**. Two failure modes are compared:

- **Random failure**: nodes are removed uniformly at random, for example through random accidents or local disasters.
- **Targeted attack**: nodes are removed in order of centrality, for example the highest-degree hubs first.

For networks with a given degree sequence and no degree correlations, the **Molloy–Reed criterion** says a giant component exists when

$$\kappa=\frac{\langle k^2\rangle}{\langle k\rangle}>2$$

Under random removal of a fraction $f$ of nodes, the giant component vanishes at the critical fraction (Cohen et al., 2000):

$$f_c=1-\frac{1}{\kappa-1}$$

If $\langle k\rangle=3$ and $\langle k^2\rangle=30$, then $\kappa=10$ and $f_c=1-1/9\approx0.89$. In this heterogeneous network, nearly 89% of nodes must fail at random before connectivity collapses.

Albert, Jeong, and Barabási (2000) showed that scale-free networks are **robust to random failure but fragile to targeted attack**: removing a small fraction of the largest hubs fragments the network.

#### Robust-Yet-Fragile Structure

| Failure mode | Heterogeneous (hub-dominated) network | Homogeneous (random-like) network |
| --- | --- | --- |
| Random node failure | Highly tolerant | Moderately tolerant |
| Targeted hub removal | Rapid fragmentation | Gradual degradation |

Real supply networks are finite and subject to capacity and inventory limits, so infinite-network threshold results should be read as qualitative guidance and not quantitative forecasts.

#### Operational Resilience Metrics

Two practical measures complement graph-structural analysis (Simchi-Levi and colleagues):

- **Time-to-Recover (TTR)**: how long a node takes to return to normal operation after a disruption.
- **Time-to-Survive (TTS)**: how long the rest of the network can keep fulfilling demand after the disruption, using inventory, alternate sources, or spare capacity.

A node is a priority risk when its TTR exceeds the TTS of the downstream network. Network position (centrality, reach of dependence) determines the exposure, and TTR and TTS determine whether that exposure turns into an actual stockout.

### Worked Example

#### Scenario

A focal firm $F$ has two Tier-1 suppliers, $S1$ and $S2$. Three Tier-2 suppliers ($T1$, $T2$, $T3$) feed them, and one Tier-3 raw-material supplier $R$ feeds $T1$ and $T2$. Edges, directed by material flow, are:

$$R\to T1,\;R\to T2,\;T1\to S1,\;T2\to S1,\;T2\to S2,\;T3\to S2,\;S1\to F,\;S2\to F$$

The network has $N=7$ nodes and $|E|=8$ edges.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" role="img">
<title>Example Tiered Supply Network with Directed Betweenness (svg_diagram)</title>
<rect x="0" y="0" width="760" height="360" rx="10" fill="#f8f9fb" stroke="#d0d5dd" />
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#1f2937">Example Tiered Supply Network with Directed Betweenness (svg_diagram)</text>
<text x="90" y="62" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#475467">Tier 3</text>
<text x="270" y="62" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#475467">Tier 2</text>
<text x="470" y="62" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#475467">Tier 1</text>
<text x="660" y="62" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#475467">Focal firm</text>
<line x1="115.2" y1="138.7" x2="244.8" y2="106.3" stroke="#475467" stroke-width="1.8" marker-end="url(#arr)" />
<line x1="115.2" y1="151.3" x2="244.8" y2="183.7" stroke="#475467" stroke-width="1.8" marker-end="url(#arr)" />
<line x1="295.4" y1="105.7" x2="444.6" y2="139.3" stroke="#475467" stroke-width="1.8" marker-end="url(#arr)" />
<line x1="295.4" y1="184.3" x2="444.6" y2="150.7" stroke="#475467" stroke-width="1.8" marker-end="url(#arr)" />
<line x1="295.4" y1="195.7" x2="444.6" y2="229.3" stroke="#475467" stroke-width="1.8" marker-end="url(#arr)" />
<line x1="295.4" y1="274.3" x2="444.6" y2="240.7" stroke="#475467" stroke-width="1.8" marker-end="url(#arr)" />
<line x1="495.3" y1="151.0" x2="634.7" y2="184.0" stroke="#475467" stroke-width="1.8" marker-end="url(#arr)" />
<line x1="495.3" y1="229.0" x2="634.7" y2="196.0" stroke="#475467" stroke-width="1.8" marker-end="url(#arr)" />
<circle cx="90" cy="145" r="26" fill="#e0e7ff" stroke="#4f46e5" stroke-width="2" />
<text x="90" y="150" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#1f2937">R</text>
<text x="90" y="188" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#475467">BC 0</text>
<circle cx="270" cy="100" r="26" fill="#dcfce7" stroke="#16a34a" stroke-width="2" />
<text x="270" y="105" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#1f2937">T1</text>
<text x="270" y="142" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#475467">BC 0.83</text>
<circle cx="270" cy="190" r="26" fill="#fed7aa" stroke="#ea580c" stroke-width="3.5" />
<text x="270" y="195" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#1f2937">T2</text>
<text x="270" y="232" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#475467">BC 2.17</text>
<circle cx="270" cy="280" r="26" fill="#dcfce7" stroke="#16a34a" stroke-width="2" />
<text x="270" y="285" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#1f2937">T3</text>
<text x="270" y="322" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#475467">BC 0</text>
<circle cx="470" cy="145" r="26" fill="#fed7aa" stroke="#ea580c" stroke-width="3.5" />
<text x="470" y="150" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#1f2937">S1</text>
<text x="470" y="187" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#475467">BC 2.17</text>
<circle cx="470" cy="235" r="26" fill="#fef9c3" stroke="#ca8a04" stroke-width="2.5" />
<text x="470" y="240" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#1f2937">S2</text>
<text x="470" y="277" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#475467">BC 1.83</text>
<circle cx="660" cy="190" r="26" fill="#fecaca" stroke="#dc2626" stroke-width="2" />
<text x="660" y="195" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#1f2937">F</text>
<text x="660" y="232" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#475467">BC 0</text>
<text x="380" y="344" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#475467">BC = directed betweenness (unnormalized). Arrows show material flow. Thick outline = highest BC.</text>
</svg>

#### Hand Computation

**Basic metrics.** Treating edges as undirected, the degrees are $k_R=2$, $k_{T1}=2$, $k_{T2}=3$, $k_{T3}=1$, $k_{S1}=3$, $k_{S2}=3$, $k_F=2$. Their sum is $16=2|E|$, and the density is

$$\rho=\frac{2\cdot8}{7\cdot6}=\frac{16}{42}\approx0.381$$

There are no triangles, so every clustering coefficient is $0$. This is typical of strictly layered structures.

**Tiers.** The shortest directed distance to $F$ gives tier $0$ for $F$, tier $1$ for $S1$ and $S2$, tier $2$ for $T1$, $T2$, and $T3$, and tier $3$ for $R$.

**Directed betweenness.** The shortest directed paths between all ordered pairs are:

- $R\to S1$ has two paths (via $T1$ or $T2$), so each intermediate gets $0.5$.
- $R\to S2$ has one path, via $T2$.
- $R\to F$ has three paths: $R\to T1\to S1\to F$, $R\to T2\to S1\to F$, and $R\to T2\to S2\to F$.
- $T1\to F$ goes via $S1$, $T2\to F$ goes via $S1$ or $S2$, and $T3\to F$ goes via $S2$.

Summing the shares:

$$C_B(T1)=0.5+\tfrac13=\tfrac56\approx0.83,\qquad C_B(T2)=0.5+1+\tfrac23=\tfrac{13}{6}\approx2.17$$



$$C_B(S1)=\tfrac23+1+0.5=\tfrac{13}{6}\approx2.17,\qquad C_B(S2)=\tfrac13+0.5+1=\tfrac{11}{6}\approx1.83$$

As a check, the total over all nodes is $7$, which equals the number of intermediate-node slots on all shortest paths.

#### Reproducing with NetworkX

```python
import networkx as nx

edges = [("R","T1"), ("R","T2"), ("T1","S1"), ("T2","S1"),
         ("T2","S2"), ("T3","S2"), ("S1","F"), ("S2","F")]
G = nx.DiGraph(edges)

# Tier = shortest directed distance to the focal firm
tier = nx.shortest_path_length(G, target="F")
print("Tiers:")
for node, t in sorted(tier.items(), key=lambda kv: (kv[1], kv[0])):
    print(f"  {node:<3} tier {t}")

# Directed betweenness (unnormalized)
bc = nx.betweenness_centrality(G, normalized=False)
print("Betweenness:")
for node in sorted(bc):
    print(f"  {node:<3} {bc[node]:.2f}")

# Which upstream firms lose all paths to F if one node is removed?
base = nx.ancestors(G, "F")
print("Single-node removal:")
for n in sorted(set(G.nodes) - {"F"}):
    H = G.copy()
    H.remove_node(n)
    lost = (base - {n}) - nx.ancestors(H, "F")
    print(f"  {n:<3}-> lost: {', '.join(sorted(lost)) or 'none'}")
```

**Output**

```text
Tiers:
  F   tier 0
  S1  tier 1
  S2  tier 1
  T1  tier 2
  T2  tier 2
  T3  tier 2
  R   tier 3
Betweenness:
  F   0.00
  R   0.00
  S1  2.17
  S2  1.83
  T1  0.83
  T2  2.17
  T3  0.00
Single-node removal:
  R  -> lost: none
  S1 -> lost: T1
  S2 -> lost: T3
  T1 -> lost: none
  T2 -> lost: none
  T3 -> lost: none
```

Exact numeric formatting and iteration order may vary across NetworkX versions.

#### Interpretation

- **Tier-2 firm $T2$ ties for the highest betweenness**, tied with Tier-1 firm $S1$. A focal firm that monitors only Tier-1 would miss it.
- **Betweenness and strict dependence differ.** Removing $T2$ strands no one, because $R$ can still reach $F$ through $T1\to S1$. It does force all remaining flow through $T1$ and $S1$, which is a capacity question the unweighted graph cannot answer.
- **$S2$ is a strict dependency for $T3$.** If $S2$ fails, $T3$ is cut off. Removing both $S1$ and $S2$ disconnects every upstream firm from $F$.
- **$R$ is a hidden common upstream node.** Both $T1$ and $T2$ draw on it, so an apparently diversified Tier-2 base can share a single Tier-3 origin.

**Conclusion**

Even a seven-node example shows that the focal firm's observable Tier-1 view understates structural risk. Sub-tier firms can carry the heaviest path load, and redundancy at one tier can mask concentration at another.

### Implementation: From Raw Data to Network Analysis

#### Analytical Workflow

```mermaid
flowchart LR
    A["Data sources: POs, invoices, customs records, disclosures, surveys"] --> B["Entity resolution and parent-subsidiary mapping"]
    B --> C["Graph construction: nodes, edges, weights, attributes"]
    C --> D["Tier assignment from focal firm"]
    D --> E["Metrics: degree, betweenness, HHI, k-core, articulation points"]
    E --> F["Stress tests: node removal, cascades, TTR vs TTS"]
    F --> G["Mitigation: dual sourcing, buffers, deeper visibility"]
    G -->|"Re-observe and update"| A
```

#### Data Sources and Construction Issues

| Source | Provides | Typical limitation |
| --- | --- | --- |
| ERP purchase orders, invoices | Tier-1 edges with volumes and spend | Stops at Tier-1 |
| Supplier surveys and onboarding data | Self-reported Tier-2 and Tier-3 links | Incomplete, costly, self-reported |
| Customs and bill-of-lading records | Cross-border shipper-consignee links | Coverage varies by country |
| Corporate disclosures and commercial relationship databases | Named customer-supplier relationships | Biased toward large, listed firms |
| Link prediction and machine-learning inference | Estimates of unobserved links | Requires validation, [Inference] that accuracy depends on data quality and coverage |

Key construction decisions:

- **Boundary specification**: which firms, products, and tiers are included. This drives every downstream metric.
- **Entity resolution**: legal entities, subsidiaries, and plants must be consolidated consistently, or one firm will appear as several nodes.
- **Edge definition**: whether an edge means any transaction, a minimum-spend threshold, or a single-source dependency.
- **Weights**: spend, volume, criticality of the part, or lead time, since each yields different centralities.
- **Co-location layer**: firms sharing a flood zone, port, or power grid can fail together even without a supply link. This is a common-cause failure mode that pure supplier-buyer graphs miss.

#### Random-versus-Targeted Failure Simulation

```python
import random
import networkx as nx

def giant_fraction(G, n0):
    if G.number_of_nodes() == 0:
        return 0.0
    return max(len(c) for c in nx.connected_components(G)) / n0

def attack(G, fraction, mode="random", seed=0):
    rng = random.Random(seed)
    H = G.copy()
    n0 = H.number_of_nodes()
    k = int(fraction * n0)
    if mode == "random":
        victims = rng.sample(list(H.nodes), k)
    else:  # targeted: highest degree first
        victims = [n for n, _ in sorted(H.degree, key=lambda x: -x[1])[:k]]
    H.remove_nodes_from(victims)
    return giant_fraction(H, n0)

G = nx.barabasi_albert_graph(1000, 2, seed=1)
for f in (0.05, 0.10, 0.20):
    print(f, attack(G, f, "random"), attack(G, f, "targeted"))
```

On hub-dominated graphs such as this Barabási–Albert instance, the targeted giant-component fraction typically falls well below the random one at the same removal fraction. Exact values depend on the random seed and graph.

### Design Implications for Supply Chain Architecture

| Network insight | Architectural implication |
| --- | --- |
| Hubs create concentrated risk | Qualify alternates for hub suppliers, and cap single-source dependence using $HHI$ thresholds |
| Hidden shared upstream nodes | Extend mapping to Tier-2 and Tier-3 for critical parts, then check for common ancestors across Tier-1 suppliers |
| High betweenness at a sub-tier node | Pre-position inventory, add capacity, or secure priority agreements at that node |
| Articulation points | Eliminate structural single points of failure via redundant paths |
| Long paths and many tiers | Increase information sharing to damp amplification and shorten detection time |
| Skip-tier and multi-tier firms | Treat them as relationship brokers, with their dual role in risk reviews |
| Modular, clustered structure | Contain failures within modules and design controlled interfaces between clusters |

[Inference] Cost-driven consolidation tends to increase hub concentration and path-sharing, which raises efficiency under normal conditions while reducing tolerance to targeted disruption. The extent of this trade-off varies by industry and by the capacity constraints involved.

### Strengths and Limitations of the Network Lens

**Strengths**

- It formalizes qualitative notions such as complexity, criticality, and concentration into measurable quantities.
- It reveals indirect, multi-hop dependencies that bilateral supplier reviews miss.
- It provides null models and stress-test procedures for comparing structures.
- It scales from a single product to an entire industry or national production network.

**Limitations**

- **Static topology is not behavior**: a graph does not encode inventory, capacity, lead time, contracts, or decision rules. Dynamic simulation or optimization is needed on top of it.
- **Data incompleteness**: sub-tier links are usually unobserved, so metrics inherit measurement bias.
- **Weight and edge choices drive results**: different definitions of an edge or weight can change which node appears most central.
- **Substitutability is hard to encode**: two firms of identical degree may differ vastly in how quickly they can be replaced.
- **Topology-only robustness results are idealized**: percolation thresholds assume large, uncorrelated networks and node removal without capacity effects, so they inform direction more than magnitude.

### Common Pitfalls

- Treating tier labels as fixed properties of firms instead of focal-firm-relative positions.
- Computing centrality on an undirected graph when flow direction determines dependence.
- Reading high betweenness as proof of a single point of failure, which is a separate question answered by articulation points and capacity analysis.
- Ignoring unresolved parent-subsidiary relationships, which fragments hubs into several apparently small nodes.
- Concluding that a network is resilient from random-failure tests alone, without a targeted-removal test.
- Mapping only the material layer and missing information, financial, or geographic co-location dependencies.

### References

- Acemoglu, D., Carvalho, V. M., Ozdaglar, A., and Tahbaz-Salehi, A. (2012). The network origins of aggregate fluctuations. *Econometrica*.
- Albert, R., Jeong, H., and Barabási, A.-L. (2000). Error and attack tolerance of complex networks. *Nature*.
- Barabási, A.-L., and Albert, R. (1999). Emergence of scaling in random networks. *Science*.
- Borgatti, S. P., and Li, X. (2009). On social network analysis in a supply chain context. *Journal of Supply Chain Management*.
- Buldyrev, S. V., et al. (2010). Catastrophic cascade of failures in interdependent networks. *Nature*.
- Burt, R. S. (1992). *Structural Holes*. Harvard University Press.
- Carvalho, V. M., Nirei, M., Saito, Y. U., and Tahbaz-Salehi, A. (2021). Supply chain disruptions: evidence from the Great East Japan Earthquake. *Quarterly Journal of Economics*.
- Choi, T. Y., Dooley, K. J., and Rungtusanatham, M. (2001). Supply networks and complex adaptive systems: control versus emergence. *Journal of Operations Management*.
- Choi, T. Y., and Hong, Y. (2002). Unveiling the structure of supply networks: case studies in Honda, Acura, and DaimlerChrysler. *Journal of Operations Management*.
- Cohen, R., Erez, K., ben-Avraham, D., and Havlin, S. (2000). Resilience of the Internet to random breakdowns. *Physical Review Letters*.
- Granovetter, M. S. (1973). The strength of weak ties. *American Journal of Sociology*.
- Kim, Y., Choi, T. Y., Yan, T., and Dooley, K. (2011). Structural investigation of supply networks: a social network analysis approach. *Journal of Operations Management*.
- Lambert, D. M., Cooper, M. C., and Pagh, J. D. (1998). Supply chain management: implementation issues and research opportunities. *International Journal of Logistics Management*.
- Mena, C., Humphries, A., and Choi, T. Y. (2013). Toward a theory of multi-tier supply chain management. *Journal of Supply Chain Management*.
- Molloy, M., and Reed, B. (1995). A critical point for random graphs with a given degree sequence. *Random Structures and Algorithms*.
- Surana, A., Kumara, S., Greaves, M., and Raghavan, U. N. (2005). Supply-chain networks: a complex adaptive systems perspective. *International Journal of Production Research*.
- Watts, D. J., and Strogatz, S. H. (1998). Collective dynamics of "small-world" networks. *Nature*.

### Related Topics

**Related Topics**

- Complex Adaptive Systems and emergence in supply networks
- Resource Dependence Theory and Transaction Cost Economics as relational lenses
- Multi-tier visibility, mapping methods, and sub-tier data strategies
- Graph neural networks and link prediction for inferring hidden supplier links
- Supply chain risk quantification: Time-to-Survive, Time-to-Recover, and stress testing
- Input-output economics and production network models
- Bullwhip effect and dynamic simulation of multi-echelon systems
- Digital twins of supply networks
- Network design optimization and supplier base rationalization
- Modularity, community detection, and cluster-based supply architectures