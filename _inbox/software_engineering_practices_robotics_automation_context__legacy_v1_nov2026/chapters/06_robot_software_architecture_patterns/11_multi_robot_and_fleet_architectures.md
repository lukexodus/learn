## Multi Robot and Fleet Architectures


### Overview and Scope

A **multi-robot system (MRS)** is a set of robots that pursue shared or interacting goals. A **fleet** is a managed population of robots, usually operated by one organization, that is coordinated through common infrastructure such as a fleet manager, shared maps, traffic rules, and a task queue. Fleet architecture is the set of design decisions that determine:

- Where decisions are made: onboard, at the edge, or in the cloud.
- How robots discover, communicate, and agree with each other.
- How work is allocated, and how conflicts over space and shared resources are resolved.
- How the system behaves under failure, network partition, and scale.

Typical domains are warehouse AMRs/AGVs, hospital delivery robots, agricultural robot teams, inspection drones, and mixed human-robot facilities.

**Key Points**

- Single-robot architecture asks "how does one robot sense, plan, and act?" Fleet architecture asks "how do many robots share space, tasks, and infrastructure safely and efficiently?"
- Safety-critical reactive behavior (collision avoidance, emergency stop) must stay on the robot, even when the fleet manager is centralized.
- Every fleet-level command must tolerate delay, loss, duplication, and reordering, because networks are unreliable.
- Heterogeneity (different vendors, kinematics, payloads) is the norm in production, which makes interoperability standards central.

### Terminology

| Term | Meaning |
| --- | --- |
| MRS | Multi-Robot System: robots with shared or interacting objectives |
| Fleet manager | Software that dispatches tasks, monitors state, and manages shared resources |
| MRTA | Multi-Robot Task Allocation |
| MAPF | Multi-Agent Path Finding |
| Traffic management | Reservation and deconfliction of shared paths, intersections, and zones |
| Swarm | Large numbers of simple robots with local rules and emergent behavior, typically without a central controller |
| Heterogeneous fleet | Robots that differ in capability, vendor, or software stack |
| Fleet adapter | Translation layer between a fleet manager and a vendor-specific robot API |

### Architectural Taxonomy

**Centralized.** One fleet manager holds the global world model, computes assignments and paths, and sends commands. It gives globally optimal or near-optimal plans and simple reasoning about consistency. The drawbacks are a single point of failure, a scaling bottleneck, and dependence on network quality.

**Decentralized (distributed).** Each robot decides using local information and peer communication, for example through auctions, consensus, or potential fields. It is robust to single failures and scales well, but produces sub-optimal global behavior and is harder to verify and debug.

**Hierarchical / hybrid.** A fleet-level layer makes coarse decisions (task assignment, route corridors, resource reservation) and each robot handles fine-grained execution (local planning, obstacle avoidance, safety). Most industrial systems use this model.

**Federated.** Several fleet managers, one per vendor or site, cooperate through a shared interoperability layer. A higher-level orchestrator or shared traffic schedule arbitrates between them.

| Property | Centralized | Decentralized | Hierarchical | Federated |
| --- | --- | --- | --- | --- |
| Global optimality | High | Low to medium | Medium to high | Medium |
| Single point of failure | Yes | No | Partial | Per-site |
| Scalability (robot count) | Limited by manager | High | High | High |
| Network dependence | High | Medium | Medium | Medium |
| Verification and debugging | Easier | Harder | Moderate | Moderate |
| Vendor heterogeneity | Difficult | Difficult | Moderate | Designed for it |

### Reference Architecture Layers

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 460" width="720" height="460" font-family="sans-serif" font-size="13">
<title>Fleet Reference Architecture (svg_diagram)</title>
<text x="360" y="24" text-anchor="middle" font-size="16" font-weight="bold">Fleet Reference Architecture (svg_diagram)</text>
<rect x="20" y="40" width="680" height="110" fill="#eef4ff" stroke="#3b6fd4" rx="8" />
<text x="34" y="60" font-weight="bold">Cloud / Operations Layer</text>
<rect x="40" y="72" width="140" height="60" fill="#fff" stroke="#3b6fd4" rx="4" />
<text x="110" y="98" text-anchor="middle">Fleet Manager</text>
<text x="110" y="116" text-anchor="middle">Task Queue / Planner</text>
<rect x="200" y="72" width="140" height="60" fill="#fff" stroke="#3b6fd4" rx="4" />
<text x="270" y="98" text-anchor="middle">Monitoring</text>
<text x="270" y="116" text-anchor="middle">Logs / Metrics</text>
<rect x="360" y="72" width="140" height="60" fill="#fff" stroke="#3b6fd4" rx="4" />
<text x="430" y="98" text-anchor="middle">OTA / Config</text>
<text x="430" y="116" text-anchor="middle">Identity / RBAC</text>
<rect x="520" y="72" width="160" height="60" fill="#fff" stroke="#3b6fd4" rx="4" />
<text x="600" y="98" text-anchor="middle">Digital Twin /</text>
<text x="600" y="116" text-anchor="middle">Simulation</text>
<rect x="20" y="170" width="680" height="110" fill="#eefaf0" stroke="#2e9a4d" rx="8" />
<text x="34" y="190" font-weight="bold">Site / Edge Layer</text>
<rect x="40" y="202" width="150" height="60" fill="#fff" stroke="#2e9a4d" rx="4" />
<text x="115" y="228" text-anchor="middle">Traffic Manager</text>
<text x="115" y="246" text-anchor="middle">Reservation Table</text>
<rect x="210" y="202" width="150" height="60" fill="#fff" stroke="#2e9a4d" rx="4" />
<text x="285" y="228" text-anchor="middle">Fleet Adapters</text>
<text x="285" y="246" text-anchor="middle">(per vendor)</text>
<rect x="380" y="202" width="150" height="60" fill="#fff" stroke="#2e9a4d" rx="4" />
<text x="455" y="228" text-anchor="middle">Resource Mgr</text>
<text x="455" y="246" text-anchor="middle">Doors / Lifts / Chargers</text>
<rect x="550" y="202" width="130" height="60" fill="#fff" stroke="#2e9a4d" rx="4" />
<text x="615" y="228" text-anchor="middle">Message Broker</text>
<text x="615" y="246" text-anchor="middle">MQTT / DDS / Zenoh</text>
<rect x="20" y="300" width="680" height="140" fill="#fff6ea" stroke="#d98a1f" rx="8" />
<text x="34" y="320" font-weight="bold">Robot Layer (onboard)</text>
<rect x="40" y="332" width="150" height="90" fill="#fff" stroke="#d98a1f" rx="4" />
<text x="115" y="356" text-anchor="middle">Mission Executor</text>
<text x="115" y="374" text-anchor="middle">Behavior Tree / FSM</text>
<text x="115" y="392" text-anchor="middle">Order Handling</text>
<rect x="210" y="332" width="150" height="90" fill="#fff" stroke="#d98a1f" rx="4" />
<text x="285" y="356" text-anchor="middle">Navigation Stack</text>
<text x="285" y="374" text-anchor="middle">Localization</text>
<text x="285" y="392" text-anchor="middle">Local Planner</text>
<rect x="380" y="332" width="150" height="90" fill="#fff" stroke="#d98a1f" rx="4" />
<text x="455" y="356" text-anchor="middle">Safety Layer</text>
<text x="455" y="374" text-anchor="middle">E-stop / Safety LiDAR</text>
<text x="455" y="392" text-anchor="middle">Speed limiting</text>
<rect x="550" y="332" width="130" height="90" fill="#fff" stroke="#d98a1f" rx="4" />
<text x="615" y="356" text-anchor="middle">Drivers</text>
<text x="615" y="374" text-anchor="middle">Motors / Sensors</text>
<line x1="360" y1="150" x2="360" y2="170" stroke="#555" stroke-width="2" />
<line x1="360" y1="280" x2="360" y2="300" stroke="#555" stroke-width="2" />
</svg>

**Layer responsibilities**

- **Robot layer.** Mission execution, local navigation, localization, and the certified safety function. It must keep operating safely if all upstream links drop.
- **Site/edge layer.** Low-latency coordination inside a facility: traffic reservations, door/elevator/charger arbitration, vendor adapters, and a local message broker. Placing it on-premises keeps operation independent of the internet.
- **Cloud/operations layer.** Multi-site orchestration, analytics, long-horizon planning, OTA updates, identity management, and dashboards.

### Fleet Management Components

1. **Task management.** Accepts jobs from a WMS/MES/API, validates them, queues them, and tracks each job's lifecycle. A typical state machine is `PENDING → ASSIGNED → EXECUTING → COMPLETED | FAILED | CANCELED`.
2. **Task allocation (MRTA).** Matches tasks to robots using cost models.
3. **Traffic and path coordination.** Deconflicts paths and manages intersections, corridors, and zones.
4. **Shared resource arbitration.** Handles chargers, elevators, automatic doors, conveyors, and parking bays. These are modeled as **mutex-like resources with leases**.
5. **State aggregation.** Maintains the robot registry, battery, pose, and health.
6. **Exception handling.** Covers blocked paths, robot stuck states, deadlock recovery, and operator escalation.
7. **Lifecycle operations.** Provisioning, configuration, OTA updates, and decommissioning.
8. **Observability.** Metrics, structured logs, distributed traces, and replayable event history.

### Multi-Robot Task Allocation (MRTA)

The widely used taxonomy (Gerkey and Matarić) classifies problems along three axes:

- **ST/MT:** single-task robots versus multi-task robots.
- **SR/MR:** single-robot tasks versus multi-robot tasks.
- **IA/TA:** instantaneous assignment versus time-extended assignment.

The simplest case, ST-SR-IA, is the **linear assignment problem**. Given $n$ robots, $m$ tasks, and cost $c_{ij}$ for robot $i$ doing task $j$:

$$\min \sum_{i=1}^{n}\sum_{j=1}^{m} c_{ij}\,x_{ij}$$

subject to

$$\sum_{i=1}^{n} x_{ij} = 1 \;\;\forall j, \qquad \sum_{j=1}^{m} x_{ij} \le 1 \;\;\forall i, \qquad x_{ij}\in\{0,1\}$$

The Hungarian algorithm solves this optimally in $O(n^3)$. Time-extended assignment with multiple tasks per robot, precedence, and time windows generalizes to vehicle-routing-style problems that are NP-hard, so production systems use heuristics or solvers such as OR-Tools.

**Common cost terms:** travel time or distance, queue and congestion penalty, battery-feasibility constraint, task priority or deadline slack, and capability match (payload, tool, zone access).

| Method | Style | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Hungarian / min-cost flow | Centralized | Optimal for instantaneous assignment | Needs a global view; does not model sequencing |
| Greedy / nearest-idle | Centralized | Simple and fast | Can be far from optimal |
| Contract Net / auctions | Distributed | Scales, tolerates failure | Communication overhead, sub-optimality |
| CBBA (Consensus-Based Bundle Algorithm) | Distributed | Conflict-free bundle assignment with consensus | Needs a consistent scoring function and multi-round convergence |
| OR-Tools / MILP VRP | Centralized | Handles time windows and capacities | Solve time grows with problem size |

**Example: Optimal Instantaneous Assignment**

```python
import numpy as np
from scipy.optimize import linear_sum_assignment

robots = {
    "amr_1": {"pos": (0.0, 0.0), "battery": 0.82},
    "amr_2": {"pos": (10.0, 2.0), "battery": 0.35},
    "amr_3": {"pos": (5.0, 8.0), "battery": 0.90},
}
tasks = {
    "t_a": {"pos": (9.0, 1.0), "energy_needed": 0.10},
    "t_b": {"pos": (1.0, 1.0), "energy_needed": 0.05},
    "t_c": {"pos": (5.0, 9.0), "energy_needed": 0.30},
}

INFEASIBLE = 1e6
R, T = list(robots), list(tasks)
cost = np.zeros((len(R), len(T)))

for i, rid in enumerate(R):
    for j, tid in enumerate(T):
        r, t = robots[rid], tasks[tid]
        dist = np.hypot(r["pos"][0] - t["pos"][0], r["pos"][1] - t["pos"][1])
        # Battery feasibility with a reserve margin
        if r["battery"] - t["energy_needed"] < 0.20:
            cost[i, j] = INFEASIBLE
        else:
            cost[i, j] = dist

rows, cols = linear_sum_assignment(cost)
for i, j in zip(rows, cols):
    if cost[i, j] >= INFEASIBLE:
        print(f"{R[i]} -> {T[j]}: infeasible, leave unassigned")
    else:
        print(f"{R[i]} -> {T[j]} (cost={cost[i, j]:.2f})")
```

**Output**



```
amr_1 -> t_b (cost=1.41)
amr_2 -> t_a (cost=1.41)
amr_3 -> t_c (cost=1.00)
```

### Multi-Robot Path Finding and Traffic Management

**Multi-Agent Path Finding (MAPF)** computes collision-free paths for $k$ agents on a graph. Optimal MAPF is NP-hard, so practical solvers make trade-offs:

- **Prioritized planning.** Plan robots one at a time in priority order; each treats earlier paths as moving obstacles. It is fast but incomplete and can produce poor solutions.
- **Conflict-Based Search (CBS).** A two-level search: the high level resolves conflicts by adding constraints, and the low level replans single agents. It is complete and optimal for its cost objective, but can be exponential in the worst case.
- **Reservation tables.** Space-time resources are booked ahead of use, which suits structured environments such as warehouses.
- **Lane/graph-based traffic control.** Robots follow a roadmap of directed lanes and intersections; the manager grants exclusive access to conflict zones.

**Common failure modes:** deadlock (cyclic wait at intersections), livelock (robots repeatedly yielding to each other), and head-on encounters in narrow corridors.

**Deadlock prevention strategies:** ordered resource acquisition, one-way lane conventions, intersection tokens, timeouts with rollback to a safe waypoint, and bounded waiting with priority aging.

**Example: Time-Windowed Reservation Table**

```python
from collections import defaultdict
from dataclasses import dataclass

@dataclass(frozen=True)
class Reservation:
    robot_id: str
    t_start: float
    t_end: float

class ReservationTable:
    def __init__(self):
        self._table = defaultdict(list)  # resource_id -> [Reservation]

    def _overlaps(self, a_start, a_end, b_start, b_end):
        return a_start < b_end and b_start < a_end

    def try_reserve(self, robot_id, resource_id, t_start, t_end):
        for r in self._table[resource_id]:
            if r.robot_id != robot_id and self._overlaps(
                t_start, t_end, r.t_start, r.t_end
            ):
                return False
        self._table[resource_id].append(Reservation(robot_id, t_start, t_end))
        return True

    def try_reserve_path(self, robot_id, segments):
        """All-or-nothing reservation of (resource_id, t_start, t_end) tuples."""
        acquired = []
        for res_id, t0, t1 in segments:
            if self.try_reserve(robot_id, res_id, t0, t1):
                acquired.append((res_id, t0, t1))
            else:
                for a in acquired:
                    self.release(robot_id, *a)
                return False
        return True

    def release(self, robot_id, resource_id, t_start, t_end):
        self._table[resource_id] = [
            r for r in self._table[resource_id]
            if not (r.robot_id == robot_id
                    and r.t_start == t_start and r.t_end == t_end)
        ]
```

The all-or-nothing reservation avoids hold-and-wait, one of the four conditions required for deadlock.

### Communication and Middleware

| Option | Model | Typical Role | Notes |
| --- | --- | --- | --- |
| ROS 2 over DDS | Pub/sub with QoS | Intra-robot and same-network multi-robot | Multicast discovery can become noisy at scale |
| Fast DDS Discovery Server | Centralized discovery | Reduces discovery traffic | Discovery server availability becomes a design concern |
| Zenoh (e.g. rmw_zenoh, zenoh-bridge-ros2dds) | Pub/sub with routing | WAN and constrained networks, bridging | Support level varies by ROS 2 distribution |
| MQTT | Broker-based pub/sub | Fleet manager ↔ robot, cloud telemetry | Used by VDA 5050; QoS 0/1/2 semantics |
| gRPC / REST | RPC | Task APIs, admin services | Request/response, not streaming by default |
| WebSocket | Bidirectional stream | Dashboards, teleoperation | Needs reconnection logic |

**Design guidance**

- **Separate traffic classes.** High-rate sensor data stays local to the robot. Only compact state (pose, battery, task status) travels to the fleet layer.
- **Namespacing.** Every robot gets a unique namespace or identity (`/robot_1/...`) so that topics, TF frames, and parameters do not collide.
- **Use QoS deliberately.** State messages are typically `RELIABLE` with a small history, or `BEST_EFFORT` for high-rate telemetry. Latched or `TRANSIENT_LOCAL` state suits configuration and maps.
- **Assume disconnection.** Robots buffer state and continue their current order, and the manager treats silence as unknown state, not as failure of the robot.
- **Bandwidth budgeting.** The aggregate load from $n$ robots publishing at rate $f$ with message size $s$ is roughly $n \cdot f \cdot s$, and it can be multiplied further by broker fan-out to subscribers.

**Example: Namespaced ROS 2 Multi-Robot Launch**

```python
# multi_robot.launch.py
from launch import LaunchDescription
from launch_ros.actions import Node

ROBOTS = [
    {"name": "robot_1", "x": 0.0, "y": 0.0},
    {"name": "robot_2", "x": 2.0, "y": 0.0},
    {"name": "robot_3", "x": 4.0, "y": 0.0},
]

def generate_launch_description():
    actions = []
    for r in ROBOTS:
        actions.append(
            Node(
                package="my_robot_bringup",
                executable="mission_executor",
                namespace=r["name"],
                name="mission_executor",
                parameters=[{
                    "robot_id": r["name"],
                    "initial_x": r["x"],
                    "initial_y": r["y"],
                    "tf_prefix": r["name"],
                }],
                remappings=[
                    ("/tf", "tf"),
                    ("/tf_static", "tf_static"),
                ],
            )
        )
    return LaunchDescription(actions)
```

The remappings keep each robot's TF tree separate, which is a common requirement in multi-robot ROS 2 setups (exact remapping needs vary by package). Isolation can also be done with `ROS_DOMAIN_ID` per robot, at the cost of needing a bridge for cross-robot traffic.

### Interoperability Standards

**VDA 5050.** An open interface between AGV/AMR fleets and a master control system, using MQTT with JSON payloads. Its main topics are:

- `order`: master control → robot. Contains a graph of nodes and edges to traverse.
- `instantActions`: master control → robot. Immediate actions such as pause or cancel.
- `state`: robot → master control. Position, battery, current order progress, errors.
- `connection`: robot → broker. Online/offline status, usually implemented with an MQTT last-will message.
- `visualization`: robot → observers. High-rate position for display.

Newer versions of the specification also define a robot capability declaration (a "factsheet"). Field details vary by version, so consult the specification for the version in use.

**Example: Order Message (Simplified)**

```json
{
  "headerId": 42,
  "timestamp": "2026-09-29T08:15:30.000Z",
  "version": "2.0.0",
  "manufacturer": "AcmeRobotics",
  "serialNumber": "AMR-0007",
  "orderId": "order-7f3a",
  "orderUpdateId": 0,
  "nodes": [
    {"nodeId": "n1", "sequenceId": 0, "released": true,
     "nodePosition": {"x": 1.0, "y": 2.0, "mapId": "site-a"}, "actions": []},
    {"nodeId": "n2", "sequenceId": 2, "released": true,
     "nodePosition": {"x": 8.0, "y": 2.0, "mapId": "site-a"},
     "actions": [{"actionType": "pick", "actionId": "a1", "blockingType": "HARD"}]}
  ],
  "edges": [
    {"edgeId": "e1", "sequenceId": 1, "released": true,
     "startNodeId": "n1", "endNodeId": "n2", "maxSpeed": 1.2}
  ]
}
```

The `orderUpdateId` field allows a manager to extend an active order without restarting it. This is the "horizon" model, where only part of the path is released to the robot at a time, so the manager can withhold the rest until traffic permits.

**Open-RMF (Robotics Middleware Framework).** An open-source, ROS 2-based framework for interoperating heterogeneous fleets and shared building infrastructure. Its main ideas are:

- **Fleet adapters** wrap each vendor's API behind a common interface.
- A shared **traffic schedule** lets fleets see each other's intended trajectories and negotiate conflicts.
- **Door, lift, and workcell adapters** expose infrastructure to the same task system.
- A **task dispatcher** bids tasks to fleets based on estimated completion.

**MassRobotics Interoperability Standard.** A lightweight standard for robots to report identity, status, and location to a common monitoring layer, aimed at cross-vendor visibility.

### State Management and Consistency

- **Single source of truth per fact.** The robot is authoritative for its own pose, battery, and execution state. The manager is authoritative for task assignment and reservations.
- **Idempotent commands.** Every command carries a unique ID (for example `orderId` plus `orderUpdateId`), so a duplicated message has no additional effect.
- **Monotonic versioning.** Reject stale updates with lower version numbers.
- **Leases, not locks.** Resource ownership expires unless renewed, so a crashed robot cannot hold a door or charger forever.
- **Eventual consistency for shared maps.** Multi-robot SLAM and semantic map merging can use last-writer-wins or CRDT-style merging, depending on the data type.
- **Leader election for fleet manager HA.** Run replicas of the manager with a consensus store (such as etcd or Raft-based systems) so that exactly one instance is active.

### Task Dispatch Sequence

```mermaid
sequenceDiagram
    participant WMS as WMS / API
    participant FM as Fleet Manager
    participant TM as Traffic Manager
    participant R as Robot
    WMS->>FM: Submit task (pick A -> drop B)
    FM->>FM: Compute cost matrix and assign robot
    FM->>TM: Request path reservation (segments, time windows)
    TM-->>FM: Reservation granted (or alternative route)
    FM->>R: order (nodes, edges, released horizon)
    R-->>FM: state (ACK, order accepted)
    loop Execution
        R-->>FM: state (pose, progress, battery)
        FM->>TM: Extend reservations, release passed segments
        FM->>R: orderUpdate (release more nodes)
    end
    R-->>FM: state (order complete)
    FM-->>WMS: Task completed
    Note over FM,R: If heartbeat lost, FM marks robot UNKNOWN and reassigns after lease expiry
```

### Example: Fault-Tolerant Dispatcher with Leases

```python
import time
import uuid
from dataclasses import dataclass, field
from enum import Enum

class TaskState(Enum):
    PENDING = "pending"
    ASSIGNED = "assigned"
    EXECUTING = "executing"
    COMPLETED = "completed"
    FAILED = "failed"

@dataclass
class Task:
    goal: str
    task_id: str = field(default_factory=lambda: uuid.uuid4().hex[:8])
    state: TaskState = TaskState.PENDING
    robot_id: str | None = None
    lease_expires: float = 0.0
    attempts: int = 0

class Dispatcher:
    LEASE_SEC = 10.0
    MAX_ATTEMPTS = 3

    def __init__(self):
        self.tasks: dict[str, Task] = {}
        self.last_heartbeat: dict[str, float] = {}

    def heartbeat(self, robot_id: str):
        self.last_heartbeat[robot_id] = time.monotonic()
        for t in self.tasks.values():
            if t.robot_id == robot_id and t.state in (
                TaskState.ASSIGNED, TaskState.EXECUTING
            ):
                t.lease_expires = time.monotonic() + self.LEASE_SEC

    def assign(self, task: Task, robot_id: str):
        task.robot_id = robot_id
        task.state = TaskState.ASSIGNED
        task.attempts += 1
        task.lease_expires = time.monotonic() + self.LEASE_SEC
        self.tasks[task.task_id] = task
        # send_order(robot_id, task): command must be idempotent by task_id

    def reap_expired(self):
        now = time.monotonic()
        for t in self.tasks.values():
            if t.state in (TaskState.ASSIGNED, TaskState.EXECUTING) \
                    and now > t.lease_expires:
                if t.attempts >= self.MAX_ATTEMPTS:
                    t.state = TaskState.FAILED   # escalate to operator
                else:
                    t.state = TaskState.PENDING  # eligible for reassignment
                    t.robot_id = None
```

**Key Points**

- Use `time.monotonic()` for lease timing, so wall-clock adjustments cannot cause premature expiry.
- Before reassigning, the manager must ensure that the original robot will not also complete the task. Robots should stop or verify their lease when they lose contact, or the task must be safe to execute twice.
- A task that fails repeatedly should escalate to an operator instead of looping forever.

### Fault Tolerance and Degraded Modes

| Failure | Detection | Response |
| --- | --- | --- |
| Robot loses network | Heartbeat timeout, MQTT last-will | Robot finishes the safe portion of its order or holds at a safe stop; manager marks it UNKNOWN and keeps its reservations until the lease expires |
| Fleet manager crash | Standby health check | Failover to the standby; robots keep executing already released orders |
| Robot stuck or blocked | No progress within a time bound | Replan, request a detour, then escalate to an operator |
| Deadlock | Cycle detection in the wait-for graph | Reroute one robot, back off to a waypoint, or apply priority override |
| Sensor or localization failure | Onboard diagnostics | Robot enters a safe stop and reports an error state |
| Message loss or duplication | Sequence gaps, IDs | Idempotent handling and resynchronization by full state exchange |
| Shared resource failure (lift or door) | Adapter timeout | Reroute or hold tasks that require it |

**Degradation ladder.** Full fleet coordination → local coordination with cached plans → autonomous stop-and-wait → operator recovery.

Behavior in each mode depends on the site's safety case and vendor implementation. Safety functions are commonly required to be independent of the fleet software; consult the applicable safety standards (for example ISO 3691-4 and ISO 13849 for industrial vehicles and safety-related control) for the deployment.

### Scalability Considerations

- **Discovery cost.** With plain multicast DDS discovery, peer-to-peer discovery grows roughly as $O(n^2)$ with participant count. Discovery servers, domain partitioning, or a router/bridge layer reduce this. Practical limits depend on the middleware, network, and configuration, so measure them.
- **Sharding.** Split large sites into zones with per-zone traffic managers, and coordinate at zone boundaries only.
- **Planning frequency.** Replan on events (new task, blocked path) instead of at a fixed high rate.
- **Broker capacity.** Size MQTT brokers for the peak of $n \cdot f$ messages per second and use retained messages sparingly.
- **Horizon-limited orders.** Releasing only a short lookahead of nodes reduces the cost of replanning and stale plans.
- **Simulation at scale.** Validate with simulated fleets much larger than the target deployment before rollout. Gazebo-based multi-robot simulation and dedicated fleet simulators are common; hardware and time budgets vary.

### Security

- **Per-robot identity.** Unique credentials or X.509 certificates for each robot, with revocation.
- **Transport security.** mTLS for MQTT/gRPC. For ROS 2, SROS2 provides DDS security (authentication, access control, encryption) but adds configuration overhead.
- **Authorization.** Limit each robot to its own topic namespace, for example an MQTT ACL such as `fleet/+/AMR-0007/#`.
- **Command integrity.** Validate and rate-limit commands, and reject orders that violate speed or zone limits, even when they come from an authenticated manager.
- **Segmentation.** Isolate the robot network from corporate IT and the internet, and expose only the required services.
- **Auditability.** Log commands, operator overrides, and configuration changes.

### Deployment and Operations

- **OTA updates.** Stage by canary group, verify health, then roll forward or roll back. Never update robots mid-task unless the system supports safe handoff.
- **Version skew.** The fleet manager and robots will run different versions during rollouts, so interfaces need explicit versioning (VDA 5050 messages carry a `version` field for this reason).
- **Observability.** Key indicators include task throughput, mean time to complete, robot utilization, idle/charging/blocked time ratios, replan rate, deadlock count, and message latency.
- **Digital twin.** A model of the site and fleet used for what-if analysis, regression testing, and operator training.
- **Human interaction.** Include zones with speed limits, geofenced restricted areas, and operator-triggered holds or fleet-wide stop.
- **Testing pyramid.** Unit tests for allocation and reservation logic, simulation tests for traffic scenarios, hardware-in-the-loop tests, and staged pilot deployments.

### Design Trade-offs and Decision Guide

| Scenario | Suggested Direction |
| --- | --- |
| Single vendor, single warehouse, structured layout | Centralized or hierarchical manager with a lane-based traffic system |
| Multiple vendors sharing a building | Federated or interoperability layer (for example Open-RMF or VDA 5050 adapters) with a shared traffic schedule |
| Unreliable or intermittent connectivity (field robotics, mining, agriculture) | Decentralized or hybrid with high onboard autonomy and asynchronous synchronization |
| Very large numbers of simple robots | Swarm-style local rules with minimal global coordination |
| Strict safety certification | Keep safety logic onboard and independent, and treat the fleet layer as advisory for safety |

### Common Pitfalls

1. **Putting safety in the cloud.** Network latency and outages make cloud-dependent safety unacceptable.
2. **Non-idempotent commands.** Retried messages cause duplicate pickups or repeated movements.
3. **Ignoring the time dimension.** Path plans that consider space but not time produce conflicts.
4. **Holding resources indefinitely.** Without leases, a failed robot blocks a door, lift, or charger.
5. **Trusting robot state blindly.** Stale or out-of-order state can lead to wrong assignments, so timestamp and version everything.
6. **Global replanning on every event.** It causes oscillation and heavy compute load.
7. **No operator path.** Systems need a clear route for humans to intervene, reassign, or recover.
8. **Under-testing at scale.** Behavior that is stable with 5 robots can deadlock or saturate networks with 100 [Unverified: the threshold depends on layout, traffic density, and network].

**Conclusion**

Multi-robot and fleet architecture is largely a question of where to draw boundaries: between onboard autonomy and fleet coordination, between centralized optimization and decentralized robustness, and between vendor-specific control and standardized interfaces. A resilient design keeps safety and short-horizon reactivity on the robot, uses a site-level manager for traffic and shared resources, and treats the cloud as the layer for orchestration, analytics, and operations. Idempotent messaging, leases, versioned interfaces, and explicit degraded modes turn an unreliable network into a dependable system.

**Related Topics**

- Multi-Agent Path Finding algorithms (CBS, ECBS, prioritized planning)
- Multi-Robot Task Allocation: auctions, CBBA, and vehicle-routing formulations
- VDA 5050 in depth: order graphs, actions, and error handling
- Open-RMF: fleet adapters, traffic schedule, and task dispatch
- Multi-robot SLAM and map merging
- ROS 2 middleware tuning: DDS discovery, Zenoh, and QoS profiles
- Digital twins and large-scale fleet simulation
- Functional safety for mobile robots (ISO 3691-4, ISO 13849)
- Fleet observability, telemetry pipelines, and OTA update strategies
- Swarm robotics and emergent coordination