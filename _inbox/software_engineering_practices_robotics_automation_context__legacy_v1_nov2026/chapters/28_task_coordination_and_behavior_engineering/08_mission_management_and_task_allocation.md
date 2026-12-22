## Mission Management and Task Allocation


### Overview

A **mission** is a goal-directed unit of work that a robot or fleet carries out, such as "inspect all aisles, relocate two pallets, and report before 18:00." **Mission management** covers specifying, validating, planning, dispatching, monitoring, adapting, and closing out a mission. **Task allocation** is the sub-problem of deciding *which robot performs which task, in what order, and when*.

A **behavior tree (BT)** is a tree of nodes ticked periodically, each returning `SUCCESS`, `FAILURE`, or `RUNNING`. A **finite state machine (FSM)** is a set of states with event-driven transitions. Both usually govern one robot's execution. Mission management sits above them and decides which goals each robot's executive receives.

**Key Points**

- A mission decomposes hierarchically: mission → phases → tasks → skills (navigate, grasp, scan). Management happens at the mission and task levels, and skills execute at the robot level.
- Allocation quality depends on the objective chosen (total cost, makespan, or latency). Different objectives give different "best" assignments for the same inputs.
- Single-task, single-robot, instantaneous assignment is solvable in polynomial time. Most realistic variants (routes, deadlines, multi-robot tasks) are NP-hard, so practical systems use heuristics, auctions, or solvers with time limits.
- Centralized allocators give better solutions but need global state and a reliable link. Decentralized allocators tolerate partitions and failures at some cost in solution quality.
- Allocation is not a one-time decision. Failures, new tasks, battery drain, and blocked routes require reallocation, damped by commitment rules to prevent thrashing.
- A mission manager needs an explicit lifecycle, persistent state, idempotent commands, and an audit log. Without them, recovery after a crash or network partition is guesswork.

### Foundational Concepts

| Term | Definition |
| --- | --- |
| **Mission** | A top-level objective with constraints (deadline, priority, keep-out zones) and a completion policy. |
| **Task** | An atomic unit of allocatable work with preconditions, required capabilities, a location or resource, and an outcome (a pick, a scan, a delivery). |
| **Skill** | A reusable low-level capability a robot executes to realize a task (navigate-to-pose, grasp). |
| **Plan** | An ordered or partially ordered structure of tasks that achieves the mission goals. |
| **Allocation (assignment)** | A mapping from tasks to robots, possibly with an ordering per robot. |
| **Schedule** | An allocation with start times that respects dependencies, deadlines, and resource limits. |
| **Executive** | The runtime component that dispatches tasks, tracks their state, and reacts to events. |
| **Capability** | A property a robot offers (camera, arm, payload class, certified zone access). |
| **Utility / cost** | A numeric estimate of how good (or expensive) it is for robot $i$ to perform task $j$. |
| **Makespan** | The time (or cost) at which the last robot finishes. |

### Mission Specification

A mission specification must be unambiguous, machine-validatable, and independent of any one robot. Common representations:

- **Declarative task lists** (YAML/JSON) with dependencies, capabilities, and constraints. These are the easiest to validate and the most common in fleet systems.
- **Behavior trees or state machines** authored by engineers, where control flow (sequence, fallback, parallel) is explicit.
- **Planning-domain descriptions** such as PDDL (Planning Domain Definition Language) or hierarchical task networks (HTNs), where a planner derives the task structure from goals and action models.
- **Temporal-logic specifications** (LTL, STL) for formal missions such as "always avoid zone A, eventually visit B then C." These are typically compiled into automata or monitors.

Catalogs of robotic *mission specification patterns* are commonly cited in the literature. Typical entries are Visit, Sequenced Visit, Patrolling, Avoidance, and Delayed or Instantaneous Reaction.

#### Example Mission Specification

The schema below is hypothetical, but it covers the fields most mission managers need.

```yaml
mission:
  id: warehouse-inspection-0042
  priority: 5
  deadline: "2026-10-05T18:00:00+08:00"
  constraints:
    min_battery_pct: 20
    keep_out_zones: [zone_7]
  tasks:
    - id: scan_aisle_1
      type: scan
      location: {x: 4.0, y: 12.5}
      requires: [camera]
      est_duration_s: 120
      reward: 10
    - id: scan_aisle_2
      type: scan
      location: {x: 9.5, y: 12.5}
      requires: [camera]
      est_duration_s: 120
      reward: 10
    - id: move_pallet
      type: transport
      requires: [arm, nav]
      deps: [scan_aisle_1]
      est_duration_s: 300
      reward: 25
    - id: report
      type: aggregate
      executor: coordinator
      deps: [scan_aisle_1, scan_aisle_2, move_pallet]
  completion:
    policy: all_required          # alternatives: k_of_n, best_effort
    required: [scan_aisle_1, scan_aisle_2, report]
  on_failure:
    task_retries: 2
    policy: reallocate_then_replan
```

#### Task Data Model

| Field | Purpose |
| --- | --- |
| `id` | Stable, unique identifier. It makes commands idempotent and lets reassigned work skip finished steps. |
| `requires` | Capability set used to filter candidate robots. |
| `deps` | Precedence constraints (a DAG). Cycles must be rejected at validation time. |
| `location` / `resources` | Inputs to cost estimation and conflict detection. |
| `deadline` / `time_window` | Temporal constraints for scheduling. |
| `priority` / `reward` | Inputs to the utility function and to preemption rules. |
| `state`, `owner`, `attempts` | Runtime bookkeeping used by the executive. |
| `idempotent` | Whether the task is safe to re-execute after an ambiguous failure. |

### Mission Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Draft
    Draft --> Validated : validate
    Validated --> Queued : approve
    Queued --> Active : start
    Active --> Paused : pause
    Paused --> Active : resume
    Active --> Replanning : plan invalidated
    Replanning --> Active : new plan accepted
    Replanning --> Aborted : no feasible plan
    Active --> Completed : completion policy satisfied
    Active --> Aborted : abort or unrecoverable fault
    Paused --> Aborted : abort
    Completed --> [*]
    Aborted --> [*]
```

Lifecycle rules:

- **Validate** before accepting a mission: check the dependency graph is acyclic, every task has at least one capable robot, constraints are consistent, and deadlines are plausible given estimated durations.
- **Approval gates** can require operator sign-off for hazardous or high-cost tasks.
- **Pause and resume** must define what happens to in-flight tasks (finish, hold position, or return to a safe state).
- **Terminal states** (`Completed`, `Aborted`) should record a reason and a per-task outcome summary.
- Persist every state change to durable storage (an append-only event log works well) so the manager can recover after a restart without re-issuing completed work.

#### Task Lifecycle

| State | Meaning | Typical transitions |
| --- | --- | --- |
| `PENDING` | Not yet eligible or not yet assigned | → `READY` or `ASSIGNED` when dependencies are met |
| `ASSIGNED` | Owner chosen, not yet started | → `RUNNING`, or back to `PENDING` on rejection |
| `RUNNING` | Owner executing | → `SUCCEEDED`, `FAILED`, `PREEMPTED` |
| `SUCCEEDED` | Postconditions verified | Terminal (unlocks dependents) |
| `FAILED` | Retry budget exhausted | Terminal (dependents typically `CANCELLED`) |
| `PREEMPTED` | Interrupted by higher priority work or an operator | → `PENDING` (requeued) |
| `CANCELLED` | Will not run (a dependency failed or the mission aborted) | Terminal |

### Mission Management Architecture

A layered architecture separates deliberation (what to do and who does it) from reactive execution (how to do it safely):

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 440" width="800" height="440" font-family="sans-serif">
<title>Mission Management Architecture (svg_diagram)</title>
<rect width="800" height="440" fill="#ffffff" />
<text x="400" y="24" text-anchor="middle" font-size="16" font-weight="bold">Mission Management Architecture (svg_diagram)</text>
<rect x="30" y="40" width="740" height="80" rx="8" fill="#e8eef9" stroke="#444444" />
<text x="44" y="56" font-size="12" font-weight="bold">Mission Layer</text>
<rect x="50" y="66" width="210" height="44" rx="6" fill="#ffffff" stroke="#444444" />
<text x="155" y="92" text-anchor="middle" font-size="13">Mission Specification</text>
<rect x="295" y="66" width="210" height="44" rx="6" fill="#ffffff" stroke="#444444" />
<text x="400" y="92" text-anchor="middle" font-size="13">Mission Planner</text>
<rect x="540" y="66" width="210" height="44" rx="6" fill="#ffffff" stroke="#444444" />
<text x="645" y="92" text-anchor="middle" font-size="13">Mission Monitor</text>
<rect x="30" y="150" width="740" height="90" rx="8" fill="#e6f4e6" stroke="#444444" />
<text x="44" y="166" font-size="12" font-weight="bold">Coordination Layer</text>
<rect x="50" y="176" width="210" height="50" rx="6" fill="#ffffff" stroke="#444444" />
<text x="155" y="196" text-anchor="middle" font-size="13">Task Allocator</text>
<text x="155" y="214" text-anchor="middle" font-size="11">auction, assignment</text>
<rect x="295" y="176" width="210" height="50" rx="6" fill="#ffffff" stroke="#444444" />
<text x="400" y="196" text-anchor="middle" font-size="13">Task Scheduler</text>
<text x="400" y="214" text-anchor="middle" font-size="11">dependencies, deadlines</text>
<rect x="540" y="176" width="210" height="50" rx="6" fill="#ffffff" stroke="#444444" />
<text x="645" y="196" text-anchor="middle" font-size="13">Fleet and World State</text>
<text x="645" y="214" text-anchor="middle" font-size="11">capabilities, battery, map</text>
<rect x="30" y="270" width="740" height="70" rx="8" fill="#fdf3dc" stroke="#444444" />
<text x="44" y="286" font-size="12" font-weight="bold">Robot Executive Layer</text>
<rect x="50" y="296" width="210" height="34" rx="6" fill="#ffffff" stroke="#444444" />
<text x="155" y="318" text-anchor="middle" font-size="12">Robot A: BT / FSM</text>
<rect x="295" y="296" width="210" height="34" rx="6" fill="#ffffff" stroke="#444444" />
<text x="400" y="318" text-anchor="middle" font-size="12">Robot B: BT / FSM</text>
<rect x="540" y="296" width="210" height="34" rx="6" fill="#ffffff" stroke="#444444" />
<text x="645" y="318" text-anchor="middle" font-size="12">Robot N: BT / FSM</text>
<rect x="30" y="370" width="740" height="50" rx="8" fill="#f1e6f5" stroke="#444444" />
<text x="44" y="386" font-size="12" font-weight="bold">Skill and Hardware Layer</text>
<text x="400" y="408" text-anchor="middle" font-size="12">Skill servers (navigate, grasp, scan) | Sensors | Actuators</text>
<line x1="370" y1="120" x2="370" y2="150" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="430" y1="150" x2="430" y2="120" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<text x="362" y="139" text-anchor="end" font-size="11">goals, tasks</text>
<text x="438" y="139" text-anchor="start" font-size="11">progress, events</text>
<line x1="370" y1="240" x2="370" y2="270" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="430" y1="270" x2="430" y2="240" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<text x="362" y="259" text-anchor="end" font-size="11">assignments</text>
<text x="438" y="259" text-anchor="start" font-size="11">task results, health</text>
<line x1="370" y1="340" x2="370" y2="370" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="430" y1="370" x2="430" y2="340" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<text x="362" y="359" text-anchor="end" font-size="11">skill goals</text>
<text x="438" y="359" text-anchor="start" font-size="11">feedback, errors</text>
</svg>

Responsibilities by component:

- **Mission Planner**: turns goals into a task structure (a static decomposition, an HTN, or a PDDL plan).
- **Task Allocator**: selects owners for ready tasks using the algorithms described below.
- **Task Scheduler**: enforces precedence, time windows, and resource exclusivity, and releases tasks when their preconditions hold.
- **Fleet and World State**: the shared model of robot positions, capabilities, battery, health, and environment changes. Stale data here causes bad allocations.
- **Mission Monitor**: tracks progress against the completion policy and deadlines, and raises events (deadline at risk, robot lost, constraint violated).
- **Robot Executive**: runs the assigned task locally, handles local reactivity and recovery, and reports a structured result.

**Centralized vs. decentralized deployment**

| Aspect | Centralized coordinator | Decentralized peers |
| --- | --- | --- |
| Global view | Yes | Partial, built by communication |
| Solution quality | Can be optimal or near-optimal | Heuristic, often near-optimal |
| Single point of failure | Yes | No |
| Behavior under network partition | Stalls or needs a fallback autonomy mode | Each partition continues |
| Scaling | Limited by solver and message load | Limited by communication topology |
| Typical use | Warehouses, factory cells | Search-and-rescue, outdoor fleets, swarms |

Many real systems are **hybrid**: a central dispatcher assigns work in normal conditions, and robots fall back to local policies, such as finishing the current task and holding a safe position, when the coordinator is unreachable.

### The Task Allocation Problem

#### Taxonomy

A widely used taxonomy (Gerkey and Matarić) classifies multi-robot task allocation (MRTA) along three axes:

- **ST vs. MT**: single-task robots (one task at a time) vs. multi-task robots.
- **SR vs. MR**: single-robot tasks vs. tasks needing several robots.
- **IA vs. TA**: instantaneous assignment (assign now, ignore the future) vs. time-extended assignment (plan a sequence of tasks over time).

The ST-SR-IA case is the classical optimal assignment problem and is solvable in polynomial time. Most other combinations are NP-hard, and time-extended variants with routes and time windows relate to the vehicle routing problem with time windows (VRPTW).

#### Assignment Formulation

Let $m$ robots and $n$ tasks have utility $u_{ij}$ for robot $i$ performing task $j$, with binary decision variable $x_{ij}$:

$$\begin{aligned}
\max \quad & \sum_{i=1}^{m}\sum_{j=1}^{n} u_{ij}\,x_{ij} \\
\text{s.t.} \quad & \sum_{j=1}^{n} x_{ij} \le 1 \quad \forall i \\
& \sum_{i=1}^{m} x_{ij} \le 1 \quad \forall j \\
& x_{ij} \in \{0,1\}
\end{aligned}$$

A common utility form combines reward and cost:

$$u_{ij} = w_r\,R_j - w_c\,C_{ij}$$

where $R_j$ is the reward for completing task $j$, $C_{ij}$ is the estimated cost (travel time, energy), and $w_r, w_c$ are weights. Capability and safety constraints are enforced by forcing $x_{ij}=0$ for ineligible pairs, equivalent to $u_{ij}=-\infty$.

#### Objective Functions

Let $c_i$ be the total cost (route length or time) incurred by robot $i$:

| Objective | Formula | Effect |
| --- | --- | --- |
| MINISUM (total cost) | $\min \sum_i c_i$ | Minimizes total distance or energy. Can overload one robot. |
| MINIMAX (makespan) | $\min \max_i c_i$ | Finishes the mission soonest. Balances load, often at higher total cost. |
| MINIAVE (latency) | $\min \frac{1}{n}\sum_j t_j$ | Minimizes average task completion time. Favors quick wins. |

**Load fairness** can be measured with Jain's index over per-robot workloads $w_i$:

$$J = \frac{\left(\sum_{i=1}^{m} w_i\right)^2}{m\sum_{i=1}^{m} w_i^2}$$

$J=1$ means perfectly even load, and $J$ approaches $1/m$ as work concentrates on one robot.

#### Dynamic Costs and Constraints

- **Energy budget**: allocate task $j$ to robot $i$ only if the remaining battery $E_i$ covers the expected consumption plus a return-to-charge reserve.
- **Time windows**: a task has an earliest start and a latest finish. Infeasible insertions are rejected during allocation.
- **Precedence**: a dependent task cannot start before its predecessors succeed. Allocation may happen early, but dispatch must wait.
- **Spatial conflicts**: tasks sharing a corridor, charger, or workstation need mutual exclusion or reservation.
- **Heterogeneity**: the cost $C_{ij}$ differs per robot (speed, payload), so estimators must be per-robot.

### Allocation Algorithms

| Approach | Architecture | Optimality | Notes |
| --- | --- | --- | --- |
| Hungarian / linear sum assignment | Centralized | Optimal for ST-SR-IA | $O(n^3)$ time for an $n \times n$ matrix |
| MILP / constraint programming | Centralized | Optimal given enough time | Supports rich constraints. Worst case is exponential. |
| Greedy / priority dispatch | Either | No general guarantee | Very fast. A strong baseline. |
| Sequential single-item (SSI) auction | Distributed bidding, one auctioneer | Heuristic (often near-optimal) | One task awarded per round by marginal-cost bids |
| Parallel / combinatorial auction | Distributed bidding | Combinatorial can be optimal | Winner determination is NP-hard |
| Contract Net Protocol | Message protocol | Depends on bid policy | Standardized by FIPA |
| CBBA (consensus-based bundle algorithm) | Decentralized | Bounded quality under diminishing-returns scores | Consensus on winning bids |
| Response thresholds (swarm) | Fully decentralized | Emergent, no guarantee | Minimal communication |
| Learning-based (RL, graph neural networks) | Either | Depends on training distribution | Active research area. Behavior outside the training distribution can be unpredictable. |

#### Optimal Assignment (Instantaneous)

When every robot takes at most one task and costs are independent, solve the linear sum assignment problem. This is the right tool for a "one task per robot right now" dispatch.

```python
import numpy as np
from scipy.optimize import linear_sum_assignment

robots = ["R1", "R2", "R3"]
tasks = ["T1", "T2", "T3"]

# cost[i][j]: estimated cost (e.g., travel time in seconds) for robot i on task j
cost = np.array([
    [4, 1, 3],
    [2, 0, 5],
    [3, 2, 2],
])

rows, cols = linear_sum_assignment(cost)
for i, j in zip(rows, cols):
    print(f"{robots[i]} -> {tasks[j]} (cost {cost[i, j]})")
print("Total cost:", cost[rows, cols].sum())
```

**Output**

```text
R1 -> T2 (cost 1)
R2 -> T1 (cost 2)
R3 -> T3 (cost 2)
Total cost: 5
```

Practical notes:

- For a rectangular matrix, `linear_sum_assignment` assigns `min(m, n)` pairs, so some robots or tasks stay unassigned. Re-run the solver as events arrive (new tasks, finished tasks).
- To maximize utility, pass `maximize=True`.
- To forbid an ineligible pair, use a very large finite penalty or `np.inf`. If no complete feasible assignment exists, SciPy may raise an error, and the exact behavior can vary by version.

#### Sequential Single-Item Auctions (SSI)

In SSI, tasks are auctioned one per round. Each robot bids its **marginal cost**: the increase in its route cost from inserting the task at the cheapest position in its current route.

$$\Delta_i(j) = C(R_i \cup \{j\}) - C(R_i)$$

where $R_i$ is robot $i$'s current route and $C(\cdot)$ is the route cost after best insertion. The lowest bid across all robots wins the round. SSI handles time-extended assignment (routes) with a simple protocol, and it generally performs well in practice, though it has no optimality guarantee for MINISUM in the general case.

```python
def dist(a, b):
    return abs(a[0] - b[0]) + abs(a[1] - b[1])


def route_length(start, stops):
    total, here = 0, start
    for _, loc in stops:
        total += dist(here, loc)
        here = loc
    return total


class Robot:
    def __init__(self, rid, start):
        self.rid = rid
        self.start = start
        self.route = []                      # ordered list of (task_id, location)

    def best_insertion(self, task):
        """Cheapest insertion of `task`: returns (marginal_cost, index)."""
        base = route_length(self.start, self.route)
        best = None
        for i in range(len(self.route) + 1):
            candidate = self.route[:i] + [task] + self.route[i:]
            marginal = route_length(self.start, candidate) - base
            if best is None or marginal < best[0]:
                best = (marginal, i)
        return best


def ssi_auction(robots, tasks):
    """Sequential single-item auction with MINISUM marginal-cost bids."""
    unallocated = dict(tasks)                # task_id -> location
    round_no = 0
    while unallocated:
        round_no += 1
        bids = []
        for robot in robots:
            for tid, loc in unallocated.items():
                cost, idx = robot.best_insertion((tid, loc))
                bids.append((cost, robot.rid, tid, idx))
        cost, rid, tid, idx = min(bids)      # tie-break: robot id, then task id
        winner = next(r for r in robots if r.rid == rid)
        winner.route.insert(idx, (tid, unallocated.pop(tid)))
        print(f"Round {round_no}: {rid} wins {tid} (marginal cost {cost}) "
              f"-> route {[t for t, _ in winner.route]}")


if __name__ == "__main__":
    robots = [Robot("R1", (0, 0)), Robot("R2", (10, 0))]
    tasks = {"T1": (2, 0), "T2": (8, 0), "T3": (5, 5), "T4": (9, 3)}
    ssi_auction(robots, tasks)
    lengths = {r.rid: route_length(r.start, r.route) for r in robots}
    for r in robots:
        print(f"{r.rid}: {[t for t, _ in r.route]} length={lengths[r.rid]}")
    print(f"Total={sum(lengths.values())} Makespan={max(lengths.values())}")
```

**Output**

```text
Round 1: R1 wins T1 (marginal cost 2) -> route ['T1']
Round 2: R2 wins T2 (marginal cost 2) -> route ['T2']
Round 3: R2 wins T4 (marginal cost 4) -> route ['T2', 'T4']
Round 4: R2 wins T3 (marginal cost 6) -> route ['T2', 'T4', 'T3']
R1: ['T1'] length=2
R2: ['T2', 'T4', 'T3'] length=12
Total=14 Makespan=12
```

The result illustrates the objective trade-off. This MINISUM auction yields a total of 14 but a makespan of 12, because R2 absorbs most of the work. Moving T3 to R1 gives a total of 16 and a makespan of 10 (R1 travels 2 + 8 = 10, R2 travels 2 + 4 = 6). To target makespan, change the bid from the marginal cost to the robot's *resulting total route cost* (a MINIMAX bid), which penalizes already-loaded robots. Tie-breaking must be deterministic so that repeated runs, and replicas of the allocator, produce the same assignment.

#### Contract Net Protocol

The Contract Net interaction (standardized by FIPA) formalizes the announce-bid-award exchange:

```mermaid
sequenceDiagram
    participant M as Manager
    participant A as Robot A
    participant B as Robot B
    M->>A: cfp (task T7, deadline)
    M->>B: cfp (task T7, deadline)
    A-->>M: propose (cost 12)
    B-->>M: refuse (battery low)
    M->>A: accept-proposal (T7)
    A-->>M: inform (T7 done)
```

Protocol design points:

- Every call for proposals carries a **bid deadline**. Robots that do not answer in time are treated as having refused, so a silent robot cannot stall the auction.
- An awarded contract should carry a **lease**: the contractor must renew or report progress, or the manager reclaims the task.
- The manager must handle `failure` and late `inform` messages, and duplicate awards must be harmless (idempotent task IDs).

#### Consensus-Based Bundle Algorithm (CBBA)

CBBA is a decentralized method with two alternating phases:

1. **Bundle construction**: each robot greedily builds an ordered bundle of tasks that maximizes its own marginal score.
2. **Conflict resolution**: robots exchange winning-bid tables with neighbors. For each task, the robot with the highest bid (ties broken by robot ID, with timestamps for freshness) keeps it, and others release it and anything that depended on it.

It converges to a conflict-free assignment under reasonable assumptions (such as diminishing-returns scoring), and the original analysis reports a guaranteed fraction of optimal quality under those conditions. It works over multi-hop networks and does not require a central auctioneer.

#### Response-Threshold Methods

Inspired by social insects, each robot perceives a task stimulus $s$ and engages with probability given by a threshold function:

$$T_\theta(s) = \frac{s^{n}}{s^{n} + \theta^{n}}$$

where $\theta$ is the robot's threshold and $n$ is a steepness parameter (commonly 2). Low-threshold robots respond first, and when the stimulus falls the robot disengages. This needs little or no explicit communication and degrades gracefully. The trade-off is that efficiency is hard to guarantee and tuning $\theta$ is empirical.

#### Solver-Based Allocation

For richer constraints (time windows, capacities, precedence), formulate a routing or scheduling model and use a solver with a time limit. General-purpose routing and constraint-programming libraries (for example Google OR-Tools) support VRPTW-style models. Run the solver on a rolling horizon (re-solve on events, warm-start from the current assignment) and use its best-found solution when the time budget expires.

### Mission Execution and Dispatch

The executive turns allocations into running work. Three rules keep it robust:

1. **Dispatch on readiness**: a task is dispatched only when every dependency has `SUCCEEDED`.
2. **Capability filtering**: only robots that are alive, idle, and have the required capabilities are candidates.
3. **Bounded retries**: track `attempts` per task. Failures caused by robot loss usually should not consume the retry budget, but task-caused failures should.

#### Dependency-Aware Executive with Reallocation

```python
from dataclasses import dataclass, field


@dataclass
class Task:
    tid: str
    requires: set
    deps: set = field(default_factory=set)
    state: str = "PENDING"
    owner: str | None = None
    attempts: int = 0
    max_attempts: int = 2


class MissionExecutive:
    def __init__(self, tasks, robots):
        self.tasks = {t.tid: t for t in tasks}
        self.robots = robots                  # robot id -> capability set
        self.alive = set(robots)
        self.busy = {}                        # robot id -> task id

    def ready_tasks(self):
        return [t for t in self.tasks.values()
                if t.state == "PENDING"
                and all(self.tasks[d].state == "SUCCEEDED" for d in t.deps)]

    def allocate(self):
        for t in sorted(self.ready_tasks(), key=lambda t: t.tid):
            idle = sorted(r for r in self.alive
                          if r not in self.busy and t.requires <= self.robots[r])
            if idle:
                self._assign(t, idle[0])

    def _assign(self, t, rid):
        t.state, t.owner = "RUNNING", rid
        t.attempts += 1
        self.busy[rid] = t.tid
        print(f"assign {t.tid} -> {rid} (attempt {t.attempts})")

    def on_result(self, tid, ok):
        t = self.tasks[tid]
        print(f"result {tid}: {'OK' if ok else 'FAIL'}")
        self.busy.pop(t.owner, None)
        if ok:
            t.state = "SUCCEEDED"
        elif t.attempts < t.max_attempts:
            t.state, t.owner = "PENDING", None        # eligible for reallocation
        else:
            t.state = "FAILED"
            self._cancel_dependents(tid)
        self.allocate()

    def on_robot_lost(self, rid):
        print(f"robot {rid} lost")
        self.alive.discard(rid)
        tid = self.busy.pop(rid, None)
        if tid is not None:
            t = self.tasks[tid]
            t.state, t.owner = "PENDING", None
            t.attempts -= 1                           # a lost robot is not the task's fault
        self.allocate()

    def _cancel_dependents(self, failed):
        doomed, changed = {failed}, True
        while changed:
            changed = False
            for t in self.tasks.values():
                if t.state == "PENDING" and t.tid not in doomed and t.deps & doomed:
                    t.state = "CANCELLED"
                    doomed.add(t.tid)
                    changed = True


if __name__ == "__main__":
    ex = MissionExecutive(
        tasks=[Task("survey", {"camera"}),
               Task("pick", {"arm"}, deps={"survey"}),
               Task("deliver", {"nav"}, deps={"pick"})],
        robots={"A": {"nav", "camera"}, "B": {"nav", "arm"}, "C": {"nav", "arm"}},
    )
    ex.allocate()
    ex.on_result("survey", ok=False)
    ex.on_result("survey", ok=True)
    ex.on_robot_lost("B")
    ex.on_result("pick", ok=True)
    ex.on_result("deliver", ok=True)
    print({t.tid: t.state for t in ex.tasks.values()})
```

**Output**

```text
assign survey -> A (attempt 1)
result survey: FAIL
assign survey -> A (attempt 2)
result survey: OK
assign pick -> B (attempt 1)
robot B lost
assign pick -> C (attempt 1)
result pick: OK
assign deliver -> A (attempt 1)
result deliver: OK
{'survey': 'SUCCEEDED', 'pick': 'SUCCEEDED', 'deliver': 'SUCCEEDED'}
```

This is a teaching skeleton. A production executive adds task timeouts, priorities and preemption, a stall check (ready tasks with no capable live robot should raise a mission-level event, not wait silently), durable state, and an allocator better than first-idle-robot.

### Dynamic Reallocation

**Triggers**

- A new task or mission arrives, or priorities change.
- A robot fails, loses communication, or drops below an energy threshold.
- A task fails, or a route becomes blocked.
- The monitor predicts a missed deadline.
- A better-suited robot becomes available (for example, one finishes early near a pending task).

**Stability controls.** Reallocating on every minor cost change causes thrashing: robots switch targets repeatedly and make little progress. Common countermeasures:

- **Commitment**: do not reassign a task a robot has already started unless it fails, is preempted, or becomes unsafe.
- **Hysteresis**: reassign only when the improvement exceeds a margin $\epsilon$, that is, $u_{new} - u_{current} > \epsilon$.
- **Incumbent bonus**: add a small bonus to the current owner's bid.
- **Rate limiting**: allow re-optimization at most once per interval, and always on failure events.
- **Frozen horizon**: lock the next $k$ tasks (or the next $T$ seconds) of each route and optimize only beyond that window.

**Recovery relationship.** A task-level fault is normally handled by a recovery ladder: retry, then fallback or reset, then reallocate to another robot, then replan the mission, then abort or escalate to an operator. Reallocation sits in the middle of that ladder and is only available when another capable robot exists.

### Communication, Consistency, and Fault Tolerance

- **Idempotent commands**: assigning task `T7` to `R2` twice must have the same effect as assigning it once. Use stable task IDs and assignment versions.
- **Leases and heartbeats**: a task owner holds a lease that it must renew. An expired lease returns the task to `PENDING`, which prevents duplicated or orphaned work after a partition.
- **Split-brain avoidance**: in a decentralized setting, two robots may both believe they own a task. Resolve with a deterministic rule (highest bid, then lowest robot ID) and make the loser abandon safely.
- **At-most-once vs. at-least-once**: for non-idempotent tasks (dispensing a dose), prefer at-most-once and verify state before any retry. For idempotent tasks (move to pose), at-least-once is fine.
- **Clock and ordering**: use logical versions or monotonic sequence numbers for assignments rather than trusting wall-clock agreement across robots.
- **Coordinator failover**: replicate mission state (or persist it to a shared store) so a standby coordinator can take over, and define the robots' local-autonomy behavior while no coordinator is reachable.
- **Local autonomy mode**: on losing the coordinator, a robot should complete or safely abandon its current task and avoid stopping in a hazardous place.

### Mission Monitoring and Completion

**Progress measures:** fraction of required tasks `SUCCEEDED`, accumulated reward, remaining estimated work per robot, and projected finish time versus deadline.

**Completion policies:**

- `all_required`: every required task must succeed.
- `k_of_n`: at least $k$ of $n$ optional tasks succeed.
- `best_effort`: run until the deadline or resources are exhausted, then report what was achieved.

**Abort and degrade criteria:** unrecoverable safety fault, no capable robot remains for a required task, deadline provably unreachable, or operator command. When a mission cannot finish, decide explicitly between **abort** (stop and return to safe or home states) and **degrade** (drop optional tasks and finish required ones).

**Reporting:** produce a per-task outcome table (owner, attempts, duration, failure reason) and a mission summary. Persist both for audit and analytics.

### Human-in-the-Loop Management

- **Approval gates** before irreversible or hazardous tasks.
- **Operator override** to pause, preempt, reprioritize, or reassign a task manually. Manual changes must go through the same state machine so the manager's view stays consistent.
- **Teleoperation handoff** when automated recovery is exhausted. Pass context (error code, last known state, attempted recoveries) so the operator can act without reconstructing history.
- **Explainability**: log why a task was assigned (the winning bid and the alternatives). That record makes allocation behavior debuggable and trustworthy.

### Safety Considerations

- Allocation and mission logic are **not** safety functions. Protective stops, speed-and-separation monitoring, and emergency stops belong to safety-rated hardware or controllers, and the mission layer reacts to them.
- Exclude robots in protective stop, fault, or restricted states from the candidate set. A latched safety fault must require explicit acknowledgment before the robot can be allocated work again.
- Enforce **geofences and keep-out zones** at allocation time (reject infeasible tasks) and at execution time (the robot's own safety layer).
- Never let a recovery or reallocation action violate the speed, force, and workspace limits that apply to normal motion.
- Formal assessment processes (for example ISO 10218 for industrial robots and ISO 13849 for safety-related control systems) define what must be verified. Consult the editions applicable to your system.

### Frameworks and Standards

| Technology | Role in mission management | Notes |
| --- | --- | --- |
| BehaviorTree.CPP, py_trees | Authoring and running per-robot or mission-level behavior trees | Control-flow nodes (sequence, fallback, parallel) express task structure |
| SMACH, FlexBE | State-machine task execution in ROS | Better suited to explicit, linear workflows |
| Nav2 waypoint following | Visiting ordered waypoints | Simple multi-goal missions for a single robot |
| PlanSys2, ROSPlan | PDDL-based planning integrated with ROS | Planner-driven task decomposition |
| Open-RMF | Multi-fleet task dispatch (bidding between fleet adapters) | Details vary by release |
| VDA 5050 | Order and state interface between AGVs and a master controller | Orders are graphs of nodes and edges |
| MAVLink mission protocol | Waypoint/mission upload and execution for UAVs and ground vehicles | Mission items are uploaded and executed on the vehicle |
| Google OR-Tools | Routing and constraint solving | VRPTW-style allocation with a solve-time limit |

Exact APIs, message fields, and default behaviors differ between versions, so verify against the documentation of the release in use [Unverified for any specific version].

### Evaluation and Testing

**Metrics**

| Metric | Meaning |
| --- | --- |
| Makespan | Time or cost at which the last robot finishes |
| Total distance / energy | Aggregate resource use |
| Mission completion rate | Fraction of missions meeting the completion policy |
| Deadline hit rate | Fraction of tasks finished within their windows |
| Utilization and fairness | Idle time per robot and Jain's index of workload |
| Allocation latency | Time from task arrival to a committed assignment |
| Reallocation count | Reassignments per mission (a thrashing indicator) |
| Optimality gap | Heuristic cost relative to an optimal or best-known solution on small instances |

**Test strategies**

- **Property tests**: every task has at most one active owner, no task is lost, capability and safety constraints always hold, dependencies are never violated, and allocation is deterministic for identical inputs.
- **Benchmarking on small instances** against an exact solver to measure the optimality gap of the heuristic.
- **Fault injection in simulation**: kill robots mid-task, drop messages, delay bids, inject duplicate or late results, and partition the network.
- **Scale tests**: grow fleet size and task rate to find where allocation latency or message load becomes a bottleneck.
- **Replay tests**: replay a recorded event log and confirm the manager reaches the same state, which also validates crash recovery.

### Design Guidelines and Anti-Patterns

| Anti-Pattern | Why It Hurts | Better Practice |
| --- | --- | --- |
| Allocating without capability or safety filtering | Tasks go to robots that cannot or must not do them | Filter candidates before scoring |
| One-shot allocation with no replanning | Mission stalls on the first failure | Event-driven reallocation with a retry budget |
| Reassigning on every cost fluctuation | Thrashing, wasted motion | Commitment, hysteresis, and a frozen horizon |
| Ignoring the objective | The "best" assignment optimizes the wrong thing | Choose MINISUM, MINIMAX, or MINIAVE deliberately |
| Cost estimates from stale state | Poor or infeasible assignments | Timestamped state with staleness limits |
| Non-idempotent assignment messages | Duplicate execution after retransmission | Stable IDs, versions, and idempotent handlers |
| No lease or heartbeat on task ownership | Orphaned tasks after robot or link loss | Leases with automatic reclaim |
| Retrying non-idempotent tasks blindly | Duplicated side effects | Verify world state before retry |
| Single coordinator with no failover | One crash ends the mission | Replicated state and a local-autonomy fallback |
| Mission state held only in memory | Restart loses progress | Durable event log and replayable state |
| Silent stalls | A ready task with no capable robot waits forever | Raise an explicit mission event and escalate |
| Hard-coding allocation inside robot skills | Robots become coupled to the mission | Keep allocation in the coordination layer and skills reusable |

**Conclusion**

Mission management turns a goal into coordinated, monitored work. It requires a validated specification, a lifecycle with durable state, dependency-aware dispatch, and clear completion and abort policies. Task allocation supplies the "who does what, and in what order" decision, and the right algorithm depends on the problem. Optimal assignment fits one-task-per-robot dispatch, auctions and consensus methods handle routes and decentralized fleets, and solvers handle rich constraints. The chosen objective changes the outcome, as the auction example shows. Reliable systems add commitment rules against thrashing, leases and idempotent commands against communication faults, and human oversight for approvals and takeover. Safety remains the responsibility of dedicated safety functions, with the mission layer reacting to them rather than replacing them.

**Related Topics**

- Multi-robot task allocation taxonomies and complexity (iTax, NP-hardness reductions)
- Vehicle routing problems with time windows (VRPTW) and solver tuning
- Hierarchical task networks and PDDL-based mission planning
- Temporal-logic mission specification and runtime monitoring (LTL, STL)
- Behavior tree design patterns for mission-level control
- Combinatorial auctions and winner determination
- Decentralized consensus and distributed state estimation for fleets
- Fleet traffic management and multi-robot path coordination
- Energy-aware scheduling and charging strategies
- Human-robot teaming, operator interfaces, and teleoperation handoff
- Learning-based allocation (reinforcement learning, graph neural networks)