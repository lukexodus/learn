## Multi Robot Traffic and Resource Management


### Overview

When several robots share one physical space, they compete for **spatial resources** (corridors, intersections, doorways, elevators) and **service resources** (chargers, docking stations, workcells, conveyors, tool changers). **Traffic management** governs who moves where and when so that robots do not collide, block each other, or wait forever. **Resource management** governs exclusive or limited-capacity access to the non-spatial assets robots need to complete tasks.

A **behavior tree (BT)** is a tree of nodes ticked periodically, each returning `SUCCESS`, `FAILURE`, or `RUNNING`. A **finite state machine (FSM)** is a set of states with event-driven transitions. Both typically run on a single robot. Traffic and resource management sits in the coordination layer above them: it grants or denies permission to enter regions and use assets, and each robot's executive reacts to those grants.

**Key Points**

- Traffic problems fall into four classes: **collision** (safety), **deadlock** (circular waiting), **livelock** (motion without progress), and **starvation** (one robot is repeatedly passed over).
- Coordination approaches span a spectrum from fully centralized planning to fully decentralized reactive avoidance. Most real fleets are hybrid: a central or fleet-level layer reserves coarse resources, and each robot runs local collision avoidance.
- Multi-agent path finding (MAPF) is the formal core of centralized planning. Finding optimal solutions is NP-hard for common objectives, so large fleets use bounded-suboptimal or prioritized methods.
- Reservation of graph nodes, edges, and time windows is the dominant industrial pattern, because it is simple to reason about and to audit.
- Deadlock prevention (acquire resources in a fixed order, or all at once) is cheaper to reason about than deadlock detection and recovery, but it can reduce throughput.
- Chargers, docks, and workcells are capacity-limited resources. They need queues, leases, and fairness rules in the same way corridors do.
- Traffic logic is not a safety function. Collision protection belongs to safety-rated sensing and stopping on each robot, and the traffic layer reduces how often those functions trigger.

### Foundational Concepts

| Term | Definition |
| --- | --- |
| **Roadmap (lane graph)** | A directed graph whose vertices are waypoints and whose edges are drivable lanes. Fleet systems usually constrain robots to it. |
| **Shared resource** | Anything with limited simultaneous users: a lane segment, an intersection, a charger, a workstation. |
| **Capacity** | Maximum number of robots allowed in or on a resource at once (often 1). |
| **Reservation** | A time-bounded claim on a resource by a robot, granted by an arbiter. |
| **Lease** | A reservation that expires unless renewed, which reclaims resources from failed or silent robots. |
| **Critical section** | A region (such as a one-lane corridor or intersection) that must be occupied by at most one robot, or by robots traveling in one direction. |
| **Conflict** | Two robots planned to occupy the same resource (vertex), swap along the same edge, or pass through each other in opposite directions. |
| **Deadlock** | A set of robots, each holding a resource and waiting for one held by another in the set. |
| **Livelock** | Robots keep moving or replanning but make no net progress, such as two robots repeatedly dodging the same way. |
| **Starvation** | A robot waits unboundedly while others are repeatedly served. |
| **Makespan / sum of costs** | Standard MAPF objectives: the time the last robot arrives, or the total of all robots' path costs. |
| **Footprint** | The area a robot sweeps, including its body, payload, and safety margin. Reservations must cover the footprint, not just the center point. |

### The Four Failure Modes

The four failure modes have different causes and need different countermeasures.

| Failure | Cause | Typical Symptom | Primary Countermeasure |
| --- | --- | --- | --- |
| Collision | Overlapping footprints at the same time | Contact, safety stop | Reservation plus on-robot safety layer |
| Deadlock | Circular wait on exclusive resources | Robots stationary, each waiting on another | Resource ordering, all-or-nothing acquisition, detection and rollback |
| Livelock | Symmetric reactive behavior, constant replanning | Robots oscillate or circle | Asymmetry (priorities, random backoff), commitment |
| Starvation | Unfair arbitration | One robot waits indefinitely | Aging, FIFO queues, bounded bypass |

### Coordination Architectures

| Approach | How It Works | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Centralized planning** | One planner computes conflict-free paths for all robots | Can be optimal or near-optimal, full visibility | Single point of failure, poor scaling, needs reliable comms, brittle to execution delays |
| **Centralized reservation (traffic manager)** | Robots request resources, an arbiter grants or denies | Simple, auditable, works with heterogeneous robots | Arbiter is a bottleneck and single point of failure |
| **Decoupled / prioritized planning** | Robots plan sequentially, each treating higher-priority robots' paths as moving obstacles | Fast, scalable | Incomplete in general (may fail where a solution exists), result depends on priority order |
| **Decentralized negotiation** | Robots exchange intents and resolve conflicts peer to peer | No central bottleneck, tolerates partitions | Harder to prove deadlock freedom, more messaging |
| **Reactive local avoidance** | Each robot adjusts velocity from neighbor observations (velocity obstacles, ORCA, social-force models) | No communication required, fast | No global guarantees, can deadlock or livelock in narrow spaces |
| **Hybrid** | Fleet layer reserves coarse resources, local layer handles fine avoidance | Practical balance | More components to integrate |

```mermaid
flowchart TD
    A[Task allocator assigns goal] --> B[Robot requests route from fleet planner]
    B --> C[Planner computes path on lane graph]
    C --> D[Traffic manager checks resource availability]
    D -->|all granted| E[Robot executes segment]
    D -->|denied or partial| F[Robot waits at last safe point]
    F --> G{Timeout or priority change?}
    G -->|no| D
    G -->|yes| H[Replan or reroute]
    H --> C
    E --> I[Release resources behind robot]
    I --> J{Goal reached?}
    J -->|no| D
    J -->|yes| K[Report completion]
```

### Multi-Agent Path Finding (MAPF)

MAPF asks: given a graph and $k$ agents, each with a start and a goal vertex, find collision-free paths that minimize an objective. Time is discretized, and in each step an agent either moves to an adjacent vertex or waits.

#### Conflict Types

- **Vertex conflict**: agents $a_i$ and $a_j$ occupy the same vertex at time $t$.
- **Edge (swap) conflict**: $a_i$ moves $u \to v$ while $a_j$ moves $v \to u$ during the same step.
- **Following conflict** (some formulations): $a_j$ enters a vertex in the same step that $a_i$ leaves it. Whether this is forbidden depends on the model's assumptions about robot spacing.

Real robots have size, speed limits, and kinematic constraints, which classical MAPF ignores. Execution layers (such as plan-execution policies that preserve the order in which agents pass through shared vertices) help convert a discrete plan into robust real-world motion.

#### Objectives

$$\text{Makespan} = \max_i T_i \qquad\qquad \text{Sum of costs} = \sum_{i=1}^{k} T_i$$

where $T_i$ is the arrival time of agent $i$ at its goal.

#### Algorithm Families

| Algorithm | Idea | Properties |
| --- | --- | --- |
| **Cooperative A* (WHCA*)** | Agents plan one at a time in priority order against a space-time reservation table. The windowed variant plans only a limited horizon. | Fast, scalable, incomplete, suboptimal |
| **Conflict-Based Search (CBS)** | A high-level search over a constraint tree. When two agents conflict, branch by forbidding the conflicting move for each agent in turn, then replan only the affected agent. | Complete and optimal (sum of costs), exponential worst case |
| **Bounded-suboptimal CBS (ECBS)** | CBS with focal search to accept solutions within a factor $w$ of optimal | Much faster at larger scale, quality guarantee $\le w \cdot$ optimal |
| **Priority-based search** | Searches over priority orderings to repair failures of fixed-priority planning | Faster than CBS, incomplete in general |
| **Rule-based (Push and Swap, PIBT)** | Local rules move agents toward goals, pushing blockers aside. PIBT uses priority inheritance with one-step lookahead | Scales to very large fleets, generally suboptimal |
| **Learning-based** | Policies trained to imitate or reinforce collision-free behavior | Active research. Behavior outside the training distribution can be unpredictable |

Complexity: for common objectives (makespan, sum of costs), optimal MAPF is NP-hard. Hence practical systems choose bounded-suboptimal or rule-based methods and re-plan on a rolling horizon.

#### Example: Space-Time Reservation Planner

This is a compact prioritized (cooperative) planner on a grid. It demonstrates a reservation table, wait actions, and vertex and edge conflict checks.

```python
import heapq

MOVES = [(0, 0), (1, 0), (-1, 0), (0, 1), (0, -1)]   # wait + 4-connected moves


def plan_one(grid, start, goal, vertex_res, edge_res, horizon=60):
    """Space-time A* for one agent against a reservation table.

    vertex_res: set of (x, y, t) cells reserved at time t
    edge_res:   set of (x1, y1, x2, y2, t) moves reserved from t to t+1
    Returns a list of (x, y) positions indexed by time, or None.
    """
    h = lambda p: abs(p[0] - goal[0]) + abs(p[1] - goal[1])
    open_heap = [(h(start), 0, start, None)]
    parent, seen = {}, set()
    while open_heap:
        _, t, pos, prev = heapq.heappop(open_heap)
        if (pos, t) in seen:
            continue
        seen.add((pos, t))
        parent[(pos, t)] = prev
        if pos == goal and all((goal[0], goal[1], tt) not in vertex_res
                               for tt in range(t, horizon + 1)):
            path, key = [], (pos, t)
            while key is not None:
                path.append(key[0])
                key = parent[key]
            return path[::-1]
        if t >= horizon:
            continue
        for dx, dy in MOVES:
            nxt = (pos[0] + dx, pos[1] + dy)
            if not (0 <= nxt[0] < len(grid[0]) and 0 <= nxt[1] < len(grid)):
                continue
            if grid[nxt[1]][nxt[0]] == "#":
                continue
            if (nxt[0], nxt[1], t + 1) in vertex_res:
                continue
            # swap conflict: another agent moves nxt -> pos during [t, t+1]
            if (nxt[0], nxt[1], pos[0], pos[1], t) in edge_res:
                continue
            heapq.heappush(open_heap, (t + 1 + h(nxt), t + 1, nxt, (pos, t)))
    return None


def reserve(path, vertex_res, edge_res, horizon=60):
    for t, (x, y) in enumerate(path):
        vertex_res.add((x, y, t))
        if t + 1 < len(path):
            nx, ny = path[t + 1]
            edge_res.add((x, y, nx, ny, t))
    gx, gy = path[-1]                        # goal stays occupied after arrival
    for t in range(len(path), horizon + 1):
        vertex_res.add((gx, gy, t))


def cooperative_plan(grid, agents):
    """agents: list of (name, start, goal) in priority order."""
    vertex_res, edge_res, plans = set(), set(), {}
    for name, start, goal in agents:
        path = plan_one(grid, start, goal, vertex_res, edge_res)
        if path is None:
            print(f"{name}: no path under current reservations")
            plans[name] = None
            continue
        reserve(path, vertex_res, edge_res)
        plans[name] = path
    return plans


if __name__ == "__main__":
    grid = [
        ".....",
        ".###.",
        ".....",
    ]
    agents = [("R1", (0, 0), (4, 0)),
              ("R2", (4, 0), (0, 0))]        # head-on in the top corridor
    for name, path in cooperative_plan(grid, agents).items():
        print(name, "len", len(path) - 1, path)
```

Design notes:

- Priority order matters. Swapping the order of agents can change path lengths or even cause failure, which illustrates the incompleteness of prioritized planning.
- Reserving the goal cell for all later time steps prevents later agents from planning *through* a robot that has arrived and is stationary.
- Real systems add a safety radius (reserving neighboring cells), uncertainty padding on time, and replanning when a robot falls behind its schedule.

### Reservation-Based Traffic Management

Industrial fleets commonly use the lane graph as the unit of reservation.

#### What Gets Reserved

- **Vertices (waypoints)**: usually capacity 1, since a robot's footprint covers the node.
- **Edges (lanes)**: capacity can be greater than 1 for same-direction following if a minimum headway is enforced. Bidirectional lanes are often reserved as a *directional* resource (only one travel direction at a time).
- **Zones**: areas that cover several nodes and edges, such as an intersection or a narrow aisle, reserved as a single critical section.
- **Time windows**: a reservation $[t_{start}, t_{end}]$ for time-aware planning, or an open-ended claim that lasts until explicitly released.

#### Reservation Protocol

1. A robot asks for the next $k$ resources along its route (a **look-ahead window**, often called a claim horizon).
2. The arbiter grants resources that are free and not blocked by a higher-priority claim, and returns a grant up to the first denied resource.
3. The robot advances only as far as its grant.
4. As the robot clears resources, it releases them. The arbiter re-evaluates waiters.
5. Grants carry a **lease**. If heartbeats stop, the lease expires and the arbiter reclaims the resource, then flags the stuck robot for operator attention.

```python
import time
from collections import deque


class ResourceArbiter:
    """Grants exclusive leases on named resources, with FIFO queues and expiry."""

    def __init__(self, lease_s=10.0, clock=time.monotonic):
        self.lease_s = lease_s
        self.clock = clock
        self.owner = {}                    # resource -> (robot, expiry)
        self.queue = {}                    # resource -> deque of robots

    def _expire(self, now):
        for res, (robot, expiry) in list(self.owner.items()):
            if expiry <= now:
                print(f"lease on {res} held by {robot} expired")
                del self.owner[res]

    def request(self, robot, resource):
        """Return True if granted. Otherwise robot is enqueued (once)."""
        now = self.clock()
        self._expire(now)
        q = self.queue.setdefault(resource, deque())
        holder = self.owner.get(resource)
        if holder and holder[0] == robot:                 # idempotent re-request renews
            self.owner[resource] = (robot, now + self.lease_s)
            return True
        if holder is None and (not q or q[0] == robot):   # FIFO fairness
            if q and q[0] == robot:
                q.popleft()
            self.owner[resource] = (robot, now + self.lease_s)
            return True
        if robot not in q:
            q.append(robot)
        return False

    def release(self, robot, resource):
        holder = self.owner.get(resource)
        if holder and holder[0] == robot:
            del self.owner[resource]


if __name__ == "__main__":
    arb = ResourceArbiter(lease_s=5.0)
    print(arb.request("R1", "intersection_A"))   # True
    print(arb.request("R2", "intersection_A"))   # False (queued)
    arb.release("R1", "intersection_A")
    print(arb.request("R3", "intersection_A"))   # False (R2 is first in queue)
    print(arb.request("R2", "intersection_A"))   # True
```

**Output**

```text
True
False
False
True
```

Key properties demonstrated: idempotent re-requests, FIFO ordering (R3 cannot jump ahead of R2), and lease expiry as the recovery path for a robot that vanishes while holding a resource. A production arbiter would also persist its state, support priorities with aging, and run as a replicated service.

#### Multi-Resource Acquisition

A robot crossing an intersection may need several resources at once (the node, two lane segments, a door). Requesting them one at a time while holding earlier ones is how circular waits form.

- **All-or-nothing**: request the whole set atomically. Either every resource is granted or none are, so a robot never holds part of a set while waiting.
- **Fixed global ordering**: assign each resource a rank and always acquire in ascending rank. This breaks circular wait by construction.
- **Try-lock with backoff**: attempt acquisition, release everything on failure, wait a randomized interval, and retry. This avoids holding while waiting, at the cost of possible livelock without randomization.

### Deadlock

#### Necessary Conditions

Deadlock requires all four of the following (the Coffman conditions):

1. **Mutual exclusion**: resources cannot be shared.
2. **Hold and wait**: a robot holds one resource while waiting for another.
3. **No preemption**: resources cannot be forcibly taken away.
4. **Circular wait**: a cycle exists in which each robot waits for a resource held by the next.

Breaking any one condition prevents deadlock.

#### Typical Physical Deadlocks

- **Head-on in a one-lane corridor**: two robots enter from opposite ends.
- **Intersection gridlock**: four robots each enter from one side and wait for the next cell to clear.
- **Circular chain**: robots in a ring each waiting for the one ahead.
- **Dock contention**: one robot waits at a charger entrance for a robot that cannot leave because a third blocks the exit.

```mermaid
flowchart LR
    R1[Robot 1 holds Lane A] -->|waits for| LB[Lane B]
    LB -->|held by| R2[Robot 2]
    R2 -->|waits for| LC[Lane C]
    LC -->|held by| R3[Robot 3]
    R3 -->|waits for| LA[Lane A]
    LA -->|held by| R1
```

#### Wait-For Graph Detection

Build a directed graph with an edge $R_i \rightarrow R_j$ when robot $i$ waits for a resource held by robot $j$. A cycle in this graph is a deadlock.

```python
def find_deadlock(waits_for):
    """waits_for: dict robot -> robot it is waiting on (or None).
    Returns the list of robots in a cycle, or None."""
    for start in waits_for:
        seen, node = [], start
        while node is not None and node not in seen:
            seen.append(node)
            node = waits_for.get(node)
        if node is not None:                      # we revisited a node: cycle found
            return seen[seen.index(node):]
    return None


print(find_deadlock({"R1": "R2", "R2": "R3", "R3": "R1", "R4": None}))
print(find_deadlock({"R1": "R2", "R2": None, "R3": "R2"}))
```

**Output**

```text
['R1', 'R2', 'R3']
None
```

This simple version assumes each robot waits on at most one other robot. When a robot can wait on several, use a general directed-graph cycle search (depth-first search with a recursion stack).

#### Strategies

| Strategy | Mechanism | Trade-off |
| --- | --- | --- |
| **Prevention** | Break a Coffman condition (all-or-nothing acquisition, resource ordering) | Conservative. May reduce throughput. |
| **Avoidance** | Grant a request only if a safe completion sequence remains (banker's-algorithm style; one-way rules for critical sections) | Needs known maximum needs. Computation cost grows with fleet size. |
| **Detection and recovery** | Detect cycles, then break them by backing a robot up, rerouting, or preempting a resource | High utilization. Recovery motion must be safe. |
| **Ignore and escalate** | Time out and alert an operator | Acceptable only for rare, low-cost stalls |

**Recovery actions** (cheapest first): wait with timeout, reroute one robot to an alternate path, back one robot out to a pull-over or passing bay, preempt the lowest-priority robot's resource and replan, then escalate to an operator. Choose the victim by priority, then by how little progress is lost, and add aging so the same robot is not always the victim.

### Intersections and Critical Sections

#### Patterns

- **Mutex intersection**: a single token. Only the holder may cross. Simple and safe, but it limits throughput.
- **Directional lock for one-lane corridors**: any number of robots may travel in the same direction, and the opposite direction waits until the corridor empties. Add a **batch limit** or timeout so one direction cannot starve the other.
- **Slot-based (time-slot) reservation**: robots reserve a specific time window to cross, which approximates reservation-based intersection control used in autonomous-vehicle research. It needs accurate arrival-time prediction.
- **Pull-over / passing bays**: designed niches where a robot can step out of a corridor to let another pass. They give deadlock recovery a physical place to work.
- **Roundabout or one-way loops**: enforce a single travel direction on lanes to remove head-on conflicts at the cost of longer routes.

#### Elevators and Doors

Treat each as a resource with its own state machine. An elevator, for example, has states such as idle, called, doors open, loading, moving, and out-of-service, and a robot must hold a reservation for the car, the target floor, and the cabin space for the whole ride. Capacity limits (payload, mixed human and robot occupancy) are enforced by the building integration, and a robot must have a defined behavior if the elevator becomes unavailable mid-task.

### Priority, Fairness, and Anti-Starvation

Priority rules decide who yields in a conflict.

- **Static priority**: by robot role or mission class. Simple and predictable, but low-priority robots can starve.
- **Dynamic priority**: by remaining distance, waiting time, payload urgency, or deadline slack.
- **Aging**: increase a waiting robot's effective priority over time:

$$p_{eff}(i) = p_{base}(i) + \alpha \cdot t_{wait}(i)$$

where $\alpha$ sets how fast patience is rewarded. With aging, any waiting robot eventually outranks others, which bounds waiting time.

- **Bounded bypass**: limit how many times a robot can be overtaken at a resource.
- **Deterministic tie-breaking** (for example, lowest robot ID) is essential. Without it, replicas of the arbiter, or robots arbitrating peer to peer, can reach different answers.

### Decentralized and Reactive Methods

When communication is unreliable or the fleet is too dynamic for central planning, robots rely on local interaction rules.

- **Velocity Obstacle (VO) and Reciprocal Velocity Obstacle (RVO/ORCA)**: each robot computes the set of velocities that would lead to collision within a time horizon and picks the best admissible velocity. Reciprocal variants assume neighbors share the avoidance effort, which removes oscillation in open space.
- **Social-force and potential-field methods**: attraction to the goal, repulsion from neighbors. They are simple but prone to local minima and deadlock in narrow passages.
- **Right-of-way conventions** (such as "yield to the robot on your right" or "loaded robots have priority") provide the asymmetry that breaks symmetric livelock.
- **Intent sharing**: robots broadcast their next waypoints or time-stamped paths, allowing neighbors to plan around them without a central server.

Reactive methods give no global guarantee. They can fail in corridors, doorways, and dense crowds, so they are normally paired with a coarse-grained reservation layer.

### Non-Spatial Resource Management

#### Chargers and Docks

Chargers are scarce, slow, and critical. Typical policy elements:

- **Charge triggers**: send a robot to charge when state of charge (SoC) drops below a threshold $\theta_{low}$, or opportunistically when idle and below a higher threshold. Use hysteresis (charge up to $\theta_{high}$, not 100%) to balance availability against queueing.
- **Reserve margin**: the threshold must cover the energy needed to reach the *nearest available* charger, plus a buffer, not merely the energy to reach the nearest charger in free space.
- **Queueing**: a FIFO or priority queue per charger group, with a waiting area that does not block through-traffic.
- **Assignment**: choose the charger by estimated travel time plus expected queue wait, not by distance alone.
- **Preemption of charging**: allow a high-priority task to take a partially charged robot if its SoC is above a safety floor.

A simple model of charging need: if a robot consumes power $P$ (W) during operation and has usable energy $E$ (Wh), its remaining runtime is $t_{rem} = E / P$. The trigger threshold should satisfy:

$$E_{trigger} \ge P \cdot t_{to\_charger} + E_{margin}$$

#### Workcells, Stations, and Shared Tools

- Model each as a resource with capacity and a **service time** estimate.
- Use an **approach queue** outside the station, with a defined staging point per waiting slot.
- Make hand-offs explicit: the station reports ready, the robot reports arrived, and the transfer has a confirm step, so a lost message cannot leave both sides waiting.
- Enforce **mutual exclusion** between robots and humans or other machines at the workcell using safety-rated interlocks, not just software locks.

#### Bandwidth, Compute, and Wireless Resources

Fleets also share network capacity and, in cloud or edge architectures, compute. Measures such as message-rate limits, priority for safety and coordination traffic, and graceful behavior on link loss (local autonomy mode) are part of resource management.

#### Throughput Estimate for a Shared Resource

For a single-server resource (one charger or one workcell) with mean service time $S$ and robot arrival rate $\lambda$, utilization is:

$$\rho = \lambda S$$

Queueing theory shows that waiting time grows sharply as $\rho \to 1$, so sizing the number of chargers or stations for a utilization well below 1 (commonly in the 0.6 to 0.8 range as a starting design target, tuned by simulation) keeps queues stable. The exact waiting time depends on arrival and service variability.

### Fault Tolerance and Recovery

| Fault | Effect on Traffic | Response |
| --- | --- | --- |
| Robot stalls in a corridor | Blocks the lane for everyone | Mark the lane blocked, reroute others, dispatch assistance or tow, hold the lease until a human clears it |
| Robot loses communication | Lease expires, position unknown | Treat the last known footprint as occupied until confirmed, command a safe stop if possible |
| Arbiter or fleet manager fails | No new grants | Failover to a replica, robots finish the current segment and hold at the last granted safe point |
| Stale or wrong localization | Reserved path differs from actual position | Localization health checks, pad reservations, degrade to low-speed mode |
| Dynamic obstacle (human, pallet) | Lane physically blocked | Local avoidance first, then lane closure and rerouting |
| Delayed robot | Time-window reservations are violated | Plan-execution policy that preserves passing order, or reservation extension and replanning |

Principles:

- **Plan for delay**: time-window plans fail silently when execution slips. Prefer order-preserving execution (robots keep the planned *order* through each critical section even if timing changes) over strict timestamps.
- **Fail toward holding**: on loss of coordination, robots stop at a safe, non-blocking location where possible, never in the middle of an intersection.
- **Treat unknown as occupied**: an out-of-contact robot's last footprint stays reserved until it is confirmed clear.
- **Idempotent grants and releases**: a duplicated or delayed message must not corrupt reservation state.
- **Persist arbiter state** so a restart does not forget who holds what.

### Safety Considerations

- Traffic and resource logic is **not** a safety function. Each robot must keep its own safety-rated obstacle detection and stopping capability, independent of fleet software.
- Reservations reduce the frequency of close encounters, but they do not replace protective fields, speed limits, or emergency stops.
- Treat **human zones** (pedestrian crossings, shared aisles) as higher-priority resources, with reduced speed limits and conservative reservations.
- Exclude robots in protective stop or fault from the traffic plan, and keep their footprint reserved until a person confirms the area is clear.
- Never let a deadlock-recovery action (backing out, pulling over) exceed normal speed, force, or workspace limits.
- Formal verification of the system follows the applicable standards for the application (for example, ISO 3691-4 for driverless industrial trucks, ISO 10218 for industrial robots, and ISO 13849 for safety-related control systems). Consult the editions that apply to your deployment.

### Frameworks and Standards

| Technology | Role | Notes |
| --- | --- | --- |
| **Open-RMF** | Multi-fleet traffic scheduling and negotiation, building integration (doors, lifts) | Fleet adapters bridge vendor systems to a common traffic schedule. Specifics vary by release. |
| **VDA 5050** | Standard interface between a master controller and AGVs | Orders are sequences of nodes and edges, and the master can extend a horizon of released nodes to control progress |
| **MassRobotics interoperability** | Common status reporting between robots of different vendors | Focuses on interoperability of status data |
| **Nav2** | Single-robot navigation with costmaps and recovery behaviors | Multi-robot coordination is added by external layers |
| **Google OR-Tools / CP-SAT** | Constraint and routing solvers | Useful for scheduling reservations and charger assignment |
| **MAPF research code and benchmarks** | CBS, ECBS, PIBT, and the standard MAPF benchmark maps | Used to evaluate algorithms on common instances |

Message formats, defaults, and versions change over time, so verify details against current documentation for the release in use [Unverified for any specific version].

### Evaluation and Testing

**Metrics**

| Metric | Meaning |
| --- | --- |
| Throughput | Tasks or loads completed per hour |
| Makespan / sum of costs | Completion time or total path time for a batch |
| Wait time per resource | Time spent queued, indicating bottlenecks |
| Deadlock / livelock count | Occurrences per hour or per mission |
| Starvation indicator | Maximum and 95th-percentile waiting time per robot |
| Path efficiency | Actual path length divided by shortest unconstrained path |
| Near-miss and safety-stop count | Proxy for how often traffic logic leaves safety layers to intervene |
| Planning latency | Time to produce or update a conflict-free plan |
| Utilization of chargers and stations | Detects overloaded or idle resources |

**Test strategies**

- **Property tests** on the arbiter: at most one owner per exclusive resource, no grant after lease expiry, FIFO order preserved among equal priorities, and release is idempotent.
- **Scenario libraries**: head-on corridor, four-way intersection, ring, bottleneck door, charger rush, and a narrow passage with a stalled robot.
- **Simulation at scale**: sweep fleet size and arrival rate to find the point where throughput collapses or deadlock rates climb.
- **Fault injection**: drop or delay messages, kill robots mid-segment, freeze the arbiter, and corrupt localization, then verify recovery behaviors.
- **Replay testing**: replay recorded fleet logs against a new arbiter version and compare grants and decisions.
- **Soak tests**: run for long durations to expose starvation, leaked reservations, and queue growth.

### Design Guidelines and Anti-Patterns

| Anti-Pattern | Why It Hurts | Better Practice |
| --- | --- | --- |
| Reserving only the robot's center point | Footprints and swept areas collide | Reserve the full footprint plus margin |
| Holding resources while waiting for others | Creates circular waits | All-or-nothing acquisition or global ordering |
| No lease on reservations | A silent robot blocks a resource forever | Leases with heartbeats and automatic reclaim |
| Strict time-window plans with no delay handling | One late robot invalidates the plan | Order-preserving execution and replanning |
| Fixed static priorities only | Low-priority robots starve | Aging and bounded bypass |
| Symmetric reactive rules with no tie-breaker | Livelock in narrow spaces | Deterministic or randomized asymmetry |
| Charging only when empty | Robots strand themselves, queues spike | Threshold with reserve margin and hysteresis |
| Treating traffic software as a safety layer | Unsafe if software fails | Keep independent safety-rated protection on each robot |
| Central arbiter with no failover | One failure halts the fleet | Replication and defined hold behavior |
| Ignoring unknown robot positions | Collisions with out-of-contact robots | Keep last known footprint reserved |
| Recovering from deadlock by always victimizing the same robot | Starves that robot | Choose victims with aging and progress loss in mind |
| No pull-over or passing areas in a layout | Deadlock recovery has no physical space | Include bays and loops in facility design |

**Conclusion**

Multi robot traffic and resource management keeps a shared fleet safe, live, and productive. Conflicts are avoided or resolved through MAPF-style planning, reservation of lane-graph elements, directional locks on critical sections, and local avoidance on each robot. Deadlock is prevented through ordered or atomic resource acquisition and handled through wait-for-graph detection with graded recovery, while starvation is bounded by aging and FIFO queues. Chargers, docks, and workcells follow the same discipline of capacity, queues, and leases, with utilization kept comfortably below saturation. Robust systems assume delays, lost messages, and failed robots: they use leases, idempotent grants, order-preserving execution, and conservative handling of unknown positions. The traffic layer reduces risk and improves throughput, while collision protection stays with the independent safety functions on each robot.

**Related Topics**

- Multi-agent path finding variants (lifelong MAPF, MAPF with kinematic constraints, MAPF with delay probabilities)
- Conflict-Based Search and its enhancements (ECBS, CBS with symmetry reasoning)
- Plan-execution policies and temporal plan networks for delay robustness
- Velocity obstacle methods (RVO, ORCA) and local collision avoidance
- Open-RMF architecture, fleet adapters, and building integration
- VDA 5050 orders, horizons, and master-controller design
- Queueing theory for chargers, stations, and warehouse flow
- Warehouse layout design: lane graphs, one-way rules, and passing bays
- Distributed consensus and leader election for fleet coordinators
- Human-robot shared spaces and speed-and-separation monitoring
- Energy-aware fleet scheduling and opportunity charging