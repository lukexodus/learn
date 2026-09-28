## Bipartite and Multilayer Supply Network Models

### Overview

Bipartite and multilayer models extend the single-graph representation used throughout this chapter to capture structural realities that one homogeneous graph cannot: bipartite models formalize networks with two fundamentally different node types (e.g., firms and products) connected only across the type boundary, while multilayer models formalize a network with multiple distinct edge types or relationship layers coexisting over the same or overlapping node sets. Both are natural extensions of the graph-theory basics established earlier, and both are frequently necessary to accurately represent a real supply chain's structure.

**Key Points**

- A bipartite graph has two disjoint node sets, with edges permitted only between the sets, never within one — modeling relationships like firm-to-product or firm-to-facility that are categorically asymmetric
- Bipartite graphs support **projection** onto a single-mode graph (e.g., firm-to-firm) by inferring indirect connections through shared bipartite neighbors
- Multilayer networks represent multiple distinct relationship types (material, information, financial) as separate layers over the same node set, since a single-layer graph conflates fundamentally different flow types into one edge set
- Combining these models allows structural questions — centrality, community detection, assortativity, all covered earlier — to be recomputed per layer or per projection, revealing risk patterns invisible in any single flattened representation

### Bipartite Graphs: Formal Structure

#### Definition

A bipartite graph $G = (U, V, E)$ has two disjoint vertex sets $U$ and $V$, where every edge in $E$ connects a node in $U$ to a node in $V$ — no edges exist between two nodes within the same set.

#### Common Supply Chain Bipartite Structures

| Node Set $U$ | Node Set $V$ | Edge Meaning |
| --- | --- | --- |
| Suppliers | Components/Products | Supplier $X$ produces component $Y$ |
| Manufacturers | Raw materials | Manufacturer $A$ consumes raw material $B$ |
| Retailers | Distribution centers | Retailer $R$ is served by distribution center $D$ |
| Firms | Ports/facilities | Firm $F$ uses facility $P$ |

```mermaid
graph LR
    subgraph "Suppliers (Set U)"
        S1["Supplier 1"]
        S2["Supplier 2"]
        S3["Supplier 3"]
    end
    subgraph "Components (Set V)"
        C1["Component A"]
        C2["Component B"]
        C3["Component C"]
    end
    S1---C1
    S1---C2
    S2---C2
    S2---C3
    S3---C3
```

Note that in this structure, no edge connects S1 directly to S2, or C1 directly to C2 — all edges cross the two-set boundary, reflecting that "supplier produces component" is a categorically different relationship than any potential (and here unmodeled) "supplier relates to supplier" relationship.

#### Why Bipartite Structure Matters Rather Than Forcing a Single-Mode Graph

Many real supply chain questions are naturally two-mode: "which suppliers produce which components" is not the same kind of relationship as "which suppliers ship to which manufacturers." Forcing both relationship types into a single undifferentiated graph obscures this distinction and makes certain structurally important questions — particularly about *indirect* competitive or risk relationships — impossible to ask directly.

### Bipartite Projection

#### Concept

**Projection** converts a bipartite graph into a single-mode graph over just one of the two node sets, by inferring an edge between two nodes in that set whenever they share at least one common neighbor in the other set.

$$\text{Projected edge}(u_1, u_2) \text{ exists if } \exists v \in V : (u_1, v) \in E \text{ and } (u_2, v) \in E$$

```mermaid
graph LR
    subgraph "Original Bipartite"
        S1a["Supplier 1"]---Ca["Component A"]
        S2a["Supplier 2"]---Ca
        S3a["Supplier 3"]---Cb["Component B"]
    end
```

```mermaid
graph LR
    subgraph "Projected onto Suppliers (shared component = edge)"
        S1b["Supplier 1"]---S2b["Supplier 2"]
        S3b["Supplier 3"]
    end
```

In this projection, Supplier 1 and Supplier 2 become directly connected in the projected graph because they share Component A as a common bipartite neighbor — even though no direct relationship between the two suppliers exists in the original data. Supplier 3 remains isolated in the projection because it shares no component with the other two suppliers.

#### Supply Chain Interpretation of Projection

Bipartite projection is the formal mechanism for surfacing **indirect competitive or risk relationships** that don't appear as direct edges in the original data. Two suppliers with no direct business relationship whatsoever, projected via a shared reliance on the same upstream raw material or shared reliance on the same customer, become connected in the projection — revealing indirect competitive dependency (both drawing from the same constrained raw material pool) or indirect correlated-risk exposure (both dependent on the same customer's order volume) that neither supplier's direct relationship graph would show.

#### Example: Revealing Hidden Correlated Risk via Projection

A manufacturer sources ten different components from ten formally unrelated suppliers with no known business relationship to each other. Projecting the firm-component bipartite graph onto the supplier set (via shared *sub-tier raw material* dependencies, one level further upstream) reveals that six of these ten "independent" suppliers are, in the projection, densely interconnected — because they all draw the same specialty raw material from an overlapping small set of Tier-2 sources. This is structurally identical in consequence to the false-diversification example discussed under community detection, but bipartite projection is the specific formal mechanism that makes such hidden shared-dependency relationships computable and visible in the first place, rather than something noticed only by chance during manual investigation.

### Multilayer Networks

#### Definition

A multilayer network represents multiple distinct types of relationships (layers) coexisting over the same, or overlapping, set of nodes. Formally, a multilayer network can be represented as a set of layer-specific graphs $\{G_1, G_2, \ldots, G_L\}$ sharing a common node set (or defined mappings between layer-specific node sets), where each $G_\ell = (V, E_\ell)$ has its own edge set representing one relationship type.

#### Standard Supply Chain Layers

| Layer | Nodes | Edges Represent |
| --- | --- | --- |
| Material flow | Facilities, suppliers, customers | Physical shipment of goods |
| Information flow | Same node set (or subset) | Order data, forecast data, EDI/API exchange |
| Financial flow | Same node set (or subset) | Payment terms, invoicing, credit relationships |
| Ownership/equity | Firms | Ownership stakes, joint ventures, shared parent company |

```mermaid
graph TD
    subgraph "Layer 1: Material Flow"
        M1["Supplier"]-->M2["Manufacturer"]
        M2-->M3["Retailer"]
    end
    subgraph "Layer 2: Information Flow"
        I1["Supplier"]-->I2["Manufacturer"]
        I3["Retailer"]-->I2
    end
    subgraph "Layer 3: Financial Flow"
        F3["Retailer"]-->F2["Manufacturer"]
        F2-->F1["Supplier"]
    end
```

This diagram illustrates a structurally important point directly relevant to earlier chapter content: the *direction* of edges can differ across layers connecting the same nodes. Material flows from supplier to retailer; information (specifically order/demand information, as opposed to forecast-sharing) often flows in the reverse direction (retailer signals demand upstream); and financial flow (payment) also runs opposite to material flow. A single-layer graph forces a single edge direction per node pair and cannot represent this simultaneously-multi-directional reality.

#### Why a Single-Layer Model Is Insufficient

This directly extends a point raised under the graph-theory-basics item: the choice of which flow to model (material, cost, lead time) changes which questions the graph can answer. Multilayer modeling makes explicit that a real supply chain requires *multiple such graphs simultaneously*, not just a choice of one weighting scheme, because material, information, and financial relationships between the same two nodes can have different existence, direction, and structural pattern from each other — collapsing them into one graph either loses information or produces a structurally misleading combined representation.

### Recomputing Structural Metrics Per Layer

#### Why This Matters

Every structural metric developed earlier in this chapter — degree, centrality (all four types), clustering, community structure, assortativity — can, and generally should, be computed separately per layer in a multilayer supply network, since a node's structural importance can differ substantially across layers.

#### Example: Layer-Dependent Centrality

A regional distribution hub might have only moderate betweenness centrality in the material-flow layer (several alternate physical routing paths exist around it) but very high betweenness centrality in the information-flow layer (it is the sole point at which order and forecast data from its served retailers is aggregated and passed upstream, with no redundant information channel). A risk assessment relying only on the material-flow graph would significantly underrate this node's true criticality, since its most severe single-point-of-failure exposure exists specifically in the information layer, not the physical layer.

#### Cross-Layer Dependency

A further structurally important question multilayer analysis enables: does a node's criticality in one layer *depend on* its connectivity in another layer? A facility might have low centrality in the material-flow layer specifically *because* it relies on a single information-flow connection to receive routing instructions — meaning a disruption to the information layer alone (a system outage, not a physical disruption) could degrade material-layer performance even though the material-layer topology itself is unaffected. This kind of cross-layer cascading dependency is a distinct risk category that no single-layer analysis, however thorough, can surface. [Inference: this cross-layer dependency framing is a natural conceptual extension of established multilayer-network-science principles to the supply chain domain, illustrating a structural possibility architects should check for rather than a documented finding specific to any particular real supply network.]

### Combining Bipartite and Multilayer Approaches

#### Practical Modeling Sequence

A comprehensive supply network model often combines both techniques: each individual layer (material, information, financial) may itself contain bipartite sub-structure (e.g., the material layer might include a firm-to-product bipartite component alongside the firm-to-firm shipment component), and projections can be taken within any single layer to surface indirect relationships specific to that flow type.

```mermaid
graph TD
    A["Raw multi-relational supply chain data"] --> B["Separate into layers:<br/>material, information, financial"]
    B --> C["Within each layer, identify<br/>bipartite sub-structure if present<br/>(e.g., firm-to-product)"]
    C --> D["Project bipartite layers as needed<br/>to surface indirect same-type relationships"]
    D --> E["Recompute centrality, clustering,<br/>community, assortativity per layer"]
    E --> F["Cross-reference layers for<br/>cross-layer dependency risk"]
```

#### Practical Constraint

Building and maintaining accurate bipartite and multilayer representations requires substantially more data than a single flattened graph — full visibility into which specific components each supplier produces (for bipartite firm-component structure), and separately tracked material, information, and financial relationship data (for multilayer structure). This is a genuine practical constraint: many organizations' available supply chain data does not natively support this level of structural granularity, and building toward it is itself a data-architecture undertaking, not merely an analytical one. [Inference: this data-availability constraint is a general, widely acknowledged practical limitation in applying advanced network models to real organizational data, rather than a claim specific to any particular company's systems.]

**Conclusion**

Bipartite and multilayer models extend the single homogeneous graph used throughout most of this chapter to capture two structural realities that one flat graph cannot: categorically asymmetric relationships between different node types (bipartite), and the coexistence of multiple distinct relationship types over the same nodes (multilayer). Bipartite projection is the specific formal mechanism for surfacing indirect shared-dependency relationships invisible in direct connection data, while multilayer analysis reveals that a node's true criticality — and the specific failure mode that threatens it — can differ substantially depending on which flow (material, information, financial) is examined. Together, these extensions complete this chapter's structural-modeling toolkit, providing the full representational foundation needed before moving into dynamic disruption-propagation and resilience modeling built on top of these static structures.

### Related Topics

- Cross-Layer Cascading Failure Modeling
- Data Architecture Requirements for Multi-Tier Supply Chain Visibility
- Bipartite Clustering Coefficients and Two-Mode Community Detection
- Firm-Product and Firm-Facility Network Datasets in Practice
- Dynamic Disruption Propagation Models Across Network Layers
- Supply Chain Risk Correlation Analysis via Shared-Neighbor Projection