## Network Level Metrics: Resilience, Complexity, and Concentration


### Overview

Network-level metrics evaluate the supply chain as a system of interconnected nodes and links rather than as a collection of individually measured suppliers or facilities. These metrics quantify structural properties, resilience, complexity, and concentration, that determine how a supply network responds to disruption, and are drawn substantially from graph theory and network science applied to supply chain topology.

### Why Node-Level Metrics Are Insufficient

Traditional performance metrics (on-time delivery, inventory turns, cost to serve) evaluate individual nodes or dyadic (buyer-supplier) relationships. A network can appear healthy on every individual node-level metric while still harboring severe structural fragility, for example, if many apparently independent Tier 1 suppliers all source a critical input from the same single Tier 3 facility. Network-level metrics exist specifically to surface this class of risk, which is invisible at the node level.

### Concentration Metrics

**Herfindahl-Hirschman Index (HHI) for Supply Base Concentration**

Adapted from antitrust economics, the HHI measures how concentrated spend or dependency is across a set of suppliers (or, upstream, how concentrated a critical input is across sub-suppliers).

$$\text{HHI} = \sum_{i=1}^{n} s_i^2$$

where $s_i$ is supplier $i$'s share (as a decimal or percentage) of total spend/volume for a given category.

**Example**

A company sources a critical component from 4 suppliers with the following volume shares: 55%, 25%, 12%, 8%.

$$\text{HHI} = 55^2 + 25^2 + 12^2 + 8^2 = 3{,}025 + 625 + 144 + 64 = 3{,}858$$

Using the standard antitrust-derived interpretation bands (on a 0–10,000 scale):

| HHI Range | Interpretation |
| --- | --- |
| Below 1,500 | Unconcentrated / diversified |
| 1,500–2,500 | Moderately concentrated |
| Above 2,500 | Highly concentrated |

An HHI of 3,858 indicates high concentration risk, driven primarily by the single supplier holding a 55% share.

**Key Points**

- HHI should be calculated not only at the direct (Tier 1) supplier level but, where visibility permits, at the sub-tier level for critical inputs, since apparent Tier 1 diversification can mask severe Tier 2/3 concentration
- Geographic concentration is a related and equally important measure: HHI calculated on supplier count converging on a single country, region, or even a single industrial park reveals geographic single points of failure distinct from corporate/supplier-entity concentration
- A high HHI is not automatically a problem to eliminate; it may reflect a deliberate strategic sourcing decision (e.g., a strategic partnership with volume-driven pricing benefits) and should be weighed against the resilience cost it introduces

### Complexity Metrics

**Node and Edge Density**

Network complexity is frequently characterized using basic graph metrics:

$$\text{Node Count} = \text{Total number of unique entities (suppliers, plants, DCs, transport lanes) in the mapped network}$$



$$\text{Edge Density} = \frac{\text{Actual Connections}}{\text{Maximum Possible Connections}} = \frac{E}{\binom{N}{2}}$$

where $E$ is the number of actual edges (relationships/flows) and $N$ is the number of nodes.

**Echelon Depth**

Echelon (tier) depth measures how many tiers separate the focal company from raw material origin for a given product or component. Products with deep echelon depth (5+ tiers to raw material) are structurally harder to gain visibility into and typically carry higher undetected risk.

**Betweenness Centrality**

Adapted from social network analysis, betweenness centrality identifies nodes that sit on a disproportionate share of shortest paths between other nodes in the network:

$$C_B(v) = \sum_{s \neq v \neq t} \frac{\sigma_{st}(v)}{\sigma_{st}}$$

where $\sigma_{st}$ is the total number of shortest paths between nodes $s$ and $t$, and $\sigma_{st}(v)$ is the number of those paths that pass through node $v$.

In supply chain application, a node (a single port, a single logistics provider, a single component supplier) with high betweenness centrality represents a structural chokepoint, disruption there affects a disproportionate share of total network flow, even if that node's individual spend or volume share looks unremarkable in isolation.

**Key Points**

- High edge density generally correlates with more redundancy and rerouting options but also higher coordination cost and complexity to manage
- Betweenness centrality analysis frequently surfaces "hidden" critical nodes, single ports, single freight forwarders, single certification bodies, that would not appear on any standard spend-based risk report
- Full network topology mapping (beyond Tier 1) requires either supplier self-disclosure, third-party supply chain mapping platforms, or transaction/customs data analysis, and is rarely complete in practice [Inference: the completeness achievable depends heavily on industry, regulatory disclosure requirements, and investment in mapping tools]

### Resilience Metrics

**Time to Recovery (TTR) and Time to Survive (TTS)**

Popularized by MIT's supply chain resilience research, these two metrics are used together to assess node-level and network-level resilience:

- **Time to Recovery (TTR)**: the time required for a specific node (a plant, a supplier facility) to return to full operating capacity after a disruption
- **Time to Survive (TTS)**: the maximum time the downstream network can continue to meet demand using existing inventory and alternate sources before a given node's disruption causes a stockout

$$\text{Resilience Gap} = \text{TTR} - \text{TTS}$$

A positive resilience gap (TTR exceeds TTS) indicates that a disruption at that node would cause a stockout before recovery is complete, a structural vulnerability. A negative or zero gap indicates the network can absorb the disruption without downstream impact.

**Example**

A critical semiconductor supplier has an estimated TTR of 120 days (based on facility rebuild/requalification time following a major disruption). The downstream network's current inventory buffer and alternate sourcing options provide a TTS of 75 days.

$$\text{Resilience Gap} = 120 - 75 = 45 \text{ days}$$

This 45-day gap represents the window during which the network would experience material stockout impact if this specific node were disrupted, and quantifies the priority level for mitigation investment (dual-sourcing, buffer inventory increase, or alternate qualification).

**Network Robustness Under Node Removal**

A more advanced resilience assessment simulates the removal of individual nodes (or combinations of nodes) from the network graph and measures the resulting drop in network connectivity or throughput capacity. Nodes whose removal causes disproportionate connectivity loss are structurally critical regardless of their individual spend or performance scorecard rating.

**Key Points**

- TTR is largely a supplier/facility-level physical and operational characteristic (equipment lead times, alternate facility availability, certification/requalification time); TTS is largely a function of the focal company's own buffer strategy (inventory, dual-sourcing, safety stock)
- Because TTS is within the focal company's control while TTR often is not, resilience investment frequently focuses on increasing TTS (buffer, dual-source qualification) for nodes where TTR cannot be reasonably shortened
- Resilience gap analysis should be prioritized by node criticality (using centrality and concentration metrics above) rather than attempted uniformly across the entire mapped network, since full TTR/TTS calculation for every node is typically not cost-justified

### Integrated Network Risk Framework (svg_diagram)

```mermaid
flowchart TD
    A["Network Topology Mapping
    (Nodes, Edges, Tiers)"] --> B["Concentration Analysis
    HHI by Supplier / Geography"]
    A --> C["Complexity Analysis
    Betweenness Centrality, Echelon Depth"]
    B --> D["Identify Structural
    Chokepoints"]
    C --> D
    D --> E["Resilience Assessment
    TTR vs TTS per Critical Node"]
    E --> F["Resilience Gap
    Prioritization"]
    F --> G["Mitigation Investment:
    Dual-Sourcing, Buffer Stock,
    Alternate Qualification"]
```

### Tiered Supply Chain Considerations

- **Visibility decay with tier distance is the central constraint on all network metrics in this section**: HHI, centrality, and TTR/TTS calculations are all most reliable at Tier 1 and progressively less reliable at Tier 2 and Tier 3, since underlying data availability decays with distance from the focal company.
- **Network metrics are most actionable when tied back to node-level and dyadic metrics**: a high-betweenness-centrality node identified through complexity analysis should trigger node-level scorecard scrutiny and TTR assessment specifically for that node, connecting network-level and supplier-level measurement layers rather than treating them as separate initiatives.
- **Tiered criticality flows downward, not just upward**: a Tier 3 raw material node with a poor resilience gap can create risk exposure for every Tier 1 supplier and end customer downstream of it, even though that Tier 3 node may never appear in the focal company's direct spend or scorecard systems.

### Common Pitfalls

- Calculating HHI only at the direct supplier (Tier 1) level and concluding the supply base is diversified, while sub-tier concentration remains unexamined and unknown
- Treating network mapping as a one-time project rather than a continuously maintained capability, causing topology data to become stale as the network evolves
- Prioritizing resilience investment by supplier spend size rather than by centrality and resilience gap, which misallocates mitigation budget toward large-but-replaceable suppliers instead of small-but-structurally-critical ones
- Assuming full n-tier visibility is achievable for all categories; in practice, visibility investment should be risk-prioritized toward categories with the highest business impact, since complete mapping of an entire supply base is rarely feasible

**Related Topics**

- Supply chain digital twin and network simulation modeling
- MIT Time to Recovery (TTR) / Time to Survive (TTS) resilience framework
- Herfindahl-Hirschman Index applications in antitrust and category management
- Graph theory fundamentals: centrality, density, and shortest-path analysis
- N-tier supply chain visibility platforms and data sourcing methods
- Dual-sourcing and supplier qualification lead time reduction strategies
- Business continuity planning and disruption scenario simulation