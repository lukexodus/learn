## Multi-Robot Coordination and Task Sharing


### Overview

**Multi-Robot Systems (MRS)** consist of two or more robots that operate in a shared environment to accomplish objectives that are difficult, slow, or impossible for a single robot. **Coordination** is the set of mechanisms by which robots (and humans) decide *who does what, where, when, and how*, while avoiding interference. **Task sharing** is the specific problem of decomposing work into units and distributing those units among team members.

In **Human-Robot Collaboration (HRC) and cobotics**, multi-robot coordination appears in several forms:

- **Fleets of mobile cobots and AMRs** serving many workstations in a factory or warehouse
- **Multiple fixed cobots** cooperating on one assembly line (task handover between cells, shared workpieces)
- **Cooperative manipulation**, where two or more arms (or mobile manipulators) jointly carry or process a single object
- **Heterogeneous teams** combining AMRs, arms, drones, and humans
- **Mixed human-robot teams** where humans are *team members with their own capabilities, availability, and preferences*, not merely obstacles

**Key Points**

- Coordination is not one algorithm but a **stack of decisions** at different time scales: task allocation (seconds to minutes), scheduling and sequencing (seconds), path/motion coordination (milliseconds to seconds), and low-level control (milliseconds).
- No single architecture is best. Centralized approaches give better optimality and simpler reasoning; decentralized approaches give scalability, robustness, and graceful degradation. Most industrial systems are **hybrid**.
- Multi-robot coordination adds hazards beyond single-robot operation (robot-robot collisions, deadlocks, cascading failures, unexpected human interaction with interacting robots). Safety-rated functions must remain independent of the coordination software.
- Standards, products, and protocol versions evolve; verify specifics against current documentation. [Unverified]

---

### Taxonomies of Multi-Robot Systems

#### Gerkey-Matarić Task-Allocation Taxonomy

A widely used classification for multi-robot task allocation (MRTA) along three axes:

| Axis | Values | Meaning |
| --- | --- | --- |
| Robot capability | **SR** (single-task robot) / **MR** (multi-task robot) | Can a robot do one task at a time, or several simultaneously? |
| Task requirement | **ST** (single-robot task) / **MT** (multi-robot task) | Does a task need one robot or several? |
| Assignment | **IA** (instantaneous assignment) / **TA** (time-extended assignment) | Are tasks assigned only for the present, or is a schedule planned over time? |

Combinations such as **SR-ST-IA** (each robot gets at most one task now; each task needs one robot) reduce to the classic **optimal assignment problem**, solvable in polynomial time. **SR-ST-TA** (with schedules) is an NP-hard vehicle-routing-style problem. **SR-MT-*** (tasks that need coalitions) leads to set-partitioning problems, also NP-hard in general.

#### Extended Taxonomy: iTax (Korsah et al.)

The iTax taxonomy adds **interrelated utilities** and dependencies:

| Category | Description | Example |
| --- | --- | --- |
| **No dependencies (ND)** | Task utilities are independent | Independent pick-and-place jobs |
| **In-schedule dependencies (ID)** | A robot's utility for a task depends on its other tasks (travel, setup) | Sequencing stops on a route |
| **Cross-schedule dependencies (XD)** | Utility depends on other robots' schedules | One robot must finish before another can start |
| **Complex dependencies (CD)** | Tasks decompose in multiple ways, with constraints | Assembly with alternative plans |

Cobot assembly is usually XD or CD (precedence constraints, shared fixtures, handovers).

#### Team Composition

| Dimension | Options | HRC Relevance |
| --- | --- | --- |
| Homogeneity | Homogeneous (identical robots) / Heterogeneous (different capabilities) | AMR + arm + human teams are heterogeneous |
| Communication | Explicit (messages) / Implicit (stigmergy, observation) | Factory networks enable explicit; shared workspaces enable implicit cues |
| Team size | Small (2-5), medium, large (swarm) | Typical cobot cells: small; AMR fleets: tens to hundreds |
| Organization | Centralized / hierarchical / decentralized / hybrid | See below |
| Dynamics | Static tasks / dynamic arrivals | Production orders arrive continuously |

---

### Coordination Architectures

```mermaid
flowchart TB
    subgraph CEN["Centralized"]
        C0["Central Planner / Fleet Manager"] --> C1["Robot A"]
        C0 --> C2["Robot B"]
        C0 --> C3["Robot C"]
    end

    subgraph HIER["Hierarchical"]
        H0["Site Manager"] --> H1["Zone Manager 1"]
        H0 --> H2["Zone Manager 2"]
        H1 --> H11["Robot A"]
        H1 --> H12["Robot B"]
        H2 --> H21["Robot C"]
        H2 --> H22["Robot D"]
    end

    subgraph DEC["Decentralized"]
        D1["Robot A"] <--> D2["Robot B"]
        D2 <--> D3["Robot C"]
        D1 <--> D3
    end

    subgraph HYB["Hybrid"]
        Y0["Central: task release, global constraints"] --> Y1["Robot A (local negotiation)"]
        Y0 --> Y2["Robot B (local negotiation)"]
        Y1 <--> Y2
    end
```

| Architecture | Strengths | Weaknesses | Typical Use |
| --- | --- | --- | --- |
| **Centralized** | Global view, near-optimal plans, simple consistency, easy monitoring and audit | Single point of failure, communication bottleneck, scaling limits, brittle to network loss | Structured factories, warehouse fleets with reliable networks |
| **Hierarchical** | Scales via decomposition, clear responsibility | Boundary inefficiencies, coordination between zones | Large plants, multi-building sites |
| **Decentralized** | Robust, scalable, local reaction | Harder to guarantee global properties, potential conflicts and duplication, more complex verification | Swarms, degraded-network operation |
| **Hybrid** | Combines global constraints with local agility | Design complexity, potential inconsistency between layers | Most practical industrial deployments |

**Key Points**

- Industrial fleet managers are usually centralized for **task dispatch and traffic reservation** but leave **local obstacle avoidance** and **motion control** to the robot, which is a hybrid design.
- Any architecture must define **what happens when communication is lost**: continue autonomously, hold position, or move to a safe state.

---

### Task Modeling and Decomposition

Before allocation, work must be represented in a form a planner can reason about.

#### Task Representation

A task $\tau_j$ is commonly described by:

- **Requirements**: capabilities/skills, tools, payload, reach, certifications
- **Location(s)**: where it must be performed
- **Duration** (possibly stochastic) and **resource usage** (battery, tool wear)
- **Time windows / deadlines / priorities**
- **Precedence and coupling constraints**: which tasks must precede others, which must be simultaneous
- **Reward/utility/cost**: value of completion

**Example** — Task and robot models as data classes with capability matching:

```python
from dataclasses import dataclass, field
from typing import Optional


@dataclass
class Task:
    task_id: str
    location: tuple                      # (x, y) in map frame
    required_skills: set                 # e.g., {"pick", "vision"}
    duration_s: float
    deadline_s: Optional[float] = None
    priority: int = 1
    predecessors: set = field(default_factory=set)   # task_ids that must finish first
    min_robots: int = 1                  # >1 for multi-robot tasks


@dataclass
class Robot:
    robot_id: str
    position: tuple
    skills: set
    speed_mps: float = 0.8
    battery_pct: float = 100.0
    payload_kg: float = 5.0
    available_at_s: float = 0.0

    def can_do(self, task: Task) -> bool:
        return task.required_skills.issubset(self.skills) and self.battery_pct > 15.0
```

#### Hierarchical Task Decomposition

Complex jobs are decomposed into subtasks organized in structures such as:

- **Task graphs / DAGs**: nodes are tasks, edges are precedence relations
- **Hierarchical Task Networks (HTN)**: compound tasks decompose into alternative methods
- **Behavior trees**: reactive, composable structures suited to execution-time monitoring
- **Petri nets**: model concurrency, resources, and synchronization explicitly
- **AND/OR graphs**: alternative decompositions (e.g., screw vs. clip)

```mermaid
flowchart TD
    JOB["Assemble Housing"] --> T1["Feed Base Plate (AMR)"]
    JOB --> T2["Place Gasket (Arm 1)"]
    JOB --> T3["Place Cover (Arm 2)"]
    JOB --> T4["Fasten 6 Screws (Arm 1 or Human)"]
    JOB --> T5["Inspect (Vision Station)"]
    JOB --> T6["Transport to Packing (AMR)"]
    T1 --> T2
    T2 --> T3
    T3 --> T4
    T4 --> T5
    T5 --> T6
```

#### Human Tasks in the Graph

In HRC, some tasks are best performed by humans (dexterous, judgment-intensive, or variable tasks), and some by robots (repetitive, heavy, precise). The task model should include **human-executable** flags and **human capability/constraint models** (fatigue, skill, ergonomic limits, preferences).

---

### Multi-Robot Task Allocation (MRTA)

#### Problem Formulation

For $n$ robots and $m$ tasks with cost $c_{ij}$ (e.g., travel time plus execution time) for robot $i$ performing task $j$, the **single-task assignment** problem seeks binary variables $x_{ij}$:

$$\min \sum_{i=1}^{n}\sum_{j=1}^{m} c_{ij}\,x_{ij}$$

subject to:

$$\sum_{j} x_{ij} \le 1 \;\; \forall i, \qquad \sum_{i} x_{ij} = 1 \;\; \forall j, \qquad x_{ij} \in \{0,1\}$$

(with appropriate relaxation if $m > n$). This is the **linear assignment problem**, solved optimally by the **Hungarian algorithm** in $O(n^3)$ time.

Objective choices matter:

| Objective | Formula Sketch | Effect |
| --- | --- | --- |
| **MinSum** | $\sum_i \text{cost}_i$ | Minimizes total effort/energy |
| **MinMax (makespan)** | $\min \max_i \text{cost}_i$ | Minimizes completion time of the slowest robot |
| **MinAvg latency** | $\min \frac{1}{m}\sum_j \text{completion}_j$ | Improves average task turnaround |
| **Weighted utility** | $\max \sum u_{ij}x_{ij}$ | Balances priority, deadlines, preferences |
| **Fairness/balance** | Minimize variance in workload | Reduces wear and battery imbalance |

**Example** — Optimal assignment with the Hungarian algorithm (SciPy):

```python
import numpy as np
from scipy.optimize import linear_sum_assignment


def travel_time(a, b, speed):
    return float(np.hypot(a[0] - b[0], a[1] - b[1]) / speed)


def assign(robots, tasks):
    """Returns list of (robot_id, task_id, cost). Infeasible pairs get a large penalty."""
    BIG = 1e6
    cost = np.full((len(robots), len(tasks)), BIG)
    for i, r in enumerate(robots):
        for j, t in enumerate(tasks):
            if r.can_do(t):
                cost[i, j] = travel_time(r.position, t.location, r.speed_mps) + t.duration_s
    rows, cols = linear_sum_assignment(cost)
    return [(robots[i].robot_id, tasks[j].task_id, cost[i, j])
            for i, j in zip(rows, cols) if cost[i, j] < BIG]


robots = [Robot('R1', (0, 0), {'pick', 'vision'}),
          Robot('R2', (10, 0), {'pick'}),
          Robot('R3', (5, 8), {'pick', 'vision', 'screw'})]
tasks = [Task('T1', (2, 1), {'pick'}, 20),
         Task('T2', (9, 2), {'pick', 'vision'}, 30),
         Task('T3', (6, 9), {'screw'}, 25)]

for r, t, c in assign(robots, tasks):
    print(f'{r} -> {t} (cost {c:.1f}s)')
```

**Output** (illustrative)

```text
R1 -> T1 (cost 22.8s)
R2 -> T2 (cost 32.5s)   # only if R2 is capable; otherwise the solver reassigns
R3 -> T3 (cost 26.6s)
```

In the data above R2 lacks the `vision` skill needed for `T2`, so the actual solver output will assign `T2` to a capable robot (`R1` or `R3`) instead; the printed lines are schematic.

#### Time-Extended Assignment and Scheduling

When each robot performs sequences of tasks, the problem resembles the **Vehicle Routing Problem with Time Windows (VRPTW)** and **job-shop scheduling**. A mixed-integer linear program (MILP) formulation minimizing makespan $C_{\max}$ with sequence variables $y_{ijk}$ (robot $k$ performs $j$ right after $i$) and start times $s_j$ includes:

$$\min C_{\max}, \qquad s_j \ge s_i + d_i + \tau_{ij} - M(1 - y_{ijk}), \qquad C_{\max} \ge s_j + d_j$$

where $d_i$ is duration, $\tau_{ij}$ is travel/setup time, and $M$ is a large constant. Precedence constraints are added as $s_j \ge s_i + d_i$ for each edge $(i,j)$ in the task graph.

MILP is tractable for small and medium instances; larger or dynamic problems use metaheuristics (genetic algorithms, simulated annealing, large neighborhood search, tabu search) or constraint programming (e.g., OR-Tools CP-SAT).

**Example** — A small scheduling model with OR-Tools CP-SAT, including precedence and no-overlap constraints per robot:

```python
from ortools.sat.python import cp_model


def schedule(tasks, n_robots, durations, precedences, horizon=1000):
    """tasks: list of ids; durations: dict id->int seconds;
    precedences: list of (before, after). Robots are identical here."""
    m = cp_model.CpModel()
    start, end, assigned = {}, {}, {}
    intervals_per_robot = {k: [] for k in range(n_robots)}

    for t in tasks:
        start[t] = m.NewIntVar(0, horizon, f's_{t}')
        end[t] = m.NewIntVar(0, horizon, f'e_{t}')
        m.Add(end[t] == start[t] + durations[t])
        lits = []
        for k in range(n_robots):
            lit = m.NewBoolVar(f'a_{t}_{k}')
            assigned[(t, k)] = lit
            lits.append(lit)
            iv = m.NewOptionalIntervalVar(start[t], durations[t], end[t], lit, f'i_{t}_{k}')
            intervals_per_robot[k].append(iv)
        m.AddExactlyOne(lits)

    for k in range(n_robots):
        m.AddNoOverlap(intervals_per_robot[k])

    for a, b in precedences:
        m.Add(start[b] >= end[a])

    makespan = m.NewIntVar(0, horizon, 'makespan')
    m.AddMaxEquality(makespan, [end[t] for t in tasks])
    m.Minimize(makespan)

    solver = cp_model.CpSolver()
    solver.parameters.max_time_in_seconds = 10
    status = solver.Solve(m)
    if status not in (cp_model.OPTIMAL, cp_model.FEASIBLE):
        return None

    plan = []
    for t in tasks:
        k = next(k for k in range(n_robots) if solver.Value(assigned[(t, k)]))
        plan.append((t, k, solver.Value(start[t]), solver.Value(end[t])))
    return sorted(plan, key=lambda x: x[2]), solver.Value(makespan)


tasks = ['feed', 'gasket', 'cover', 'screw', 'inspect', 'pack']
dur = {'feed': 20, 'gasket': 30, 'cover': 25, 'screw': 60, 'inspect': 15, 'pack': 20}
prec = [('feed', 'gasket'), ('gasket', 'cover'), ('cover', 'screw'),
        ('screw', 'inspect'), ('inspect', 'pack')]
print(schedule(tasks, 2, dur, prec))
```

Because the example tasks form a strict chain, extra robots cannot shorten the makespan for a single job; parallel benefit appears when *multiple jobs* are scheduled concurrently.

#### Coalition Formation (Multi-Robot Tasks)

For tasks requiring several robots (e.g., carrying a large panel), the system chooses a **coalition** $S \subseteq R$ maximizing net utility:

$$S^{*}(\tau) = \arg\max_{S \subseteq R} \left[ u(S,\tau) - \sum_{i \in S} \text{cost}_i(\tau) \right] \quad \text{s.t. } \text{capabilities}(S) \supseteq \text{requirements}(\tau)$$

Coalition structure generation is NP-hard; practical approaches restrict coalition sizes, use greedy or auction-based heuristics, or precompute compatible teams.

---

### Market-Based and Decentralized Allocation

#### Auction and Contract-Net Approaches

Robots act as bidders, and a task is awarded to the best bid.

```mermaid
sequenceDiagram
    participant M as Manager (auctioneer)
    participant R1 as Robot 1
    participant R2 as Robot 2
    participant R3 as Robot 3

    M->>R1: Announce Task T7 (requirements, deadline)
    M->>R2: Announce Task T7
    M->>R3: Announce Task T7
    R1-->>M: Bid (cost = 34 s)
    R2-->>M: Bid (cost = 21 s)
    R3-->>M: No bid (lacks skill)
    M->>R2: Award Task T7
    R2-->>M: Accept
    R2-->>M: Progress / Completion report
```

Common protocols:

| Protocol | Mechanism | Properties |
| --- | --- | --- |
| **Contract Net Protocol (CNP)** | Announce, bid, award | Simple, widely used; manager is a coordination point |
| **Sequential single-item (SSI) auctions** | Tasks auctioned one at a time; bids include marginal cost given current schedule | Good quality solutions with modest communication; handles time-extended assignment |
| **Combinatorial auctions** | Bids on bundles of tasks | Captures synergies; winner determination is NP-hard |
| **Consensus-Based Bundle Algorithm (CBBA)** | Decentralized bundle building + consensus on winning bids | Convergence guarantees under conditions; conflict-free assignments; needs consistent communication [Unverified: assumptions vary by variant] |
| **Distributed Hungarian / auction algorithm (Bertsekas)** | Iterative price-based bidding | Converges to near-optimal assignment |
| **Threshold-based (response threshold) models** | Robots respond to task stimuli with individual thresholds | Swarm-inspired, minimal communication |
| **Stigmergy** | Indirect coordination via environment marks | Robust; unsuitable when precise guarantees are needed |

The **marginal cost bid** in SSI for adding task $j$ to robot $i$'s current schedule $\sigma_i$ is:

$$b_{ij} = \min_{\text{insertion position } p} \left[ \text{cost}(\sigma_i \oplus_p j) - \text{cost}(\sigma_i) \right]$$

**Example** — SSI auction with cheapest-insertion bidding:

```python
import math


def route_cost(start, stops, speed=1.0):
    pos, total = start, 0.0
    for s in stops:
        total += math.dist(pos, s['loc']) / speed + s['dur']
        pos = s['loc']
    return total


def marginal_bid(robot, task):
    """Cheapest insertion of `task` into robot's current schedule. Returns (bid, position)."""
    base = route_cost(robot['pos'], robot['schedule'], robot['speed'])
    best = (math.inf, None)
    for p in range(len(robot['schedule']) + 1):
        candidate = robot['schedule'][:p] + [task] + robot['schedule'][p:]
        delta = route_cost(robot['pos'], candidate, robot['speed']) - base
        best = min(best, (delta, p))
    return best


def ssi_allocate(robots, tasks):
    unallocated = list(tasks)
    while unallocated:
        best = (math.inf, None, None, None)     # bid, robot_idx, task_idx, insert_pos
        for ti, t in enumerate(unallocated):
            for ri, r in enumerate(robots):
                if not t['skills'] <= r['skills']:
                    continue
                bid, pos = marginal_bid(r, t)
                if bid < best[0]:
                    best = (bid, ri, ti, pos)
        if best[1] is None:
            break                                 # remaining tasks are infeasible
        _, ri, ti, pos = best
        robots[ri]['schedule'].insert(pos, unallocated.pop(ti))
    return robots, unallocated
```

**Key Points**

- Auctions tolerate dynamic task arrival (new tasks can be auctioned at any time) and robot failure (unfinished tasks are re-auctioned).
- Bid computation should include **battery state, tool state, current commitments, and human proximity/risk penalties**, not just distance.
- Auctions need **timeouts and tie-breaking rules** to avoid stalls and oscillation.

---

### Task Sharing Between Humans and Robots

Human teammates change the coordination problem: their behavior is less predictable, their preferences matter, and their well-being (ergonomics, workload, trust) is an explicit objective.

#### Allocation Criteria

| Criterion | Human Strengths | Robot Strengths |
| --- | --- | --- |
| Dexterity and adaptability | Fine, variable, unstructured manipulation | Consistent, repeatable motions |
| Precision and repeatability | Moderate | High |
| Strength and endurance | Limited, fatigue | High (within payload), no fatigue |
| Perception and judgment | Contextual reasoning, exception handling | Precise measurement, consistent inspection (task-specific) |
| Hazard exposure | Should be minimized | Suitable for dirty, dangerous, dull tasks |
| Speed for repeated operations | Variable | Consistent |
| Learning and flexibility | Fast learning of new variants | Requires reprogramming or retraining |

Static allocation ("Fitts list"-style comparisons) is a starting point; **dynamic allocation** adapts to current state (operator fatigue, workload, skill, queue lengths).

#### Formulating Human-Robot Allocation

Include human-specific terms in the objective, such as ergonomic cost $E_h$ and idle-time penalty:

$$\min \; \alpha \, C_{\text{makespan}} + \beta \sum_{h} E_h + \gamma \sum_{h} I_h + \delta \, R_{\text{risk}}$$

where $E_h$ is the ergonomic load (e.g., RULA/REBA-derived score or cumulative load), $I_h$ is human idle time, and $R_{\text{risk}}$ penalizes allocations that put humans and robots in shared space at high speeds. Weights $\alpha,\beta,\gamma,\delta$ reflect organizational priorities and must be set with operator input. [Inference] Weight selection is application-specific and typically tuned through simulation and pilot studies.

**Example** — Ergonomics-aware allocation via cost augmentation:

```python
def augmented_cost(base_time_s, agent, task, weights):
    """agent: dict with 'type' ('human'|'robot'), 'fatigue' (0..1), 'ergo_load' per task type.
    Adds penalties so the assignment solver accounts for human factors."""
    cost = weights['time'] * base_time_s
    if agent['type'] == 'human':
        cost += weights['ergo'] * task.get('ergo_score', 0.0)
        cost += weights['fatigue'] * agent['fatigue'] * base_time_s
        if task.get('hazardous', False):
            cost += weights['hazard'] * 100.0      # strongly discourage
    else:
        if task.get('requires_dexterity', False):
            cost += weights['dexterity_penalty']
    return cost
```

#### Roles and Interaction Patterns

| Pattern | Description | Coordination Requirement |
| --- | --- | --- |
| **Coexistence** | Shared space, separate tasks | Zone/traffic management |
| **Synchronized** | Same workspace at different times | Scheduling and handshakes |
| **Cooperation** | Shared workpiece, separate steps | Precedence and state sharing |
| **Collaboration** | Simultaneous joint action (e.g., co-carrying, hand guiding) | Tight sensing, compliance, intent estimation |
| **Supervisory** | Human oversees several robots | Attention management, exception handling |
| **Assistive / on-demand** | Robot brings tools or parts when requested | Intent recognition, request handling |

#### Supporting Human Factors

- **Legibility and predictability**: Robot intentions should be communicated (lights, displays, AR overlays, consistent motion).
- **Transparency of task assignment**: Operators should understand why work is assigned to them or to a robot.
- **Overrides and negotiation**: Allow humans to swap, decline, or defer tasks within defined bounds.
- **Workload monitoring**: Adjust the workload distribution using measures such as task queue length, cycle-time trends, or (with appropriate consent and privacy safeguards) physiological indicators.
- **Trust calibration**: Provide feedback on robot reliability so humans neither over-trust nor under-trust.

---

### Coordination of Motion and Space

Even after tasks are allocated, robots must move without collisions or deadlocks.

#### Multi-Robot Path Planning

**Multi-Agent Path Finding (MAPF)** computes collision-free paths for multiple agents on a graph or grid. Optimal MAPF (minimizing sum-of-costs or makespan) is NP-hard.

| Algorithm | Approach | Notes |
| --- | --- | --- |
| **Prioritized planning** | Plan robots in priority order; later robots treat earlier paths as moving obstacles | Fast, incomplete; sensitive to priority order |
| **Conflict-Based Search (CBS)** | Two-level search resolving conflicts through constraints | Optimal; scales to moderate team sizes; many variants (e.g., ECBS for bounded suboptimality) |
| **Cooperative A* (WHCA*)** | Reservation table over space-time; windowed | Practical for dynamic settings |
| **M*, ICTS, SAT/ILP formulations** | Alternative optimal approaches | Varying scalability |
| **Velocity obstacles (VO, RVO, ORCA)** | Reactive avoidance in velocity space with reciprocal assumption | Decentralized, local, no global guarantees |
| **Control Barrier Functions (CBFs)** | Constrained control to enforce safety sets | Formal safety under model assumptions |
| **Lane-based / roadmap traffic control** | Predefined directed graph with reservations | Common in commercial AMR fleets; predictable |

**Conflict types** in space-time planning:

- **Vertex conflict**: two robots occupy the same node at the same time
- **Edge (swap) conflict**: two robots traverse the same edge in opposite directions simultaneously
- **Following/clearance conflict**: robots too close for safe stopping distance
- **Footprint conflict**: oversized geometry (arms, payloads) overlaps

For a continuous-space pair of robots with radii $r_1, r_2$, positions $p_1(t), p_2(t)$, the collision-free condition is:

$$\lVert p_1(t) - p_2(t) \rVert \ge r_1 + r_2 + d_{\text{safety}} \quad \forall t$$

where $d_{\text{safety}}$ accounts for stopping distance, localization error, and communication latency.

**Example** — A space-time reservation table for roadmap-based traffic control (simplified):

```python
from collections import defaultdict


class ReservationTable:
    """Reserves (node, time_slot) and (edge, time_slot) to avoid vertex and swap conflicts."""

    def __init__(self, slot_s=1.0):
        self.slot_s = slot_s
        self.node_res = defaultdict(set)     # (node, slot) -> {robot_id}
        self.edge_res = defaultdict(set)     # ((a, b), slot) -> {robot_id}

    def _slot(self, t):
        return int(t / self.slot_s)

    def is_free(self, robot_id, a, b, t_start, t_end):
        for s in range(self._slot(t_start), self._slot(t_end) + 1):
            if any(r != robot_id for r in self.node_res[(b, s)]):
                return False
            if any(r != robot_id for r in self.edge_res[((b, a), s)]):   # opposite direction (swap)
                return False
        return True

    def reserve(self, robot_id, a, b, t_start, t_end):
        for s in range(self._slot(t_start), self._slot(t_end) + 1):
            self.node_res[(b, s)].add(robot_id)
            self.edge_res[((a, b), s)].add(robot_id)

    def release_robot(self, robot_id):
        for table in (self.node_res, self.edge_res):
            for key in list(table):
                table[key].discard(robot_id)
```

#### Deadlock and Livelock

**Deadlock** occurs when robots wait on each other cyclically (e.g., in a narrow corridor, or four robots at an intersection). Typical prevention and resolution strategies:

- **Resource reservation with ordered acquisition** (avoids circular wait)
- **Deadlock detection via wait-for graph** and re-planning of one participant
- **Priority rules and right-of-way policies** (with fairness/aging to avoid starvation)
- **Pass-through zones** (passing bays) and one-way corridors
- **Timeout-and-retreat behaviors** with randomization to break symmetry (mitigates livelock)
- **Human-in-the-loop resolution** for unresolved cases, with clear alerts

A wait-for graph $G = (V, E)$ with an edge $(i \to j)$ when robot $i$ waits for a resource held by robot $j$ has a deadlock iff it contains a cycle.

**Example** — Detecting a deadlock cycle in the wait-for graph:

```python
def find_deadlock(wait_for):
    """wait_for: dict robot_id -> robot_id it is waiting on (or None).
    Returns a list of robot_ids in a cycle, or None."""
    visited = set()
    for start in wait_for:
        path, node = [], start
        while node is not None and node not in visited:
            visited.add(node)
            path.append(node)
            node = wait_for.get(node)
            if node in path:
                return path[path.index(node):]
    return None


print(find_deadlock({'R1': 'R2', 'R2': 'R3', 'R3': 'R1', 'R4': None}))
```

**Output**

```text
['R1', 'R2', 'R3']
```

#### Shared Workspace Coordination for Fixed Cobots

For multiple fixed arms sharing a workspace:

- **Zone interlocks**: mutual-exclusion regions with request/grant protocols (analogous to mutexes)
- **Time-multiplexed access**: schedule arms so they never occupy the shared volume simultaneously
- **Collision checking with swept volumes** in a shared planning scene
- **Coordinated trajectory planning**: plan in the composite configuration space, or use decoupled planning with priorities and time scaling
- **Workspace partitioning**: static division of the workspace with overlap handled by interlocks

Composite configuration-space planning has dimension equal to the sum of all arms' degrees of freedom, so decoupled approaches (priority planning, velocity tuning along fixed paths) are often more practical.

---

### Cooperative Manipulation

**Cooperative (multi-arm or multi-robot) manipulation** involves two or more robots grasping or supporting one object simultaneously.

#### Kinematic and Force Coupling

For $N$ robots rigidly grasping a shared object, the object twist $\dot{x}_o$ relates to each end-effector twist through the grasp map:

$$\dot{x}_{e,i} = G_i^{T}\,\dot{x}_o$$

and the net wrench on the object from contact wrenches $w_i$ is:

$$w_o = \sum_{i=1}^{N} G_i\, w_i$$

Closed kinematic chains create **internal forces** (squeezing forces that do not contribute to object motion). Decomposing the wrenches into motion-inducing and internal components helps control:

$$w_i = w_i^{\text{motion}} + w_i^{\text{internal}}, \qquad \sum_i G_i\, w_i^{\text{internal}} = 0$$

Poor management of internal forces causes excessive stress on the object and joints, or loss of grasp.

#### Control Strategies

| Strategy | Description | Notes |
| --- | --- | --- |
| **Master-slave (leader-follower)** | One robot commands, others follow using measured motion or force | Simple; depends on leader accuracy; follower compliance needed |
| **Centralized coordinated control** | A single controller computes commands for all arms | Tight coordination; requires synchronized real-time control |
| **Decentralized compliant control** | Each robot uses impedance control relative to a shared object frame | Robust to modeling errors; requires force sensing |
| **Object-centered impedance control** | Impedance defined for the object, mapped to robots | Natural for shared payloads |
| **Human-leader co-carrying** | Human leads; robots follow via admittance/force sensing | Intuitive interaction; requires intent estimation and safety limits |

Object-centered impedance behavior is expressed as:

$$M_o(\ddot{x}_o - \ddot{x}_d) + D_o(\dot{x}_o - \dot{x}_d) + K_o(x_o - x_d) = w_{\text{ext}}$$

with the total commanded wrench distributed among robots by a **load-sharing** rule (e.g., pseudoinverse of the grasp matrix with weights reflecting robot capacity):

$$w_{\text{cmd}} = G^{\dagger}_{W}\,w_o + \left(I - G^{\dagger}_{W}G\right)w_{\text{internal}}$$

**Example** — Load sharing proportional to payload capacity (static, simplified):

```python
import numpy as np


def share_load(total_wrench, capacities):
    """Distribute a total wrench across robots proportionally to capacity.
    Assumes the same reference frame and ignores internal-force optimization."""
    caps = np.asarray(capacities, dtype=float)
    weights = caps / caps.sum()
    return [weights[i] * np.asarray(total_wrench) for i in range(len(caps))]


w_total = [0.0, 0.0, -98.1, 0, 0, 0]   # 10 kg object weight in N (force z), torques zero
print(share_load(w_total, capacities=[10.0, 15.0]))
```

#### Multi-Robot Handover and Handoff

Task sharing frequently involves transferring an object between robots (or between a robot and a human):

1. **Rendezvous**: agree on a time and place (or a moving rendezvous for AMRs)
2. **Approach and alignment**: both parties reach a compatible pose
3. **Grasp transfer**: the receiver closes on the object before the giver releases (overlap phase)
4. **Verification**: force/tactile sensing confirms load transfer
5. **Release and retreat**

A state machine with explicit confirmations avoids dropped objects:

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Approach: handover_requested
    Approach --> Aligned: both_at_rendezvous
    Aligned --> ReceiverGrasp: receiver_ready
    ReceiverGrasp --> LoadTransfer: receiver_grasp_confirmed
    LoadTransfer --> GiverRelease: load_share_above_threshold
    GiverRelease --> Retreat: giver_open_confirmed
    Retreat --> Idle: both_clear
    Approach --> Abort: timeout_or_fault
    Aligned --> Abort: timeout_or_fault
    ReceiverGrasp --> Abort: grasp_failed
    LoadTransfer --> Abort: slip_detected
    Abort --> Idle: safe_state_reached
```

---

### Communication and Information Sharing

#### Communication Topologies and Technologies

| Layer | Options | Considerations |
| --- | --- | --- |
| **Physical/network** | Wired Ethernet, Wi-Fi 6/6E, private 5G/LTE, mesh radio | Roaming latency, coverage holes, interference, determinism |
| **Middleware** | ROS 2/DDS, MQTT, AMQP, gRPC, OPC UA PubSub, VDA 5050 (MQTT-based) | QoS, discovery, security, scalability |
| **Time synchronization** | NTP, PTP (IEEE 1588/802.1AS) | Required for consistent timestamps and reservations |
| **Semantics/interoperability** | Common task/skill ontologies, OPC UA information models, MassRobotics interoperability standard | Enables heterogeneous, multi-vendor fleets [Unverified: adoption varies] |

#### What to Share

| Data | Purpose | Update Rate |
| --- | --- | --- |
| Robot state (pose, velocity, battery, mode) | Fleet awareness, allocation, traffic | 1-10 Hz typical for fleet level |
| Planned trajectory/reserved path | Conflict avoidance | On change |
| Task status and progress | Re-allocation, human supervision | Event-driven |
| Perception results (obstacles, humans) | Shared situational awareness | Event/periodic |
| Map updates | Consistency of world model | On change |
| Faults and health | Fault handling, maintenance | Event-driven |
| Human state/intent (where available and permitted) | Adaptive coordination | Varies; privacy considerations |

#### Resilience to Communication Failure

- **Local autonomy fallback**: robots continue safe local behavior (stop, park, or execute the committed segment) when contact is lost.
- **Leases and timeouts** on reservations and task ownership: if a robot stops reporting, its reservations expire and tasks are re-allocated.
- **Idempotent commands and sequence numbers** to handle retransmission and reordering.
- **State reconciliation** after reconnection (compare local and central views, resolve conflicts).
- **Bandwidth management**: compress and prioritize; avoid streaming raw sensor data over the fleet network.

**Example** — Lease-based task ownership with heartbeats:

```python
import time


class TaskLeaseManager:
    """Central manager that expires a robot's task lease if heartbeats stop."""

    def __init__(self, lease_s=5.0):
        self.lease_s = lease_s
        self.leases = {}          # task_id -> (robot_id, expires_at)
        self.last_seen = {}       # robot_id -> timestamp

    def grant(self, task_id, robot_id):
        self.leases[task_id] = (robot_id, time.monotonic() + self.lease_s)

    def heartbeat(self, robot_id):
        now = time.monotonic()
        self.last_seen[robot_id] = now
        for tid, (rid, _) in list(self.leases.items()):
            if rid == robot_id:
                self.leases[tid] = (rid, now + self.lease_s)

    def expired_tasks(self):
        now = time.monotonic()
        return [tid for tid, (_, exp) in self.leases.items() if exp < now]

    def reclaim(self):
        expired = self.expired_tasks()
        for tid in expired:
            del self.leases[tid]
        return expired            # caller re-allocates these tasks
```

---

### Execution Monitoring, Re-planning, and Fault Tolerance

Plans degrade as reality diverges: tasks take longer, robots fail, humans intervene, parts arrive late.

#### Monitoring and Triggers

| Trigger | Response |
| --- | --- |
| Task failure (grasp failed, tool fault) | Retry, re-allocate to another robot or human, escalate |
| Robot failure or communication loss | Reclaim leased tasks, re-plan routes, isolate failed robot |
| Battery low | Reassign remaining tasks, schedule charging, maintain coverage |
| New high-priority task | Preempt or insert with minimal disruption |
| Delay accumulation | Re-optimize schedule, rebalance |
| Human intervention or availability change | Adapt allocations, pause affected tasks |
| Blockage (obstacle, person in corridor) | Re-route, wait with timeout, notify |

#### Re-planning Strategies

- **Event-driven repair**: local modifications (swap a few tasks) to preserve stability.
- **Rolling horizon**: re-optimize the near-term schedule periodically with a fixed lookahead.
- **Full re-plan**: used when disruption is large; costs computation and may cause confusing behavior changes.
- **Plan stability penalties**: include a cost for changing existing assignments to avoid thrashing (robots flipping targets), which is confusing to human coworkers.

The re-planning objective can incorporate a change penalty:

$$\min \; J(\text{new plan}) + \lambda \sum_{j} \mathbb{1}\left[\text{assign}_{\text{new}}(j) \ne \text{assign}_{\text{old}}(j)\right]$$

#### Fault Tolerance Patterns

| Pattern | Description |
| --- | --- |
| **Redundancy** | Spare robots or overlapping capabilities |
| **Graceful degradation** | Reduce throughput rather than stopping the whole system |
| **Health-aware allocation** | Avoid assigning demanding tasks to robots with degraded health |
| **Watchdogs and heartbeats** | Detect hung processes or lost links |
| **Supervisor trees** | Hierarchical restart and escalation policies |
| **Safe-state design** | Each robot has a defined safe fallback (stop, park, retract arm) |
| **Cascading-failure containment** | Limit how one robot's failure blocks corridors or resources (e.g., tow/recovery procedures, bypass routes) |

---

### Safety in Multi-Robot and Human-Robot Teams

#### Layered Safety Concept

```mermaid
flowchart TB
    L4["Layer 4: Coordination Software (allocation, scheduling, fleet traffic) - NOT safety-rated"]
    L3["Layer 3: Robot-Level Planning and Avoidance (local planner, VO/CBF) - NOT safety-rated"]
    L2["Layer 2: Robot-Level Safety Functions (safety scanners, speed/separation, safe stop) - safety-rated"]
    L1["Layer 1: Hardwired Safety (E-stop, STO, brakes, safety PLC) - safety-rated"]
    L4 --> L3 --> L2 --> L1
    L1 -. "overrides all layers" .-> L4
```

**Key Principles**

- **Independence**: Coordination and planning software should not be in the safety-critical path. Safety functions (protective stops, speed limits, safeguarded zones) execute in certified hardware or safety-rated controllers.
- **Assume coordination will fail**: Design each robot so that a wrong, delayed, or missing command from the coordinator cannot create a hazard by itself.
- **Emergent hazards**: Interactions between robots (e.g., one robot's stop causing another to be trapped, or robots herding a human into a confined space) are not covered by individual robot certifications and must be examined in the system-level risk assessment.
- **Shared e-stop domains**: Define whether an e-stop on one robot stops only that robot, a zone, or the entire fleet, and make the scope obvious to workers.
- **Human-aware speed and zoning**: Reduce speed and increase clearances near people; use **zone-based rules** (e.g., pedestrian areas, mixed-traffic aisles, robot-only lanes).
- **Multi-robot stopping distances**: Following-distance rules must account for both robots' stopping distances and communication latency.

For two robots in following formation with speeds $v_1$ (leader) and $v_2$ (follower), the minimum safe gap under worst-case leader emergency stop is approximately:

$$d_{\min} \ge v_2 t_{r} + \frac{v_2^2}{2 a_2} - \frac{v_1^2}{2 a_1} + d_{\text{margin}}$$

where $t_r$ is the follower's reaction time, $a_1, a_2$ are achievable decelerations, and $d_{\text{margin}}$ covers localization and sensing error. Conservative designs assume the leader can stop nearly instantaneously (a collision or fixed obstacle), setting the second term to zero.

#### Standards and Compliance Context

| Standard | Relevance |
| --- | --- |
| ISO 10218-1/-2 | Industrial robots and robot systems (multi-robot cells are covered as robot systems) |
| ISO/TS 15066 | Collaborative operation |
| ISO 3691-4 | Driverless industrial trucks |
| ANSI/RIA R15.08 | Industrial mobile robots |
| ISO 13849-1 / IEC 62061 | Functional safety of control systems |
| IEC 61508 | Functional safety of E/E/PE systems |
| ISO 12100 | Risk assessment |
| IEC 62443 | Industrial cybersecurity |
| VDA 5050 | Communication interface between AGV/AMR fleets and master control (interoperability, not safety) |

Standards are revised; verify current editions and applicability. [Unverified]

---

### Fleet Management Systems (FMS) and Interoperability

A fleet management system typically includes:

| Module | Function |
| --- | --- |
| **Order/mission management** | Receives jobs from MES/WMS, decomposes into robot missions |
| **Task allocation and scheduling** | Assigns missions considering robot state, capabilities, priorities |
| **Traffic management** | Reserves paths, manages intersections, deadlock avoidance |
| **Map and zone management** | Maintains maps, speed zones, no-go areas, charging areas |
| **Charging and maintenance management** | Schedules charging, tracks health and service intervals |
| **Infrastructure integration** | Doors, elevators, conveyors, machines (via PLC/OPC UA) |
| **Monitoring and analytics** | KPIs, alarms, logs, replay |
| **Human interfaces** | Dashboards, mobile apps, worker terminals, AR |
| **Open APIs** | Integration with enterprise systems and third-party robots |

**VDA 5050** defines an MQTT/JSON interface between a master controller and AGVs/AMRs (orders, instant actions, states, visualization, connection). It supports multi-vendor fleets under a common master control. [Unverified] Coverage of manipulation-specific actions relies on custom or extended action types.

```mermaid
flowchart LR
    MES["MES / WMS / ERP"] --> FMS["Fleet Management (allocation, traffic, charging)"]
    FMS -->|"orders (MQTT/JSON)"| V1["Vendor A AMR"]
    FMS -->|"orders (MQTT/JSON)"| V2["Vendor B Mobile Manipulator"]
    FMS -->|"OPC UA / I/O"| INF["Doors, Elevators, Machines"]
    V1 -->|"state, errors, battery"| FMS
    V2 -->|"state, errors, battery"| FMS
    FMS --> UI["Operator Dashboard / Alerts"]
    UI --> FMS
```

**Example** — A simple capability-aware dispatcher selecting a robot by weighted score (illustrative logic used inside a fleet manager):

```python
def score_robot_for_task(robot, task, weights=None):
    w = weights or {'eta': 1.0, 'battery': 0.5, 'load_balance': 0.3, 'human_proximity': 2.0}
    if not task.required_skills <= robot.skills:
        return float('inf')
    eta = robot.eta_to(task.location)                    # seconds; method assumed
    battery_penalty = max(0.0, 40.0 - robot.battery_pct) # penalize low battery
    load = robot.completed_tasks_last_hour               # attribute assumed
    human_risk = task.human_proximity_risk               # 0..1; attribute assumed
    return (w['eta'] * eta + w['battery'] * battery_penalty
            + w['load_balance'] * load + w['human_proximity'] * 100.0 * human_risk)


def dispatch(robots, task):
    scored = [(score_robot_for_task(r, task), r) for r in robots if r.is_available()]
    scored = [x for x in scored if x[0] != float('inf')]
    return min(scored, key=lambda x: x[0])[1] if scored else None
```

---

### ROS 2 Patterns for Multi-Robot Systems

| Concern | Common Approach |
| --- | --- |
| **Namespacing** | Each robot runs under its own namespace (`/robot1/...`), with remapped topics and TF frames prefixed by robot ID |
| **Discovery isolation** | `ROS_DOMAIN_ID`, DDS partitions, or Discovery Server to limit traffic and control visibility |
| **Cross-robot data** | Selected topics bridged to a fleet-level namespace (e.g., via `topic_tools`, Zenoh bridge, or custom bridges) |
| **Multi-robot TF** | Separate TF trees per robot connected to a shared `map` frame via localization |
| **Actions for tasks** | Task allocation via ROS 2 actions, with feedback for progress |
| **Behavior trees** | Per-robot BT (BehaviorTree.CPP) with blackboard entries fed by fleet-level assignments |
| **Fleet adapters** | Open-RMF provides a framework for interoperable robot fleets, traffic scheduling, and infrastructure integration [Unverified: features depend on version] |
| **Discovery scaling** | DDS multicast discovery scales poorly on Wi-Fi; unicast discovery, Discovery Server, or Zenoh-based approaches are commonly used |

**Example** — Launching multiple robots with namespaces and TF prefixes (ROS 2 launch, Python):

```python
from launch import LaunchDescription
from launch.actions import GroupAction
from launch_ros.actions import Node, PushRosNamespace


def robot_group(name, x, y):
    return GroupAction([
        PushRosNamespace(name),
        Node(package='robot_state_publisher', executable='robot_state_publisher',
             parameters=[{'frame_prefix': f'{name}/', 'use_sim_time': True}]),
        Node(package='nav2_bringup', executable='navigation_launch',   # illustrative
             parameters=[{'use_sim_time': True}]),
        Node(package='fleet_agent', executable='task_executor',        # project-specific
             parameters=[{'robot_id': name, 'initial_x': x, 'initial_y': y}]),
    ])


def generate_launch_description():
    return LaunchDescription([
        robot_group('amr1', 0.0, 0.0),
        robot_group('amr2', 2.0, 0.0),
        robot_group('cobot_mm1', 4.0, 1.0),
    ])
```

**Example** — A simple task-assignment message flow using a ROS 2 topic for fleet-level assignments (conceptual node subscribing to its own assignments):

```python
import rclpy
from rclpy.node import Node
from std_msgs.msg import String
import json


class TaskExecutor(Node):
    def __init__(self):
        super().__init__('task_executor')
        self.declare_parameter('robot_id', 'amr1')
        self.robot_id = self.get_parameter('robot_id').value
        self.sub = self.create_subscription(String, '/fleet/assignments', self.on_assignment, 10)
        self.status_pub = self.create_publisher(String, '/fleet/status', 10)

    def on_assignment(self, msg):
        a = json.loads(msg.data)
        if a.get('robot_id') != self.robot_id:
            return
        self.get_logger().info(f'Accepted task {a["task_id"]}')
        self.publish_status(a['task_id'], 'accepted')
        # ... trigger behavior tree / action clients ...

    def publish_status(self, task_id, state):
        self.status_pub.publish(String(data=json.dumps(
            {'robot_id': self.robot_id, 'task_id': task_id, 'state': state})))
```

---

### Learning-Based and Emerging Approaches

| Approach | Description | Considerations |
| --- | --- | --- |
| **Multi-agent reinforcement learning (MARL)** | Policies learned for cooperation/competition among agents (centralized training, decentralized execution) | Sample efficiency, non-stationarity, sim-to-real gap, limited safety guarantees |
| **Graph neural networks (GNNs) for coordination** | Learn communication and decision policies over robot graphs | Scalability benefits; validation burden |
| **Learned heuristics for MAPF/MRTA** | Neural networks guide search or predict good assignments | Combine with classical solvers for guarantees |
| **Transformer-based / attention allocation models** | Learn allocation policies from solver data | Generalization to unseen scenarios |
| **LLM-based task planning and delegation** | Language models decompose goals and assign subtasks | [Speculation] Reliability, grounding, and safety guarantees are limited; use with validation and constraint checking |
| **Digital-twin-driven optimization** | Simulate fleet behavior to tune policies and rules | Fidelity limits; ensure validation on real operations |
| **Human-in-the-loop optimization** | Incorporate operator feedback into allocation and traffic rules | Requires interfaces and trust |
| **Swarm and bio-inspired methods** | Ant/bee/stigmergy-inspired algorithms | Robust and simple; less predictable for strict industrial guarantees |
| **Formal methods and temporal logic planning** | Specify team missions in LTL/STL; synthesize plans with guarantees | Scalability limits; specification effort |

[Inference] In current industrial practice, classical optimization (assignment, scheduling, MAPF variants) plus rule-based traffic management dominates, with learning-based components more common in research prototypes and as advisory or heuristic layers.

---

### Metrics and Evaluation

| Metric | Definition | Insight |
| --- | --- | --- |
| **Makespan** | Time to complete all tasks | Overall throughput |
| **Throughput** | Tasks or units per hour | Production capacity |
| **Average task latency** | Mean time from task arrival to completion | Responsiveness |
| **Robot utilization** | Fraction of time doing productive work | Fleet sizing, efficiency |
| **Idle/waiting time (robots and humans)** | Time spent waiting for others | Coordination quality |
| **Travel distance / energy per task** | Efficiency | Cost and battery life |
| **Deadlock/interference rate** | Occurrences per hour | Traffic-management quality |
| **Allocation stability** | Frequency of reassignments | Predictability |
| **Human workload/ergonomic exposure** | Cumulative ergonomic scores | Well-being |
| **Human-perceived fluency and trust** | Surveys, fluency metrics, NASA-TLX | HRC quality |
| **Fault recovery time** | Time to resume normal operation after failure | Resilience |
| **Scalability** | Performance vs. fleet size | Growth planning |
| **Communication load** | Messages/bandwidth per robot | Network dimensioning |

Robot utilization can be computed as:

$$U_i = \frac{T_{\text{busy},i}}{T_{\text{total}}}, \qquad \bar{U} = \frac{1}{n}\sum_{i=1}^{n} U_i$$

and a simple **workload-balance index** as the coefficient of variation of utilizations:

$$\text{CV} = \frac{\sigma_U}{\bar{U}}$$

Lower CV indicates more balanced workload. Fleet sizing can start from an offered-load estimate: if tasks arrive at rate $\lambda$ (tasks/hour) with mean service time $\bar{s}$ (hours, including travel), then the minimum number of robots required is approximately:

$$n_{\min} \approx \left\lceil \frac{\lambda \bar{s}}{\rho_{\text{target}}} \right\rceil$$

where $\rho_{\text{target}}$ is the target utilization (e.g., 0.7-0.85 to leave slack for variability, charging, and congestion). Queueing models (M/M/c, M/G/c) and discrete-event simulation refine this estimate.

**Example** — Fleet sizing estimate:

```python
import math


def min_fleet_size(arrival_rate_per_h, mean_service_min, target_util=0.75, charging_overhead=0.12):
    s_h = mean_service_min / 60.0
    effective_util = target_util * (1.0 - charging_overhead)
    return math.ceil(arrival_rate_per_h * s_h / effective_util)


print(min_fleet_size(arrival_rate_per_h=90, mean_service_min=6.5))
```

**Output**

```text
9
```

---

### Simulation and Testing

| Method | Purpose |
| --- | --- |
| **Discrete-event simulation (DES)** | Throughput, fleet sizing, scheduling policies (AnyLogic, Simio, FlexSim, SimPy) |
| **Physics/robotics simulation** | Multi-robot navigation, manipulation, sensor behavior (Gazebo, Isaac Sim, Webots) |
| **Traffic/MAPF simulators** | Evaluate conflict resolution and deadlock behavior at scale |
| **Digital twin of the facility** | Layout, routes, infrastructure integration testing |
| **Hardware-in-the-loop** | Real robot controllers or fleet software with simulated environments |
| **Scenario libraries** | Reproducible edge cases: blocked aisles, robot failure, network partitions, sudden human presence |
| **Monte Carlo and stress testing** | Randomized task arrivals, failures, and delays |
| **Regression tests with recorded logs** | Replay real events against new coordination software versions |
| **Small-scale physical trials** | Validate assumptions before scaling |

**Example** — A minimal discrete-event simulation of a robot fleet servicing random task arrivals with SimPy:

```python
import random
import simpy


def robot(env, name, queue, stats):
    while True:
        task = yield queue.get()
        wait = env.now - task['t_arrive']
        service = random.expovariate(1 / task['mean_service'])
        yield env.timeout(service)
        stats['waits'].append(wait)
        stats['busy'][name] += service


def arrivals(env, queue, rate_per_min, mean_service):
    while True:
        yield env.timeout(random.expovariate(rate_per_min))
        yield queue.put({'t_arrive': env.now, 'mean_service': mean_service})


def run(n_robots=8, rate_per_min=1.5, mean_service=6.0, sim_minutes=480, seed=1):
    random.seed(seed)
    env = simpy.Environment()
    queue = simpy.Store(env)
    stats = {'waits': [], 'busy': {f'R{i}': 0.0 for i in range(n_robots)}}
    for i in range(n_robots):
        env.process(robot(env, f'R{i}', queue, stats))
    env.process(arrivals(env, queue, rate_per_min, mean_service))
    env.run(until=sim_minutes)
    util = sum(stats['busy'].values()) / (n_robots * sim_minutes)
    mean_wait = sum(stats['waits']) / max(1, len(stats['waits']))
    return {'utilization': round(util, 3), 'mean_wait_min': round(mean_wait, 2),
            'tasks_done': len(stats['waits'])}


print(run())
```

The simulation ignores travel congestion and deadlocks; higher-fidelity models add roadmap traffic, charging, breakdowns, and human interaction.

---

### Implementation Blueprint

A pragmatic path to a multi-robot task-sharing system for a mixed AMR/cobot/human cell:

1. **Model the work**: Build a task graph with skills, durations, precedence, and human-executable flags.
2. **Model the resources**: Robot capabilities, tools, stations, buffers, charging points, zones.
3. **Choose architecture**: Typically a centralized allocator/scheduler with robot-level autonomy for navigation and manipulation (hybrid).
4. **Select algorithms**: Hungarian or SSI for dynamic allocation; CP-SAT/MILP for scheduled planning; reservation-based traffic control or CBS variants for path coordination.
5. **Define interfaces**: Standardize mission/task APIs (e.g., VDA 5050 with extended actions, ROS 2 actions, OPC UA methods) and the state each robot must report.
6. **Define coordination policies**: Priorities, right-of-way, preemption, human-aware zones, e-stop scopes.
7. **Add monitoring and re-planning**: Leases, heartbeats, failure handlers, plan-stability penalties.
8. **Integrate human interaction**: Task visibility, override mechanisms, ergonomic and workload models, intent signals.
9. **Integrate safety**: Independent safety-rated layers, zone rules, mode-based limits, system-level risk assessment.
10. **Simulate and stress-test**: DES for throughput, robotics simulation for interaction, fault-injection for resilience.
11. **Pilot with a small fleet**: Measure KPIs, tune weights, gather operator feedback.
12. **Scale gradually**: Monitor congestion, communication load, and allocation stability; revisit architecture if scaling limits appear.
13. **Operate and improve**: Log everything, analyze bottlenecks and interventions, and update policies under change control.

```mermaid
flowchart TD
    A["Orders / Jobs"] --> B["Task Decomposition (task graph)"]
    B --> C["Allocation and Scheduling (Hungarian / SSI / CP-SAT)"]
    C --> D["Traffic and Resource Reservation"]
    D --> E["Robot-Level Execution (navigation, manipulation skills)"]
    E --> F["Monitoring (status, leases, health)"]
    F -->|"disruption"| G["Re-planning / Re-allocation"]
    G --> C
    F -->|"normal"| H["KPI Logging and Analytics"]
    H --> I["Policy Tuning (weights, priorities, fleet size)"]
    I --> C
    J["Independent Safety Layer"] -. "always active" .-> E
    K["Human Interfaces and Overrides"] <--> C
    K <--> F
```

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Optimizing only for throughput | Human workload spikes, unsafe densities, brittle plans | Multi-objective cost with human factors and robustness margins |
| Ignoring travel congestion in allocation | Plans that look optimal but produce traffic jams | Include congestion estimates or coordinate allocation with traffic management |
| Thrashing (frequent re-assignment) | Confusing behavior, wasted motion, loss of human trust | Change penalties, hysteresis, commitment horizons |
| Deadlocks in narrow corridors/intersections | Fleet stoppages | Reservation protocols, one-way rules, passing bays, detection and recovery |
| Central single point of failure | Total halt on server/network failure | Redundant servers, local fallback behavior, leases |
| Wi-Fi roaming or DDS discovery storms | Latency spikes, dropped data | Network design, discovery server/unicast, QoS tuning, bandwidth budgets |
| Inconsistent world models between robots | Conflicting plans, collisions | Shared map versioning, timestamped updates, reconciliation |
| Assuming homogeneous behavior in heterogeneous fleets | Conflicts due to different speeds, footprints, capabilities | Explicit capability and geometry models, per-type constraints |
| Coordination software in the safety path | Unsafe behavior on software fault | Keep safety functions independent and certified |
| Not modeling handover/synchronization failures | Dropped parts, stalled tasks | Explicit handshakes, timeouts, and recovery states |
| Overly complex allocation logic | Hard to debug, unexplained behavior | Prefer explainable, well-instrumented policies; log allocation rationale |
| Neglecting battery/charging in schedules | Robots stranded or clustered at chargers | Charging-aware scheduling, opportunistic charging, buffer margins |
| Ignoring human variability | Plans fail when humans are slower, faster, or absent | Model uncertainty, allow flexible assignment, buffers |
| No operator visibility | Workers distrust or work around the system | Dashboards, intent indicators, explainable assignments |
| Scaling without re-validation | Latent bottlenecks emerge at higher fleet sizes | Load tests and staged scale-up with simulation |
| Time-base mismatches | Reservation errors, inconsistent logs | Clock synchronization and timestamping at source |

---

**Conclusion**

Multi-robot coordination and task sharing combines allocation, scheduling, motion coordination, communication, monitoring, and human-aware design into one layered problem. Classical tools such as assignment algorithms, auction protocols, constraint-based scheduling, MAPF, and reservation-based traffic control cover most industrial needs, while learning-based methods are emerging as heuristics and research directions. In human-robot teams, the humans' capabilities, ergonomics, preferences, and safety must be part of the allocation objective and interaction design, not an afterthought. Robust systems adopt hybrid architectures with local autonomy, plan for communication and robot failures, keep coordination software separated from safety-rated functions, quantify performance with explicit metrics, and validate through simulation, staged pilots, and continuous monitoring.

---

### Related Topics

- Multi-Robot Task Allocation Algorithms: Hungarian, CBBA, and Sequential Auctions
- Multi-Agent Path Finding: Conflict-Based Search and Prioritized Planning
- Open-RMF and Fleet Adapter Development
- VDA 5050 Implementation and Extensions for Mobile Manipulators
- Cooperative Manipulation Control and Object-Centered Impedance
- Human-Aware Task Allocation and Ergonomic Optimization
- Behavior Trees for Multi-Robot Mission Execution
- Deadlock Detection and Traffic Management in AMR Fleets
- Multi-Agent Reinforcement Learning for Warehouse and Factory Coordination
- Discrete-Event Simulation for Fleet Sizing and Scheduling
- Communication Architectures for Robot Fleets: DDS, Zenoh, MQTT, and Private 5G
- Fault Tolerance and Recovery Patterns in Robot Fleets
- System-Level Risk Assessment for Multi-Robot HRC Cells
- Robot-to-Robot and Robot-to-Human Handover Protocols