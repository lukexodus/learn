## Mixed Integer and Combinatorial Optimization


### Overview

**Mixed Integer Programming (MIP)** and **Combinatorial Optimization** address decision problems in which some or all variables must take discrete values (integers, binaries, or choices from a finite set) while an objective is minimized or maximized subject to constraints. In robotics and automation, discrete decisions are everywhere: which robot performs which task, in what order a manipulator visits waypoints, which contact mode a legged robot uses, which grasp is selected, and which route a fleet follows through a warehouse.

The core difficulty is that discrete feasible sets are nonconvex and grow combinatorially. Most problems in this family are NP-hard, so practical work combines exact methods (branch-and-bound, cutting planes) with heuristics, decomposition, and problem-specific structure.

**Key Points**

- A **Mixed Integer Linear Program (MILP)** has a linear objective and linear constraints, with some variables restricted to integers.
- Solving the **LP relaxation** (dropping integrality) yields a bound on the optimal value, and this bound drives exact algorithms.
- Modern solvers combine branch-and-bound, cutting planes, presolve, and primal heuristics (branch-and-cut).
- Tight formulations often matter more than raw solver speed.
- Robotics uses include task allocation, multi-robot routing, scheduling, mode-based motion planning, and hybrid trajectory optimization.

---

### Problem Classes

| Class | Objective | Constraints | Variables | Typical Solvers |
| --- | --- | --- | --- | --- |
| **ILP** (Integer Linear Program) | Linear | Linear | All integer | Branch-and-cut |
| **MILP** | Linear | Linear | Mixed | Branch-and-cut |
| **BLP / 0-1 program** | Linear | Linear | Binary | Branch-and-cut, SAT-based |
| **MIQP** | Convex quadratic | Linear | Mixed | Branch-and-bound with QP relaxations |
| **MIQCP / MISOCP** | Linear or quadratic | Quadratic or second-order cone | Mixed | Branch-and-bound with conic relaxations |
| **MINLP** | Nonlinear | Nonlinear | Mixed | Outer approximation, spatial branch-and-bound |
| **Pure combinatorial problems** | Linear or other | Structural (graph, set, permutation) | Discrete | Specialized algorithms or MIP formulations |

---

### MILP Formulation

The standard form is:

$$\min_{x,\, y} \; c^\top x + d^\top y \quad \text{s.t.} \quad Ax + Gy \le b, \quad x \in \mathbb{R}^{n_c}, \quad y \in \mathbb{Z}^{n_d}$$

where $x$ are continuous variables and $y$ are integer variables. When $y \in \{0,1\}^{n_d}$, the problem is a mixed binary program.

The **LP relaxation** replaces $y \in \mathbb{Z}^{n_d}$ with $y \in \mathbb{R}^{n_d}$ (with bounds $0 \le y \le 1$ for binaries). For minimization, its optimal value $z_{LP}$ is a **lower bound** on the MILP optimum $z^*$:

$$z_{LP} \le z^*$$

The difference between the two is the **integrality gap**, and a formulation whose relaxation is closer to the convex hull of integer feasible points is called **tighter** or **stronger**.

---

### Core Solution Algorithms

#### Branch-and-Bound

Branch-and-bound enumerates the search space implicitly as a tree.

1. Solve the LP relaxation at the root node.
2. If the solution is integer-feasible, it is a candidate incumbent.
3. Otherwise select a fractional variable $y_j$ with value $\hat{y}_j$ and **branch**, creating two children: $y_j \le \lfloor \hat{y}_j \rfloor$ and $y_j \ge \lceil \hat{y}_j \rceil$.
4. **Prune** a node when its relaxation is infeasible, when its bound is no better than the current incumbent, or when its solution is integer-feasible.
5. Repeat until no open nodes remain, or until the gap between the best bound and the incumbent falls below a tolerance.

```mermaid
flowchart TD
    A[Root: solve LP relaxation] --> B{Integer feasible?}
    B -- Yes --> C[Update incumbent]
    B -- No --> D[Select fractional variable y_j]
    D --> E[Child 1: y_j <= floor]
    D --> F[Child 2: y_j >= ceil]
    E --> G{Prune?}
    F --> H{Prune?}
    G -- Infeasible or bound worse than incumbent --> I[Discard node]
    G -- No --> A2[Solve child LP]
    H -- Infeasible or bound worse than incumbent --> J[Discard node]
    H -- No --> A3[Solve child LP]
```

**Branching strategies** include most-fractional, pseudocost, strong branching (which tentatively solves child LPs to estimate progress), and reliability branching (a hybrid of pseudocost and strong branching). **Node selection** strategies include depth-first (finds incumbents quickly, low memory), best-bound (minimizes nodes explored), and hybrids with periodic diving.

#### Cutting Planes

A **cut** is a valid inequality that excludes the current fractional LP solution without removing any integer-feasible point. Common families:

- **Gomory mixed-integer cuts**, derived from simplex tableau rows.
- **Mixed-integer rounding (MIR)** cuts.
- **Cover cuts** for knapsack constraints.
- **Clique and odd-cycle cuts** from conflict structure.
- **Flow cover** and **lifted** inequalities for network structures.
- **Subtour elimination constraints** for routing problems, often separated lazily.

**Branch-and-cut** applies cuts at the root and, selectively, at tree nodes, tightening the relaxation before branching.

#### Presolve and Primal Heuristics

- **Presolve** removes redundant constraints, fixes variables, tightens bounds, detects implications and symmetries, and strengthens coefficients (coefficient tightening).
- **Primal heuristics** find good feasible solutions early: rounding, diving, feasibility pump, RINS (Relaxation Induced Neighborhood Search), local branching, and large neighborhood search. Better incumbents allow more pruning.

#### Decomposition Methods

- **Benders decomposition:** separates complicating integer variables (master problem) from continuous subproblems that generate feasibility and optimality cuts.
- **Dantzig-Wolfe decomposition and column generation:** reformulates the problem over a large set of columns (for example routes or schedules) generated on demand by a pricing subproblem. **Branch-and-price** embeds column generation in branch-and-bound.
- **Lagrangian relaxation:** dualizes hard constraints into the objective with multipliers, yielding easier subproblems and bounds.

---

### Modeling Techniques

Good modeling determines whether a problem is tractable.

#### Logical and Indicator Constraints

A binary variable $z$ can switch a constraint on or off using a **big-M** formulation:

$$a^\top x \le b + M(1 - z)$$

When $z = 1$ the constraint is enforced; when $z = 0$ it is relaxed. The constant $M$ must be a valid upper bound on the constraint violation, and **smaller valid $M$ values give tighter relaxations**. Overly large $M$ values weaken the LP relaxation and cause numerical trouble. Many solvers also support **indicator constraints** ($z = 1 \Rightarrow a^\top x \le b$), which avoid choosing $M$ manually, though relative performance varies by solver.

#### Disjunctions

A disjunctive constraint such as "either region A or region B" is modeled with a binary per alternative and a constraint that the binaries sum to one. Obstacle avoidance is a classic example: a point must lie to the left, right, above, or below a rectangular obstacle.

#### Piecewise-Linear Approximation

Nonlinear univariate functions can be approximated by piecewise-linear functions using **SOS2** sets or binary-based formulations (convex combination, incremental, logarithmic encodings), turning MINLP into MILP at the cost of approximation error.

#### Assignment and Permutation Structures

For $n$ tasks and $m$ agents with binary $y_{ij} = 1$ if agent $i$ performs task $j$:

$$\sum_{i} y_{ij} = 1 \;\; \forall j, \qquad \sum_{j} y_{ij} \le q_i \;\; \forall i$$

#### Symmetry Handling

Interchangeable identical robots create symmetric solutions that inflate the search tree. Mitigations include symmetry-breaking constraints (for example ordering constraints on robot loads) and solver symmetry detection.

---

### Classic Combinatorial Problems

| Problem | Description | Complexity | Robotics Relevance |
| --- | --- | --- | --- |
| **Assignment problem** | Match agents to tasks at minimum cost | Polynomial (Hungarian algorithm, $O(n^3)$) | Single-task-per-robot allocation |
| **Shortest path** | Minimum-cost path in a graph | Polynomial (Dijkstra, A*, Bellman-Ford) | Roadmap and grid navigation |
| **Minimum spanning tree** | Cheapest tree connecting all nodes | Polynomial (Kruskal, Prim) | Communication network design |
| **Max-flow / min-cut** | Maximum flow through a capacitated network | Polynomial | Traffic flow, segmentation |
| **Knapsack** | Select items under a capacity limit | NP-hard (pseudo-polynomial DP) | Payload and resource selection |
| **Traveling Salesman Problem (TSP)** | Shortest tour visiting all nodes once | NP-hard | Waypoint sequencing, inspection |
| **Vehicle Routing Problem (VRP)** | Route a fleet with capacity and time constraints | NP-hard | Warehouse and delivery fleets |
| **Job-shop / flow-shop scheduling** | Sequence operations on machines | NP-hard | Manufacturing cells, robot workcells |
| **Set cover / set packing** | Cover or pack a universe with subsets | NP-hard | Sensor and coverage placement |
| **Graph coloring** | Color nodes so adjacent nodes differ | NP-hard | Frequency and resource assignment |
| **Multi-robot task allocation (MRTA)** | Assign tasks to robots under constraints | NP-hard in general variants | Fleet coordination |

Problems solvable in polynomial time (assignment, shortest path, spanning tree, max-flow) should use specialized algorithms rather than a generic MIP solver, and network LPs have integral vertices because their constraint matrices are **totally unimodular**.

---

### Worked Example: Traveling Salesman Problem as MILP

**Example**

Given $n$ waypoints and travel costs $c_{ij}$, let $x_{ij} = 1$ if the tour travels directly from $i$ to $j$. The **Miller-Tucker-Zemlin (MTZ)** formulation is:

$$\min \sum_{i \ne j} c_{ij}\, x_{ij}$$



$$\sum_{j \ne i} x_{ij} = 1 \;\; \forall i, \qquad \sum_{i \ne j} x_{ij} = 1 \;\; \forall j$$



$$u_i - u_j + n\, x_{ij} \le n - 1 \quad \forall i \ne j,\; i,j \in \{2,\dots,n\}, \qquad 1 \le u_i \le n-1$$

The continuous variables $u_i$ encode visit order and eliminate subtours. MTZ is compact (polynomial size) but has a weak LP relaxation. The **Dantzig-Fulzon-Johnson (DFJ)** formulation uses exponentially many subtour elimination constraints,

$$\sum_{i \in S} \sum_{j \in S,\, j \ne i} x_{ij} \le |S| - 1 \quad \forall S \subset \{1,\dots,n\},\; 2 \le |S| \le n-1$$

and is generally stronger, added lazily through separation.

A Python implementation with the PuLP modeling library:

```python
import itertools
import math
import pulp

# Waypoints (x, y)
pts = [(0, 0), (2, 4), (5, 1), (6, 5), (3, 7), (8, 3)]
n = len(pts)
dist = {(i, j): math.dist(pts[i], pts[j])
        for i in range(n) for j in range(n) if i != j}

prob = pulp.LpProblem("TSP_MTZ", pulp.LpMinimize)

x = pulp.LpVariable.dicts("x", dist.keys(), cat=pulp.LpBinary)
u = pulp.LpVariable.dicts("u", range(1, n), lowBound=1, upBound=n - 1)

# Objective
prob += pulp.lpSum(dist[i, j] * x[i, j] for (i, j) in dist)

# Degree constraints
for i in range(n):
    prob += pulp.lpSum(x[i, j] for j in range(n) if j != i) == 1
    prob += pulp.lpSum(x[j, i] for j in range(n) if j != i) == 1

# MTZ subtour elimination (node 0 is the depot)
for i in range(1, n):
    for j in range(1, n):
        if i != j:
            prob += u[i] - u[j] + n * x[i, j] <= n - 1

prob.solve(pulp.PULP_CBC_CMD(msg=False))

print("Status:", pulp.LpStatus[prob.status])
print("Tour length:", round(pulp.value(prob.objective), 3))

# Reconstruct the tour
succ = {i: j for (i, j) in dist if pulp.value(x[i, j]) > 0.5}
tour, cur = [0], succ[0]
while cur != 0:
    tour.append(cur)
    cur = succ[cur]
print("Tour:", tour + [0])
```

**Output** (the tour length and node ordering depend on the coordinates and on tie-breaking in the solver; a reversed traversal of the same cycle is equally optimal)

```plaintext
Status: Optimal
Tour length: <shortest tour length for the given points>
Tour: [0, ..., 0]
```

---

### Worked Example: Multi-Robot Task Allocation

**Example**

Assign $T$ tasks to $R$ robots to minimize total travel cost while balancing workload. Let $y_{rt} \in \{0,1\}$ indicate that robot $r$ performs task $t$, $c_{rt}$ be the cost, and $L$ be the maximum load of any robot:

$$\min \; \sum_{r,t} c_{rt}\, y_{rt} + \beta L$$



$$\sum_{r} y_{rt} = 1 \;\; \forall t, \qquad \sum_{t} w_t\, y_{rt} \le L \;\; \forall r, \qquad \sum_{t} w_t\, y_{rt} \le C_r \;\; \forall r$$

where $w_t$ is the workload of task $t$, $C_r$ is robot $r$'s capacity, and $\beta$ weights the load-balancing (makespan-style) term.

```python
import pulp

R, T = 3, 7
cost = [[4, 7, 3, 8, 5, 6, 9],
        [6, 2, 7, 5, 4, 8, 3],
        [5, 6, 4, 3, 8, 2, 7]]
work = [2, 3, 1, 4, 2, 3, 2]
cap  = [8, 8, 8]
beta = 1.0

prob = pulp.LpProblem("MRTA", pulp.LpMinimize)
y = pulp.LpVariable.dicts("y", [(r, t) for r in range(R) for t in range(T)],
                          cat=pulp.LpBinary)
L = pulp.LpVariable("L", lowBound=0)

prob += pulp.lpSum(cost[r][t] * y[r, t] for r in range(R) for t in range(T)) + beta * L

for t in range(T):
    prob += pulp.lpSum(y[r, t] for r in range(R)) == 1
for r in range(R):
    load = pulp.lpSum(work[t] * y[r, t] for t in range(T))
    prob += load <= L
    prob += load <= cap[r]

prob.solve(pulp.PULP_CBC_CMD(msg=False))
for r in range(R):
    print(f"Robot {r}:", [t for t in range(T) if pulp.value(y[r, t]) > 0.5])
```

**Output** (one optimal assignment; alternative optima may exist and the solver's choice can differ)

```plaintext
Robot 0: [...]
Robot 1: [...]
Robot 2: [...]
```

Each task appears in exactly one robot's list, and no robot's total workload exceeds its capacity.

---

### Worked Example: Obstacle Avoidance with Big-M

**Example**

For a point robot at $(p_x, p_y)$ avoiding a rectangle $[x_{lo}, x_{hi}] \times [y_{lo}, y_{hi}]$ at each time step, introduce four binaries $z_1,\dots,z_4$ and require at least one to be active:

$$p_x \le x_{lo} + M(1 - z_1), \qquad p_x \ge x_{hi} - M(1 - z_2)$$



$$p_y \le y_{lo} + M(1 - z_3), \qquad p_y \ge y_{hi} - M(1 - z_4)$$



$$z_1 + z_2 + z_3 + z_4 \ge 1$$

Each active binary places the point entirely on one side of the obstacle. Choosing $M$ as the workspace diameter keeps the formulation valid, and using a tighter workspace bound strengthens the relaxation. Over a horizon of $T$ steps this creates $4T$ binaries per obstacle, so trajectories of moderate length with a small number of obstacles are the practical regime for exact solving. Time-step count, obstacle count, and geometry strongly affect solve time.

---

### Mixed Integer Convex and Nonlinear Extensions

- **MIQP:** quadratic costs (for example smoothness and control effort) with linear constraints and binaries. Relaxations are convex QPs when the objective Hessian is positive semidefinite.
- **MISOCP:** second-order cone constraints, useful for norm bounds and distance constraints.
- **MINLP:** nonlinear dynamics or constraints. Convex MINLPs can use **outer approximation** (alternating a MILP master of linearizations with NLP subproblems) or **nonlinear branch-and-bound**. Nonconvex MINLP requires **spatial branch-and-bound** with convex envelopes.
- **Mixed-Integer Convex Programming for motion planning:** planning through convex regions can be encoded with binaries selecting a region per time step and convex constraints inside regions. Graph-of-Convex-Sets (GCS) formulations offer tighter convex relaxations for this purpose, and Drake provides tooling for it.

---

### Hybrid Systems and Mode Selection

Systems with discrete modes (contact on/off, gear selection, switching dynamics) can be written as **Mixed Logical Dynamical (MLD)** systems. Logical conditions are converted into mixed-integer inequalities, allowing **hybrid MPC** to be posed as a MIQP or MILP:

$$x_{t+1} = A x_t + B_1 u_t + B_2 \delta_t + B_3 z_t, \qquad E_2 \delta_t + E_3 z_t \le E_1 u_t + E_4 x_t + E_5$$

where $\delta_t$ are binary variables and $z_t$ are auxiliary continuous variables. For legged locomotion and manipulation, contact-mode sequences can be chosen by MIP, or the discrete structure can be relaxed using complementarity formulations or contact-implicit methods, which trade combinatorial search for nonconvexity.

---

### Heuristics and Metaheuristics

When exact solutions are too expensive, heuristics provide good feasible solutions without optimality certificates.

| Method | Idea | Typical Use |
| --- | --- | --- |
| **Greedy construction** | Repeatedly make the locally best choice | Initial solutions, task insertion |
| **Local search (2-opt, 3-opt, Or-opt)** | Improve by small neighborhood moves | TSP and VRP refinement |
| **Lin-Kernighan-Helsgaun (LKH)** | Variable-depth local search | Strong TSP heuristic |
| **Simulated annealing** | Accept worse moves probabilistically with cooling | Scheduling, placement |
| **Tabu search** | Local search with memory to avoid cycling | Routing, scheduling |
| **Genetic / evolutionary algorithms** | Population evolution through crossover and mutation | Multi-objective design |
| **Ant colony optimization** | Pheromone-guided construction | Routing |
| **Large Neighborhood Search (LNS)** | Destroy and repair parts of a solution | VRP, scheduling (commonly used in OR-Tools routing) |
| **Auction / market-based** | Robots bid on tasks | Decentralized MRTA |

**Approximation algorithms** provide provable guarantees. For example, the **Christofides** algorithm gives a 1.5-approximation for metric TSP, and greedy set cover achieves a $\ln n$ approximation factor.

---

### Constraint Programming and SAT/SMT Approaches

**Constraint Programming (CP)** models problems with variables, domains, and global constraints (for example `AllDifferent`, `Cumulative`, `NoOverlap`) and uses propagation plus search. CP-SAT solvers (for example in Google OR-Tools) combine SAT-style clause learning with LP-based techniques and are particularly strong for scheduling and highly combinatorial problems with logical structure. MIP tends to be stronger when the LP relaxation is informative, and CP when feasibility structure dominates; hybrids are common. [Inference] Which approach performs better is problem-dependent and best decided by benchmarking.

---

### Solver Architecture

```mermaid
flowchart LR
    A[Model: variables, constraints, objective] --> B[Presolve]
    B --> C[Root LP relaxation]
    C --> D[Cut generation loop]
    D --> E[Primal heuristics]
    E --> F[Branch-and-bound tree search]
    F --> G{Gap below tolerance?}
    G -- No --> F
    G -- Yes --> H[Postsolve and solution report]
    F -. new incumbent .-> E
    F -. node cuts .-> D
```

Progress is reported through the **incumbent** (best feasible value), the **best bound**, and the **MIP gap**:

$$\text{gap} = \frac{|z_{\text{incumbent}} - z_{\text{bound}}|}{|z_{\text{incumbent}}|}$$

Setting a nonzero gap tolerance or a time limit is standard in real-time and near-real-time robotics settings.

---

### Robotics and Automation Applications

| Application | Formulation Highlights |
| --- | --- |
| **Warehouse fleet routing** | Capacitated VRP with time windows; column generation or LNS; rolling-horizon re-planning |
| **Multi-robot task allocation** | Assignment with capacity, precedence, and timing constraints; auctions for decentralized settings |
| **Pick-and-place sequencing** | TSP/sequencing with precedence and collision constraints |
| **Job scheduling in workcells** | Job-shop scheduling with CP-SAT or MILP (disjunctive or time-indexed formulations) |
| **Coverage and inspection planning** | Set cover and orienteering formulations |
| **Task and motion planning (TAMP)** | Discrete task skeleton search combined with continuous feasibility checks; MIP for mode sequences |
| **Hybrid trajectory optimization** | MLD or big-M encodings; MIQP for contact or gear modes |
| **Sensor placement** | Facility-location and set-cover models |
| **Battery-aware routing and charging** | Resource-constrained routing with continuous state-of-charge variables |

---

### Implementation with OR-Tools

**Example**

Google OR-Tools routing library applied to a small VRP with capacities (a common pattern for multi-robot delivery):

```python
from ortools.constraint_solver import pywrapcp, routing_enums_pb2

def solve_vrp(dist, demands, capacities, num_vehicles, depot=0):
    manager = pywrapcp.RoutingIndexManager(len(dist), num_vehicles, depot)
    routing = pywrapcp.RoutingModel(manager)

    def dist_cb(i, j):
        return dist[manager.IndexToNode(i)][manager.IndexToNode(j)]
    transit = routing.RegisterTransitCallback(dist_cb)
    routing.SetArcCostEvaluatorOfAllVehicles(transit)

    def demand_cb(i):
        return demands[manager.IndexToNode(i)]
    dem = routing.RegisterUnaryTransitCallback(demand_cb)
    routing.AddDimensionWithVehicleCapacity(dem, 0, capacities, True, "Capacity")

    params = pywrapcp.DefaultRoutingSearchParameters()
    params.first_solution_strategy = (
        routing_enums_pb2.FirstSolutionStrategy.PATH_CHEAPEST_ARC)
    params.local_search_metaheuristic = (
        routing_enums_pb2.LocalSearchMetaheuristic.GUIDED_LOCAL_SEARCH)
    params.time_limit.seconds = 5

    solution = routing.SolveWithParameters(params)
    if not solution:
        return None

    routes = []
    for v in range(num_vehicles):
        idx, route = routing.Start(v), []
        while not routing.IsEnd(idx):
            route.append(manager.IndexToNode(idx))
            idx = solution.Value(routing.NextVar(idx))
        route.append(manager.IndexToNode(idx))
        routes.append(route)
    return routes, solution.ObjectiveValue()
```

Routing solvers of this kind are metaheuristic-driven, so results carry no optimality proof, and quality depends on the time limit and search parameters.

---

### Practical Guidelines

- **Start with the tightest formulation feasible.** Prefer compact but strong models; tighten big-M constants using domain bounds.
- **Exploit structure.** Use network flows, assignment algorithms, or dynamic programming when the problem structure permits; they run in polynomial time.
- **Scale variables and coefficients.** Avoid coefficient ranges spanning many orders of magnitude; they cause numerical instability and make integrality tolerances unreliable.
- **Warm-start** with a heuristic solution (for example from a greedy or LKH tour) so pruning begins early.
- **Use time and gap limits** for real-time systems, and accept the best incumbent, tracking the reported gap.
- **Use rolling horizons** for dynamic environments: re-solve as tasks arrive, fixing near-term decisions while re-optimizing the rest.
- **Add lazy constraints** for exponentially large families (subtour eliminations) via solver callbacks.
- **Break symmetry** among identical robots or equivalent configurations.
- **Validate against a baseline.** Compare against a greedy or heuristic solution to ensure the added modeling effort pays off.
- **Verify solver claims.** Optimality status depends on tolerances; check feasibility tolerance and integrality tolerance settings.

**Common pitfalls**

- Very large big-M values weaken relaxations and yield fractional solutions that solvers treat as integer within tolerance.
- Time-indexed formulations grow with horizon resolution; choose discretization deliberately.
- Poorly scaled objectives can hide progress in the reported gap.
- Assuming reproducibility across solver versions or thread counts; parallel branch-and-bound is often nondeterministic.

---

### Tools and Libraries

| Tool | Type | Notes |
| --- | --- | --- |
| **Gurobi, CPLEX, FICO Xpress** | Commercial MIP/MIQP solvers | Strong general performance; academic licenses commonly available |
| **HiGHS** | Open-source LP/MIP/QP solver | Actively developed; usable through SciPy (`scipy.optimize.milp`) |
| **SCIP** | Open-source MIP/MINLP framework | Extensible; supports branch-cut-price |
| **CBC / GLPK** | Open-source MIP solvers | Suited to small and medium problems |
| **OR-Tools (CP-SAT, Routing)** | Constraint programming and routing | Strong for scheduling and VRP |
| **Pyomo, JuMP, CVXPY, PuLP** | Modeling layers | Solver-agnostic model building |
| **Drake (`MathematicalProgram`, GCS)** | Robotics optimization toolbox | Mixed-integer and GCS-based planning |
| **LKH** | TSP heuristic | High-quality tours for large instances |
| **Concorde** | Exact TSP solver | Branch-and-cut for symmetric TSP |

Available features and licensing terms may differ across versions.

---

### Conclusion

Mixed integer and combinatorial optimization provide the machinery for the discrete decisions that pervade robotic systems: allocation, sequencing, routing, scheduling, and mode selection. Exact methods rest on relaxations, bounds, and branch-and-cut, with formulation quality often deciding tractability, while heuristics, decomposition, and rolling-horizon strategies extend the approach to large or time-critical settings. Practical systems combine a strong model, a suitable solver (MIP, CP, or dedicated routing/TSP tools), warm-starting, and explicit time and gap budgets.

**Key Points**

- LP relaxations supply bounds; tighter formulations shrink the integrality gap.
- Branch-and-cut, presolve, and heuristics form the core of modern solvers.
- Big-M constants, symmetry, and scaling are the most common sources of poor performance.
- Polynomial-time special cases should use dedicated algorithms.
- Real-time deployment relies on warm starts, time limits, and rolling horizons.

**Related Topics**

- Linear Programming and the Simplex Method
- Branch-and-Bound and Branch-and-Cut Internals
- Benders Decomposition and Column Generation
- Vehicle Routing and Scheduling Formulations
- Constraint Programming and CP-SAT
- Multi-Robot Task Allocation and Market-Based Methods
- Mixed Logical Dynamical Systems and Hybrid MPC
- Graph-of-Convex-Sets Motion Planning
- Task and Motion Planning
- Metaheuristics (Simulated Annealing, Genetic Algorithms, LNS)
- Approximation Algorithms and Complexity Theory