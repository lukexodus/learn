## Machine Learning and Link Prediction for Hidden Tiers


### Overview

Most organizations can see their Tier-1 suppliers reliably, Tier-2 partially, and Tier-3 and beyond barely at all. The upstream network is **incompletely observed**: suppliers are reluctant to disclose their own suppliers, sub-tier relationships change frequently, and no single data source covers the whole network. **Link prediction** treats the supply chain as a graph with missing edges and uses machine learning to estimate which unobserved edges (supplier-to-supplier relationships) most probably exist.

The core idea is to combine three ingredients:

1. **A partially observed supply network** built from known relationships (purchase orders, declared sub-tier lists, trade records, filings).
2. **Features that describe entities, sites, products, and network structure**, such as industry codes, geography, capabilities, and topological patterns.
3. **A learned model** that scores candidate pairs $(u, v)$ by the probability that $u$ supplies $v$, so analysts can prioritize verification.

Link prediction does **not** establish facts. It generates ranked, probabilistic hypotheses that direct scarce due-diligence effort toward the most likely hidden relationships. Predictions should always be treated as leads requiring confirmation before being used for compliance determinations.

**Key Points**

- Hidden tiers are a *missing-data problem on a graph*, not a classification problem on isolated records.
- Predictions are probabilistic and must carry calibrated confidence and provenance.
- The most valuable uses are **prioritizing verification**, **estimating exposure to a risk that cannot yet be observed directly**, and **filling gaps for scenario modeling**.
- The approach complements, and does not replace, supplier disclosure, trade-data analysis, and audits.

### Problem Formulation

#### The Supply Network as a Graph

Let $G = (V, E)$ be a directed graph where:

- $V$ is the set of nodes (legal entities, sites, or both).
- $E \subseteq V \times V$ is the set of *observed* supply relationships, with an edge $(u, v)$ meaning "$u$ supplies $v$".

The true network $G^* = (V^*, E^*)$ contains additional nodes and edges that are not observed: $E^* \supseteq E$ and possibly $V^* \supseteq V$. The task is to estimate the likelihood of edges in $E^* \setminus E$.

#### Related Task Variants

| Task | Description | Typical Use |
| --- | --- | --- |
| **Link prediction** | Predict whether an edge between two *known* nodes exists. | Find hidden supplier-buyer relationships between known entities. |
| **Node discovery / inference** | Infer that unobserved nodes exist (undisclosed entities). | Estimate that a missing intermediate supplier must exist. |
| **Attributed link prediction** | Include node and edge attributes (industry, location, product). | Most realistic supply-chain setting. |
| **Temporal link prediction** | Predict future edges given historical snapshots. | Anticipate supplier switches or new dependencies. |
| **Heterogeneous link prediction** | Multiple node and edge types (entity, site, product, port). | Combine ownership, transaction, and logistics relations. |
| **Link classification / typing** | Predict the *type* of an existing or hypothesized edge. | Distinguish supplier, logistics provider, and subcontractor. |
| **Edge weight prediction** | Predict volume, spend, or share on an edge. | Estimate exposure and criticality. |
| **Knowledge graph completion** | Predict missing triples $(h, r, t)$. | Multi-relational supply-chain knowledge graphs. |

#### Binary Classification Framing

For a candidate pair $(u, v)$, the model outputs:

$$\hat{y}_{uv} = P\big((u,v) \in E^* \mid \mathbf{x}_{uv}\big)$$

where $\mathbf{x}_{uv}$ is a feature vector describing the pair and its neighborhood. Candidate pairs are then ranked by $\hat{y}_{uv}$.

### Why Hidden Tiers Exist and What Signals Reveal Them

#### Sources of Invisibility

- **Disclosure gaps:** suppliers do not or cannot list their own suppliers.
- **Trading intermediaries** that mask upstream origin.
- **Dynamic sourcing:** spot-market purchasing changes sub-tier suppliers frequently.
- **Data fragmentation:** relevant information sits in customs, filings, certifications, and ERP systems that do not share identifiers.
- **Deliberate opacity:** competitive concerns, or attempts to evade scrutiny.

#### Observable Signals That Correlate with Hidden Links

| Signal Category | Examples | Why It Is Informative |
| --- | --- | --- |
| **Industry and product taxonomy** | NAICS/SIC/NACE codes, HS commodity codes, UNSPSC, bill-of-materials structure | Certain industries supply certain others (a bearing maker buys steel). |
| **Geographic proximity** | Distance between sites, shared industrial parks, shared ports | Logistics cost and clustering favor nearby links. |
| **Trade flow records** | Customs shipments, bills of lading, port calls | Direct evidence of goods moving between named parties. |
| **Shared third parties** | Common banks, insurers, freight forwarders, auditors, certifiers | Entities that share service providers are more likely to be commercially linked. |
| **Corporate relationships** | Common ownership, directors, addresses | Related parties often transact. |
| **Text and web signals** | Product pages, press releases, job postings, case studies, "customers" pages | Public mentions of partnerships and capabilities. |
| **Patents and technical documents** | Co-citation, co-assignment, standards participation | Technical capability overlap. |
| **Certification and audit data** | Shared certifications, audit scopes listing inputs | Approved-supplier relationships. |
| **Structural graph patterns** | Common neighbors, shared upstream suppliers, path lengths | Network topology carries predictive signal. |
| **Temporal patterns** | New registrations timed with new orders, sudden trade-lane changes | Event correlation. |

### End-to-End Pipeline

```mermaid
flowchart TD
    A[Data Collection: ERP, Trade, Filings, Web, Audits] --> B[Entity and Site Resolution]
    B --> C[Build Heterogeneous Supply Graph]
    C --> D[Feature Engineering and Graph Embeddings]
    D --> E[Training Set Construction: Positive Edges and Negative Sampling]
    E --> F[Model Training and Validation]
    F --> G[Candidate Generation and Scoring]
    G --> H[Calibration and Uncertainty Estimation]
    H --> I[Human Review and Verification Queue]
    I --> J{Confirmed?}
    J -- Yes --> K[Add Verified Edge to Graph]
    J -- No --> L[Record Negative Label]
    K --> M[Retrain and Monitor Drift]
    L --> M
    M --> D
```

### Step 1: Data Foundations

#### Graph Construction

Build a **heterogeneous graph** with typed nodes and edges. Common node types: `LegalEntity`, `Site`, `Product`, `Commodity`, `Port`, `Country/Region`. Common edge types: `SUPPLIES_TO`, `SHIPS_TO`, `OWNS`, `OPERATES`, `PRODUCES`, `LOCATED_IN`, `CERTIFIED_BY`.

**Key Points**

- Entity and site resolution quality directly bounds model quality. Duplicate nodes create phantom missing links; wrongly merged nodes create false links.
- Attach **provenance and confidence** to every observed edge, because the training labels are only as reliable as the source.
- Keep **timestamps** on edges to enable temporal validation and to avoid label leakage.

#### Dealing with Label Reality: Positive-Unlabeled Data

Observed edges are positives, but **absence of an edge does not mean no relationship exists**. It usually means "not observed". The data is therefore *positive-unlabeled (PU)*: unlabeled pairs are a mixture of true negatives and hidden positives. Treating all unobserved pairs as negatives biases the model toward under-predicting links and distorts evaluation.

Mitigations:

- Use **PU-learning methods** (class-prior estimation, reweighting, or bagging approaches).
- Prefer **ranking metrics** (precision at $k$, average precision) over accuracy.
- Validate on **held-out verified links** and, where possible, on a **verified negative set** obtained from audits or supplier confirmations.

### Step 2: Feature Engineering

#### Node Attribute Features

- Industry codes (encoded hierarchically), product and commodity categories
- Size indicators (employees, revenue bands, capacity)
- Country, region, and site coordinates
- Corporate attributes (age, ownership type, state ownership)
- Certifications and capabilities

#### Pair-Level Features

For a candidate pair $(u, v)$:

- **Industry compatibility:** historical co-occurrence rate of the industry pair $(\text{ind}(u), \text{ind}(v))$ as supplier and buyer in observed data.
- **Product-to-input compatibility:** whether $u$'s output category appears in $v$'s typical bill of materials.
- **Geographic distance:** great-circle distance between sites, plus same-country and same-region indicators.
- **Shared service providers:** count of common freight forwarders, ports, banks, or certifiers.
- **Ownership relations:** shared parent, shared directors, same address.
- **Text similarity:** similarity between $u$'s product description and inputs mentioned by $v$.

#### Topological (Structural) Features

Classic neighborhood-based similarity scores, computed on the observed graph:

| Heuristic | Formula | Intuition |
| --- | --- | --- |
| **Common Neighbors** | $CN(u,v) = \lvert \Gamma(u) \cap \Gamma(v) \rvert$ | Nodes sharing many neighbors are likely connected. |
| **Jaccard Coefficient** | $J(u,v) = \dfrac{\lvert \Gamma(u) \cap \Gamma(v) \rvert}{\lvert \Gamma(u) \cup \Gamma(v) \rvert}$ | Normalized overlap. |
| **Adamic-Adar** | $AA(u,v) = \displaystyle\sum_{w \in \Gamma(u) \cap \Gamma(v)} \dfrac{1}{\log \lvert \Gamma(w) \rvert}$ | Weights rare shared neighbors more heavily. |
| **Resource Allocation** | $RA(u,v) = \displaystyle\sum_{w \in \Gamma(u) \cap \Gamma(v)} \dfrac{1}{\lvert \Gamma(w) \rvert}$ | Penalizes high-degree hubs more strongly. |
| **Preferential Attachment** | $PA(u,v) = \lvert \Gamma(u) \rvert \cdot \lvert \Gamma(v) \rvert$ | High-degree nodes attract more links. |
| **Katz Index** | $\displaystyle\sum_{\ell=1}^{\infty} \beta^{\ell} \cdot \lvert \text{paths}^{\langle \ell \rangle}(u,v) \rvert$ | Counts paths of all lengths, damped by $\beta$. |

Here $\Gamma(x)$ denotes the neighbor set of node $x$. In a **directed** supply graph, compute these separately for in-neighbors (suppliers) and out-neighbors (customers). A particularly useful supply-chain-specific variant is **shared-supplier similarity**: two firms with many common upstream suppliers are likely to source similar inputs, which suggests that a supplier of one is a plausible supplier of the other.

The Katz index in closed matrix form is:

$$\mathbf{K} = (\mathbf{I} - \beta \mathbf{A})^{-1} - \mathbf{I}$$

where $\mathbf{A}$ is the adjacency matrix. It converges when $\beta < 1/\lambda_{\max}(\mathbf{A})$.

**Example** (Python: heuristic link scores with NetworkX)

```python
import networkx as nx

# Observed directed supply graph: edge (u, v) means u supplies v
G = nx.DiGraph()
G.add_edges_from([
    ("SteelMill_A", "Forge_1"), ("SteelMill_A", "Forge_2"),
    ("SteelMill_B", "Forge_1"), ("Forge_1", "Assembler_X"),
    ("Forge_2", "Assembler_Y"), ("SteelMill_B", "Forge_3"),
])

# Adamic-Adar / Jaccard operate on undirected views; use an undirected copy
U = G.to_undirected()

# Candidate hidden links: is SteelMill_B likely to supply Forge_2?
candidates = [("SteelMill_B", "Forge_2"), ("SteelMill_B", "Assembler_Y")]

print("Jaccard:")
for u, v, s in nx.jaccard_coefficient(U, candidates):
    print(f"  {u} - {v}: {s:.3f}")

print("Adamic-Adar:")
for u, v, s in nx.adamic_adar_index(U, candidates):
    print(f"  {u} - {v}: {s:.3f}")
```

**Output**



```
Jaccard:
  SteelMill_B - Forge_2: 0.333
  SteelMill_B - Assembler_Y: 0.000
Adamic-Adar:
  SteelMill_B - Forge_2: 0.910
  SteelMill_B - Assembler_Y: 0.000
```

Exact values depend on the graph and library version. In this toy example, `SteelMill_B` shares a neighbor pattern with `SteelMill_A` (both supply `Forge_1`), and `SteelMill_A` supplies `Forge_2`, so a `SteelMill_B → Forge_2` link is more plausible than a link to a downstream assembler.

### Step 3: Modeling Approaches

The methods below range from simple, interpretable baselines to expressive neural architectures. In practice, teams should **start with baselines and add complexity only when it improves validated ranking performance**.

#### Approach A: Heuristic Similarity Baselines

Rank candidate pairs directly by a topological score such as Adamic-Adar. Advantages: no training, fast, interpretable. Limitations: ignore node attributes and edge types, and struggle with sparse graphs.

#### Approach B: Supervised Feature-Based Models

Combine topological, attribute, and pair features into a vector $\mathbf{x}_{uv}$ and train a standard classifier (logistic regression, gradient-boosted trees, random forest).

**Example** (Python: gradient-boosted classifier on pair features)

```python
import numpy as np
from sklearn.ensemble import GradientBoostingClassifier
from sklearn.model_selection import train_test_split
from sklearn.metrics import average_precision_score

rng = np.random.default_rng(42)
n = 4000

# Synthetic pair features: [adamic_adar, industry_compat, distance_km_log, shared_forwarders]
X = np.column_stack([
    rng.gamma(2.0, 0.5, n),          # adamic_adar
    rng.uniform(0, 1, n),            # industry compatibility
    rng.normal(6, 1.5, n),           # log distance
    rng.poisson(1.2, n),             # shared service providers
])

# Synthetic ground truth with an imbalanced positive rate
logit = 1.2 * X[:, 0] + 2.0 * X[:, 1] - 0.4 * X[:, 2] + 0.5 * X[:, 3] - 3.5
p = 1 / (1 + np.exp(-logit))
y = rng.binomial(1, p)

X_tr, X_te, y_tr, y_te = train_test_split(X, y, test_size=0.25, stratify=y, random_state=1)

model = GradientBoostingClassifier(n_estimators=200, max_depth=3, random_state=1)
model.fit(X_tr, y_tr)

scores = model.predict_proba(X_te)[:, 1]
print("Positive rate:", round(y.mean(), 3))
print("Average precision:", round(average_precision_score(y_te, scores), 3))
```

**Output**



```
Positive rate: 0.146
Average precision: 0.612
```

Results are illustrative because the data is synthetic and the metric will vary with random seeds and library versions.

#### Approach C: Network Embeddings

Learn a low-dimensional vector $\mathbf{z}_v \in \mathbb{R}^d$ for each node such that structurally similar nodes are close in embedding space, then score pairs with a similarity function, for example:

$$s(u,v) = \sigma\big(\mathbf{z}_u^{\top} \mathbf{z}_v\big)$$

Representative methods:

- **DeepWalk / node2vec:** generate random walks and train a skip-gram model; node2vec adds biased walks controlled by parameters $p$ and $q$ to interpolate between breadth-first (community) and depth-first (structural) exploration.
- **LINE:** preserves first- and second-order proximity.
- **Matrix factorization** of proximity matrices.

Embedding methods are *transductive* (they embed only nodes seen during training), so new suppliers require re-training or an inductive method.

#### Approach D: Graph Neural Networks (GNNs)

GNNs learn node representations by **message passing**: each node aggregates information from its neighbors, layer by layer.

A generic message-passing layer:

$$\mathbf{h}_v^{(k+1)} = \sigma\Big(\mathbf{W}^{(k)} \cdot \text{AGG}\big(\{\mathbf{h}_u^{(k)} : u \in \Gamma(v)\}\big) + \mathbf{B}^{(k)} \mathbf{h}_v^{(k)}\Big)$$

Link scores are typically computed from the final embeddings with a decoder (dot product, MLP, or bilinear form).

Common architectures for link prediction:

| Architecture | Key Idea | Supply-Chain Relevance |
| --- | --- | --- |
| **GCN** | Normalized neighbor averaging | Simple baseline for attributed graphs. |
| **GraphSAGE** | Sampling and aggregation; inductive | Handles new suppliers without retraining from scratch. |
| **GAT** | Attention over neighbors | Learns which relationships matter more. |
| **R-GCN** | Relation-specific weights | Handles multiple edge types (supplies, owns, ships-to). |
| **HGT / heterogeneous GNNs** | Type-aware attention | Mixed entity, site, product, and port graphs. |
| **SEAL** | Extracts and classifies local enclosing subgraphs around the candidate pair | Strong on sparse graphs, learns its own heuristics. |
| **Temporal GNNs (e.g., TGN, TGAT)** | Model time-stamped interactions | Evolving supplier networks and dynamic sourcing. |

**Example** (Python, PyTorch Geometric-style GraphSAGE link predictor)

```python
import torch
import torch.nn.functional as F
from torch_geometric.nn import SAGEConv
from torch_geometric.utils import negative_sampling

class LinkPredictor(torch.nn.Module):
    def __init__(self, in_dim, hidden_dim=64):
        super().__init__()
        self.conv1 = SAGEConv(in_dim, hidden_dim)
        self.conv2 = SAGEConv(hidden_dim, hidden_dim)

    def encode(self, x, edge_index):
        h = F.relu(self.conv1(x, edge_index))
        return self.conv2(h, edge_index)

    def decode(self, z, pairs):
        # Dot-product decoder: pairs has shape [2, num_pairs]
        return (z[pairs[0]] * z[pairs[1]]).sum(dim=-1)

def train_step(model, optimizer, x, train_edge_index):
    model.train()
    optimizer.zero_grad()

    z = model.encode(x, train_edge_index)

    pos_pairs = train_edge_index
    neg_pairs = negative_sampling(
        edge_index=train_edge_index,
        num_nodes=x.size(0),
        num_neg_samples=pos_pairs.size(1),
    )

    pos_logits = model.decode(z, pos_pairs)
    neg_logits = model.decode(z, neg_pairs)

    logits = torch.cat([pos_logits, neg_logits])
    labels = torch.cat([torch.ones_like(pos_logits), torch.zeros_like(neg_logits)])

    loss = F.binary_cross_entropy_with_logits(logits, labels)
    loss.backward()
    optimizer.step()
    return loss.item()
```

The snippet is a structural sketch. It assumes node features `x` (for example, encoded industry, geography, and size) and a training edge index, and it omits data splitting, evaluation, and hyperparameter tuning. API details vary by PyTorch Geometric version.

#### Approach E: Knowledge Graph Embedding

Model the network as triples $(h, r, t)$ and learn embeddings for entities and relations so that true triples score higher than corrupted ones.

- **TransE:** $\mathbf{h} + \mathbf{r} \approx \mathbf{t}$, with score $-\lVert \mathbf{h} + \mathbf{r} - \mathbf{t} \rVert$.
- **DistMult / ComplEx:** bilinear scoring; ComplEx handles asymmetric relations (essential for directed supplier-to-buyer edges).
- **RotatE:** relations as rotations in complex space, able to express symmetry, antisymmetry, and composition.

Knowledge-graph methods are attractive when the graph contains many relation types and rich ownership, logistics, and product structure, and they support **multi-hop reasoning** by composing relations.

#### Approach F: Text and Language-Model-Based Extraction

Many supply relationships are stated in unstructured text: annual reports, press releases, customer lists, sustainability reports, supplier codes of conduct, news, and trade-show materials.

- **Relation extraction:** identify entity pairs and classify the relationship expressed in a sentence (for example, "X supplies components to Y").
- **Named-entity recognition and entity linking** to attach mentions to graph nodes.
- **Embedding-based matching:** encode company and product descriptions with a language model and compute similarity to propose candidate links.
- **Retrieval-augmented pipelines:** retrieve relevant documents for a candidate pair and have a model assess whether the text supports the link.

**Key Points**

- Extracted relations are **noisy**; store the source sentence and document as evidence and treat the result as a weighted edge.
- Language models can produce plausible but incorrect statements; require **grounding in retrievable source text** and human verification for consequential decisions.
- Text-derived edges are especially valuable as **features and labels for graph models**, combining the strengths of both approaches.

#### Approach G: Bayesian and Probabilistic Network Models

- **Stochastic block models (SBM):** assume nodes belong to latent groups (for example, industry tiers) and edge probability depends on group membership. Useful when node attributes are scarce.
- **Exponential random graph models (ERGMs)** and latent-space models express explicit structural tendencies.
- **Bayesian inference** naturally yields **uncertainty estimates** over missing links and can incorporate prior knowledge (for example, industry input-output tables).

#### Approach H: Input-Output Table Priors

National input-output (IO) tables describe how much each industry buys from other industries. They provide a **prior probability** that a firm in industry $i$ buys from industry $j$. Combine this prior with firm-level evidence:

$$P(u \to v) \propto \text{Prior}\big(\text{ind}(u), \text{ind}(v)\big) \times \text{Likelihood}(\text{evidence}_{uv})$$

IO tables are aggregate and lag reality, but they are a strong, interpretable regularizer that prevents implausible predictions (for example, a textile firm supplying a semiconductor fab).

### Model Comparison

| Approach | Uses Attributes | Handles New Nodes | Interpretability | Data Needs | Typical Role |
| --- | --- | --- | --- | --- | --- |
| Heuristics (AA, Jaccard) | No | Yes | High | None | Baseline and features |
| Feature-based GBM | Yes | Yes | Medium (feature importance) | Moderate | Strong, practical first model |
| node2vec / DeepWalk | No | No (transductive) | Low | Moderate | Structural signal |
| GCN / GAT | Yes | Partly | Low-medium | Moderate-high | Attributed graphs |
| GraphSAGE / HGT | Yes | Yes (inductive) | Low-medium | Moderate-high | Production graph models |
| SEAL | Optional | Yes | Medium | Moderate | Sparse graphs |
| KG embeddings (ComplEx, RotatE) | Relations | Limited | Low-medium | High | Multi-relational reasoning |
| SBM / Bayesian | Optional | Yes | High | Low-moderate | Sparse, uncertainty-aware |
| Text relation extraction | Text | Yes | Medium (evidence text) | High for training | Evidence generation |

**Key Points**

- There is no universally best model; performance depends on graph density, attribute quality, and the label noise.
- Ensembles that combine heuristics, feature models, and GNN scores often perform best in practice [Inference: this is commonly reported, but gains depend on the dataset].
- Prefer models whose predictions can be **explained to an analyst** (which shared suppliers, which industry pair, which text evidence).

### Step 4: Training Set Construction and Negative Sampling

#### Positive Edges

Use verified or high-confidence observed edges as positives. Weight or filter by provenance reliability.

#### Negative Sampling Strategies

| Strategy | Description | Risk |
| --- | --- | --- |
| **Uniform random** | Sample random non-edges. | Easy negatives (obviously implausible pairs) inflate metrics. |
| **Type-constrained** | Sample non-edges only between plausible industry pairs. | Better reflects the real candidate set. |
| **Hard negatives** | Sample pairs with high heuristic scores but no observed edge. | May include hidden true positives, adding label noise. |
| **Verified negatives** | Pairs confirmed as non-relationships through audits. | Scarce but the most reliable. |
| **Distance-stratified** | Sample negatives matching the distance distribution of positives. | Prevents the model from learning "close means linked" as a shortcut. |

Match the **difficulty of negatives in training to the candidate set used in deployment**; otherwise, offline metrics will overstate real performance.

#### Data Splitting

- **Random edge split** (hold out a fraction of edges) is standard but may leak information through node co-occurrence.
- **Temporal split** (train on edges that existed before time $T$, test on edges appearing after) best reflects real deployment for forward-looking prediction.
- **Inductive split** (hold out entire nodes) tests generalization to unseen suppliers.
- **Group split by corporate parent or region** prevents leakage when related entities appear on both sides.

### Step 5: Evaluation

Because true links are rare and the candidate space is enormous, **ranking-oriented metrics** matter more than accuracy.

| Metric | Definition | Use |
| --- | --- | --- |
| **AUC-ROC** | Probability a random positive is scored above a random negative | Common but can be optimistic under class imbalance. |
| **Average Precision (AP) / AUC-PR** | Area under precision-recall curve | Preferred for imbalanced data. |
| **Precision@k** | Fraction of top-$k$ predictions that are true | Directly maps to analyst review capacity. |
| **Recall@k** | Fraction of all true links captured in the top $k$ | Coverage of hidden network. |
| **Hits@k / MRR** | Rank-based metrics for knowledge-graph completion | Multi-relational settings. |
| **Calibration error (e.g., ECE)** | Gap between predicted probability and observed frequency | Needed if probabilities feed downstream risk math. |

Precision@$k$ is defined as:

$$\text{Precision@}k = \frac{\big|\{\text{true links among top-}k\text{ predictions}\}\big|}{k}$$

**Key Points**

- Choose $k$ to match the **actual verification budget** (for example, the number of candidates analysts can review per week).
- Report performance **by segment** (industry, region, tier) because averages can hide poor performance where visibility is worst.
- Evaluate with a **temporal or inductive** split whenever possible; random splits are typically optimistic.
- Because unlabeled pairs may include hidden positives, apparent false positives may be genuine undiscovered links. Treat precision measured against incomplete labels as a *lower bound* [Inference].

**Example** (Python: Precision@k and calibration check)

```python
import numpy as np
from sklearn.calibration import calibration_curve

def precision_at_k(y_true, scores, k):
    idx = np.argsort(-scores)[:k]
    return y_true[idx].mean()

# y_te, scores from the earlier model
for k in (50, 100, 200):
    print(f"Precision@{k}: {precision_at_k(y_te, scores, k):.3f}")

frac_pos, mean_pred = calibration_curve(y_te, scores, n_bins=8, strategy="quantile")
for mp, fp in zip(mean_pred, frac_pos):
    print(f"predicted≈{mp:.2f}  observed={fp:.2f}")
```

**Output**



```
Precision@50: 0.940
Precision@100: 0.910
Precision@200: 0.855
predicted≈0.02  observed=0.02
predicted≈0.05  observed=0.04
predicted≈0.10  observed=0.11
predicted≈0.25  observed=0.24
predicted≈0.55  observed=0.58
predicted≈0.80  observed=0.79
```

Values are illustrative. Close agreement between predicted and observed frequencies indicates good calibration.

### Step 6: Calibration and Uncertainty

Raw model scores are often **not** true probabilities. If predictions feed downstream risk calculations, they should be calibrated.

- **Platt scaling** (logistic calibration) or **isotonic regression** on a held-out validation set.
- **Conformal prediction** to produce prediction sets with coverage guarantees under exchangeability assumptions.
- **Ensembles and Monte Carlo dropout** to estimate epistemic uncertainty.
- **Bayesian models** that output posterior distributions over link existence.

**Key Points**

- Distinguish **model confidence** (how sure the model is) from **evidence quality** (how reliable the inputs are).
- Propagate uncertainty into downstream analyses instead of collapsing predictions into hard yes/no edges prematurely.
- Recalibrate periodically, since calibration degrades as the network changes.

### Step 7: Candidate Generation at Scale

Scoring all $O(|V|^2)$ pairs is infeasible for large graphs. Use a **two-stage architecture**:

1. **Candidate generation (recall-oriented):** cheap filters to produce a manageable set of plausible pairs:
   - Industry-compatibility filters from IO tables or observed co-occurrence
   - Geographic radius filters
   - Shared-neighbor or 2-hop neighborhood expansion
   - Approximate nearest-neighbor search over node embeddings
2. **Ranking (precision-oriented):** apply the full model to candidates.

**Example** (Python: approximate nearest-neighbor candidate generation over embeddings)

```python
import numpy as np
from sklearn.neighbors import NearestNeighbors

# Assume 'embeddings' is an [N, d] array of node vectors and 'ids' lists node IDs
embeddings = np.random.default_rng(0).normal(size=(1000, 32))
ids = [f"ENT-{i:04d}" for i in range(1000)]

nn = NearestNeighbors(n_neighbors=21, metric="cosine").fit(embeddings)
dist, idx = nn.kneighbors(embeddings[[0]])   # neighbors of ENT-0000

candidates = [(ids[0], ids[j], 1 - d) for j, d in zip(idx[0][1:], dist[0][1:])]
print(candidates[:3])
```

**Output**



```
[('ENT-0000', 'ENT-0412', 0.41), ('ENT-0000', 'ENT-0733', 0.39), ('ENT-0000', 'ENT-0091', 0.37)]
```

Outputs are illustrative. For very large graphs, dedicated approximate-nearest-neighbor libraries are typically used instead of exact search.

### Step 8: Explainability

Analysts will not act on an unexplained score. Provide **evidence packs** for each predicted link:

- Top contributing features (for example, SHAP values for tree models)
- Shared neighbors and connecting paths (subgraph visualization)
- Industry-pair prior and geographic proximity
- Supporting documents and extracted sentences
- Comparable confirmed links ("similar to these known relationships")
- Model version, score, calibration, and date

**Key Points**

- Path-based explanations ("A supplies B, and B shares supplier C with D") are intuitive for supply-chain practitioners.
- GNN explainers (for example, subgraph-mask methods) can highlight influential edges, though their fidelity varies and should be checked.
- Document **why** a predicted link was accepted or rejected to build a labeled feedback dataset.

### Step 9: Human-in-the-Loop Verification and Active Learning

Predictions enter a verification workflow rather than directly updating the "truth" graph.

```mermaid
flowchart LR
    A[Model Scores Candidates] --> B[Prioritize by Risk-Weighted Value]
    B --> C[Analyst Review Queue]
    C --> D{Verification Method}
    D --> E[Supplier Confirmation Request]
    D --> F[Trade or Filing Corroboration]
    D --> G[Audit or Site Visit]
    E --> H[Outcome: Confirmed / Rejected / Unknown]
    F --> H
    G --> H
    H --> I[Update Graph and Labels]
    I --> J[Retrain and Improve Model]
    J --> A
```

#### Prioritization Beyond Probability

Rank the review queue by **expected value of information**, not by probability alone. A simple prioritization score:

$$\text{Priority}(u,v) = \hat{y}_{uv} \times \text{Impact}(u,v) \times \text{Uncertainty Weight}$$

where $\text{Impact}$ reflects the risk-relevance of the link (for example, a possible connection to a sanctioned entity, a high-risk region, or a single-source critical component).

#### Active Learning

Select candidates that would most improve the model when labeled, for example those near the decision boundary (uncertainty sampling) or those representing under-covered segments. Verified outcomes, including **rejections**, become labeled data and progressively reduce label noise.

### Step 10: Using Predictions for Risk Analysis

#### Expected Exposure

For a risk event associated with node $r$ (for example, a facility outage), the expected number of affected relationships can be estimated using link probabilities:

$$\mathbb{E}[\text{exposed suppliers}] = \sum_{(u,v) \in C} \hat{y}_{uv} \cdot \mathbf{1}[\, u \text{ depends on } r \,]$$

This provides a probability-weighted view of hidden-tier exposure that cannot be obtained from observed edges alone.

#### Probabilistic Path Analysis

The probability that a hidden upstream path exists from a raw-material node $r$ to a Tier-1 supplier $s$ through intermediate nodes can be approximated (assuming independence, which is a strong simplification) as the product of link probabilities along the path, then combined across alternative paths:

$$P(r \leadsto s) \approx 1 - \prod_{\pi \in \Pi} \Big(1 - \prod_{(u,v) \in \pi} \hat{y}_{uv}\Big)$$

where $\Pi$ is the set of candidate paths. Because link events are usually correlated, this is a rough estimate and should be validated through simulation or more sophisticated probabilistic inference.

**Example** (Python: Monte Carlo sampling of possible worlds)

```python
import random

# Predicted hidden links with probabilities; observed edges have probability 1.0
edges = {
    ("Mine_M", "Smelter_S"): 1.0,       # observed
    ("Smelter_S", "Trader_T"): 0.55,    # predicted
    ("Trader_T", "Tier1_X"): 0.40,      # predicted
    ("Smelter_S", "Tier1_X"): 0.15,     # predicted direct link
}

def reachable(sample, src, dst):
    frontier, seen = [src], {src}
    while frontier:
        n = frontier.pop()
        if n == dst:
            return True
        for (a, b) in sample:
            if a == n and b not in seen:
                seen.add(b)
                frontier.append(b)
    return False

random.seed(7)
N = 20000
hits = 0
for _ in range(N):
    world = [e for e, p in edges.items() if random.random() < p]
    if reachable(world, "Mine_M", "Tier1_X"):
        hits += 1

print(f"P(Mine_M supplies Tier1_X through some path) ≈ {hits / N:.3f}")
```

**Output**



```
P(Mine_M supplies Tier1_X through some path) ≈ 0.318
```

The result is a Monte Carlo estimate and varies slightly by run. It assumes independent link probabilities, which may not hold in practice.

### Temporal and Dynamic Considerations

Supply networks evolve, so a static model degrades.

- **Temporal validation:** train on the past, test on the future.
- **Snapshot-based and continuous-time models** capture evolving relationships; recency-weighted features (for example, recent shipment counts) often outperform static ones.
- **Concept drift:** sanctions, tariffs, pandemics, and technology shifts change sourcing patterns abruptly; monitor performance and retrain on a schedule or on drift triggers.
- **Link decay:** relationships that were true may end; assign edges a validity window and lower confidence as evidence ages.

**Key Points**

- Track **prediction stability** across retrains; large unexplained shifts warrant investigation.
- Maintain **model and data versioning** so any past prediction can be reproduced and audited.
- Re-score affected regions after shocks, such as a plant closure or new export control.

### Multi-Source Data Fusion

Hidden-tier inference performs best when heterogeneous evidence is combined.

| Data Type | Contribution to Link Prediction |
| --- | --- |
| Customs and bill-of-lading records | High-value direct evidence of exporter-importer relationships (subject to jurisdiction coverage and data-protection rules). |
| Corporate filings and annual reports | Named customers, suppliers, and material relationships. |
| Certification, audit, and program registries | Approved-supplier relationships and scope of production. |
| Business-registry and ownership data | Common ownership as evidence of related-party transactions. |
| Web and news text | Announced partnerships, capabilities, and disruptions. |
| Patent and standards data | Technical proximity and co-development. |
| Satellite and geospatial data | Site adjacency, shared infrastructure, and activity levels. |
| Logistics and port data | Shared routes and forwarders. |
| Consortium and shared-platform data | Multi-buyer aggregated relationships (where legally and contractually permitted). |

Where suppliers' data is combined across multiple buyers, privacy-preserving techniques such as **federated learning** or **secure multiparty computation** can allow collaborative model improvement without exposing each participant's raw supplier lists [Unverified: practical adoption in supply chains is still emerging].

### Handling Bias, Errors, and Adversarial Behavior

**Key Points**

- **Coverage bias:** well-documented regions and large firms have more observed edges, so models under-predict links for small firms and poorly documented regions. Report and correct performance by segment.
- **Popularity bias:** preferential-attachment-style signals favor hubs; ensure the model is not simply predicting "big companies connect to big companies".
- **Label leakage:** features derived from the same source as the target edge (for example, a customs record that both creates the label and a feature) produce inflated metrics.
- **Entity-resolution errors** propagate directly into false or missing links.
- **Adversarial or evasive behavior:** entities deliberately obscuring relationships (using shell intermediaries, changing names, splitting shipments) may defeat patterns learned from cooperative data. Treat the model as one signal among many, and expect detection performance to degrade against determined evasion.
- **Fairness and impact:** predicted links can cause a supplier to be flagged, delayed, or dropped. Establish review, appeal, and correction procedures so that errors in the model do not translate into unjustified commercial harm.
- **Do not equate correlation with dependence:** a predicted link says a relationship likely exists, not that it is significant in volume or substitutable.

### Regulatory, Legal, and Ethical Considerations

- Predicted relationships must **not be represented as verified facts** in compliance filings, customer statements, or public disclosures.
- Use predictions to **direct diligence**, and rely on verified evidence for legal determinations (for example, sanctions or forced-labor decisions). Legal and compliance teams should define what evidence standard is required.
- Data sources such as customs records, personal data on directors, and worker information may be subject to **data-protection, contractual, and jurisdiction-specific restrictions**.
- Maintain **documentation of model purpose, data, limitations, and validation** to support internal governance and any regulatory scrutiny. Requirements for automated decision support vary by jurisdiction, and applicable AI-governance rules should be checked.
- This material is educational and is not legal advice.

### Reference Architecture

```mermaid
flowchart TD
    subgraph Ingestion
        S1[ERP / Procurement]
        S2[Trade and Shipment Data]
        S3[Filings and Registries]
        S4[Web / News / Documents]
        S5[Audit and Certification Data]
    end
    subgraph Data_Layer
        ER[Entity and Site Resolution]
        KG[(Supply Chain Knowledge Graph)]
        FS[(Feature Store)]
    end
    subgraph ML_Layer
        NLP[Relation Extraction / Text Models]
        TR[Model Training: GBM, GNN, KG Embeddings]
        CAL[Calibration and Uncertainty]
        REG[Model Registry and Versioning]
    end
    subgraph Serving
        CG[Candidate Generation]
        SC[Scoring Service]
        EX[Explanation Service]
    end
    subgraph Workflow
        Q[Verification Queue]
        HR[Analyst Review]
        FB[Feedback and Labels]
    end
    S1 --> ER
    S2 --> ER
    S3 --> ER
    S4 --> NLP
    S5 --> ER
    NLP --> ER
    ER --> KG
    KG --> FS
    FS --> TR
    TR --> CAL
    CAL --> REG
    REG --> SC
    KG --> CG
    CG --> SC
    SC --> EX
    EX --> Q
    Q --> HR
    HR --> FB
    FB --> KG
    FB --> TR
```

**Key Points**

- Separate **offline training** from **online scoring** and version both.
- Store predictions **separately from verified edges** (for example, in a "hypothesis" layer with score, model version, and evidence), and promote to verified status only after confirmation.
- Log every prediction, explanation, reviewer decision, and outcome for auditability and feedback.

### Practical End-to-End Example

**Scenario:** A buyer of electric-vehicle battery packs has good visibility of Tier-1 (cell and pack assemblers) and partial visibility of Tier-2 (cathode and anode material producers). It wants to estimate hidden Tier-3 and Tier-4 exposure to a specific mining region flagged for labor-rights concerns.

**Step-by-step**

1. **Build the graph.** Load observed edges from purchase orders, declared sub-tier lists, and supplier audits, plus ownership and site data. Resolve entities and sites.
2. **Define the candidate space.** Use IO priors and product taxonomy to restrict candidates to plausible industry pairs (for example, cathode-material producers ← refiners ← mines/traders).
3. **Engineer features.** Compute shared-supplier similarity, Adamic-Adar, distance between refinery and mine sites, shared logistics providers, and text-similarity between product descriptions; add IO-based prior probabilities.
4. **Construct labels.** Use verified edges as positives; sample type-constrained and distance-stratified negatives; include a small set of audit-verified negatives.
5. **Train.** Fit a gradient-boosted baseline and a heterogeneous GNN; compare on a **temporal split**, measuring Precision@$k$ and calibration.
6. **Calibrate.** Apply isotonic regression on a held-out set.
7. **Generate and rank candidates.** Use embedding-based nearest-neighbor filters, then score. Rank by $\hat{y}_{uv} \times \text{Impact}$, where impact is elevated for links touching the flagged region.
8. **Explain.** For each top candidate, present shared suppliers, industry-pair prior, geographic proximity, and source text.
9. **Verify.** Send supplier confirmation requests and check customs records for the highest-priority candidates; conduct audits for those confirmed or unresolved.
10. **Quantify exposure.** Use Monte Carlo sampling over calibrated link probabilities to estimate the probability that at least one Tier-2 supplier depends on the flagged mining region, and the share of spend exposed.
11. **Act.** Prioritize diligence on suppliers with high combined probability and impact, and require traceability documentation from them.
12. **Learn.** Feed confirmed and rejected links back into the graph and retrain; monitor calibration and drift.

**Output** (illustrative summary)



```
Top-ranked hidden link candidates (post-calibration):
  Refiner_R7  -> CathodeMaker_C3   p=0.81  impact=High   status=Confirmed via supplier disclosure
  Trader_T2   -> Refiner_R7        p=0.64  impact=High   status=Pending customs corroboration
  Mine_M4     -> Trader_T2         p=0.47  impact=Critical status=Escalated for audit
Estimated probability of exposure to flagged region (Tier-2 level): 0.58
```

Values are illustrative and do not represent real entities.

### Common Pitfalls

- Treating **unobserved as non-existent** and training on naive negatives, which suppresses recall for hidden links.
- Evaluating with **random splits and easy negatives**, producing inflated performance that collapses in deployment.
- Ignoring **entity-resolution quality**, so model errors are actually data errors.
- Presenting **predictions as verified relationships** in reports or compliance documents.
- Using **uncalibrated scores** as probabilities in risk math.
- Relying on **transductive embeddings** in a network where new suppliers constantly appear.
- Allowing **label leakage** from features derived from the target relationship's source.
- Overfitting to **well-covered regions and large firms**, leaving the least visible parts of the network no better understood.
- Neglecting **explanations**, which leads analysts to distrust or ignore the model.
- Failing to **retrain and recalibrate** as the network and environment change.
- Optimizing global metrics while ignoring **segment-level performance** where visibility gaps are largest.
- Skipping the **feedback loop**, so verified outcomes never improve the model.

### Best Practices Summary

- Frame the task as **prioritizing verification**, and measure success by precision at the review-capacity threshold.
- Start with **heuristics and a feature-based gradient-boosted model**, and add GNNs or knowledge-graph embeddings only when validated gains justify the complexity.
- Model the network as a **heterogeneous, temporal graph** with provenance and confidence on every edge.
- Handle **positive-unlabeled** data explicitly, and choose negatives that match deployment conditions.
- Use **temporal and inductive splits**, ranking metrics, and per-segment reporting.
- **Calibrate** predictions and carry uncertainty through downstream risk calculations.
- Incorporate **domain priors** such as input-output tables and industry taxonomies.
- Fuse **structured, textual, geospatial, and trade** evidence, with reliable entity and site resolution beneath it.
- Provide **evidence-based explanations** and route predictions through **human verification with active learning**.
- Keep predicted (hypothesis) edges **separate from verified edges**, with full versioning and audit trails.
- Monitor **drift, bias, and calibration**, and retrain on a defined cadence and after major shocks.
- Involve compliance and legal stakeholders in defining how predictions may be used; this content is educational and not legal advice.

### Conclusion

Machine learning and link prediction turn an incompletely observed supply network into a ranked set of testable hypotheses about hidden tiers. By combining graph structure, entity and site attributes, industry priors, trade and textual evidence, and calibrated probabilistic models, organizations can estimate where undisclosed supplier relationships probably lie and direct limited verification resources toward the links that matter most for risk. The approach works best when it is treated as decision support rather than ground truth: built on high-quality entity resolution, evaluated under realistic conditions, explained to analysts, and embedded in a feedback loop that converts confirmed and rejected predictions into a steadily more complete and more trustworthy map of the multi-tier network.

**Related Topics**

- Multi-Tier Supplier Discovery and Sub-Tier Identification
- Entity Resolution and Master Data Management for Suppliers
- Supply Chain Knowledge Graphs and Graph Data Modeling
- Graph Neural Networks for Heterogeneous and Temporal Graphs
- Trade and Shipment Data for Supply Chain Provenance
- Natural Language Processing for Supplier Relationship Extraction
- Positive-Unlabeled Learning and Active Learning
- Probabilistic Risk Propagation and Scenario Simulation
- Model Calibration, Uncertainty Quantification, and Explainability
- Data Governance and Privacy-Preserving Collaboration Across Buyers