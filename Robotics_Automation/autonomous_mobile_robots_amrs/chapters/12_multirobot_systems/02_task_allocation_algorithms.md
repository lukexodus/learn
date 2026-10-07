## Task Allocation Algorithms


**Task allocation** in multi-robot systems is the problem of deciding *which robot performs which task, and in what order*, so that a team of Autonomous Mobile Robots (AMRs) achieves a global objective (throughput, makespan, energy, on-time delivery) subject to constraints (capabilities, battery, payload, time windows, precedence). In an AMR fleet, an "allocator" turns a stream of work items such as transport orders, pick requests, charging needs, and inspection rounds into per-robot assignments and schedules. Formally the problem is a member of the **Multi-Robot Task Allocation (MRTA)** family; most non-trivial variants are NP-hard, so practical systems combine exact methods for small snapshots, heuristics and metaheuristics for scale, and distributed protocols where central control is undesirable or unavailable.

### 1. Problem Framing

**Key Points**

- **Robots** $R = \{r_1, \dots, r_m\}$ have state (pose, battery, load, capabilities) and dynamics.
- **Tasks** $T = \{t_1, \dots, t_n\}$ have locations, durations, priorities, deadlines/time windows, resource needs, and possibly precedence or coupling constraints.
- **Allocation** is a mapping (or sequence per robot) from tasks to robots; **scheduling** additionally fixes execution order and timing; **routing** fixes the paths between task locations. In practice these three layers are coupled and often solved jointly or iteratively.
- **Utility/cost** $U_{ij}$ (or $c_{ij}$) quantifies the value (or cost) of robot $i$ executing task $j$, typically derived from estimated travel time, energy, delay, and penalties.
- **Static vs. dynamic:** In *static* allocation all tasks are known up front; in *dynamic/online* allocation tasks arrive over time and robots may fail or change state, requiring reallocation. Warehouse and hospital AMR fleets are predominantly dynamic and lifelong.

```mermaid
flowchart LR
    A[Task Stream<br/>orders, requests] --> B[Task Pool / Queue]
    C[Robot State<br/>pose, battery, capability] --> D[Cost / Utility Estimator]
    B --> D
    D --> E[Allocation Algorithm]
    E --> F[Per-Robot Task Sequences]
    F --> G[Routing and Traffic Management]
    G --> H[Execution and Monitoring]
    H -->|failures, new tasks,<br/>delays, battery| B
    H -->|updated state| C
```

### 2. Taxonomies

#### 2.1 Gerkey–Matarić Taxonomy

The widely used classification along three axes:

| Axis | Values | Meaning |
| --- | --- | --- |
| Robot capability | **SR** (single-task robot) / **MR** (multi-task robot) | Can a robot do one task at a time, or several simultaneously? |
| Task requirement | **ST** (single-robot task) / **MT** (multi-robot task) | Does a task need one robot or a coalition? |
| Assignment | **IA** (instantaneous) / **TA** (time-extended) | Assign only current tasks, or plan a schedule/sequence over time? |

Most AMR transport problems are **SR-ST-IA** (assign each new job to one robot now) or **SR-ST-TA** (build a sequence of jobs per robot). Cooperative carrying or multi-robot lifting is **SR-MT**. Complexity classes:

| Class | Typical Complexity | Reduces To |
| --- | --- | --- |
| SR-ST-IA | Polynomial | Optimal assignment problem |
| SR-ST-TA | NP-hard (strongly, in general) | Vehicle Routing Problem (VRP), scheduling |
| SR-MT-IA | NP-hard | Set partitioning / coalition formation |
| MR-ST-IA | NP-hard | Set covering / generalized assignment |

#### 2.2 Interdependence Taxonomy (Korsah et al., iTax)

Extends the above by the **interdependence** among tasks and robots:

- **No dependencies (ND):** Utilities are independent (simple assignment).
- **In-schedule dependencies (ID):** A robot's utility for a task depends on its other tasks (for example, sequence-dependent travel time).
- **Cross-schedule dependencies (XD):** One robot's utility depends on another's schedule (for example, precedence, synchronization, shared resources).
- **Complex dependencies (CD):** Task decomposition and coupling choices interact with allocation.

Real AMR systems commonly have ID (travel between sequential tasks) and XD (charging stations, shared docks, precedence in multi-stage jobs).

#### 2.3 Architecture Taxonomy

| Style | Decision Location | Examples |
| --- | --- | --- |
| **Centralized** | One allocator with global information | Hungarian, MILP, VRP solvers, metaheuristics |
| **Distributed / decentralized** | Robots decide via local information and communication | Auctions, consensus (CBBA), threshold/response models |
| **Hierarchical** | Central coarse allocation, local refinement or negotiation | Zone allocators plus robot-level swaps |
| **Hybrid** | Central dispatcher with distributed re-optimization on events | Periodic batch optimization plus opportunistic auctions |

### 3. Cost and Utility Modeling

A good cost model matters as much as the algorithm. For AMR task $j$ and robot $i$:

$$c_{ij} = w_1\,t^{\text{travel}}_{ij} + w_2\,t^{\text{exec}}_{j} + w_3\,\phi_{\text{batt}}(b_i, e_{ij}) + w_4\,\text{late}_{ij} + w_5\,\text{cong}_{ij} + w_6\,\text{mismatch}_{ij}$$

- $t^{\text{travel}}_{ij}$: estimated time from the robot's current (or last-scheduled) location to the task start, ideally from the roadmap with congestion-aware edge costs, not Euclidean distance.
- $t^{\text{exec}}_{j}$: handling/dwell time (load, unload, dock).
- $\phi_{\text{batt}}$: battery penalty, rising steeply as predicted end-of-task state of charge approaches the reserve threshold; infeasible if below reserve.
- $\text{late}_{ij}$: tardiness $\max(0,\ t^{\text{finish}}_{ij} - d_j)$, often weighted by task priority.
- $\text{cong}_{ij}$: expected delay from traffic on the route.
- $\text{mismatch}_{ij}$: penalty for suboptimal capability fit (for example, using a heavy-duty robot for a light load), or $\infty$ when the robot cannot perform the task.

**Key Points**

- Utilities in **sequence-dependent** settings must be computed **marginally**: the value of adding task $j$ to robot $i$'s current plan, considering where in the sequence it is inserted.
- Cost estimates are approximations; their errors propagate into allocation quality. Re-estimation on execution feedback (closed-loop) is typically more valuable than tuning the optimizer [Inference].
- Weights $w_k$ encode business policy (for example, on-time delivery vs. energy), and should be exposed as configuration.

### 4. Optimal Assignment (SR-ST-IA)

#### 4.1 Formulation

Given a batch of $n$ tasks and $m$ robots with costs $c_{ij}$:

$$\min \sum_{i=1}^{m}\sum_{j=1}^{n} c_{ij}\,x_{ij}\quad \text{s.t.}\quad \sum_{i} x_{ij} = 1\ \forall j,\quad \sum_{j} x_{ij} \le 1\ \forall i,\quad x_{ij}\in\{0,1\}$$

The constraint matrix is totally unimodular, so the LP relaxation has integral optima; the problem is solvable in polynomial time.

#### 4.2 Algorithms

| Algorithm | Complexity | Notes |
| --- | --- | --- |
| **Hungarian (Kuhn–Munkres)** | $O(n^3)$ | Classic; handles rectangular matrices via padding |
| **Jonker–Volgenant (LAPJV)** | $O(n^3)$ worst case, faster in practice | Widely used implementations (for example, SciPy's `linear_sum_assignment`) |
| **Auction algorithm (Bertsekas)** | Pseudo-polynomial; $\epsilon$-scaling improves | Naturally parallel/distributed |
| **Min-cost max-flow** | Polynomial | Generalizes to capacities and multiple tasks per robot |

**Key Points**

- Batching tasks into short windows (for example, 1–5 s) improves global optimality over first-come first-served greedy, at the cost of added latency.
- Assignment is **myopic**: it ignores tasks that will arrive shortly and the robot's post-task position. Adding a **positioning term** (cost to next expected demand) or using rolling-horizon re-optimization mitigates this.

**Example**

Optimal batch assignment with a battery feasibility mask (Python/SciPy):

```python
import numpy as np
from scipy.optimize import linear_sum_assignment

def assign(travel_s, exec_s, batt_pct, energy_pct, reserve_pct=20.0, big=1e9):
    """
    travel_s : (m, n) robot->task-start travel time in seconds
    exec_s   : (n,)   task execution time in seconds
    batt_pct : (m,)   current battery percent
    energy_pct: (m, n) predicted energy use for travel + task (percent)
    Returns list of (robot_idx, task_idx) and list of unassigned robots.
    """
    m, n = travel_s.shape
    cost = travel_s + exec_s[None, :]
    infeasible = (batt_pct[:, None] - energy_pct) < reserve_pct
    cost = np.where(infeasible, big, cost)

    r_idx, t_idx = linear_sum_assignment(cost)      # handles rectangular m != n
    pairs = [(r, t) for r, t in zip(r_idx, t_idx) if cost[r, t] < big]
    assigned_robots = {r for r, _ in pairs}
    idle_or_charge = [r for r in range(m) if r not in assigned_robots]
    return pairs, idle_or_charge

travel = np.array([[30, 90, 60], [45, 20, 80], [70, 60, 25], [40, 55, 90]], float)
exec_s = np.array([20, 25, 15], float)
batt   = np.array([80, 35, 60, 15], float)
energy = np.array([[10, 12, 8]] * 4, float)

pairs, spare = assign(travel, exec_s, batt, energy)
print(pairs, spare)
```

**Output**

Robot 3 (15% battery) cannot satisfy the 20% reserve for any task, so it is excluded and appears in the spare list (candidate for charging). The remaining robots receive the three tasks at minimum total cost. Exact pairs depend on the matrix values.

### 5. Greedy and Rule-Based Dispatching

| Rule | Description | Strength | Weakness |
| --- | --- | --- | --- |
| **Nearest robot / nearest task** | Choose min travel time | Simple, fast | Myopic; can strand distant tasks or robots |
| **FIFO / oldest task first** | Serve by arrival order | Fair, predictable | Ignores efficiency and deadlines |
| **Earliest Deadline First (EDF)** | Prioritize by deadline | Good for time-windowed tasks | Can cause long travel |
| **Priority-weighted** | Combine priority and cost | Business-aligned | Requires tuning |
| **Least-loaded / longest-idle robot** | Balance workload | Even wear and utilization | May increase travel |
| **Shortest Processing Time (SPT)** | Prefer short tasks | Reduces mean flow time | Starves long tasks (needs aging) |
| **Zone-based dispatch** | Robots own zones | Reduces congestion | Imbalance across zones |

**Key Points**

- Greedy rules are computationally trivial and easily explainable; they are often the baseline against which optimized allocators are justified.
- **Aging** (gradually increasing a waiting task's priority) prevents starvation.
- Combining a greedy dispatcher for immediacy with periodic batch optimization (reassigning not-yet-started tasks) captures much of the benefit of both.

### 6. Market-Based and Auction Methods

Market-based approaches treat tasks as goods and robots as bidders; each robot computes a **bid** reflecting its cost or utility for a task, and an auction determines winners. They are inherently suited to distributed operation, tolerate robot failures (unawarded tasks are re-auctioned), and scale with local computation.

#### 6.1 Single-Item Auctions

- **First-price sealed-bid:** Robots submit bids; the lowest cost (or highest utility) wins the task.
- **Sequential single-item (SSI) auction:** Tasks are auctioned one at a time; each robot bids its **marginal cost** of inserting the task into its existing plan. After each round the winner updates its plan. SSI tends to produce good solutions for minimizing team cost objectives (sum, max, or average completion), and is a mainstay of the MRTA literature.

Let $S_i$ be robot $i$'s current task sequence and $\text{cost}(S)$ the route cost. The marginal bid for task $j$:

$$b_{ij} = \min_{k} \Big[\text{cost}\big(S_i \oplus_k j\big) - \text{cost}(S_i)\Big]$$

where $S_i \oplus_k j$ denotes inserting $j$ at position $k$. The auctioneer awards $j$ to $\arg\min_i b_{ij}$.

#### 6.2 Combinatorial and Parallel Auctions

- **Parallel single-item auction:** All tasks are auctioned simultaneously; efficient but ignores synergies among tasks.
- **Combinatorial auction:** Robots bid on *bundles* of tasks, capturing synergies (for example, tasks that are near each other). The winner-determination problem is NP-hard, so bundle sizes are restricted or heuristics are used.
- **Consensus-Based Bundle Algorithm (CBBA):** A distributed algorithm where each robot builds a bundle of tasks greedily, then robots reach conflict-free consensus through local communication using winning-bid and winning-agent lists. It has known convergence properties and a guaranteed approximation ratio under diminishing-marginal-gain (submodular) score functions (typically stated as 50% of optimal in the general case) [Inference: guarantees depend on assumptions about the score structure and network connectivity]. CBBA is well suited to teams with intermittent communication where a central allocator is unavailable.

#### 6.3 Practical Considerations

- **Auctioneer role:** A central auctioneer (fleet manager) or an elected robot; a central auctioneer is a single point of failure unless replicated.
- **Communication:** Bid messages scale with $O(m \cdot n)$ per round in parallel auctions; use bid filtering (only robots within range or with sufficient battery respond).
- **Re-auctioning and task swapping:** Robots periodically offer tasks they have not started to others (bilateral exchanges) to escape local optima, a technique that often yields sizeable improvements at low cost.
- **Price/threshold adjustments:** Adding reserve prices or minimum-utility thresholds prevents assignment of tasks that no robot can perform efficiently.

**Example**

A compact sequential single-item auction with marginal-cost insertion bids on a distance metric:

```python
import math
from typing import Dict, List, Tuple

Point = Tuple[float, float]

def dist(a: Point, b: Point) -> float:
    return math.hypot(a[0] - b[0], a[1] - b[1])

def route_cost(start: Point, seq: List[Point]) -> float:
    cost, cur = 0.0, start
    for p in seq:
        cost += dist(cur, p)
        cur = p
    return cost

def best_insertion(start: Point, seq: List[Point], task: Point):
    base = route_cost(start, seq)
    best = (float("inf"), 0)
    for k in range(len(seq) + 1):
        cand = seq[:k] + [task] + seq[k:]
        delta = route_cost(start, cand) - base
        if delta < best[0]:
            best = (delta, k)
    return best  # (marginal cost, insertion index)

def ssi_auction(robots: Dict[str, Point], tasks: List[Point]):
    plans: Dict[str, List[Point]] = {r: [] for r in robots}
    unassigned = list(tasks)
    while unassigned:
        # Each robot bids on each remaining task; award the globally cheapest bid.
        best = None  # (bid, robot, task, index)
        for r, pos in robots.items():
            for t in unassigned:
                bid, idx = best_insertion(pos, plans[r], t)
                if best is None or bid < best[0]:
                    best = (bid, r, t, idx)
        bid, r, t, idx = best
        plans[r].insert(idx, t)
        unassigned.remove(t)
    return plans

robots = {"A": (0, 0), "B": (10, 0)}
tasks = [(2, 1), (9, 2), (1, 5), (11, 4)]
print(ssi_auction(robots, tasks))
```

**Output**

Each round awards the single cheapest (robot, task) marginal bid; tasks near robot A's start and robot B's start tend to cluster into each robot's route, with insertion positions chosen to minimize added distance. The result is a per-robot ordered plan. This variant awards the best bid over all remaining tasks each round; other SSI variants award tasks in a fixed order, giving different results.

### 7. Vehicle Routing and Scheduling Formulations (SR-ST-TA)

When robots hold *sequences* of tasks with time windows and capacities, the allocation problem becomes a **Vehicle Routing Problem (VRP)** variant:

| Variant | Adds | AMR Relevance |
| --- | --- | --- |
| **CVRP** | Vehicle capacity | Limited payload/tugger capacity |
| **VRPTW** | Time windows | Deadlines, just-in-time delivery |
| **PDPTW (Pickup and Delivery with Time Windows)** | Paired pickup-delivery with precedence | Core transport-order model |
| **Dial-a-ride** | Ride-time limits | People-moving robots, hospital logistics |
| **Multi-depot VRP** | Multiple depots | Multiple charging/parking stations |
| **VRP with time-dependent travel** | Congestion-dependent travel time | Realistic traffic |
| **Dynamic VRP** | Online arrivals | Continuous operations |

A simplified PDPTW-style MILP for robot routes on a task-node graph, using binary arc variables $x_{ijk}$ (robot $k$ traverses arc $(i,j)$), arrival-time variables $T_{ik}$, and big-$M$ time-consistency constraints:

$$\min \sum_{k}\sum_{(i,j)} c_{ij}\,x_{ijk} + \lambda \sum_{i} \text{tard}_i$$



$$T_{jk} \ge T_{ik} + s_i + t_{ij} - M\,(1 - x_{ijk}),\qquad a_i \le T_{ik} \le b_i$$



$$\text{pickup}(p) \text{ and delivery}(d)\ \text{by the same robot with } T_{pk} + s_p + t_{pd} \le T_{dk}$$

Exact MILP is practical only for small instances (tens of tasks); at scale, use heuristics.

#### 7.1 Heuristics and Metaheuristics

| Method | Idea | Typical Use |
| --- | --- | --- |
| **Cheapest/regret insertion** | Insert tasks where they add least cost (or where regret from not inserting is greatest) | Fast constructive baseline |
| **Savings (Clarke–Wright)** | Merge routes by largest savings | Classic VRP construction |
| **Local search (2-opt, relocate, exchange, Or-opt)** | Improve a solution by neighborhood moves | Refinement after construction |
| **Simulated annealing / tabu search** | Escape local optima via controlled acceptance or memory | Medium-scale scheduling |
| **Adaptive Large Neighborhood Search (ALNS)** | Destroy and repair subsets of tasks adaptively | State-of-the-art on many VRP variants |
| **Genetic algorithms / evolutionary methods** | Population search with crossover/mutation | Flexible constraint handling |
| **Constraint programming (for example, OR-Tools CP-SAT)** | Declarative constraints and search | Time windows, precedence, resource constraints |
| **Column generation / branch-and-price** | Decompose into route-generation subproblems | Exact or near-exact for structured VRPs |

**Key Points**

- **Rolling horizon:** Re-solve every few seconds or on events, only committing the next task(s) per robot (keeping the rest "soft"), which balances optimization quality and responsiveness.
- **Solution stability:** Penalize changes to already-communicated assignments to avoid **task churn** (robots turning around mid-route); accept a reassignment only if the improvement exceeds a hysteresis threshold.
- **Warm starts:** Seed each re-solve with the previous solution for speed and stability.

**Example**

Using OR-Tools to solve a small pickup-and-delivery routing problem with time windows (structure only; parameters illustrative):

```python
from ortools.constraint_solver import pywrapcp, routing_enums_pb2

def solve_pdp(time_matrix, pickups_deliveries, num_robots, depot, horizon=3600):
    n = len(time_matrix)
    manager = pywrapcp.RoutingIndexManager(n, num_robots, depot)
    routing = pywrapcp.RoutingModel(manager)

    def time_cb(i, j):
        return time_matrix[manager.IndexToNode(i)][manager.IndexToNode(j)]
    transit = routing.RegisterTransitCallback(time_cb)
    routing.SetArcCostEvaluatorOfAllVehicles(transit)

    routing.AddDimension(transit, 60, horizon, True, "Time")  # slack, max, fix_start
    time_dim = routing.GetDimensionOrDie("Time")

    for pickup, delivery in pickups_deliveries:
        p, d = manager.NodeToIndex(pickup), manager.NodeToIndex(delivery)
        routing.AddPickupAndDelivery(p, d)
        routing.solver().Add(routing.VehicleVar(p) == routing.VehicleVar(d))
        routing.solver().Add(time_dim.CumulVar(p) <= time_dim.CumulVar(d))

    params = pywrapcp.DefaultRoutingSearchParameters()
    params.first_solution_strategy = routing_enums_pb2.FirstSolutionStrategy.PARALLEL_CHEAPEST_INSERTION
    params.local_search_metaheuristic = routing_enums_pb2.LocalSearchMetaheuristic.GUIDED_LOCAL_SEARCH
    params.time_limit.seconds = 2   # bounded compute per re-solve
    return routing.SolveWithParameters(params), manager, routing
```

**Output**

The solver returns per-robot routes in which every pickup precedes its paired delivery on the same robot, minimizing total travel time within a 2-second budget. In production, results are validated against actual roadmap travel times and traffic reservations, and only the near-term segment is released to robots.

### 8. Multi-Robot Tasks and Coalition Formation (SR-MT)

Some tasks require several robots simultaneously (cooperative transport of long/heavy loads, synchronized lifting, joint inspection).

**Key Points**

- **Coalition formation:** Choose subsets of robots for each task; the **coalition structure generation** problem is NP-hard, and the number of coalitions grows as $2^m$.
- **Utility of coalitions** may be non-additive (synergy or interference).
- Approaches: greedy coalition building by marginal utility, auction-based coalition bidding, set-partitioning MILP for small $m$, and anytime algorithms that return improving solutions.
- **Synchronization constraints:** Ensure all coalition members arrive and act at the required times; failures of one member require coalition-level recovery (replace the member or abort and reassign).
- **Formation and physical coupling:** Coalition tasks also demand coordinated motion control, which is handled below the allocation layer.

### 9. Distributed and Emergent Approaches

| Approach | Mechanism | Trade-off |
| --- | --- | --- |
| **CBBA / bundle consensus** | Bidding plus consensus on winners | Guarantees under assumptions; communication rounds needed |
| **Distributed auctions (peer-to-peer)** | Robots auction to neighbors | Resilient; possible inefficiency |
| **Response-threshold models (swarm-inspired)** | Robots act when stimulus exceeds an internal threshold | Very simple, scalable; weak optimality |
| **Stigmergy / shared blackboard** | Indirect coordination through environment or shared data | Low communication; hard to predict |
| **Distributed constraint optimization (DCOP)** | Agents optimize a global objective through local message passing | Formal guarantees; message-heavy |
| **Potential-game / game-theoretic methods** | Design utilities so local improvement leads to global improvement | Convergence to Nash equilibria; equilibrium quality varies |
| **Gossip / consensus-based load balancing** | Iterative averaging of workload | Simple; slow convergence |

**Key Points**

- Distributed methods prioritize **robustness and scalability** over optimality and are chosen when connectivity is unreliable or fleet size is very large.
- In industrial AMR deployments, the majority use a **central or hierarchical allocator** for predictability and integration with enterprise systems; distributed methods appear more in research, swarm robotics, and communication-limited domains [Inference].

### 10. Learning-Based Allocation

- **Reinforcement learning (RL):** Learn dispatching policies in simulation, where the state includes robot/task features and the action selects assignments. Multi-agent RL (MARL) explores decentralized policies.
- **Graph neural networks and attention models:** Encode robots, tasks, and the roadmap as graphs; used to produce assignment probabilities or to warm-start solvers.
- **Learned heuristics inside solvers:** Learn neighborhood selection (ALNS), branching decisions (MILP), or cost estimates (travel-time predictors).
- **Demand forecasting:** Predict task arrival patterns to enable **anticipatory positioning** and pre-charging.

**Key Points**

- Benefits: adaptivity to non-stationary demand, fast inference, and handling of hard-to-model effects such as congestion.
- Risks: distribution shift, difficulty of verification, brittleness in rare conditions, and sim-to-real gap. A common safeguard is to use learning to *propose* while a rule-based or optimization layer *validates* feasibility and enforces hard constraints [Inference].

### 11. Battery-Aware and Charging-Integrated Allocation

Energy is a first-class constraint for AMRs.

- **Feasibility check:** A robot may accept task $j$ only if its predicted remaining charge after completing the task and reaching a charger stays above a reserve $b_{\min}$:

$$b_i - e^{\text{to-task}}_{ij} - e^{\text{exec}}_j - e^{\text{to-charger}}_{j} \ge b_{\min}$$

- **Charging as a task:** Model charging as a schedulable task with duration, location, and a shared-resource constraint (limited chargers).
- **Strategies:** Threshold-triggered charging, opportunity charging during idle time, scheduled charging in low-demand windows, and battery swapping. Coordinate to avoid *charging stampedes* (many robots reaching threshold simultaneously) by staggering thresholds or reserving charger slots.
- **Energy-aware objectives:** Weighted terms for energy consumption, battery health (depth of discharge, fast-charge frequency), and fleet availability.

### 12. Dynamic Reallocation and Robustness

Events that trigger reallocation:

| Event | Typical Response |
| --- | --- |
| New high-priority task | Insert into a plan or preempt a lower-priority pending task |
| Robot failure or offline | Return its unstarted tasks to the pool; handle in-progress task recovery (payload, location) |
| Task cancellation or change | Remove/update, replan affected robots |
| Delay or blockage | Re-estimate ETAs; swap tasks if a better robot exists |
| Battery below threshold | Insert charging task and reassign tasks that would violate constraints |
| Congestion hotspot | Update travel-time estimates; reroute or reallocate |

**Key Points**

- **Commitment levels:** Distinguish *committed* (already started or communicated) from *tentative* tasks; only tentative tasks are freely reallocated.
- **Hysteresis and cool-down:** Limit reassignment frequency per task/robot to avoid oscillation.
- **Idempotent, resumable tasks** enable clean reassignment after failure.
- **Timeouts and heartbeats:** Detect unresponsive robots; treat tasks assigned to them as at risk after a defined timeout.
- **Graceful degradation:** With reduced fleet size or loss of communication, fall back to simpler rules (zone-based or nearest-robot) that remain functional.

### 13. Performance Metrics

| Metric | Definition | Use |
| --- | --- | --- |
| **Makespan** | Time until all tasks complete | Batch/static problems |
| **Flow time / cycle time** | Task arrival to completion | Responsiveness |
| **Tardiness / on-time rate** | Lateness relative to deadlines | Service level |
| **Total travel distance / energy** | Sum over robots | Efficiency |
| **Throughput** | Tasks per hour | Productivity |
| **Utilization** | Productive time / available time | Fleet efficiency |
| **Load balance** | Variance of per-robot workload | Fairness/wear |
| **Charging overhead** | Fraction of time/energy for charging | Availability |
| **Reassignment rate (churn)** | Reassigned tasks / total | Stability |
| **Computation time and scalability** | Solve time vs. fleet/task count | Real-time feasibility |
| **Competitive ratio** (online) | Online cost / offline optimal cost | Worst-case quality guarantees |
| **Solution quality gap** | (Heuristic − best known) / best known | Benchmarking |

Different objectives conflict; for example, minimizing total distance can worsen max completion time. Multi-objective formulations use weighted sums, lexicographic ordering, or Pareto analysis.

### 14. Algorithm Selection Guide

```mermaid
flowchart TD
    A[Start: characterize problem] --> B{Tasks need multiple<br/>robots at once?}
    B -->|Yes| C[Coalition formation<br/>auction-based or set partitioning]
    B -->|No| D{Robots hold task<br/>sequences with time windows?}
    D -->|No: assign only current tasks| E{Central control<br/>and reliable comms?}
    E -->|Yes| F[Batch optimal assignment<br/>Hungarian / LAPJV]
    E -->|No| G[Distributed auction<br/>or greedy local rules]
    D -->|Yes| H{Fleet / task count?}
    H -->|Small: tens| I[MILP / CP-SAT exact or<br/>near-exact]
    H -->|Medium-Large| J[Insertion + ALNS / local search<br/>rolling horizon]
    H -->|Comms-limited or huge| K[CBBA / SSI auctions<br/>with task swapping]
    F --> L[Add battery, hysteresis,<br/>re-optimization loop]
    I --> L
    J --> L
    K --> L
    G --> L
    C --> L
```

| Situation | Recommended Starting Point |
| --- | --- |
| Independent jobs, central dispatcher, short decision window | Batch Hungarian/LAPJV with battery feasibility mask |
| Continuous stream, need low latency | Greedy/cheapest insertion plus periodic re-optimization |
| Pickup-delivery with deadlines | PDPTW via OR-Tools/ALNS with rolling horizon |
| Unreliable communication, decentralized teams | SSI auctions or CBBA with task swapping |
| Very large fleets (hundreds) | Zone/hierarchical decomposition, then per-zone optimization |
| Non-stationary demand with rich historical data | Learned forecasting and positioning combined with a validated optimizer |

### 15. Integration with Fleet and Traffic Layers

- **Travel-time estimates** should originate from the traffic/route planner (roadmap graph with congestion), not straight-line distance; discrepancy between planned and actual times is a leading cause of poor allocation.
- **Feedback loop:** The allocator sends assignments; the traffic manager reserves paths; execution feedback updates ETAs and robot states, which triggers re-optimization.
- **Deadlock and congestion awareness:** Allocation that concentrates many robots onto the same aisle or station causes congestion; include congestion terms or per-area capacity constraints.
- **Interfaces:** The allocator's output is typically translated into orders/missions in the fleet interface (for example, VDA 5050-style order graphs), with the next portion released incrementally.
- **Safety boundary:** Allocation decisions are performance-oriented and are not safety functions; robots retain independent certified safety behavior regardless of assignment.

### 16. Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Using Euclidean distance for costs | Poor assignments where the roadmap differs from geometry | Use roadmap/time-based costs with congestion |
| Ignoring battery and charger contention | Stranded robots, charging stampedes | Energy-aware feasibility and charger scheduling |
| Purely myopic (greedy) assignment | Suboptimal positioning, long-term inefficiency | Batch optimization, anticipatory positioning |
| Excessive reassignment | Task churn, wasted motion | Hysteresis, commitment levels, cool-down |
| Over-optimizing on inaccurate estimates | Fragile plans that degrade in execution | Closed-loop re-estimation, robust/slack-aware planning |
| Starvation of low-priority or long tasks | Missed service levels | Aging and fairness constraints |
| Unbounded solver runtime | Latency spikes, missed decisions | Time-limited anytime solvers, warm starts, fallbacks |
| Allocator single point of failure | Fleet stall on outage | Replication, degraded local rules |
| Ignoring precedence/sync constraints | Deadlocks, invalid execution | Model dependencies explicitly (iTax XD) |
| Congestion-blind allocation | Gridlock in hot zones | Congestion penalties, per-zone capacity |
| Blind trust in learned policies | Unsafe or infeasible assignments | Feasibility validation layer |
| Weights tuned only in simulation | Poor real-world results | Calibrate with logged data and A/B tests |

### 17. Design Checklist

1. Classify the problem (SR/MR, ST/MT, IA/TA; dependency level) and identify dynamic vs. static aspects.
2. Define objectives and constraints (throughput, tardiness, energy, capability, capacity, precedence) and their priorities.
3. Build a cost/utility model from roadmap-based travel times, energy predictions, and penalties; expose weights as configuration.
4. Select the core algorithm using the guide above (optimal assignment, insertion/ALNS, auctions, CBBA, MILP/CP).
5. Add battery and charging integration, including reserves and charger scheduling.
6. Define the decision cadence (event-driven, rolling horizon, batch window) and computation budget.
7. Implement commitment levels, hysteresis, and warm starts to control churn.
8. Plan for failures: robot loss, communication loss, allocator failover, and degraded fallback rules.
9. Connect to the traffic manager and execution feedback for ETA correction and congestion awareness.
10. Evaluate with simulation and logged replays against baselines (nearest-robot, FIFO) using the metrics in Section 13; validate in staged field trials.

**Conclusion**

Task allocation converts a stream of work into coordinated robot activity, and its difficulty ranges from a polynomial-time assignment problem to NP-hard routing, scheduling, and coalition problems as sequence dependence, time windows, and multi-robot tasks enter. Practical AMR systems layer methods: fast greedy or insertion dispatch for immediacy, batch optimal assignment or ALNS-style optimization on a rolling horizon for quality, auctions and consensus methods where decentralization or resilience is required, and energy-, congestion-, and stability-aware cost models that keep plans feasible in execution. Success depends less on any single algorithm than on accurate cost estimation, closed-loop feedback, controlled reassignment, robust failure handling, and tight coupling with traffic management. Algorithm performance and guarantees vary with problem structure, fleet size, communication conditions, and assumptions about cost functions, so validate choices through simulation and field data.

**Next Steps**

- Implement batch Hungarian and SSI allocators and compare them against nearest-robot dispatch in a discrete-event warehouse simulation
- Build a PDPTW model in OR-Tools or CP-SAT with battery and charger constraints; measure solve time versus fleet and task count
- Prototype CBBA on a simulated network with intermittent communication and measure convergence and solution quality
- Add hysteresis and commitment levels to a rolling-horizon allocator and quantify reassignment churn
- Train a travel-time or demand predictor from logged fleet data and test its effect on allocation quality
- Design a fallback hierarchy (optimizer → auction → zone rules) with explicit degradation triggers
- Study the iTax taxonomy to classify a real deployment's dependencies and choose matching algorithms

**Related Topics**

- Fleet management architectures
- Multi-Agent Path Finding and traffic management
- Vehicle Routing Problem variants and metaheuristics (ALNS, tabu search)
- Market-based coordination and Consensus-Based Bundle Algorithm (CBBA)
- Coalition formation and cooperative transport
- Charging scheduling and energy-aware planning
- Multi-agent reinforcement learning for dispatching
- Discrete-event simulation and digital twins for fleet sizing
- Interoperability standards (VDA 5050, Open-RMF)
- Online algorithms and competitive analysis