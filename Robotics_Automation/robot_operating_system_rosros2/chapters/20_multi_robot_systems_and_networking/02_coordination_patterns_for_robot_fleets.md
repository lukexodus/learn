## Coordination Patterns for Robot Fleets


### Overview

Coordination patterns govern how multiple robots in a fleet share information, allocate tasks, and avoid conflicting actions when operating in a common environment. Unlike single-robot systems, fleet coordination must address distributed decision-making, resource contention (shared space, shared map, shared docking stations), and varying degrees of centralization — ranging from fully centralized dispatch to fully decentralized peer negotiation.

### Key Points

- Coordination architectures fall broadly into **centralized**, **decentralized**, and **hybrid** categories, differing in where decision-making authority and global state reside.
- **Task allocation** (which robot does what) and **collision/conflict avoidance** (how robots share physical space) are distinct coordination problems, often solved with different mechanisms even within the same fleet.
- Market-based (auction) approaches and optimization-based (centralized solver) approaches represent two common strategies for multi-robot task allocation, trading off computational centralization against communication overhead.
- Fleet coordination typically layers on top of per-robot namespacing and networking (DDS domains, discovery configuration) rather than replacing it.

### Centralized Coordination Architecture

A single fleet management node maintains global state and issues commands/goals to individual robots.

```mermaid
flowchart TD
    A[Fleet Manager / Dispatcher] -->|assigns task| B[Robot 1]
    A -->|assigns task| C[Robot 2]
    A -->|assigns task| D[Robot 3]
    B -->|status/telemetry| A
    C -->|status/telemetry| A
    D -->|status/telemetry| A
    A --> E[Global Map / Traffic State]
```

| Advantage | Trade-off |
| --- | --- |
| Globally optimal task assignment possible | Single point of failure |
| Simple conflict resolution (central authority decides) | Scalability bottleneck as fleet size grows |
| Straightforward to reason about and debug | Requires reliable, low-latency communication to all robots |

Commonly implemented as a dedicated ROS 2 node (or external system) communicating with each robot's namespaced action/service interfaces — e.g. sending `NavigateToPose` goals to each robot's individually namespaced Nav2 action server.

### Decentralized Coordination Architecture

Robots communicate peer-to-peer, negotiating tasks and resolving conflicts without a central authority.

```mermaid
flowchart LR
    A[Robot 1] <-->|broadcast state / negotiate| B[Robot 2]
    B <-->|broadcast state / negotiate| C[Robot 3]
    A <-->|broadcast state / negotiate| C
```

| Advantage | Trade-off |
| --- | --- |
| No single point of failure | Harder to guarantee globally optimal outcomes |
| Scales better to large fleets (no central bottleneck) | More complex conflict-resolution logic per robot |
| Robust to individual robot/communication failures | Emergent behavior can be harder to predict/debug |

### Hybrid Architectures

Many practical fleet systems combine both: centralized high-level task allocation (which robot goes where) with decentralized low-level conflict avoidance (how robots avoid each other locally in real time), since these operate at different timescales and information requirements.

```mermaid
flowchart TD
    A[Central Task Allocator] -->|assigns destinations| B[Robot 1 Local Planner]
    A -->|assigns destinations| C[Robot 2 Local Planner]
    B <-->|local negotiation / velocity obstacle sharing| C
```

### Task Allocation Strategies

#### Market-Based / Auction Approaches

Robots bid on available tasks based on locally computed cost (e.g. estimated travel time), with tasks awarded to the lowest bidder:

```mermaid
sequenceDiagram
    participant M as Task Broker
    participant R1 as Robot 1
    participant R2 as Robot 2
    M->>R1: Announce Task T
    M->>R2: Announce Task T
    R1->>M: Bid: cost=12.4
    R2->>M: Bid: cost=8.1
    M->>R2: Award Task T
```

This decentralizes cost computation (each robot evaluates its own suitability) while keeping task awarding centralized, and naturally accounts for heterogeneous robot capabilities/positions without the broker needing full knowledge of each robot's internal state.

#### Centralized Optimization

The fleet manager solves a global assignment problem (e.g. a variant of the Hungarian algorithm for assignment problems, or a vehicle-routing formulation for multi-task sequencing) using known positions/states of all robots and pending tasks.

[Inference] Market-based approaches typically scale more gracefully with fleet size and tolerate incomplete global information better than centralized optimization, but the resulting allocation is not guaranteed globally optimal — centralized optimization is generally preferred when task counts are moderate and near-optimal assignment materially matters.

### Multi-Robot Path/Traffic Coordination

Beyond task allocation, robots sharing physical space need mechanisms to avoid collisions and deadlocks:

| Mechanism | Approach |
| --- | --- |
| **Reservation-based systems** | Robots reserve space-time cells (e.g. grid cells for a given time window) before entering them, similar to air traffic control; conflicts detected and resolved before motion begins |
| **Velocity obstacles / ORCA** | Each robot locally computes a velocity that avoids collision with observed neighbors' current velocities, requiring only local sensing/communication |
| **Priority-based right-of-way** | Robots assigned priority order (e.g. by task urgency or arrival time); lower-priority robots yield to higher-priority ones at potential conflict points |
| **Traffic zones / mutex regions** | Designated shared-resource areas (narrow corridors, elevators, charging docks) protected by explicit mutual-exclusion locking mechanisms |

```python
# Simplified mutex-zone reservation pattern
def request_zone_access(zone_id, robot_id):
    response = zone_manager_client.call(
        ReserveZone.Request(zone_id=zone_id, robot_id=robot_id)
    )
    return response.granted
```

### Nav2 Multi-Robot Considerations

When multiple Nav2-based robots share a common map/environment, coordination typically layers a fleet-level component atop each robot's independent, namespaced Nav2 stack:

- Each robot runs its own full navigation stack (planner, controller, costmaps) under its namespace.
- A fleet coordinator assigns navigation goals but does not directly control per-robot path planning.
- Local costmaps can optionally incorporate other robots' positions as dynamic obstacles (via a shared perception/broadcast topic) so each robot's local planner naturally avoids nearby fleet members without explicit central conflict resolution.

```mermaid
flowchart TD
    A[Robot 1 /robot1/local_costmap] -->|marks nearby robots as obstacles| B[Robot 1 Local Planner]
    C[Fleet Position Broadcast Topic] -->|robot2, robot3 positions| A
    D[Robot 2 /robot2/local_costmap] -->|marks nearby robots as obstacles| E[Robot 2 Local Planner]
    C --> D
```

### Communication Patterns

| Pattern | Use Case |
| --- | --- |
| **Broadcast state topics** | Each robot publishes its own position/status; others subscribe as needed (simple, scales with fleet size in bandwidth terms) |
| **Direct service/action calls** | Point-to-point task assignment or explicit negotiation between specific robots |
| **Shared blackboard / distributed database** | Common state store (e.g. a Redis-backed or ROS-parameter-based shared state) queried by all fleet members |

### Failure Handling in Coordination

Robust fleet systems must account for:

- **Robot failure mid-task**: reassignment of the incomplete task to another available robot, requiring task state tracking independent of any single robot's internal state.
- **Communication loss**: robots should have well-defined fallback behavior (e.g. pause in place, return to a safe zone) if fleet coordination messages stop arriving, rather than continuing to act on stale information indefinitely.
- **Central coordinator failure** (centralized architectures): may require a standby/failover coordinator instance or graceful degradation to autonomous per-robot operation.

### Common Issues

- **Deadlock in reservation-based traffic systems**: circular wait conditions where multiple robots each hold a reservation the other needs; typically resolved via reservation timeouts, priority-based preemption, or deadlock-detection algorithms.
- **Oscillating task reassignment**: market-based systems with rapidly changing bids (e.g. from fluctuating position estimates) can thrash between assignees; adding hysteresis or minimum task-commitment duration mitigates this.
- **Local planners fighting each other near shared costmap regions**: both robots perceiving each other as obstacles can produce mutual avoidance oscillation; velocity-obstacle-based approaches (which reason about relative velocity, not just position) are generally more stable than naive static-obstacle treatment of other robots.
- **Stale fleet state after network partition**: robots or the fleet manager acting on outdated position/task data after a temporary communication loss; incorporate timeouts/staleness checks on received fleet state.

**Related Topics**

- Namespacing Strategies for Robot Fleets as the underlying communication substrate
- Multi-robot Nav2 bringup and per-robot navigation stack isolation
- Velocity Obstacles and ORCA for decentralized local collision avoidance
- Task allocation algorithms (Hungarian algorithm, auction protocols) in depth
- Distributed systems failure handling patterns applied to robot fleets