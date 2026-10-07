## Graph-based Representations of Modular Robot States

### Overview

A modular robot configuration—the arrangement of individual modules, their connections, and relative poses—is naturally represented as a graph rather than as a flat list or fixed-size vector. Each module maps to a graph vertex, and each physical connector-to-connector docking between modules maps to an edge. This representation underlies reconfiguration planning because state transitions (attach, detach, reorient) become well-defined graph operations, and the reconfiguration problem itself reduces to a form of graph transformation or graph edit distance search.

**Key Points**

- Modules are vertices; physical connections are edges
- Vertex and edge attributes encode module type, connector orientation, and docking face
- Graph isomorphism testing is required to detect symmetric/equivalent configurations
- The state space of a modular robot system is the set of all valid graphs reachable under the connection constraints of the hardware

### Formal Definition

A modular robot configuration is typically modeled as an attributed, undirected (or in some architectures, directed) graph:

$$G = (V, E, \phi, \psi)$$

Where:

- $V$ is the set of modules
- $E \subseteq V \times V$ is the set of physical inter-module connections
- $\phi: V \rightarrow \Sigma_V$ assigns each vertex a label from a module-type alphabet (e.g., actuator module, passive link, battery module)
- $\psi: E \rightarrow \Sigma_E$ assigns each edge a label describing connector faces used and relative orientation (docking angle, e.g. one of 4 or 6 discrete rotations depending on connector geometry)

For lattice-based systems (e.g., cubic modules on a grid), vertices are additionally annotated with lattice coordinates $(x, y, z) \in \mathbb{Z}^3$; for chain/tree-type systems (e.g., serial or branching module chains), edges carry joint angle or degree-of-freedom (DoF) state.

### Representation Variants

**Adjacency Matrix**

For $n$ modules, an $n \times n$ matrix $A$ where $A_{ij} \neq 0$ indicates modules $i$ and $j$ are docked. Entries can be extended from binary to categorical/vector-valued to encode which connector faces are used.



```
      M1  M2  M3  M4
M1  [  0   1   0   0 ]
M2  [  1   0   1   1 ]
M3  [  0   1   0   0 ]
M4  [  0   1   0   0 ]
```

This corresponds to M2 acting as a hub connected to M1, M3, and M4.

**Adjacency List**

More memory-efficient for sparse configurations (most modular robots have low connectivity degree, typically 4–6 max per module face):



```
M1: [M2(face=N, rot=0)]
M2: [M1(face=S, rot=0), M3(face=E, rot=90), M4(face=W, rot=0)]
M3: [M2(face=W, rot=270)]
M4: [M2(face=E, rot=180)]
```

**Incidence-based / Hypergraph Extension**

Some architectures (e.g., modules with a single connector shared across multiple simultaneous docks, or lattice cells) are better modeled with incidence structures or hypergraphs, where an edge/hyperedge can represent a shared lattice cell occupied by multiple module faces rather than a strict pairwise connection.

**Typed Attribute Graphs**

For heterogeneous modular systems (distinct module classes such as actuator, sensor, battery, connector-only), vertices carry a type label $\phi(v)$, and planning algorithms must respect type-compatibility constraints on edges (e.g., a battery module may only dock to a power-bus-compatible face).

### Graph Properties Relevant to Reconfiguration Planning

- **Connectivity**: The configuration graph must remain connected (or satisfy a minimum-connectivity constraint) throughout a reconfiguration sequence for systems where communication/power is passed module-to-module. Disconnection checks are $O(V + E)$ via BFS/DFS.
- **Degree Constraints**: Each vertex has a maximum degree bounded by the physical number of connector faces on that module type (commonly 4 or 6).
- **Planarity/Embeddability**: For lattice-constrained systems, the graph must be embeddable into the discrete lattice without geometric collision—this is a stronger constraint than abstract graph validity and requires a joint graph + geometric feasibility check.
- **Automorphism Group**: Symmetric configurations (e.g., a symmetric chain or grid) have non-trivial graph automorphisms. Planning algorithms exploit this to collapse symmetric states in the search space, reducing effective branching factor.
- **Graph Edit Distance (GED)**: The reconfiguration cost between initial configuration $G_i$ and goal configuration $G_g$ is commonly approximated using GED—the minimum number of vertex/edge insertions, deletions, and relabelings to transform $G_i$ into $G_g$. Exact GED is NP-hard in general, so planners use heuristic approximations (e.g., bipartite matching on module attributes as a lower bound).

### State Transitions as Graph Operations

Reconfiguration actions map directly onto graph edit operations:

| Physical Action | Graph Operation |
| --- | --- |
| Module detaches from neighbor | Edge deletion |
| Module attaches to new neighbor | Edge insertion |
| Module changes docking face/orientation | Edge relabeling ($\psi$ update) |
| Module added to/removed from system | Vertex insertion/deletion |
| Module type reconfigured (rare, heterogeneous systems) | Vertex relabeling ($\phi$ update) |

A reconfiguration plan is thus a sequence of graphs $G_0, G_1, \dots, G_k$ where $G_0$ is the initial state, $G_k$ satisfies the goal (either exactly $G_k \cong G_{goal}$ under graph isomorphism, or satisfies a goal predicate over the graph), and each transition $G_t \rightarrow G_{t+1}$ corresponds to one physically realizable single-module or single-connection move.

```mermaid
graph LR
    G0["G0: Initial Config (svg_diagram)"] -->|detach M3-M2| G1["G1: M3 free"]
    G1 -->|move M3| G2["G2: M3 relocated"]
    G2 -->|attach M3-M4| G3["G3: Goal Config"]
```

### Goal Specification via Graph Isomorphism

Because two configurations can be structurally identical but differ in absolute lattice position or module labeling, goal checking is usually posed as **subgraph or full graph isomorphism** rather than exact equality:

$$G_{current} \cong G_{goal} \iff \exists \text{ bijection } f: V_{current} \rightarrow V_{goal} \text{ s.t. } (u,v) \in E_{current} \Leftrightarrow (f(u),f(v)) \in E_{goal}$$

with attribute consistency $\phi(v) = \phi(f(v))$ and $\psi(u,v) = \psi(f(u),f(v))$ additionally required for attributed graphs. In practice, planners use canonical labeling algorithms (such as those implemented in nauty/Traces or VF2-family algorithms) to normalize graphs before comparison, avoiding a combinatorial isomorphism search at every planning step.

### Worked Example

Consider a 4-module chain robot reconfiguring into a 4-module "T" shape.

**Initial state graph** (chain: M1–M2–M3–M4):



```
V = {M1, M2, M3, M4}
E = {(M1,M2), (M2,M3), (M3,M4)}
```

**Goal state graph** (T-shape: M2 is hub connected to M1, M3, M4):



```
V = {M1, M2, M3, M4}
E = {(M1,M2), (M2,M3), (M2,M4)}
```

Graph edit distance: comparing edge sets, $(M3,M4)$ is deleted and $(M2,M4)$ is inserted — GED = 2. This immediately tells the planner that a minimum of one detach and one attach action is physically required, independent of the geometric path M4 must travel, giving a lower bound used for search heuristics (e.g., in A* over the configuration space).



```
Initial (chain)          Goal (T-shape)

M1-M2-M3-M4        →      M1-M2-M3
|
                              M4
```

### SVG Diagram: Chain-to-T Reconfiguration as Graph Transformation

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260">
<text x="20" y="24" font-size="14" font-family="sans-serif" font-weight="bold">Chain-to-T Module Reconfiguration (svg_diagram)</text>


<text x="60" y="55" font-size="13" font-family="sans-serif">Initial: G0</text>

<circle cx="60" cy="90" r="16" fill="`#4A90D9`" />

<text x="60" y="95" font-size="11" text-anchor="middle" fill="white" font-family="sans-serif">M1</text>

<circle cx="120" cy="90" r="16" fill="`#4A90D9`" />

<text x="120" y="95" font-size="11" text-anchor="middle" fill="white" font-family="sans-serif">M2</text>

<circle cx="180" cy="90" r="16" fill="`#4A90D9`" />

<text x="180" y="95" font-size="11" text-anchor="middle" fill="white" font-family="sans-serif">M3</text>

<circle cx="240" cy="90" r="16" fill="`#E07A5F`" />

<text x="240" y="95" font-size="11" text-anchor="middle" fill="white" font-family="sans-serif">M4</text>

<line x1="76" y1="90" x2="104" y2="90" stroke="#333" stroke-width="2" />

<line x1="136" y1="90" x2="164" y2="90" stroke="#333" stroke-width="2" />

<line x1="196" y1="90" x2="224" y2="90" stroke="`#E07A5F`" stroke-width="2" stroke-dasharray="4,3" />


<line x1="290" y1="90" x2="360" y2="90" stroke="#333" stroke-width="2" marker-end="url(#arrow)" />
<text x="325" y="75" font-size="10" text-anchor="middle" font-family="sans-serif">detach + attach</text>


<text x="440" y="55" font-size="13" font-family="sans-serif">Goal: Gk</text>

<circle cx="420" cy="90" r="16" fill="`#4A90D9`" />

<text x="420" y="95" font-size="11" text-anchor="middle" fill="white" font-family="sans-serif">M1</text>

<circle cx="480" cy="90" r="16" fill="`#4A90D9`" />

<text x="480" y="95" font-size="11" text-anchor="middle" fill="white" font-family="sans-serif">M2</text>

<circle cx="540" cy="90" r="16" fill="`#4A90D9`" />

<text x="540" y="95" font-size="11" text-anchor="middle" fill="white" font-family="sans-serif">M3</text>

<circle cx="480" cy="150" r="16" fill="`#5FB07A`" />

<text x="480" y="155" font-size="11" text-anchor="middle" fill="white" font-family="sans-serif">M4</text>

<line x1="436" y1="90" x2="464" y2="90" stroke="#333" stroke-width="2" />

<line x1="496" y1="90" x2="524" y2="90" stroke="#333" stroke-width="2" />

<line x1="480" y1="106" x2="480" y2="134" stroke="`#5FB07A`" stroke-width="2" />

</svg>

### Algorithmic Use Cases

- **State-space search**: Nodes in the reconfiguration planner's search tree/graph (A*, RRT variants adapted for discrete configuration spaces, or breadth-first search for small systems) are themselves configuration graphs $G$. This is a graph-of-graphs structure and must not be confused with the module connectivity graph itself.
- **Heuristic estimation**: Graph edit distance or degree-sequence difference between current and goal graphs provides an admissible or near-admissible heuristic for informed search.
- **Symmetry reduction**: Automorphism detection collapses equivalent graph states, which is essential because naive state spaces for $n$-module systems grow combinatorially—module labeling introduces $O(n!)$ spurious duplicate states without symmetry handling.
- **Distributed/self-reconfiguring systems**: Individual modules often only have local graph knowledge (their immediate neighbors), so distributed algorithms operate on local subgraph views and propagate consensus about global graph state, relevant to systems such as M-TRAN, SMORES, or CKBot-style architectures. [Inference: exact algorithmic behavior differs by system implementation and hardware generation.]

### Complexity Considerations

- Exact graph isomorphism is not known to be polynomial-time in general but is efficiently solvable in practice for the small, sparse, bounded-degree graphs typical of modular robots (bounded-degree graph isomorphism is polynomial via Luks' algorithm).
- Full reconfiguration planning (finding a minimal-length action sequence between two configuration graphs subject to physical feasibility, such as connectivity-preserving moves) is generally NP-hard, motivating the use of heuristic search, meta-module/hierarchical decomposition, or macro-action libraries rather than exhaustive graph search for large $n$.
- [Unverified] Specific complexity bounds vary by connector model (sliding-cube model, cluster-flow model, chain-type model), and claims about tractability should be checked against the specific motion model assumed by a given planner.

### Related Topics

- Configuration space search algorithms (A*, RRT, D* for reconfiguration)
- Graph edit distance heuristics for motion planning
- Lattice-based vs. chain-based modular robot motion models (sliding-cube, cluster-flow)
- Distributed consensus on local graph state in self-reconfiguring systems
- Canonical graph labeling and automorphism detection (VF2, nauty)
- Meta-module abstraction and hierarchical reconfiguration planning
- Connector/docking mechanism design and its effect on edge label alphabets