## Graph Theory and Shortest Paths


### Overview

Graph theory supplies the data structures and algorithms that convert a physical transport network (roads, rail, shipping lanes, air links) into the distance and cost matrices used by facility location models. Planar Center-of-Gravity (CoG) models treat distance as a straight line, usually Euclidean or rectilinear, between coordinates. Real logistics networks restrict movement to arcs, so the cost $c_{ij}$ of serving demand point $j$ from candidate site $i$ is generally a **shortest-path distance** (or travel time or cost) on a network.

This reference covers the following:

- Graph fundamentals and representations.
- The shortest path problem and its formulations.
- Core algorithms (BFS, Dijkstra, Bellman-Ford, Floyd-Warshall, Johnson, A*, DAG relaxation).
- Network-based facility location concepts (median, center, covering sets, Voronoi partitions, trees).
- A fully worked numerical example with code.
- Practical computation and modeling guidance.

### Graph Fundamentals

A **graph** $G=(V,E)$ consists of a vertex (node) set $V$ and an edge set $E$. A **directed graph** (digraph) $G=(V,A)$ uses ordered pairs called **arcs**. A **weighted graph** adds a weight function $w:E\to\mathbb{R}$ giving length, time, or cost.

| Term | Definition | Logistics meaning |
| --- | --- | --- |
| Vertex / node | Basic point entity | Demand point, candidate site, intersection, port |
| Edge / arc | Connection between two vertices (undirected / directed) | Two-way road / one-way road |
| Weight $w_{uv}$ | Numeric attribute of an edge | Distance, travel time, toll, cost per unit |
| Degree $\deg(v)$ | Number of incident edges (in/out-degree for digraphs) | Number of road segments meeting at an intersection |
| Walk, path, cycle | Vertex sequences along edges; a path repeats no vertex; a cycle returns to its start | Route, tour |
| Connected graph | A path exists between every vertex pair | Every demand point is reachable |
| Strongly connected digraph | A directed path exists in both directions for every pair | Required for outbound and return trips with one-way streets |
| Tree | Connected graph with no cycles, $|E|=|V|-1$ | Feeder or collection network |
| DAG | Directed acyclic graph | Multi-stage supply chain (supplier → plant → DC → store) |
| Bipartite graph | Vertex set splits into two classes with edges only between them | Facility-to-customer assignment graph |
| Multigraph | Allows parallel edges | Multiple modes between the same two nodes |

Useful identities: the **handshake lemma** states $\sum_{v}\deg(v)=2|E|$ for undirected graphs. Road networks are sparse, meaning $|E|=O(|V|)$, with average degree typically only a few arcs per node [Inference: varies by region and by how the network is simplified]. This sparsity makes adjacency-list algorithms far more efficient than dense-matrix algorithms.

#### Graph Representations

| Representation | Space | Edge lookup | Iterate neighbors of $u$ | Best for |
| --- | --- | --- | --- | --- |
| Adjacency matrix | $O(|V|^2)$ | $O(1)$ | $O(|V|)$ | Small or dense graphs, Floyd-Warshall |
| Adjacency list | $O(|V|+|E|)$ | $O(\deg(u))$ | $O(\deg(u))$ | Sparse road networks, Dijkstra |
| Edge list | $O(|E|)$ | $O(|E|)$ | $O(|E|)$ | Bellman-Ford, sorting edges (Kruskal) |
| Compressed sparse row (CSR) | $O(|V|+|E|)$ | $O(\log\deg)$ | $O(\deg(u))$ | Large-scale numerical libraries (e.g., sparse-matrix graph routines) |

### From a Transport Network to a Graph Model

Typical modeling steps:

1. **Define nodes:** intersections, demand points, candidate facility sites, ports, rail terminals.
2. **Define arcs:** road segments, rail links, ferry or air legs. Create two opposite arcs for a two-way street, and a single arc for a one-way street.
3. **Choose the weight:** distance, free-flow time, congested time, monetary cost (fuel plus tolls plus driver time), or a generalized cost combining these. Distance and time rankings can differ, so the weight must match the model objective.
4. **Snap demand and candidate points to the network:** attach each point to the nearest node or edge (adding the access distance as a connector arc). Snapping errors are a common source of distance bias.
5. **Handle restrictions:** turn bans, vehicle-class limits, and time windows are often modeled with an expanded graph (for example, one node per arc, or a line graph) so that turn penalties become arc weights.
6. **Verify connectivity:** disconnected components yield infinite distances, which can make a downstream optimization infeasible or distort it.

**Relationship to planar distance.** Network distance is commonly approximated as a multiple of straight-line distance, $d_{\text{network}}\approx k\cdot d_{\text{Euclid}}$, with $k$ called the **circuity** (or detour) factor. Values above 1 are expected and depend on the region and network density [Inference: region-dependent; calibrate on local data]. When a network is a regular grid with unit-speed travel along axes, distances become rectilinear (Manhattan), and the 1-median separates by coordinate into a weighted median in each dimension.

### The Shortest Path Problem

**Definition.** For a weighted digraph $G=(V,A,w)$, the length of a path is the sum of its arc weights. The **shortest path distance** $d(s,t)$ is the minimum length over all $s\to t$ paths (infinite if none exists). Variants:

| Variant | Question | Typical logistics use |
| --- | --- | --- |
| Single-pair | Best route from $s$ to $t$ | One delivery route |
| Single-source (SSSP) | Distance from $s$ to every vertex | Service area of one candidate depot |
| Single-destination | Distance from every vertex to $t$ | Inbound cost to one facility (run on the reversed graph) |
| All-pairs (APSP) | Distances between all vertex pairs | Full cost matrix for location models |
| Multi-source | Distance to the nearest of a set of sources | Nearest-open-facility assignment |
| $k$-shortest paths | The $k$ best paths | Route alternatives, resilience analysis |

#### Optimality Conditions

The distance labels $d(v)$ from a source $s$ satisfy the **Bellman equations**:

$$d(s)=0,\qquad d(v)=\min_{(u,v)\in A}\{d(u)+w_{uv}\}\ \ \text{for } v\ne s$$

Labels are valid shortest-path distances exactly when no arc violates the **triangle (relaxation) condition** $d(v)\le d(u)+w_{uv}$ for every arc $(u,v)$. The basic operation shared by all label-based algorithms is **relaxation**:

```text
relax(u, v):
    if d[u] + w(u, v) < d[v]:
        d[v] = d[u] + w(u, v)
        pred[v] = u
```

If the weights are positive and the graph is undirected, the shortest-path distance is a **metric**: it is non-negative, symmetric, and satisfies $d(u,w)\le d(u,v)+d(v,w)$. Directed networks with one-way streets generally produce asymmetric $d(i,j)\ne d(j,i)$, which matters when outbound and return costs differ.

#### Linear Programming Formulation

Let $f_{uv}\ge 0$ be the flow on arc $(u,v)$ for a single unit shipped from $s$ to $t$:

$$\min \sum_{(u,v)\in A} w_{uv}\,f_{uv}$$

subject to flow conservation at every node $u$:

$$\sum_{v:(u,v)\in A} f_{uv}-\sum_{v:(v,u)\in A} f_{vu}=
\begin{cases}
1 & u=s\\
-1 & u=t\\
0 & \text{otherwise}
\end{cases}$$

The constraint matrix is a node-arc incidence matrix, which is **totally unimodular** (every square submatrix has determinant in $\{-1,0,1\}$). Consequently, the LP has an integral optimal solution at a vertex, with $f_{uv}\in\{0,1\}$ selecting the path arcs, without requiring integer constraints. This also explains why shortest path appears as a building block inside larger mixed-integer facility location models.

#### Negative Weights and Negative Cycles

Negative arc weights can represent credits, backhaul revenue, or reduced costs after dual transformations. A **negative cycle** (a cycle with total negative weight) reachable from $s$ makes shortest distances undefined, since traversing the cycle repeatedly keeps decreasing the length. Dijkstra's algorithm requires non-negative weights. Bellman-Ford and Floyd-Warshall handle negative weights and can detect negative cycles.

### Core Algorithms

#### Breadth-First Search (BFS)

When every arc has the same weight (hop count), BFS computes shortest paths in $O(|V|+|E|)$ using a FIFO queue. It also yields connected components and checks reachability.

#### Dijkstra's Algorithm

**Requirement:** all weights $w_{uv}\ge 0$.

1. Set $d(s)=0$ and $d(v)=\infty$ for every other vertex. Put all vertices in a priority queue keyed by $d$.
2. Repeatedly extract the unsettled vertex $u$ with the smallest label. Its label is now final.
3. Relax every outgoing arc of $u$.
4. Stop when the queue is empty (or when the target is extracted, for a single-pair query).

*Correctness idea:* with non-negative weights, any path to an unsettled vertex must pass through an unsettled vertex whose label is at least that of the current minimum, so no later path can improve the settled label. With a binary heap the running time is $O((|V|+|E|)\log|V|)$. With a Fibonacci heap it improves to $O(|E|+|V|\log|V|)$, although binary heaps are often faster in practice. For integer weights bounded by $C$, bucket-based variants (Dial's algorithm) run in $O(|E|+|V|C)$.

*Practical variants:* **lazy deletion** (push duplicate heap entries and skip stale ones instead of using decrease-key), **early termination** at the target, and **distance cutoff** at a service radius $S$ (explore only vertices with $d\le S$), which directly yields covering sets.

#### Bellman-Ford Algorithm

Relax every arc, and repeat the full pass $|V|-1$ times. If a further pass still improves some label, a negative cycle is reachable. Complexity is $O(|V||E|)$. An early exit when a pass produces no change often makes it much faster in practice. The queue-based variant (SPFA) is commonly used but retains the same worst-case bound.

#### Floyd-Warshall Algorithm

Floyd-Warshall computes all-pairs distances by dynamic programming over intermediate vertices. Let $d^{(k)}_{ij}$ be the shortest $i\to j$ distance using only vertices $\{1,\dots,k\}$ as intermediates:

$$d^{(k)}_{ij}=\min\left(d^{(k-1)}_{ij},\ d^{(k-1)}_{ik}+d^{(k-1)}_{kj}\right)$$

with $d^{(0)}_{ij}=w_{ij}$ (and $d_{ii}=0$). Complexity is $O(|V|^3)$ time and $O(|V|^2)$ space. A negative value on the diagonal ($d_{ii}<0$) signals a negative cycle. It suits small or dense graphs, but for large sparse networks, repeated Dijkstra is usually preferable.

#### Johnson's Algorithm

For sparse graphs with some negative arcs: (1) add a virtual source connected to all nodes by zero-weight arcs, (2) run Bellman-Ford to obtain potentials $h(v)$, (3) reweight arcs as $w'_{uv}=w_{uv}+h(u)-h(v)\ge 0$, (4) run Dijkstra from every vertex, and (5) convert distances back using $d(u,v)=d'(u,v)-h(u)+h(v)$. This costs roughly $O(|V||E|\log|V|)$ with binary heaps.

#### Shortest Paths in a DAG

Process vertices in topological order and relax outgoing arcs once. Runtime is $O(|V|+|E|)$ and negative weights are allowed. This applies to multi-echelon supply chains with one-directional flow.

#### A* Search and Bidirectional Search

**A*** guides Dijkstra with a heuristic $h(n)$ estimating the remaining distance to the target, expanding the node with the smallest $f(n)=g(n)+h(n)$. If $h$ is **admissible** (never overestimates) and **consistent** ($h(u)\le w_{uv}+h(v)$), the result is optimal. Straight-line distance (divided by maximum speed when weights are travel times) is a standard heuristic for road networks. **Bidirectional search** runs forward from $s$ and backward from $t$ simultaneously, which can substantially reduce the explored region.

#### Speed-Up Techniques for Large Road Networks

Preprocessing-based methods, such as contraction hierarchies, hub labeling, and landmark-based (ALT) heuristics, trade preprocessing time and memory for very fast queries. They suit repeated queries on a fixed network, as in distance-matrix services. Their performance is implementation- and network-dependent.

#### Algorithm Comparison

| Algorithm | Weights allowed | Output | Time complexity |
| --- | --- | --- | --- |
| BFS | Unweighted | SSSP | $O(|V|+|E|)$ |
| Dijkstra (binary heap) | $\ge 0$ | SSSP | $O((|V|+|E|)\log|V|)$ |
| Bellman-Ford | Any, detects negative cycles | SSSP | $O(|V||E|)$ |
| DAG relaxation | Any (DAG only) | SSSP | $O(|V|+|E|)$ |
| Floyd-Warshall | Any, detects negative cycles | APSP | $O(|V|^3)$ |
| Johnson | Any, no negative cycles | APSP | $O(|V||E|\log|V|)$ |
| A* | $\ge 0$, with admissible heuristic | Single pair | Depends on heuristic quality |

```mermaid
flowchart TD
    S["Shortest path task"] --> Q1{"All arcs equal weight?"}
    Q1 -- "Yes" --> BFS["BFS"]
    Q1 -- "No" --> Q2{"Negative arc weights?"}
    Q2 -- "Yes" --> Q3{"Graph is a DAG?"}
    Q3 -- "Yes" --> DAG["Topological-order relaxation"]
    Q3 -- "No" --> Q4{"All pairs needed?"}
    Q4 -- "Yes" --> JOH["Johnson algorithm"]
    Q4 -- "No" --> BF["Bellman-Ford"]
    Q2 -- "No" --> Q5{"All pairs needed?"}
    Q5 -- "Yes" --> Q6{"Small or dense graph?"}
    Q6 -- "Yes" --> FW["Floyd-Warshall"]
    Q6 -- "No" --> DIJALL["Dijkstra from each source"]
    Q5 -- "No" --> Q7{"Single target and a good heuristic?"}
    Q7 -- "Yes" --> AST["A star or bidirectional search"]
    Q7 -- "No" --> DIJ["Dijkstra"]
```

### Worked Example: Network Distances for Facility Location

**Example**

A regional network has six locations A to F connected by undirected road segments with lengths (km): A-B 7, A-C 9, A-F 14, B-C 10, B-D 15, C-D 11, C-F 2, D-E 6, E-F 9.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" role="img" aria-label="Road network and shortest-path tree from A (svg_diagram)">
<title>Weighted Road Network and Shortest-Path Tree from A (svg_diagram)</title>
<rect width="760" height="420" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="17" font-weight="bold" fill="#111111">Weighted Road Network and Shortest-Path Tree from A (svg_diagram)</text>
<line x1="90" y1="210" x2="440" y2="330" stroke="#999999" stroke-width="2" />
<line x1="230" y1="80" x2="310" y2="230" stroke="#999999" stroke-width="2" />
<line x1="230" y1="80" x2="530" y2="110" stroke="#999999" stroke-width="2" />
<line x1="530" y1="110" x2="650" y2="260" stroke="#999999" stroke-width="2" />
<line x1="90" y1="210" x2="230" y2="80" stroke="#2e7d32" stroke-width="5" />
<line x1="90" y1="210" x2="310" y2="230" stroke="#2e7d32" stroke-width="5" />
<line x1="310" y1="230" x2="440" y2="330" stroke="#2e7d32" stroke-width="5" />
<line x1="310" y1="230" x2="530" y2="110" stroke="#2e7d32" stroke-width="5" />
<line x1="650" y1="260" x2="440" y2="330" stroke="#2e7d32" stroke-width="5" />
<g font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111" text-anchor="middle" stroke="#ffffff" stroke-width="4" paint-order="stroke">
<text x="148" y="136">7</text>
<text x="200" y="212">9</text>
<text x="262" y="284">14</text>
<text x="284" y="150">10</text>
<text x="380" y="88">15</text>
<text x="432" y="180">11</text>
<text x="392" y="272">2</text>
<text x="608" y="182">6</text>
<text x="545" y="316">9</text>
</g>
<g stroke="#ef6c00" stroke-width="2" fill="#fff4e0">
<circle cx="90" cy="210" r="30" />
<circle cx="230" cy="80" r="30" />
<circle cx="310" cy="230" r="30" />
<circle cx="530" cy="110" r="30" />
<circle cx="650" cy="260" r="30" />
<circle cx="440" cy="330" r="30" />
</g>
<g font-family="Arial, sans-serif" fill="#111111" text-anchor="middle">
<text x="90" y="212" font-size="16" font-weight="bold">A</text><text x="90" y="228" font-size="12">d=0</text>
<text x="230" y="82" font-size="16" font-weight="bold">B</text><text x="230" y="98" font-size="12">d=7</text>
<text x="310" y="232" font-size="16" font-weight="bold">C</text><text x="310" y="248" font-size="12">d=9</text>
<text x="530" y="112" font-size="16" font-weight="bold">D</text><text x="530" y="128" font-size="12">d=20</text>
<text x="650" y="262" font-size="16" font-weight="bold">E</text><text x="650" y="278" font-size="12">d=20</text>
<text x="440" y="332" font-size="16" font-weight="bold">F</text><text x="440" y="348" font-size="12">d=11</text>
</g>
<line x1="150" y1="392" x2="190" y2="392" stroke="#2e7d32" stroke-width="5" />
<text x="198" y="397" font-family="Arial, sans-serif" font-size="13" fill="#111111">Shortest-path tree edge (from A)</text>
<line x1="450" y1="392" x2="490" y2="392" stroke="#999999" stroke-width="2" />
<text x="498" y="397" font-family="Arial, sans-serif" font-size="13" fill="#111111">Non-tree edge</text>
</svg>

#### Step 1: Single-Source Dijkstra from A

| Step | Node settled (distance) | Label updates |
| --- | --- | --- |
| 1 | A (0) | B=7, C=9, F=14 |
| 2 | B (7) | C: 17 not better than 9; D=22 |
| 3 | C (9) | D improves 22 → 20; F improves 14 → 11 |
| 4 | F (11) | E=20 |
| 5 | D (20) | E: 26 not better than 20 |
| 6 | E (20) | No updates |

Shortest paths from A: B (7) via A-B, C (9) via A-C, F (11) via A-C-F, D (20) via A-C-D, and E (20) via A-C-F-E. Note that A-F directly (14) is longer than A-C-F (11), which shows why network distance differs from the direct-link length.

```python
import heapq

graph = {
    "A": {"B": 7, "C": 9, "F": 14},
    "B": {"A": 7, "C": 10, "D": 15},
    "C": {"A": 9, "B": 10, "D": 11, "F": 2},
    "D": {"B": 15, "C": 11, "E": 6},
    "E": {"D": 6, "F": 9},
    "F": {"A": 14, "C": 2, "E": 9},
}

def dijkstra(graph, source):
    dist = {v: float("inf") for v in graph}
    pred = {v: None for v in graph}
    dist[source] = 0
    heap = [(0, source)]
    while heap:
        d, u = heapq.heappop(heap)
        if d > dist[u]:          # stale heap entry (lazy deletion)
            continue
        for v, w in graph[u].items():
            nd = d + w
            if nd < dist[v]:     # relaxation
                dist[v] = nd
                pred[v] = u
                heapq.heappush(heap, (nd, v))
    return dist, pred

def path_to(pred, target):
    path = []
    while target is not None:
        path.append(target)
        target = pred[target]
    return path[::-1]

dist, pred = dijkstra(graph, "A")
print(dist)
print(path_to(pred, "E"))
```

**Output**

```text
{'A': 0, 'B': 7, 'C': 9, 'D': 20, 'E': 20, 'F': 11}
['A', 'C', 'F', 'E']
```

#### Step 2: All-Pairs Distance Matrix

Running Dijkstra from every node (or Floyd-Warshall) gives the symmetric matrix:

|  | A | B | C | D | E | F |
| --- | --- | --- | --- | --- | --- | --- |
| A | 0 | 7 | 9 | 20 | 20 | 11 |
| B | 7 | 0 | 10 | 15 | 21 | 12 |
| C | 9 | 10 | 0 | 11 | 11 | 2 |
| D | 20 | 15 | 11 | 0 | 6 | 13 |
| E | 20 | 21 | 11 | 6 | 0 | 9 |
| F | 11 | 12 | 2 | 13 | 9 | 0 |

```python
def floyd_warshall(nodes, graph):
    INF = float("inf")
    d = {i: {j: (0 if i == j else graph[i].get(j, INF)) for j in nodes} for i in nodes}
    for k in nodes:
        for i in nodes:
            for j in nodes:
                if d[i][k] + d[k][j] < d[i][j]:
                    d[i][j] = d[i][k] + d[k][j]
    return d

D = floyd_warshall(list(graph), graph)
for i in graph:
    print(i, [D[i][j] for j in graph])
```

**Output**

```text
A [0, 7, 9, 20, 20, 11]
B [7, 0, 10, 15, 21, 12]
C [9, 10, 0, 11, 11, 2]
D [20, 15, 11, 0, 6, 13]
E [20, 21, 11, 6, 0, 9]
F [11, 12, 2, 13, 9, 0]
```

#### Step 3: Network 1-Median and 1-Center

Let demand weights be $w=(A{:}60,\ B{:}10,\ C{:}5,\ D{:}5,\ E{:}5,\ F{:}15)$. The **1-median** minimizes the demand-weighted sum of distances $\sum_j w_j\,d(i,j)$. The **1-center** minimizes the **eccentricity** $\max_j d(i,j)$ (the worst-case distance).

| Candidate | Weighted distance sum | Eccentricity |
| --- | --- | --- |
| A | **480** | 20 |
| B | 830 | 21 |
| C | 780 | **11** |
| D | 1630 | 20 |
| E | 1630 | 21 |
| F | 900 | 13 |

```python
weights = {"A": 60, "B": 10, "C": 5, "D": 5, "E": 5, "F": 15}
Dm = {u: dijkstra(graph, u)[0] for u in graph}

median_cost = {i: sum(weights[j] * Dm[i][j] for j in graph) for i in graph}
eccentricity = {i: max(Dm[i].values()) for i in graph}

print(median_cost)
print(eccentricity)
print(min(median_cost, key=median_cost.get), min(eccentricity, key=eccentricity.get))
```

**Output**

```text
{'A': 480, 'B': 830, 'C': 780, 'D': 1630, 'E': 1630, 'F': 900}
{'A': 20, 'B': 21, 'C': 11, 'D': 20, 'E': 21, 'F': 13}
A C
```

The two objectives choose different sites: heavy demand at A pulls the median to A, while the minimax objective prefers the centrally located C, which keeps every customer within 11 km. This distinction mirrors the difference between volume-weighted (CoG-style) and worst-case service criteria.

#### Step 4: Multi-Source Dijkstra for Nearest-Facility Assignment

For a fixed set of open facilities, a multi-source Dijkstra (all open facilities initialized at distance 0) returns each node's nearest-facility distance and owner in a single pass. For open set {A, F}:

```python
def multi_source_dijkstra(graph, sources):
    dist = {v: float("inf") for v in graph}
    owner = {v: None for v in graph}
    heap = []
    for s in sources:
        dist[s] = 0
        owner[s] = s
        heapq.heappush(heap, (0, s))
    while heap:
        d, u = heapq.heappop(heap)
        if d > dist[u]:
            continue
        for v, w in graph[u].items():
            nd = d + w
            if nd < dist[v]:
                dist[v] = nd
                owner[v] = owner[u]
                heapq.heappush(heap, (nd, v))
    return dist, owner

dist2, owner = multi_source_dijkstra(graph, ["A", "F"])
cost = sum(weights[v] * dist2[v] for v in graph)
print(dist2)
print(owner)
print(cost)
```

**Output**

```text
{'A': 0, 'B': 7, 'C': 2, 'D': 13, 'E': 9, 'F': 0}
{'A': 'A', 'B': 'A', 'C': 'F', 'D': 'F', 'E': 'F', 'F': 'F'}
190
```

Enumerating all 15 two-node subsets shows {A, F} with cost 190 is the optimal 2-median for these weights. Every pair excluding A costs at least $60\times 7=420$ because the heavy node A would be served from at least 7 km away. This node-restricted search is justified by Hakimi's theorem (below).

### Graph-Theoretic Concepts in Facility Location

| Graph concept | Definition | Facility location role |
| --- | --- | --- |
| Shortest-path distance $d(i,j)$ | Minimum path length | Cost matrix entries $c_{ij}$ |
| Weighted distance sum | $\sum_j w_j d(i,j)$ | 1-median / p-median objective |
| Eccentricity $\varepsilon(i)=\max_j d(i,j)$ | Worst-case distance from $i$ | 1-center / p-center objective |
| Radius and diameter | $\min_i\varepsilon(i)$ and $\max_i\varepsilon(i)$ | Best achievable and worst possible worst-case service distance |
| Closeness centrality | $(n-1)/\sum_j d(i,j)$ | Ranking candidate sites by accessibility |
| Neighborhood $N_j=\{i:d(i,j)\le S\}$ | Sites within service radius $S$ | Covering models (set covering, maximal covering) |
| Network Voronoi cell | Nodes whose nearest open facility is a given site | Catchment areas and demand allocation |
| Connected components | Maximal mutually reachable subsets | Feasibility checks |
| Minimum spanning tree | Cheapest connected acyclic subgraph | Feeder or collection network design |
| Min-cost flow / transportation | Flow assignment on a bipartite graph | Shipment optimization after sites are fixed |

#### Hakimi's Vertex Optimality Theorem

On a network with non-negative edge lengths and non-negative node weights, the **absolute 1-median** (considering all points on edges as well as nodes) is attained at a vertex, and the same holds for the p-median problem (the problem of choosing $p$ facilities to minimize total demand-weighted distance). This justifies restricting a p-median search to a discrete set of nodes. The **absolute center** can lie in the interior of an edge. For example, on a single edge of length 10 joining two nodes, the best vertex has eccentricity 10, while the midpoint has eccentricity 5. For a point at distance $t$ from endpoint $u$ on an edge $(u,v)$ of length $\ell$, the distance to node $k$ is $\min\{d(u,k)+t,\ d(v,k)+\ell-t\}$.

#### Medians on Trees (Goldman's Condition)

On a tree, a vertex $m$ is a 1-median if, after removing $m$, every resulting component has total demand weight at most $W/2$, where $W=\sum_j w_j$. Example: a path 1-2-3-4-5 with unit edge lengths and weights $(2,1,3,1,3)$, $W=10$. Removing node 3 leaves components of weight 3 and 4, both $\le 5$, so node 3 is the median with cost $2(2)+1(1)+0+1(1)+3(2)=12$. Node 4 leaves a component of weight 6 and costs 14. This weighted-median structure parallels the rectilinear CoG result, where the median coordinate replaces the mean. Polynomial-time dynamic programs also solve p-median exactly on trees.

#### Service Areas (Isochrones) via Cutoff Dijkstra

Running Dijkstra from a candidate site and stopping when labels exceed $S$ yields the set of demand points covered within distance or time $S$. Repeating this for each candidate builds the coverage sets used by location set covering and maximal covering formulations (binary models selecting facilities so that each demand point is within a service distance of at least one open site).

### Computational and Practical Considerations

**Matrix sizing.** Only the candidate-to-demand block ($|I|\times|J|$) is needed, not the full $|V|\times|V|$ matrix. A full matrix for $10^5$ nodes stored as 4-byte floats needs about 40 GB. Run one Dijkstra per candidate (or per demand cluster on the reversed graph, for asymmetric inbound costs) and apply cutoffs.

**Direction matters.** For outbound deliveries from facility $i$, run Dijkstra on the forward graph from $i$. For inbound flows to a facility on a directed network, run it on the reversed graph (all arcs flipped).

**Choose the library according to scale.**

```python
import networkx as nx

G = nx.Graph()
G.add_weighted_edges_from([
    ("A", "B", 7), ("A", "C", 9), ("A", "F", 14), ("B", "C", 10), ("B", "D", 15),
    ("C", "D", 11), ("C", "F", 2), ("D", "E", 6), ("E", "F", 9),
])

lengths = dict(nx.all_pairs_dijkstra_path_length(G, weight="weight"))
print(lengths["A"]["E"])
print(nx.dijkstra_path(G, "A", "E", weight="weight"))
print({u: max(lengths[u].values()) for u in G})
```

**Output**

```text
20
['A', 'C', 'F', 'E']
{'A': 20, 'B': 21, 'C': 11, 'D': 20, 'E': 21, 'F': 13}
```

NetworkX is convenient for prototypes and modeling. Compiled routines (for example, sparse-matrix graph routines in SciPy), dedicated routing engines (OSRM, GraphHopper, Valhalla), or road-network extraction tools (OSMnx with OpenStreetMap data) are typically used for larger networks. Capabilities and API behavior vary by version and service.

**Hybrid workflow.** A common practice is to use planar CoG centroids to cluster demand or propose candidate sites, then snap candidates to the road network, compute a network distance matrix by Dijkstra, and pass that matrix to a mixed-integer location model.

**Aggregation error.** Collapsing many customers to representative nodes changes the distances. Check the error against the disaggregated data when feasible.

### Common Pitfalls

- **Using Dijkstra with negative weights:** labels may be finalized prematurely, giving incorrect distances. Use Bellman-Ford or Johnson instead.
- **Ignoring one-way streets and turn restrictions:** the resulting symmetric undirected model understates distances for some pairs.
- **Disconnected components:** infinite entries in the cost matrix must be handled explicitly (remove unreachable pairs or repair the network), because they can make solver models infeasible or numerically unstable.
- **Floyd-Warshall on large sparse graphs:** the cubic time and quadratic memory are usually prohibitive, so repeated Dijkstra is preferable.
- **Adjacency matrices for road networks:** storage becomes $O(|V|^2)$ even though only $O(|V|)$ arcs exist.
- **Mixing units:** combining kilometers, minutes, and currency in a single weight without a defined conversion yields meaningless route comparisons.
- **Using straight-line distance as a stand-in for network distance:** the circuity factor varies across regions, so rankings of candidate sites can change.
- **Snapping errors:** attaching points to the wrong road segment (for example, across a river or highway) distorts access distance.
- **Ties and floating-point comparisons:** equal-length alternative paths are common, so assignments should not depend on tie-breaking order. Compare floating-point labels with a tolerance when needed.
- **Static weights for time-dependent networks:** a single average travel time can misrepresent peak-hour service levels. Solver and routing-engine treatments of time-dependent networks vary.

**Key Points**

- Network distance, computed as a shortest path, replaces straight-line distance in realistic facility location models, and the resulting matrix supplies the $c_{ij}$ values.
- Dijkstra (non-negative weights) is the workhorse. Bellman-Ford handles negative weights, Floyd-Warshall suits small dense APSP, and A* or preprocessing methods accelerate point-to-point queries.
- The shortest path LP has a totally unimodular constraint matrix, so its solutions are integral.
- The 1-median uses the demand-weighted sum of distances, and the 1-center uses eccentricity. They can select different sites, as the worked example shows.
- Hakimi's theorem justifies restricting median searches to nodes, whereas centers may lie on edges.
- Multi-source Dijkstra computes nearest-facility assignment and cost in one pass, and cutoff Dijkstra produces covering sets.
- Computational scale (matrix size, graph density, directionality) should drive algorithm and library choices.

**Conclusion**

Graph theory turns a transport system into a computable structure, and shortest path algorithms turn that structure into the distance and cost data that location models require. Mastery of graph representations, the shortest-path variants, and the network analogues of the median and center provides the bridge between planar CoG intuition and network-based discrete optimization.

**Related Topics**

- Minimum spanning trees and Steiner tree problems for network design
- Maximum flow, minimum cost flow, and the transportation problem
- Network p-median and p-center solution methods
- Time-dependent and stochastic shortest paths
- Contraction hierarchies, hub labeling, and other speed-up techniques
- Vehicle routing and traveling salesman problems on road networks
- Map matching, geocoding, and snapping demand points to networks
- Network Voronoi diagrams and service area (isochrone) analysis
- Betweenness and closeness centrality for network resilience analysis