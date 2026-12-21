## Road Network Distance and Shortest Paths


Facility location models need a distance (or travel time or cost) between every pair of demand points and candidate sites. Straight-line measures such as Euclidean, Manhattan, and $L_p$ distances are convenient approximations, but real freight moves over a **road network**, so the operationally relevant distance is the length (or time, or monetary cost) of the best feasible path through that network. This reference covers graph representations of road networks, shortest-path algorithms and their complexity, speedup techniques for large networks, practical distance-matrix generation, and the use of network distances in center-of-gravity and Weber-type location models.

### Why Network Distance Matters

The Weber objective with a general distance function is:

$$C(\mathbf{x}) = \sum_{i=1}^{n} w_i \, f\big(d(\mathbf{x}, \mathbf{a}_i)\big)$$

When $d$ is the shortest-path distance on a road graph, three properties change relative to planar models:

- The candidate set is discrete. Facilities sit at nodes (or at points on edges), so the continuous Weiszfeld iteration no longer applies directly and the problem becomes a network location problem.
- Distances are not symmetric in general. One-way streets, turn restrictions, and directional speed limits make $d(u,v) \ne d(v,u)$.
- The triangle inequality holds for shortest-path distances on the graph, but it need not hold for distances taken from heterogeneous sources (for example, mixing road distances with straight-line fallbacks).

**Key Points**

- Network distance is a property of the road graph and the chosen edge weight (length, time, or generalized cost), not of the coordinates alone.
- The best weight for transport cost is often travel time or monetary cost, not metres, because the fastest path is rarely the shortest.
- Straight-line distance is a lower bound on network distance when both are measured on the same surface, which makes it useful for pruning in A* and branch-and-bound.

### Graph Model of a Road Network

A road network is modeled as a weighted directed graph $G = (V, E, w)$:

- $V$: nodes, typically intersections, dead ends, and shape or snapping points.
- $E \subseteq V \times V$: directed edges, one per travel direction of each road segment. A two-way street becomes two opposing edges.
- $w: E \to \mathbb{R}_{\ge 0}$: non-negative edge weight such as length in metres, travel time in seconds, or a monetary cost.

#### Edge Weight Models

| Weight | Formula | Typical use |
| --- | --- | --- |
| Distance | $w_e = \ell_e$ | Per-kilometre pricing, fuel proxies |
| Travel time | $w_e = \ell_e / v_e$ | Delivery windows, driver-hour costs |
| Generalized cost | $w_e = c_d \ell_e + c_t \frac{\ell_e}{v_e} + \tau_e$ | Combines distance cost $c_d$, time cost $c_t$, and tolls $\tau_e$ |
| Penalized cost | $w_e = (\ell_e / v_e)\cdot \pi_e$ | Penalty factor $\pi_e > 1$ for unsuitable roads (for example, narrow roads for heavy trucks) |

#### Node-Based vs. Edge-Based Representation

Turn restrictions and turn costs cannot be encoded in a plain node-based graph. The standard fix is the **edge-expanded graph** (line graph): each directed edge of the original graph becomes a node, and each permitted turn becomes an edge whose weight is the turn penalty plus the traversal cost. This increases graph size (roughly by the average node degree) but gives exact handling of prohibited turns, U-turn bans, and signal delays.

#### Data Sources

- **OpenStreetMap (OSM)**: open road data with tags such as `highway`, `oneway`, `maxspeed`, `access`, and `restriction` relations. Coverage and tag completeness vary by region.
- **Commercial map data**: typically richer in historical speed profiles, truck attributes, and verified turn restrictions.
- **Government road inventories**: authoritative for classification and official road lengths, but often lack turn-level detail and routable topology.

OSM-derived default speeds are usually assigned by road class (for example, motorway, primary, secondary, residential). [Inference] These defaults can differ materially from observed speeds in congested urban areas, so freight models usually calibrate them against local GPS or survey data.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 260" width="100%" role="img">
<title>Road Network Graph with Shortest Path (svg_diagram)</title>
<text x="360" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Road Network Graph with Shortest Path (svg_diagram)</text>
<circle cx="70" cy="130" r="22" fill="none" stroke="currentColor" stroke-width="2" />
<text x="70" y="135" text-anchor="middle" font-size="14" fill="currentColor">S</text>
<circle cx="250" cy="60" r="22" fill="none" stroke="currentColor" stroke-width="2" />
<text x="250" y="65" text-anchor="middle" font-size="14" fill="currentColor">A</text>
<circle cx="250" cy="205" r="22" fill="none" stroke="currentColor" stroke-width="2" />
<text x="250" y="210" text-anchor="middle" font-size="14" fill="currentColor">B</text>
<circle cx="470" cy="60" r="22" fill="none" stroke="currentColor" stroke-width="2" />
<text x="470" y="65" text-anchor="middle" font-size="14" fill="currentColor">C</text>
<circle cx="470" cy="205" r="22" fill="none" stroke="currentColor" stroke-width="2" />
<text x="470" y="210" text-anchor="middle" font-size="14" fill="currentColor">D</text>
<circle cx="650" cy="130" r="22" fill="none" stroke="currentColor" stroke-width="2" />
<text x="650" y="135" text-anchor="middle" font-size="14" fill="currentColor">T</text>
<line x1="90" y1="120" x2="230" y2="72" stroke="currentColor" stroke-width="4" marker-end="url(#arrowhead)" />
<text x="140" y="88" font-size="12" fill="currentColor">4</text>
<line x1="90" y1="140" x2="230" y2="195" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowhead)" />
<text x="140" y="188" font-size="12" fill="currentColor">2</text>
<line x1="272" y1="60" x2="448" y2="60" stroke="currentColor" stroke-width="4" marker-end="url(#arrowhead)" />
<text x="360" y="50" font-size="12" fill="currentColor">3</text>
<line x1="272" y1="205" x2="448" y2="205" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowhead)" />
<text x="360" y="225" font-size="12" fill="currentColor">6</text>
<line x1="250" y1="82" x2="250" y2="183" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowhead)" stroke-dasharray="5,4" />
<text x="262" y="138" font-size="12" fill="currentColor">1</text>
<line x1="492" y1="70" x2="630" y2="120" stroke="currentColor" stroke-width="4" marker-end="url(#arrowhead)" />
<text x="565" y="86" font-size="12" fill="currentColor">2</text>
<line x1="492" y1="195" x2="630" y2="140" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowhead)" />
<text x="565" y="182" font-size="12" fill="currentColor">3</text>
<text x="360" y="250" text-anchor="middle" font-size="12" fill="currentColor">Bold path S→A→C→T (cost 9) is the shortest; the dashed edge A→B is one-way</text>
</svg>

### Shortest-Path Problem Formulations

| Problem | Question | Typical algorithm |
| --- | --- | --- |
| Point-to-point (single pair) | Best path from $s$ to $t$ | Bidirectional Dijkstra, A*, contraction hierarchies |
| Single-source (SSSP) | Best paths from $s$ to all nodes | Dijkstra, Bellman-Ford, BFS for unit weights |
| Single-destination | Best paths from all nodes to $t$ | Dijkstra on the reversed graph |
| All-pairs (APSP) | Best paths between all node pairs | Floyd-Warshall, repeated Dijkstra, Johnson |
| Many-to-many (matrix) | Distances between source set $S$ and target set $T$ | Bucket-based contraction hierarchy queries, repeated SSSP |
| $k$-shortest paths | The $k$ best loopless paths | Yen's algorithm, Eppstein's algorithm |

The core optimality property is **Bellman's principle**: every sub-path of a shortest path is itself a shortest path. This gives the relaxation condition:

$$\delta(v) \le \delta(u) + w(u,v) \quad \text{for every edge } (u,v) \in E$$

where $\delta(v)$ denotes the true shortest-path distance from the source to $v$. Algorithms maintain tentative labels $d(v) \ge \delta(v)$ and tighten them by **relaxation**: if $d(u) + w(u,v) < d(v)$, set $d(v) \leftarrow d(u) + w(u,v)$ and record $u$ as the predecessor of $v$.

### Classical Shortest-Path Algorithms

#### Dijkstra's Algorithm

Dijkstra's algorithm solves SSSP for **non-negative** weights by repeatedly settling the unsettled node with the smallest tentative label. Once a node is settled, its label is final.

Complexity depends on the priority queue:

| Priority queue | Time complexity |
| --- | --- |
| Array (linear scan) | $O(V^2)$ |
| Binary heap | $O((V + E)\log V)$ |
| Fibonacci heap | $O(E + V\log V)$ |

Road graphs are sparse (average degree is typically 2 to 3), so a binary heap with lazy deletion is the common practical choice.

```python
import heapq

def dijkstra(graph, source, target=None):
    """graph: dict[node] -> list[(neighbor, weight)], weights >= 0."""
    dist = {source: 0.0}
    pred = {}
    pq = [(0.0, source)]
    settled = set()
    while pq:
        d, u = heapq.heappop(pq)
        if u in settled:
            continue            # stale queue entry (lazy deletion)
        settled.add(u)
        if u == target:
            break               # early exit for point-to-point queries
        for v, w in graph.get(u, ()):
            nd = d + w
            if nd < dist.get(v, float("inf")):
                dist[v] = nd
                pred[v] = u
                heapq.heappush(pq, (nd, v))
    return dist, pred

def reconstruct(pred, source, target):
    path, node = [target], target
    while node != source:
        node = pred[node]       # KeyError if target unreachable
        path.append(node)
    return path[::-1]
```

**Example**

Using the graph in the diagram above (edges S→A: 4, S→B: 2, A→B: 1, A→C: 3, B→D: 6, C→T: 2, D→T: 3), Dijkstra from S settles nodes in the order S (0), B (2), A (4), C (7), T (9), D (8 via B). The shortest S-to-T path is S→A→C→T with cost 9, while S→B→D→T costs 11.

**Output**

The `dijkstra` function returns the label dictionary (`dist`) and predecessor map (`pred`). For this graph, `dist["T"]` is `9.0` and `reconstruct(pred, "S", "T")` returns `['S', 'A', 'C', 'T']`.

Dijkstra fails with negative edge weights because settled labels may later be improvable. Road networks have non-negative weights, though some generalized cost models with discounts or rebates can introduce negative terms and should be reformulated.

#### Bellman-Ford

Bellman-Ford relaxes every edge up to $V-1$ times and handles negative weights in $O(VE)$ time. A further pass that still improves a label certifies a reachable **negative cycle**. It is rarely used on large road graphs because of its cost, but it is the reference solution for networks with signed weights.

#### Floyd-Warshall

Floyd-Warshall computes all-pairs distances by dynamic programming over intermediate nodes:

$$D^{(k)}_{ij} = \min\left(D^{(k-1)}_{ij},\; D^{(k-1)}_{ik} + D^{(k-1)}_{kj}\right)$$

It runs in $O(V^3)$ time and $O(V^2)$ memory, which is practical only for graphs up to a few thousand nodes. For sparse graphs, running Dijkstra from each source, at $O(V(E + V\log V))$ total, is usually faster. **Johnson's algorithm** reweights edges with Bellman-Ford potentials so that Dijkstra can be used on graphs with negative edges but no negative cycles.

#### Breadth-First Search

When every edge has equal weight (hop count), BFS solves SSSP in $O(V + E)$.

### Heuristic and Speedup Techniques

Country-scale road graphs have tens of millions of nodes, so plain Dijkstra (which explores a disc-shaped region around the source) is too slow for interactive or high-volume routing. Speedup techniques trade preprocessing time and memory for much faster queries.

#### A* Search

A* orders the queue by $f(v) = g(v) + h(v)$, where $g(v)$ is the cost from the source and $h(v)$ is a heuristic estimate of the remaining cost to the target. It returns optimal paths if $h$ is **admissible** ($h(v) \le \delta(v,t)$) and, for the settle-once variant, **consistent** ($h(u) \le w(u,v) + h(v)$).

- For distance weights, the geodesic or Euclidean distance to the target is admissible.
- For time weights, divide that distance by the maximum speed on the network, $h(v) = d_{\text{geo}}(v,t)/v_{\max}$. This is admissible but weak when $v_{\max}$ is much higher than typical speeds.
- **ALT** (A*, Landmarks, Triangle inequality) precomputes distances to a small set of landmark nodes $L$ and uses $h(v) = \max_{\ell \in L} \lvert \delta(\ell,t) - \delta(\ell,v) \rvert$, which is a tighter, graph-aware lower bound.

#### Bidirectional Search

Bidirectional Dijkstra runs a forward search from $s$ and a backward search (on the reversed graph) from $t$ simultaneously. It terminates when the two search frontiers meet according to a correct stopping criterion (not simply when they first touch). It typically explores a much smaller area than unidirectional search.

#### Contraction Hierarchies (CH)

CH is the dominant technique for static road networks:

1. **Preprocessing**: order nodes by "importance" and contract them one by one. Removing node $v$ adds a **shortcut** edge $(u, x)$ of weight $w(u,v) + w(v,x)$ for each pair of neighbors whose only shortest path passes through $v$ (verified with a local "witness search").
2. **Query**: run a bidirectional Dijkstra that only relaxes edges leading to higher-ranked nodes. The two searches meet at the highest-ranked node of the shortest path.
3. **Path unpacking**: expand shortcuts recursively into original edges.

Queries on continental graphs commonly take well under a millisecond to a few milliseconds in published studies. [Unverified] Exact query times depend heavily on graph, hardware, and implementation. Because the hierarchy is built for fixed edge weights, changing weights (live traffic, a new restriction) requires re-preprocessing or a customizable variant.

#### Multi-Level Dijkstra and Customizable Route Planning (CRP)

CRP partitions the graph into cells and builds an overlay of precomputed boundary-to-boundary distances. A separate **customization** step recomputes the overlay quickly when edge weights change, which suits traffic-aware or profile-specific (truck, van) routing.

#### Hub Labeling

Each node stores a label of hub nodes with distances, so a query is a merge-join of two sorted label lists. It gives the fastest queries (microseconds) at the cost of large memory.

| Technique | Preprocessing | Query speed | Handles dynamic weights | Notes |
| --- | --- | --- | --- | --- |
| Dijkstra | None | Slowest | Yes | Baseline, exact |
| Bidirectional Dijkstra | None | About 2x faster than Dijkstra (typical) | Yes | Needs reverse graph |
| A* / ALT | Light (landmarks) | Moderate | Partial | Heuristic quality governs speed |
| Contraction hierarchies | Minutes to hours on large graphs | Very fast | Poor (rebuild needed) | Standard for static routing |
| CRP / MLD | Moderate | Fast | Good (fast customization) | Suited to traffic updates |
| Hub labels | Heavy, large memory | Fastest | Poor | Best for many repeated queries |

```mermaid
flowchart TD
    A["Need network distance between points"] --> B{"Single pair or many pairs?"}
    B -- "Single pair" --> C{"Static weights and repeated queries?"}
    C -- "Yes" --> D["Contraction hierarchies or hub labels"]
    C -- "No" --> E["Bidirectional Dijkstra or A* with ALT"]
    B -- "Many pairs (matrix)" --> F{"Graph size"}
    F -- "Small (under a few thousand nodes)" --> G["Floyd-Warshall or repeated Dijkstra"]
    F -- "Large" --> H["CH many-to-many or routing engine matrix API"]
    D --> I["Return distance, time, and optionally geometry"]
    E --> I
    G --> I
    H --> I
```

### Snapping Locations to the Network

Demand points and candidate sites are usually geographic coordinates, not graph nodes. Computing network distance requires **map matching (snapping)**:

1. Find the nearest road edge to the point, typically with a spatial index (R-tree or grid) built on edge geometries.
2. Project the point onto that edge to get the snapped location and the along-edge fraction.
3. Add the access distance (point to snapped location) separately, since it is off-network.
4. Connect the snapped location to both edge endpoints (or to one, if the edge is one-way) with partial-edge weights.

**Key Points**

- Snapping to the nearest node instead of the nearest edge can introduce errors comparable to the block length.
- Points that snap to a disconnected component (an island, a private road, a pedestrian-only segment) produce unreachable or absurdly long distances. Restrict snapping to the largest strongly connected component of the routable graph.
- Snap tolerance should be reported. Points beyond a threshold distance from any road are often data errors.
- Perform spatial operations in a projected CRS in metres, or use geodesic distances, so that nearest-edge searches are not distorted by degree units.

### Distance Matrix Generation

Location models such as the p-median and covering problems consume an $n \times m$ matrix $D$ of origin-destination costs. Practical approaches:

| Approach | Cost model | Typical scale | Considerations |
| --- | --- | --- | --- |
| Self-hosted routing engine (OSRM, Valhalla, GraphHopper, OpenRouteService) | OSM-derived | Thousands to millions of pairs | Full control; requires data extract, profile tuning, and hardware |
| Commercial matrix APIs | Provider-specific | Hundreds to thousands of pairs per request | Per-element pricing, rate limits, and usage terms; may restrict storing results |
| In-memory graph library (NetworkX, igraph, OSMnx) | Custom | Up to roughly 10^5 nodes | Convenient for analysis; slower than engines on large graphs |
| Straight-line with circuity factor | $\gamma \cdot d_{\text{geo}}$ | Unlimited | Fast screening; lacks network structure |

[Inference] A common workflow is staged: use geodesic distances with a circuity factor for coarse screening of candidate sites, then compute exact network distances only for the shortlisted sites.

The matrix inherits properties of the underlying graph:

- It is generally **asymmetric**; algorithms for symmetric inputs may need care.
- Diagonal entries are zero only when origin and destination snap to the same location.
- Unreachable pairs should be flagged explicitly (for example, `NaN` or a large sentinel), not silently filled.
- Entries should be stored with the weight type and routing profile (car, truck) used.

#### Python Example with OSMnx and NetworkX

**Example**

```python
import osmnx as ox
import networkx as nx
import numpy as np

# Build a drivable network from a place name (requires internet access)
G = ox.graph_from_place("Batac City, Ilocos Norte, Philippines", network_type="drive")

# Add speed and travel-time attributes to edges (seconds)
G = ox.add_edge_speeds(G)
G = ox.add_edge_travel_times(G)

# Demand points as (lat, lon, weight) -- coordinates illustrative
demand = [
    (18.0556, 120.5639, 40.0),
    (18.0610, 120.5700, 25.0),
    (18.0480, 120.5560, 35.0),
]
lats = [d[0] for d in demand]
lons = [d[1] for d in demand]
w = np.array([d[2] for d in demand])

# Snap each point to its nearest graph node (x = lon, y = lat)
nodes = ox.distance.nearest_nodes(G, X=lons, Y=lats)

# Candidate facility locations: every demand-point node plus any others of interest
candidates = list(set(nodes))

def weighted_cost(candidate, weight="length"):
    lengths = nx.single_source_dijkstra_path_length(G, candidate, weight=weight)
    return sum(wi * lengths.get(n, np.inf) for wi, n in zip(w, nodes))

costs = {c: weighted_cost(c) for c in candidates}
best = min(costs, key=costs.get)
print("Best node:", best, "weighted distance (m):", round(costs[best], 1))
```

**Output**

The script prints the graph node ID minimizing the demand-weighted network distance (in metres, because the `weight="length"` attribute is in metres) among the candidate set. If a demand node is unreachable from a candidate, its distance is `inf` and that candidate's cost becomes infinite, so it is never selected. Note that the distance is measured from the candidate to each demand node, so on a directed graph with one-way streets, the opposite direction (demand node to candidate) can differ; use `G.reverse()` if inbound travel is the relevant direction. Function names and signatures in OSMnx may vary by version.

### Network Location Models Using Shortest Paths

Once distances are available, standard network location problems apply. With demand weights $w_i$ and shortest-path distances $d(j,i)$ from candidate $j$ to demand node $i$:

**p-median** (minimize total weighted distance, choosing $p$ sites):

$$\min \sum_{i}\sum_{j} w_i\, d_{ij}\, x_{ij} \quad \text{s.t.} \quad \sum_j x_{ij} = 1\;\forall i,\quad x_{ij}\le y_j,\quad \sum_j y_j = p,\quad x_{ij},y_j\in\{0,1\}$$

**Center problem** (minimize the maximum distance):

$$\min \; z \quad \text{s.t.} \quad z \ge \sum_j d_{ij}\, x_{ij}\;\forall i$$

with the same assignment constraints.

**Set covering** with coverage radius $R$: node $i$ is covered by $j$ if $d_{ij} \le R$, and the model minimizes the number of open sites such that every demand node has at least one open covering site.

#### Hakimi Node Property

For the single-facility **median problem** on a network, at least one optimal solution lies at a **node**, not in the interior of an edge (Hakimi, 1964). For the **center problem** on a network, interior points of edges can be optimal (absolute center), so the candidate set must include edge points. The node property is the theoretical justification for restricting p-median candidate sites to graph nodes.

#### Relation to Center-of-Gravity Results

The planar center-of-gravity point is a good **seed** for network models: snap the planar centroid or Weiszfeld solution to the nearest road, then evaluate nearby nodes with true network distances. The network-optimal site often differs from the planar optimum, especially near rivers, mountains, bridges, or limited-access highways where road geometry departs sharply from straight-line geometry.

### Circuity and Approximating Network Distance

The **circuity factor** (detour index) of a pair is:

$$\gamma_{ij} = \frac{d^{\text{net}}_{ij}}{d^{\text{geo}}_{ij}} \;\ge\; 1$$

Average circuity depends on terrain, network density, and distance. [Inference] Road networks often show circuity of roughly 1.2 to 1.5 on average, with higher values over short distances and in areas constrained by water or mountains. The range should be calibrated per region from sample routes.

Common approximation models:

- **Constant factor**: $d^{\text{net}} \approx \gamma\, d^{\text{geo}}$.
- **Distance-dependent factor**: $\gamma$ decreases with $d^{\text{geo}}$ and is fitted by regression on a sample of true routes.
- **$L_p$ fit**: choose $p$ (and possibly an orientation angle) to minimize the squared error between $L_p$ distances in a projected CRS and sampled network distances.

Approximation error is easy to estimate: sample a few hundred origin-destination pairs, compute exact network distances, and report the mean absolute percentage error and its spread of any fitted model.

### Time-Dependent and Stochastic Extensions

Real travel times vary with time of day, weather, and incidents.

- **Time-dependent shortest paths**: edge weights are functions $w_e(t)$ of departure time. Dijkstra remains correct if edge functions satisfy the **FIFO property** (leaving later never means arriving earlier). Without FIFO, the problem becomes harder.
- **Profile-based costs**: precompute separate weight sets (peak, off-peak, night) and run separate hierarchies or matrices.
- **Stochastic travel times**: model $w_e$ as random variables and optimize expected cost or a risk-adjusted measure (for example, a quantile). The resulting problems are more computationally demanding, and practical systems often fall back to expected values or scenario sampling.

### Vehicle and Regulation Constraints

Freight routing differs from passenger routing, and the graph must reflect that:

- **Vehicle attributes**: height, weight, axle load, and length restrictions on bridges and roads.
- **Access rules**: truck bans, time-window restrictions, low-emission zones, and weighbridge or toll requirements.
- **Road class preferences**: penalizing roads unsuitable for heavy vehicles using penalized weights.
- **Ferries and intermodal links**: modeled as edges with fixed time and cost, possibly with schedules. This is particularly relevant in archipelagic settings, where islands connect only through ferry or roll-on/roll-off links.

**Key Points**

- A graph built with a car profile can give infeasible or unrealistically short routes for trucks.
- Verify vehicle restrictions in local data, because tagging completeness varies widely by region.
- Missing links (for example, an unmapped bridge) produce detours or unreachable pairs. Sampling and checking routes against known corridors is a standard validation step.

### Validation and Common Pitfalls

- **Unreachable pairs**: disconnected components, wrong snapping, or one-way errors. Report and diagnose them instead of substituting zeros.
- **Asymmetry ignored**: using $d_{ij}$ where $d_{ji}$ is needed (inbound versus outbound deliveries).
- **Units confusion**: graph weights in seconds or metres mixed with cost coefficients meant for kilometres or hours.
- **Snapping bias**: nearest-node snapping, or snapping to the wrong road class (for example, to a motorway with no access).
- **Stale data**: construction, new roads, and changed one-way rules. Record the data extract date.
- **Heuristic inadmissibility**: an A* heuristic that overestimates (for example, using straight-line distance as a time estimate without dividing by speed) can return suboptimal paths.
- **Negative weights**: Dijkstra silently returns wrong results. Validate that all weights are non-negative.
- **CRS mismatch**: computing snapping distances on raw degrees or in Web Mercator, which distorts nearest-edge tests. Use a suitable projected CRS or geodesic distances.
- **Over-trusting free speed defaults**: OSM default speeds are class-based estimates, not measurements.
- **Cache invalidation**: reusing a stored distance matrix after the graph, profile, or weight definition changed.

**Conclusion**

Road network distance replaces the straight-line assumption with the cost of the best feasible path on a graph. Selecting the correct edge weight (distance, time, or generalized cost), the correct graph model (including turn restrictions and vehicle profile), and the right algorithm for the query pattern (Dijkstra and A* for ad hoc queries, contraction hierarchies or hub labels for repeated queries, routing-engine matrix APIs for large matrices) determines both the accuracy and the tractability of facility location models. Planar center-of-gravity solutions remain useful as seeds and screening tools, while final site evaluation should use validated network distances.

**Related Topics**

- Contraction hierarchies: node ordering heuristics and witness search
- Customizable Route Planning and traffic-aware weight updates
- Map matching of GPS traces to road networks
- Circuity factor regression and $L_p$ distance calibration
- p-median, p-center, and covering model formulations on networks
- Time-dependent and stochastic shortest paths
- Truck routing profiles and restriction handling
- Isochrones and service-area analysis
- Multimodal and intermodal network modeling (ferries, rail, ports)
- Vehicle routing problem integration with facility location (location-routing)