## Multi-Robot Coordination


### Overview

Multi-robot coordination addresses the algorithms and architectures that allow a team of robots to jointly accomplish tasks — sharing information, dividing labor, avoiding mutual interference, and collectively achieving objectives that a single robot could not achieve alone or could achieve only less efficiently. Coordination spans a spectrum from tightly centralized planning (a single entity computes joint solutions for the whole team) to fully decentralized, local-interaction-driven behavior (each robot reasons only from its own observations and limited communication).

**Key Points**

- Coordination architectures are typically classified along two axes: **centralization** (centralized vs. decentralized/distributed decision-making) and **communication assumption** (explicit communication vs. implicit coordination via sensing alone).
- Key coordination sub-problems include: multi-robot path/motion planning (collision-free joint motion), task allocation (which robot does what), and formation control (maintaining spatial relationships).
- Scalability is a central design concern: centralized approaches often provide stronger optimality guarantees but scale poorly with team size, while decentralized approaches scale well but generally sacrifice global optimality guarantees.

### Centralized vs. Decentralized Architectures

**Centralized Coordination**

A single planner (or a designated leader robot) has access to the state of all robots and computes a joint solution — e.g., a joint path plan or task assignment — which is then distributed to each robot for execution.

- Advantages: can achieve globally optimal or near-optimal solutions since all information is available in one place.
- Disadvantages: single point of failure, requires reliable communication to a central node, and the joint solution space grows combinatorially with team size (e.g., joint configuration space dimensionality is the sum of individual robots' dimensionalities), making exact centralized solutions computationally intractable beyond small team sizes.

**Decentralized/Distributed Coordination**

Each robot makes its own decisions based on local information (its own sensors, possibly limited communication with nearby robots), with global coordinated behavior emerging from these local interactions rather than being explicitly computed by any single entity.

- Advantages: scales well with team size, robust to individual robot or communication failures, no single point of failure.
- Disadvantages: generally provides weaker (or no) optimality guarantees, and can be harder to analyze/predict/debug since global behavior emerges indirectly from local rules.

```mermaid
flowchart TD
    A[Multi-Robot Coordination] --> B[Centralized]
    A --> C[Decentralized / Distributed]
    B --> D[Single planner, global info]
    B --> E[Optimal but poor scalability]
    C --> F[Local decisions, local info]
    C --> G[Scalable, robust, weaker guarantees]
    A --> H[Hybrid Approaches]
    H --> I[Leader-follower, cluster-based]
```

**Hybrid Approaches**

Many practical systems adopt intermediate architectures, such as leader-follower schemes (one robot plans centrally for a small group), or hierarchical decomposition (centralized task allocation at a coarse level, decentralized local motion coordination at a fine level), balancing the optimality benefits of centralization against the scalability and robustness of decentralization.

### Multi-Robot Path/Motion Planning

Multi-robot path planning extends single-robot path planning (see path planning algorithms) to compute collision-free paths for multiple robots simultaneously, where robots must avoid collisions not only with static obstacles but with each other.

**Coupled (Joint) Planning**

Plans in the joint configuration space of all robots combined (dimensionality equal to the sum of individual robots' configuration space dimensions). Guarantees a complete, jointly optimal solution if one exists, but suffers severe **curse of dimensionality** — the joint space grows exponentially with team size, making this approach computationally intractable beyond very small teams (typically only a handful of robots) for exact methods.

**Decoupled (Prioritized) Planning**

Plans for each robot individually and sequentially, in a fixed priority order, where each subsequent robot treats previously-planned robots' paths as moving obstacles to avoid.

- Computationally far cheaper than coupled planning, scaling roughly linearly (per-robot) rather than exponentially with team size.
- Not complete in general: a valid joint solution may exist but be unreachable by this priority-ordered decoupled approach if an early robot's chosen path unnecessarily blocks a later robot with no alternative route.
- [Inference] Priority ordering (which robot plans first) can significantly affect solution quality and even feasibility in practice, motivating heuristic or problem-specific ordering strategies rather than a fixed arbitrary order, though no single ordering strategy is universally best across all environments and team compositions.

**Conflict-Based Search (CBS)**

A widely used, provably complete and optimal algorithm for the multi-agent pathfinding (MAPF) problem, avoiding the full joint-space explosion of coupled planning while retaining stronger guarantees than simple prioritized planning.

1. **Low-level search**: plan an individual optimal path for each robot independently (ignoring other robots), typically via A*.
2. **Conflict detection**: check the resulting set of individual paths for collisions (two robots occupying the same cell/configuration at the same time, or swapping positions across an edge).
3. **High-level search**: for each detected conflict, branch into two constrained sub-problems (one prohibiting robot A from that configuration at that time, one prohibiting robot B), re-planning the affected robot's low-level path under the added constraint, and recursively resolving conflicts via a best-first search over the resulting constraint tree.

```mermaid
flowchart TD
    A[Plan each robot's<br/>path independently, A*] --> B{Any conflicts<br/>between paths?}
    B -- No --> C[Solution found]
    B -- Yes --> D[Branch: constrain Robot A<br/>OR constrain Robot B]
    D --> E[Re-plan affected robot<br/>under new constraint]
    E --> B
```

**Key Points**

- CBS is complete and optimal for the discretized MAPF problem, and in practice scales substantially better than naive coupled planning for many benchmark scenarios, since conflicts are typically sparse relative to the full joint space.
- **CBS variants** (e.g., ECBS — Enhanced/bounded-suboptimal CBS) trade a small, bounded amount of solution-quality optimality for further computational speedup, useful when near-optimal (rather than strictly optimal) solutions suffice.
- MAPF and CBS are formulated over a discretized grid/graph representation, distinguishing this line of work from continuous-space multi-robot motion coordination (e.g., velocity-obstacle-based methods).

### Reciprocal Collision Avoidance for Multi-Robot Teams

As introduced under obstacle avoidance strategies, **Velocity Obstacles (VO)**, **Reciprocal Velocity Obstacles (RVO)**, and **Optimal Reciprocal Collision Avoidance (ORCA)** provide decentralized, real-time collision avoidance specifically suited to multi-robot and multi-agent teams, where each robot independently computes a collision-free velocity relative to its perceived neighbors without requiring centralized coordination.

**Key Points**

- ORCA formulates each neighbor's avoidance constraint as a half-plane in velocity space, reducing the per-cycle velocity selection to a linear program — computationally efficient enough for real-time execution with many simultaneous neighboring agents.
- Purely local and reactive: does not require a shared global plan, making it well suited to large, loosely-coordinated swarms where full centralized or MAPF-style planning would be computationally prohibitive.
- Assumes reasonably accurate short-term prediction of neighbors' velocities; as noted under obstacle avoidance strategies, performance can degrade with highly unpredictable neighbor behavior.

### Task Allocation

Task allocation addresses assigning a set of tasks to a team of robots, optimizing some combination of total cost (e.g., total travel distance, completion time) and constraint satisfaction (e.g., robot capability matching, task deadlines).

**Market-Based / Auction Approaches**

Robots "bid" on tasks based on their individual cost to perform them (e.g., distance to the task location), and tasks are awarded to the lowest (or otherwise best) bidder, often iteratively as robots complete tasks and become available for new ones.

- **Key Points**: Computationally efficient and naturally decentralized (or lightly centralized via an auctioneer), and adapts well to dynamic task arrival, but generally does not guarantee globally optimal allocation, since it is a greedy, sequential process rather than a joint combinatorial optimization.

**Optimization-Based Allocation**

Formulates task allocation as a combinatorial optimization problem — e.g., an assignment problem (solvable via the Hungarian algorithm for one-task-per-robot cases) or a more general mixed-integer program for multi-task, multi-constraint scenarios.

- **Key Points**: Can achieve provably optimal allocations for well-structured problem formulations (e.g., the Hungarian algorithm provides an exact, polynomial-time optimal solution to the linear assignment problem), but more general formulations (multiple tasks per robot, complex constraints) can become computationally expensive as team and task-set size grow.

**Behavior-Based / Threshold Approaches**

Inspired by social insect behavior, each robot decides whether to engage with a task based on a threshold response to a locally-sensed stimulus (e.g., task urgency or proximity), without any explicit negotiation or central coordination — naturally decentralized and robust, commonly used in swarm robotics contexts with very large team sizes and minimal per-robot computation/communication capability.

### Formation Control

Formation control addresses maintaining a desired geometric relationship (e.g., a fixed relative spacing/shape) among a team of robots while the group moves or performs a task.

**Leader-Follower**

One or more robots are designated leaders whose trajectory is planned/controlled directly (e.g., following a global path), while follower robots maintain a specified relative offset (position and/or orientation) to their assigned leader, typically controlled via a local feedback control law.

**Virtual Structure**

The entire formation is treated as if it were rigidly attached to a single virtual reference frame; each robot tracks its assigned position within this virtual structure as the structure itself moves, providing tightly coordinated group motion at the cost of reduced individual robot flexibility.

**Behavior-Based / Consensus Approaches**

Each robot's motion is determined by a weighted combination of local behaviors (e.g., move toward centroid of neighbors, maintain minimum separation, align heading with neighbors — as in classic flocking/boids-style rules), with the desired formation emerging from local interaction rules rather than being explicitly tracked relative to a leader or virtual structure. **Consensus algorithms** formalize this by having each robot iteratively update its state toward a weighted average of its neighbors' states, provably converging to a common agreed-upon value (e.g., formation shape parameters, rendezvous point) under suitable communication graph connectivity conditions.

**Key Points**

- Leader-follower and virtual structure approaches provide tighter, more predictable formation-keeping but are more sensitive to leader failure or communication loss with the leader/virtual reference.
- Consensus and behavior-based approaches are inherently more robust to individual robot loss (no single leader dependency) and scale naturally to larger teams, at the cost of less precise, more emergent formation behavior.
- [Inference] The choice among these formation control strategies is generally driven by the required precision of formation-keeping versus the robustness and scalability needs of the specific application, rather than one approach being strictly superior across all multi-robot scenarios.

### Communication Considerations

**Key Points**

- **Communication topology**: whether robots can communicate with all teammates (fully connected), only nearby neighbors (range-limited), or via a fixed network structure significantly affects which coordination algorithms are applicable — many consensus and formation control theoretical guarantees explicitly depend on communication graph connectivity assumptions.
- **Communication-free / implicit coordination**: some coordination strategies (e.g., certain ORCA-style avoidance, or swarm behaviors relying purely on mutual sensing) require no explicit communication at all, inferring other robots' states purely through direct observation — valuable in communication-denied or bandwidth-constrained environments.
- **Bandwidth and latency constraints**: in real deployments, communication is rarely instantaneous or unlimited-bandwidth; coordination algorithms intended for real-world multi-robot systems must account for message delay, packet loss, and bandwidth limits, which can degrade the theoretical guarantees of algorithms designed under idealized communication assumptions.

### Comparative Summary

| Problem | Centralized Approach | Decentralized Approach |
| --- | --- | --- |
| Multi-robot path planning | Coupled joint-space planning | Prioritized planning; ORCA/RVO |
| MAPF (discrete) | — | CBS / ECBS (formally: search-based, can be run centrally but scales via decomposition) |
| Task allocation | Optimization-based (Hungarian algorithm, MILP) | Market-based auctions; threshold-based |
| Formation control | Virtual structure (centrally defined reference) | Leader-follower; consensus/behavior-based |
| Collision avoidance | Coupled trajectory optimization | Velocity Obstacles / RVO / ORCA |

### Practical Applications

**Key Points**

- **Warehouse/fulfillment robot fleets**: task allocation (auction-based or optimization-based) combined with MAPF-style planning (e.g., CBS variants) is standard for coordinating large numbers of AGVs sharing a common floor space and task queue.
- **Drone swarms**: decentralized formation control and ORCA-style reciprocal collision avoidance are standard given communication bandwidth constraints and the need for graceful degradation if individual drones fail or lose connectivity.
- **Search and rescue / exploration**: market-based task allocation dynamically assigns exploration frontiers or search regions to available robots as the environment is progressively discovered, adapting naturally to robots joining, failing, or completing sub-tasks at different rates.
- **Autonomous vehicle platoons**: leader-follower and consensus-based formation control maintain safe inter-vehicle spacing and coordinated maneuvers (lane changes, merging) among vehicle groups.

**Example**

A fleet of warehouse AGVs receives a batch of pick-and-deliver tasks throughout the day. A market-based auction system assigns each new task to the AGV with the lowest estimated cost (travel distance plus current queue length) among available robots. Once assigned, each AGV's path to its task location is planned using a CBS-based MAPF solver that jointly considers all currently active AGV paths, guaranteeing the resulting set of paths is collision-free across the shared warehouse floor. If an AGV encounters an unexpected obstacle not present in the shared map (e.g., a temporarily blocked aisle), a local ORCA-style reactive layer handles immediate avoidance, while the task allocation and MAPF layers handle longer-term replanning if the blockage persists.

**Next Steps / Related Topics**

- Path planning algorithms (A*, RRT, PRM) as the single-robot foundation extended here
- Obstacle avoidance strategies, particularly Velocity Obstacles and ORCA
- SLAM and localization in multi-robot contexts (collaborative/distributed SLAM)
- Swarm robotics and emergent collective behavior
- Consensus algorithms and distributed control theory
- Combinatorial optimization (assignment problems, mixed-integer programming) for task allocation
- Communication-constrained distributed systems design