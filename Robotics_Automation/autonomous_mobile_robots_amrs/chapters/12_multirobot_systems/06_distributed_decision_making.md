## Distributed Decision Making


### Overview

Distributed decision making is the set of methods by which a team of Autonomous Mobile Robots (AMRs) reaches coordinated choices (task allocation, path priority, formation, map agreement, resource access) without relying on a single central planner that holds all state and issues all commands. Each robot computes locally from its own sensing plus information exchanged with neighbors, and the team-level behavior emerges from these local computations and interactions.

For AMR fleets in warehouses, hospitals, agriculture, and search-and-rescue, distributed approaches matter because centralized architectures create a single point of failure, a communication bottleneck, and a computational bottleneck that grows with fleet size. Distributed architectures trade optimality guarantees and simplicity for scalability, robustness to failures, and tolerance of intermittent communication.

**Key Points**

- Decision authority is spread across robots; no single node is required for the team to keep functioning.
- Robots exchange limited information (state, bids, votes, intents) over a communication graph that may be sparse, delayed, lossy, or time-varying.
- Core problem classes: consensus, task allocation, distributed optimization, coordination and conflict resolution, distributed estimation, and collective (swarm) decision making.
- Guarantees depend on assumptions about the communication graph (connectivity), synchrony, and failure model (crash versus Byzantine). Behavior may vary by implementation and network conditions.

### Architectures: Centralized, Decentralized, Distributed, Hybrid

| Architecture | Decision locus | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Centralized | One planner (fleet manager) | Global optimality, simple reasoning | Single point of failure, scaling limits, needs reliable links |
| Decentralized | Each robot decides independently, little or no communication | Very robust, low bandwidth | Poor coordination, possible conflicts |
| Distributed | Robots decide locally and negotiate via peer communication | Scalable, fault tolerant, near-global quality possible | Convergence time, message overhead, complex analysis |
| Hybrid (hierarchical) | Central layer for strategy, distributed layer for execution | Practical balance, common in industry | Needs clear interface between layers |

[Inference] Most deployed warehouse fleets are hybrid: a central traffic and task manager plus robot-level local autonomy for obstacle avoidance and short-horizon conflict resolution.

```mermaid
flowchart LR
    subgraph Centralized
        C[Fleet Manager] --> R1[AMR 1]
        C --> R2[AMR 2]
        C --> R3[AMR 3]
    end
    subgraph Distributed
        D1[AMR 1] <--> D2[AMR 2]
        D2 <--> D3[AMR 3]
        D1 <--> D3
    end
```

### Communication Graph Model

The team is modeled as a graph $G = (V, E)$ where each vertex $v_i \in V$ is a robot and an edge $(i,j) \in E$ exists when robots $i$ and $j$ can exchange messages (for example, within radio range).

- **Adjacency matrix** $A$: $a_{ij} > 0$ if $j$ is a neighbor of $i$.
- **Degree matrix** $D$: diagonal with $d_{ii} = \sum_j a_{ij}$.
- **Graph Laplacian**:

$$L = D - A$$

The second-smallest eigenvalue $\lambda_2(L)$, the algebraic connectivity, indicates how well connected the graph is and influences consensus convergence speed. A connected undirected graph has $\lambda_2 > 0$.

Graphs can be static or switching (robots move in and out of range), directed or undirected, and delayed or lossy. Most convergence proofs require some form of repeated (joint) connectivity over time.

### Consensus Algorithms

Consensus drives all robots to agree on a quantity (a common heading, rendezvous point, estimate of a value, or a shared clock) using only neighbor information.

#### Average Consensus

Each robot $i$ holds a state $x_i$ and updates continuously:

$$\dot{x}_i = \sum_{j \in \mathcal{N}_i} a_{ij}\,(x_j - x_i)$$

or in stacked form $\dot{x} = -Lx$. In discrete time with step $\epsilon$:

$$x_i[k+1] = x_i[k] + \epsilon \sum_{j \in \mathcal{N}_i} a_{ij}\,(x_j[k] - x_i[k])$$

For a connected undirected graph and $0 < \epsilon < 1/d_{max}$ (where $d_{max}$ is the maximum degree), all states converge to the average of the initial values:

$$\lim_{k \to \infty} x_i[k] = \frac{1}{n}\sum_{j=1}^{n} x_j[0]$$

#### Max and Min Consensus

Each robot repeatedly takes the maximum (or minimum) of its own value and its neighbors' values. It converges in at most the graph diameter number of rounds and is used for leader election (highest ID wins) and for propagating global bounds.

#### Consensus Example

**Example**

```python
import numpy as np

# Ring of 5 robots: each neighbors the two adjacent robots
n = 5
A = np.zeros((n, n))
for i in range(n):
    A[i, (i + 1) % n] = 1
    A[i, (i - 1) % n] = 1

deg = A.sum(axis=1)
eps = 0.3                      # must satisfy eps < 1 / max degree
x = np.array([10.0, 2.0, 7.0, 4.0, 12.0])   # initial local values
target = x.mean()

for k in range(60):
    x = x + eps * (A @ x - deg * x)

print("final states:", np.round(x, 4))
print("true average:", target)
```

**Output**

```text
final states: [7. 7. 7. 7. 7.]
true average: 7.0
```

All robots converge to the initial average using only neighbor exchanges. The number of iterations needed depends on $\lambda_2(L)$ and $\epsilon$.

#### Consensus Variants Relevant to AMRs

- **Rendezvous and formation consensus**: robots agree on a meeting point or converge to offsets from a shared reference.
- **Consensus with time delays and packet loss**: convergence holds under bounded delays for suitably small gains. [Inference] Tolerable delay bounds are typically inversely related to $\lambda_{max}(L)$.
- **Finite-time and fixed-time consensus**: nonlinear protocols with convergence-time bounds, useful when deadlines matter.
- **Consensus on directions and rotations**: state lives on a manifold (for example SO(3)), requiring manifold-aware updates.

### Distributed Task Allocation

Task allocation assigns tasks (pick orders, inspection points, coverage regions) to robots to optimize a team objective such as total cost, makespan, or utility.

#### Problem Formulation

Given robots $R$ and tasks $T$ with cost $c_{ij}$ for robot $i$ performing task $j$, the single-assignment problem is:

$$\min \sum_{i \in R}\sum_{j \in T} c_{ij}\,x_{ij}$$

subject to

$$\sum_{j} x_{ij} \le 1 \;\; \forall i, \qquad \sum_{i} x_{ij} = 1 \;\; \forall j, \qquad x_{ij} \in \{0,1\}$$

Centrally this is the linear assignment problem (solvable by the Hungarian algorithm in polynomial time). Distributed methods approximate or match it through local exchanges.

#### Market-Based and Auction Methods

Robots act as self-interested agents that bid for tasks.

1. A task is announced (or each robot detects tasks locally).
2. Each robot computes a bid reflecting marginal cost or utility.
3. Bids are exchanged; the lowest-cost bidder wins the task.
4. Winners commit; the process repeats for remaining tasks.

Variants:

- **Contract Net Protocol (CNP)**: a manager announces, contractors bid, and the manager awards. It is partially centralized per task.
- **Sequential single-item auctions**: tasks are auctioned one at a time; each bid accounts for the robot's current task bundle.
- **Combinatorial auctions**: bids on bundles capture synergies but the winner determination problem is computationally hard.
- **Distributed auction algorithm (Bertsekas)**: prices rise until an assignment is stable; converges to an assignment within a bounded slack of optimal for a bounded price increment.

#### Consensus-Based Bundle Algorithm (CBBA)

CBBA combines auction-based bundle building with a consensus phase on winning bids, handling multi-task bundles per robot.

- **Phase 1, bundle construction**: each robot greedily adds tasks to its bundle, choosing the task with the highest marginal score, and records bid values.
- **Phase 2, conflict resolution**: robots exchange winning-bid and winner-ID vectors with neighbors and apply deterministic rules to resolve conflicts (the higher bid wins, with ID tie-breaking); a robot releases a task and all tasks added after it in its bundle when it loses that task.

Under diminishing marginal gains (submodular scores), CBBA is reported to converge to a conflict-free assignment and to provide an approximation guarantee of about 50 percent of optimal. [Inference] In practice, solution quality is often considerably better than this worst-case bound.

```mermaid
flowchart TD
    A[Robot builds bundle greedily by marginal score] --> B[Broadcast winning bids and winner IDs to neighbors]
    B --> C[Receive neighbor bid tables]
    C --> D{Conflict on a task?}
    D -- No --> E[Keep bundle]
    D -- Yes --> F[Apply rule: higher bid wins, tie-break by ID]
    F --> G[Loser releases task and all later tasks in bundle]
    G --> A
    E --> H{All tables stable?}
    H -- No --> B
    H -- Yes --> I[Execute assigned bundle]
```

#### Threshold-Based and Emergent Allocation

Inspired by social insects, each robot has a response threshold $\theta_{ik}$ for task type $k$ and a stimulus $s_k$. The probability of engaging is commonly modeled as:

$$P(\text{engage}) = \frac{s_k^2}{s_k^2 + \theta_{ik}^2}$$

This needs almost no communication but provides only statistical, non-optimal allocation.

#### Comparison of Allocation Methods

| Method | Communication | Optimality | Handles bundles | Typical use |
| --- | --- | --- | --- | --- |
| Hungarian (central) | Full | Optimal (single assignment) | No | Baseline |
| Sequential auction | Moderate | Near-optimal in practice | Implicit | Warehouse order assignment |
| CBBA | Neighbor exchange | Approximation guarantee | Yes | Multi-task, time-windowed missions |
| Contract Net | Manager-bidder | Heuristic | Limited | Dynamic task arrival |
| Threshold response | Minimal | Statistical | No | Swarms with weak communication |

### Distributed Optimization

Many team decisions can be posed as minimizing a sum of local objectives:

$$\min_{x} \sum_{i=1}^{n} f_i(x)$$

where $f_i$ is known only to robot $i$.

- **Distributed (sub)gradient descent**: each robot averages neighbor estimates and steps along its local gradient: $x_i[k+1] = \sum_j w_{ij} x_j[k] - \alpha_k \nabla f_i(x_i[k])$, where $W$ is a doubly stochastic weight matrix.
- **ADMM (Alternating Direction Method of Multipliers)**: decomposes the problem with consensus constraints and dual variables; widely used for distributed model predictive control and estimation.
- **Distributed MPC**: each robot solves a local trajectory optimization coupled to neighbors through constraints or shared predictions, exchanging planned trajectories.
- **Potential games**: if the team utility forms a potential game, local best-response dynamics converge to a Nash equilibrium, giving a principled basis for distributed decisions such as coverage.

[Inference] Convergence rates and communication cost per iteration vary considerably with problem convexity and graph connectivity, so measure on the target fleet.

### Coordination and Conflict Resolution

#### Distributed Multi-Robot Path Coordination

- **Prioritized planning**: robots have a priority order; each plans a path avoiding higher-priority robots' reserved trajectories. Distributed variants exchange reservations. It is fast but incomplete (may fail even when solutions exist).
- **Conflict-Based Search (CBS)**: central by default; decentralized adaptations resolve conflicts locally. [Unverified] Fully distributed CBS variants differ across publications in guarantees and message complexity.
- **Reservation and token passing**: in narrow corridors or intersections, a robot must hold a token or reservation before entering, preventing deadlock when combined with ordering rules.
- **Reciprocal Velocity Obstacles (RVO/ORCA)**: each robot computes collision-free velocities assuming neighbors share the avoidance effort, requiring no explicit negotiation beyond observing velocities.

#### Deadlock and Livelock

- **Deadlock**: robots wait on each other cyclically (four robots at an intersection each blocking the next).
- **Livelock**: robots keep moving without progress (oscillating avoidance).
- Mitigations include global priority ordering, randomized back-off, timeouts with retreat maneuvers, dedicated bypass zones, and lock-ordering on shared resources.

### Distributed State Estimation and Shared Situational Awareness

Team decisions require a consistent view of the world.

- **Consensus-based Kalman filtering**: robots run local Kalman filters and fuse estimates via consensus on information-form quantities.
- **Covariance intersection**: fuses estimates whose cross-correlations are unknown, avoiding overconfidence from double counting:

$$P_{fused}^{-1} = \omega P_a^{-1} + (1 - \omega) P_b^{-1}$$



$$P_{fused}^{-1}\hat{x}_{fused} = \omega P_a^{-1}\hat{x}_a + (1 - \omega) P_b^{-1}\hat{x}_b$$

with $\omega \in [0,1]$ chosen, for example, to minimize the trace of $P_{fused}$.

- **Distributed SLAM and map merging**: robots exchange submaps or factor-graph fragments; inter-robot loop closures trigger joint optimization (for example, via distributed pose graph optimization).
- **Gossip protocols**: randomly chosen pairs exchange and merge state, spreading information probabilistically with low coordination overhead.

### Collective (Swarm) Decision Making

When robots must agree on a discrete choice (which site to inspect, which path to take), bio-inspired collective decision mechanisms apply.

- **Voter model**: each robot adopts the opinion of a randomly chosen neighbor; reaches consensus but not necessarily on the best option.
- **Majority rule**: a robot adopts the majority opinion of a small local group; converges faster and is biased toward the initially larger opinion group.
- **Direct modulation of positive feedback (honeybee-inspired)**: robots advertise an option for a duration proportional to its quality, so better options recruit more supporters.
- **Cross-inhibition**: supporters of one option can suppress supporters of others, helping break deadlocks between similar-quality options.

These methods provide speed-versus-accuracy trade-offs that are usually analyzed with mean-field differential equations and validated in simulation. [Inference] Real-robot results depend strongly on communication range and density.

### Byzantine and Failure Tolerance

- **Crash failures**: a robot stops responding. Timeouts and heartbeat messages let others reassign its tasks.
- **Byzantine failures**: a robot sends arbitrary or malicious data. Consensus that tolerates $f$ Byzantine agents generally needs more than $3f$ agents in total for classic agreement problems, and network connectivity of at least $2f+1$ for some settings.
- **Resilient consensus (W-MSR, mean-subsequence-reduced)**: each robot discards the $f$ largest and $f$ smallest neighbor values relative to its own before averaging. It requires a sufficiently robust graph structure.
- **Distributed consensus protocols (Raft, Paxos)**: provide replicated agreement on a log of decisions among a fleet's compute nodes, tolerant of crash failures (not Byzantine) when a majority survives. They suit fleet-level configuration and task ledger consistency rather than fast motion control.

### Communication Constraints

| Constraint | Effect | Common mitigation |
| --- | --- | --- |
| Limited bandwidth | Cannot share raw sensor data | Share compressed maps, bids, intents |
| Latency and jitter | Stale state, race conditions | Timestamps, prediction, bounded-delay analysis |
| Packet loss | Missed bids or votes | Retransmission, redundancy, gossip |
| Range limits and disconnection | Partitioned network | Connectivity maintenance, store-and-forward |
| Asynchrony | No global round structure | Asynchronous algorithms, event-triggered updates |

**Event-triggered communication** transmits only when local state deviates from the last-broadcast value by more than a threshold, which reduces traffic while preserving convergence to a bounded neighborhood of consensus.

### Middleware and Implementation

- **ROS 2 with DDS**: publish/subscribe with configurable Quality of Service (reliability, durability, deadline); commonly used for inter-robot topics with namespaces, and discovery across a wireless network needs careful configuration.
- **Open-RMF (Robotics Middleware Framework)**: an open-source framework for multi-fleet interoperability, traffic scheduling, and shared resources in facilities. [Unverified] Consult current documentation for its exact distribution of decision authority between the traffic schedule and fleet adapters.
- **Zenoh, MQTT, and similar protocols**: alternatives for constrained or wide-area links. [Unverified] Suitability depends on the specific deployment and version.
- **Time synchronization**: use NTP or PTP so timestamps in bids and reservations are comparable.
- **Message design**: keep messages small and idempotent, include sender ID, sequence number, and timestamp, so duplicated or reordered packets do not corrupt decisions.

**Example**

A minimal distributed auction round using neighbor-limited bidding:

```python
import random

class Robot:
    def __init__(self, rid, pos):
        self.id = rid
        self.pos = pos
        self.won = {}          # task_id -> (bid, winner_id)

    def bid(self, task_pos):
        # lower cost = higher score
        return -(abs(self.pos[0] - task_pos[0]) + abs(self.pos[1] - task_pos[1]))

def auction(robots, tasks, neighbors, rounds=10):
    for r in robots:
        r.won = {t: (float("-inf"), None) for t in tasks}
    for _ in range(rounds):
        # Each robot bids on tasks it hasn't lost yet
        for r in robots:
            for t, tpos in tasks.items():
                b = r.bid(tpos)
                if b > r.won[t][0]:
                    r.won[t] = (b, r.id)
        # Gossip: adopt the best bid seen among neighbors, ID tie-break
        snapshot = {r.id: dict(r.won) for r in robots}
        for r in robots:
            for n in neighbors[r.id]:
                for t in tasks:
                    nb = snapshot[n][t]
                    cur = r.won[t]
                    if nb[0] > cur[0] or (nb[0] == cur[0] and nb[1] is not None
                                          and (cur[1] is None or nb[1] < cur[1])):
                        r.won[t] = nb
    return {t: robots[0].won[t][1] for t in tasks}

robots = [Robot(0, (0, 0)), Robot(1, (5, 0)), Robot(2, (10, 0))]
tasks = {"A": (1, 0), "B": (6, 0), "C": (11, 0)}
neighbors = {0: [1], 1: [0, 2], 2: [1]}   # line topology
print(auction(robots, tasks, neighbors))
```

**Output**

```text
{'A': 0, 'B': 1, 'C': 2}
```

Each robot wins the nearest task even though robots 0 and 2 are not direct neighbors: information about winning bids propagates through robot 1 across rounds. This sketch allows one winner per task but does not enforce one task per robot; a full implementation adds that constraint (as in CBBA).

### Evaluation Metrics

- **Solution quality**: total cost, makespan, or utility relative to a centralized optimum.
- **Convergence time**: rounds or seconds until assignments or states stabilize.
- **Communication overhead**: messages and bytes per robot per decision.
- **Scalability**: performance as robot count grows.
- **Robustness**: performance under robot loss, message drops, and network partitions.
- **Throughput and deadlock rate** in traffic scenarios.
- **Fairness and utilization**: balance of workload among robots.

### Design Guidelines for AMR Fleets

1. **Separate time scales**: use distributed methods for seconds-to-minutes decisions (allocation, coordination) and local reactive control for milliseconds-level safety.
2. **Design for partition**: each robot should degrade gracefully to safe local behavior when disconnected.
3. **Keep decisions idempotent and versioned** so replayed or reordered messages are harmless.
4. **Use deterministic tie-breaking** (IDs) to prevent symmetric conflicts.
5. **Limit information shared** to what neighbors need, reducing bandwidth and exposure to stale data.
6. **Validate in simulation** with injected delays, drops, and robot failures before hardware trials.
7. **Keep a certified safety layer** independent of the distributed decision logic; distributed decisions should not be the sole guarantee of collision avoidance. Behavior may vary by platform and configuration.

### Illustration: Information Flow in a Distributed Team

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 280" width="640" height="280" font-family="sans-serif" font-size="12">
<text x="320" y="20" text-anchor="middle" font-weight="bold">Distributed Decision Loop per Robot (svg_diagram)</text>
<rect x="30" y="50" width="120" height="55" fill="#dbeafe" stroke="#1e40af" />
<text x="90" y="74" text-anchor="middle">Local sensing</text>
<text x="90" y="92" text-anchor="middle">and state</text>
<rect x="190" y="50" width="120" height="55" fill="#dcfce7" stroke="#166534" />
<text x="250" y="74" text-anchor="middle">Exchange with</text>
<text x="250" y="92" text-anchor="middle">neighbors</text>
<rect x="350" y="50" width="120" height="55" fill="#fef9c3" stroke="#854d0e" />
<text x="410" y="74" text-anchor="middle">Local decision</text>
<text x="410" y="92" text-anchor="middle">(bid / vote / update)</text>
<rect x="510" y="50" width="100" height="55" fill="#fee2e2" stroke="#991b1b" />
<text x="560" y="74" text-anchor="middle">Act</text>
<text x="560" y="92" text-anchor="middle">(move, execute)</text>
<line x1="150" y1="77" x2="190" y2="77" stroke="#333" marker-end="url(#arr)" />
<line x1="310" y1="77" x2="350" y2="77" stroke="#333" marker-end="url(#arr)" />
<line x1="470" y1="77" x2="510" y2="77" stroke="#333" marker-end="url(#arr)" />
<path d="M560 105 L560 170 L90 170 L90 105" fill="none" stroke="#333" marker-end="url(#arr)" />
<text x="325" y="188" text-anchor="middle">Environment and neighbors change; loop repeats</text>
<rect x="190" y="215" width="280" height="40" fill="#f3e8ff" stroke="#6b21a8" />
<text x="330" y="240" text-anchor="middle">Neighbor robots run the same loop asynchronously</text>
<line x1="330" y1="215" x2="250" y2="105" stroke="#333" stroke-dasharray="4" marker-end="url(#arr)" />
</svg>

### Conclusion

Distributed decision making lets AMR teams coordinate through local computation and neighbor communication rather than a single planner. Consensus supplies agreement on shared quantities, auction and bundle methods such as CBBA supply task allocation, distributed optimization and prioritized or reciprocal planning supply coordination, and collective decision models supply lightweight swarm behavior. The practical design choices center on the communication graph, the failure model, and the time scale of each decision, and deployed systems usually combine distributed logic with a central traffic layer and an independent safety layer. Convergence and optimality claims depend on the stated assumptions, so they should be verified under realistic network conditions.

### Related Topics

- Graph Laplacian spectral analysis and consensus convergence rates
- Consensus-Based Bundle Algorithm (CBBA) and its extensions
- Multi-robot task allocation taxonomies (ST-SR-IA, MT-MR)
- Distributed model predictive control and ADMM
- Multi-agent path finding (MAPF), CBS, and prioritized planning
- Reciprocal collision avoidance (ORCA) for multi-robot navigation
- Distributed SLAM and inter-robot loop closure
- Resilient consensus and Byzantine fault tolerance
- Open-RMF and multi-fleet traffic management
- Swarm robotics and collective decision-making models
- Communication-aware planning and connectivity maintenance