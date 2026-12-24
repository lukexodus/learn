## Centralized versus Decentralized Control


### Scope and Context

**Centralized control** places decision-making for the whole system in a single controller that gathers all relevant state, computes all commands, and distributes them to actuators or agents. **Decentralized control** distributes decision-making across multiple controllers, each acting on local information (and possibly limited communication) to command its own portion of the system. **Distributed control** is often used as a near-synonym, though it usually emphasizes cooperation through communication between the local controllers. Hybrids (hierarchical, federated, and partially centralized designs) dominate practice.

The choice applies at several scales in robotics:

- **Within one robot**: a central computer commanding all joints versus per-joint or per-limb drive controllers.
- **Within a robot software stack**: a monolithic control node versus independently scheduled components.
- **Across multiple robots**: a fleet manager assigning all motions versus robots negotiating or following local rules.
- **Across a plant or cell**: a central PLC versus networked intelligent devices.

**Terminology refresher:**

- **Single point of failure (SPOF)**: A component whose failure disables the whole system.
- **Information structure**: Which controller has access to which measurements and when.
- **Consensus**: A distributed process by which agents converge to a common value using only neighbor communication.
- **Communication graph**: A graph whose nodes are agents and whose edges are communication links.
- **Optimality gap**: Difference in performance between a decentralized solution and the best centralized one.
- **Time-triggered vs event-triggered communication**: Periodic exchange versus exchange only upon defined events.

---

### 1. Architectural Spectrum

```mermaid
flowchart LR
    subgraph CEN[Centralized]
        C0[Central Controller] --> A1[Actuator 1]
        C0 --> A2[Actuator 2]
        C0 --> A3[Actuator 3]
        S1[Sensor 1] --> C0
        S2[Sensor 2] --> C0
        S3[Sensor 3] --> C0
    end
    subgraph HIER[Hierarchical / Hybrid]
        H0[Supervisor] --> H1[Local Controller 1]
        H0 --> H2[Local Controller 2]
        H1 --> HA1[Actuator 1]
        H2 --> HA2[Actuator 2]
        H1 -.->|status| H0
        H2 -.->|status| H0
    end
    subgraph DEC[Decentralized / Distributed]
        D1[Controller 1] <--> D2[Controller 2]
        D2 <--> D3[Controller 3]
        D1 <--> D3
        D1 --> DA1[Actuator 1]
        D2 --> DA2[Actuator 2]
        D3 --> DA3[Actuator 3]
    end
```

| Property | Centralized | Hierarchical / Hybrid | Decentralized / Distributed |
| --- | --- | --- | --- |
| Decision authority | One controller | Supervisor sets goals, locals execute | Each controller decides locally |
| Information needed per controller | Global | Global at top, local below | Local plus neighbor messages |
| Communication pattern | Star (hub and spoke) | Tree | Mesh or graph |
| Optimality potential | Highest (global view) | High | Lower, unless coordination is strong |
| Scalability | Limited by central compute and bandwidth | Moderate to good | Good |
| Single point of failure | Yes (central node) | Partial | Reduced |
| Latency to actuator | Includes network and central compute | Local loops fast | Local loops fast |
| Design and verification | Simpler to reason about | Moderate | Harder (emergent interactions) |

---

### 2. Formal Perspective

#### 2.1 Centralized Formulation

For $N$ subsystems with states $x_i$ and inputs $u_i$, a centralized controller computes all inputs from the full state:

$$u = \begin{bmatrix} u_1 \\ \vdots \\ u_N \end{bmatrix} = K\,x, \qquad x = \begin{bmatrix} x_1 \\ \vdots \\ x_N \end{bmatrix}$$

with $K$ a full (dense) gain matrix. For linear systems $\dot{x} = Ax + Bu$, the LQR solution minimizing

$$J = \int_0^\infty \left(x^\top Q x + u^\top R u\right) dt$$

is $K = -R^{-1}B^\top P$ with $P$ solving the algebraic Riccati equation

$$A^\top P + PA - PBR^{-1}B^\top P + Q = 0$$

The optimal centralized $K$ is generally dense, meaning every input depends on every state.

#### 2.2 Decentralized Formulation

A decentralized controller imposes a **sparsity structure** on $K$. In the fully decentralized case, $K$ is block diagonal:

$$K_{\text{dec}} = \operatorname{blockdiag}(K_1, \dots, K_N), \qquad u_i = K_i\, x_i$$

In the distributed case, $K$ has a sparsity pattern given by the communication graph, so $u_i$ depends on $x_i$ and the states of neighbors $\mathcal{N}_i$:

$$u_i = K_{ii}\, x_i + \sum_{j \in \mathcal{N}_i} K_{ij}\, x_j$$

Constraining $K$ to a structure means the achievable cost satisfies $J_{\text{dec}} \ge J_{\text{cen}}$, with the difference being the **price of decentralization**. Optimal structured control is in general a hard problem, and its tractability depends on the information structure (for example, quadratic invariance conditions determine when the problem is convex) [known result in decentralized control theory].

#### 2.3 Interaction and Stability

When subsystems are coupled, $\dot{x}_i = A_i x_i + B_i u_i + \sum_{j \ne i} A_{ij} x_j$, independently designed local controllers can be unstable together even if each is stable in isolation. A sufficient condition (small-gain style) requires that the coupling strengths be small relative to the local stability margins:

$$\sum_{j \ne i} \lVert A_{ij} \rVert \cdot \gamma_j < 1 \quad \text{(schematic form; exact condition depends on norms and gains)}$$

where $\gamma_j$ denotes the gain of subsystem $j$. In practice, decentralized design relies on weak coupling, time-scale separation, or explicit coordination to guarantee stability.

---

### 3. Centralized Control in Robotics

#### 3.1 Typical Forms

| Form | Description |
| --- | --- |
| Central motion controller | One real-time computer runs kinematics, dynamics, and control for all joints, sending torque or velocity commands over a fieldbus |
| Central fleet manager | A server plans paths and assigns tasks for all robots (for example, warehouse traffic control) |
| Monolithic control node | All perception, planning, and control in one process |
| Central PLC | One PLC scans inputs and commands all outputs in a cell |

#### 3.2 Example: Multi-Joint Computed-Torque Control

A centralized manipulator controller uses the full dynamics model:

$$\tau = M(q)\,\big(\ddot{q}_d + K_d(\dot{q}_d - \dot{q}) + K_p(q_d - q)\big) + C(q,\dot{q})\dot{q} + g(q)$$

where $M(q)$ is the inertia matrix, $C$ the Coriolis and centrifugal terms, and $g$ gravity. The **off-diagonal terms of $M(q)$** couple joints, so the central computation accounts for interaction exactly (given an accurate model). A decentralized alternative uses independent per-joint PID controllers, treating coupling as a disturbance.

```python
import numpy as np

def computed_torque(q, dq, q_d, dq_d, ddq_d, Kp, Kd, model):
    e, de = q_d - q, dq_d - dq
    v = ddq_d + Kd @ de + Kp @ e                # outer-loop acceleration command
    return model.M(q) @ v + model.C(q, dq) @ dq + model.g(q)   # centralized inverse dynamics
```

#### 3.3 Advantages

- **Global optimality potential**: Full information supports joint optimization, coordinated trajectories, and exact interaction compensation.
- **Simpler reasoning and verification**: One place holds the logic and state; behavior is more predictable.
- **Consistent world view**: One authoritative model avoids disagreement between agents.
- **Easier deadlock and conflict avoidance** in multi-robot settings (for example, central reservation of intersections).
- **Simpler debugging and logging**.

#### 3.4 Disadvantages

- **Single point of failure**: Loss of the central node or its network halts the system.
- **Scalability limits**: Computation grows with the number of agents (centralized multi-agent path planning is computationally hard as agent count grows), and communication concentrates at the hub.
- **Latency and bandwidth**: Every sensor reading travels to the center and every command returns, adding delay that limits loop bandwidth.
- **Rigid structure**: Adding devices means modifying the central software.
- **Full-state dependence**: The center needs accurate data from everyone.

**Loop delay effect**: A round trip delay $\tau$ through the central controller reduces phase margin at crossover frequency $\omega_c$ by approximately $\omega_c \tau$ (radians):

$$\Delta\phi \approx \omega_c\, \tau$$

**Example**: A joint loop with $\omega_c = 2\pi \cdot 50\ \text{rad/s} \approx 314\ \text{rad/s}$ and a network round trip of 2 ms loses $314 \times 0.002 \approx 0.63$ rad, about $36^\circ$, of phase margin. A local drive-level loop with 100 µs delay loses only about $1.8^\circ$.

---

### 4. Decentralized and Distributed Control in Robotics

#### 4.1 Typical Forms

| Form | Description |
| --- | --- |
| Per-joint drive controllers | Each servo drive closes current, velocity, and position loops locally, given setpoints |
| Behavior-based multi-robot systems | Each robot runs local rules (avoidance, flocking) |
| Consensus and formation control | Robots agree on shared quantities through neighbor communication |
| Market and auction task allocation | Robots bid for tasks and allocate through negotiation |
| Peer-to-peer middleware graphs | Components communicate by publish-subscribe without a central coordinator |
| Swarm robotics | Large numbers of simple robots, purely local interaction |

#### 4.2 Consensus (Rendezvous) Protocol

Each agent updates its state using neighbor values. For agent $i$ with neighbor set $\mathcal{N}_i$ in the communication graph:

$$\dot{x}_i = \sum_{j \in \mathcal{N}_i} a_{ij}\,(x_j - x_i)$$

In compact form $\dot{x} = -L x$, where $L$ is the **graph Laplacian**. For an undirected connected graph, all states converge to the average of the initial states, and the convergence rate is governed by the algebraic connectivity $\lambda_2(L)$ (the second smallest eigenvalue), with

$$\lVert x(t) - \bar{x}\mathbf{1} \rVert \le e^{-\lambda_2 t}\,\lVert x(0) - \bar{x}\mathbf{1} \rVert$$

**Example**: Three robots on a line graph (1-2-3) with unit weights and initial positions $x(0) = (0, 6, 12)$. The average is 6, so all converge to 6. The Laplacian eigenvalues for this path graph are $0, 1, 3$, so $\lambda_2 = 1$, and error decays like $e^{-t}$ (time constant 1 s).

```python
import numpy as np

def consensus_step(x, adjacency, dt):
    """Discrete-time consensus with row-wise neighbor averaging (undirected graph)."""
    L = np.diag(adjacency.sum(axis=1)) - adjacency      # graph Laplacian
    return x - dt * (L @ x)

x = np.array([0.0, 6.0, 12.0])
A = np.array([[0, 1, 0],
              [1, 0, 1],
              [0, 1, 0]], dtype=float)
for _ in range(200):
    x = consensus_step(x, A, dt=0.05)
# x is approximately [6, 6, 6]
```

**Stability of the discrete update** requires $dt < 2 / \lambda_{\max}(L)$; here $\lambda_{\max} = 3$, so $dt < 0.667$, and $dt = 0.05$ is comfortably stable.

#### 4.3 Formation Control Example

Each robot $i$ steers toward its desired offset $d_{ij}$ from neighbors:

$$u_i = \sum_{j \in \mathcal{N}_i} k\,\big( (p_j - p_i) - d_{ji} \big)$$

Only relative measurements to neighbors are required, so no robot needs global positions, and the formation is robust to individual robot loss provided the graph remains connected (and, for rigid formations, sufficiently rigid).

#### 4.4 Decentralized Task Allocation

| Method | Mechanism | Notes |
| --- | --- | --- |
| Auction (for example, sequential single-item) | Robots bid based on cost; auctioneer awards | Simple, near-optimal for many settings; needs an auctioneer role per round |
| Consensus-based bundle algorithm (CBBA) style | Robots build task bundles and resolve conflicts via consensus | Fully distributed; convergence guarantees under conditions |
| Threshold-based response | Task stimulus and individual thresholds | Swarm-like, minimal communication |
| Market-based | Prices and contracts | Flexible; overhead of negotiation |

```mermaid
sequenceDiagram
    participant A as Robot A
    participant B as Robot B
    participant C as Robot C
    Note over A,C: Task T announced to team
    A->>B: bid(T, cost=12)
    A->>C: bid(T, cost=12)
    B->>A: bid(T, cost=9)
    B->>C: bid(T, cost=9)
    C->>A: bid(T, cost=15)
    C->>B: bid(T, cost=15)
    Note over A,C: Each robot applies same rule: lowest cost wins
    B->>B: accept T
```

When all robots apply the same deterministic winner rule to the same bid set, they agree without a central arbiter; message loss can break this agreement, so acknowledgment and tie-breaking rules are needed.

#### 4.5 Advantages

- **Fault tolerance and graceful degradation**: Loss of one agent or link degrades performance rather than halting the system.
- **Scalability**: Per-agent computation and communication depend on neighborhood size, not on total team size.
- **Low local latency**: Local loops close near the hardware.
- **Modularity and flexibility**: Agents can be added or replaced without redesigning a central program.
- **Reduced bandwidth**: Only necessary information is exchanged.
- **Privacy and autonomy**: Local data need not be shared globally.

#### 4.6 Disadvantages

- **Suboptimality**: Local information limits global optimization (price of decentralization).
- **Coordination difficulty**: Conflicts, deadlock, livelock, and oscillation are possible without careful design.
- **Emergent behavior is hard to predict and verify**.
- **Inconsistent views**: Agents may hold different models of the world, requiring consistency mechanisms.
- **Communication dependence**: Performance and stability depend on connectivity, delay, and packet loss.
- **Harder debugging**: Behavior is spread across many nodes, and reproduction is difficult.
- **Security surface**: More nodes and links to authenticate and protect.

---

### 5. Hierarchical and Hybrid Designs

Most robotic systems use a mix: **centralized at the strategic level, decentralized at the execution level**.

```mermaid
flowchart TB
    FM[Fleet Manager: task allocation, global constraints<br/>seconds] --> R1[Robot 1 Executive]
    FM --> R2[Robot 2 Executive]
    FM --> R3[Robot 3 Executive]
    R1 --> L1[Local Planner and Controllers<br/>ms to 100 ms]
    R2 --> L2[Local Planner and Controllers]
    R3 --> L3[Local Planner and Controllers]
    L1 <-.->|local negotiation: right of way| L2
    L2 <-.->|local negotiation| L3
    L1 --> A1[Actuators]
    L2 --> A2[Actuators]
    L3 --> A3[Actuators]
```

| Design pattern | Description | Example |
| --- | --- | --- |
| Central planning, local execution | Global plan issued, local controllers track and avoid | Warehouse fleets: central route assignment, on-board obstacle avoidance |
| Central goal setting, decentralized negotiation | Fleet manager sets objectives; robots resolve conflicts locally | Traffic-rule based intersections |
| Federated / regional control | Several coordinators each manage a zone | Large facilities, multi-floor buildings |
| Leader-follower | One robot acts as temporary leader | Convoy or formation with dynamic leader election |
| Centralized with decentralized fallback | Central mode in normal operation; local safe behavior if link is lost | Robots stop or continue with local rules on connection loss |

**Key design rule**: Time-critical, safety-relevant loops belong at the local level, while slowly varying, global optimization tasks belong at the central level.

---

### 6. Communication Considerations

| Issue | Effect | Mitigation |
| --- | --- | --- |
| Latency | Reduces phase margin; stale data | Keep fast loops local; timestamp and reject stale messages |
| Jitter | Irregular sampling | Time-triggered scheduling, deterministic networks (for example, TSN, EtherCAT) |
| Packet loss | Missed commands or state | Sequence numbers, timeouts, redundancy, event-triggered retransmission |
| Bandwidth limits | Restricts state sharing | Compression, reduced update rates, event-triggered communication |
| Partitioning | Sub-teams cannot communicate | Local safe behaviors, rejoin protocols, partition-tolerant design |
| Clock skew | Inconsistent timestamps | Time synchronization (for example, PTP), hardware timestamps |

**Event-triggered communication** transmits a state only when the deviation from the last transmitted value exceeds a threshold:

$$\lVert x(t) - \hat{x}(t_k) \rVert > \sigma\,\lVert x(t) \rVert \;\Rightarrow\; \text{transmit and set } \hat{x} \leftarrow x(t)$$

which reduces traffic while bounding estimation error, with the threshold $\sigma$ traded against stability margin [tuning depends on system dynamics].

**Bandwidth example**: A central controller receiving 200 B sensor packets from 20 robots at 100 Hz needs $200 \times 20 \times 100 = 400{,}000\ \text{B/s} \approx 3.2\ \text{Mbit/s}$ inbound at the hub, plus outbound commands. A decentralized design exchanging 50 B messages with 3 neighbors at 10 Hz needs $50 \times 3 \times 10 = 1{,}500\ \text{B/s}$ (12 kbit/s) per robot.

---

### 7. Fault Tolerance and Safety

| Aspect | Centralized | Decentralized |
| --- | --- | --- |
| Failure of one node | Central failure: total loss; peripheral failure: local loss | Local loss; others continue |
| Common-cause failures | One software fault affects everything | Diverse or replicated logic can limit spread |
| Detecting failed members | Central monitor | Heartbeats, gossip, or neighbor monitoring |
| Redundancy approach | Hot standby or replicated central controller | Inherent redundancy across agents |
| Safety certification | One controller to analyze | Many interacting nodes to analyze |

**Availability of a redundant centralized controller** with two independent units of availability $A$:

$$A_{\text{sys}} = 1 - (1 - A)^2$$

**Example**: With $A = 0.99$ per controller, dual redundancy gives $1 - 0.01^2 = 0.9999$. This assumes independent failures and perfect failover; common-cause failures and failover switching faults reduce the real value.

**Design rules**

- **Safety functions must not depend on a central controller or on communication**: emergency stop, collision reflexes, and limits execute locally, with an independent hardware safety chain for hazardous systems (designed against applicable standards such as ISO 13849-1, IEC 62061, IEC 61508).
- **Define degraded modes** for loss of central authority: hold position, continue local task, return to a safe location, or stop.
- **Use heartbeats and watchdogs** on the links between levels, with defined timeouts and actions.
- **Avoid split-brain**: If leader election is used, ensure a single authoritative leader through quorum or lease mechanisms.

---

### 8. Consistency, Conflict, and Coordination Problems

| Problem | Description | Typical solution |
| --- | --- | --- |
| Deadlock | Agents wait for each other's resources | Ordered resource acquisition, central reservation, timeouts |
| Livelock / oscillation | Agents keep reacting to one another without progress | Randomized back-off, priority rules, hysteresis |
| Inconsistent world models | Agents hold conflicting maps or task assignments | Shared timestamped state, consensus, single source of truth for critical data |
| Duplicate work / task conflicts | Multiple agents claim one task | Auctions with deterministic tie-breaking, conflict resolution by consensus |
| Race conditions on shared resources | Simultaneous access | Locks with timeouts, leases, token passing |
| Priority inversion across agents | Low-priority agent blocks high-priority one | Priority inheritance analogues, preemptive reservation release |

**Example: intersection right-of-way**

```python
def right_of_way(my_id, my_eta, peers):
    """Deterministic decentralized rule: earlier ETA wins; ties broken by lowest id."""
    for p in peers:
        if p.eta < my_eta or (p.eta == my_eta and p.id < my_id):
            return False       # yield to peer
    return True                # proceed
```

The rule yields agreement only if all agents share consistent ETAs; with stale or lost messages, add a conservative fallback (for example, yield if any peer's data is older than a timeout).

---

### 9. Scalability Analysis

**Centralized planning cost** grows superlinearly for coupled problems. For coupled multi-robot planning in the joint configuration space of $N$ robots each with $d$ degrees of freedom, the joint space has dimension $Nd$, so the search cost grows exponentially in $N$ for exact methods. Decoupled or prioritized planning reduces the cost to roughly $N$ single-robot plans plus conflict resolution, at the cost of completeness and optimality [general property of multi-robot planning].

**Communication scaling**

| Architecture | Messages per update round |
| --- | --- |
| Centralized (star) | $O(N)$ into the hub, $O(N)$ out; hub load $\propto N$ |
| Decentralized, bounded degree $\delta$ | $O(N\delta)$ total, $O(\delta)$ per agent |
| Fully connected broadcast | $O(N^2)$ total |

Bounded-degree topologies keep per-agent load constant as the team grows, which is the core scalability advantage, though information propagation across the network takes more rounds (diameter of the graph).

**Consensus convergence time** grows as connectivity weakens: for a ring of $N$ nodes, $\lambda_2 = 2(1 - \cos(2\pi/N)) \approx (2\pi/N)^2$ for large $N$, so convergence time scales roughly as $N^2$, whereas a complete graph has $\lambda_2 = N$ and converges much faster but at greater communication cost.

**Example**: For $N = 20$ on a ring, $\lambda_2 = 2(1 - \cos(0.314)) \approx 0.098$, giving a time constant of about $1/0.098 \approx 10.2$ s (per unit edge weight and continuous-time update), versus about $1/20 = 0.05$ s on a complete graph.

---

### 10. Worked Example: Warehouse Robot Fleet

**Scenario**: 50 mobile robots move totes in a warehouse; aisles are narrow, and intersections are shared.

**Option A: Fully centralized**

- A central planner computes collision-free paths and velocities for all robots every cycle.
- Advantages: high throughput potential, no local deadlocks, global optimization.
- Problems: computation grows with fleet size; network loss immobilizes robots; hub is an SPOF; latency limits reaction to nearby obstacles.

**Option B: Fully decentralized**

- Each robot follows local rules with peer-to-peer negotiation at intersections.
- Advantages: scalable, tolerant of individual failures.
- Problems: potential deadlocks in dense traffic, harder throughput guarantees, difficult verification.

**Option C: Hybrid (typical choice)**

| Level | Function | Where | Rate |
| --- | --- | --- | --- |
| Strategic | Order-to-robot assignment, zone traffic policy, charging schedule | Central (replicated) | 0.1 to 1 Hz |
| Tactical | Route reservation for intersections and aisles | Central or regional | 1 to 10 Hz |
| Local | Path tracking, dynamic obstacle avoidance, docking | On robot | 20 to 50 Hz |
| Reflex | Bumper, safety scanner stop | On robot, hardware-backed | Sensor rate |

**Behavior on failure**: If the link to the central system drops, each robot completes the current reservation segment, then holds at a safe location and retries connection; local obstacle avoidance and safety scanners continue to operate. Losing one robot triggers reassignment of its task by the central allocator, and the failed robot's reserved zones are released after a timeout.

**Output** (behavior): The hybrid design keeps optimization and traffic coordination centralized where global information matters, while keeping fast, safety-relevant behavior local so network problems cannot cause unsafe motion. Throughput and failure behavior depend on layout, fleet size, and tuning, and must be evaluated by simulation and field testing.

---

### 11. Decision Guide

| Factor | Favors centralized | Favors decentralized |
| --- | --- | --- |
| Team or subsystem count | Small | Large |
| Communication | Reliable, low-latency, high-bandwidth | Unreliable, limited, or intermittent |
| Coupling between subsystems | Strong | Weak or spatially local |
| Need for global optimum | High | Moderate; good-enough acceptable |
| Fault tolerance requirement | Managed by replication | High, graceful degradation needed |
| Environment | Structured, known | Unstructured, changing |
| Verification and certification effort | Needs predictable analysis | Can tolerate emergent behavior with runtime monitors |
| Agent heterogeneity and ownership | Single owner | Multiple owners or vendors |
| Latency sensitivity of control loops | Loops can tolerate network delay | Fast loops need local closure |

A practical heuristic: **centralize what needs a global view and can tolerate delay; decentralize what needs speed, robustness, or scale.**

---

### 12. Design Methodology

1. **Identify time scales and information needs** of each function (reflex, control, coordination, planning).
2. **Place safety functions locally** and independent of the network and central software.
3. **Allocate each function** to the lowest level that has enough information to perform it well.
4. **Choose the communication topology** and quantify bandwidth, latency, and loss budgets.
5. **Define authority and arbitration**: who decides what, what happens on conflicts, and who wins.
6. **Define degraded modes** for loss of central, loss of links, and loss of members.
7. **Establish consistency mechanisms** (timestamps, versions, consensus, leases) for shared state.
8. **Analyze stability and coupling**: check that interacting local controllers remain stable together.
9. **Instrument and record** messages, decisions, and state on all nodes with synchronized time for replay.
10. **Test** with network fault injection (delay, jitter, loss, partition), node failures, and scale-up simulations before hardware deployment.

**Testing checklist**: central node crash; network partition and rejoin; message delay and loss; clock skew; conflicting assignments; deadlock scenarios at intersections; split-brain under leader failure; degraded-mode transitions; scaling to target fleet size.

---

**Key Points**

- **Centralized control** offers global optimization and simpler reasoning but concentrates failure risk, computation, and communication at one node; **decentralized control** offers scalability, fault tolerance, and low local latency at the cost of suboptimality, coordination difficulty, and harder verification.
- Formally, decentralization imposes a **sparsity structure on the controller gain**, so $J_{\text{dec}} \ge J_{\text{cen}}$; coupled subsystems require weak coupling, time-scale separation, or coordination to preserve stability.
- Network delay $\tau$ costs about $\omega_c \tau$ of phase margin, so **fast loops belong locally**.
- Consensus, formation control, and auctions are core decentralized coordination mechanisms; their convergence depends on **graph connectivity** ($\lambda_2$ of the Laplacian).
- **Hybrid designs** dominate practice: centralized strategic planning with decentralized execution, plus local safety reflexes independent of the network.
- Safety functions must not depend on central software or communication, and every design needs defined **degraded modes** and protection against deadlock, inconsistency, and split-brain.

**Conclusion**

The choice between centralized and decentralized control is a spectrum governed by information needs, time scales, communication quality, scale, and fault-tolerance and verification requirements. Robust robotic systems generally centralize slow, global, optimization-oriented decisions, decentralize fast, local, and safety-critical ones, and make the boundary explicit through defined interfaces, authority rules, timeouts, and degraded modes. Real behavior depends on network characteristics, middleware, scale, and tuning, so it should be validated through simulation, fault injection, and measurement on the target system.

**Related Topics**

- Hierarchical and Three-Layer Architectures
- Multi-Robot Coordination and Task Allocation
- Consensus Algorithms and Graph Laplacian Theory
- Distributed Model Predictive Control
- Formation Control and Swarm Robotics
- Deterministic Networking (TSN, EtherCAT) for Control Systems
- Leader Election and Fault-Tolerant Distributed Systems
- Multi-Agent Path Finding
- Structured Optimal Control and Information Structures
- Runtime Monitoring and Degraded-Mode Design