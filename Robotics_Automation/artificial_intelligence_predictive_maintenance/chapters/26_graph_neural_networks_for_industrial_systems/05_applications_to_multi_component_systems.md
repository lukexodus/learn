## Applications to Multi Component Systems


### Overview

Multi-component systems — fleets of similar assets, assemblies of heterogeneous interacting parts, or plant-wide networks of interconnected equipment — present prediction and maintenance-planning challenges that differ meaningfully from single-component RUL estimation. Graph neural networks, having established the representational (graph construction), architectural (GCN, ST-GNN), and mechanistic (fault propagation) foundations covered previously, can be applied to a range of concrete multi-component tasks: system-level RUL prediction that accounts for component interdependency, fleet-wide learning that shares statistical strength across similar assets, joint multi-component maintenance scheduling, and system-level reliability/risk assessment. This item surveys these application patterns, the specific modeling adaptations each requires, and the practical considerations in deploying GNN-based approaches across a real multi-component industrial system.

### Key Points

- **System-level vs. component-level RUL**: A multi-component system's overall RUL is not simply the minimum of its individual components' independently-estimated RULs when components interact — accounting for degradation dependency and load redistribution upon a component's failure can shift the effective system-level RUL.
- **Fleet-wide learning**: When many similar-but-not-identical assets exist (e.g., a fleet of pumps, a wind farm's turbines), a graph connecting these assets (by similarity, shared operating conditions, or physical proximity) allows a GNN to share learned degradation patterns across the fleet, which is particularly valuable when individual assets have limited historical data but the fleet in aggregate has substantial pooled data.
- **Joint maintenance scheduling**: Multi-component systems benefit from coordinated maintenance planning (e.g., grouping maintenance actions to reduce downtime, accounting for the fact that servicing one component may require taking a dependent component offline) rather than independently-optimized single-component schedules.
- **Heterogeneous component types**: Real multi-component systems often mix fundamentally different component types (mechanical, electrical, hydraulic) with different failure modes and different natural feature representations, requiring GNN architectures that can handle heterogeneous node and edge types (heterogeneous graph neural networks).
- **System-level reliability metrics**: Beyond individual component RUL, system-level metrics (overall system availability, probability of unplanned system-wide downtime) require reasoning about the graph structure's implications for redundancy, single points of failure, and combined failure-mode interactions.

### System-Level RUL with Component Interdependency

**System-Level vs. Independent Component RUL (svg_diagram)**

<svg viewBox="0 0 900 340" xmlns="http://www.w3.org/2000/svg">
<rect x="0" y="0" width="900" height="340" fill="#ffffff"/>
<text x="450" y="24" font-size="15" font-weight="bold" text-anchor="middle" font-family="sans-serif">Independent vs. Interdependent System RUL (svg_diagram)</text>

<text x="220" y="55" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle">Independent component RULs</text>

<rect x="100" y="80" width="80" height="35" fill="`#dbeafe`" stroke="`#1e40af`"/>

<text x="140" y="102" font-family="sans-serif" font-size="10" text-anchor="middle">C1: RUL=80</text>

<rect x="220" y="80" width="80" height="35" fill="`#fde68a`" stroke="`#b45309`"/>

<text x="260" y="102" font-family="sans-serif" font-size="10" text-anchor="middle">C2: RUL=50</text>

<rect x="340" y="80" width="80" height="35" fill="`#bbf7d0`" stroke="`#065f46`"/>

<text x="380" y="102" font-family="sans-serif" font-size="10" text-anchor="middle">C3: RUL=65</text>

<text x="260" y="150" font-family="sans-serif" font-size="11" text-anchor="middle">System RUL (naive) = min(80,50,65) = 50</text>

<text x="680" y="55" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle">Interdependent (graph-aware)</text>

<rect x="580" y="80" width="80" height="35" fill="`#dbeafe`" stroke="`#1e40af`"/>

<text x="620" y="102" font-family="sans-serif" font-size="10" text-anchor="middle">C1</text>

<rect x="700" y="80" width="80" height="35" fill="`#fca5a5`" stroke="`#991b1b`"/>

<text x="740" y="102" font-family="sans-serif" font-size="10" text-anchor="middle">C2 (fails)</text>

<rect x="820" y="80" width="60" height="35" fill="`#f59e0b`" stroke="`#b45309`"/>

<text x="850" y="102" font-family="sans-serif" font-size="9" text-anchor="middle">C3</text>

<line x1="660" y1="97" x2="700" y2="97" stroke="`#374151`" stroke-width="2"/>

<line x1="780" y1="97" x2="820" y2="97" stroke="`#374151`" stroke-width="2"/>

<text x="740" y="150" font-family="sans-serif" font-size="10" text-anchor="middle">C2 failure redistributes load → C3 degrades faster</text>

<text x="740" y="168" font-family="sans-serif" font-size="11" text-anchor="middle">System RUL < naive estimate of 50</text>

<text x="450" y="230" font-family="sans-serif" font-size="11" fill="`#6b7280`" text-anchor="middle">Graph-aware models can capture load redistribution and dependency effects</text>

<text x="450" y="248" font-family="sans-serif" font-size="11" fill="`#6b7280`" text-anchor="middle">that a per-component independent estimate structurally cannot represent</text>

</svg>

The naive approach to system-level RUL — taking the minimum of independently estimated per-component RULs, reflecting a series-reliability assumption that the system fails when its first component fails — ignores the possibility that a degrading (but not yet failed) component alters the degradation rate of connected components, for example via increased mechanical load, altered thermal environment, or compensatory operational changes. A GNN operating on the system graph can, in principle, learn these dependency effects directly from historical multi-component degradation data, producing a system-level RUL estimate that accounts for interaction effects a per-component independent model structurally cannot represent.

$$\text{RUL}_{system}^{naive} = \min_i \text{RUL}_i \qquad \text{(assumes independence, series structure)}$$



$$\text{RUL}_{system}^{graph-aware} = h_\psi\big(\{\text{GNN embeddings of all components}\}\big)$$

where $h_\psi$ is a learned aggregation function (e.g., an attention-weighted pooling or a small MLP over concatenated component embeddings) that can, in principle, learn a more accurate mapping than the naive minimum when interdependency effects are present and represented in training data.

### Fleet-Wide Learning via Similarity Graphs

For a fleet of similar assets (a wind farm's turbines, a fleet of delivery vehicles' engines, a set of nominally identical pumps across different plant sites), a graph can be constructed not from physical connectivity but from similarity or shared context — assets with similar operating conditions, similar manufacturing batch, or similar historical degradation patterns are connected. A GNN operating on this similarity graph allows information to be shared across assets during training and inference: an asset with limited operational history can benefit from the graph-propagated experience of similar assets with more extensive histories, a form of implicit multi-task or transfer learning enabled directly by the graph structure rather than requiring separate transfer-learning machinery.

$$A_{ij}^{similarity} = \begin{cases} 1 & \text{if } \text{sim}(\text{context}_i, \text{context}_j) \geq \tau \\ 0 & \text{otherwise} \end{cases}$$

where $\text{context}_i$ might encode operating regime, manufacturing metadata, or a learned embedding of historical operating patterns, and $\tau$ is a similarity threshold. [Inference] Fleet-wide graph-based learning is generally most beneficial when individual assets have limited historical data but the fleet in aggregate has substantial pooled data, and its benefit relative to simpler pooling approaches (e.g., training a single shared model across all assets without an explicit graph) should be validated empirically for a given fleet, since the graph structure's value depends on how genuinely informative the chosen similarity/connectivity criterion turns out to be.

### Heterogeneous Graph Neural Networks

Real multi-component systems often combine fundamentally different component types — motors, valves, sensors, control systems — each with distinct natural feature representations and failure modes. A heterogeneous graph neural network (HGNN) extends standard GCN-style message passing to handle multiple node types and multiple edge (relation) types, using type-specific transformation weights rather than a single shared weight matrix across all nodes and edges:

$$h_i^{(l+1)} = \sigma\left(\sum_{r \in \mathcal{R}} \sum_{j \in \mathcal{N}_r(i)} \frac{1}{c_{i,r}} W_r^{(l)} h_j^{(l)}\right)$$

where $\mathcal{R}$ is the set of relation types (e.g., "shares-shaft-with", "electrically-connected-to", "controls"), $\mathcal{N}_r(i)$ is the set of neighbors of node $i$ connected via relation $r$, $W_r^{(l)}$ is a relation-specific weight matrix, and $c_{i,r}$ is a relation-specific normalization constant. This relational-GCN (R-GCN) style formulation allows the model to learn that, for example, "shares-shaft-with" relationships propagate vibration-relevant information differently than "electrically-connected-to" relationships propagate current/voltage-relevant information, rather than forcing a single shared propagation rule across fundamentally different physical relationship types.

### Joint Multi-Component Maintenance Scheduling

Given system-level RUL and dependency-aware degradation predictions from a GNN, maintenance scheduling for a multi-component system can be framed as an optimization problem informed by the graph structure: components that are physically co-located or mechanically coupled (requiring the same equipment access or downtime window) can be grouped for joint maintenance ("opportunistic maintenance grouping"), reducing total downtime relative to independently-scheduled maintenance visits.

```mermaid
flowchart TD
    A[GNN-predicted per-component RUL and interdependency effects] --> B[Identify components with RUL within a shared maintenance window]
    B --> C{Physically/logistically groupable? e.g. shared access, shared downtime requirement}
    C -->|Yes| D[Group into single joint maintenance action]
    C -->|No| E[Schedule independently, but account for graph-predicted interaction effects on timing]
    D --> F[Optimize schedule against downtime cost, spare parts availability, crew allocation]
    E --> F
    F --> G[Final maintenance schedule]
```

### System-Level Reliability and Redundancy Modeling

Beyond RUL prediction, the graph structure itself encodes information relevant to system-level reliability analysis: identifying single points of failure (cut vertices/articulation points in the graph whose failure disconnects otherwise-connected subsystems), assessing redundancy (parallel paths providing alternative functional routes if one component fails), and computing system-level availability metrics that depend on this topology combined with individual component failure-rate estimates. [Unverified] While classical reliability engineering (fault tree analysis, reliability block diagrams) has long formalized these system-topology-aware calculations, the extent to which learned GNN-based approaches provide meaningfully better system-level reliability estimates compared to well-calibrated classical methods combined with accurate component-level RUL inputs is an active area of comparison in the literature rather than a settled result, and the choice between approaches should be informed by the specific system's data availability and the maturity of applicable classical reliability models for that system type.

### Example: Multi-Component System RUL with Heterogeneous GNN

```python
import torch
import torch.nn as nn
from torch_geometric.nn import HeteroConv, GCNConv, SAGEConv

class HeterogeneousSystemGNN(nn.Module):
    def __init__(self, node_feature_dims, hidden_dim, relations):
        """
        node_feature_dims: dict[node_type -> input feature dim]
        relations: list of (src_type, relation_name, dst_type) tuples
        """
        super().__init__()
        self.input_projs = nn.ModuleDict({
            ntype: nn.Linear(dim, hidden_dim)
            for ntype, dim in node_feature_dims.items()
        })

        conv_dict = {}
        for src_type, rel_name, dst_type in relations:
            conv_dict[(src_type, rel_name, dst_type)] = SAGEConv(
                (hidden_dim, hidden_dim), hidden_dim
            )
        self.hetero_conv1 = HeteroConv(conv_dict, aggr='mean')
        self.hetero_conv2 = HeteroConv(conv_dict, aggr='mean')

        self.rul_heads = nn.ModuleDict({
            ntype: nn.Linear(hidden_dim, 1) for ntype in node_feature_dims
        })

    def forward(self, x_dict, edge_index_dict):
        x_dict = {ntype: torch.relu(self.input_projs[ntype](x))
                  for ntype, x in x_dict.items()}

        x_dict = self.hetero_conv1(x_dict, edge_index_dict)
        x_dict = {k: torch.relu(v) for k, v in x_dict.items()}

        x_dict = self.hetero_conv2(x_dict, edge_index_dict)

        rul_preds = {ntype: self.rul_heads[ntype](x).squeeze(-1)
                     for ntype, x in x_dict.items()}
        return rul_preds
```

Usage for a heterogeneous plant graph with pumps, valves, and sensors as distinct node types:

```python
node_feature_dims = {'pump': 12, 'valve': 8, 'sensor': 4}
relations = [
    ('pump', 'shares_shaft', 'pump'),
    ('valve', 'controls_flow_to', 'pump'),
    ('sensor', 'monitors', 'pump'),
    ('sensor', 'monitors', 'valve'),
]

model = HeterogeneousSystemGNN(node_feature_dims, hidden_dim=32, relations=relations)
optimizer = torch.optim.Adam(model.parameters(), lr=1e-3)
criterion = nn.MSELoss()

for batch in heterogeneous_system_loader:
    optimizer.zero_grad()
    rul_preds = model(batch.x_dict, batch.edge_index_dict)
    loss = sum(criterion(rul_preds[ntype], batch.y_dict[ntype])
               for ntype in rul_preds if ntype in batch.y_dict)
    loss.backward()
    optimizer.step()
```

### Output

For a plant-wide system graph combining pumps, valves, and sensors as distinct node types, the trained heterogeneous GNN produces separate RUL predictions per component, each informed by type-appropriate message passing along the relevant relation types. Comparing this system's predicted degradation trajectories against a naive independent-component baseline typically reveals divergence specifically around components with strong upstream dependencies — for instance, a pump downstream of a degrading valve may show an accelerated predicted RUL decline in the graph-aware model that a per-component-only model, lacking access to the valve's condition, would not capture until the pump's own sensors directly reflected the effect.

### Common Pitfalls

- Applying a homogeneous GCN (single shared weight matrix) to a genuinely heterogeneous multi-component system, forcing fundamentally different relationship types (mechanical coupling, electrical connection, control signaling) through the same propagation rule and likely underfitting the type-specific dynamics each relation actually carries.
- Assuming fleet similarity graphs constructed from superficial metadata (same model number, same installation date) genuinely capture degradation-relevant similarity, when actual operating conditions or environmental factors may cause nominally similar assets to degrade quite differently.
- Using naive minimum-of-independent-RULs as a system-level estimate without checking whether the target system exhibits meaningful component interdependency; for systems where components genuinely degrade independently, the added complexity of an interaction-aware graph model may provide little benefit over the simpler approach.
- Neglecting to validate whether historical data actually contains examples of the interdependency effects (e.g., load redistribution after a component failure) the model is expected to learn — without such examples in training data, a graph-aware model cannot learn effects it has never observed, regardless of architectural sophistication.
- Treating GNN-based system reliability estimates as a wholesale replacement for established reliability engineering methods (fault tree analysis, reliability block diagrams) without validating agreement or understanding where the two approaches might diverge and why.

### Comparison of Multi-Component Application Patterns

| Application | Graph construction basis | Key modeling requirement | Primary benefit over independent per-component approach |
| --- | --- | --- | --- |
| System-level RUL with interdependency | Physical/functional connectivity | Interaction-aware aggregation head | Captures load redistribution and dependency effects |
| Fleet-wide learning | Similarity/shared-context edges | Effective information sharing across assets | Improved performance for data-limited individual assets |
| Heterogeneous multi-type systems | Physical/functional, multiple relation types | Relation-specific message passing (R-GCN/HGNN) | Respects distinct physics of different relationship types |
| Joint maintenance scheduling | Physical/logistical grouping constraints | GNN predictions feed a downstream scheduling optimizer | Reduced total downtime via coordinated action |
| System reliability/redundancy | Full system topology | Graph-topology-aware availability computation | Identifies single points of failure and redundancy paths |

**Related Topics**

- Relational GCN (R-GCN) and Heterogeneous Graph Neural Network Architectures
- Fleet-Wide Transfer Learning and Similarity Graph Construction
- Classical Reliability Engineering: Fault Tree Analysis and Reliability Block Diagrams
- Opportunistic and Grouped Maintenance Scheduling Optimization
- Load Redistribution Modeling for Interdependent Component Degradation
- Graph-Based Root-Cause Analysis Applied to Multi-Component Incident History