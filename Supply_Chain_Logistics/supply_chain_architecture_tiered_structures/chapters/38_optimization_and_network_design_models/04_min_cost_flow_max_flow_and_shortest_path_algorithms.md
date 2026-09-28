## Min Cost Flow, Max Flow, and Shortest Path Algorithms


### Overview

Min cost flow, max flow, and shortest path problems are foundational network flow algorithms from graph theory that underlie a substantial portion of supply chain optimization, from transportation routing to network capacity planning. Unlike general Mixed-Integer Linear Programming, these are specialized problem structures with dedicated, highly efficient polynomial-time algorithms, making them computationally tractable at scales where general MILP would be far slower, when the underlying problem genuinely fits their specific structure.

### Graph Representation of Supply Chain Networks

All three problem classes operate on the same underlying representation: a directed graph $G = (V, E)$ where $V$ is a set of nodes (facilities, ports, customers, junctions) and $E$ is a set of directed edges (transportation lanes, transfer routes) each carrying attributes such as capacity, cost per unit of flow, and distance/time.

$$G = (V, E), \quad c_{ij} = \text{capacity of edge } (i,j), \quad w_{ij} = \text{cost or distance of edge } (i,j)$$

**Key Points**

- The choice of which algorithm applies depends entirely on which question is being asked of this same underlying graph structure: shortest path asks "what is the cheapest/fastest single route," max flow asks "what is the maximum total throughput," and min cost flow asks "what is the cheapest way to move a specific total volume"
- Real supply chain networks map naturally onto this graph structure, but translating a physical network into a correct graph representation (correctly capturing capacity limits, whether costs are per-unit or fixed, whether edges are directional) is itself a modeling step that requires care, since an incorrect graph representation will produce a mathematically correct but practically meaningless answer

### Shortest Path Algorithms

**Problem Statement**

Find the minimum-cost (or minimum-distance, minimum-time) path from a source node to a destination node through the network.

**Dijkstra's Algorithm**

The standard algorithm for shortest path problems with non-negative edge weights. It works by maintaining a set of nodes with confirmed shortest distance from the source, iteratively selecting the unconfirmed node with the smallest tentative distance, confirming it, and updating (relaxing) the tentative distances of its neighbors.

$$d(v) = \min_{u \in \text{predecessors}(v)} \big[ d(u) + w(u,v) \big]$$

Time complexity using a binary heap implementation: $O((|E| + |V|) \log |V|)$.

**Bellman-Ford Algorithm**

Used when edge weights can be negative (Dijkstra's algorithm produces incorrect results with negative weights), at the cost of higher time complexity: $O(|V| \cdot |E|)$. Also capable of detecting negative-weight cycles, which would otherwise make the shortest path problem ill-defined (an infinitely improvable path).

**A* Algorithm**

An extension of Dijkstra's algorithm that uses a heuristic function to guide the search toward the destination more directly, commonly used in routing applications (such as GPS-based vehicle routing) where geographic distance provides a natural, admissible heuristic that speeds convergence without sacrificing optimality guarantees.

**Supply Chain Applications**

- Single-shipment routing: cheapest or fastest route for a specific shipment through a multi-hop transportation network
- Network design input: computing origin-destination shortest paths as a precomputation step feeding into larger facility location or flow optimization models
- Vehicle routing sub-problems: computing point-to-point travel time/distance matrices as input data for vehicle routing optimization

**Key Points**

- Negative edge weights rarely occur naturally in physical transportation cost/distance graphs, but can arise in derived formulations (e.g., representing a subsidy or rebate as a negative cost), and Bellman-Ford should be used whenever this possibility exists rather than assuming Dijkstra's algorithm is always safe to apply
- A* is preferred over plain Dijkstra specifically when a good heuristic (such as straight-line geographic distance, which never overestimates true road distance) is available, since the heuristic substantially reduces the search space explored without sacrificing correctness

### Maximum Flow Algorithms

**Problem Statement**

Given a network with capacitated edges, determine the maximum total flow that can be sent from a source node to a sink node without violating any edge's capacity limit.

$$\text{Maximize } |f| \text{ such that } \sum_{v} f(u,v) \leq c(u,v) \; \forall (u,v), \quad \text{flow conservation at every intermediate node}$$

**Ford-Fulkerson Method and the Max-Flow Min-Cut Theorem**

The Ford-Fulkerson method finds maximum flow by repeatedly finding "augmenting paths" (paths from source to sink with available residual capacity) and pushing additional flow along them until no augmenting path remains. The Max-Flow Min-Cut Theorem establishes that the maximum flow value equals the capacity of the minimum cut (the smallest total capacity of edges that, if removed, would disconnect source from sink), providing both a solution method and a powerful structural insight: the network's true throughput bottleneck is precisely identified by this minimum cut.

**Edmonds-Karp and Dinic's Algorithm**

Edmonds-Karp is a specific implementation of Ford-Fulkerson that uses breadth-first search to find augmenting paths, guaranteeing polynomial time complexity $O(|V| \cdot |E|^2)$. Dinic's algorithm improves on this further using a layered graph (level graph) approach, achieving $O(|V|^2 \cdot |E|)$ complexity, generally faster in practice for large networks.

**Supply Chain Applications**

- Network capacity/throughput analysis: determining the maximum sustainable throughput of an existing multi-echelon distribution network given current facility and transportation lane capacities
- Bottleneck identification: the minimum cut directly identifies which specific set of capacity constraints (which facilities or lanes) genuinely limits total network throughput, providing a precise, prioritized target for capacity investment rather than a general sense that "the network" is constrained
- Disruption impact analysis: computing max flow after removing a specific node or edge (simulating a disruption) quantifies the resulting throughput reduction, directly supporting the network resilience assessment methodology covered under network-level metrics

**Key Points**

- The min-cut interpretation is frequently the more actionable output of a max-flow analysis than the flow value itself, since it tells decision-makers precisely where to invest additional capacity to increase total network throughput, rather than only confirming what the current maximum achievable throughput is
- Max flow analysis assumes capacity is the only binding constraint; if cost also matters (not just whether flow is technically possible but at what cost), a min cost flow formulation, not max flow, is the appropriate tool

### Min Cost Flow Problems

**Problem Statement**

Combines the capacity structure of the max flow problem with a per-unit cost on each edge, seeking the cheapest way to route a specified total flow quantity from source(s) to sink(s), or more generally, the cheapest way to satisfy a set of supply and demand requirements across multiple nodes.

$$\text{Minimize} \sum_{(i,j) \in E} w_{ij} \cdot f_{ij} \quad \text{subject to capacity limits and flow conservation/supply-demand balance at every node}$$

**Network Simplex Algorithm**

A specialized, highly efficient variant of the general simplex method (used for linear programming) adapted specifically to the network flow structure. Because the constraint matrix of a min cost flow problem has special mathematical structure (each variable appears in exactly two flow-conservation constraints), network simplex exploits this structure to solve far faster than a general-purpose LP solver applied to the same problem without this specialization.

**Successive Shortest Path Algorithm**

An alternative solution method that iteratively finds the shortest path (by cost) from source to sink in the residual graph and pushes flow along it, repeating until the required total flow is achieved, conceptually connecting the min cost flow problem back to the shortest path algorithms covered above.

**Supply Chain Applications**

- Multi-source, multi-destination transportation planning: determining the cheapest way to satisfy multiple demand points from multiple supply/production points across a network with capacitated transportation lanes, a direct generalization of the classical transportation problem
- Distribution network flow optimization: given a fixed (already-decided) facility network, min cost flow determines the optimal ongoing routing of product through that network at lowest transportation cost
- Inventory repositioning: determining the lowest-cost way to redistribute inventory across a distribution network to balance supply and demand imbalances across locations

**Key Points**

- Min cost flow is the natural continuous-variable "sub-problem" that sits inside many larger facility location MILP models, once facility open/close decisions (the integer part) are fixed, determining optimal flow through the resulting fixed network is a pure min cost flow problem, explaining why these specialized algorithms remain relevant even in an era of powerful general MILP solvers
- The classical Transportation Problem and Assignment Problem (well-known operations research problems) are special cases of the min cost flow problem structure, and recognizing this connection allows the same specialized, efficient algorithms to be applied rather than treating them as unrelated problem types requiring separate methods

### Network Flow Algorithm Relationships (svg_diagram)

```mermaid
flowchart TD
    A["Shortest Path
    (Dijkstra, Bellman-Ford, A*)
    Single route, minimize cost/distance"] --> D["Min Cost Flow
    (Network Simplex,
    Successive Shortest Path)
    Multiple units, minimize total cost,
    respects capacity"]
    B["Max Flow
    (Ford-Fulkerson, Edmonds-Karp,
    Dinic's Algorithm)
    Maximize throughput,
    respects capacity"] --> D
    D --> E["Facility Location MILP
    (Integer facility decisions +
    continuous flow sub-problem)"]
    C["Max-Flow Min-Cut Theorem"] -.->|"Identifies network
    bottleneck"| B
```

### Choosing the Right Algorithm

| Question Being Asked | Appropriate Algorithm |
| --- | --- |
| "What is the cheapest single route from A to B?" | Shortest Path (Dijkstra/Bellman-Ford) |
| "What is the maximum total volume this network can carry?" | Max Flow (Ford-Fulkerson/Dinic's) |
| "Where exactly is the network's capacity bottleneck?" | Max Flow + Min-Cut interpretation |
| "What is the cheapest way to route a known total volume, given both cost and capacity limits?" | Min Cost Flow (Network Simplex) |
| "Should we open/close facilities, and how should flow move through the result?" | MILP (facility location), with min cost flow as an embedded sub-problem |

**Key Points**

- Using the correctly specialized algorithm for a problem that genuinely fits one of these structures is typically far faster than formulating the same problem as a general MILP and passing it to a general-purpose solver, since these specialized algorithms exploit mathematical structure that a general solver does not assume
- Real supply chain problems frequently combine these structures (e.g., a network design MILP with an embedded min cost flow sub-problem for a fixed facility configuration), and recognizing which parts of a larger problem match these efficient specialized structures can substantially improve overall solution performance in large-scale implementations

### Common Pitfalls

- Applying Dijkstra's algorithm to a graph that contains negative edge weights without recognizing that this produces incorrect results, rather than using Bellman-Ford
- Using a max flow formulation when cost genuinely matters, producing a technically feasible but not cost-optimal routing recommendation
- Formulating a min cost flow or shortest path problem as a general MILP and solving it with a general-purpose solver when a specialized, far more efficient algorithm exists for that exact problem structure
- Overlooking the min-cut interpretation of a max flow result, missing the most actionable insight (precisely where the network bottleneck is) that the analysis provides

**Related Topics**

- Mixed-Integer Linear Programming for network optimization
- Supply chain network design and facility location models
- Vehicle routing problem formulations and algorithms
- Network-level metrics: resilience, complexity, and concentration
- The classical Transportation Problem and Assignment Problem
- Graph theory fundamentals: centrality, connectivity, and shortest-path analysis