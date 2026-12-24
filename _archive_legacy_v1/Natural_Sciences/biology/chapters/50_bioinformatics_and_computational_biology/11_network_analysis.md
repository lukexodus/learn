## Network Analysis


### Overview

Network analysis in biology models molecular and organismal relationships as graphs — collections of nodes (entities) connected by edges (relationships) — to reveal system-level structure that isn't apparent from studying individual components in isolation. This approach underlies systems biology, allowing researchers to study how genes, proteins, and metabolites interact as integrated networks rather than independent parts.

### Core Graph Theory Concepts

**Key Points**

- A network/graph $G = (V, E)$ consists of vertices/nodes $V$ and edges $E$ connecting them
- **Directed vs. undirected**: directed edges represent asymmetric relationships (e.g., gene A regulates gene B); undirected edges represent symmetric relationships (e.g., protein A binds protein B)
- **Weighted vs. unweighted**: weighted edges carry a value representing interaction strength, confidence, or distance
- **Degree**: number of edges connected to a node; in directed graphs, split into in-degree and out-degree

### Types of Biological Networks

#### 1. Protein-Protein Interaction (PPI) Networks

Nodes are proteins; edges represent physical or functional interactions.

- Derived from experimental methods (yeast two-hybrid, co-immunoprecipitation, mass spectrometry) or curated databases
- Common databases: **STRING**, **BioGRID**, **IntAct**

#### 2. Gene Regulatory Networks (GRNs)

Directed networks where edges represent regulatory relationships (e.g., transcription factor → target gene).

- Inferred from expression data, ChIP-seq (transcription factor binding), or perturbation experiments
- Captures how genes activate or repress one another

#### 3. Metabolic Networks

Nodes represent metabolites and/or enzymes; edges represent biochemical reactions.

- Used in flux balance analysis (FBA) to model metabolic capabilities under constraints

#### 4. Co-expression Networks

Edges connect genes whose expression levels are correlated across samples/conditions, implying potential shared regulation or function.

- **WGCNA** (Weighted Gene Co-expression Network Analysis) is a widely used method for constructing and analyzing these networks

#### 5. Signaling Networks

Represent cascades of molecular signal transduction events (e.g., kinase cascades), often directed and including activating/inhibiting edge types

#### 6. Ecological and Epidemiological Networks

- Food webs (species interactions)
- Disease transmission networks (contact networks in epidemiology)

### Network Construction Workflow

```mermaid
flowchart TD
    A[Raw Data - Expression, Interaction, Sequencing] --> B[Define Nodes]
    B --> C[Define Edge Criteria - Correlation, Interaction Evidence]
    C --> D[Apply Threshold / Significance Filter]
    D --> E[Construct Graph]
    E --> F[Topological Analysis]
    E --> G[Community Detection]
    E --> H[Visualization]
    F --> I[Biological Interpretation]
    G --> I
    H --> I
```

### Key Topological Metrics

- **Degree distribution**: many biological networks (especially PPI networks) approximate **scale-free** distributions, where a small number of highly connected "hub" nodes coexist with many low-degree nodes
- **Clustering coefficient**: measures how interconnected a node's neighbors are, reflecting local network density
- **Betweenness centrality**: quantifies how often a node lies on shortest paths between other nodes, identifying "bottleneck" or bridging nodes
- **Closeness centrality**: measures how close a node is to all others in the network, on average
- **Eigenvector centrality**: measures node importance based on the importance of its neighbors (nodes connected to well-connected nodes score higher)
- **Shortest path length**: minimum number of edges connecting two nodes; average path length characterizes overall network connectivity ("small-world" property common in biological networks)

$$C(v) = \frac{2 e_v}{k_v (k_v - 1)}$$

where $C(v)$ is the clustering coefficient of node $v$, $e_v$ is the number of edges among $v$'s neighbors, and $k_v$ is $v$'s degree.

### Community Detection

Identifying densely connected subgroups (modules) within a larger network, often corresponding to functional units (e.g., a protein complex or pathway).

- **Modularity-based methods**: Louvain and Leiden algorithms optimize a modularity score measuring how much denser connections are within communities versus between them
- **Hierarchical clustering**: builds nested community structures from pairwise distances/similarities
- **Markov Clustering (MCL)**: simulates random walks to identify natural clusters, commonly used for protein family/ortholog clustering

### Practical Example: PPI Network Analysis with NetworkX

```python
import networkx as nx
import pandas as pd

# Load edge list: protein_A, protein_B, confidence_score
edges = pd.read_csv("ppi_edges.csv")

G = nx.Graph()
for _, row in edges.iterrows():
    G.add_edge(row['protein_A'], row['protein_B'], weight=row['confidence_score'])

print(f"Nodes: {G.number_of_nodes()}, Edges: {G.number_of_edges()}")

# Compute centrality measures
degree_centrality = nx.degree_centrality(G)
betweenness = nx.betweenness_centrality(G, weight='weight')
clustering = nx.clustering(G)

# Identify hub proteins (top 10 by degree)
hubs = sorted(degree_centrality.items(), key=lambda x: x[1], reverse=True)[:10]
print("Top hub proteins:", hubs)

# Community detection
from networkx.algorithms.community import louvain_communities
communities = louvain_communities(G, weight='weight', seed=42)
print(f"Detected {len(communities)} communities")

# Average shortest path length (small-world check), only valid if graph is connected
if nx.is_connected(G):
    avg_path_length = nx.average_shortest_path_length(G)
    print(f"Average shortest path length: {avg_path_length:.2f}")
```

**Output**

- Ranked list of hub proteins likely playing central structural or regulatory roles
- Detected community modules, candidates for shared functional pathways or protein complexes
- Global topology metrics characterizing overall network organization

### Gene Co-expression Network Example (R / WGCNA Concept)

```r
library(WGCNA)

# expr_matrix: samples x genes
softPower <- pickSoftThreshold(expr_matrix)$powerEstimate

adjacency_matrix <- adjacency(expr_matrix, power = softPower)
TOM <- TOMsimilarity(adjacency_matrix)
dissTOM <- 1 - TOM

gene_tree <- hclust(as.dist(dissTOM), method = "average")
modules <- cutreeDynamic(gene_tree, distM = dissTOM, minClusterSize = 30)

# Modules represent co-expressed gene clusters, candidates for shared regulation/function
table(modules)
```

### Network Visualization Considerations

- **Force-directed layouts** (e.g., Fruchterman-Reingold, spring layouts) position nodes to minimize edge crossings and reflect connectivity visually
- **Cytoscape**: the standard dedicated GUI tool for biological network visualization, supporting extensive plugin ecosystems (e.g., ClusterONE, MCODE for complex detection)
- Large networks (>1000s of nodes) often require filtering (e.g., showing only high-confidence edges or top hub subnetworks) for interpretable visualization

### Network Comparison and Integration

- **Differential network analysis**: comparing network structure between conditions (e.g., disease vs. healthy) to identify condition-specific interactions or rewiring
- **Multi-layer/multi-omics networks**: integrating multiple network types (e.g., PPI + gene regulatory + metabolic) to capture cross-level regulatory relationships
- **Network propagation/diffusion**: spreading a signal (e.g., known disease genes) across a network to prioritize novel candidate genes based on network proximity to known signal

### Limitations and Open Challenges

- **Data incompleteness and bias**: PPI and interaction databases are skewed toward well-studied genes/proteins ("streetlight effect"), underrepresenting less-studied biology
- **Static vs. dynamic representation**: most networks represent a static snapshot, while real biological interactions are context-dependent (cell type, condition, time) [Inference: dynamic and context-specific network modeling is an active and growing research area rather than a fully solved problem]
- **Correlation vs. causation**: co-expression and correlation-based networks capture statistical association, not necessarily direct physical or causal interaction
- **Threshold sensitivity**: edge-inclusion thresholds (e.g., correlation cutoffs, confidence scores) can substantially change network topology and downstream conclusions, requiring careful sensitivity analysis
- **Scalability**: some topological algorithms (e.g., exact betweenness centrality) scale poorly to very large networks, requiring approximate algorithms

### Applications

- Identifying disease-associated genes via network proximity to known disease genes
- Discovering drug targets by analyzing network hubs and bottlenecks
- Understanding protein complex composition and function
- Modeling metabolic capabilities and engineering microbial strains (synthetic biology)
- Epidemiological modeling of disease spread through contact networks

**Related Topics**

- Systems Biology and Multi-Omics Integration
- Gene Regulatory Network Inference
- Flux Balance Analysis (Metabolic Modeling)
- Graph Neural Networks for Biological Data
- Machine Learning in Biology
- Single-Cell RNA Sequencing Analysis