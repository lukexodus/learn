## Graph Neural Networks and Link Prediction for Supply Networks


### Conceptual Foundation

Graph Neural Networks (GNNs) are a class of deep learning architectures designed to operate directly on graph-structured data, learning representations that incorporate both node-level features and the relational structure connecting nodes. In supply chain analytics, this maps naturally onto multi-tier supply networks: nodes represent entities (suppliers, manufacturers, distributors, logistics providers), edges represent relationships (material flow, ownership, contractual ties, shared geography), and node/edge features capture attributes (financial health, capacity, historical performance, transaction volume). Where classical machine learning models covered under forecasting and risk prediction typically treat each entity's features independently (a tabular row per supplier), GNNs explicitly model **relational dependence** — a supplier's risk or importance is learned as a function of both its own attributes and the attributes and structure of its neighborhood in the network, which is directly relevant to problems where risk and value genuinely propagate through connections rather than existing in isolation.

**Link prediction** is a specific, high-value GNN application for supply chains: predicting the likelihood that an edge (relationship) exists or will form between two nodes that are not currently observed as connected — directly addressing the well-documented **multi-tier visibility gap**, where most firms have reliable data on direct (Tier 1) suppliers but must infer probable Tier 2 and Tier 3 relationships from indirect signals.

### Key Points

- The central operation in most GNN architectures is **message passing** (or neighborhood aggregation): each node iteratively updates its representation (embedding) by aggregating information from its neighbors, so that after $k$ layers, a node's embedding reflects information from its $k$-hop neighborhood.
- GNNs produce **node embeddings** — dense vector representations that encode both feature and structural information — which can then be used for downstream tasks: **node classification** (e.g., predicting supplier risk category), **link prediction** (e.g., inferring hidden Tier 2 relationships), and **graph classification** (e.g., classifying entire regional sub-network resilience profiles).
- Unlike traditional graph algorithms (centrality measures, percolation analysis) which operate purely on graph topology, GNNs jointly leverage **node/edge features and topology**, allowing them to generalize to unseen nodes or predict relationships using both relational and attribute-based signals.
- GNNs are inherently well-suited to **inductive** settings (generalizing to new nodes not seen during training, such as a newly onboarded supplier) when architected appropriately (e.g., GraphSAGE), as opposed to purely **transductive** methods that can only make predictions about nodes present in the original training graph.

### Core GNN Architectures

**Graph Convolutional Networks (GCN)**

GCNs generalize the convolution operation from grid-structured data (images) to graph-structured data, updating each node's representation via a normalized aggregation of neighbor features:

$$H^{(l+1)} = \sigma\left(\tilde{D}^{-1/2}\tilde{A}\tilde{D}^{-1/2}H^{(l)}W^{(l)}\right)$$

where $\tilde{A} = A + I$ is the adjacency matrix with added self-loops, $\tilde{D}$ is the corresponding degree matrix, $H^{(l)}$ is the node feature matrix at layer $l$, $W^{(l)}$ is a learnable weight matrix, and $\sigma$ is a nonlinear activation function (Kipf & Welling, 2017). GCNs are transductive by default (the fixed graph Laplacian is baked into training), limiting straightforward extension to previously unseen nodes.

**GraphSAGE (Graph Sample and Aggregate)**

GraphSAGE (Hamilton, Ying, Leskovec, 2017) introduces an **inductive** framework by learning an aggregator function (mean, LSTM, or pooling-based) that can be applied to any node's sampled neighborhood, rather than requiring the full graph structure at training time. This is particularly relevant for supply networks, which grow continuously (new suppliers onboarded, new routes established) — GraphSAGE-style architectures can generate embeddings for newly added nodes without full model retraining, using only the new node's local neighborhood.

**Graph Attention Networks (GAT)**

GATs (Veličković et al., 2018) introduce learned **attention weights** over a node's neighbors, allowing the model to assign different importance to different neighboring nodes rather than uniform or degree-based averaging:

$$\alpha_{ij} = \frac{\exp\left(\text{LeakyReLU}\left(a^T[Wh_i \| Wh_j]\right)\right)}{\sum_{k \in \mathcal{N}(i)} \exp\left(\text{LeakyReLU}\left(a^T[Wh_i \| Wh_k]\right)\right)}$$

In a supply chain context, this allows the model to learn, for instance, that a supplier's relationship with a high-volume, high-criticality customer should be weighted more heavily in its risk embedding than a minor, low-volume relationship — an interpretable and practically meaningful property for supply chain risk modeling.

**Relational GNNs (R-GCN)**

Standard GNN formulations assume a single, homogeneous edge type. Supply networks typically have **multiple relationship types** simultaneously (ownership, material flow, logistics contract, shared facility) — **Relational Graph Convolutional Networks (R-GCN)** (Schlichtkrull et al., 2018) extend the GCN formulation with relation-specific weight matrices, enabling the model to learn distinct aggregation patterns for each edge type, which is directly applicable to the heterogeneous, multi-relational nature of real supply chain graphs.

### Link Prediction Methodology

**Problem Formulation**

Given an observed graph $G = (V, E)$, link prediction estimates the likelihood of an edge $(u,v)$ existing, for pairs not present in $E$ (or, in a temporal setting, predicts which edges will form in the future given the graph's evolution history).

**Standard Pipeline**

1. **Generate node embeddings** using a GNN encoder (GCN, GraphSAGE, GAT, or R-GCN) trained on the observed portion of the graph.
2. **Score candidate node pairs** using a **decoder** function applied to the pair of embeddings — common choices include the dot product $\hat{y}_{uv} = \sigma(z_u^T z_v)$, a bilinear form $\hat{y}_{uv} = \sigma(z_u^T W z_v)$, or a small feedforward network applied to the concatenated embeddings.
3. **Train end-to-end** using a binary cross-entropy loss over observed (positive) edges and sampled (negative) non-edges:

$$\mathcal{L} = -\sum_{(u,v) \in E} \log \hat{y}_{uv} - \sum_{(u,v) \in E^-} \log(1 - \hat{y}_{uv})$$

where $E^-$ is a set of **negative samples** — node pairs without an observed edge, typically sampled randomly or via more sophisticated hard-negative-mining strategies.

**Example — Inferring Hidden Tier 2 Relationships:**

An OEM has complete Tier 1 supplier data and partial, self-reported Tier 2 data (many Tier 1 suppliers do not fully disclose their own supplier base). By training a GNN on the observed graph — incorporating node features such as industry sector, geographic region, company size, and known transaction volumes, alongside the partially observed edge structure — link prediction can estimate the probability that an undisclosed relationship exists between a specific Tier 1 supplier and a specific known Tier 2 candidate entity (e.g., inferred from public trade data, customs records, or shared facility addresses), producing a ranked list of most-probable hidden dependencies to prioritize for direct verification or contractual disclosure requests — a substantially more targeted approach than exhaustive manual multi-tier mapping.

```mermaid
flowchart TD
    A[Construct heterogeneous supply graph: nodes, edges, features] --> B{Multiple relation types present?}
    B -->|Yes| C[Use R-GCN with relation-specific weights]
    B -->|No, homogeneous| D{Need inductive generalization to new nodes?}
    D -->|Yes| E[Use GraphSAGE-style sampling and aggregation]
    D -->|No, fixed graph| F[Use GCN or GAT]
    C --> G[Train GNN encoder to produce node embeddings]
    E --> G
    F --> G
    G --> H[Apply link prediction decoder: dot product or bilinear scoring]
    H --> I[Train with binary cross-entropy over positive edges and sampled negatives]
    I --> J[Score candidate unobserved node pairs]
    J --> K[Rank candidate hidden relationships by predicted probability]
    K --> L[Prioritize for verification: disclosure request, customs data cross-check]
```

### Python Implementation Pattern (PyTorch Geometric)

```python
import torch
import torch.nn.functional as F
from torch_geometric.nn import GraphSAGE
from torch_geometric.utils import negative_sampling
from torch_geometric.data import Data

# Assume: node_features (N x F tensor), edge_index (2 x E tensor) from supply graph construction
# node_features: e.g., [sector_encoding, region_encoding, size, financial_ratios...]

class LinkPredictionModel(torch.nn.Module):
    def __init__(self, in_channels, hidden_channels, out_channels):
        super().__init__()
        self.encoder = GraphSAGE(in_channels, hidden_channels, num_layers=2, out_channels=out_channels)

    def encode(self, x, edge_index):
        return self.encoder(x, edge_index)

    def decode(self, z, edge_label_index):
        src, dst = edge_label_index
        return (z[src] * z[dst]).sum(dim=-1)  # dot product decoder

def train_link_prediction(model, data, optimizer):
    model.train()
    optimizer.zero_grad()

    z = model.encode(data.x, data.train_pos_edge_index)

    neg_edge_index = negative_sampling(
        edge_index=data.train_pos_edge_index,
        num_nodes=data.num_nodes,
        num_neg_samples=data.train_pos_edge_index.size(1)
    )

    edge_label_index = torch.cat([data.train_pos_edge_index, neg_edge_index], dim=1)
    edge_label = torch.cat([
        torch.ones(data.train_pos_edge_index.size(1)),
        torch.zeros(neg_edge_index.size(1))
    ])

    out = model.decode(z, edge_label_index)
    loss = F.binary_cross_entropy_with_logits(out, edge_label)
    loss.backward()
    optimizer.step()
    return loss.item()

# model = LinkPredictionModel(in_channels=node_features.shape[1], hidden_channels=64, out_channels=32)
# optimizer = torch.optim.Adam(model.parameters(), lr=0.01)
# for epoch in range(200):
#     loss = train_link_prediction(model, data, optimizer)
```

`torch_geometric` (PyTorch Geometric) is the most widely adopted library for GNN implementation as of current practice, alongside alternatives such as Deep Graph Library (DGL); specific class names, default hyperparameters, and API signatures should be verified against the current library documentation, as this remains an actively developed area of the software ecosystem with periodic breaking changes across major versions.

### Evaluation Metrics for Link Prediction

- **AUC-ROC and Average Precision (AP)**: standard metrics for the binary edge-existence classification task, analogous to their use in general risk classification.
- **Hits@K / Mean Reciprocal Rank (MRR)**: ranking-based metrics more common in the knowledge-graph and recommendation-system literature, appropriate when the practical use case involves ranking candidate hidden relationships (as in the Tier 2 inference example) rather than a simple binary threshold decision — since analysts will typically review only the top-$K$ ranked candidates for verification.

### Comparison to Related Techniques

| Technique | Uses Node/Edge Features | Captures Multi-Hop Structure | Inductive (new nodes) | Primary Use Case |
| --- | --- | --- | --- | --- |
| Graph Neural Networks (GCN/GraphSAGE/GAT) | Yes | Yes (via message passing depth) | Depends on architecture (GraphSAGE: yes) | Node embedding, link prediction, risk classification |
| Classical Network Centrality Measures | No (topology only) | Yes (path-based) | Yes (recomputed per graph) | Critical node identification, structural importance |
| Percolation/Cascading Failure Simulation | Optional (load/capacity) | Yes | Not applicable (simulation, not prediction) | Structural resilience and avalanche dynamics |
| Matrix Factorization Link Prediction | Limited | Indirect (via learned latent factors) | No (transductive only) | Simpler, lower-data-requirement link prediction baseline |
| Tabular ML (Gradient Boosting) on Node Features | Yes | No (treats nodes independently) | Yes | Node-level prediction when relational structure is not critical |

### Practical Considerations and Limitations

- **Data requirements and cold-start challenges**: GNN-based link prediction performance depends heavily on the quality and completeness of the observed graph and node features used for training; a supply network graph with very sparse initial connectivity data provides limited signal for the model to learn meaningful structural patterns, and newly onboarded suppliers with minimal historical data represent a genuine cold-start challenge even for inductive architectures like GraphSAGE.
- **Negative sampling bias**: because true "non-relationships" vastly outnumber true relationships in most supply networks, and because an unobserved edge might reflect either a genuinely absent relationship or simply an undisclosed/unrecorded one, negative sampling strategy materially affects model training and evaluation — random negative sampling can inadvertently include latent true relationships mislabeled as negatives, degrading both training signal and evaluation reliability. [Inference] The magnitude of this effect depends on the true undisclosed-relationship rate in the specific dataset, which is generally unknown by definition in this application.
- **Interpretability**: multi-layer GNN embeddings, while attention mechanisms (GAT) provide some interpretability, are generally less directly interpretable than explicit graph-topology metrics (degree, betweenness centrality) or rule-based scoring, which can be a practical adoption barrier in risk-governance contexts requiring auditable reasoning for specific predictions — SHAP and related explainability techniques can be adapted to GNN outputs but add implementation complexity.
- **Computational and infrastructure requirements**: training GNNs on large-scale, multi-tier supply networks (potentially hundreds of thousands of nodes for a large multinational's extended supply base) requires GPU acceleration and mini-batch/neighborhood-sampling strategies (as opposed to naive full-graph training) to remain computationally tractable — a materially higher infrastructure investment than classical network analytics or tabular ML approaches.

### Related Topics

- Cascading Failure and Percolation Simulation (topology-only structural alternative to feature-aware GNN modeling)
- Network centrality measures as interpretable complements to learned GNN embeddings
- Machine Learning for Forecasting and Risk Prediction (tabular/time-series ML foundation)
- Knowledge graph construction for multi-tier supply chain visibility
- Heterogeneous graph representation learning for multi-relational networks
- Temporal graph networks for evolving supply relationship prediction
- Explainable AI (SHAP, attention visualization) for graph-based model transparency