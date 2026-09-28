## Assortativity and Hub Dependence

### Overview

Assortativity measures whether nodes in a network tend to connect to other nodes with similar characteristics (most commonly similar degree) or dissimilar ones — a structural property that directly determines how dependent a network is on its hub nodes and how disruption propagates through the connections between them. This closes out the chapter's network-metrics toolkit by addressing a question the prior scale-free discussion raised but did not fully resolve: given that hub nodes exist, do they tend to connect to each other, or to low-degree peripheral nodes — and why does that distinction matter enormously for resilience.

**Key Points**

- Assortativity quantifies the correlation between the degrees of connected nodes — do hubs connect to other hubs (assortative), or do hubs connect mainly to low-degree nodes (disassortative)?
- Most technological and biological networks tend to be disassortative; many social networks tend to be assortative — supply networks exhibit a structurally significant mix depending on which layer is examined
- Disassortative (hub-to-periphery) structure means removing one hub doesn't immediately threaten other hubs directly, but does isolate large numbers of dependent peripheral nodes at once
- Assortative (hub-to-hub) structure means hub failures can propagate directly to other hubs, creating a qualitatively more severe cascading-failure pathway
- Hub dependence — the fraction of a node's or network's function relying on a small number of high-degree nodes — is the practical risk quantity this metric helps assess

### Assortativity: Formal Concept

#### Definition

Assortativity (formally, the **degree assortativity coefficient**) measures the Pearson correlation coefficient between the degrees of nodes at either end of an edge, computed across all edges in the network:

$$r = \frac{\sum_{(i,j) \in E} (k_i - \bar{k})(k_j - \bar{k})}{\sum_{(i,j) \in E} (k_i - \bar{k})^2}$$

where $k_i, k_j$ are the degrees of the two nodes connected by a given edge, and $\bar{k}$ is the mean degree across all edge-endpoints. This is the standard Pearson-correlation formulation adapted to edge-degree pairs. [Inference: the exact normalization details of this formula follow the standard definition established by M.E.J. Newman's foundational work on network assortativity; the qualitative interpretation below is the operationally relevant takeaway for this curriculum's rigor target.]

$r$ ranges from $-1$ to $+1$:

- **$r > 0$ (assortative)**: high-degree nodes tend to connect to other high-degree nodes, and low-degree nodes tend to connect to other low-degree nodes
- **$r < 0$ (disassortative)**: high-degree nodes tend to connect to low-degree nodes, and vice versa
- **$r \approx 0$**: no significant degree correlation — connections are effectively random with respect to degree

```mermaid
graph TD
    subgraph "Assortative (r > 0): Hubs connect to hubs"
        H1["Hub"] --- H2["Hub"]
        H1 --- L1["Low-degree"]
        H2 --- L2["Low-degree"]
    end
    subgraph "Disassortative (r < 0): Hubs connect to periphery"
        HH["Hub"] --- P1["Periphery"]
        HH --- P2["Periphery"]
        HH --- P3["Periphery"]
        HH --- P4["Periphery"]
    end
```

### Assortative vs. Disassortative Structure in Networks Generally

#### Typical Patterns Across Network Types

Empirical network-science research has found that different classes of real-world networks tend to exhibit systematically different assortativity signs: many technological and biological networks (e.g., the internet's autonomous-system topology, protein interaction networks) tend to be disassortative, while many social networks (where well-connected people tend to know other well-connected people) tend to be assortative. [Unverified: these are broad tendencies documented across studied network samples in the network-science literature, not universal laws — any specific network's actual assortativity must be measured directly rather than assumed from its general category, and supply networks in particular have not been established here as falling cleanly into either broad pattern.]

#### Why This Matters Independent of the Category

Regardless of which broad category a given supply network resembles, the practical significance of assortativity is the same: it directly shapes how failure or stress at one hub node propagates to the network's *other* hub nodes, which is a materially different risk question than how a hub failure affects the *many low-degree nodes* connected to it (already addressed under scale-free robustness).

### Hub-to-Hub vs. Hub-to-Periphery Failure Propagation

#### Disassortative Supply Structure

In a disassortative supply network — where major hub nodes (large logistics providers, dominant Tier-1 manufacturers) primarily connect to numerous smaller, low-degree nodes (small suppliers, individual retail locations) rather than to each other directly — a disruption at one hub has a specific propagation signature: it severely affects the many low-degree nodes depending on it, but does **not** directly threaten other hub nodes, since those other hubs are not directly connected to the failing one.

```mermaid
graph TD
    Hub1["Hub A<br/>(disrupted)"] --> P1["Periphery 1"]
    Hub1 --> P2["Periphery 2"]
    Hub1 --> P3["Periphery 3"]
    Hub2["Hub B<br/>(unaffected — no direct link to Hub A)"] --> P4["Periphery 4"]
    Hub2 --> P5["Periphery 5"]
```

#### Assortative Supply Structure

In an assortative supply network — where major hubs are directly interconnected with each other (e.g., large logistics providers that also serve as each other's backup capacity partners, or major manufacturers with direct cross-supply agreements) — a disruption at one hub has a qualitatively different and generally more severe propagation signature: it can directly and immediately affect other hub nodes, which then propagate the disruption to *their own* large dependent populations, producing a faster, broader cascade than the disassortative case.

```mermaid
graph TD
    Hub1["Hub A<br/>(disrupted)"] --> Hub2["Hub B<br/>(directly affected)"]
    Hub1 --> Hub3["Hub C<br/>(directly affected)"]
    Hub2 --> P1["Hub B's dependent population"]
    Hub3 --> P2["Hub C's dependent population"]
```

#### Why This Distinction Matters for Architecture

This is the practical core of assortativity's relevance to supply chain risk: two networks with an identical scale-free degree distribution — same number of hubs, same hub degree — can have dramatically different disruption-propagation severity depending purely on whether those hubs are interconnected with each other. A purely degree-distribution-based robustness assessment (as covered under scale-free properties) does not capture this; assortativity is the specific metric that does.

### Hub Dependence: A Practical Companion Metric

#### Definition

Beyond the formal assortativity coefficient, **hub dependence** is a more direct, practically interpretable quantity: the fraction of a node's (or the network's) total flow, capacity, or connectivity that relies on a small number of the highest-degree/highest-centrality hub nodes.

#### Example: Quantifying Hub Dependence

A regional distributor sources 70% of its total inbound volume from a single logistics hub, with the remaining 30% spread across four smaller, independent carriers. This distributor has high hub dependence on that single logistics provider — even though its formal supplier count (five total carriers) might superficially suggest reasonable diversification, the *volume-weighted* dependence reveals the true concentration. Hub dependence, unlike raw degree count, requires weighting by actual flow volume or capacity, not just connection count, to accurately reflect practical risk exposure.

#### Combining Assortativity and Hub Dependence

A network can have low aggregate hub dependence at the individual-node level (most nodes are not overly reliant on any single hub) while still being globally assortative (the few hubs that do exist are interconnected with each other) — meaning individual nodes might feel well-diversified day to day, while the network as a whole remains exposed to a hub-to-hub cascading failure pathway that node-level hub-dependence metrics alone would not reveal. Assessing both together gives a more complete risk picture than either alone.

### Practical Assessment in Supply Networks

#### Which Layer to Examine

Since supply networks contain multiple distinct edge types (material flow, information flow, financial flow — as established under the graph-theory basics item), assortativity should be computed and interpreted separately for each relevant layer, since a network can show different assortativity patterns across layers. [Inference: this follows directly from the general principle, established earlier in this chapter, that different edge-type weightings on the same node set can produce materially different structural pictures — applied here specifically to assortativity rather than assumed as an established empirical finding for supply networks in particular.]

- **Material-flow layer**: do major logistics hubs ship directly to each other (assortative) or primarily to smaller downstream nodes (disassortative)?
- **Financial layer**: do major financial intermediaries/banks servicing the supply chain have direct interbank-style exposure to each other, or largely independent relationships with dispersed smaller entities?
- **Information layer**: do major planning/ERP hub systems exchange data directly with each other, or primarily push data outward to smaller node-level systems?

#### Example: A Mixed-Assortativity Supply Network

A global manufacturer's material-flow network is disassortative — its major regional distribution hubs each serve many small retail nodes but have minimal direct shipping relationships with each other. Its logistics-partner network, however, is assortative — the small number of major 3PL providers it uses maintain direct capacity-sharing agreements with each other as an industry-standard practice. This means a disruption at one major 3PL provider is likely to propagate directly to the manufacturer's other 3PL relationships (assortative logistics layer) even though the same disruption would not directly threaten other regional distribution hubs in the material-flow layer (disassortative). Correctly diagnosing which layer's structure drives a given propagation risk requires examining the specific layer relevant to the disruption type in question, not treating the network as having one single assortativity value.

### Integrating Assortativity Into Overall Network Risk Assessment

Assortativity and hub dependence complete the chapter's structural-metrics progression: degree and centrality identify *which* nodes are individually critical; clustering and community detection reveal *how nodes group*; assortativity reveals *how the critical nodes relate to each other* — the final structural question needed before moving from static network description into the dynamic cascading-failure and robustness-under-attack analysis this chapter's metrics collectively support.

| Prior Metric | What It Establishes | What Assortativity Adds |
| --- | --- | --- |
| Degree/centrality | Which individual nodes are structurally critical | — |
| Clustering/community detection | How nodes group into dense sub-structures | — |
| Structural holes | Which nodes bridge otherwise-disconnected groups | — |
| **Assortativity** | — | Whether the *critical* nodes (hubs) are interconnected with each other, determining hub-to-hub cascade risk specifically |

**Conclusion**

Assortativity resolves a question the scale-free and centrality analyses leave open: given that a small set of hub nodes dominates network connectivity, are those hubs interconnected with each other or isolated from one another by intervening low-degree nodes? This single structural distinction determines whether hub-level disruptions remain contained to each hub's own dependent population (disassortative) or can cascade directly hub-to-hub (assortative) — a qualitatively more severe failure mode. Combined with hub-dependence measurement at the individual-node level, assortativity gives supply chain architects the final piece of the network-structure toolkit needed before turning to the dynamic modeling of how disruptions actually propagate and cascade through a given network's specific structure.

### Related Topics

- Cascading Failure Modeling and Percolation Thresholds
- Multi-Layer Network Analysis (Material, Information, Financial Flows)
- Hub Interconnection Risk in Third-Party Logistics Networks
- Newman's Assortative Mixing: Formal Network-Science Foundations
- Network Robustness Simulation Under Combined Hub-Removal Scenarios
- Transitioning from Static Structure to Dynamic Disruption Propagation Models