## Graph Representation of Industrial Systems


### Overview

Industrial systems — factories, power grids, process plants, fleets of interconnected machines — are naturally structured as networks of interacting components rather than as independent, isolated sensor streams. A pump's degradation can be influenced by upstream valve behavior; a bearing's failure mode can propagate vibration to mechanically coupled components; a power transformer's loading depends on the topology of the grid it sits within. Representing such a system as a graph — nodes for components, edges for physical, functional, or causal relationships — makes this relational structure explicit and available to a model, in contrast to treating each component's sensor stream as an independent time series. This item covers how to construct a graph representation of an industrial system suitable as input to graph neural networks, the design choices involved in defining nodes, edges, and their associated features, and how graph structure choices interact with downstream predictive maintenance objectives.

### Key Points

- **Nodes represent components**: Individual machines, sub-assemblies, sensors, or even process stages can serve as graph nodes, depending on the granularity appropriate to the modeling task.
- **Edges represent relationships**: Physical connectivity (piping, shafts, electrical connections), functional dependency (one component's output feeds another's input), spatial proximity, or statistically/causally inferred relationships can all define edges, and the choice materially affects what a downstream GNN can learn.
- **Node and edge features**: Each node typically carries a feature vector (sensor readings, health indicators, static metadata like component type or age); edges can also carry features (physical distance, pipe diameter, historical correlation strength) when the relationship has a meaningful associated quantity.
- **Static vs. dynamic graphs**: A static graph assumes fixed topology (justified when physical connectivity does not change), while a dynamic graph updates its structure over time (e.g., a data-driven correlation graph that is recomputed periodically, or a system where components are added/removed/reconfigured operationally).
- **Graph construction methods**: Physical/topological (derived from system schematics or piping and instrumentation diagrams), knowledge-based (derived from domain expert-specified functional dependencies), and data-driven (inferred from statistical correlation or causal discovery methods applied to historical sensor data) are the three primary approaches, often combined in practice.
- **Granularity trade-off**: A coarser graph (one node per machine) is more tractable and interpretable but discards intra-component structure; a finer graph (one node per sensor or per subcomponent) captures more detail but increases graph size and can introduce noise if edges are not well-justified at that granularity.

### From Physical System to Graph

**Industrial System as a Graph (svg_diagram)**

<svg viewBox="0 0 900 400" xmlns="http://www.w3.org/2000/svg">
<rect x="0" y="0" width="900" height="400" fill="#ffffff"/>
<text x="450" y="24" font-size="15" font-weight="bold" text-anchor="middle" font-family="sans-serif">Industrial System Graph Representation (svg_diagram)</text>
<!-- physical system left -->

<text x="200" y="60" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle">Physical System (P&ID view)</text>

<rect x="100" y="90" width="70" height="40" fill="`#dbeafe`" stroke="`#1e40af`"/>

<text x="135" y="113" font-family="sans-serif" font-size="10" text-anchor="middle">Pump P1</text>

<rect x="230" y="90" width="70" height="40" fill="`#fde68a`" stroke="`#b45309`"/>

<text x="265" y="113" font-family="sans-serif" font-size="10" text-anchor="middle">Valve V1</text>

<rect x="100" y="180" width="70" height="40" fill="`#bbf7d0`" stroke="`#065f46`"/>

<text x="135" y="203" font-family="sans-serif" font-size="10" text-anchor="middle">Motor M1</text>

<rect x="230" y="180" width="70" height="40" fill="`#fecaca`" stroke="`#991b1b`"/>

<text x="265" y="203" font-family="sans-serif" font-size="10" text-anchor="middle">Tank T1</text>

<line x1="170" y1="110" x2="230" y2="110" stroke="#374151" stroke-width="2"/>
<line x1="135" y1="130" x2="135" y2="180" stroke="#374151" stroke-width="2"/>
<line x1="265" y1="130" x2="265" y2="180" stroke="#374151" stroke-width="2"/>
<!-- arrow to graph -->
<line x1="330" y1="160" x2="420" y2="160" stroke="#374151" stroke-width="2" marker-end="url(#gr)"/>
<text x="375" y="145" font-family="sans-serif" font-size="10" text-anchor="middle">graph</text>
<text x="375" y="180" font-family="sans-serif" font-size="10" text-anchor="middle">construction</text>
<!-- graph representation right -->

<text x="680" y="60" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle">Graph G = (V, E)</text>

<circle cx="620" cy="110" r="26" fill="#dbeafe" stroke="#1e40af" stroke-width="2"/>
<text x="620" y="115" font-family="sans-serif" font-size="10" text-anchor="middle">P1</text>
<circle cx="740" cy="110" r="26" fill="#fde68a" stroke="#b45309" stroke-width="2"/>
<text x="740" y="115" font-family="sans-serif" font-size="10" text-anchor="middle">V1</text>
<circle cx="620" cy="220" r="26" fill="#bbf7d0" stroke="#065f46" stroke-width="2"/>
<text x="620" y="225" font-family="sans-serif" font-size="10" text-anchor="middle">M1</text>
<circle cx="740" cy="220" r="26" fill="#fecaca" stroke="#991b1b" stroke-width="2"/>
<text x="740" y="225" font-family="sans-serif" font-size="10" text-anchor="middle">T1</text>
<line x1="646" y1="110" x2="714" y2="110" stroke="#374151" stroke-width="2"/>
<line x1="620" y1="136" x2="620" y2="194" stroke="#374151" stroke-width="2"/>
<line x1="740" y1="136" x2="740" y2="194" stroke="#374151" stroke-width="2"/>

<text x="680" y="290" font-family="sans-serif" font-size="10" fill="`#6b7280`" text-anchor="middle">Each node: feature vector (sensor readings, HI, metadata)</text>

<text x="680" y="308" font-family="sans-serif" font-size="10" fill="`#6b7280`" text-anchor="middle">Each edge: physical/functional relationship, optionally with edge features</text>

<defs>
<marker id="gr" markerWidth="8" markerHeight="8" refX="6" refY="3" orient="auto">
<path d="M0,0 L6,3 L0,6 Z" fill="#374151"/>
</marker>
</defs>
</svg>

### Formal Graph Definition

A graph representation of an industrial system is defined as $G = (V, E)$, where:

$$V = \{v_1, v_2, \dots, v_N\}, \qquad E \subseteq V \times V$$

Each node $v_i$ has an associated feature vector $x_i \in \mathbb{R}^d$, which can vary over time in the dynamic-node-feature case:

$$X \in \mathbb{R}^{N \times d}, \qquad X_t \in \mathbb{R}^{N \times d} \text{ (time-indexed feature matrix)}$$

The graph structure is commonly encoded as an adjacency matrix $A \in \{0,1\}^{N \times N}$ (or $A \in \mathbb{R}^{N \times N}$ for weighted edges):

$$A_{ij} = \begin{cases} 1 & \text{if edge exists between } v_i \text{ and } v_j \\ 0 & \text{otherwise} \end{cases}$$

For directed relationships (e.g., process flow direction, causal influence), $A$ is asymmetric ($A_{ij} \neq A_{ji}$ in general); for symmetric physical connections (a shared shaft, a bidirectional communication link), $A$ is symmetric.

### Node Definition Choices

The choice of what constitutes a node depends on the modeling objective and available data granularity:

- **Machine-level nodes**: Each physical asset (pump, motor, compressor) is a single node, with node features aggregating that asset's full sensor suite into one vector (or a learned per-asset embedding). Appropriate when the prediction target is machine-level (e.g., machine-level RUL) and cross-machine interaction is the primary phenomenon of interest.
- **Sensor-level nodes**: Each individual sensor channel is its own node, with edges representing spatial or functional proximity between sensors (potentially within the same machine as well as across machines). Appropriate when fine-grained localization of a developing fault is important, or when sensor-to-sensor relationships (rather than machine-to-machine relationships) carry the relevant signal.
- **Process-stage nodes**: Nodes represent stages of a production process (e.g., stages of a manufacturing line) rather than individual physical machines, appropriate for process-level anomaly detection or throughput/quality prediction tasks where the machine-level detail is a lower priority than the process flow structure.
- **Hierarchical/multi-level nodes**: Some designs use a hierarchical graph with machine-level nodes connected to their constituent sensor-level nodes, allowing a GNN to reason at both granularities simultaneously via hierarchical pooling.

### Edge Definition Methods

**1. Physical/topological edges**: Derived directly from system schematics, piping and instrumentation diagrams (P&IDs), electrical single-line diagrams, or CAD/BIM models. Edges represent genuine physical connections (shared piping, shaft coupling, electrical circuit membership). This approach requires access to accurate as-built system documentation, and produces a static graph unless the physical configuration itself changes (e.g., valve reconfiguration, equipment replacement).

**2. Knowledge-based / expert-specified edges**: Domain experts specify functional dependencies that may not correspond to direct physical connection — for example, "compressor discharge pressure functionally depends on upstream filter condition" even if the filter and compressor communicate no direct physical signal path relevant to the model. This approach captures domain expertise not readily inferable from data alone, but requires expert time and is subject to the completeness and correctness of that expert knowledge.

**3. Data-driven / statistically inferred edges**: Edges are inferred from historical sensor data via correlation analysis, mutual information, transfer entropy, or formal causal discovery algorithms (e.g., PC algorithm, Granger causality for time series). This approach requires no manual specification but risks encoding spurious statistical relationships as edges, particularly when historical data is limited or when unmeasured confounding variables exist.

**4. Learned/attention-based edges**: Rather than fixing the graph structure in advance, some GNN architectures (e.g., Graph Attention Networks) learn edge importance weights end-to-end alongside the primary prediction task, effectively treating the graph structure itself as (partially) learnable — this can be combined with a fixed candidate edge set (e.g., all physically plausible connections) whose weights are then learned, rather than learning structure entirely from scratch.

### Comparing Edge Construction Methods

| Method | Requires labeled/historical data | Requires domain expertise | Captures unknown/emergent relationships | Risk of spurious edges |
| --- | --- | --- | --- | --- |
| Physical/topological | No | Requires schematics access | No (limited to known physical structure) | Low |
| Knowledge-based/expert | No | High | Partially (expert-known but non-physical dependencies) | Low–moderate (expert error) |
| Data-driven/statistical | Yes | Low | Yes | Moderate–high (spurious correlation) |
| Learned/attention-based | Yes (needs training signal) | Low–moderate (for candidate set) | Yes, within candidate structure | Low (learned end-to-end with task objective) |

### Node and Edge Feature Design

Node features for a predictive maintenance graph typically include:

- Raw or preprocessed sensor readings (possibly windowed, i.e., a short recent history rather than a single instantaneous reading)
- Derived health indicators (as covered under representation learning for health indicators)
- Static metadata (component type, manufacturer, installation date, criticality rating)
- Operating context (current load, operating mode)

Edge features, where the relationship has a naturally associated quantity, can include:

- Physical distance or pipe/cable length
- Historical correlation strength or transfer-entropy magnitude (for data-driven edges)
- Relationship type (categorical: "shares shaft", "shares power bus", "process-flow-adjacent") as a one-hot or embedded feature
- Time delay (for relationships with a physically meaningful propagation lag, e.g., fluid transit time between connected components)

### Example: Constructing a Graph Representation in PyTorch Geometric

```python
import torch
from torch_geometric.data import Data
import numpy as np

def build_static_topology_graph(component_names, physical_edges, node_features):
    """
    component_names: list of str, node identifiers
    physical_edges: list of (src_name, dst_name) tuples from P&ID
    node_features: dict[name -> np.array] of per-node feature vectors
    """
    name_to_idx = {name: i for i, name in enumerate(component_names)}

    edge_index = []
    for src, dst in physical_edges:
        i, j = name_to_idx[src], name_to_idx[dst]
        edge_index.append([i, j])
        edge_index.append([j, i])  # treat as undirected unless direction is meaningful

    edge_index = torch.tensor(edge_index, dtype=torch.long).t().contiguous()

    x = torch.tensor(
        np.stack([node_features[name] for name in component_names]),
        dtype=torch.float
    )

    return Data(x=x, edge_index=edge_index)


def build_correlation_graph(sensor_readings, threshold=0.7):
    """
    sensor_readings: (n_sensors, T) array of historical sensor time series
    threshold: minimum absolute correlation to create an edge
    """
    corr_matrix = np.corrcoef(sensor_readings)
    n_sensors = corr_matrix.shape[0]

    edge_index = []
    edge_weight = []
    for i in range(n_sensors):
        for j in range(n_sensors):
            if i != j and abs(corr_matrix[i, j]) >= threshold:
                edge_index.append([i, j])
                edge_weight.append(abs(corr_matrix[i, j]))

    edge_index = torch.tensor(edge_index, dtype=torch.long).t().contiguous()
    edge_weight = torch.tensor(edge_weight, dtype=torch.float)

    return edge_index, edge_weight


# Example usage
components = ['Pump_P1', 'Valve_V1', 'Motor_M1', 'Tank_T1']
edges = [('Pump_P1', 'Valve_V1'), ('Pump_P1', 'Motor_M1'), ('Valve_V1', 'Tank_T1')]
features = {name: np.random.randn(8) for name in components}  # placeholder feature vectors

graph = build_static_topology_graph(components, edges, features)
print(graph)  # Data(x=[4, 8], edge_index=[2, 6])
```

### Output

For a system with $N=4$ components and 3 physical connections, the resulting graph object holds a $4 \times d$ node feature matrix and a $2 \times 6$ edge index tensor (3 physical edges represented bidirectionally as 6 directed entries). This graph object serves as the direct input to a downstream graph neural network (message passing, graph convolution, or graph attention layers), which will use the edge structure to determine which node feature vectors are aggregated together at each layer — a capability entirely absent when the same node feature vectors are instead treated as independent, unconnected time series.

### Graph Construction Decision Process

```mermaid
flowchart TD
    A[Industrial system to model] --> B{Accurate P&ID / schematic available?}
    B -->|Yes| C[Physical/topological edge construction]
    B -->|No| D{Domain experts available?}
    D -->|Yes| E[Knowledge-based edge specification]
    D -->|No| F{Sufficient historical sensor data?}
    F -->|Yes| G[Data-driven correlation/causal discovery]
    F -->|No| H[Default to fully-connected or nearest-neighbor graph as fallback]
    C --> I[Combine with data-driven edges to capture non-physical dependencies]
    E --> I
    G --> I
    I --> J[Validate edges against downstream task performance]
```

### Common Pitfalls

- Constructing a purely data-driven correlation graph without physical validation, risking spurious edges from confounded or coincidentally correlated sensor pairs that do not reflect genuine physical or functional relationships.
- Choosing node granularity (machine-level vs. sensor-level) without considering the actual prediction target's natural granularity, leading to an overly coarse graph that discards fault-localization detail or an overly fine graph that introduces unnecessary noise and computational cost.
- Treating a genuinely dynamic system topology (reconfigurable piping, switchable electrical buses) as a fixed static graph, silently invalidating the graph structure during operational states where the true connectivity differs from the assumed default configuration.
- Omitting edge direction for relationships that are genuinely directional (e.g., process flow, causal influence), which discards information a directed GNN architecture could otherwise exploit.
- Building the graph once from initial system documentation and never revisiting it as the physical system is modified (equipment replacement, retrofit, re-piping), causing a slow drift between the assumed graph structure and the actual system.

**Related Topics**

- Graph Neural Network Architectures: GCN, GraphSAGE, and Graph Attention Networks
- Dynamic and Temporal Graph Construction for Evolving Industrial Systems
- Causal Discovery Methods for Data-Driven Edge Inference (Granger Causality, PC Algorithm)
- Hierarchical Graph Pooling for Multi-Granularity Industrial Asset Modeling
- Fault Propagation Modeling via Message Passing on Industrial Graphs
- Graph-Based Fleet-Wide RUL Prediction Across Interconnected Assets