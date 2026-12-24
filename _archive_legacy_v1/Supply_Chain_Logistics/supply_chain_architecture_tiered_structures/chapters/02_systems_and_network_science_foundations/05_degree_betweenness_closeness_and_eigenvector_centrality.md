## Degree, Betweenness, Closeness, and Eigenvector Centrality

### Overview

Centrality measures quantify a node's structural importance within a supply network, moving beyond the basic degree/path definitions introduced previously into metrics purpose-built for identifying which nodes are most critical to network function, most exposed to cascading risk, or most influential in propagating disruption or information. The four classical centrality measures — degree, betweenness, closeness, and eigenvector — each capture a distinct notion of "importance," and a node can rank high on one and low on another.

**Key Points**

- No single centrality measure captures all forms of node importance — each formalizes a different structural question
- Degree centrality measures direct connectivity; betweenness measures brokerage/bottleneck position; closeness measures overall reach; eigenvector measures importance-by-association with other important nodes
- In directed, weighted supply graphs, each measure requires adaptation (in/out-degree, weighted shortest paths) from its simplest textbook form
- Centrality analysis is a primary tool for prioritizing risk-mitigation investment (redundancy, monitoring) across a large supplier network where treating every node equally is infeasible

### Degree Centrality

#### Definition

Degree centrality is the simplest centrality measure: a node's importance is proportional to its number of direct connections. For a directed graph, in-degree and out-degree are typically computed and interpreted separately.

$$C_D(v) = \deg(v)$$

Normalized form (dividing by the maximum possible degree, $n-1$ for a network of $n$ nodes):

$$C_D'(v) = \frac{\deg(v)}{n-1}$$

#### Supply Chain Interpretation

- High in-degree: a node depends directly on many upstream sources (could indicate either diversified sourcing resilience or, if those sources are correlated, concentrated risk)
- High out-degree: a node directly serves many downstream customers or facilities (a disruption here has wide immediate blast radius)

#### Limitation

Degree centrality is purely local — it only counts direct neighbors and says nothing about a node's importance to paths *between other* nodes that don't touch it directly. A node with modest degree can still be structurally critical if it sits on the only path connecting two otherwise-separate parts of the network — a property degree centrality cannot detect, which motivates betweenness centrality.

### Betweenness Centrality

#### Definition

Betweenness centrality measures how often a node lies on the shortest path between other pairs of nodes — capturing its role as a structural bottleneck or broker.

$$C_B(v) = \sum_{s \neq v \neq t} \frac{\sigma_{st}(v)}{\sigma_{st}}$$

where $\sigma_{st}$ is the total number of shortest paths between nodes $s$ and $t$, and $\sigma_{st}(v)$ is the number of those shortest paths that pass through $v$.

In a weighted supply graph, "shortest path" is computed using the relevant edge weight (typically lead time or cost, per the path-length definitions established previously), so betweenness in a lead-time-weighted graph identifies nodes that sit on the fastest routes between many origin-destination pairs.

#### Supply Chain Interpretation

A node with high betweenness but only moderate degree is a classic **single point of failure**: it may connect to relatively few neighbors directly, but a large share of the network's most efficient routes pass through it. Its removal doesn't just affect its direct neighbors — it forces many other origin-destination pairs onto longer, costlier, or slower alternate paths (if alternates exist at all).

#### Example

In the minimal network from the prior item (S1, S2 → M → D1, D2 → R1, R2, R3), the Manufacturer M has degree 4 ($\deg^{in}=2$, $\deg^{out}=2$) but betweenness centrality reflecting that **every** shortest path from either supplier to any retailer passes through M — since it is the sole node connecting the supply side to the distribution side. If a second manufacturer were added with an independent path from S1 to D1, M's betweenness would drop even if its degree stayed the same, because some shortest paths would no longer require passing through it. This illustrates why betweenness, not degree, is the more direct formalization of "single point of failure" risk.

```mermaid
graph LR
    S1["Supplier 1"] --> M["Manufacturer<br/>(high betweenness:<br/>sole bridge node)"]
    S2["Supplier 2"] --> M
    M --> D1["Distributor 1"]
    M --> D2["Distributor 2"]
```

### Closeness Centrality

#### Definition

Closeness centrality measures how efficiently a node can reach — or be reached by — all other nodes in the network, based on the sum of shortest-path distances to every other node.

$$C_C(v) = \frac{n - 1}{\sum_{u \neq v} d(v, u)}$$

where $d(v, u)$ is the shortest-path distance (by whichever weighting is relevant) between $v$ and $u$, and $n$ is the total number of nodes. A node with low total distance to all others has *high* closeness (the formula is an inverse relationship, hence the ratio form).

#### Directional Variants

In a directed supply graph, closeness must specify direction:

- **Out-closeness**: how quickly this node's output can reach the rest of the network (relevant for a manufacturer assessing its own distribution reach)
- **In-closeness**: how quickly this node can be reached from the rest of the network (relevant for a distribution node assessing sourcing flexibility)

#### Supply Chain Interpretation

A distribution center with high out-closeness can serve the broadest set of downstream retailers with the shortest average lead time — making it a strong candidate location for stocking fast-moving, time-sensitive SKUs. A facility with low closeness is structurally peripheral: even if it has adequate direct connections (moderate degree), reaching most of the rest of the network from it requires traversing many hops, making it a poor candidate for centralized functions requiring broad rapid reach.

#### Example

Comparing two candidate distribution center sites: Site A has average shortest-path lead time of 3 days to the network's 50 retail locations; Site B averages 5 days to the same 50 locations. Site A has higher closeness centrality and is the structurally preferable location for a function requiring fast, broad reach (e.g., a safety-stock buffer for high-velocity SKUs), all else being equal.

### Eigenvector Centrality

#### Definition

Eigenvector centrality extends degree centrality with a recursive principle: a node's importance depends not just on how many connections it has, but on how important those connections' own connections are. A node connected to a few highly-connected, highly-important nodes can score higher than a node connected to many low-importance nodes.

$$C_E(v) = \frac{1}{\lambda} \sum_{u \in N(v)} C_E(u)$$

where $N(v)$ is the set of $v$'s neighbors and $\lambda$ is a normalization constant (the largest eigenvalue of the network's adjacency matrix — hence the name). In matrix form, this is the eigenvector equation $A\mathbf{x} = \lambda\mathbf{x}$, where $A$ is the adjacency matrix. [Inference: the recursive centrality principle itself is a defining, well-established property of eigenvector centrality; the specific claim that the relevant eigenvalue is always the *largest* eigenvalue of $A$ follows from the Perron-Frobenius theorem under standard connectivity assumptions on the graph.]

#### Supply Chain Interpretation

A supplier that ships to only two customers might seem structurally minor by degree centrality — but if both of those customers are themselves major hub manufacturers that the entire regional network depends on, that supplier inherits high eigenvector centrality. This captures a form of indirect systemic importance that neither degree, betweenness, nor closeness directly measures: importance by association with other important nodes, propagated recursively through the network.

#### Example

Two component suppliers, X and Y, each ship to exactly 2 manufacturers (identical degree). Supplier X's two customers are themselves small regional assemblers with few onward connections. Supplier Y's two customers are the network's two largest hub manufacturers, each supplying dozens of downstream distributors. Despite identical degree centrality, Supplier Y has substantially higher eigenvector centrality, correctly reflecting that a disruption at Supplier Y has far greater potential systemic reach through the network than an equivalent disruption at Supplier X.

### Comparing the Four Measures

| Measure | Captures | Blind Spot | Typical Supply Chain Use |
| --- | --- | --- | --- |
| Degree | Direct connection count | Ignores indirect structural role | Identifying nodes with many direct dependencies (quick, low-cost first-pass screen) |
| Betweenness | Bottleneck/broker position on shortest paths | Computationally expensive at scale; ignores nodes not on any shortest path even if structurally relevant otherwise | Identifying single points of failure and chokepoints for redundancy investment |
| Closeness | Overall reach/efficiency to the rest of network | Sensitive to disconnected components (undefined or degenerate if unreachable nodes exist) | Site selection for centralized functions requiring broad rapid access |
| Eigenvector | Importance-by-association, recursive influence | Can be dominated by a single densely-connected cluster, understating peripheral-but-critical nodes outside it | Identifying systemically important nodes whose failure would propagate through already-important parts of the network |

#### Worked Comparison on One Network

Returning to the seven-node example network, the Manufacturer M is likely to score highest on betweenness (sole bridge between supply and distribution sides) and closeness (shortest average path to all other nodes), but only moderately on degree (4 connections, no higher than some other nodes might have in a larger network) — illustrating that a single node can simultaneously be the network's most critical bottleneck by one measure while appearing unremarkable by another.

```mermaid
graph TD
    subgraph "Same Node, Four Different Rankings"
        A["Degree Centrality Rank:<br/>Moderate"]
        B["Betweenness Rank:<br/>Highest (sole bridge)"]
        C["Closeness Rank:<br/>Highest (shortest avg. path)"]
        D["Eigenvector Rank:<br/>Depends on neighbor importance"]
    end
```

### Practical Application: Prioritizing Risk Mitigation

Centrality analysis is most valuable as a triage tool for large networks where exhaustive node-by-node risk assessment is infeasible. A common practical sequence:

1. Compute degree centrality as a cheap first-pass screen for obviously highly-connected nodes
2. Compute betweenness centrality on the resulting shortlist (betweenness is more computationally expensive at scale, so applying it to a pre-filtered candidate set rather than the full network is a common efficiency practice) [Inference: this staged-computation approach is a standard practical heuristic for managing betweenness's higher computational cost, not a formally required sequence]
3. Cross-reference with closeness to identify nodes whose disruption would degrade overall network reach, not just adjacent-node service
4. Apply eigenvector centrality to catch systemically important nodes that a purely local (degree) view would underrate

Nodes ranking highly across multiple measures are the strongest candidates for the redundancy and flexibility investments discussed earlier in this curriculum, since they represent points where a single failure has the broadest and most severe network-wide consequences.

**Conclusion**

Degree, betweenness, closeness, and eigenvector centrality formalize four distinct notions of structural importance in a supply network — direct connectivity, bottleneck position, overall reach, and recursive importance-by-association, respectively. Because a given node can rank very differently across these four measures, robust criticality assessment for supply chain risk management requires computing multiple centrality measures rather than relying on any single one, particularly since the measure that is cheapest to compute (degree) is also the one most likely to miss a network's true structural bottlenecks.

### Related Topics

- Network Robustness and Targeted vs. Random Node Removal
- Cascading Failure Propagation Through High-Centrality Nodes
- Computational Complexity of Centrality Algorithms at Network Scale
- Supplier Risk Scoring Frameworks Incorporating Centrality Metrics
- Community Detection and Clustering in Supply Networks