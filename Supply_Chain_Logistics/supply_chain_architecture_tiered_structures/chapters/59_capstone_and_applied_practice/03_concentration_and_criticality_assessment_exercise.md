## Concentration and Criticality Assessment Exercise

### Purpose and Scope

This exercise operationalizes a completed and classified tier map into a quantified risk surface by measuring two distinct but related properties for every node and edge: **concentration** (how dependent the network is on a small number of entities, locations, or paths) and **criticality** (how severe the consequence would be if a given node or edge failed). Tier mapping produces the graph; supplier classification labels the nodes; this exercise scores the graph so that finite risk-mitigation resources can be allocated to the highest-impact points rather than spread uniformly.

Concentration and criticality are analytically separable: a node can be highly concentrated (single-sourced) but low criticality (a low-cost, easily substitutable commodity part), and conversely a node can be low-concentration (many alternate suppliers exist) but high criticality if switching lead time exceeds the focal firm's tolerance during a demand spike. Treating them as a single composite score too early collapses information the exercise is meant to surface.

### Concentration Metrics

#### 1. Supplier Concentration (Single/Sole/Dual-Source Ratios)

- **Single-sourced:** Only one qualified supplier exists for a given input, whether by contract or by technical/regulatory constraint.
- **Sole-sourced:** A stricter case — only one supplier *can* provide the input (patented process, unique tooling, regulatory approval tied to one facility), even if the firm wanted alternatives.
- **Dual/multi-sourced:** Two or more qualified, currently active suppliers.

A standard aggregate measure is the **Herfindahl-Hirschman Index (HHI)** applied to supplier spend or volume share for a given component:

$$HHI = \sum_{i=1}^{n} s_i^2$$

where $s_i$ is supplier $i$'s share (as a proportion) of total volume or spend for that component. HHI ranges from near-0 (perfectly diversified) to 1 (single supplier, complete concentration). Values above roughly 0.25 are conventionally treated as highly concentrated in antitrust and supply-risk literature alike. [Inference — the 0.25 threshold is a widely cited convention rather than a universal fixed standard; some organizations use 0.15/0.25 tiered bands]

#### 2. Geographic Concentration

Measures whether multiple nominally distinct suppliers share underlying geographic exposure — a common blind spot where "multi-sourcing" on paper is geographically single-sourced in practice (e.g., three legally distinct Tier 2 suppliers all operating out of the same industrial zone or seismic/flood risk region).

- Facility-level geocoding of all nodes
- Overlay against hazard layers (seismic, flood, hurricane, drought/water-stress indices) and geopolitical risk indices
- Cluster analysis to detect co-located "independent" suppliers

#### 3. Facility/Site Concentration

Distinct from supplier-entity concentration: a single supplier may operate multiple plants (mitigating risk), or conversely, multiple contractually distinct suppliers may all draw from a shared upstream facility (masking true concentration one tier further up).

#### 4. Logistics/Route Concentration

Concentration is not only supplier-side. A tier map's edges (shipping lanes, ports, transport modes) can themselves be concentrated — e.g., all Tier 1-to-focal-firm shipments transiting a single port or strait, creating a chokepoint independent of supplier diversity.

### Criticality Metrics

#### 1. Financial/Revenue Criticality

Proportion of focal product revenue or margin exposed if the node fails. Typically modeled as a function of:

- Bill-of-materials cost weight of the component
- Substitutability (can an alternate part/material be qualified quickly, or does it require re-engineering/re-certification)
- Inventory buffer (days of supply on hand)

#### 2. Time-to-Recovery / Lead Time Criticality

$$Criticality_{time} = \frac{Qualification\ Lead\ Time_{alt} - Buffer\ Stock\ Coverage}{Demand\ Rate}$$

A node whose failure requires a long alternate-supplier qualification cycle (regulatory approval, tooling lead time, quality certification) relative to available buffer stock represents high time-criticality even at moderate financial weight.

#### 3. Node Centrality (Network-Structural Criticality)

Graph-theoretic measures applied directly to the tier map, treating it as a directed graph:

- **Degree centrality:** Number of direct connections a node has; a high-degree Tier 2 node feeding many Tier 1 suppliers is structurally critical even if each individual edge looks low-risk.
- **Betweenness centrality:** How often a node lies on the shortest path between other node pairs — high betweenness indicates a structural chokepoint.
- **Eigenvector centrality / PageRank-style measures:** Weight a node's importance by the importance of the nodes connected to it, surfacing indirect concentration (e.g., a seemingly minor Tier 3 chemical supplier that happens to feed several otherwise-independent Tier 2 nodes).

**Example**

In a tier map with 40 Tier 2 nodes, a graph query for `betweenness_centrality > 95th percentile` combined with `single_sourced = true` typically identifies the small set (often under 5% of nodes) responsible for a disproportionate share of network-wide disruption exposure — consistent with the general finding in supply network research that risk exposure concentrates in a small subset of "super-critical" nodes. [Inference — exact proportions are network-specific and cited figures vary by study/industry]

### Combined Concentration-Criticality Matrix

Once both dimensions are scored (typically normalized 0–1 or into discrete bands: Low/Medium/High), nodes are plotted on a 2x2 or 3x3 matrix to prioritize mitigation:

```mermaid
quadrantChart
    title Concentration vs Criticality Prioritization
    x-axis Low Concentration --> High Concentration
    y-axis Low Criticality --> High Criticality
    quadrant-1 Priority 1: Immediate Mitigation
    quadrant-2 Priority 2: Monitor and Build Redundancy
    quadrant-3 Priority 4: Routine Monitoring
    quadrant-4 Priority 3: Diversification Candidate
```

- **High concentration + high criticality (Priority 1):** Immediate action — dual-sourcing initiatives, safety stock increases, or supplier financial health monitoring.
- **Low concentration + high criticality (Priority 2):** Already diversified, but consequence of any single failure remains severe — maintain contingency plans and monitor supplier health even though redundancy exists.
- **High concentration + low criticality (Priority 3):** Diversification is worthwhile but not urgent, since impact of failure is contained.
- **Low concentration + low criticality (Priority 4):** Routine monitoring only.

### Exercise Procedure

```mermaid
flowchart TD
    A[Validated Tier Map + Classification Registry] --> B[Compute HHI per component/node]
    B --> C[Compute geographic/facility overlap clustering]
    C --> D[Compute node centrality metrics on graph]
    D --> E[Compute financial and time-to-recovery criticality per node]
    E --> F[Normalize and plot Concentration-Criticality Matrix]
    F --> G[Assign mitigation priority tier]
    G --> H[Route Priority 1/2 nodes to dedicated risk mitigation workstream]
```

### Output: Example Node Scorecard

| Node ID | Component | HHI | Geo Cluster Flag | Betweenness (pctile) | Financial Weight | Qualification Lead Time (alt) | Priority |
| --- | --- | --- | --- | --- | --- | --- | --- |
| N2 | Cathode Materials Ltd. | 0.71 | Yes (single region) | 97th | 18% of BOM cost | 9 months | Priority 1 |
| N1 | Cell Manufacturer Co. | 0.40 | No | 60th | 35% of BOM cost | 4 months | Priority 2 |
| N7 | Fastener Supplier Inc. | 0.12 | No | 15th | 0.5% of BOM cost | 2 weeks | Priority 4 |

### Common Pitfalls

- **Scoring criticality using financial weight alone**, ignoring qualification/re-certification lead time — a cheap component with a 12-month re-qualification cycle can outrank an expensive, easily substitutable one.
- **Treating multi-sourcing as sufficient mitigation without geographic overlap analysis**, leaving "diversified" categories exposed to a single regional event.
- **Computing centrality on an incomplete or stale tier map** — network-structural criticality measures are highly sensitive to missing edges/nodes, understating true concentration wherever visibility gaps exist upstream.
- **One-time scoring without a refresh cadence**, since concentration shifts as suppliers merge, exit, or shift production footprints.

**Next Steps**

- Disruption Propagation Modeling Using a Constructed Tier Map
- Dual-Sourcing and Supplier Diversification Strategy Design
- Safety Stock and Buffer Policy Design for High-Criticality Nodes
- Network Centrality Algorithms Applied to Supply Chain Graphs
- Scenario Planning for Priority 1 Node Failure Events