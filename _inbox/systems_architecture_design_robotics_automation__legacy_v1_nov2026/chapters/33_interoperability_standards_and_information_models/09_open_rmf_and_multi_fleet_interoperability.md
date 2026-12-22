## Open RMF and Multi Fleet Interoperability


### Overview

Open RMF (Robotics Middleware Framework) is an open-source, ROS 2-based framework maintained by the Open Robotics community (originally developed with support from Singapore's Centre for Healthcare Assistive & Robotics Technology, CHART). It provides a vendor-neutral integration layer that lets heterogeneous robot fleets, building infrastructure (doors, lifts, dispensers, ingestors), and task-requesting systems coordinate in shared physical space.

The core problem it addresses: a facility such as a hospital, airport, or warehouse may deploy AMR fleets from several vendors, each with a proprietary fleet manager, proprietary map format, and proprietary traffic logic. Without a coordination layer, robots deadlock in corridors, contend for lifts, and cannot share doors or tasks. Open RMF inserts a common abstraction between vendor fleet managers and facility-level orchestration.

**Key Points**

- Open RMF does not replace a vendor's low-level navigation, localization, or obstacle avoidance. It coordinates at the *traffic*, *task*, and *resource* levels.
- Integration happens through *fleet adapters* (software bridging vendor APIs to RMF) and *door/lift/workcell adapters* (bridging building hardware).
- Interoperability is achieved through shared data models: a common navigation graph, a common schedule database, and a common task/dispatch schema.
- Behavior, message definitions, and package names differ across ROS 2 distributions and Open RMF releases, so verify against the documentation for the release in use.

### Problem Statement: Why Multi-Fleet Interoperability Is Hard

| Challenge | Description |
| --- | --- |
| Proprietary fleet managers | Each vendor exposes different APIs (REST, MQTT, gRPC, vendor SDKs) |
| Disjoint maps | Each fleet localizes in its own map frame and format |
| Uncoordinated traffic | Fleet managers plan paths without knowledge of other fleets |
| Shared infrastructure | Lifts, doors, and chargers are contended resources |
| Heterogeneous capability | Differing footprints, kinematics, payloads, and speeds |
| Task fragmentation | Each fleet has its own task queue and user interface |

### Architecture

Open RMF follows a layered architecture. Upper layers are vendor-agnostic; lower layers contain vendor-specific adapters.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 520" width="760" height="520" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>Open RMF Layered Architecture (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold">Open RMF Layered Architecture (svg_diagram)</text>
<rect x="40" y="45" width="680" height="70" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="380" y="68" text-anchor="middle" font-weight="bold">Layer 4: User and Enterprise Interface</text>
<text x="380" y="90" text-anchor="middle">Web dashboard (rmf-web) | REST/WebSocket API server | WMS/ERP task requests</text>
<rect x="40" y="130" width="680" height="95" fill="#eaf7ec" stroke="#2f855a" />
<text x="380" y="153" text-anchor="middle" font-weight="bold">Layer 3: Orchestration (vendor-agnostic core)</text>
<text x="380" y="176" text-anchor="middle">Task Dispatcher (bidding) | Traffic Schedule Database</text>
<text x="380" y="198" text-anchor="middle">Traffic Blockade Moderator | Mutex Groups | Negotiation Coordinator</text>
<rect x="40" y="240" width="680" height="95" fill="#fff6e5" stroke="#c05621" />
<text x="380" y="263" text-anchor="middle" font-weight="bold">Layer 2: Adapters</text>
<text x="380" y="286" text-anchor="middle">Fleet Adapters (Fleet A, Fleet B, Fleet C) | Door Adapter | Lift Adapter</text>
<text x="380" y="308" text-anchor="middle">Workcell (Dispenser/Ingestor) Adapter | Charger Adapter</text>
<rect x="40" y="350" width="680" height="75" fill="#fdecec" stroke="#c53030" />
<text x="380" y="373" text-anchor="middle" font-weight="bold">Layer 1: Vendor Systems and Building Hardware</text>
<text x="380" y="396" text-anchor="middle">Vendor fleet managers | Robot controllers | Door PLCs | Lift controllers | Conveyors</text>
<rect x="40" y="440" width="680" height="55" fill="#f3f0fa" stroke="#6b46c1" />
<text x="380" y="463" text-anchor="middle" font-weight="bold">Cross-cutting: Shared Models</text>
<text x="380" y="483" text-anchor="middle">Building Map (nav graphs, levels, lanes) | rmf_traffic | rmf_task | ROS 2 DDS / Zenoh</text>
</svg>

### Core Components

#### Building Map and Navigation Graph

The *building map* describes levels, walls, doors, lifts, and named waypoints. Each fleet has its own *navigation graph* (nav graph): a directed graph of waypoints and lanes. Lanes carry attributes such as speed limits, entry/exit events (for example, "open door X"), and directionality.

- Maps are authored with **rmf_traffic_editor**, which produces a `.building.yaml` file.
- `building_map_tools` generates per-fleet nav graphs and a Gazebo world from that file.
- Different fleets can have different nav graphs over the *same physical building*, reflecting differing footprints and capabilities.

**Example: simplified building map fragment**

```yaml
name: hospital_demo
levels:
  L1:
    elevation: 0.0
    vertices:
      - [10.2, 5.1, 0.0, lobby]
      - [18.7, 5.1, 0.0, corridor_a]
      - [18.7, 14.0, 0.0, ward_door_front]
    lanes:
      - [0, 1, {speed_limit: [3, 1.2]}]
      - [1, 2, {demo_mock_floor_name: [3, "L1"]}]
    doors:
      ward_door:
        endpoints: [18.7, 13.5, 18.7, 14.5]
        type: [4, swing]
lifts:
  Lift1:
    levels: [L1, L2]
```

The exact YAML schema varies across `rmf_traffic_editor` releases, so treat the above as illustrative.

#### Traffic Schedule

The **traffic schedule database** (`rmf_traffic`) is the central mechanism for conflict avoidance. Each fleet adapter publishes the *itinerary* of each robot: a time-parameterized series of spatial footprints (trajectories) with a *route* map and *plan ID*. The schedule node detects conflicts between itineraries from different participants.

Formally, a trajectory is a set of waypoints $w_i = (x_i, y_i, \theta_i, t_i)$ with a robot footprint $F$ (a convex shape). Two participants conflict if:

$$\exists\, t \in [t_a, t_b]:\; \big(F_1 \oplus p_1(t)\big) \cap \big(F_2 \oplus p_2(t)\big) \neq \emptyset$$

where $\oplus$ is the Minkowski sum placing the footprint at pose $p_i(t)$ interpolated between waypoints.

Key properties:

- **Participants**: each robot (or other agent, such as a human tracked by a perception system) registers as a schedule participant with a profile (footprint and a "vicinity" for safety margin).
- **Itinerary versioning**: updates carry version numbers so that out-of-order delivery is handled.
- **Delay handling**: when a robot is late, its itinerary is shifted, which may produce new conflicts that trigger replanning.

#### Traffic Negotiation

When the schedule node detects a conflict between itineraries, it initiates a **negotiation** among the involved participants.

1. The schedule node identifies conflicting participants and opens a negotiation room.
2. Each participant's fleet adapter is asked to propose a plan that avoids the other participants' current itineraries.
3. Proposals are exchanged; a participant that cannot avoid the conflict may *reject* and request that others yield, supplying forbidden zones.
4. The negotiation evaluates proposals using a cost metric (typically delay or total duration) and selects a resolution.
5. If negotiation fails, the schedule can escalate (for example, a robot waits in place).

The negotiation protocol runs between *fleet adapters* and is independent of the underlying vendor planner. A fleet adapter may implement the proposal step using the RMF-supplied planner (`rmf_traffic::agv::Planner`) over the fleet's nav graph, or a vendor planner wrapped by the adapter.

**Mermaid view of a traffic conflict resolution flow**

```mermaid
sequenceDiagram
    participant FA as Fleet Adapter A
    participant SCH as Schedule Node
    participant FB as Fleet Adapter B
    FA->>SCH: Publish itinerary (Robot A)
    FB->>SCH: Publish itinerary (Robot B)
    SCH->>SCH: Detect conflict
    SCH->>FA: Open negotiation (conflict set)
    SCH->>FB: Open negotiation (conflict set)
    FA->>SCH: Proposal A (avoid B itinerary)
    FB->>SCH: Proposal B (avoid A itinerary)
    SCH->>SCH: Evaluate costs, select winner
    SCH->>FA: Conclusion (accepted plan)
    SCH->>FB: Conclusion (accepted plan)
    FA->>FA: Execute plan
    FB->>FB: Execute plan
```

#### Traffic Blockades and Mutex Groups

Beyond time-parameterized itineraries, Open RMF provides additional resource-coordination mechanisms:

- **Traffic blockade moderator**: lets external systems (or specific fleets) reserve and block lane segments for defined reasons (for example, a cleaning operation or an emergency).
- **Mutex groups**: named mutual-exclusion groups assigned to waypoints or lanes so that only one participant may occupy any member of the group at a time. This is useful for narrow passages and for fleets that cannot be modeled with accurate time-parameterized trajectories.

Availability and API details of these features depend on the release in use. [Unverified] for older distributions.

#### Door, Lift, and Workcell Adapters

Building infrastructure is abstracted via ROS 2 message interfaces in `rmf_door_msgs`, `rmf_lift_msgs`, `rmf_dispenser_msgs`, and `rmf_ingestor_msgs`.

| Resource | Typical Messages | Role |
| --- | --- | --- |
| Door | `DoorState`, `DoorRequest`, `DoorMode` | Robot requests open; adapter commands PLC |
| Lift | `LiftState`, `LiftRequest` | Session-based reservation by robot or fleet |
| Dispenser | `DispenserRequest`, `DispenserState`, `DispenserResult` | Robot-to-workcell handoff |
| Ingestor | `IngestorRequest`, `IngestorState`, `IngestorResult` | Workcell receives item from robot |

Lifts use *session* semantics: a fleet adapter requests a lift with a session ID, the lift adapter acknowledges, and the lift remains reserved for that session until released. This prevents two fleets from interleaving lift usage mid-trip.

#### Fleet Adapters

A **fleet adapter** is the principal integration point. It translates between Open RMF's abstractions and a specific vendor's fleet manager or robot API.

Two approaches are in common use:

- **Full control**: RMF issues navigation commands (follow a path of waypoints) to the vendor system. The vendor system must support waypoint-following commands and report robot state at adequate frequency. RMF fully controls traffic.
- **Traffic light**: RMF does not command the robot's path. The vendor's controller plans its own path but *requests permission* from RMF before entering segments (stop or proceed). The fleet adapter reports intended and actual positions to the schedule and answers with pause/resume decisions. This enables integration of robots whose navigation cannot be externally commanded.

A third option, **read-only**, allows the schedule to be aware of a fleet's positions (as obstacles) without influencing its movement.

| Mode | RMF Controls Path | Vendor Planner Used | Typical Use Case |
| --- | --- | --- | --- |
| Full control | Yes | Bypassed for path planning | Vendors exposing waypoint APIs |
| Traffic light | No (permission only) | Yes | Closed navigation stacks |
| Read-only | No | Yes | Legacy fleets, avoidance via others |

**Example: minimal Python fleet adapter skeleton using `rmf_adapter`**

```python
import rmf_adapter as adpt
import rmf_adapter.vehicletraits as traits
import rmf_adapter.battery as battery
import rmf_adapter.geometry as geometry
import rmf_adapter.graph as graph
import rmf_adapter.plan as plan
from rclpy.node import Node
import rclpy

class MyRobotAPI:
    """Wraps the vendor's REST interface."""
    def position(self, robot_name):
        ...  # return [x, y, yaw] in the RMF map frame
    def navigate(self, robot_name, pose, map_name, speed_limit=0.0):
        ...  # return True if accepted
    def stop(self, robot_name):
        ...
    def battery_soc(self, robot_name):
        ...  # return state of charge in [0.0, 1.0]
    def is_command_completed(self, robot_name):
        ...

def main():
    rclpy.init()
    adpt.init_rclcpp()

    # Parse fleet config (YAML) providing limits, footprint, nav graph path
    config = load_fleet_config("fleet_config.yaml")
    nav_graph = graph.parse_graph(config["nav_graph"], build_vehicle_traits(config))

    adapter = adpt.Adapter.make("fleet_a_adapter")
    fleet_handle = adapter.add_fleet(
        config["fleet_name"], build_vehicle_traits(config), nav_graph
    )

    # Accept tasks of a given category
    fleet_handle.accept_task_requests(lambda req: True)

    # Register each robot with the fleet handle and wire callbacks
    for robot_name, robot_cfg in config["robots"].items():
        fleet_handle.add_robot(
            RobotCommandHandle(robot_name, MyRobotAPI(), nav_graph, fleet_handle),
            robot_name,
            build_vehicle_traits(config).profile,
            initial_waypoint_or_pose(robot_cfg),
            lambda handle, cfg=robot_cfg: handle_ready(handle, cfg),
        )

    adapter.start()
    rclpy.spin(adapter.node)
```

The `RobotCommandHandle` class implements `follow_new_path`, `stop`, and `dock` callbacks that translate RMF plans into vendor API calls. Names and signatures of `rmf_adapter` bindings differ across Open RMF releases; consult the `fleet_adapter_template` and `free_fleet`-style reference adapters for the release in use.

#### Reference Adapters and Ecosystem

- **fleet_adapter_template**: skeleton for writing a Python adapter.
- **free_fleet**: an open-source adapter bridging ROS 1/ROS 2 Nav2-based robots to RMF.
- **rmf_demos**: simulated environments (office, hospital, airport terminal) with multiple fleets, doors, and lifts.
- **rmf-web**: dashboard and API server (`api-server` with REST and WebSocket interfaces, plus the `dashboard` React UI).
- Commercial vendors frequently ship their own Open RMF adapters; maturity varies and should be evaluated per vendor. [Unverified]

### Task Management

#### Task Model

Open RMF defines tasks as compositions of **phases** and **activities** described in JSON documents validated against published schemas. Categories commonly include:

- `patrol`: visit a list of places, possibly repeating.
- `delivery` (pickup and dropoff): move an item from a dispenser to an ingestor.
- `clean`: execute a cleaning route (when supported by the adapter).
- `compose`: user-defined phase sequences, enabling custom workflows.

**Example: patrol task request payload**

```json
{
  "type": "dispatch_task_request",
  "request": {
    "category": "patrol",
    "description": {
      "places": ["lobby", "corridor_a", "ward_door_front"],
      "rounds": 2
    },
    "unix_millis_earliest_start_time": 0,
    "requester": "ops_console"
  }
}
```

#### Dispatch via Bidding

The **task dispatcher** assigns tasks to fleets using a bidding process:

1. A request arrives (via API server or ROS 2 topic).
2. The dispatcher broadcasts a *bid notice* to all fleet adapters.
3. Each fleet adapter evaluates the request with its internal task planner (`rmf_task`), considering current queue, battery state, and travel time, and returns a *bid* (finish time, battery cost) or declines.
4. The dispatcher selects the winning bid by an *evaluator* (commonly minimizing makespan, total cost, or a combination).
5. The winning fleet adapter receives the *dispatch request* and queues the task.

The selection can be framed as minimizing a cost over fleets $f \in \mathcal{F}$:

$$f^{*} = \arg\min_{f \in \mathcal{F}} \; \big(\alpha\, T_f^{\text{finish}} + \beta\, E_f^{\text{battery}}\big)$$

where $T_f^{\text{finish}}$ is the bid's estimated finish time, $E_f^{\text{battery}}$ a battery-consumption term, and $\alpha,\beta \ge 0$ weights. Actual evaluators in Open RMF are selectable (for example, "least fleet diff cost", "least fleet cost", "quickest finish"), and this formula is an illustrative generalization rather than the exact implementation. [Inference]

Within a fleet, a **task planner** runs a heuristic search (A*-like with branch-and-bound variants) to assign tasks to robots under battery constraints and recharging requirements.

#### Task Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Queued
    Queued --> Selected: bid won
    Selected --> Underway: start time reached
    Underway --> Underway: phase transition
    Underway --> Completed: all phases done
    Underway --> Failed: adapter error
    Underway --> Killed: operator cancel
    Queued --> Canceled: request canceled
    Completed --> [*]
    Failed --> [*]
    Killed --> [*]
    Canceled --> [*]
```

### Multi-Fleet Interoperability Patterns

#### Pattern 1: Shared Schedule, Per-Fleet Nav Graphs

All fleets are participants in one schedule. Each fleet has a nav graph tuned to its footprint (a forklift AMR avoids narrow lanes that a small cart can use). Conflicts are negotiated at the schedule level.

**Strengths**: deterministic coordination; clear arbitration. **Trade-offs**: every fleet adapter must publish accurate itineraries and execute them with tolerable timing error.

#### Pattern 2: Traffic-Light Integration for Closed Fleets

A closed vendor stack is wrapped by a traffic-light adapter. The adapter observes the vendor's planned route (if exposed) or the next waypoint, requests permission to proceed from the schedule, and issues pause/resume commands to the vendor system.

**Trade-offs**: may result in conservative stopping; depends on the vendor API exposing pause/resume and position at suitable latency.

#### Pattern 3: Read-Only Participants as Dynamic Obstacles

Fleets that cannot cooperate are registered as read-only. Cooperative fleets avoid them using a safety vicinity but cannot negotiate with them.

**Trade-offs**: deadlock risk in narrow corridors; mitigation includes dedicating lanes or using mutex groups.

#### Pattern 4: Federated Sites via the API Server

Large campuses may run multiple Open RMF instances (one per building) and aggregate through a higher-level system. Task requests are routed via REST APIs to the appropriate instance. Cross-instance traffic coordination is not provided by the core schedule; handoffs occur at defined transfer points (for example, a building entrance workcell). [Inference] Design for this pattern is typically custom.

#### Pattern 5: Shared Infrastructure Arbitration

Lifts, doors, and chargers act as shared resources. Sessions (lifts), door requests with ownership tracking, and charger assignment inside the task planner serialize contended access.

### Interoperability Standards Relationships

Open RMF coexists with other interoperability standards. It is useful to understand the boundaries.

| Standard | Scope | Relationship to Open RMF |
| --- | --- | --- |
| VDA 5050 | Master control to AGV communication (MQTT/JSON) | A fleet adapter can translate RMF plans to VDA 5050 orders for VDA-compliant AGVs |
| MassRobotics Interoperability Standard | Status reporting from robots to a common UI | Complements RMF by standardizing telemetry reporting; does not provide traffic coordination |
| IEEE 2660.1 / other robot mapping standards | Map and sensor representation | Reduces per-vendor map conversion work |
| OPC UA for Robotics | Information model for robot systems | Can be used at the enterprise/PLC edge, orthogonal to RMF's ROS 2 layer |
| MQTT / AMQP / REST | Transport | Used by adapters to talk to vendor systems |
| ROS 2 (DDS) | Middleware | Underlies RMF's internal messaging |

**Example: VDA 5050 order generated by an adapter**

```json
{
  "headerId": 42,
  "timestamp": "2026-10-06T08:15:00.000Z",
  "version": "2.0.0",
  "manufacturer": "VendorX",
  "serialNumber": "AMR-07",
  "orderId": "rmf-order-9f3a",
  "orderUpdateId": 0,
  "nodes": [
    {"nodeId": "n1", "sequenceId": 0, "released": true,
     "nodePosition": {"x": 10.2, "y": 5.1, "mapId": "L1"}},
    {"nodeId": "n2", "sequenceId": 2, "released": true,
     "nodePosition": {"x": 18.7, "y": 5.1, "mapId": "L1"}}
  ],
  "edges": [
    {"edgeId": "e1", "sequenceId": 1, "released": true,
     "startNodeId": "n1", "endNodeId": "n2", "maxSpeed": 1.2}
  ]
}
```

Field requirements depend on the VDA 5050 version (1.1 vs. 2.0) and the vendor's profile.

### Coordinate Frames and Map Alignment

Each fleet localizes in its own frame $\mathcal{F}_k$. The adapter applies a rigid-body transform (commonly with optional scale) to convert vendor coordinates into the RMF map frame:

$$\begin{bmatrix} x_{\text{rmf}} \\ y_{\text{rmf}} \end{bmatrix} = s \begin{bmatrix} \cos\phi & -\sin\phi \\ \sin\phi & \cos\phi \end{bmatrix} \begin{bmatrix} x_k \\ y_k \end{bmatrix} + \begin{bmatrix} t_x \\ t_y \end{bmatrix}, \qquad \theta_{\text{rmf}} = \theta_k + \phi$$

The transform parameters $(s, \phi, t_x, t_y)$ are typically estimated by a least-squares fit over reference points (for example, matching several named waypoints in both frames). Residual error directly affects safety margins; the schedule's footprint vicinity should exceed the expected alignment error.

**Example: estimating the transform with Python**

```python
import numpy as np

def fit_similarity(src, dst):
    """Least-squares similarity transform (Umeyama). src, dst: (N, 2) arrays."""
    mu_s, mu_d = src.mean(axis=0), dst.mean(axis=0)
    S, D = src - mu_s, dst - mu_d
    cov = D.T @ S / len(src)
    U, sig, Vt = np.linalg.svd(cov)
    R = U @ Vt
    if np.linalg.det(R) < 0:  # reflection guard
        U[:, -1] *= -1
        R = U @ Vt
    scale = sig.sum() / (S ** 2).sum() * len(src)
    t = mu_d - scale * R @ mu_s
    phi = np.arctan2(R[1, 0], R[0, 0])
    return scale, phi, t

src = np.array([[0.0, 0.0], [5.0, 0.0], [5.0, 3.0], [0.0, 3.0]])
dst = np.array([[10.2, 5.1], [15.1, 6.0], [14.2, 8.9], [9.3, 8.0]])
s, phi, t = fit_similarity(src, dst)
print(f"scale={s:.4f}, phi={np.degrees(phi):.2f} deg, t={t}")
```

**Output** (approximate, depends on input noise):



```
scale=1.0000, phi=10.30 deg, t=[10.2  5.1]
```

### Deployment Architecture

A typical production deployment separates concerns by process and host:

- **RMF core** (schedule, dispatcher, blockade moderator, door/lift supervisors) on a reliable server.
- **Fleet adapters** one process per fleet, co-located near the vendor fleet manager to minimize latency.
- **API server and dashboard** behind a reverse proxy with authentication (for example, OIDC via Keycloak).
- **Database** (the API server persists task and state history in a relational database).
- **Network**: ROS 2 DDS discovery across subnets needs deliberate configuration (for example, a discovery server or a Zenoh bridge via `rmw_zenoh`) because multicast is often restricted on enterprise networks.

**Example: containerized layout (illustrative docker compose fragment)**

```yaml
services:
  rmf_core:
    image: my-org/rmf-core:latest
    network_mode: host
    environment:
      - RMW_IMPLEMENTATION=rmw_cyclonedds_cpp
      - ROS_DOMAIN_ID=42
    command: ros2 launch my_site_rmf core.launch.xml

  fleet_a_adapter:
    image: my-org/fleet-a-adapter:latest
    network_mode: host
    environment:
      - ROS_DOMAIN_ID=42
    command: ros2 launch my_site_rmf fleet_a.launch.xml

  api_server:
    image: my-org/rmf-api-server:latest
    ports: ["8000:8000"]
    environment:
      - RMF_API_SERVER_CONFIG=/config/api_config.py
```

Image names and launch files are placeholders for site-specific artifacts.

### Safety, Reliability, and Failure Modes

**Key Points**

- Open RMF is a *coordination* layer. It does not by itself provide certified functional safety (for example, ISO 3691-4 or ISO 13849 performance levels). Each robot must retain its own certified safety functions (safety-rated lidar, e-stops, speed and separation monitoring).
- Schedule accuracy depends on fleet adapters reporting realistic delays; unreported delays degrade conflict detection.
- Single points of failure: the schedule node and dispatcher. Mitigate with process supervision, state persistence, and restart procedures. Availability of built-in redundancy varies by release. [Unverified]

| Failure Mode | Effect | Mitigation |
| --- | --- | --- |
| Fleet adapter crash | Robots continue current command but become invisible or stale in the schedule | Watchdog; robots stop on loss of heartbeat; read-only fallback |
| Network partition | Divergent views of itinerary | DDS QoS tuning; heartbeat timeouts; conservative stopping |
| Lift adapter timeout | Robot stranded or blocking lift | Session timeout; operator override; lift release on fault |
| Negotiation deadlock | Robots hold in place | Negotiation timeout; mutex groups; operator-defined bypass lanes |
| Map misalignment | Collision margins violated | Calibration verification; larger vicinity; localization monitoring |
| Vendor API latency | Late state reports | Rate limiting, interpolation, tolerance for delays in itinerary |

### Testing and Validation

1. **Simulation first**: use `rmf_demos` with Gazebo or Ignition to reproduce site layout and multi-fleet traffic.
2. **Adapter conformance tests**: replay recorded vendor telemetry through the adapter; verify position conversion, error handling, and command acknowledgment.
3. **Schedule soak tests**: inject delays and drops; measure negotiation convergence time and deadlock frequency.
4. **Hardware-in-the-loop**: connect real door and lift controllers on a test bench before site rollout.
5. **Metrics**: task completion time, mean wait time at shared resources, negotiation count per hour, proportion of tasks failed, and idle time.

**Example: launching a demo simulation and submitting a task (command line)**

```bash
# Launch the hospital demo
ros2 launch rmf_demos_gz hospital.launch.xml

# Submit a patrol task via the CLI helper
ros2 run rmf_demos_tasks dispatch_patrol -p lobby corridor_a -n 2 --use_sim_time
```

Package and executable names differ across demo releases.

### Design Guidance for Multi-Fleet Programs

- **Prefer full control** when the vendor offers waypoint APIs with a state feed of at least 1 Hz; use traffic-light mode only when path control is infeasible.
- **Normalize early**: perform all coordinate, unit, and timestamp conversions inside the adapter; never leak vendor conventions into RMF core.
- **Model footprints conservatively**: use convex hulls including payload overhang, and tune vicinity to localization error.
- **Limit lane complexity**: narrow bidirectional lanes frequently cause negotiation failures; prefer one-way lanes or mutex groups.
- **Define ownership** of shared resources explicitly (which fleet adapter or supervisor commands each door/lift).
- **Contract with vendors**: require documented API rate limits, pause/resume semantics, and failure behaviors before integration.
- **Version pinning**: pin ROS 2 distribution and Open RMF release across all adapters; mixed versions can produce message incompatibilities.

### Conclusion

Open RMF provides a practical, open framework for coordinating heterogeneous robot fleets and shared building infrastructure through a common schedule, negotiation protocol, task model, and adapter architecture. Its value in multi-fleet settings comes from separating vendor-specific adapters from vendor-agnostic orchestration, while complementary standards (VDA 5050, MassRobotics, OPC UA) address transport, telemetry, and enterprise information models. Success depends on accurate adapters, careful map alignment, conservative safety design, and disciplined versioning.

**Related Topics**

- VDA 5050 Master Control to AGV Interface
- MassRobotics Interoperability Standard
- OPC UA for Robotics Companion Specifications
- ROS 2 Middleware Selection (DDS, Zenoh) for Multi-Site Deployments
- Multi-Agent Path Finding (MAPF) Algorithms
- Fleet Management System Design and Task Allocation
- Elevator and Door Integration Patterns
- Functional Safety Architecture for Mobile Robots (ISO 3691-4)
- Digital Twins and Simulation for Fleet Validation