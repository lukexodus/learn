## Fleet Management for Mobile Cobots


### Overview

**Fleet management** for mobile cobots is the set of software systems, interfaces, algorithms, and operational processes that coordinate a group of mobile robots (AMRs, AGVs, and mobile manipulators) so that they collectively complete production and logistics work reliably, safely, and efficiently. A **mobile cobot** in this context is a mobile platform, often carrying a collaborative arm or a collaborative tool, that works in spaces shared with people.

A fleet management system (FMS), sometimes called a **fleet manager**, **master control**, **traffic manager**, or **robot orchestration platform**, typically covers:

- **Mission and order management**: receiving work from enterprise systems and turning it into robot-executable missions
- **Task allocation and scheduling**: choosing which robot does which job, and when
- **Traffic and route management**: preventing collisions, deadlocks, and congestion
- **Map, zone, and configuration management**: distributing maps, speed zones, keep-out areas, and parameters
- **Charging and battery management**: keeping robots energized without starving throughput
- **Infrastructure integration**: doors, elevators, conveyors, machines, and PLCs
- **Monitoring, diagnostics, and analytics**: health, KPIs, alarms, and audit trails
- **Human interfaces**: dashboards, worker terminals, alerts, and exception handling
- **Software lifecycle management**: updates, rollback, versioning, and fleet-wide configuration
- **Security and access control**: authentication, authorization, and network protection

For **mobile cobots specifically**, fleet management adds requirements that go beyond pure transport AMRs:

- **Manipulation-aware missions**: a task includes navigation *and* arm actions (pick, place, tend a machine, inspect), so the FMS must model skills, tool state, and station readiness, not only positions.
- **Capability-aware allocation**: not every robot can do every job (different grippers, payloads, reach, vision, certifications).
- **Mode-dependent safety states**: robots operate differently in transit versus manipulation, and the fleet layer must respect these modes (e.g., no re-routing a robot that is mid-manipulation without a safe sequence).
- **Human-shared spaces**: the FMS must enforce zone rules, speed limits, and yielding behaviors around workers, and support operator interaction at workstations.
- **Process integration**: tight coupling with machines and quality systems (handshakes, recipe selection, traceability).

**Key Points**

- The FMS is an **application-level coordination system**. It is **not** a safety system. Safety-rated functions (protective stops, safeguarded speed limiting, arm safety limits) must remain in certified robot and safety hardware and must not depend on the fleet manager being available or correct.
- Fleet performance depends as much on **infrastructure and process design** (layout, networks, buffers, handshakes, charging points) as on algorithms.
- Products, protocol versions, and standards evolve. Specific interface details (message fields, versions, vendor features) should be verified against current documentation. [Unverified]

---

### Fleet Management Architecture

```mermaid
flowchart TB
    subgraph ENT["Enterprise Layer"]
        ERP["ERP"]
        MES["MES"]
        WMS["WMS"]
    end

    subgraph FMS["Fleet Management System"]
        API["Order / Mission API"]
        ALLOC["Task Allocation and Scheduling"]
        TRAFFIC["Traffic and Route Management"]
        CHARGE["Charging and Energy Management"]
        MAPS["Map / Zone / Config Management"]
        INFRA["Infrastructure Integration"]
        MON["Monitoring, Alarms, Analytics"]
        OTA["Software and Parameter Distribution"]
        AUTH["Identity, Access Control, Audit"]
    end

    subgraph EDGE["Site / Edge Network"]
        BROKER["Message Broker (MQTT / DDS / gRPC)"]
        WIFI["Wi-Fi / Private 5G Infrastructure"]
        TIME["Time Sync (NTP / PTP)"]
    end

    subgraph ROB["Robots"]
        R1["Mobile Cobot A (base + arm)"]
        R2["Mobile Cobot B"]
        R3["Transport AMR"]
    end

    subgraph SITE["Site Infrastructure"]
        DOOR["Automatic Doors"]
        ELEV["Elevators"]
        MACH["Machines / PLCs / Conveyors"]
        CHG["Charging Stations"]
    end

    subgraph HMI["Human Interfaces"]
        DASH["Supervisor Dashboard"]
        TERM["Worker Terminals / Tablets"]
        ALERT["Alerts (SMS / Email / Andon)"]
    end

    ENT --> API
    API --> ALLOC
    ALLOC --> TRAFFIC
    TRAFFIC --> BROKER
    CHARGE --> ALLOC
    MAPS --> BROKER
    OTA --> BROKER
    INFRA --> DOOR
    INFRA --> ELEV
    INFRA --> MACH
    BROKER <--> WIFI
    WIFI <--> ROB
    CHG --- R1
    CHG --- R2
    CHG --- R3
    ROB --> BROKER
    BROKER --> MON
    MON --> DASH
    MON --> ALERT
    TERM <--> API
    AUTH -. "governs" .-> API
```

#### Layered Responsibilities

| Layer | Responsibility | Time Scale |
| --- | --- | --- |
| **Enterprise integration** | Accept jobs from ERP/MES/WMS, report completion, provide traceability | Seconds to hours |
| **Task allocation and scheduling** | Assign missions to robots, sequence work, handle priorities and deadlines | Seconds to minutes |
| **Traffic and route management** | Plan and reserve routes, arbitrate intersections and shared resources | 100 ms to seconds |
| **Robot autonomy** | Local navigation, obstacle avoidance, docking, manipulation skills | Milliseconds to seconds |
| **Safety functions** | Protective stops, speed and separation monitoring, safe arm limits | Milliseconds (hardware-level, independent) |

#### Centralized, Decentralized, and Hybrid Fleet Control

| Approach | Description | Pros | Cons |
| --- | --- | --- | --- |
| **Centralized** | One server plans and dispatches for all robots | Global optimization, simple auditing, consistent view | Server and network dependence; scaling limits |
| **Decentralized** | Robots negotiate among themselves | Robust, scalable | Harder to guarantee global properties; harder to audit |
| **Hybrid** | Central mission dispatch and reservations; local navigation and negotiation | Balance of optimality and resilience | More design complexity |

Most commercial fleet managers are **hybrid**: the central system assigns work and manages shared resources (aisles, intersections, elevators, chargers), while each robot performs local perception, obstacle avoidance, and manipulation autonomously and can operate safely if the link is degraded.

---

### Missions, Tasks, and Skills

#### Mission Model

A **mission** (or order) is a unit of work delivered to the fleet. It is decomposed into **tasks** and **actions**.

| Element | Description | Example |
| --- | --- | --- |
| **Order / job** | Business-level request | "Tend CNC-3 with batch 481" |
| **Mission** | Robot-executable plan for one robot | Navigate to CNC-3, dock, load part, start cycle, undock |
| **Task** | Step within a mission | "Pick raw part from tray" |
| **Action / skill** | Atomic parameterized capability | `finePosition(marker=17)`, `pick(part=A)`, `openDoor(id=CNC3)` |
| **Constraints** | Time windows, priorities, prerequisites | Complete before 14:00; requires vision-equipped robot |
| **Preconditions / postconditions** | State that must hold before/after | Machine door open; tray slot occupied |

Mission states typically follow a lifecycle:

```mermaid
stateDiagram-v2
    [*] --> Created
    Created --> Queued: validated
    Queued --> Assigned: robot_selected
    Assigned --> InProgress: robot_accepted
    InProgress --> Paused: operator_hold OR blocked
    Paused --> InProgress: resume
    InProgress --> Completed: all_tasks_done
    InProgress --> Failed: unrecoverable_error
    Assigned --> Queued: robot_rejected OR robot_lost
    InProgress --> Queued: reassign_after_fault
    Queued --> Cancelled: cancelled_by_user
    Assigned --> Cancelled: cancelled_by_user
    Failed --> Queued: retry_policy_allows
    Completed --> [*]
    Cancelled --> [*]
    Failed --> [*]
```

**Example** — A mission definition as JSON, combining navigation and manipulation actions with preconditions and error handling (the schema is illustrative rather than a specific product's format):

```json
{
  "missionId": "M-2025-000731",
  "priority": 3,
  "deadline": "2025-02-10T14:00:00Z",
  "requiredCapabilities": ["manipulator", "gripper_parallel", "vision_2d"],
  "steps": [
    {"id": "s1", "type": "navigate", "target": "station:CNC3_DOCK", "maxSpeed": 0.8},
    {"id": "s2", "type": "finePosition", "params": {"markerId": 17, "tolerance_mm": 3}},
    {"id": "s3", "type": "infrastructure", "params": {"device": "CNC3_DOOR", "command": "open", "timeout_s": 20}},
    {"id": "s4", "type": "manipulate", "skill": "pickAndLoad",
     "params": {"partType": "housing_A", "trayId": "T12", "slot": "next_free"},
     "onError": {"retry": 2, "fallback": "requestOperatorAssist"}},
    {"id": "s5", "type": "infrastructure", "params": {"device": "CNC3", "command": "startCycle"}},
    {"id": "s6", "type": "stowArm"},
    {"id": "s7", "type": "navigate", "target": "station:STANDBY_2"}
  ],
  "postconditions": {"cnc3_state": "running", "trayT12_slots_free": ">=0"}
}
```

#### Capability and Resource Modeling

The FMS needs an accurate model of robot capabilities and resources to avoid assigning infeasible work.

| Attribute | Examples |
| --- | --- |
| **Mechanical** | Payload, reach, mounting height, footprint, turning radius |
| **Tools and end-effectors** | Gripper type, vacuum, screwdriver, currently attached tool, tool-change ability |
| **Sensors** | 2D/3D vision, force/torque, barcode/RFID reader |
| **Software skills** | Available skill packages and versions |
| **State** | Battery level, health, mode (transit/manipulation), current load, error status |
| **Certification/site permissions** | Approved zones, cleanroom compatibility, safety configuration hash |

**Example** — Capability-aware eligibility filter:

```python
from dataclasses import dataclass, field


@dataclass
class RobotProfile:
    robot_id: str
    capabilities: set
    payload_kg: float
    battery_pct: float
    mode: str = "transit"                # transit | manipulation | fault | charging
    safety_config_hash: str = ""
    allowed_zones: set = field(default_factory=set)
    skill_versions: dict = field(default_factory=dict)


@dataclass
class MissionRequirement:
    capabilities: set
    payload_kg: float
    zones: set
    min_skill_versions: dict
    approved_safety_hash: str


def eligible(robot: RobotProfile, req: MissionRequirement, min_battery=25.0) -> tuple[bool, str]:
    if robot.mode in ("fault", "charging") and robot.battery_pct < 60:
        return False, "unavailable"
    if not req.capabilities <= robot.capabilities:
        return False, "missing capability"
    if robot.payload_kg < req.payload_kg:
        return False, "payload"
    if robot.battery_pct < min_battery:
        return False, "battery"
    if not req.zones <= robot.allowed_zones:
        return False, "zone permission"
    if robot.safety_config_hash != req.approved_safety_hash:
        return False, "safety configuration not approved"
    for skill, ver in req.min_skill_versions.items():
        if robot.skill_versions.get(skill, 0) < ver:
            return False, f"skill {skill} outdated"
    return True, "ok"
```

---

### Task Allocation and Scheduling

#### Problem Framing

Allocation assigns missions to robots. With $n$ robots and $m$ missions, a basic assignment minimizes total cost:

$$\min \sum_{i=1}^{n}\sum_{j=1}^{m} c_{ij}\,x_{ij} \quad \text{s.t.} \quad \sum_j x_{ij} \le 1,\;\; \sum_i x_{ij} = 1,\;\; x_{ij}\in\{0,1\}$$

The cost $c_{ij}$ for mobile cobots is a composite:

$$c_{ij} = w_t\,(t^{\text{travel}}_{ij} + t^{\text{exec}}_{ij}) + w_e\,E_{ij} + w_b\,P^{\text{batt}}_{i} + w_l\,L_i + w_h\,R^{\text{human}}_{ij} + w_p\,P^{\text{prio}}_{j}$$

where $t^{\text{travel}}$ and $t^{\text{exec}}$ are travel and execution times, $E_{ij}$ is energy use, $P^{\text{batt}}_i$ penalizes low battery, $L_i$ captures load balance, $R^{\text{human}}_{ij}$ penalizes routes through busy human areas, and $P^{\text{prio}}_j$ reflects priority/deadline urgency. The weights $w_*$ encode organizational priorities.

#### Allocation Strategies

| Strategy | Description | Best For |
| --- | --- | --- |
| **Nearest-idle / greedy** | Assign to the closest available capable robot | Simple, low-latency dispatch |
| **Hungarian (batch assignment)** | Optimal one-to-one assignment for a batch | Periodic batch dispatch |
| **Sequential single-item auctions** | Robots bid marginal cost; best bid wins | Dynamic arrivals, time-extended schedules |
| **Insertion heuristics / VRP solvers** | Build routes for multi-stop sequences | Milk-run and pick-list jobs |
| **Constraint programming / MILP** | Encode precedence, time windows, capabilities | Scheduled production with tight constraints |
| **Rule-based dispatch** | Explicit rules (priority classes, dedicated robots per line) | Predictable, explainable behavior |
| **Rolling-horizon re-optimization** | Re-solve periodically with a lookahead window | Dynamic environments |
| **Learning-based dispatch** | Learned heuristics or RL policies | Research/advisory; require validation [Unverified maturity] |

**Example** — Dispatch scoring combining travel time, energy, battery, and human-density penalties with hysteresis to prevent assignment thrashing:

```python
import math


def score(robot, mission, weights, human_density_fn, current_assignment=None):
    """Lower is better. `robot` and `mission` expose the attributes used below."""
    travel_t = math.dist(robot.position, mission.pickup_xy) / max(robot.speed_mps, 0.1)
    exec_t = mission.est_duration_s
    energy = robot.energy_per_meter * math.dist(robot.position, mission.pickup_xy) + mission.est_energy_wh

    battery_pen = max(0.0, 40.0 - robot.battery_pct)
    load_pen = robot.missions_last_hour
    human_pen = human_density_fn(robot.position, mission.pickup_xy)   # 0..1 along route
    urgency = 1.0 / max(mission.time_to_deadline_s, 60.0)

    s = (weights['time'] * (travel_t + exec_t)
         + weights['energy'] * energy
         + weights['battery'] * battery_pen
         + weights['load'] * load_pen
         + weights['human'] * 100.0 * human_pen
         - weights['urgency'] * 1000.0 * urgency)

    # Hysteresis: prefer keeping an existing assignment unless the improvement is material
    if current_assignment == robot.robot_id:
        s -= weights['stickiness']
    return s


def choose_robot(robots, mission, weights, human_density_fn, eligible_fn):
    candidates = [(score(r, mission, weights, human_density_fn, mission.assigned_to), r)
                  for r in robots if eligible_fn(r, mission)[0]]
    return min(candidates, key=lambda x: x[0])[1] if candidates else None
```

#### Scheduling Considerations for Mobile Cobots

- **Manipulation duration variability**: Pick/place and machine-tending durations vary; scheduling should use distributions or conservative estimates and re-plan on deviation.
- **Station occupancy and docking exclusivity**: A station usually supports one robot at a time; treat it as a **unit-capacity resource**.
- **Buffers and handshakes**: Machine cycle end, part availability, and tray readiness are preconditions; the FMS should observe them (via PLC/OPC UA) before dispatching.
- **Batching and milk runs**: Combine multiple deliveries/pickups into one trip when feasible.
- **Preemption policy**: Define when a running mission may be interrupted (typically only at safe points such as between skills, with the arm stowed).
- **Load leveling**: Prevent a few robots from being overused, which concentrates wear and creates charging bottlenecks.

---

### Traffic and Route Management

Traffic management prevents collisions, deadlocks, and congestion among robots (and manages interactions with humans and infrastructure).

#### Route Representation

| Representation | Description | Notes |
| --- | --- | --- |
| **Free-space navigation** | Robots plan in an occupancy map | Flexible; harder to coordinate globally |
| **Roadmap / topological graph** | Predefined nodes and directed edges (lanes) | Predictable; easy reservations; common in fleet managers |
| **Hybrid** | Roadmap for long-distance, free-space for local docking | Common compromise |
| **Semantic zones** | Named zones with rules (speed limit, one-way, no-stop, pedestrian area) | Essential for human-shared spaces |

#### Coordination Techniques

| Technique | Mechanism |
| --- | --- |
| **Reservation tables** | Robots reserve nodes/edges over time windows |
| **Resource locks / semaphores** | Exclusive access to intersections, narrow corridors, docks |
| **One-way lanes and priority rules** | Reduce head-on conflicts |
| **Passing bays / yielding areas** | Physical spaces for resolving encounters |
| **Multi-agent path finding (MAPF)** | Compute conflict-free paths (CBS, prioritized planning, cooperative A*) |
| **Deadlock detection and recovery** | Wait-for-graph cycle detection; back-off or re-route |
| **Speed shaping** | Modulate speeds based on congestion or human presence |

Deadlock occurs when robots wait cyclically for each other's resources. A wait-for graph $G=(V,E)$ with an edge $i \to j$ if robot $i$ waits for a resource held by $j$ has a deadlock iff it contains a cycle.

**Example** — Node-and-edge reservation with time windows and a lease timeout:

```python
import time
from collections import defaultdict


class TrafficReservations:
    def __init__(self, lease_s=10.0):
        self.lease_s = lease_s
        self.node_locks = {}                      # node -> (robot_id, expires_at)
        self.edge_locks = {}                      # (a, b) -> (robot_id, expires_at)
        self.waiting_for = {}                     # robot_id -> robot_id it waits for

    def _expired(self, entry):
        return entry is None or entry[1] < time.monotonic()

    def try_reserve_path(self, robot_id, path):
        """Reserve all nodes/edges in `path` atomically or none."""
        needed_nodes = path
        needed_edges = list(zip(path[:-1], path[1:]))
        conflicts = set()

        for n in needed_nodes:
            e = self.node_locks.get(n)
            if not self._expired(e) and e[0] != robot_id:
                conflicts.add(e[0])
        for a, b in needed_edges:
            opp = self.edge_locks.get((b, a))          # opposite direction => swap conflict
            if not self._expired(opp) and opp[0] != robot_id:
                conflicts.add(opp[0])

        if conflicts:
            self.waiting_for[robot_id] = next(iter(conflicts))
            return False

        exp = time.monotonic() + self.lease_s
        for n in needed_nodes:
            self.node_locks[n] = (robot_id, exp)
        for e in needed_edges:
            self.edge_locks[e] = (robot_id, exp)
        self.waiting_for.pop(robot_id, None)
        return True

    def renew(self, robot_id):
        exp = time.monotonic() + self.lease_s
        for table in (self.node_locks, self.edge_locks):
            for k, (rid, _) in list(table.items()):
                if rid == robot_id:
                    table[k] = (rid, exp)

    def release(self, robot_id):
        for table in (self.node_locks, self.edge_locks):
            for k in [k for k, v in table.items() if v[0] == robot_id]:
                del table[k]
        self.waiting_for.pop(robot_id, None)

    def find_deadlock(self):
        visited = set()
        for start in self.waiting_for:
            path, node = [], start
            while node is not None and node not in visited:
                visited.add(node)
                path.append(node)
                node = self.waiting_for.get(node)
                if node in path:
                    return path[path.index(node):]
        return None
```

#### Human-Aware Traffic Rules

Mobile cobots share space with people, so traffic rules should include:

- **Pedestrian zones** with reduced speed and larger clearances
- **Dynamic speed limits** based on time of day, shift change, or detected human density
- **No-stop zones** (e.g., doorways, crossings) to avoid blocking egress or workflow
- **Yielding behavior** with clear signaling
- **Restricted manipulation areas**: the arm may only be deployed in designated stations, not in aisles
- **Emergency egress paths** kept clear

**Key Points**

- Route plans should account for **arm state**. A robot with an extended arm or a carried load has a larger footprint and different stopping behavior, and should be excluded from narrow routes.
- Traffic managers must handle **blocked or failed robots**: a stopped robot in a corridor needs a recovery procedure (tow, manual push in a defined mode, or bypass route), and other robots must reroute promptly.

---

### Communication Protocols and Interoperability

#### Interface Standards and Approaches

| Standard / Approach | Scope | Notes |
| --- | --- | --- |
| **VDA 5050** | Communication interface between AGV/AMR fleets and master control (MQTT, JSON): orders, instant actions, state, visualization, connection | Widely referenced for multi-vendor interoperability; manipulation typically expressed as **custom node/edge actions** whose semantics must be agreed [Unverified: specific version features vary] |
| **MassRobotics Interoperability Standard** | Status/telemetry sharing between robots from different vendors in a facility | Focuses on interoperability of state and location data [Unverified: adoption levels] |
| **Open-RMF** | Open-source framework for interoperable robot fleets (traffic scheduler, task dispatcher, fleet adapters, infrastructure adapters) built on ROS 2 | Fleet adapters connect vendor robots to a common schedule [Unverified: feature set depends on release] |
| **OPC UA (IEC 62541) and companion specs** | Industrial data exchange, including robotics and AutoID companion specifications | Common for machine and PLC integration |
| **ROS 2 / DDS** | Robot-level middleware, often within a site network | Requires careful discovery and QoS design at scale |
| **REST / gRPC / WebSocket APIs** | Vendor-specific control and monitoring APIs | Flexible; less standardized |
| **MQTT (with Sparkplug B)** | Lightweight telemetry and command transport | Good for IT/OT integration |
| **MES/ERP integration (B2MML, OPC UA, REST)** | Enterprise workflow | Job and confirmation exchange |

#### VDA 5050-Style Message Flow

```mermaid
sequenceDiagram
    participant MC as Master Control (FMS)
    participant BR as MQTT Broker
    participant RB as Robot

    RB->>BR: connection (ONLINE)
    RB->>BR: state (position, battery, errors, actionStates)
    MC->>BR: order (nodes, edges, actions)
    BR->>RB: order
    RB->>BR: state (order accepted, driving)
    RB->>BR: state (node reached, action running)
    MC->>BR: instantAction (pause / cancel / custom)
    BR->>RB: instantAction
    RB->>BR: state (actionStates updated)
    RB->>BR: state (order finished)
    MC->>BR: order (next) with orderUpdateId
```

**Example** — A VDA 5050-style order with a manipulation action at a node (illustrative; verify field names and semantics against the specification version in use):

```json
{
  "headerId": 118,
  "timestamp": "2025-02-10T09:15:30.250Z",
  "version": "2.0.0",
  "manufacturer": "ExampleRobotics",
  "serialNumber": "MC-0012",
  "orderId": "order_20250210_0731",
  "orderUpdateId": 0,
  "nodes": [
    {"nodeId": "hall_a_12", "sequenceId": 0, "released": true,
     "nodePosition": {"x": 14.2, "y": 6.1, "theta": 0.0, "mapId": "plant_A_v14"},
     "actions": []},
    {"nodeId": "cnc3_dock", "sequenceId": 2, "released": true,
     "nodePosition": {"x": 25.0, "y": 8.2, "theta": 1.5708, "mapId": "plant_A_v14",
                      "allowedDeviationXY": 0.02, "allowedDeviationTheta": 0.02},
     "actions": [
       {"actionType": "finePosition", "actionId": "act_001", "blockingType": "HARD",
        "actionParameters": [{"key": "markerId", "value": "17"}]},
       {"actionType": "tendMachine", "actionId": "act_002", "blockingType": "HARD",
        "actionParameters": [
          {"key": "program", "value": "load_unload_A"},
          {"key": "trayId", "value": "T12"}
        ]}
     ]}
  ],
  "edges": [
    {"edgeId": "e_hall_cnc3", "sequenceId": 1, "released": true,
     "startNodeId": "hall_a_12", "endNodeId": "cnc3_dock", "maxSpeed": 0.8, "actions": []}
  ]
}
```

#### Message Reliability and Consistency

- **Sequence and update IDs** let robots ignore stale or duplicate orders.
- **Idempotent commands**: repeating a command must not repeat a physical action.
- **State reconciliation**: on reconnect, the FMS compares the robot's reported state with its own record and resolves differences (e.g., action completed while offline).
- **QoS selection** (MQTT QoS 1 for orders/state that must arrive; QoS 0 for high-rate telemetry) and **Last Will and Testament** messages to signal disconnection.
- **Heartbeats and timeouts** for both directions.

**Example** — A minimal MQTT client for a mobile cobot agent that receives orders and publishes state with a Last Will message (using the `paho-mqtt` library; topic layout is illustrative):

```python
import json
import time
import paho.mqtt.client as mqtt

ROBOT_ID = "MC-0012"
BASE = f"fleet/v2/ExampleRobotics/{ROBOT_ID}"
last_order_update = {}


def on_connect(client, userdata, flags, rc, properties=None):
    client.publish(f"{BASE}/connection", json.dumps({"connectionState": "ONLINE"}), qos=1, retain=True)
    client.subscribe(f"{BASE}/order", qos=1)
    client.subscribe(f"{BASE}/instantActions", qos=1)


def on_message(client, userdata, msg):
    data = json.loads(msg.payload)
    if msg.topic.endswith("/order"):
        oid, upd = data["orderId"], data["orderUpdateId"]
        if last_order_update.get(oid, -1) >= upd:
            return                                   # stale or duplicate
        last_order_update[oid] = upd
        # hand over to the robot's mission executor (not shown)
    elif msg.topic.endswith("/instantActions"):
        pass                                         # pause/cancel handling (not shown)


client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2)
client.will_set(f"{BASE}/connection", json.dumps({"connectionState": "CONNECTIONBROKEN"}), qos=1, retain=True)
client.on_connect, client.on_message = on_connect, on_message
client.connect("fleet-broker.local", 1883, keepalive=15)
client.loop_start()

while True:
    state = {"timestamp": time.time(), "batteryState": {"batteryCharge": 78.0},
             "operatingMode": "AUTOMATIC", "errors": []}
    client.publish(f"{BASE}/state", json.dumps(state), qos=0)
    time.sleep(1.0)
```

---

### Infrastructure and Enterprise Integration

| Integration | Mechanism | Considerations |
| --- | --- | --- |
| **Automatic doors, gates** | PLC I/O, OPC UA, vendor APIs, wireless door controllers | Interlock with safety; timeouts and retry; avoid trapping robots |
| **Elevators** | Elevator controller API, dedicated interface | Robot occupancy vs. human priority; multi-floor map handoff |
| **Conveyors and load/unload stations** | PLC handshakes | Explicit ready/busy/done signals; part presence sensors |
| **Machine tools (CNC, injection molding)** | PLC/OPC UA/MTConnect; door and cycle handshake | Safeguarded space interlocks are safety-rated and separate from FMS logic |
| **Charging stations** | Charger API or dumb chargers with state via robot | Occupancy, availability, fault status |
| **MES/ERP/WMS** | REST, OPC UA, message queues | Job release, confirmation, traceability, exception handling |
| **Quality/inspection systems** | Data exchange via MES or direct | Pass/fail results linked to lot/serial |
| **Building systems (fire alarm, access control)** | Dry contacts, BMS integration | Robots should stop or park on fire alarm; egress paths respected |
| **Andon and paging systems** | Digital outputs, notification services | Actionable alerts to the right responder |

**Machine handshake pattern** (typical, implemented via PLC signals or OPC UA nodes):

```mermaid
sequenceDiagram
    participant FMS as Fleet Manager
    participant R as Mobile Cobot
    participant PLC as Machine PLC

    FMS->>R: Mission: tend CNC3
    R->>PLC: Request access (robot_present, dock verified)
    PLC-->>R: Cycle finished, door unlocked
    R->>PLC: Request door open
    PLC-->>R: Door open confirmed (safety-rated interlock state)
    R->>R: Unload/load part (arm active, base locked)
    R->>PLC: Parts loaded, robot clear
    PLC-->>R: Door closed, cycle start permitted
    R-->>FMS: Mission complete
```

The **safeguarded-space interlock** between the machine door, the machine's safety circuit, and the robot's arm is a safety function implemented in safety-rated hardware. The FMS and ordinary PLC logic may request actions but must not be the sole mechanism ensuring the door and robot are in a safe combination.

---

### Maps, Zones, and Configuration Management

Consistent maps and parameters across the fleet are critical.

| Element | Description | Management Practice |
| --- | --- | --- |
| **Maps** | Occupancy grids, feature maps, or reflector layouts | Versioned, distributed atomically, validated before activation |
| **Roadmap / graph** | Nodes, edges, lane directions, station positions | Editable in a controlled tool; change review |
| **Zones** | Speed-limited, one-way, no-entry, pedestrian, charging, parking, manipulation-allowed | Semantic layers with clear ownership |
| **Station definitions** | Dock poses, fiducial IDs, approach paths, tool requirements | Tied to physical installation records |
| **Robot parameters** | Speed limits, acceleration limits, footprint, payload profiles | Configuration baselines per robot type |
| **Safety configuration references** | Approved safety parameter set (checksum/hash) per robot and zone mode | Verified before mission acceptance; changes require re-verification |
| **Calibration data** | Arm mounting transform, camera calibration, tool center point | Stored per robot with revision history |

#### Configuration Governance

- **Versioning and rollback**: Every map/parameter set has a version ID; robots report the version in use.
- **Staged rollout**: Deploy to a test robot or simulation first, then a subset, then the fleet.
- **Atomic activation**: Robots should switch to a new map only when stationary and safe, and the FMS should verify all robots use a consistent version in shared areas.
- **Audit trail**: Record who changed what and when; link to change requests and risk assessments.

Map version consistency can be checked as an invariant: for shared zones $z$, all robots $i$ operating in $z$ must report the same version $v_z$:

$$\forall\, i,j \in \text{Active}(z): \quad v_i(z) = v_j(z)$$

**Example** — A fleet configuration consistency check:

```python
def check_map_consistency(robot_reports, required_version):
    """robot_reports: dict robot_id -> {'map_version': str, 'active': bool}"""
    mismatched = [rid for rid, r in robot_reports.items()
                  if r['active'] and r['map_version'] != required_version]
    return {'consistent': not mismatched, 'mismatched_robots': mismatched}
```

---

### Energy, Charging, and Battery Management

Energy management determines fleet availability and total cost.

#### Charging Strategies

| Strategy | Description | Pros | Cons |
| --- | --- | --- | --- |
| **Opportunity charging** | Short top-ups at stations during idle or handling waits | High availability, smaller batteries | Needs many chargers and accurate docking |
| **Scheduled charging** | Fixed periods (e.g., breaks, shift change) | Predictable | May not match workload |
| **Threshold-based charging** | Go charge when SoC falls below a threshold | Simple | Can cause bunching at chargers |
| **Predictive/adaptive charging** | Use forecasted workload and battery models | Higher utilization | Needs data and tuning |
| **Battery swapping** | Replace batteries rather than charge in place | Minimal downtime | Mechanical complexity, inventory management |
| **Wireless/inductive charging** | Contactless charging pads | Reduced wear, easier docking | Cost, efficiency, alignment |

#### Modeling Energy and Runtime

For a robot with usable battery energy $E_b$, average power draw $P_{\text{avg}}$ (weighted by navigation, manipulation, and idle duty), the runtime is:

$$t_{\text{run}} = \frac{E_b}{P_{\text{avg}}}, \qquad P_{\text{avg}} = P_{\text{idle}} + d_{\text{nav}}P_{\text{nav}} + d_{\text{arm}}P_{\text{arm}}$$

State of charge (SoC) estimation should account for temperature, aging, and load. Charging queues can be analyzed with queueing theory: with arrival rate $\lambda$ of robots needing charge and mean charging time $\bar{t}_c$ at $c$ chargers, utilization is $\rho = \lambda \bar{t}_c / c$, and wait times grow rapidly as $\rho \to 1$. Keeping $\rho$ well below 1 avoids bottlenecks.

**Charging dispatch rules**

- Trigger charging at a **soft threshold** (e.g., 35%) if a charger is free and no urgent mission is pending, and at a **hard threshold** (e.g., 20%) regardless of workload.
- **Stagger** charging to avoid all robots leaving at the same time.
- **Reserve capacity** for critical missions by preventing low-SoC robots from accepting long tasks.
- **Limit** the maximum charge level (e.g., 80-90%) in opportunity-charging regimes if battery life is prioritized. [Inference] Optimal SoC windows depend on battery chemistry and manufacturer guidance.
- Track **battery health** (capacity fade, internal resistance) and plan replacements.

**Example** — Charging decision logic with soft/hard thresholds and charger availability:

```python
def charging_decision(robot, chargers_free, pending_urgent_missions,
                      soft=35.0, hard=20.0, resume_at=80.0):
    if robot.state == "charging":
        return "continue" if robot.battery_pct < resume_at else "release"
    if robot.battery_pct <= hard:
        return "go_charge_now"
    if robot.battery_pct <= soft and chargers_free > 0 and pending_urgent_missions == 0:
        return "go_charge_now"
    return "keep_working"
```

**Safety and facility considerations**: lithium battery charging areas require appropriate fire protection, ventilation, and temperature monitoring per local codes and battery manufacturer guidance. [Unverified] Specific requirements depend on jurisdiction and battery chemistry.

---

### Monitoring, Diagnostics, and Analytics

#### Telemetry

| Category | Examples | Rate |
| --- | --- | --- |
| **Position and motion** | Pose, velocity, path progress, localization confidence | 1-10 Hz |
| **Robot state** | Mode, mission/task state, arm state (stowed/active), gripper state | Event + 1 Hz |
| **Energy** | SoC, voltage, current, temperature | 0.1-1 Hz |
| **Health** | Motor temperatures, joint torque anomalies, sensor status, error codes | Event + periodic |
| **Safety events** | Protective stops, safety-scanner triggers, e-stop presses | Event |
| **Manipulation KPIs** | Grasp success/failure, cycle time per pick, retry counts, vision confidence | Event |
| **Network** | RSSI, roaming events, latency, packet loss | 0.1-1 Hz |
| **Software** | Versions, uptime, log summaries | Periodic |

#### Key Performance Indicators

| KPI | Definition | Use |
| --- | --- | --- |
| **Mission completion rate** | Completed / dispatched missions | Overall reliability |
| **Throughput** | Missions or units per hour | Capacity |
| **Mission lead time** | Time from order creation to completion | Responsiveness |
| **Robot utilization** | $U_i = T_{\text{productive},i}/T_{\text{total},i}$ | Fleet sizing |
| **Availability** | Uptime / scheduled time | Reliability |
| **Dock success rate / first-time-right dock** | Successful fine positioning without retry | Station quality |
| **Manipulation success rate** | Successful picks/places / attempts | Skill robustness |
| **Interventions per shift** | Human assists required | Autonomy quality |
| **Mean time between failures (MTBF), mean time to repair (MTTR)** | Reliability and maintainability | Maintenance planning |
| **Congestion metrics** | Waiting time at intersections, queue lengths | Traffic design |
| **Charging wait time** | Time spent waiting for a charger | Energy infrastructure sizing |
| **Protective-stop rate** | Safety stops per operating hour | Layout/behavior tuning |
| **Energy per mission** | Wh per mission | Cost and battery planning |
| **Overall Equipment Effectiveness (OEE)** for served machines | Availability × Performance × Quality | Business impact |

Availability and MTBF/MTTR relate as:

$$A = \frac{\text{MTBF}}{\text{MTBF} + \text{MTTR}}$$

A fleet of $n$ robots each with availability $A$ and a requirement that at least $k$ be operational has a probability of meeting the requirement given (under an independence assumption) by the binomial sum:

$$P(\text{at least } k \text{ up}) = \sum_{m=k}^{n}\binom{n}{m}A^{m}(1-A)^{n-m}$$

This informs spare-robot provisioning. [Inference] Independence is an approximation; correlated failures (shared software bugs, Wi-Fi outages) reduce the real-world probability.

**Example** — Computing spare requirements from availability:

```python
from math import comb


def prob_at_least_k(n, k, availability):
    return sum(comb(n, m) * availability**m * (1 - availability)**(n - m) for m in range(k, n + 1))


def robots_needed(k_required, availability, target_prob=0.99, n_max=200):
    for n in range(k_required, n_max):
        if prob_at_least_k(n, k_required, availability) >= target_prob:
            return n
    return None


print(robots_needed(k_required=8, availability=0.93))
```

#### Alerting and Exception Management

- **Severity levels** (info, warning, critical) with clear escalation paths.
- **Actionable messages**: state what happened, where, and the recommended action.
- **Deduplication and suppression** to prevent alert storms.
- **Role-based routing**: operators, maintenance, IT, and safety personnel get relevant alerts.
- **Runbooks** linked from alerts for common faults (stuck arm, lost localization, failed grasp).
- **Remote assist**: allow a human supervisor to view camera feeds, confirm ambiguous situations, or teleoperate within strict limits, with authentication and logging.

**Example** — Health scoring and anomaly flagging from telemetry (simple rule-based approach):

```python
def health_flags(t):
    """t: dict of latest telemetry. Returns list of (severity, message)."""
    flags = []
    if t['battery_temp_c'] > 50:
        flags.append(('critical', 'Battery over-temperature'))
    elif t['battery_temp_c'] > 42:
        flags.append(('warning', 'Battery temperature elevated'))
    if t['localization_confidence'] < 0.6:
        flags.append(('warning', 'Low localization confidence'))
    if t['grasp_fail_rate_1h'] > 0.15:
        flags.append(('warning', 'Elevated grasp failure rate; check gripper and vision calibration'))
    if t['wifi_rssi_dbm'] < -75:
        flags.append(('warning', 'Weak Wi-Fi signal'))
    if t['heartbeat_age_s'] > 5:
        flags.append(('critical', 'Heartbeat lost'))
    return flags
```

#### Logging, Replay, and Traceability

- **Structured logs** with timestamps, robot ID, mission ID, and software version.
- **Event sourcing**: store mission and state transitions so that any incident can be reconstructed.
- **Recording** of sensor data around events (ring buffers triggered by faults, protective stops, near-misses) subject to privacy policies.
- **Data retention** aligned with quality, safety, and legal requirements.
- **Traceability**: link robot actions to lot/serial numbers where the process demands it (e.g., regulated industries).

---

### Network and Communication Infrastructure

A fleet is only as reliable as its network.

| Topic | Considerations |
| --- | --- |
| **Wireless technology** | Wi-Fi 5/6/6E, private LTE/5G, mesh; choice depends on coverage, latency, roaming, and interference |
| **Coverage and capacity planning** | Site survey, heat maps, access-point density, dead zones (metal racks, machines), elevator shafts |
| **Roaming** | Fast roaming (802.11r/k/v) and consistent authentication to avoid drops during handover |
| **Latency and jitter** | Fleet-level control tolerates 100+ ms; teleoperation and real-time supervision need lower and predictable latency |
| **Segmentation** | Separate VLANs/SSIDs for robots, safety, IT; firewall rules; no direct exposure of safety networks |
| **QoS / traffic prioritization** | Prioritize control and safety-related status over bulk transfers (logs, video, updates) |
| **DDS/ROS 2 scaling** | Multicast discovery can overwhelm Wi-Fi; use discovery server, unicast peers, or bridge to MQTT/other transports |
| **Time synchronization** | NTP or PTP so timestamps and reservations are coherent |
| **Redundancy** | Redundant brokers, servers, and network paths where downtime is costly |
| **Offline behavior** | Robots must define what they do on loss of link (continue committed segment, stop, park) |

**Communication loss policy example**

| Robot State | Link Lost Behavior |
| --- | --- |
| Transit, path reserved | Continue to the end of the currently reserved segment, then stop at a safe node; retry connection |
| Docking / fine positioning | Complete or abort docking to a safe pose; do not begin manipulation without confirmed state |
| Manipulation in progress | Finish the current safe atomic action or hold safely; stow arm when possible; do not start a new mission |
| Charging | Continue charging; report on reconnection |
| Fault | Remain stopped; local indicators alert nearby personnel |

The FMS should treat a missing heartbeat as an **unknown state** and avoid assigning that robot new work or resources until reconciled. Reservations use **leases** so that a lost robot's locks expire and traffic can reroute.

---

### Safety and Compliance in Fleet Operations

#### Separation of Concerns

```mermaid
flowchart TB
    L5["Enterprise / Fleet Management (dispatch, traffic, analytics) - NOT safety-rated"]
    L4["Robot Mission Executor and Navigation - NOT safety-rated"]
    L3["Arm Motion Planning and Skills - NOT safety-rated"]
    L2["Robot Safety Functions (scanners, speed limits, arm safety config, safe stop) - safety-rated"]
    L1["Hardwired Safety (E-stop, STO, brakes, safety PLC) - safety-rated"]
    L5 --> L4 --> L3 --> L2 --> L1
    L1 -. "overrides all layers" .-> L5
```

**Principles**

- **Independence**: Fleet software cannot disable, weaken, or bypass robot safety functions. Speed or zone commands from the FMS should only ever *tighten* limits within the robot's safety-rated envelope, or be validated by a safety-rated function.
- **Fail-safe on loss**: Loss of the FMS, network, or broker should never create a hazard; robots must fall back to a defined safe state.
- **Mode-aware commands**: The FMS must not command base motion when the arm is active, or arm motion during transit, and should respect robot-reported mode and arm-stowed status.
- **Safety configuration verification**: Before accepting missions in a zone, robots should report a safety configuration identifier (e.g., checksum) that the FMS compares to the approved baseline.
- **E-stop scope clarity**: Define whether an e-stop affects one robot, a zone, or the whole fleet; provide accessible and clearly marked controls.
- **Safe-state recovery**: After a protective stop, restart should follow defined procedures, including verification that people are clear and, where required, manual reset.
- **Emergent-hazard assessment**: Consider fleet-level hazards (congestion trapping a person, robots blocking exits, cascading stops) in the site risk assessment.

#### Relevant Standards Context

| Standard | Relevance |
| --- | --- |
| ISO 10218-1/-2 | Industrial robots and robot systems |
| ISO/TS 15066 | Collaborative robot operation |
| ISO 3691-4 | Driverless industrial trucks and their systems |
| ANSI/RIA R15.08 | Industrial mobile robots (North America) |
| ISO 13849-1 / IEC 62061 | Functional safety of control systems |
| ISO 12100 | Risk assessment and risk reduction |
| ISO 13855 | Positioning of safeguards relative to approach speeds |
| VDA 5050 | Communication interface (interoperability, not safety) |
| IEC 62443 | Industrial automation cybersecurity |
| ISO 27001 (organizational) | Information security management |

Standards evolve, and requirements for mobile manipulators specifically are under active development. [Unverified] Verify current editions and applicability with a safety specialist.

---

### Cybersecurity

The fleet manager connects OT robots to IT networks and possibly the cloud, which enlarges the attack surface.

| Threat | Mitigation |
| --- | --- |
| **Unauthorized commands (spoofed orders)** | Mutual authentication (TLS with client certificates), signed messages where feasible, topic-level ACLs on the broker |
| **Eavesdropping** | Encrypted transport (TLS/mTLS), VPN for remote access |
| **Rogue robot or device** | Device identity/certificates, network access control (802.1X), allow-lists |
| **Malicious software updates** | Signed artifacts, secure boot, verified update pipeline, staged rollout |
| **Credential compromise** | Role-based access control, MFA for administrators, short-lived tokens, secret management |
| **Lateral movement into safety/production networks** | Segmentation, firewalls, DMZ, one-way gateways for monitoring-only paths |
| **Denial of service (Wi-Fi jamming, broker flooding)** | Rate limiting, redundancy, monitoring, offline-safe behavior |
| **Data leakage (camera feeds, maps, worker data)** | Data minimization, access controls, retention limits, anonymization |
| **Insider misuse** | Audit logs, least privilege, change approval workflows |
| **Supply-chain risk** | Software bill of materials (SBOM), vendor assessments, patch management |

**Example** — A broker ACL concept (Mosquitto-style pattern-based ACL) restricting each robot to its own topics while the FMS has broader rights:

```text
# ACL file (illustrative)
# FMS user: can publish orders and read all state
user fms
topic write fleet/v2/+/+/order
topic write fleet/v2/+/+/instantActions
topic read  fleet/v2/+/+/state
topic read  fleet/v2/+/+/connection

# Robots: use client certificate CN as username; limited to their own namespace
pattern read  fleet/v2/%u/order
pattern read  fleet/v2/%u/instantActions
pattern write fleet/v2/%u/state
pattern write fleet/v2/%u/connection
```

Operational security also includes **patch management**, **incident response plans**, **backup/restore** for configuration and mission history, and **periodic penetration testing** of the fleet environment. [Inference] Cybersecurity architecture should follow IEC 62443 zones-and-conduits concepts adapted to the site.

---

### Software Lifecycle: Updates, Versioning, and Deployment

| Practice | Description |
| --- | --- |
| **Semantic versioning** of robot software, skills, and fleet manager | Clear compatibility rules |
| **Compatibility matrix** | Which robot versions work with which FMS/API versions |
| **Staged rollout (canary)** | Update one robot, observe, then expand |
| **Maintenance windows** | Update when robots are idle or at charge stations |
| **Rollback** | Fast, tested restoration of prior versions |
| **Configuration as code** | Store maps, parameters, and mission templates in version control with review |
| **Simulation regression tests** | Run standard scenarios (traffic, docking, manipulation) in simulation before release |
| **Hardware-in-the-loop test rigs** | Validate integration with real controllers and I/O |
| **Change management** | Link updates to risk assessment; re-validate safety-related changes |
| **Digital twin** | Test fleet-level changes virtually before production deployment |

**Example** — A rollout controller that promotes an update in stages based on health checks:

```python
import time


def staged_rollout(fleet, version, stages=(0.05, 0.25, 1.0), soak_s=1800,
                   health_check=lambda robot: True, apply=lambda robot, v: None,
                   rollback=lambda robot: None):
    """fleet: list of robot handles. Updates progressively larger fractions, halting on failure."""
    done = []
    for frac in stages:
        target = fleet[: max(1, int(len(fleet) * frac))]
        batch = [r for r in target if r not in done]
        for r in batch:
            apply(r, version)
            done.append(r)
        time.sleep(soak_s)                           # observe under real workload
        failed = [r for r in done if not health_check(r)]
        if failed:
            for r in done:
                rollback(r)
            return {'status': 'rolled_back', 'failed': [getattr(r, 'robot_id', str(r)) for r in failed]}
    return {'status': 'complete', 'updated': len(done)}
```

---

### Fleet Sizing and Capacity Planning

#### Analytical Estimation

For mission arrival rate $\lambda$ (missions/hour), mean total service time $\bar{s}$ per mission (hours, including travel, manipulation, docking, waiting), target utilization $\rho_{\text{target}}$ (e.g., 0.70-0.85), and charging overhead fraction $\phi$:

$$n_{\min} \approx \left\lceil \frac{\lambda\,\bar{s}}{\rho_{\text{target}}\,(1-\phi)} \right\rceil$$

Add spare robots for maintenance and failures using the availability-based approach above. Queueing models (M/M/c or M/G/c) estimate waiting times, but congestion, station exclusivity, and charger contention often require simulation for reliable estimates.

**Example** — Fleet sizing estimate including spares:

```python
import math


def fleet_size(arrivals_per_h, mean_service_min, rho_target=0.75, charge_overhead=0.12,
               availability=0.94, spare_confidence=0.99):
    s_h = mean_service_min / 60.0
    n_min = math.ceil(arrivals_per_h * s_h / (rho_target * (1 - charge_overhead)))

    # Add spares so that at least n_min robots are available with the requested confidence
    from math import comb
    n = n_min
    while True:
        p = sum(comb(n, m) * availability**m * (1 - availability)**(n - m) for m in range(n_min, n + 1))
        if p >= spare_confidence or n > n_min + 50:
            break
        n += 1
    return {'operational_robots': n_min, 'total_with_spares': n}


print(fleet_size(arrivals_per_h=60, mean_service_min=9.0))
```

#### Simulation-Based Planning

| Aspect | Simulation Method |
| --- | --- |
| **Throughput and lead time** | Discrete-event simulation (SimPy, AnyLogic, FlexSim, Simio) |
| **Congestion and deadlocks** | Multi-robot traffic simulation with roadmaps |
| **Charging infrastructure** | Include charger capacity, queueing, SoC dynamics |
| **Human interaction effects** | Model pedestrian traffic and speed-limit zones |
| **Failure and recovery** | Inject robot failures, network outages, blocked routes |
| **Layout changes** | Digital twin of the facility to compare alternatives |

**Example** — A compact SimPy model of stations, missions, and robots with a shared charging resource (simplified; ignores traffic congestion):

```python
import random
import simpy


def robot_proc(env, name, mission_q, chargers, stats, soc_start=100.0):
    soc = soc_start
    while True:
        if soc < 30.0:
            with chargers.request() as req:
                t0 = env.now
                yield req
                stats['charge_wait'].append(env.now - t0)
                yield env.timeout((90.0 - soc) / 90.0 * 40.0)      # ~40 min for 0->90%
                soc = 90.0
        mission = yield mission_q.get()
        stats['lead'].append(env.now - mission['t'])
        service = random.lognormvariate(mean=1.9, sigma=0.35)        # minutes
        yield env.timeout(service)
        soc -= service * 0.6                                         # % per minute of operation
        stats['done'] += 1


def mission_source(env, mission_q, rate_per_min):
    while True:
        yield env.timeout(random.expovariate(rate_per_min))
        yield mission_q.put({'t': env.now})


def run(n_robots=10, n_chargers=2, rate_per_min=1.0, minutes=480, seed=3):
    random.seed(seed)
    env = simpy.Environment()
    mq = simpy.Store(env)
    chargers = simpy.Resource(env, capacity=n_chargers)
    stats = {'lead': [], 'charge_wait': [], 'done': 0}
    for i in range(n_robots):
        env.process(robot_proc(env, f'R{i}', mq, chargers, stats, soc_start=random.uniform(50, 100)))
    env.process(mission_source(env, mq, rate_per_min))
    env.run(until=minutes)
    avg = lambda xs: round(sum(xs) / len(xs), 2) if xs else 0.0
    return {'missions_done': stats['done'], 'avg_lead_min': avg(stats['lead']),
            'avg_charge_wait_min': avg(stats['charge_wait'])}


print(run())
```

---

### Human Interfaces and Operations

#### Interfaces by Role

| Role | Interface | Key Functions |
| --- | --- | --- |
| **Line operator / worker** | Station tablet, pushbutton, HMI, andon, voice, AR | Call robot, confirm handovers, acknowledge status, request assistance |
| **Supervisor** | Dashboard | Fleet overview, priorities, blocked missions, KPIs |
| **Maintenance technician** | Diagnostic console | Health, logs, remote diagnostics, service scheduling |
| **Integrator/engineer** | Configuration tools | Map/zone editing, mission templates, parameter management |
| **IT/security** | Admin console | Access management, certificates, network status |
| **Safety officer** | Safety dashboard | Safety events, configuration baselines, audit reports |

#### Design Guidelines

- **Show what matters**: aggregate status, exceptions, and trends rather than raw telemetry.
- **Clear robot intent indicators**: LEDs, sounds, and (optionally) floor projection for direction and stopping intent, plus consistent meaning across the fleet.
- **Explainable status**: display why a robot is waiting (blocked path, waiting for door, low battery, awaiting operator).
- **Simple exception workflows**: guided recovery steps for common faults, with escalation.
- **Access control**: role-based permissions and confirmation for impactful actions (cancel all missions, change zones, release e-stops).
- **Worker interaction rules**: define expected behaviors (do not step in front of docking robots, how to request the robot, how to safely recover a stuck robot).
- **Training and change communication**: workers need to understand fleet behavior changes (new routes, speed limits, new stations).

#### Operational Processes

| Process | Description |
| --- | --- |
| **Start-of-shift checks** | Battery status, sensor cleanliness, calibration verification, map version check |
| **Handover between shifts** | Status of blocked or failed robots, open issues, planned maintenance |
| **Exception handling** | Defined roles and time targets for resolving stuck robots, failed grasps, and comms issues |
| **Preventive maintenance** | Wheels, brakes, sensors, arm joints, gripper wear, battery health; scheduled via the FMS |
| **Incident management** | Reporting, root-cause analysis, corrective actions, feedback into rules and layouts |
| **Change management** | Approvals for layout, speed, zone, and software changes, with re-verification |
| **Continuous improvement** | Regular KPI review, bottleneck analysis, simulation of proposed changes |

---

### ROS 2 and Open-Source Building Blocks

For teams building or extending fleet management with open-source components:

| Component | Role | Notes |
| --- | --- | --- |
| **Open-RMF** | Traffic schedule, task dispatch, fleet adapters, door/lift/dispenser adapters | Provides a common framework for heterogeneous fleets [Unverified: feature completeness by release] |
| **Nav2** | Per-robot navigation stack | Behavior-tree navigator, costmaps, planners/controllers |
| **MoveIt 2** | Arm planning for mobile manipulators | Integrate with base pose and station frames |
| **BehaviorTree.CPP** | Task orchestration on each robot | Skill composition, retries, fallbacks |
| **Zenoh / DDS Discovery Server / rosbridge** | Scalable data transport | Reduces discovery overhead across Wi-Fi |
| **Foxglove / rviz2 / Grafana** | Visualization and dashboards | Fleet and per-robot views |
| **Prometheus + Grafana, OpenTelemetry** | Metrics and observability | KPI dashboards and alerting |
| **PostgreSQL / TimescaleDB / InfluxDB** | Storage for missions and telemetry | Relational plus time-series |
| **Mosquitto / EMQX / HiveMQ (MQTT brokers)** | Message transport | Clustering for high availability |
| **Kubernetes / K3s / Docker** | Deployment of fleet services | Edge-friendly orchestration |
| **Keycloak / OAuth2 / OIDC** | Identity and access management | Role-based access for dashboards and APIs |

**Example** — A ROS 2 fleet-status aggregator that collects robot states and publishes a fleet summary (conceptual; message types are placeholders for project-defined interfaces):

```python
import time
import rclpy
from rclpy.node import Node
from std_msgs.msg import String
import json


class FleetAggregator(Node):
    def __init__(self):
        super().__init__('fleet_aggregator')
        self.robots = {}
        self.create_subscription(String, '/fleet/robot_state', self.on_state, 10)
        self.summary_pub = self.create_publisher(String, '/fleet/summary', 10)
        self.create_timer(1.0, self.publish_summary)

    def on_state(self, msg):
        s = json.loads(msg.data)
        s['last_seen'] = time.monotonic()
        self.robots[s['robot_id']] = s

    def publish_summary(self):
        now = time.monotonic()
        online = {k: v for k, v in self.robots.items() if now - v['last_seen'] < 5.0}
        summary = {
            'robots_total': len(self.robots),
            'robots_online': len(online),
            'in_manipulation': sum(1 for v in online.values() if v.get('mode') == 'manipulation'),
            'charging': sum(1 for v in online.values() if v.get('mode') == 'charging'),
            'faults': [k for k, v in online.items() if v.get('mode') == 'fault'],
            'stale': [k for k in self.robots if k not in online],
            'avg_battery_pct': round(sum(v['battery_pct'] for v in online.values()) / max(1, len(online)), 1),
        }
        self.summary_pub.publish(String(data=json.dumps(summary)))
```

---

### Commercial Landscape and Selection Criteria

Fleet management is offered by AMR/cobot vendors (bundled or separate), by independent software providers, and by open-source frameworks. [Unverified] Specific products, ownership, and feature sets change frequently; evaluate current offerings directly.

| Criterion | Questions |
| --- | --- |
| **Robot coverage** | Which brands and models are supported? Multi-vendor via VDA 5050/adapters? |
| **Manipulation support** | Can missions include arm skills, tool states, and machine handshakes? |
| **Scalability** | Tested fleet sizes, latency under load, broker/server redundancy |
| **Traffic management quality** | Deadlock handling, human-aware rules, elevator/door integration |
| **Integration capabilities** | ERP/MES/WMS connectors, OPC UA, REST APIs, PLC interfaces |
| **Configuration tools** | Map/zone editors, simulation, change control |
| **Resilience** | Offline behavior, failover, state reconciliation |
| **Safety-related support** | Safety configuration verification, zone speed enforcement (within safety envelope), audit reporting |
| **Analytics and KPIs** | Built-in dashboards, export, custom metrics |
| **Security** | Authentication, encryption, RBAC, patch cadence, certifications |
| **Deployment model** | On-premises, cloud, hybrid; data residency requirements |
| **Lifecycle support** | Update process, backward compatibility, support SLAs |
| **Total cost of ownership** | Licensing (per robot/site), integration effort, training, maintenance |
| **Vendor lock-in and openness** | Standards support, data export, API access |
| **Usability** | Learning curve for operators and engineers |

---

### Implementation Roadmap

```mermaid
flowchart TD
    A["1. Define Use Cases, KPIs, and Constraints"] --> B["2. Site Assessment: layout, network, infrastructure, human flows"]
    B --> C["3. Risk Assessment and Safety Concept (site + fleet level)"]
    C --> D["4. Select Robots, FMS, and Interfaces (standards-based where possible)"]
    D --> E["5. Design Maps, Zones, Stations, Charging, and Traffic Rules"]
    E --> F["6. Build Integrations: MES/ERP, PLCs, doors, elevators"]
    F --> G["7. Simulate: throughput, congestion, charging, failures"]
    G --> H["8. Pilot: small fleet, limited area, controlled human presence"]
    H --> I{"KPIs and Safety Acceptance Met?"}
    I -- "No" --> E
    I -- "Yes" --> J["9. Train Operators, Maintenance, and Supervisors"]
    J --> K["10. Staged Scale-Up"]
    K --> L["11. Operate with Monitoring, Change Control, and Continuous Improvement"]
```

**Detailed Steps**

1. **Define use cases and KPIs**: Missions, volumes, service levels, human interaction model, and success criteria.
2. **Assess the site**: Floor conditions, aisle widths, elevators/doors, RF environment, machine interfaces, charging locations, and worker traffic patterns.
3. **Risk assessment**: Include fleet-level hazards (congestion, blocked exits, shared aisles, charging area) in addition to per-robot risks.
4. **Select technology**: Prefer standards-based interfaces (VDA 5050, OPC UA, REST) to reduce lock-in; verify manipulation support and safety integration.
5. **Design the operational layout**: Roadmaps, zones, station docks with fiducials, parking, and charging placement.
6. **Integrate systems**: Connect to enterprise systems and infrastructure with explicit handshakes and timeouts; separate safety-rated interlocks.
7. **Simulate**: Use discrete-event and traffic simulation to size the fleet and explore failure modes.
8. **Pilot**: Start small, with close monitoring and structured feedback from workers.
9. **Train people**: Operators, maintenance, supervisors, and nearby workers.
10. **Scale gradually**: Increase robots and areas; monitor congestion, network load, and intervention rates.
11. **Operate and improve**: Regular KPI reviews, structured change control, and software lifecycle management.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating fleet management as only dispatch | Congestion, deadlocks, charging bottlenecks | Include traffic, energy, and infrastructure in the design |
| Ignoring manipulation constraints in allocation | Missions assigned to robots lacking tools, skills, or proper station readiness | Capability modeling and precondition checks |
| Undersized network or poor coverage | Dropouts, stalled missions, unsafe behavior on loss of link | Site survey, redundancy, defined offline behavior |
| Weak state reconciliation | Duplicate actions or lost missions after reconnects | Idempotent commands, sequence IDs, reconciliation procedures |
| Reliance on the FMS for safety | Hazard if FMS fails or is misconfigured | Keep safety functions independent and certified |
| Map/zone inconsistencies across robots | Collisions or blocked routes | Versioned, atomic map distribution and verification |
| Inadequate charging infrastructure | Queues, low availability | Simulate charging, use opportunity charging, add chargers |
| Deadlock-prone layouts (narrow two-way aisles) | Fleet stalls | One-way lanes, passing bays, reservation logic |
| No exception workflow for stuck robots | Long downtime and unsafe improvisation | Defined recovery procedures, remote assist, training |
| Poor human-facing communication | Worker distrust, unsafe interaction | Intent indicators, training, participatory design |
| Over-optimization of throughput | Fragile system with no slack | Target moderate utilization, include spare capacity |
| Uncontrolled parameter changes | Unvalidated behavior, safety issues | Change control, versioning, approvals |
| Weak cybersecurity | Unauthorized control, data exposure | Segmentation, authentication, encryption, patching, audits |
| Vendor lock-in without an exit plan | Migration cost and risk | Standards support, data export, contractual protections |
| Insufficient logging | Impossible root-cause analysis | Structured logs, event sourcing, replay capability |
| Neglecting battery health | Capacity fade reduces fleet availability unexpectedly | Track health metrics, plan replacements |
| Underestimating variability in manipulation time | Schedule slippage | Use distributions/buffers, rolling re-planning |
| Skipping simulation and pilots | Surprises at scale | Simulate and pilot before scaling |

---

### Emerging Trends

- **Standardized interoperability**: Growth in VDA 5050, MassRobotics, OPC UA robotics models, and Open-RMF adapters, with ongoing work to cover manipulation and mobile manipulators. [Unverified] Coverage and adoption vary by ecosystem.
- **Digital-twin-driven fleet operations**: Simulating changes (layout, rules, software) before rollout, and synchronizing twins with live fleet data.
- **AI-assisted dispatch and prediction**: Learned models for ETA prediction, congestion forecasting, and predictive maintenance. [Speculation] Use as advisory layers with human-readable explanations until validated.
- **Cloud-edge hybrid architectures**: Local real-time control with cloud analytics, fleet learning, and remote support, subject to data-governance and latency constraints.
- **Private 5G and improved wireless**: Better roaming and predictable latency, with attendant deployment complexity.
- **Skill marketplaces and app-style capabilities**: Installable manipulation skills across robots with fleet-level governance. [Unverified] Maturity varies.
- **Remote assistance and teleoperation-as-fallback**: Human supervisors resolving exceptions for many robots, with strict authentication and safety design.
- **Sustainability metrics**: Energy per mission, battery lifecycle tracking, and carbon reporting integrated into fleet dashboards.
- **Regulatory evolution**: New or revised standards for mobile manipulators and fleet-level safety. [Unverified] Timelines are uncertain.

---

**Conclusion**

Fleet management for mobile cobots coordinates missions, capabilities, traffic, energy, infrastructure, and human interaction across a group of robots that both move and manipulate. An effective system combines capability-aware task allocation, reservation-based traffic control, standards-based communication, disciplined map and configuration governance, energy-aware scheduling, and rich monitoring and analytics, while keeping all safety-rated functions independent of fleet software. Success depends on infrastructure and process design (network, layout, charging, handshakes), thorough simulation and staged pilots, clear operator workflows, robust cybersecurity, and continuous improvement under change control.

---

### Related Topics

- VDA 5050 Implementation and Custom Manipulation Actions
- Open-RMF Fleet Adapters, Traffic Scheduler, and Task Dispatcher
- Multi-Agent Path Finding and Reservation-Based Traffic Control
- Capability-Aware Task Allocation and Scheduling for Mobile Manipulators
- Charging Infrastructure Design and Battery Health Management
- Wi-Fi and Private 5G Network Design for Mobile Robot Fleets
- OPC UA and PLC Handshakes for Machine Tending Integration
- Fleet Analytics, KPIs, and Predictive Maintenance for Mobile Cobots
- Configuration, Map, and Software Lifecycle Management for Robot Fleets
- Cybersecurity Architecture for Robot Fleets (IEC 62443)
- Discrete-Event Simulation for Fleet Sizing and Layout Validation
- Human-Aware Traffic Rules, Zones, and Interface Design for Shared Spaces
- Fault Recovery, Remote Assistance, and Exception Handling Workflows
- Fleet-Level Risk Assessment for Mobile Manipulators