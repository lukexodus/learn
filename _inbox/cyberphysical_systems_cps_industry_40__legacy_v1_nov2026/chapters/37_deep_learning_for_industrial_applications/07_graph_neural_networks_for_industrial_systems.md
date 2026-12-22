## Graph Neural Networks for Industrial Systems


Industrial systems are relational by nature. Sensors are attached to machines, machines are connected by pipes, conveyors and networks, and operations depend on one another through precedence and resource constraints. A **Graph Neural Network (GNN)** is a deep learning model that operates directly on this relational structure. Each node (sensor, machine, bus, operation) iteratively exchanges information with its neighbors to produce learned representations for prediction, detection, or control.

**Key Points**

- Graphs encode **who is connected to whom**, which flat feature vectors and fixed-grid models (MLPs, CNNs) cannot represent without discarding structure.
- GNNs share parameters across nodes and edges, so they are **permutation-invariant/equivariant**. They can also generalize **inductively** to new machines, plants or topologies (behavior depends on architecture and data; validate per use case).
- Typical industrial uses: anomaly detection and fault diagnosis, remaining useful life (RUL) estimation, root-cause analysis, scheduling, power-grid analysis, intrusion detection in Industrial Control Systems (ICS), and mesh-based surrogate simulation for digital twins.
- The hardest practical problems are usually **graph construction, label scarcity, evaluation rigor, and deployment constraints**, not the choice of GNN layer.

---

### Why Graphs Fit Industrial Data

In Cyber-Physical Systems (CPS) and Industry 4.0, physical processes are monitored and controlled by networked computation. Both the physical side (flows, energy, material) and the cyber side (networks, protocols, software dependencies) are graph-structured.

| Industrial Domain | Nodes | Edges | Typical Task |
| --- | --- | --- | --- |
| Process plant (chemical, water) | Sensors, actuators, tanks, pumps, reactors | Pipes, signal/causal links, control loops | Fault detection, root-cause ranking |
| Discrete manufacturing line | Machines, stations, buffers, products | Material flow, conveyor links | Throughput prediction, bottleneck detection |
| Job-shop scheduling | Operations | Precedence arcs, machine-sharing arcs | Dispatching policy learning |
| Power grid | Buses, generators, loads | Transmission lines, transformers | State estimation, power-flow surrogate, fault location |
| Industrial network (ICS/OT) | Hosts, PLCs, HMIs | Network flows, protocol sessions | Intrusion detection, lateral-movement detection |
| Supply chain | Suppliers, plants, warehouses, products | Shipments, bill-of-materials links | Risk propagation, demand forecasting, link prediction |
| CAD/mesh geometry | Faces, vertices, mesh cells | Adjacency, mesh edges | Feature recognition, physics surrogate |
| Multi-robot cell | Robots, workpieces, tasks | Proximity, communication, task dependency | Coordination, task allocation |

**Why not just use an MLP or LSTM on a flat sensor vector?**

- A flat vector with $N$ sensors forces the model to rediscover topology from data, which needs more samples and breaks if a sensor is added, removed or reordered.
- Sequence models (LSTM/GRU) capture temporal dependency but not explicit inter-sensor structure.
- GNNs inject a **relational inductive bias**: information flows along edges, and the same learned function is applied everywhere.

---

### Graph Foundations

**Formal definition.** A graph is $G = (V, E)$ with $|V| = N$ nodes and edge set $E \subseteq V \times V$.

- **Adjacency matrix** $A \in \mathbb{R}^{N \times N}$, where $A_{ij} \neq 0$ if an edge $j \to i$ (or $i \leftrightarrow j$) exists.
- **Degree matrix** $D$, with $D_{ii} = \sum_j A_{ij}$.
- **Node features** $X \in \mathbb{R}^{N \times F}$ (for example, windowed sensor statistics).
- **Edge features** $E_{attr} \in \mathbb{R}^{|E| \times F_e}$ (for example, pipe diameter, line impedance, correlation strength).
- **Graph Laplacian** $L = D - A$, and the symmetric normalized form:

$$L_{sym} = I - D^{-1/2} A D^{-1/2}$$

**Graph varieties common in industry**

- **Directed graphs**: material or signal flow has direction (upstream/downstream), so edge direction carries meaning.
- **Weighted graphs**: edge weights represent distance, flow capacity, correlation, or impedance.
- **Heterogeneous graphs**: multiple node and edge types (sensor, machine, product; "monitors", "feeds", "processed-by"). Distinct types need type-specific transformations.
- **Dynamic / temporal graphs**: topology or features change over time (reconfigured lines, switching power grids, time-varying network traffic).
- **Spatio-temporal graphs**: fixed topology with time-series node features (the most common setting for sensor data).
- **Hypergraphs** (less common): an edge joins more than two nodes, such as a multi-input process step.

---

### Constructing Industrial Graphs

Graph construction is often the most consequential design decision. Four main strategies exist.

1. **Physical topology**: derived from Piping and Instrumentation Diagrams (P&IDs), electrical single-line diagrams, wiring or network maps. High fidelity and interpretable, but may miss indirect causal couplings.
2. **Functional / process-flow**: derived from the control logic, recipe, or Bill of Materials. Captures operational dependencies.
3. **Data-driven**: built from correlation, mutual information, Granger-style causality tests, k-nearest-neighbor similarity, or **learned end-to-end** (structure learning). Useful when topology is undocumented, but correlation does not imply causation.
4. **Hybrid**: union or weighted combination of physical and data-driven edges. Frequently the most robust option.

**Example: physical and data-driven graph construction**

```python
import numpy as np
import networkx as nx

# --- Physical topology from a (simplified) P&ID edge list ---
pid = nx.DiGraph()
pid.add_edge("TANK_101", "PUMP_101", kind="pipe")
pid.add_edge("PUMP_101", "HX_101", kind="pipe")
pid.add_edge("HX_101", "REACTOR_201", kind="pipe")
pid.add_edge("FT_101", "PUMP_101", kind="measures")   # flow transmitter
pid.add_edge("TT_201", "REACTOR_201", kind="measures")  # temperature transmitter

# --- Data-driven graph from sensor correlations ---
def correlation_graph(X: np.ndarray, threshold: float = 0.6) -> nx.Graph:
    """X: (T, N) multivariate sensor matrix -> undirected graph of strongly correlated sensors."""
    corr = np.corrcoef(X, rowvar=False)
    N = corr.shape[0]
    G = nx.Graph()
    G.add_nodes_from(range(N))
    for i in range(N):
        for j in range(i + 1, N):
            if abs(corr[i, j]) >= threshold:
                G.add_edge(i, j, weight=float(corr[i, j]))
    return G

X = np.random.randn(1000, 8)          # placeholder sensor data
G_corr = correlation_graph(X, 0.6)
print(G_corr.number_of_nodes(), G_corr.number_of_edges())
```

**Learned adjacency.** Instead of fixing edges, learn node embeddings $E_1, E_2 \in \mathbb{R}^{N \times d}$ and form a soft adjacency (the "adaptive adjacency" idea used in spatio-temporal GNNs such as Graph WaveNet):

$$\tilde{A} = \text{Softmax}\left(\text{ReLU}(E_1 E_2^\top)\right)$$

Alternatively, as in the Graph Deviation Network (GDN), use cosine similarity between sensor embeddings $v_i$ and keep the top-$k$ neighbors per node:

$$e_{ji} = \frac{v_i^\top v_j}{\lVert v_i \rVert \, \lVert v_j \rVert}, \qquad A_{ji} = \mathbb{1}\{ j \in \text{TopK}(\{e_{ki}\}_{k \neq i}) \}$$

**Construction pitfalls**

- **Leakage**: computing correlations on the full dataset (including test period) leaks future information. Build graphs from training data only.
- **Dense graphs**: thresholds that are too permissive create near-complete graphs, which cause over-smoothing and high cost.
- **Spurious edges**: common-cause correlations (for example, two sensors both driven by ambient temperature) may mislead root-cause analysis.
- **Stale topology**: reconfigured plants require graph versioning and rebuilds.

---

### Message Passing Framework

Most GNNs fit the **Message Passing Neural Network (MPNN)** framework. At layer $l$, each node $v$ updates its hidden state $h_v^{(l)}$ by aggregating messages from its neighbors $\mathcal{N}(v)$:

$$m_v^{(l+1)} = \bigoplus_{u \in \mathcal{N}(v)} \psi\left(h_v^{(l)}, h_u^{(l)}, e_{uv}\right)$$



$$h_v^{(l+1)} = \phi\left(h_v^{(l)}, m_v^{(l+1)}\right)$$

- $\psi$: **message function** (often an MLP, possibly edge-conditioned).
- $\bigoplus$: **permutation-invariant aggregator** (sum, mean, max, or attention-weighted sum).
- $\phi$: **update function** (MLP, GRU cell, or linear layer plus nonlinearity).

After $L$ layers, a node's representation depends on its $L$-hop neighborhood (its **receptive field**).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="760" height="340" role="img" aria-label="Message passing on a plant graph (svg_diagram)">
<title>Message Passing on a Plant Graph (svg_diagram)</title>
<rect width="760" height="340" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Message Passing on a Plant Graph (svg_diagram)</text>
<circle cx="90" cy="90" r="22" fill="#cfe8ff" stroke="#2a6fb0" stroke-width="2" />
<text x="90" y="95" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">T1</text>
<circle cx="90" cy="170" r="22" fill="#cfe8ff" stroke="#2a6fb0" stroke-width="2" />
<text x="90" y="175" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">P1</text>
<circle cx="90" cy="250" r="22" fill="#cfe8ff" stroke="#2a6fb0" stroke-width="2" />
<text x="90" y="255" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">F1</text>
<rect x="260" y="110" width="90" height="50" rx="10" fill="#ffe6b3" stroke="#b07a1a" stroke-width="2" />
<text x="305" y="140" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Machine M1</text>
<rect x="260" y="220" width="90" height="50" rx="10" fill="#ffe6b3" stroke="#b07a1a" stroke-width="2" />
<text x="305" y="250" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Machine M2</text>
<rect x="470" y="150" width="100" height="55" rx="10" fill="#ffd1d1" stroke="#b03a3a" stroke-width="2" />
<text x="520" y="174" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Machine M3</text>
<text x="520" y="192" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">(target node)</text>
<line x1="112" y1="92" x2="258" y2="125" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="112" y1="168" x2="258" y2="143" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="112" y1="176" x2="258" y2="235" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="112" y1="250" x2="258" y2="250" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="350" y1="135" x2="468" y2="172" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="350" y1="245" x2="468" y2="190" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="570" y1="178" x2="650" y2="178" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<text x="700" y="174" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Updated</text>
<text x="700" y="190" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">embedding</text>
<text x="380" y="305" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Per layer: neighbor states → message → aggregate (sum/mean/max/attention) → update</text>
<text x="380" y="324" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555555">Circles = sensors, rounded boxes = machines. Two layers let T1 influence M3.</text>
</svg>

**Key properties**

- **Permutation equivariance**: relabeling nodes permutes the node outputs identically. Node-level predictions do not depend on arbitrary sensor ordering.
- **Permutation invariance** (graph-level): a **readout** function (sum, mean, max, or attention pooling) maps all node embeddings to one vector, so the result does not depend on node order:

$$h_G = \text{Readout}\left(\{ h_v^{(L)} \mid v \in V \}\right)$$

- **Expressive power**: standard message-passing GNNs are bounded by the 1-dimensional Weisfeiler-Leman (1-WL) graph isomorphism test. GIN-style sum aggregation reaches this bound.

---

### Core GNN Architectures

#### Graph Convolutional Network (GCN)

GCN (Kipf and Welling) performs a normalized neighborhood average, derived as a first-order approximation of spectral graph convolution. With self-loops $\tilde{A} = A + I$ and $\tilde{D}_{ii} = \sum_j \tilde{A}_{ij}$:

$$H^{(l+1)} = \sigma\left(\tilde{D}^{-1/2} \tilde{A} \tilde{D}^{-1/2} H^{(l)} W^{(l)}\right)$$

Simple and efficient for fixed, undirected graphs with moderate size. It is transductive in its original formulation and ignores edge features.

#### GraphSAGE

GraphSAGE learns an aggregator and supports **inductive** learning with neighbor sampling, which suits graphs that grow (new machines, new sensors):

$$h_v^{(l+1)} = \sigma\left(W \cdot \left[ h_v^{(l)} \,\Vert\, \text{AGG}\left(\{ h_u^{(l)} : u \in \mathcal{N}(v) \}\right) \right]\right)$$

Aggregators include mean, max-pool, and LSTM-based variants.

#### Graph Attention Network (GAT / GATv2)

GAT learns per-edge attention coefficients, so neighbors contribute with different importance:

$$\alpha_{ij} = \frac{\exp\left(\text{LeakyReLU}\left(a^\top [W h_i \,\Vert\, W h_j]\right)\right)}{\sum_{k \in \mathcal{N}(i)} \exp\left(\text{LeakyReLU}\left(a^\top [W h_i \,\Vert\, W h_k]\right)\right)}, \qquad h_i' = \sigma\left(\sum_{j \in \mathcal{N}(i)} \alpha_{ij} W h_j\right)$$

GATv2 changes the order of operations to $a^\top \text{LeakyReLU}(W[h_i \Vert h_j])$, which gives *dynamic* attention (the ranking of neighbors can depend on the query node). Attention is popular for sensor graphs because the weights offer a (partial) interpretability signal. Attention weights are not guaranteed to be faithful explanations.

#### Graph Isomorphism Network (GIN)

GIN uses sum aggregation with an MLP to maximize discriminative power under the 1-WL bound:

$$h_v^{(l+1)} = \text{MLP}^{(l)}\left( (1 + \epsilon) \, h_v^{(l)} + \sum_{u \in \mathcal{N}(v)} h_u^{(l)} \right)$$

Well suited to graph-level classification (for example, classifying whole assembly or circuit configurations).

#### Edge-Conditioned and Interaction Networks

When edge attributes matter (pipe diameter, line impedance, flow rate), messages condition on $e_{uv}$. A common pattern updates edges and nodes in alternation:

$$e_{ij}' = f_E(e_{ij}, h_i, h_j), \qquad h_i' = f_V\left(h_i, \sum_{j \in \mathcal{N}(i)} e_{ij}'\right)$$

This is the core of physical-simulation GNNs such as MeshGraphNets.

#### Spectral and Chebyshev Convolutions

Spectral GNNs filter signals in the graph Fourier domain, with $L = U \Lambda U^\top$:

$$g_\theta \star x = U \, g_\theta(\Lambda) \, U^\top x$$

ChebNet approximates the filter with Chebyshev polynomials $T_k$ of the scaled Laplacian $\tilde{L}$, avoiding explicit eigendecomposition:

$$g_\theta \star x \approx \sum_{k=0}^{K} \theta_k \, T_k(\tilde{L}) \, x$$

Spectral filters are tied to a specific graph structure and generalize poorly across different topologies.

#### Heterogeneous GNNs

Relational GCN (R-GCN) uses one weight matrix per relation type $r$:

$$h_i^{(l+1)} = \sigma\left( W_0 h_i^{(l)} + \sum_{r \in \mathcal{R}} \sum_{j \in \mathcal{N}_i^r} \frac{1}{c_{i,r}} W_r h_j^{(l)} \right)$$

Heterogeneous Graph Transformer (HGT) uses type-dependent attention. These fit plants with heterogeneous entities (sensors, machines, products, operators).

#### Graph Transformers

Graph transformers apply self-attention over all nodes (or large neighborhoods) with structural encodings (Laplacian eigenvectors, shortest-path distances) to mitigate over-squashing, at higher computational cost ($O(N^2)$ for full attention).

**Architecture comparison**

| Architecture | Edge Features | Inductive | Attention | Typical Industrial Fit |
| --- | --- | --- | --- | --- |
| GCN | No (weights only) | Limited | No | Small fixed sensor networks, baselines |
| GraphSAGE | No | Yes | No | Growing graphs, large networks, ICS flows |
| GAT / GATv2 | Optional | Yes | Yes | Sensor graphs, interpretability needs |
| GIN | No | Yes | No | Graph-level classification |
| MPNN / Interaction Net | Yes | Yes | Optional | Physics, mesh simulation, power grids |
| ChebNet | No | Limited | No | Fixed-topology signal processing |
| R-GCN / HGT | Via relations | Yes | HGT only | Multi-entity plants, supply chains |
| Graph Transformer | Via encodings | Yes | Yes | Long-range dependency, larger budgets |

---

### Spatio-Temporal GNNs

Industrial sensor data has both a **spatial/relational** axis (graph) and a **temporal** axis (time series). A spatio-temporal graph signal is $\mathbf{X} \in \mathbb{R}^{T \times N \times F}$.

Common design patterns:

1. **GNN then RNN**: apply a GNN per timestep, then feed the node embeddings to a GRU/LSTM (a recurrent unit that carries state over time).
2. **Graph-convolutional recurrent cells**: replace matrix multiplications inside a GRU with graph convolutions (for example, DCRNN).
3. **Temporal convolution plus graph convolution blocks**: interleave 1D (dilated) temporal convolutions with graph convolutions (STGCN, Graph WaveNet).
4. **Attention across both axes**: spatial and temporal attention (transformer-style).
5. **Window-as-feature**: flatten a window of $W$ readings per sensor into the node feature vector. This is the simplest approach and is used in the code example below.

**Diffusion convolution** (used in Graph WaveNet and DCRNN) captures multi-hop propagation with the transition matrix $P = D^{-1}A$:

$$Z = \sum_{k=0}^{K} P^k \, X \, W_k$$

Multivariate time-series methods such as MTGNN combine learned graph structure with temporal convolutions, which suits plants where the true dependency graph is unknown.

---

### Learning Tasks and Output Heads

| Level | Prediction Target | Industrial Examples | Readout / Head |
| --- | --- | --- | --- |
| **Node-level** | Per-node label or value | Sensor-fault flag, machine health state, bus voltage | MLP on $h_v^{(L)}$ |
| **Edge-level** | Per-edge label or value | Link prediction (missing supplier link), network-flow malicious/benign, line overload | MLP on $[h_u \Vert h_v \Vert e_{uv}]$ |
| **Graph-level** | One value per graph | Whole-line quality class, grid stability, CAD part class | Pooling + MLP |
| **Forecasting** | Future node signals | Next-step sensor values, load forecasting | Temporal decoder |
| **Generation / policy** | Actions over graph elements | Dispatch rule selection, topology reconfiguration | Policy head over nodes |

---

### Industrial Application Domains

#### Anomaly Detection and Fault Diagnosis in Multivariate Sensor Data

Approach: forecast or reconstruct each sensor from its graph neighbors and flag large deviations. The **Graph Deviation Network (GDN)** learns sensor embeddings, builds a top-$k$ similarity graph, applies graph attention over neighbors' windowed values to forecast the next value, and scores anomalies by normalized forecast deviation:

$$a_i(t) = \frac{\text{Err}_i(t) - \tilde{\mu}_i}{\tilde{\sigma}_i}, \qquad A(t) = \max_i a_i(t)$$

where $\tilde{\mu}_i$ and $\tilde{\sigma}_i$ are the median and interquartile range of sensor $i$'s validation errors. Because scores are per sensor, the argmax sensor and its neighbors supply a first **root-cause hypothesis**. A full implementation follows in the code section.

#### Predictive Maintenance and Remaining Useful Life (RUL)

- Nodes: sensors or components (compressor, turbine, bearing). Edges: physical coupling or learned dependency.
- Graph-level or node-level regression predicts RUL.
- Common benchmark: NASA C-MAPSS turbofan degradation data. The standard asymmetric scoring function penalizes late predictions more than early ones, with $d = \hat{RUL} - RUL$:

$$s = \sum_{i=1}^{n} \begin{cases} e^{-d_i/13} - 1 & d_i < 0 \\ e^{d_i/10} - 1 & d_i \geq 0 \end{cases}$$

#### Process Industry: Root-Cause Analysis and Alarm Management

- Use the P&ID or causal graph as the backbone.
- Alarm floods can be modeled as signals on the graph. GNN node scores or attention weights rank likely originating units.
- Fault propagation follows directed material and control flow, so **directed** message passing is appropriate.
- Benchmark process: the Tennessee Eastman Process (a widely used simulated chemical process with labeled fault types).

#### Smart Manufacturing: Scheduling and Dispatching

Job-shop scheduling can be represented as a **disjunctive graph**: nodes are operations, *conjunctive arcs* enforce job precedence, and *disjunctive arcs* connect operations that compete for the same machine. A GNN encodes the evolving partial schedule, and a policy trained by deep reinforcement learning (RL) chooses the next operation to dispatch, with makespan as the reward signal (as in "Learning to Dispatch for Job Shop Scheduling via Deep Reinforcement Learning"). Learned policies can generalize across instance sizes, because the same GNN weights apply to any graph size.

```mermaid
flowchart TD
    A["Shop state: disjunctive graph (operations, precedence arcs, machine arcs)"] --> B["Node features: processing time, earliest start, status"]
    B --> C["GNN encoder: K message-passing layers"]
    C --> D["Operation embeddings and graph embedding"]
    D --> E["Policy head: score each eligible operation"]
    E --> F["Select next operation (dispatch)"]
    F --> G["Update graph: add machine-order arc, recompute features"]
    G --> H{"All operations scheduled?"}
    H -- "No" --> B
    H -- "Yes" --> I["Makespan = reward signal"]
```

#### Power Systems

- Nodes: buses (features: active/reactive power $P$, $Q$, voltage magnitude $|V|$, angle $\theta$). Edges: lines and transformers (features: resistance, reactance, capacity).
- Tasks: power-flow surrogate (approximating the solution of the nonlinear power-flow equations at lower cost), state estimation, contingency (N-1) screening, fault location, load/renewable forecasting.
- GNNs respect grid topology and can be applied to different topologies with the same weights, though accuracy under large topology shifts must be validated [Inference].
- Standard test systems: IEEE 14-, 30-, 118-bus cases, and larger synthetic grids.

#### Industrial Network Security (ICS/OT)

- Represent hosts, PLCs and HMIs as nodes and network flows as edges with flow statistics as **edge features**.
- Edge-classification GNNs (for example, E-GraphSAGE) label each flow as benign or malicious, using both flow features and neighborhood context to expose scanning, lateral movement and command-injection patterns.
- Physical-process-aware variants combine network graphs with process-sensor graphs for CPS attack detection (for example, SWaT/WADI-style testbeds).

#### Supply Chain and Logistics

- Heterogeneous graph of suppliers, plants, warehouses and products.
- Tasks: link prediction (hidden supplier dependencies), risk propagation (disruption at tier-2 supplier impacts which finished goods), spatio-temporal demand forecasting.

#### Digital Twins and Physics Surrogates (Mesh-Based GNNs)

MeshGraphNets-style models operate on simulation meshes with an **encode-process-decode** architecture. Mesh nodes carry state (temperature, displacement, velocity), mesh edges carry relative positions, and $K$ message-passing blocks with residual connections advance the simulation state one step at a time. Applications include thermal management, structural deformation, forming, and fluid flow, where fast surrogates support design iteration and real-time digital twins. Accuracy and stability over long rollouts depend on the setup and need validation per application.

#### Quality Inspection and CAD-Aware Learning

- Boundary-representation (B-rep) CAD models form graphs of faces and edges. Models in the UV-Net / BRepNet family classify machining features and segment faces.
- Assembly graphs (parts as nodes, joints as edges) support assembly-sequence planning and tolerance-stack analysis.

#### Multi-Robot and Human-Robot Cells

- Nodes: robots, workpieces, tasks. Edges: communication links, proximity, task dependencies.
- GNN policies support decentralized coordination, since each agent only needs information from graph neighbors.

---

### Sensor-Graph Anomaly Detection

**Example**

The following self-contained example implements a simplified GDN-style detector with PyTorch Geometric. It generates synthetic sensors driven by three latent processes, learns sensor embeddings, builds a top-$k$ cosine-similarity graph, forecasts the next reading with graph attention, and scores deviations robustly.

```python
import numpy as np
import torch
import torch.nn as nn
import torch.nn.functional as F
from torch.utils.data import DataLoader, TensorDataset
from torch_geometric.nn import GATv2Conv

torch.manual_seed(0)
np.random.seed(0)
device = "cuda" if torch.cuda.is_available() else "cpu"

# ------------------------------------------------------------------
# 1. Synthetic plant: N sensors driven by 3 latent processes (4 sensors each)
# ------------------------------------------------------------------
def make_series(T, N=12, seed=0):
    rng = np.random.default_rng(seed)
    t = np.arange(T)
    latents = np.stack([np.sin(2 * np.pi * t / p + ph)
                        for p, ph in [(50, 0.0), (80, 1.0), (120, 2.0)]])   # (3, T)
    groups = np.repeat(np.arange(3), N // 3)                                # sensor -> latent
    gains = rng.uniform(0.8, 1.2, size=N)
    X = latents[groups].T * gains + 0.05 * rng.standard_normal((T, N))      # (T, N)
    return X.astype(np.float32)

X = make_series(4000)
train_raw, val_raw, test_raw = X[:2500], X[2500:3200], X[3200:].copy()

# Inject a fault: offset on sensors 0-2 for 60 steps
labels = np.zeros(len(test_raw), dtype=int)
test_raw[300:360, 0:3] += 1.5
labels[300:360] = 1

# Normalize with training statistics only (avoid leakage)
mu, sd = train_raw.mean(0), train_raw.std(0) + 1e-6
train, val, test = [(a - mu) / sd for a in (train_raw, val_raw, test_raw)]

W = 20  # window length
def make_windows(arr, W):
    xs = np.stack([arr[i:i + W].T for i in range(len(arr) - W)])   # (M, N, W)
    ys = arr[W:]                                                   # (M, N): next-step target
    return torch.tensor(xs), torch.tensor(ys)

xtr, ytr = make_windows(train, W)
xva, yva = make_windows(val, W)
xte, yte = make_windows(test, W)
y_true = labels[W:]                                                # aligned with targets

# ------------------------------------------------------------------
# 2. Model: learned sensor embeddings -> top-k graph -> GATv2 -> forecast
# ------------------------------------------------------------------
def batch_edge_index(ei, B, N):
    """Replicate a single (2, E) edge index B times with node-index offsets."""
    offs = (torch.arange(B, device=ei.device) * N).view(B, 1, 1)
    return (ei.unsqueeze(0) + offs).permute(1, 0, 2).reshape(2, -1)

class SensorGraphForecaster(nn.Module):
    def __init__(self, num_sensors, window, emb_dim=32, hidden=64, topk=4):
        super().__init__()
        self.N, self.topk = num_sensors, topk
        self.emb = nn.Embedding(num_sensors, emb_dim)
        self.in_proj = nn.Linear(window, hidden)
        self.gat = GATv2Conv(hidden + emb_dim, hidden, heads=2,
                             concat=False, add_self_loops=False)
        self.out = nn.Sequential(nn.Linear(hidden + emb_dim, hidden),
                                 nn.ReLU(), nn.Linear(hidden, 1))

    @torch.no_grad()
    def build_edge_index(self):
        e = F.normalize(self.emb.weight, dim=-1)
        sim = e @ e.t()                                              # cosine similarity (N, N)
        eye = torch.eye(self.N, dtype=torch.bool, device=sim.device)
        sim = sim.masked_fill(eye, float("-inf"))                    # exclude self
        nbrs = sim.topk(self.topk, dim=1).indices                    # (N, k): neighbors of each node
        src = nbrs.reshape(-1)                                       # j (source)
        dst = torch.arange(self.N, device=sim.device).repeat_interleave(self.topk)  # i (target)
        return torch.stack([src, dst], dim=0)                        # (2, N*k)

    def forward(self, x):                                            # x: (B, N, W)
        B, N, _ = x.shape
        h = self.in_proj(x)                                          # (B, N, hidden)
        emb = self.emb.weight.unsqueeze(0).expand(B, -1, -1)         # (B, N, emb_dim)
        z = torch.cat([h, emb], dim=-1).reshape(B * N, -1)
        ei = batch_edge_index(self.build_edge_index(), B, N)
        g = F.relu(self.gat(z, ei)).view(B, N, -1)                   # (B, N, hidden)
        return self.out(torch.cat([g, emb], dim=-1)).squeeze(-1)     # (B, N)

model = SensorGraphForecaster(num_sensors=X.shape[1], window=W).to(device)

# ------------------------------------------------------------------
# 3. Training (normal data only: unsupervised w.r.t. anomaly labels)
# ------------------------------------------------------------------
def train_model(model, x, y, epochs=15, bs=64, lr=1e-3):
    loader = DataLoader(TensorDataset(x, y), batch_size=bs, shuffle=True)
    opt = torch.optim.Adam(model.parameters(), lr=lr)
    for ep in range(epochs):
        model.train()
        total = 0.0
        for xb, yb in loader:
            xb, yb = xb.to(device), yb.to(device)
            loss = F.mse_loss(model(xb), yb)
            opt.zero_grad()
            loss.backward()
            opt.step()
            total += loss.item() * len(xb)
        print(f"epoch {ep + 1:02d}  train_mse={total / len(x):.4f}")

train_model(model, xtr, ytr)

# ------------------------------------------------------------------
# 4. Scoring: robust per-sensor normalization, max over sensors
# ------------------------------------------------------------------
@torch.no_grad()
def forecast_errors(model, x, y, bs=256):
    model.eval()
    preds = torch.cat([model(x[i:i + bs].to(device)).cpu() for i in range(0, len(x), bs)])
    return (preds - y).abs().numpy()                                 # (M, N)

val_err = forecast_errors(model, xva, yva)
med = np.median(val_err, axis=0)
iqr = np.percentile(val_err, 75, axis=0) - np.percentile(val_err, 25, axis=0)

def anomaly_scores(err):
    norm = (err - med) / (iqr + 1e-6)                                # (M, N)
    return norm.max(axis=1), norm.argmax(axis=1)                     # score, most deviating sensor

val_score, _ = anomaly_scores(val_err)
threshold = val_score.max()                                          # simple validation-based threshold

test_err = forecast_errors(model, xte, yte)
test_score, culprit = anomaly_scores(test_err)
pred = (test_score > threshold).astype(int)

tp = int(((pred == 1) & (y_true == 1)).sum())
fp = int(((pred == 1) & (y_true == 0)).sum())
fn = int(((pred == 0) & (y_true == 1)).sum())
precision = tp / max(tp + fp, 1)
recall = tp / max(tp + fn, 1)
print(f"precision={precision:.2f} recall={recall:.2f}")
print("most deviating sensors during fault:", np.bincount(culprit[y_true == 1]).argsort()[::-1][:3])
```

**Output**

A representative run prints per-epoch training MSE that decreases and then plateaus near the noise floor, followed by precision/recall for the injected fault window and a ranking of the most deviating sensors. Because the fault was injected on sensors 0-2, those indices are expected to dominate the culprit ranking. Exact numbers vary with library versions, random seeds, hardware and hyperparameters. Treat the values as illustrative, and do not use this synthetic setup as evidence of real-world performance.

**Design notes**

- Training uses only normal data. The fault labels are used solely for evaluation.
- The top-$k$ selection is non-differentiable, so the embeddings are trained through their use as node inputs to the attention layer, as in GDN-style designs. Alternatives (Gumbel-softmax, soft adjacency) make structure differentiable at higher cost.
- Thresholding with the maximum validation score is the simplest option. Production systems typically add score smoothing, persistence requirements (alarm only after $m$ consecutive exceedances), and per-asset thresholds.

---

### Heterogeneous Graph for a Production Line

**Example**

This example models sensors and machines as different node types with typed relations, then classifies machine health. It uses PyTorch Geometric `HeteroData` and `HeteroConv`.

```python
import torch
import torch.nn as nn
import torch.nn.functional as F
from torch_geometric.data import HeteroData
from torch_geometric.nn import HeteroConv, SAGEConv

torch.manual_seed(0)

data = HeteroData()
data["sensor"].x = torch.randn(40, 8)                 # 40 sensors, 8 features each
data["machine"].x = torch.randn(10, 4)                # 10 machines, 4 features each
data["machine"].y = torch.randint(0, 3, (10,))        # health class: 0/1/2

data["sensor", "monitors", "machine"].edge_index = torch.stack(
    [torch.arange(40), torch.randint(0, 10, (40,))])  # each sensor monitors one machine
data["machine", "feeds", "machine"].edge_index = torch.tensor(
    [[0, 1, 2, 3, 4, 5, 6, 7, 8],
     [1, 2, 3, 4, 5, 6, 7, 8, 9]])                    # serial production flow
data["sensor", "correlates", "sensor"].edge_index = torch.randint(0, 40, (2, 120))

class HeteroIndustrialGNN(nn.Module):
    def __init__(self, hidden=32, num_classes=3):
        super().__init__()
        def layer():
            return HeteroConv({
                ("sensor", "monitors", "machine"): SAGEConv((-1, -1), hidden),
                ("machine", "feeds", "machine"): SAGEConv((-1, -1), hidden),
                ("sensor", "correlates", "sensor"): SAGEConv((-1, -1), hidden),
            }, aggr="sum")
        self.conv1, self.conv2 = layer(), layer()
        self.lin = nn.Linear(hidden, num_classes)

    def forward(self, x_dict, edge_index_dict):
        x_dict = {k: F.relu(v) for k, v in self.conv1(x_dict, edge_index_dict).items()}
        x_dict = self.conv2(x_dict, edge_index_dict)
        return self.lin(x_dict["machine"])

model = HeteroIndustrialGNN()
with torch.no_grad():                                  # initialize lazy (-1) input dimensions
    model(data.x_dict, data.edge_index_dict)

opt = torch.optim.Adam(model.parameters(), lr=0.01)
for epoch in range(50):
    model.train()
    loss = F.cross_entropy(model(data.x_dict, data.edge_index_dict), data["machine"].y)
    opt.zero_grad()
    loss.backward()
    opt.step()
print(f"final loss: {loss.item():.4f}")
```

**Notes**

- Each relation type gets its own parameters, so "sensor monitors machine" and "machine feeds machine" are processed differently.
- In a real deployment, replace the random tensors with data from the asset model and historian, and use a proper train/validation/test split by **time** or by **plant** rather than by random node.
- Node types without incoming relations would be absent from `HeteroConv` outputs, so give every type at least one incoming relation (the `correlates` relation does this for sensors).

---

### Edge-Conditioned Block for Physics Surrogates

**Example**

An interaction-network-style block updates edges first and then nodes, with residual connections (the core of encode-process-decode simulators):

```python
import torch
import torch.nn as nn
from torch_geometric.nn import MessagePassing

def mlp(i, h, o):
    return nn.Sequential(nn.Linear(i, h), nn.ReLU(), nn.Linear(h, o))

class InteractionBlock(MessagePassing):
    def __init__(self, node_dim, edge_dim, hidden=64):
        super().__init__(aggr="add")
        self.edge_mlp = mlp(2 * node_dim + edge_dim, hidden, edge_dim)
        self.node_mlp = mlp(node_dim + edge_dim, hidden, node_dim)

    def forward(self, x, edge_index, edge_attr):
        src, dst = edge_index                                            # messages flow src -> dst
        e_new = edge_attr + self.edge_mlp(torch.cat([x[src], x[dst], edge_attr], dim=-1))
        agg = self.propagate(edge_index, size=(x.size(0), x.size(0)), e=e_new)
        x_new = x + self.node_mlp(torch.cat([x, agg], dim=-1))
        return x_new, e_new

    def message(self, e):
        return e                                                         # pass updated edge latent

# Usage: stack K blocks between an encoder (raw -> latent) and a decoder (latent -> next-state delta)
```

A typical simulator encodes mesh state into latent node/edge vectors, applies $K$ such blocks (commonly on the order of 10-15 in published work), and decodes the **change** in state per node, which is integrated forward in time.

---

### End-to-End Pipeline for Industrial GNN Systems

```mermaid
flowchart LR
    subgraph OT["Shop Floor (OT)"]
        S["Sensors and Actuators"]
        P["PLC / SCADA"]
        S --> P
    end
    subgraph IT["Data Layer"]
        U["OPC UA / MQTT Gateway"]
        H["Historian / Time-Series DB"]
        K["Asset Model / Knowledge Graph"]
        U --> H
    end
    P --> U
    H --> GB["Graph Builder"]
    K --> GB
    GB --> G["Attributed Graph Snapshots"]
    G --> M["GNN Encoder (Message Passing)"]
    M --> T1["Anomaly Detection"]
    M --> T2["RUL Estimation"]
    M --> T3["Root-Cause Ranking"]
    M --> T4["Scheduling Policy"]
    T1 --> D["Decision Support / HMI / Control Advisory"]
    T2 --> D
    T3 --> D
    T4 --> D
    D -. "feedback and labels" .-> H
```

---

### Training Strategies

**Handling label scarcity.** Industrial faults are rare, labels are expensive, and many failure modes never appear in the training period.

- **Self-supervised forecasting or reconstruction** (as in the anomaly example): train on normal operation and detect deviations.
- **Contrastive pretraining** (Deep Graph Infomax, GraphCL): learn embeddings by contrasting augmented graph views, then fine-tune with few labels.
- **Masked feature/edge autoencoding** (GraphMAE-style): mask node features and reconstruct them.
- **Semi-supervised node classification**: propagate limited labels across the graph.
- **Simulation-to-real transfer**: pretrain on digital-twin simulations, fine-tune on plant data. Domain shift is a risk and needs validation.

**Class imbalance.** Use weighted or focal loss, resampling of windows, and metrics that tolerate imbalance (precision-recall rather than accuracy).

**Scalability.** Full-batch training is often fine for plant-scale graphs (hundreds to thousands of nodes). For large graphs (grids, networks, supply chains), use neighbor sampling (GraphSAGE), subgraph sampling (Cluster-GCN, GraphSAINT), or partitioned training. Per-layer cost scales roughly linearly with the number of edges times feature dimension for sparse message passing.

**Inductive vs. transductive.** If new machines or sensors appear, prefer inductive architectures (GraphSAGE, GAT, MPNN) and avoid models that learn a free parameter per node unless nodes are fixed. In the anomaly example, per-sensor embeddings tie the model to a fixed sensor set.

**Federated and privacy-preserving learning.** When plants or partners cannot share raw data, federated training of GNNs (sharing model updates rather than data) can be considered. Graph structure itself can be sensitive, so cross-organization setups need careful design.

**Regularization against over-smoothing.** Use shallow models (2-4 layers is common), residual/skip connections, normalization layers, and DropEdge.

---

### Explainability and Trust

Operators will not act on opaque alarms. Common techniques:

- **Attention weights** (GAT): show which neighbors influenced a prediction. They are a useful signal but not guaranteed to be faithful explanations.
- **GNNExplainer / PGExplainer**: identify a small subgraph and feature subset that most influence a prediction.
- **Per-node deviation scores**: as in GDN, the sensor with the largest normalized error gives a direct, operator-friendly culprit ranking.
- **Counterfactual checks**: perturb or remove a node/edge and observe prediction change.
- **Plausibility checks against physics**: verify that highlighted subgraphs correspond to physically connected equipment.

For safety-relevant decisions, GNN outputs are best used as **decision support** alongside classical safeguards (interlocks, safety instrumented systems) rather than as the sole control authority.

---

### Deployment in Industry 4.0

**Mapping industrial information models to graphs**

- **OPC UA**: its address space is already a graph of nodes connected by typed references, so it can seed a graph builder directly.
- **Asset Administration Shell (AAS)**: the Industry 4.0 digital representation of an asset with submodels. Its structure provides entity types and relations for heterogeneous graphs.
- **Knowledge graphs / ontologies** (for example, those describing equipment hierarchies): supply typed nodes and edges and can be combined with learned edges.

**Runtime considerations**

- **Latency and edge inference**: small sensor-graph GNNs are lightweight enough for edge gateways or industrial PCs, but check latency on target hardware [Unverified for specific devices]. Export via ONNX or TorchScript where operator support allows, and verify sparse-op support in the target runtime.
- **Streaming**: maintain a rolling window buffer per node and update graph snapshots at the sampling cadence. Handle **asynchronous sampling** and **missing sensors** with masks, imputation, or by dropping nodes and edges.
- **Graph versioning**: track topology changes (maintenance, reconfiguration) and trigger re-validation or retraining.
- **Monitoring**: watch score distributions, input drift, and embedding drift. Retrain on schedule or on drift triggers.
- **Model compression**: quantization, pruning, and distillation can reduce footprint, but should be checked against detection accuracy.
- **Security**: GNNs can be vulnerable to adversarial perturbations of features or structure. In CPS settings, sensor spoofing is a realistic threat, so combine learned detection with physical-consistency checks.

---

### Evaluation and Benchmarks

**Common datasets (availability and licensing vary; verify before use)**

| Domain | Datasets |
| --- | --- |
| Water treatment / ICS anomaly detection | SWaT, WADI (iTrust, SUTD), HAI |
| Spacecraft telemetry | SMAP, MSL |
| Server/machine telemetry | SMD |
| Chemical process | Tennessee Eastman Process |
| RUL | NASA C-MAPSS |
| Power systems | IEEE 14/30/118-bus test cases |
| Network intrusion | UNSW-NB15, CIC-IDS2017, ToN-IoT, BoT-IoT |

**Metrics**

- Detection: precision, recall, F1, AUROC, AUPRC. Prefer AUPRC under heavy imbalance.
- Root-cause: precision@k or hit-rate@k of the true faulty node within the top-$k$ ranked nodes.
- Forecasting/regression: MAE, RMSE, MAPE.
- RUL: RMSE plus the asymmetric C-MAPSS score.
- Scheduling: makespan, tardiness, optimality gap against a solver or dispatching-rule baselines, and generalization to larger instances.
- Surrogates: rollout error over long horizons, conservation-law violation, speed-up versus the numerical solver.

**Evaluation pitfalls**

- **Point-adjust (PA) F1 inflation**: counting an entire anomalous segment as detected when any single point is flagged can greatly inflate scores, and even random detectors can look strong. Report point-wise metrics and stricter protocols alongside any adjusted scores (see the critique of time-series anomaly-detection evaluation by Kim et al., AAAI 2022).
- **Temporal leakage**: split by time. Normalization statistics, graph construction and thresholds should use training data only.
- **Graph leakage**: when using transductive models, ensure test-node labels and test-period edges do not influence training.
- **Baselines**: always compare against strong non-graph baselines (per-sensor forecasting, PCA, LSTM autoencoders). A GNN must justify its added complexity.
- **Threshold selection**: report sensitivity, since a single tuned threshold on test data is optimistic.

---

### Challenges and Limitations

- **Over-smoothing**: repeated aggregation makes node embeddings converge toward similar values (for connected graphs, repeated application of a normalized adjacency operator tends toward its dominant eigenvector), so deep GNNs lose discriminative power.
- **Over-squashing**: information from distant nodes is compressed through bottleneck edges, which limits long-range dependency (relevant to long process chains).
- **Heterophily**: standard aggregation assumes connected nodes are similar. Connected industrial components (a pump and a tank) are often functionally different, which favors architectures with separate self and neighbor weights (GraphSAGE-style, R-GCN) or attention.
- **Graph quality**: wrong, missing or stale edges can degrade performance more than model choice.
- **Distribution shift**: new operating regimes, product variants, seasonal effects and sensor replacement shift feature distributions.
- **Dynamic topology**: reconfiguration requires temporal-graph methods or frequent rebuilds.
- **Real-time and resource limits**: edge devices constrain model size and sparse-operation support.
- **Certification and safety**: regulated environments require traceability and validation that learned models rarely provide by default.

---

### Tooling Landscape

| Tool | Purpose |
| --- | --- |
| **PyTorch Geometric (PyG)** | Most widely used GNN library for PyTorch: layers, heterogeneous graphs, samplers, explainers |
| **PyG Temporal** | Spatio-temporal GNN layers and datasets |
| **Deep Graph Library (DGL)** | Multi-backend GNN library with strong large-graph and distributed support |
| **Spektral** | GNN library for Keras/TensorFlow |
| **NetworkX** | Graph construction, analysis, and visualization (not for GNN training) |
| **Neo4j / graph databases** | Persistent asset and topology storage, with graph algorithms for feature engineering |
| **ONNX / TorchScript** | Model export for edge and production runtimes |

---

### Practical Best-Practice Checklist

1. Start with the **graph**: document the source of every edge (physical, functional, learned) and keep it versioned.
2. Establish **non-graph baselines** before adding GNN layers.
3. Keep models **shallow** (2-4 message-passing layers) and add residual connections before going deeper.
4. Split data by **time** (and by plant/asset where relevant). Fit all preprocessing on training data only.
5. Use **robust, per-node normalization** of scores and require persistence before raising alarms.
6. Provide **explanations** (culprit node, influential neighbors) with every alert.
7. Validate against **physical consistency** (do flagged components connect plausibly?).
8. Plan for **drift monitoring**, retraining, and graph updates from day one.
9. Report **multiple metrics** under strict protocols, including point-wise detection scores.
10. Keep GNNs in an **advisory** role for safety-critical loops unless formally validated.

---

**Conclusion**

Graph Neural Networks give Industry 4.0 systems a principled way to learn from the relational structure of plants, grids, networks, and supply chains. Message passing lets models reason about equipment and signals in context, supporting anomaly detection, root-cause analysis, predictive maintenance, scheduling, security, and physics surrogates within one framework. Success depends less on exotic architectures than on trustworthy graph construction, leakage-free evaluation, strong baselines, explainable outputs, and a deployment plan that handles drift and topology change. Behavior and performance differ between datasets, libraries and hardware, so every claim in a given setting should be validated empirically.

**Related Topics**

- Spatio-temporal forecasting with graph recurrent and graph-convolutional temporal models
- Learning graph structure and causal discovery for industrial sensors
- Graph-based reinforcement learning for scheduling and process control
- Physics-informed and mesh-based neural simulators for digital twins
- Knowledge graphs, OPC UA information models, and Asset Administration Shell integration
- Self-supervised and contrastive graph learning for label-scarce plants
- Explainable AI for GNNs (GNNExplainer, PGExplainer, counterfactual explanations)
- Federated and privacy-preserving graph learning across plants
- Graph-based intrusion detection for ICS/OT networks
- Edge deployment and optimization of GNN inference (quantization, ONNX, sparse kernels)
- Uncertainty quantification and robustness of GNNs under sensor faults and attacks