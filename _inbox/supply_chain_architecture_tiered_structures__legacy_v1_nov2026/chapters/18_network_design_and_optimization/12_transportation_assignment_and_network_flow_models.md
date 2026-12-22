## Transportation, Assignment and Network Flow Models


### Introduction and Scope

A tiered supply chain moves goods through successive echelons: Tier-3 raw material sources, Tier-2 component suppliers, Tier-1 assembly plants, distribution centers, and customers. At each echelon the same questions recur. How much should each node ship to each downstream node, which supplier should serve which plant or lane, and where does the network run out of capacity? For a fixed set of nodes and lanes, these are the **flow allocation** questions, and a family of closely related linear models answers them efficiently.

- The **transportation problem** ships a homogeneous product from supply points to demand points at minimum total shipping cost.
- The **transshipment problem** adds intermediate nodes (plants, ports, DCs) that can receive and forward goods.
- The **assignment problem** matches items one-to-one (carriers to lanes, suppliers to contracts, jobs to machines) at minimum total cost.
- **Shortest path** and **maximum flow / minimum cut** find the cheapest route and the throughput bottleneck of a network.
- **Minimum cost network flow** is the general model that contains all of the above as special cases.

These models are the operational core of network design. A facility location model (a MILP that chooses which sites to open, with $y_j\in\{0,1\}$ indicating that site $j$ is open) contains a transportation subproblem. Once the open sites are fixed, the remaining question is exactly a minimum cost flow. Stochastic and robust network design models solve this subproblem once per scenario.

**Key Points**

- All of these models are special cases of the minimum cost flow problem, whose constraint matrix is totally unimodular. With integer supplies, demands, and capacities, the LP relaxation has integer optimal solutions, so no integer programming is needed.
- Specialized algorithms (network simplex, Hungarian method, augmenting paths) are much faster than general-purpose simplex on the same data.
- Pure network flow cannot represent fixed charges, bill-of-materials ratios, economies of scale, or shared capacity across products. Those features require extensions (MILP, multi-commodity flow, side constraints).

### The Network Flow Framework

#### Graph, Supplies, and Flow Conservation

A network is a directed graph $G=(N,A)$ with nodes $N$ (facilities, suppliers, ports, customers) and arcs $A$ (transport lanes, production links, inventory carry-over). Each arc $(i,j)\in A$ has a unit cost $c_{ij}$, a lower bound $\ell_{ij}$, and an upper bound (capacity) $u_{ij}$. Each node $i$ has a net supply $b_i$: positive for sources, negative for sinks, zero for pure transshipment nodes.

#### Minimum Cost Flow Formulation

$$\min\;\sum_{(i,j)\in A} c_{ij}\,x_{ij}$$

subject to

$$\sum_{j:(i,j)\in A}x_{ij}-\sum_{j:(j,i)\in A}x_{ji}=b_i\;\;\forall i\in N,\qquad \ell_{ij}\le x_{ij}\le u_{ij}\;\;\forall (i,j)\in A.$$

The first constraint is **flow conservation**: outflow minus inflow equals net supply. A feasible flow requires $\sum_i b_i=0$ (total supply equals total demand). If the data are unbalanced, a dummy node is added to absorb the difference.

*Convention note:* some libraries (for example NetworkX) define a node attribute `demand`, which is $-b_i$. Supply nodes then carry negative values.

#### Integrality and Total Unimodularity

The node-arc incidence matrix of a directed graph is **totally unimodular**: every square submatrix has determinant $0$, $+1$, or $-1$. Consequently, if $b_i$, $\ell_{ij}$, and $u_{ij}$ are all integers, every extreme point of the feasible region is integral. The practical result is that solving the LP gives integer shipments without branching. This property is lost when side constraints are added (for example shared capacity across products, or yield factors).

#### Special Cases

```mermaid
flowchart TD
    MCF["Minimum cost network flow"] --> TS["Transshipment problem"]
    MCF --> SP["Shortest path: one unit from s to t"]
    MCF --> MF["Maximum flow: circulation with t to s return arc"]
    TS --> TP["Transportation problem: bipartite, no intermediate nodes"]
    TP --> AP["Assignment problem: all supplies and demands equal 1"]
    MCF -.->|"generalized by"| EXT["Multi-commodity, fixed-charge, time-expanded, generalized networks"]
```

### Transportation Problem

#### Formulation

Let there be $m$ supply points with supplies $s_i$ and $n$ demand points with demands $d_j$. The unit shipping cost from $i$ to $j$ is $c_{ij}$ and the shipment is $x_{ij}\ge 0$:

$$\min\;\sum_{i=1}^{m}\sum_{j=1}^{n}c_{ij}x_{ij}\quad\text{s.t.}\quad\sum_{j}x_{ij}=s_i\;\;\forall i,\qquad \sum_{i}x_{ij}=d_j\;\;\forall j,\qquad x_{ij}\ge 0.$$

The problem is **balanced** when $\sum_i s_i=\sum_j d_j$. The $m+n$ equality constraints have rank $m+n-1$ (one is redundant), so a basic solution has exactly $m+n-1$ basic variables.

#### Unbalanced Problems

| Situation | Remedy |
| --- | --- |
| Total supply exceeds total demand | Add a dummy demand node absorbing the surplus. Arc costs equal 0, or equal a holding or disposal cost if unsold goods incur one |
| Total demand exceeds total supply | Add a dummy supply node covering the shortfall. Arc costs equal the shortage (lost-sales or backorder) penalty, which also determines which customers are shorted |
| Lanes that are not allowed | Delete the arc, or assign a prohibitively large cost |
| Minimum or maximum lane volumes | Use bounds $\ell_{ij}\le x_{ij}\le u_{ij}$, which turns the model into a capacitated network flow |

#### Initial Feasible Solutions

| Method | Rule | Quality |
| --- | --- | --- |
| Northwest corner | Fill from the top-left cell, ignoring costs | Fast, usually poor |
| Least cost | Fill the cheapest remaining cell first | Better than northwest corner |
| Vogel's approximation | Compute a penalty per row and column (difference between the two smallest costs), then fill the cheapest cell in the line with the largest penalty | Typically close to optimal, but not guaranteed optimal |

#### Optimality Test (MODI / u-v Method)

For every basic cell, assign multipliers satisfying $u_i+v_j=c_{ij}$ (set one multiplier to 0). For every nonbasic cell compute the **reduced cost**:

$$\bar c_{ij}=c_{ij}-u_i-v_j.$$

If every $\bar c_{ij}\ge 0$ the solution is optimal. Otherwise the cell with the most negative $\bar c_{ij}$ enters the basis. A closed loop of alternating $+$ and $-$ adjustments (the stepping-stone path) through basic cells determines how much flow can shift before a basic variable reaches zero. This is the network simplex method specialized to bipartite graphs.

**Degeneracy.** When fewer than $m+n-1$ cells carry positive flow, the solution is degenerate. A zero-flow cell is kept in the basis (an $\varepsilon$ allocation) so that the multipliers remain computable. Degeneracy is common when supplies and demands are round numbers and can cause stalling in pivoting, though not incorrect results.

**Example**

Three plants supply four markets. Supplies are $(30,40,30)$, demands are $(20,25,30,25)$, and unit costs are:

|  | D1 | D2 | D3 | D4 | Supply |
| --- | --- | --- | --- | --- | --- |
| P1 | 8 | 6 | 10 | 9 | 30 |
| P2 | 9 | 12 | 13 | 7 | 40 |
| P3 | 14 | 9 | 16 | 5 | 30 |
| Demand | 20 | 25 | 30 | 25 | 100 |

*Northwest corner* gives $x_{11}=20,\;x_{12}=10,\;x_{22}=15,\;x_{23}=25,\;x_{33}=5,\;x_{34}=25$ with total cost $160+60+180+325+80+125=930$.

*Vogel's approximation* proceeds as follows:

| Step | Largest penalty | Cell filled | Amount |
| --- | --- | --- | --- |
| 1 | Row P3 (4) | P3→D4 (cost 5) | 25 |
| 2 | Row P3 (5) | P3→D2 (cost 9) | 5 |
| 3 | Column D2 (6) | P1→D2 (cost 6) | 20 |
| 4 | Row P2 (4) | P2→D1 (cost 9) | 20 |
| 5 | Remaining | P1→D3, P2→D3 | 10, 20 |

Total cost is $125+45+120+180+100+260=830$.

*MODI check.* Set $u_1=0$. From the basic cells: $v_2=6$ (P1→D2), $v_3=10$ (P1→D3), $u_3=3$ (P3→D2), $v_4=2$ (P3→D4), $u_2=3$ (P2→D3), $v_1=6$ (P2→D1). The reduced costs of the nonbasic cells are:

| Cell | P1D1 | P1D4 | P2D2 | P2D4 | P3D1 | P3D3 |
| --- | --- | --- | --- | --- | --- | --- |
| $\bar c_{ij}$ | 2 | 7 | 3 | 2 | 5 | 3 |

All are strictly positive, so the Vogel solution is optimal and unique, with total cost 830. The dual objective $\sum_i s_iu_i+\sum_j d_jv_j=0+120+90+120+150+300+50=830$ matches the primal cost.

**Interpretation of multipliers.** In a balanced problem the multipliers are defined only up to an additive constant ($u_i\to u_i+\kappa$, $v_j\to v_j-\kappa$). Adding one unit of supply at $i$ together with one unit of demand at $j$ changes the optimal cost by $u_i+v_j$ while the basis remains optimal. For P1 and D1 this is $0+6=6$, which is cheaper than the direct lane cost of 8, because the extra unit is absorbed by rerouting through existing flows (P1→D3 up 1, P2→D3 down 1, P2→D1 up 1: $10-13+9=6$).

### Transshipment Problem

#### Formulation

A transshipment problem is a minimum cost flow in which some nodes are pure **transshipment nodes** with $b_i=0$: whatever enters must leave. It models multi-echelon distribution directly: suppliers ship to plants, plants to DCs, DCs to customers, with one conservation constraint per node.

Any transshipment problem can be converted into an equivalent transportation problem by giving each transshipment node a buffer $B\ge\sum_i s_i$, treating it as both a supply node and a demand node, with the buffer unused as flow passing through. The network form is usually preferable, since it is smaller.

#### Collapse to a Transportation Problem

When no intermediate arc or node capacity binds, each supplier-customer pair simply uses its cheapest path, and the multi-echelon problem collapses to a transportation problem on the **shortest-path cost matrix**.

**Example**

A four-echelon network has Tier-2 suppliers S1 (supply 50) and S2 (supply 40), Tier-1 plants P1 and P2, DCs D1 and D2, and customers C1, C2, C3 (demands 30, 35, 25). Arc costs are:

| Lane | S1→P1 | S1→P2 | S2→P1 | S2→P2 | P1→D1 | P1→D2 | P2→D1 | P2→D2 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Unit cost | 2 | 4 | 5 | 3 | 3 | 6 | 7 | 2 |

| Lane | D1→C1 | D1→C2 | D1→C3 | D2→C1 | D2→C2 | D2→C3 |
| --- | --- | --- | --- | --- | --- | --- |
| Unit cost | 2 | 3 | 6 | 6 | 5 | 2 |

The cheapest end-to-end cost from each supplier to each customer is:

|  | C1 | C2 | C3 |
| --- | --- | --- | --- |
| S1 | 7 (via P1, D1) | 8 (via P1, D1) | 8 (via P2, D2) |
| S2 | 10 (via P1, D1) | 10 (via P2, D2) | 7 (via P2, D2) |

Solving this $2\times 3$ transportation problem gives S1→C1 30, S1→C2 20, S2→C2 15, S2→C3 25, with total cost $210+160+150+175=695$. The multipliers $u=(0,2)$, $v=(7,8,5)$ give reduced costs of 3 for S1→C3 and 1 for S2→C1, so the solution is unique.

**Binding capacity.** This plan sends 50 units through the lane P1→D1. If that lane is limited to 40 units, 10 units must reroute. The cheapest reroute costs 3 extra per unit (S1→C2 via P2 and D2 costs 11 instead of 8, or equivalently swapping which supplier serves C2 and C3). The new optimum is 725, and for lane capacities $k$ between 40 and 50 the optimal cost is $845-3k$. The **shadow price** of the lane capacity is therefore 3 per unit, which quantifies the value of a lane expansion in that range.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 350" width="760" height="350" role="img">
<title>Layered Tiered Network with Optimal Flows (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Layered Tiered Network with Optimal Flows (svg_diagram)</text>
<text x="100" y="50" text-anchor="middle" font-size="12" fill="currentColor">Tier-2 suppliers</text>
<text x="270" y="50" text-anchor="middle" font-size="12" fill="currentColor">Tier-1 plants</text>
<text x="440" y="50" text-anchor="middle" font-size="12" fill="currentColor">Distribution centers</text>
<text x="620" y="50" text-anchor="middle" font-size="12" fill="currentColor">Customers</text>
<line x1="128" y1="100" x2="240" y2="100" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<line x1="128" y1="260" x2="240" y2="260" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<line x1="298" y1="100" x2="410" y2="100" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<line x1="298" y1="260" x2="410" y2="260" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<line x1="468" y1="100" x2="590" y2="80" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<line x1="468" y1="100" x2="590" y2="176" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<line x1="468" y1="260" x2="590" y2="184" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<line x1="468" y1="260" x2="590" y2="286" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="184" y="90" text-anchor="middle" font-size="12" fill="currentColor">50</text>
<text x="184" y="250" text-anchor="middle" font-size="12" fill="currentColor">40</text>
<text x="354" y="90" text-anchor="middle" font-size="12" fill="currentColor">50</text>
<text x="354" y="250" text-anchor="middle" font-size="12" fill="currentColor">40</text>
<text x="528" y="82" text-anchor="middle" font-size="12" fill="currentColor">30</text>
<text x="518" y="146" text-anchor="middle" font-size="12" fill="currentColor">20</text>
<text x="518" y="226" text-anchor="middle" font-size="12" fill="currentColor">15</text>
<text x="528" y="284" text-anchor="middle" font-size="12" fill="currentColor">25</text>
<rect x="72" y="84" width="56" height="32" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="100" y="105" text-anchor="middle" font-size="13" fill="currentColor">S1</text>
<rect x="72" y="244" width="56" height="32" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="100" y="265" text-anchor="middle" font-size="13" fill="currentColor">S2</text>
<rect x="242" y="84" width="56" height="32" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="270" y="105" text-anchor="middle" font-size="13" fill="currentColor">P1</text>
<rect x="242" y="244" width="56" height="32" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="270" y="265" text-anchor="middle" font-size="13" fill="currentColor">P2</text>
<rect x="412" y="84" width="56" height="32" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="440" y="105" text-anchor="middle" font-size="13" fill="currentColor">D1</text>
<rect x="412" y="244" width="56" height="32" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="440" y="265" text-anchor="middle" font-size="13" fill="currentColor">D2</text>
<rect x="592" y="64" width="56" height="32" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="620" y="85" text-anchor="middle" font-size="13" fill="currentColor">C1</text>
<rect x="592" y="164" width="56" height="32" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="620" y="185" text-anchor="middle" font-size="13" fill="currentColor">C2</text>
<rect x="592" y="274" width="56" height="32" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="620" y="295" text-anchor="middle" font-size="13" fill="currentColor">C3</text>
<text x="380" y="335" text-anchor="middle" font-size="12" fill="currentColor">Arc labels show optimal flow units; total cost = 695</text>
</svg>

### Assignment Problem

#### Formulation

Given $n$ agents (carriers, suppliers) and $n$ tasks (lanes, parts, contracts) with cost $c_{ij}$ of giving task $j$ to agent $i$, find a one-to-one matching of minimum total cost:

$$\min\;\sum_{i=1}^{n}\sum_{j=1}^{n}c_{ij}x_{ij}\quad\text{s.t.}\quad\sum_{j}x_{ij}=1\;\;\forall i,\qquad\sum_{i}x_{ij}=1\;\;\forall j,\qquad x_{ij}\in\{0,1\}.$$

It is a transportation problem with every supply and demand equal to 1. The binary restriction can be relaxed to $x_{ij}\ge 0$ without losing integrality, because the extreme points of the feasible region are exactly the permutation matrices (the Birkhoff–von Neumann theorem).

#### Hungarian Method

The Hungarian (Kuhn–Munkres) algorithm solves the problem in $O(n^3)$ time using the fact that subtracting a constant from any row or column of the cost matrix does not change the optimal assignment.

1. **Row reduction.** Subtract each row's minimum from that row.
2. **Column reduction.** Subtract each column's minimum from that column.
3. **Cover zeros.** Cover all zeros with the minimum number of lines. If the number of lines equals $n$, an assignment using only zero-cost cells exists: stop.
4. **Adjust.** Otherwise find the smallest uncovered entry, subtract it from all uncovered entries, add it to entries covered twice, and return to step 3.

**Example**

Assign four carriers (A to D) to four lanes at these monthly costs (in thousands):

|  | Lane 1 | Lane 2 | Lane 3 | Lane 4 |
| --- | --- | --- | --- | --- |
| A | 9 | 2 | 7 | 8 |
| B | 6 | 4 | 3 | 7 |
| C | 5 | 8 | 1 | 8 |
| D | 7 | 6 | 9 | 4 |

Row minima are $2,3,1,4$, and after row reduction the column minima are $3,0,0,0$. The fully reduced matrix is:

|  | Lane 1 | Lane 2 | Lane 3 | Lane 4 |
| --- | --- | --- | --- | --- |
| A | 4 | **0** | 5 | 6 |
| B | **0** | 1 | 0 | 4 |
| C | 1 | 7 | **0** | 7 |
| D | 0 | 2 | 5 | **0** |

Four independent zeros exist (A→2, B→1, C→3, D→4), so the algorithm stops. The total cost is $2+6+1+4=13$, which equals the total reduction $(2+3+1+4)+3=13$. The assignment is unique here, since carrier A and carrier C each have only one zero.

#### Variants

| Variant | Treatment |
| --- | --- |
| Unbalanced (more agents than tasks) | Add dummy tasks with zero cost, so unmatched agents are idle |
| Maximization (profit, quality score) | Replace $c_{ij}$ with $\max_{kl}c_{kl}-c_{ij}$ and minimize |
| Forbidden pairings | Assign a very large cost or remove the arc |
| One agent handles several tasks (capacity > 1) | Replicate the agent into copies, or use a transportation model with supplies $>1$ |
| **Generalized assignment problem (GAP)** | Each agent has a resource capacity and tasks consume different amounts. This is NP-hard and loses total unimodularity, so it needs MILP or specialized heuristics |
| **Quadratic assignment problem** | Cost depends on pairs of assignments (for example facility layout with flows between facilities). This is NP-hard and not a network flow model |

Supply chain applications include matching carriers to lanes, assigning Tier-2 suppliers to plants when each plant buys from exactly one supplier, dock door or slot assignment, and technician or vehicle scheduling. Bipartite *matching* (is there an assignment that uses only qualified pairs?) is a maximum flow problem.

### Shortest Path

#### Formulation

The shortest path from $s$ to $t$ is the minimum cost flow that sends one unit from $s$ to $t$ ($b_s=1$, $b_t=-1$, all other $b_i=0$, uncapacitated). The path cost can represent landed cost, transit time, or emissions. Algorithms:

| Algorithm | Handles | Complexity (standard analysis) |
| --- | --- | --- |
| Dijkstra | Nonnegative arc costs, single source | $O(m+n\log n)$ with Fibonacci heap; $O(m\log n)$ with binary heap |
| Bellman–Ford | Negative arc costs, detects negative cycles | $O(nm)$ |
| Floyd–Warshall | All pairs, negative arcs without negative cycles | $O(n^3)$ |
| Topological-order relaxation | Acyclic graphs | $O(n+m)$ |

#### Critical Path and Cumulative Lead Time

In an acyclic network of tiers, the **longest path** from raw material source to customer, with arc weights equal to lead times, gives the cumulative lead time of the supply chain (the critical path). Because the graph is acyclic, a longest path is computed in linear time by processing nodes in topological order. Tiers on the critical path are the ones whose lead-time reduction shortens the total.

### Maximum Flow and Minimum Cut

#### Formulation

Given a source $s$, a sink $t$, and arc capacities $u_{ij}$, the maximum flow problem finds the largest feasible flow from $s$ to $t$:

$$\max\;v\quad\text{s.t.}\quad\sum_{j}x_{sj}-\sum_{j}x_{js}=v,\;\;\text{conservation at all other nodes},\;\;0\le x_{ij}\le u_{ij}.$$

An **$s$–$t$ cut** is a partition $(S,\bar S)$ with $s\in S$ and $t\in\bar S$, and its capacity is the total capacity of arcs leaving $S$:

$$u(S,\bar S)=\sum_{i\in S,\;j\in\bar S}u_{ij}.$$

The **max-flow min-cut theorem** states that the value of a maximum flow equals the capacity of a minimum cut. A flow is maximum exactly when its residual graph has no path from $s$ to $t$, and the set of nodes reachable from $s$ in that residual graph defines a minimum cut.

#### Algorithms

| Algorithm | Idea | Complexity (standard analysis) |
| --- | --- | --- |
| Ford–Fulkerson | Repeatedly augment along any residual path | Pseudo-polynomial with integer capacities |
| Edmonds–Karp | Augment along shortest (fewest arcs) path | $O(nm^2)$ |
| Dinic | Blocking flows in level graphs | $O(n^2m)$ |
| Push–relabel | Local pushes guided by node heights | $O(n^2\sqrt m)$ with highest-label selection |

**Example**

A supply source feeds two distribution nodes that serve a customer region $t$. Capacities are $s\to A=10$, $s\to B=7$, $A\to B=3$ (a transfer lane), $A\to t=6$, $B\to t=9$. The total upstream capacity is 17, but the cut that separates $\{s,A,B\}$ from $t$ has capacity $6+9=15$. Every other cut has capacity at least 16, so the maximum flow is 15 and the unique minimum cut is the last-mile tier. Adding capacity upstream of the cut does not raise throughput, whereas expanding $A\to t$ or $B\to t$ does.

#### Supply Chain Uses

- **Bottleneck identification:** arcs in a minimum cut are the binding capacities of the network. Their expansion is the only way to raise throughput.
- **Feasibility check:** a supply-demand plan is feasible if and only if the maximum flow from a super-source (connected to suppliers with arc capacity equal to supply) to a super-sink (connected from customers with arc capacity equal to demand) saturates all demand arcs.
- **Vulnerability analysis:** the smallest set of arcs or nodes whose loss disconnects supply from demand is a minimum cut. In an uncapacitated network, it measures structural redundancy.
- **Qualification matching:** deciding whether every plant can be assigned a qualified supplier is a bipartite matching, solvable by max flow.

### Solution Algorithms for Minimum Cost Flow

| Algorithm | Idea | Notes |
| --- | --- | --- |
| Network simplex | Simplex method specialized to spanning-tree bases | Widely used in practice, with exact integer arithmetic |
| Successive shortest path | Augment along shortest paths in the residual network using reduced costs | Simple, pseudo-polynomial |
| Cycle canceling | Start with any feasible flow, cancel negative-cost residual cycles | Conceptually clear, can be slow |
| Capacity scaling / cost scaling | Work with coarse flow or cost units, refine progressively | Polynomial; strongly polynomial variants exist (for example Orlin) |

Actual run times vary with implementation, data structure, and instance structure.

### Duality, Reduced Costs, and Sensitivity

Let $\pi_i$ be the dual variable (node potential) of the conservation constraint at node $i$. The **reduced cost** of an arc is

$$c^{\pi}_{ij}=c_{ij}-\pi_i+\pi_j.$$

A flow is optimal if and only if there exist potentials $\pi$ such that:

- $c^{\pi}_{ij}>0\Rightarrow x_{ij}=\ell_{ij}$ (the arc is at its lower bound, usually unused),
- $c^{\pi}_{ij}<0\Rightarrow x_{ij}=u_{ij}$ (the arc is saturated),
- $c^{\pi}_{ij}=0\Rightarrow \ell_{ij}\le x_{ij}\le u_{ij}$.

The transportation $u$-$v$ multipliers correspond to $\pi_i=u_i$ for supply nodes and $\pi_j=-v_j$ for demand nodes. Practical interpretation:

| Quantity | Interpretation |
| --- | --- |
| Reduced cost of an unused arc | By how much its unit cost must fall before it enters the optimal flow (for example the price a new lane must reach to be used) |
| Dual value of a saturated arc capacity | Marginal savings per extra unit of capacity (shadow price), valid within the range where the optimal basis does not change |
| Potential differences $\pi_i-\pi_j$ | Marginal cost of moving one unit of net supply from $j$ to $i$ |

These sensitivity values are local. Large changes in capacities, costs, or demand can change the optimal basis, so the slopes cease to hold. Re-solving is the safe way to evaluate large changes.

### Modeling Tiered Supply Chain Structures

#### Layered Networks

A tiered chain maps naturally onto a layered network: one layer per tier, arcs only between consecutive layers (and optionally within a layer for transfers). Flow conservation at each plant and DC enforces that what is shipped out equals what is received (adjusted for inventory or yield if modeled). The cost of a customer's order is the sum of arc costs along the flow decomposition paths from the supplier to the customer.

#### Modeling Techniques

| Requirement | Technique |
| --- | --- |
| Node (plant or DC) throughput capacity | **Node splitting:** replace node $i$ with $i^{in}$ and $i^{out}$ joined by an arc of capacity $K_i$ and cost equal to the unit processing cost |
| Guaranteed feasibility | Add a dummy "unmet demand" source connected to each customer with a penalty cost, so the model returns shortages instead of becoming infeasible |
| Contractual minimum volumes | Set arc lower bounds $\ell_{ij}>0$ |
| Tariffs, duties, and per-unit handling | Add to the arc's unit cost |
| Convex cost (volume discounts that never reverse, increasing congestion costs) | Replace the arc by parallel arcs with increasing unit costs and segment capacities. The LP fills cheaper segments first automatically |
| Disruption of a node or lane | Set the arc capacity to 0 (or reduced) and re-solve. Unmet-demand flow measures the impact |
| Multiple periods and inventory | Use a **time-expanded network** (below) |

#### Time-Expanded Networks

To model time, replicate each location $i$ for each period $t$, creating nodes $(i,t)$. Transport arcs go from $(i,t)$ to $(j,t+\tau_{ij})$, where $\tau_{ij}$ is the lane lead time. **Holdover arcs** from $(i,t)$ to $(i,t+1)$ represent inventory, with unit cost equal to the holding cost and capacity equal to storage capacity. Production, lead times, and seasonal demand then become a single static minimum cost flow on a larger graph.

#### Limits of Pure Network Flow in Tiered Chains

| Feature | Why it breaks the network model | Common fix |
| --- | --- | --- |
| **Bill of materials** | An assembly consumes several components in fixed ratios. Flow conservation cannot express that two inputs combine into one output | LP with explicit ratio constraints, or a generalized flow model with side constraints |
| Yield loss or shrinkage | Arc flow is multiplied by a gain factor $\mu_{ij}\ne 1$ (generalized network flow) | Generalized network flow algorithms, or LP. Integrality is no longer guaranteed |
| Fixed charges (opening a facility, activating a lane) | Cost is not linear in flow | Fixed-charge network flow MILP: $x_{ij}\le u_{ij}y_{ij}$ with cost $f_{ij}y_{ij}$ |
| Economies of scale (concave cost) | Parallel-arc trick works only for convex costs | Binary variables for each cost segment |
| Several products sharing lane capacity | Joint capacity constraint $\sum_k x^k_{ij}\le u_{ij}$ breaks total unimodularity | Multi-commodity flow (below) |

#### Multi-Commodity Flow and Fixed-Charge Network Design

With product families $k\in K$, the multi-commodity minimum cost flow is

$$\min\sum_{k}\sum_{(i,j)}c^k_{ij}x^k_{ij}\;\;\text{s.t.}\;\;\text{conservation for each commodity }k,\;\;\sum_k x^k_{ij}\le u_{ij}.$$

The continuous version is an LP but its solutions are generally fractional, and the integer version is NP-hard. Adding binary design variables on arcs or nodes gives the **fixed-charge network design problem**, the general form of the facility location models used for strategic network design.

### Implementation in Python

The script below solves the four examples from this reference: the transportation LP (SciPy HiGHS), the assignment problem (SciPy), the tiered minimum cost flow with a capacity what-if and shortest paths (NetworkX), and a maximum flow with minimum cut (NetworkX). Behavior can vary with library versions (the `method="highs"` option requires a reasonably recent SciPy).

```python
import numpy as np
import networkx as nx
from scipy.optimize import linprog, linear_sum_assignment

# ---------------------------------------------------------------
# 1) Transportation problem as an LP
# ---------------------------------------------------------------
cost = np.array([[8, 6, 10, 9],
                 [9, 12, 13, 7],
                 [14, 9, 16, 5]], dtype=float)
supply = [30, 40, 30]
demand = [20, 25, 30, 25]
m, n = cost.shape

A_eq, b_eq = [], []
for i in range(m):                       # each plant ships exactly its supply
    row = np.zeros((m, n))
    row[i, :] = 1
    A_eq.append(row.ravel())
    b_eq.append(supply[i])
for j in range(n):                       # each market receives exactly its demand
    col = np.zeros((m, n))
    col[:, j] = 1
    A_eq.append(col.ravel())
    b_eq.append(demand[j])

res = linprog(cost.ravel(), A_eq=np.array(A_eq), b_eq=b_eq,
              bounds=(0, None), method="highs")
plan = res.x.reshape(m, n).round().astype(int)
print(f"[1] Transportation: optimal cost = {res.fun:.0f}")
print(plan)

# ---------------------------------------------------------------
# 2) Assignment problem (Hungarian-type algorithm)
# ---------------------------------------------------------------
carriers = ["A", "B", "C", "D"]
lane_cost = np.array([[9, 2, 7, 8],
                      [6, 4, 3, 7],
                      [5, 8, 1, 8],
                      [7, 6, 9, 4]])
rows, cols = linear_sum_assignment(lane_cost)
print(f"\n[2] Assignment: total cost = {lane_cost[rows, cols].sum()}")
for r, c in zip(rows, cols):
    print(f"    carrier {carriers[r]} -> lane {c + 1} (cost {lane_cost[r, c]})")

# ---------------------------------------------------------------
# 3) Tiered minimum cost flow (transshipment) and shortest paths
# ---------------------------------------------------------------
arcs = [  # (from, to, unit cost, capacity)
    ("S1", "P1", 2, 60), ("S1", "P2", 4, 60), ("S2", "P1", 5, 60), ("S2", "P2", 3, 60),
    ("P1", "D1", 3, 60), ("P1", "D2", 6, 60), ("P2", "D1", 7, 60), ("P2", "D2", 2, 60),
    ("D1", "C1", 2, 40), ("D1", "C2", 3, 40), ("D1", "C3", 6, 40),
    ("D2", "C1", 6, 40), ("D2", "C2", 5, 40), ("D2", "C3", 2, 40),
]
# NetworkX 'demand': negative = supply, positive = demand
balance = {"S1": -50, "S2": -40, "C1": 30, "C2": 35, "C3": 25,
           "P1": 0, "P2": 0, "D1": 0, "D2": 0}


def build(cap_override=None):
    cap_override = cap_override or {}
    g = nx.DiGraph()
    for node, dem in balance.items():
        g.add_node(node, demand=dem)
    for u, v, c, k in arcs:
        g.add_edge(u, v, weight=c, capacity=cap_override.get((u, v), k))
    return g


g0 = build()
cost0, flow0 = nx.network_simplex(g0)
print(f"\n[3] Min-cost flow: total cost = {cost0}")
for u, v, _, _ in arcs:
    if flow0[u][v] > 0:
        print(f"    {u}->{v}: {flow0[u][v]}")

cost1, flow1 = nx.network_simplex(build({("P1", "D1"): 40}))
print(f"    with P1->D1 capped at 40: total cost = {cost1}, "
      f"flow on P1->D1 = {flow1['P1']['D1']}")

for s, t in [("S2", "C3"), ("S1", "C2")]:
    path = nx.shortest_path(g0, s, t, weight="weight")
    length = nx.shortest_path_length(g0, s, t, weight="weight")
    print(f"    cheapest {s}->{t}: {' -> '.join(path)} (unit cost {length})")

# ---------------------------------------------------------------
# 4) Maximum flow and minimum cut
# ---------------------------------------------------------------
h = nx.DiGraph()
for u, v, k in [("s", "A", 10), ("s", "B", 7), ("A", "B", 3),
                ("A", "t", 6), ("B", "t", 9)]:
    h.add_edge(u, v, capacity=k)
value, _ = nx.maximum_flow(h, "s", "t")
cut_value, (src_side, sink_side) = nx.minimum_cut(h, "s", "t")
print(f"\n[4] Max flow = {value}; min cut = {cut_value}")
print(f"    source side {sorted(src_side)} | sink side {sorted(sink_side)}")
```

**Output**

```text
[1] Transportation: optimal cost = 830
[[ 0 20 10  0]
 [20  0 20  0]
 [ 0  5  0 25]]

[2] Assignment: total cost = 13
    carrier A -> lane 2 (cost 2)
    carrier B -> lane 1 (cost 6)
    carrier C -> lane 3 (cost 1)
    carrier D -> lane 4 (cost 4)

[3] Min-cost flow: total cost = 695
    S1->P1: 50
    S2->P2: 40
    P1->D1: 50
    P2->D2: 40
    D1->C1: 30
    D1->C2: 20
    D2->C2: 15
    D2->C3: 25
    with P1->D1 capped at 40: total cost = 725, flow on P1->D1 = 40
    cheapest S2->C3: S2 -> P2 -> D2 -> C3 (unit cost 7)
    cheapest S1->C2: S1 -> P1 -> D1 -> C2 (unit cost 8)

[4] Max flow = 15; min cut = 15
    source side ['A', 'B', 's'] | sink side ['t']
```

Notes for adapting the script:

- The flows in sections 1 and 3 are unique because every reduced cost is strictly positive. In the capped variant alternative optimal flows exist (the same total cost of 725 can be reached by different routings), so only the cost and the load on the capped arc are reported.
- With integer data, the network simplex solution is integral. Mixing fractional data can introduce floating-point issues, so scaling to integers is advisable in NetworkX.
- The transportation LP has one redundant equality constraint. HiGHS handles this without modification.
- For large instances, a dedicated network solver or a commercial LP/network solver is preferable to a generic modeling layer. Production models typically build the arc list from a database rather than literals.

### Practical Workflow

1. **Define the network and echelons.** List nodes and candidate lanes per tier, and decide which nodes are sources, sinks, and transshipment points.
2. **Collect arc data.** Unit cost (transport, handling, duty), capacity, minimum volume, and lead time per lane. Use landed cost, not freight alone.
3. **Balance the model.** Add dummy nodes to absorb surplus supply or to price shortages. Always include an unmet-demand option so infeasibility never hides in the data.
4. **Choose the formulation.** Pure network flow if the features fit. Otherwise add side constraints (BOM, shared capacity) or move to MILP for fixed charges.
5. **Solve and verify.** Check conservation at every node, recompute total cost from the flows, and confirm capacities are respected.
6. **Interpret duals.** Rank saturated lanes by shadow price, and list unused lanes with their reduced costs to see which lanes would become attractive if repriced.
7. **Stress test.** Re-solve with demand changes, lane or node outages, and rate changes. Compare costs and unmet demand.
8. **Feed the results forward.** Use the resulting flows and costs as the operational evaluation inside network design, scenario, or optimization models.

### Common Pitfalls

- **Ignoring balance.** An unbalanced model with equality constraints is infeasible. Add dummy nodes deliberately, with correct penalty or holding costs. A zero-cost dummy shortage arc silently allows unlimited stockouts.
- **Linear cost assumptions.** Truckload, LTL, and ocean container rates are step functions of volume. A linear cost can misrepresent the true cost and misroute volume.
- **Treating BOM structure as flow.** Pure flow conservation cannot enforce that each plant receives its components in the right ratios. A model that only balances total tonnage can overstate producible output.
- **Over-trusting shadow prices.** Dual values hold only within the range where the basis stays optimal, and they say nothing about fixed-charge or binary decisions.
- **Reading alternative optima as unique.** Ties are common (equal-cost routes). If the choice matters, add secondary criteria such as risk, lead time, or supplier concentration.
- **Using time-expanded networks without a horizon edge.** Inventory at the end of the horizon needs a terminal valuation or constraint, otherwise the model drains stock artificially.
- **Mixing units.** Costs per pallet, per ton, and per unit must be converted consistently before building the arc set.
- **Forgetting hidden shared capacity.** When two products or tiers share a physical lane, node, or dock, a single-commodity model overstates capacity.
- **Assuming every cost-minimal flow is operationally acceptable.** Minimum cost flows may concentrate volume on a single lane or supplier. Add concentration limits or capacity bounds where resilience matters.

**Key Points**

- Transportation, transshipment, assignment, shortest path, and maximum flow are all special cases of minimum cost network flow. Total unimodularity guarantees integral optimal solutions for integer data.
- The transportation problem has $m+n-1$ basic variables, is solved by network simplex (MODI), and benefits from good starting methods such as Vogel's approximation. The worked example shows Vogel (830) improving on the northwest corner (930) and being confirmed optimal by reduced costs.
- The assignment problem is a transportation problem with unit supplies and demands and is solved in $O(n^3)$ by the Hungarian method. Capacity-constrained and quadratic variants are NP-hard.
- Maximum flow equals minimum cut capacity, and the minimum cut identifies the tier or lanes that limit throughput.
- Duals give lane-level shadow prices and reduced costs, valid within a local range, which show where capacity or rate improvements pay off.
- In tiered chains, layered networks with node splitting, unmet-demand arcs, and time-expanded copies capture most operational questions. BOM ratios, yield, fixed charges, economies of scale, and shared multi-product capacity require extensions beyond pure network flow.

**Conclusion**

Transportation, assignment, and network flow models are the computational backbone of operational supply chain optimization. They are fast, exact, and give integer answers with rich sensitivity information, which makes them ideal as the inner evaluation engine of larger network design, scenario, and risk models. Their limits are equally important to understand: the moment a model includes fixed charges, assembly ratios, concave costs, or shared capacity across products, the clean structure is lost and MILP or multi-commodity formulations take over. Used well, these models turn a tiered supply chain into a graph that can be solved, stress tested, and interrogated through its shadow prices and cuts to find where cost, capacity, and risk are concentrated.

**Related Topics**

- Capacitated facility location and fixed-charge network design
- Multi-commodity flow and Lagrangian or Benders decomposition for large networks
- Generalized network flow and models with yield or conversion factors
- Time-expanded networks, inventory flows, and multi-period planning
- Vehicle routing, transportation mode selection, and freight rate modeling
- Bipartite matching, stable matching, and supplier qualification feasibility
- Parametric analysis and shadow price interpretation in network LPs
- Scenario planning and stress testing of network flow models
- Resilience analysis using minimum cuts and node or arc failure sets
- Network simplex implementation and large-scale solver selection