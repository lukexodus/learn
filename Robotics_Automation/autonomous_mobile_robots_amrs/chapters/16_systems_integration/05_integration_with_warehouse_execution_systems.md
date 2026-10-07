## Integration with Warehouse Execution Systems


### Overview

A **Warehouse Execution System (WES)** is the real-time orchestration layer that sits between the planning-oriented **Warehouse Management System (WMS)** and the physical automation equipment (conveyors, sorters, shuttles, pick stations, and Autonomous Mobile Robots). The WES converts released orders and waves into executable work, sequences that work across heterogeneous equipment, and reacts to live conditions such as congestion, equipment faults, and order priority changes.

Integrating an AMR fleet with a WES means establishing a reliable, well-defined contract in which the WES issues **work** (transport, pick assistance, replenishment, put-away) and the fleet manager reports **state** (task progress, robot availability, exceptions). The robots' onboard navigation and safety functions remain autonomous and are never delegated to the WES.

Integration goals:

- **Task fidelity:** every WES work request is executed exactly once or explicitly reported as failed.
- **Real-time visibility:** the WES holds an accurate view of fleet capacity and task status.
- **Throughput optimization:** work is released to match the fleet's actual capacity and to keep downstream stations fed.
- **Resilience:** integration failures degrade throughput gracefully rather than causing lost or duplicated work.
- **Traceability:** inventory movements and task events are auditable end to end.

### System Landscape

#### Layered Enterprise Architecture

| Layer | System | Time Horizon | Typical Responsibility |
| --- | --- | --- | --- |
| Enterprise | ERP | Days to months | Orders, procurement, financials |
| Planning | WMS | Hours to days | Inventory ownership, order release, waves, slotting |
| Execution | WES / WCS | Seconds to minutes | Work orchestration, equipment coordination, routing decisions |
| Fleet | Fleet Manager / Traffic Manager | Sub-second to seconds | Task-to-robot assignment, traffic control, charging |
| Robot | AMR onboard stack | Milliseconds | Localization, navigation, obstacle avoidance, safety |

The boundaries between WMS, WES, and Warehouse Control System (WCS) vary by vendor. Some products combine two or more layers, and some sites integrate the fleet manager directly with the WMS with no separate WES.

```mermaid
flowchart TD
    ERP[ERP] --> WMS[WMS: inventory and order release]
    WMS --> WES[WES: work orchestration]
    WES --> FM[AMR Fleet Manager]
    WES --> CONV[Conveyor / Sorter PLCs]
    WES --> PICK[Pick Station Software]
    FM --> R1[AMR 1]
    FM --> R2[AMR 2]
    FM --> RN[AMR N]
    FM -- task status, robot state --> WES
    WES -- inventory confirmations --> WMS
    FM <--> INFRA[Doors / Elevators / Chargers]
```

#### Who Owns What

| Concern | Owner |
| --- | --- |
| Inventory quantities and locations of record | WMS |
| Decision of which task to run next across equipment | WES |
| Which specific robot executes a task | Fleet Manager |
| Path planning and collision avoidance | Robot / Fleet traffic manager |
| Safety-rated stopping | Robot safety controller |
| Charging decisions | Fleet Manager (WES informed of capacity impact) |

Clear ownership prevents two systems from issuing conflicting commands for the same resource.

### Integration Patterns

#### Interface Styles

| Pattern | Mechanism | Strengths | Limitations |
| --- | --- | --- | --- |
| Synchronous REST/HTTP | Request/response APIs | Simple, widely supported, easy debugging | Polling wastes bandwidth; tight coupling to availability |
| Asynchronous messaging | MQTT, AMQP (RabbitMQ), Kafka | Decoupled, buffered, scalable, supports event streaming | Requires broker operations and message-contract governance |
| Webhooks / callbacks | Fleet manager calls WES endpoint on state change | Low latency without polling | Needs retry handling and endpoint security |
| gRPC | Typed streaming RPC | Efficient, strong schemas | Less common in legacy WES products |
| Database or file exchange | Shared tables, CSV/XML drops | Works with legacy systems | Latency, fragile, weak delivery guarantees |
| Middleware / ESB / iPaaS | Integration platform transforms and routes | Handles protocol and schema mismatch | Additional component to operate, potential bottleneck |
| PLC / OPC UA / digital I/O | Industrial protocols | Deterministic, suited for equipment handoffs | Limited payload, not for rich task data |

A hybrid is common: REST or messaging for task orchestration, OPC UA or digital I/O for physical handoff signals at conveyors or stations.

#### Task Ownership Models

**Push model:** the WES creates tasks and pushes them to the fleet manager, which queues and assigns them.

- Simple; the WES retains control of sequencing.
- Risk of overloading the fleet if the WES is unaware of capacity.

**Pull model:** the fleet manager requests work from the WES when robots become available.

- Naturally throttles work to capacity.
- Requires the WES to expose a work-selection interface and maintain a ready pool.

**Hybrid (bounded push):** the WES pushes work up to a configured in-flight limit, replenishing as completions are reported. This is a common compromise.

#### Interface Decoupling with an Adapter

An **integration adapter** (anti-corruption layer) translates between the WES's data model and the fleet's model. It isolates business logic from vendor-specific schemas, so that replacing either system affects only the adapter.

### Work Model and Data Contracts

#### Common Task Types

| Task Type | Description | Typical Trigger |
| --- | --- | --- |
| Transport / move | Carry a load from location A to B | Order release, replenishment |
| Goods-to-person (G2P) | Bring a shelf/tote to a pick station | Pick wave |
| Person-to-goods assist | Robot follows or leads a picker along a route | Batch picking |
| Put-away | Move received goods to storage | Inbound receipt |
| Replenishment | Move stock from reserve to forward pick | Min/max trigger |
| Cycle count | Robot visits locations for count/scan | Inventory schedule |
| Tote / cart return | Move empty containers to recycling | Station completion |
| Charge / park | Fleet-initiated; informs capacity | Battery threshold |

#### Task Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Created
    Created --> Validated: schema and location checks pass
    Created --> Rejected: validation failed
    Validated --> Queued
    Queued --> Assigned: robot selected
    Assigned --> Executing: robot started
    Executing --> AtPickup: arrived at source
    AtPickup --> Loaded: load confirmed
    Loaded --> AtDropoff: arrived at destination
    AtDropoff --> Completed: unload confirmed
    Executing --> Failed: unrecoverable error
    Assigned --> Queued: robot lost, requeue
    Queued --> Cancelled: WES cancels
    Executing --> Cancelled: WES cancels
    Completed --> [*]
    Failed --> [*]
    Cancelled --> [*]
    Rejected --> [*]
```

Both systems must share a precise definition of each state, especially **Completed**. Define it as the moment the load is confirmed at the destination, not merely when the robot arrives.

#### Task Request Example (JSON)

```json
{
  "task_id": "WES-20250115-004417",
  "idempotency_key": "wave-771/line-32",
  "type": "TRANSPORT",
  "priority": 5,
  "due_by": "2025-01-15T10:15:00Z",
  "source": { "location_id": "RSV-A-03-02", "action": "PICKUP" },
  "destination": { "location_id": "PS-04-IN", "action": "DROPOFF" },
  "payload": {
    "container_id": "TOTE-88123",
    "container_type": "TOTE_600x400",
    "weight_kg": 14.2
  },
  "constraints": { "robot_class": ["TUGGER", "LIFT"], "max_speed_mps": 1.2 },
  "correlation_id": "order-55821"
}
```

#### Status Event Example (JSON)

```json
{
  "event_id": "evt-9f31a7",
  "task_id": "WES-20250115-004417",
  "state": "AT_PICKUP",
  "robot_id": "amr-017",
  "timestamp": "2025-01-15T09:58:22.310Z",
  "sequence": 6,
  "detail": { "location_id": "RSV-A-03-02" }
}
```

#### Essential Contract Elements

- **Stable identifiers:** task ID, container/load ID, location ID, robot ID, correlation ID.
- **Location namespace mapping:** WES location codes (racks, stations, aisles) must map to fleet map coordinates or named waypoints. A maintained mapping table is a frequent source of integration defects.
- **Container and payload metadata:** type, dimensions, weight, and load-handling requirements.
- **Priority and deadline semantics:** how numeric priorities are interpreted and whether deadlines are hard or advisory.
- **Sequence numbers or version fields:** enable ordering and detection of missed messages.
- **Error taxonomy:** standardized error codes with retryable or non-retryable classification.
- **Capability negotiation:** how the WES learns which robot classes and payloads the fleet supports.

### Reliability and Consistency

#### Delivery Semantics

Networks fail and messages are redelivered. Design for **at-least-once delivery combined with idempotent processing**, which is effectively exactly-once behavior at the business level.

- **Idempotency key:** the fleet manager stores keys of processed requests. A duplicate request with the same key returns the original result rather than creating a second task.
- **Deduplication of events:** the WES ignores status events whose `event_id` or `sequence` was already applied.
- **Ordering:** use a per-task sequence number, since state events for different tasks need not be globally ordered.

#### Acknowledgment and Retry

```mermaid
sequenceDiagram
    participant WES
    participant FM as Fleet Manager
    participant R as AMR
    WES->>FM: CreateTask(task_id, idempotency_key)
    FM-->>WES: Ack(accepted, task_id)
    FM->>R: Dispatch mission
    R-->>FM: Progress updates
    FM-->>WES: Event(ASSIGNED)
    FM-->>WES: Event(AT_PICKUP)
    FM-->>WES: Event(LOADED)
    FM-->>WES: Event(COMPLETED)
    WES-->>FM: EventAck(sequence=n)
    Note over WES,FM: Unacked events are resent with backoff
```

**Retry policy:** exponential backoff with jitter, bounded attempts, and a dead-letter queue for messages that repeatedly fail. Backoff delay for attempt $k$ is commonly

$$d_k = \min(d_{max},\, d_0 \cdot 2^{k}) + \text{jitter}$$

#### State Reconciliation

Because both systems hold a view of task state, divergence can occur after an outage. Implement periodic **reconciliation**:

1. The WES requests (or the fleet publishes) the list of active task IDs and states.
2. Differences are classified: tasks the WES believes active but the fleet lacks (potentially lost), and tasks the fleet holds that the WES has cancelled (orphaned).
3. Resolution rules are applied automatically where safe (e.g., re-create a lost task using its idempotency key) and escalated to an operator otherwise.

Reconciliation is especially important on reconnect after an outage or after either system restarts.

#### Failure Handling Matrix

| Failure | Detection | Response |
| --- | --- | --- |
| Fleet manager unreachable | Heartbeat timeout | WES stops releasing work to the fleet, buffers or reroutes to alternate resources |
| WES unreachable | Heartbeat timeout | Fleet completes in-flight tasks, holds robots at safe locations, buffers status events |
| Duplicate task request | Idempotency key match | Return the original response |
| Task lost after robot fault | Robot heartbeat loss | Requeue if load state is safe; otherwise raise an exception |
| Load state ambiguity | Missing pick/drop confirmation | Flag for operator verification before proceeding |
| Location code unmapped | Validation failure | Reject with a clear, non-retryable error |
| Message backlog | Queue depth alert | Apply backpressure, prioritize high-priority work |

### Throughput and Capacity Coordination

#### Capacity Awareness

The WES needs a model of fleet capacity to avoid releasing work that will only queue. A simple steady-state estimate of the number of robots required:

$$N_{robots} = \frac{\lambda \cdot T_{cycle}}{U_{target}}$$

where $\lambda$ is the task arrival rate (tasks per hour), $T_{cycle}$ is the mean task cycle time in hours including travel, load/unload, and waiting, and $U_{target}$ is the target utilization of robot time (accounting for charging and blocking, e.g., 0.7 to 0.85).

Worked example: $\lambda = 600$ tasks/hour and $T_{cycle} = 4$ minutes ($0.0667$ h) gives $600 \times 0.0667 = 40$ robot-hours per hour. At $U_{target} = 0.8$, $N_{robots} = 50$.

This is a first-order estimate. Congestion, station contention, and demand variability generally require simulation to validate.

#### Release Control Strategies

- **Bounded in-flight work:** cap active tasks to a multiple of available robots.
- **Just-in-time release:** time release so a robot arrives at a pick station shortly before the picker is ready, reducing station idle time and buffer congestion.
- **Station buffer awareness:** the WES tracks queue depth at each station and sequences arrivals accordingly.
- **Priority classes:** expedited orders preempt or overtake standard work, using defined policies to avoid starvation of low-priority tasks.
- **Wave vs. waveless release:** waveless (continuous) release generally smooths fleet load; wave release causes bursts that need capacity headroom.

#### Feedback Signals from the Fleet

The fleet manager should publish, at a minimum:

| Signal | Use by the WES |
| --- | --- |
| Available robot count by class | Release throttling |
| Estimated time to start for a new task | Promise dates, release timing |
| Charging and maintenance forecast | Anticipate capacity dips |
| Congestion hot spots | Re-sequence or reroute work |
| Rolling completion rate | Throughput monitoring |

### Handoffs with Other Equipment

AMRs frequently interact with fixed automation and people. These handoffs need explicit protocols.

#### Physical Handoff Signals

| Interface | Typical Mechanism |
| --- | --- |
| Conveyor infeed/outfeed | PLC handshake via digital I/O, OPC UA, or fieldbus; sensors confirm load presence |
| Pick station | Station software signals ready/complete; light indicators and scan confirmation |
| Elevator / lift | Fleet-to-elevator API or PLC interface with call, door, and floor confirmations |
| Automatic doors | Request-to-open and door-state signals |
| Robotic arm cell | Handshake for safe-to-enter and load-ready |

#### Handshake Pattern (Conveyor Infeed Example)

1. Robot arrives at the interface waypoint and reports `ARRIVED`.
2. The WES/PLC sets `CONVEYOR_READY`.
3. The robot transfers the load and confirms `LOAD_RELEASED`.
4. The PLC confirms `LOAD_DETECTED` via a presence sensor.
5. The WES marks the task complete and updates the container location.

Each step has a timeout and a defined fault path. Physical confirmation from sensors is preferred over trust in a single software signal.

### Inventory and Location Integrity

Robots move inventory, so the **inventory-of-record must stay consistent** with physical reality.

- **Confirm at the boundary:** update container location in the WMS/WES only after a verified drop (sensor, scan, or robot-reported confirmation).
- **Transient locations:** model the robot itself as a location while carrying a load (e.g., `ROBOT:amr-017`), so inventory is never "lost" in transit.
- **Scanning and verification:** barcode, RFID, or vision verification of container ID at pickup and drop guards against wrong-load errors.
- **Exception paths:** when a load is missing or unreadable, create an exception task that records the discrepancy rather than silently proceeding.
- **Two-phase updates:** decrement the source and increment the destination as a coordinated transaction, or use reconciliation to correct partial updates.

### Standards and Interoperability Specifications

- **VDA 5050:** an open interface between a master control system and AGV/AMR fleets, using MQTT with JSON messages for orders, state, and instant actions. It suits multi-vendor fleets. Feature coverage varies by vendor and version, so verify the supported release.
- **MassRobotics interoperability standard:** focuses on status and telemetry exchange across vendors. [Unverified] Coverage of task orchestration is limited; confirm scope in the current specification.
- **OPC UA:** industrial standard for equipment data exchange, and it also has companion specifications relevant to robotics. Availability of specific companion models depends on the vendor.
- **MQTT Sparkplug B:** a specification layering state management and payload definitions on MQTT, used in some industrial integrations.
- **Vendor-specific WES/WCS APIs:** many WES products expose proprietary REST or messaging interfaces, requiring an adapter.

Adopting a standard reduces custom code but does not remove the need to agree on site-specific semantics such as location naming, priority meanings, and exception handling.

### Adapter Implementation Example

The following minimal sketch shows a REST-to-fleet adapter with idempotent task intake and event forwarding. It is illustrative and omits authentication, persistence, and production error handling.

```python
from dataclasses import dataclass
from fastapi import FastAPI, HTTPException
from pydantic import BaseModel
from typing import Optional
import time

app = FastAPI()

# In production, use a durable store (e.g., PostgreSQL/Redis), not process memory.
IDEMPOTENCY_STORE: dict[str, dict] = {}
TASKS: dict[str, dict] = {}

# Site-maintained mapping from WES location codes to fleet waypoints.
LOCATION_MAP = {
    "RSV-A-03-02": "wp_reserve_a_03_02",
    "PS-04-IN": "wp_pickstation_04_in",
}


class Endpoint(BaseModel):
    location_id: str
    action: str


class TaskRequest(BaseModel):
    task_id: str
    idempotency_key: str
    type: str
    priority: int = 5
    source: Endpoint
    destination: Endpoint
    container_id: Optional[str] = None


def to_fleet_mission(req: TaskRequest) -> dict:
    src = LOCATION_MAP.get(req.source.location_id)
    dst = LOCATION_MAP.get(req.destination.location_id)
    if src is None or dst is None:
        raise HTTPException(
            status_code=422,
            detail={"code": "UNMAPPED_LOCATION", "retryable": False},
        )
    return {
        "mission_id": req.task_id,
        "priority": req.priority,
        "steps": [
            {"waypoint": src, "action": "PICKUP"},
            {"waypoint": dst, "action": "DROPOFF"},
        ],
    }


@app.post("/tasks")
def create_task(req: TaskRequest):
    # Idempotent intake: the same key returns the original response.
    if req.idempotency_key in IDEMPOTENCY_STORE:
        return IDEMPOTENCY_STORE[req.idempotency_key]

    mission = to_fleet_mission(req)          # validate and translate
    TASKS[req.task_id] = {"state": "QUEUED", "mission": mission, "seq": 0}
    # submit_to_fleet(mission)  # call the fleet manager API here

    response = {"task_id": req.task_id, "accepted": True, "state": "QUEUED"}
    IDEMPOTENCY_STORE[req.idempotency_key] = response
    return response


@app.post("/fleet-events")
def on_fleet_event(event: dict):
    # Called by the fleet manager; translate and forward to the WES.
    task = TASKS.get(event["task_id"])
    if task is None:
        raise HTTPException(status_code=404)
    task["seq"] += 1
    task["state"] = event["state"]
    wes_event = {
        "task_id": event["task_id"],
        "state": event["state"],
        "sequence": task["seq"],
        "timestamp": time.time(),
    }
    # forward_to_wes(wes_event)  # POST with retry/backoff and dead-letter queue
    return {"ok": True}
```

Key design points reflected in the sketch:

- Validation happens **before** acceptance, so failures are reported synchronously with a retryable flag.
- The **location map** is an explicit, testable artifact.
- Event sequencing is assigned per task so the WES can detect gaps.
- Persistence and outbound retries are required for production but omitted here.

### Testing and Commissioning

#### Test Stages

1. **Contract testing:** validate messages against schemas (JSON Schema, Protobuf) in both directions.
2. **Simulator-based integration:** use a fleet simulator and a WES emulator to run full order flows without hardware.
3. **Fault injection:** drop messages, duplicate messages, delay acknowledgments, restart each system mid-task, and confirm reconciliation.
4. **Load and soak testing:** replay peak-day order profiles and hold for hours to expose memory growth, queue buildup, and drift.
5. **Site acceptance testing:** run real robots against the live WES in a controlled area, with physical handoff verification.
6. **Cutover rehearsal:** parallel run or phased rollout by zone with a defined rollback path.

#### Acceptance Metrics (Examples)

| Metric | Example Target (Site-Specific) |
| --- | --- |
| Task acceptance latency | Under 500 ms at the 95th percentile |
| Status event propagation | Under 1 s at the 95th percentile |
| Task loss/duplication | Zero across the test campaign |
| Reconciliation convergence after outage | Within one reconciliation interval |
| Inventory discrepancy rate | Below the site's agreed tolerance |

Targets depend on the operation and must be set with stakeholders. Observed performance varies with network conditions, infrastructure, and software versions.

### Security Considerations

- **Authentication and authorization:** mutual TLS or signed tokens between systems; scoped credentials per integration.
- **Message integrity:** signed payloads or authenticated channels to prevent spoofed tasks.
- **Network segmentation:** isolate the automation network from corporate and internet-facing networks, with controlled gateways between them.
- **Input validation:** enforce schema, range, and location whitelists to prevent malformed requests from generating unsafe missions.
- **Audit logging:** record who or what created, modified, or cancelled each task.
- **Safety separation:** a compromised integration must not be able to disable robot safety functions. Safety remains onboard and independent of WES commands.

### Common Pitfalls

| Pitfall | Consequence | Prevention |
| --- | --- | --- |
| Ambiguous "completed" definition | Inventory updated before the load is actually placed | Define completion as verified drop |
| Unmaintained location mapping | Rejected or misrouted tasks after layout changes | Version and test the mapping with each layout change |
| No idempotency | Duplicate tasks after retries | Idempotency keys and dedup |
| Unbounded task release | Congestion and long queues | Bounded in-flight work, capacity feedback |
| Tight synchronous coupling | WES stalls when the fleet is slow | Asynchronous messaging with buffering |
| Missing reconciliation | Silent state drift after outages | Scheduled and reconnect-triggered reconciliation |
| Ignoring physical handoffs | Collisions or dropped loads at conveyors | Explicit handshakes with sensor confirmation |
| Over-customized adapters | High cost to change vendors | Canonical internal model and adapter isolation |

### Conclusion

Integrating AMRs with a warehouse execution system is fundamentally a problem of **shared state and clear contracts**. Effective integrations define ownership of decisions, use asynchronous and idempotent messaging with reconciliation to survive failures, coordinate fleet capacity with work release, handle physical handoffs through verified handshakes, and preserve inventory integrity through confirmed movements. Standards such as VDA 5050 reduce custom effort, yet site-specific semantics such as location naming, completion definitions, and exception handling still require explicit agreement. Thorough contract testing, fault injection, and staged commissioning are the main safeguards against costly production failures.

### Related Topics

- VDA 5050 order, state, and instant-action message design
- Fleet manager task allocation and traffic management algorithms
- WMS and WCS role boundaries and vendor architectures
- OPC UA information modeling for material handling equipment
- Event-driven architecture and message broker operations (MQTT, Kafka, RabbitMQ)
- Elevator, door, and conveyor integration protocols
- Digital twin and discrete-event simulation for throughput validation
- Inventory accuracy and exception management workflows
- Waveless order release and dynamic slotting
- Integration security architecture for OT/IT convergence