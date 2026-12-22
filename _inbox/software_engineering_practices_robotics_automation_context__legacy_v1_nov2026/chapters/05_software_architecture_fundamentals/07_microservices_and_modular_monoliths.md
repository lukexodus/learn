## Microservices and Modular Monoliths


### Overview

Two contrasting approaches dominate discussions of how to decompose a software system into parts that can evolve independently:

- A **microservices architecture** structures an application as a suite of small, independently deployable services, each organized around a business or technical capability, owning its own data, and communicating over the network through lightweight mechanisms (HTTP/REST, gRPC, messaging).
- A **modular monolith** structures an application as a single deployable unit whose interior is divided into well-defined, loosely coupled modules with explicit public interfaces and enforced boundaries. Modules communicate through in-process calls or in-process events rather than over a network.

Both approaches pursue the same underlying goals: high cohesion, low coupling, independent reasoning about parts of the system, and manageable change. They differ in **where the boundary is enforced** (network and deployment boundary versus code and package boundary) and therefore in operational cost, failure modes, performance characteristics, and team-scaling properties.

A third reference point is the **big ball of mud** (or unstructured monolith), in which no enforced boundaries exist. The relevant architectural choice is rarely "monolith versus microservices" in the abstract; it is whether module boundaries are **explicit and enforced**, and whether the deployment boundary must coincide with them.

In robotics and automation, the decision has particular texture:

- Robot software often already runs as many cooperating processes (for example ROS 2 nodes) across embedded controllers, edge computers, and cloud back ends, so process-level decomposition is a familiar norm.
- Real-time control, safety functions, and hardware drivers frequently demand tight timing and co-location, which favors in-process modularity on the robot itself.
- Fleet management, telemetry ingestion, mission planning, map management, over-the-air updates, and analytics are back-end capabilities where microservices are common.
- Edge devices have limited CPU, memory, and connectivity, which raises the cost of running many small networked services on the robot.

**Key Points**

- Microservices trade in-process simplicity for independent deployability, technology heterogeneity, and fault isolation; they impose distributed-systems complexity.
- A modular monolith provides most of the structural benefits of modularity with a single deployment unit and far lower operational overhead.
- The essential design work in both cases is choosing good **boundaries** (bounded contexts) and enforcing them.
- Well-built modular monoliths can be evolved into microservices selectively ("monolith first", then extract) when a genuine need appears.
- Microservices do not fix poor modularity; they can amplify it into a **distributed monolith**.
- On robots, hard real-time control and safety functions generally belong in tightly controlled, co-located, analyzable modules, not in networked microservices.

---

### Part 1: Foundations

#### 1.1 Definitions and Characteristics

| Characteristic | Microservices | Modular Monolith |
| --- | --- | --- |
| Deployment unit | Many, deployed independently | One, deployed as a whole |
| Module boundary enforced by | Network API and process boundary | Language-level visibility, package structure, build rules, tests |
| Communication | Network calls, messaging | In-process calls, in-process events |
| Data ownership | Each service owns its data store | Each module owns its schema or tables (logical separation) |
| Failure isolation | Process and network isolation | Shared process; a fault can affect all modules |
| Technology choice | Per service (polyglot possible) | Mostly uniform language and runtime |
| Scaling | Per service | Whole application replicated (or module-level threading) |
| Operational complexity | High | Low to moderate |
| Consistency | Eventual consistency between services is typical | Local transactions across modules are possible |
| Team autonomy | High, with coordination via contracts | Moderate; shared repository and release |

#### 1.2 Structural Comparison

```mermaid
flowchart LR
    subgraph MM["Modular Monolith (one deployable)"]
        direction TB
        M1["Mission Module"]
        M2["Fleet Module"]
        M3["Telemetry Module"]
        M4["Maps Module"]
        M1 -->|public API| M2
        M1 -->|public API| M4
        M3 -.->|events| M2
    end
    subgraph MS["Microservices (many deployables)"]
        direction TB
        S1["Mission Service"]
        S2["Fleet Service"]
        S3["Telemetry Service"]
        S4["Maps Service"]
        DB1[("Mission DB")]
        DB2[("Fleet DB")]
        DB3[("Telemetry Store")]
        DB4[("Maps Store")]
        S1 -->|HTTP or gRPC| S2
        S1 -->|HTTP or gRPC| S4
        S3 -.->|messages| S2
        S1 --- DB1
        S2 --- DB2
        S3 --- DB3
        S4 --- DB4
    end
```

#### 1.3 The Spectrum of Decomposition

| Stage | Description |
| --- | --- |
| **Big ball of mud** | No internal boundaries; anything calls anything |
| **Layered monolith** | Technical layers (UI, logic, data) but no business boundaries |
| **Modular monolith** | Business-capability modules with enforced public interfaces |
| **Modular monolith plus a few extracted services** | Selected modules separated where justified |
| **Microservices** | Most capabilities independently deployed |
| **Nanoservices / distributed monolith** | Over-fragmented or tightly coupled services (an antipattern) |

#### 1.4 Motivations for Decomposition

| Driver | Better Served By |
| --- | --- |
| Independent release cadence for different teams | Microservices |
| Different scaling profiles (for example, video ingestion versus admin UI) | Microservices |
| Different runtime or language needs (for example, GPU inference in Python, control in C++) | Microservices or separate processes |
| Fault isolation and blast-radius reduction | Microservices |
| Simplicity, speed of early development, easy refactoring | Modular monolith |
| Small team, limited operations capacity | Modular monolith |
| Strong transactional consistency across capabilities | Modular monolith |
| Resource-constrained edge device | Modular monolith or few processes |

---

### Part 2: Boundaries and Domain-Driven Design

#### 2.1 Bounded Contexts

Good boundaries come from the problem domain rather than from technical layers. A **bounded context** (from Domain-Driven Design) is a boundary within which a domain model and its vocabulary are consistent. The same real-world term can mean different things in different contexts; for example, "Robot" in the fleet context is an asset with status and assignments, while in the motion context it is a kinematic model.

| Bounded Context | Owns | Robotics Example Vocabulary |
| --- | --- | --- |
| Mission Management | Missions, tasks, schedules | Mission, Task, Priority, Deadline |
| Fleet Management | Robot registry, status, assignment | Robot, Capability, Availability |
| Navigation and Maps | Maps, zones, routes | Map, Zone, Waypoint, Route |
| Telemetry and Diagnostics | Time-series, alarms, logs | Metric, Alarm, Event |
| Firmware and Updates | Releases, rollout plans | Release, Rollout, Canary |
| Identity and Access | Users, roles, credentials | User, Role, Certificate |

```mermaid
flowchart TD
    MISSION["Mission Management"]
    FLEET["Fleet Management"]
    NAV["Navigation and Maps"]
    TELE["Telemetry and Diagnostics"]
    UPD["Firmware and Updates"]
    IAM["Identity and Access"]
    MISSION -->|assign task| FLEET
    MISSION -->|request route| NAV
    FLEET -->|status events| TELE
    UPD -->|rollout to| FLEET
    IAM -.->|authorizes| MISSION
    IAM -.->|authorizes| FLEET
```

#### 2.2 Heuristics for Finding Boundaries

- Align modules with **business capabilities** and **change reasons**, not with technical layers.
- Group things that **change together** and separate things that change independently (common closure principle).
- Look at **data ownership**: if two candidates must constantly join each other's data, the boundary is probably wrong.
- Use **event storming** or domain workshops to discover contexts and events.
- Consider **team ownership** (Conway's Law: system structure tends to mirror communication structure).
- Consider **timing and safety domains** in robotics: place hard real-time and safety-related logic in separate, analyzable modules.
- Prefer **coarse boundaries first**; splitting later is easier than merging poorly split services.

#### 2.3 Context Mapping Patterns

| Pattern | Meaning |
| --- | --- |
| **Shared kernel** | Two contexts share a small common model, changed jointly |
| **Customer-supplier** | Upstream context provides what downstream needs; negotiated contract |
| **Conformist** | Downstream adopts upstream model as is |
| **Anti-corruption layer (ACL)** | Translation layer protecting a model from a foreign one (for example, a legacy robot controller) |
| **Open host service / published language** | Upstream offers a stable, documented interface for many consumers |

---

### Part 3: The Modular Monolith in Depth

#### 3.1 Principles

1. **Explicit public interface** per module; everything else is internal.
2. **No cross-module access to internals or data tables**; modules interact through their APIs or events.
3. **Own data per module**: separate schemas or table ownership, even within one database.
4. **Enforced boundaries**: verified by compilers, build tools, or architecture tests rather than convention alone.
5. **Single deployable**, single release process, in-process communication.
6. **Extraction readiness**: interfaces are designed as if they could become network APIs (coarse-grained, serializable data, no shared mutable objects).

#### 3.2 Package Structure

```text
fleet_platform/
├── modules/
│   ├── missions/
│   │   ├── api/                 # public interface (only this may be imported)
│   │   │   └── mission_api.py
│   │   ├── internal/            # private implementation
│   │   │   ├── planner.py
│   │   │   └── repository.py
│   │   └── events.py            # published events
│   ├── fleet/
│   │   ├── api/
│   │   │   └── fleet_api.py
│   │   └── internal/
│   └── telemetry/
│       ├── api/
│       └── internal/
├── shared_kernel/               # minimal shared types (IDs, time, result types)
└── app/
    └── main.py                  # composition root and startup
```

#### 3.3 Module Interface Example (Python)

**Example**

```python
# modules/fleet/api/fleet_api.py  (public contract)
from abc import ABC, abstractmethod
from dataclasses import dataclass
from typing import Optional


@dataclass(frozen=True)
class RobotSummary:
    robot_id: str
    available: bool
    battery_percent: float


class FleetApi(ABC):
    @abstractmethod
    def find_available_robot(self, min_battery: float) -> Optional[RobotSummary]: ...

    @abstractmethod
    def reserve(self, robot_id: str, mission_id: str) -> bool: ...
```

```python
# modules/fleet/internal/service.py  (private implementation)
from modules.fleet.api.fleet_api import FleetApi, RobotSummary


class FleetService(FleetApi):
    def __init__(self):
        self._robots = {
            "amr01": {"battery": 80.0, "reserved_by": None},
            "amr02": {"battery": 25.0, "reserved_by": None},
        }

    def find_available_robot(self, min_battery):
        for rid, r in self._robots.items():
            if r["reserved_by"] is None and r["battery"] >= min_battery:
                return RobotSummary(rid, True, r["battery"])
        return None

    def reserve(self, robot_id, mission_id):
        r = self._robots.get(robot_id)
        if r is None or r["reserved_by"] is not None:
            return False
        r["reserved_by"] = mission_id
        return True
```

```python
# modules/missions/internal/planner.py  (consumer depends only on the API)
from modules.fleet.api.fleet_api import FleetApi


class MissionPlanner:
    def __init__(self, fleet: FleetApi):
        self._fleet = fleet

    def assign(self, mission_id: str):
        robot = self._fleet.find_available_robot(min_battery=30.0)
        if robot and self._fleet.reserve(robot.robot_id, mission_id):
            return f"{mission_id} -> {robot.robot_id}"
        return f"{mission_id} unassigned"
```

```python
# app/main.py  (composition root)
from modules.fleet.internal.service import FleetService
from modules.missions.internal.planner import MissionPlanner

fleet = FleetService()
planner = MissionPlanner(fleet)
print(planner.assign("m-100"))
print(planner.assign("m-101"))
```

**Output**

```text
m-100 -> amr01
m-101 unassigned
```

The second mission stays unassigned because the only other robot is below the battery threshold. The missions module never imports `fleet.internal`, so the fleet implementation can later be replaced by a remote client implementing the same `FleetApi`.

#### 3.4 Enforcing Boundaries Automatically

Conventions decay without enforcement. Options include language visibility rules, build-system visibility, and architecture tests.

**Example: A simple architecture test (Python)**

```python
import ast
import pathlib

MODULES_DIR = pathlib.Path("fleet_platform/modules")


def violations():
    found = []
    for path in MODULES_DIR.rglob("*.py"):
        parts = path.relative_to(MODULES_DIR).parts
        own_module = parts[0]
        tree = ast.parse(path.read_text())
        for node in ast.walk(tree):
            if isinstance(node, ast.ImportFrom) and node.module:
                segs = node.module.split(".")
                if len(segs) >= 3 and segs[0] == "modules":
                    target_module, target_pkg = segs[1], segs[2]
                    if target_module != own_module and target_pkg != "api":
                        found.append((str(path), node.module))
    return found


assert not violations(), f"Boundary violations: {violations()}"
```

Comparable mechanisms in other ecosystems include Java module systems and package-private visibility, .NET internal visibility and analyzers, Bazel visibility rules, and CMake target dependency restrictions in C++ workspaces.

#### 3.5 Inter-Module Communication

| Mechanism | Coupling | Use |
| --- | --- | --- |
| **Direct API call** | Higher, synchronous | Queries and commands needing an immediate result |
| **In-process event bus** | Lower, asynchronous | Notifications between modules (for example, `MissionCompleted`) |
| **Shared database tables** | Very high | Avoid; breaks encapsulation |

**Example: An in-process domain event between modules**

```python
from collections import defaultdict


class EventBus:
    def __init__(self):
        self._handlers = defaultdict(list)

    def subscribe(self, event_type, handler):
        self._handlers[event_type].append(handler)

    def publish(self, event):
        for h in self._handlers[type(event)]:
            h(event)


class MissionCompleted:
    def __init__(self, mission_id, robot_id):
        self.mission_id, self.robot_id = mission_id, robot_id


bus = EventBus()
bus.subscribe(MissionCompleted, lambda e: print(f"Fleet: release {e.robot_id}"))
bus.subscribe(MissionCompleted, lambda e: print(f"Telemetry: log {e.mission_id}"))
bus.publish(MissionCompleted("m-100", "amr01"))
```

**Output**

```text
Fleet: release amr01
Telemetry: log m-100
```

#### 3.6 Data Ownership in a Shared Database

```mermaid
flowchart LR
    subgraph App["Modular Monolith Process"]
        MM["Mission Module"]
        FM["Fleet Module"]
    end
    subgraph DB["Single Database Instance"]
        SM[("schema: missions")]
        SF[("schema: fleet")]
    end
    MM --> SM
    FM --> SF
    MM -. "forbidden direct access" .-x SF
```

Separate schemas (or separate credentials per module) make boundary violations detectable and prepare for later extraction into separate databases.

#### 3.7 Benefits and Limitations

| Benefits | Limitations |
| --- | --- |
| Simple deployment and debugging (one process, one log stream) | A fault or memory leak in one module can affect the whole process |
| Fast in-process calls, no serialization | Whole application scales and releases together |
| Local ACID transactions across modules where needed | Single technology stack |
| Easy refactoring across module boundaries with compiler support | Boundary discipline depends on enforcement; without it, decays into a mud ball |
| Lower infrastructure and operations cost | Large teams may contend on a shared code base and release train |

---

### Part 4: Microservices in Depth

#### 4.1 Defining Traits

| Trait | Description |
| --- | --- |
| **Componentization via services** | Services are the unit of composition and replacement |
| **Organized around capabilities** | Vertical slices owning UI-to-data for a capability, often owned by one team |
| **Decentralized data** | Each service owns its persistence |
| **Smart endpoints, dumb pipes** | Logic in services; simple transport (HTTP, messaging) |
| **Independent deployment** | Release one service without redeploying others |
| **Design for failure** | Assume dependencies will fail; build resilience |
| **Infrastructure automation** | CI/CD, containers, orchestration are prerequisites |

#### 4.2 Reference Architecture for a Robot Fleet Platform

```mermaid
flowchart TD
    CLIENTS["Dashboards, Mobile Apps, ERP/MES"] --> GW["API Gateway"]
    GW --> MS["Mission Service"]
    GW --> FS["Fleet Service"]
    GW --> NS["Map Service"]
    GW --> IDS["Identity Service"]
    BUS[["Message Broker"]]
    MS <--> BUS
    FS <--> BUS
    TS["Telemetry Ingest Service"] <--> BUS
    US["Update Service"] <--> BUS
    MS --- MDB[("Missions DB")]
    FS --- FDB[("Fleet DB")]
    NS --- NDB[("Map Store")]
    TS --- TDB[("Time-Series DB")]
    EDGE["Edge Gateways / Robots"] <-->|MQTT or gRPC| BUS
```

#### 4.3 Communication Patterns

| Pattern | Description | Notes |
| --- | --- | --- |
| **Synchronous request/response** | REST or gRPC call | Simple, but creates temporal coupling and cascading failure risk |
| **Asynchronous messaging** | Events and commands via broker | Decouples in time; adds eventual consistency |
| **Streaming** | gRPC streams, MQTT topics | Telemetry and live updates |
| **Backend for Frontend (BFF)** | Gateway variant tailored per client type | Reduces chattiness for UIs |

#### 4.4 Data Consistency: Sagas

Distributed transactions across services are generally avoided. A **saga** coordinates a multi-service workflow using local transactions and compensating actions.

**Example: An orchestrated saga for assigning a mission**

```python
class SagaStepFailed(Exception):
    pass


class AssignMissionSaga:
    def __init__(self, fleet, maps, missions):
        self.fleet, self.maps, self.missions = fleet, maps, missions

    def run(self, mission_id):
        undo = []
        try:
            robot = self.fleet.reserve_robot(mission_id)
            undo.append(lambda: self.fleet.release_robot(robot))

            route = self.maps.compute_route(mission_id, robot)
            undo.append(lambda: self.maps.discard_route(route))

            self.missions.mark_assigned(mission_id, robot, route)
            return "ASSIGNED"
        except SagaStepFailed as exc:
            for step in reversed(undo):
                step()
            self.missions.mark_failed(mission_id, str(exc))
            return "FAILED"


class Fleet:
    def reserve_robot(self, m): print("robot reserved"); return "amr01"
    def release_robot(self, r): print("robot released")

class Maps:
    def compute_route(self, m, r): raise SagaStepFailed("no route available")
    def discard_route(self, route): print("route discarded")

class Missions:
    def mark_assigned(self, m, r, route): print("assigned")
    def mark_failed(self, m, why): print(f"mission failed: {why}")


print(AssignMissionSaga(Fleet(), Maps(), Missions()).run("m-7"))
```

**Output**

```text
robot reserved
robot released
mission failed: no route available
FAILED
```

#### 4.5 The Transactional Outbox

To publish an event reliably alongside a database update, write the event to an **outbox table** in the same local transaction; a separate relay publishes it to the broker. This avoids the "dual write" problem where the database commit succeeds but the message is lost (or the reverse).

**Example**

```python
import sqlite3
import json

db = sqlite3.connect(":memory:")
db.execute("CREATE TABLE missions (id TEXT PRIMARY KEY, state TEXT)")
db.execute("CREATE TABLE outbox (id INTEGER PRIMARY KEY AUTOINCREMENT, "
           "topic TEXT, payload TEXT, sent INTEGER DEFAULT 0)")


def complete_mission(mission_id):
    with db:  # single local transaction
        db.execute("INSERT OR REPLACE INTO missions VALUES (?, ?)",
                   (mission_id, "COMPLETED"))
        db.execute("INSERT INTO outbox (topic, payload) VALUES (?, ?)",
                   ("mission.completed", json.dumps({"id": mission_id})))


def relay(publish):
    rows = db.execute("SELECT id, topic, payload FROM outbox WHERE sent = 0").fetchall()
    for row_id, topic, payload in rows:
        publish(topic, payload)
        with db:
            db.execute("UPDATE outbox SET sent = 1 WHERE id = ?", (row_id,))


complete_mission("m-100")
relay(lambda topic, payload: print("published", topic, payload))
```

**Output**

```text
published mission.completed {"id": "m-100"}
```

Because a relay may publish and then fail before marking the row as sent, consumers should be idempotent (at-least-once delivery).

#### 4.6 Resilience Patterns

| Pattern | Purpose |
| --- | --- |
| **Timeouts** | Bound waiting on every remote call |
| **Retries with exponential backoff and jitter** | Recover from transient faults; only for idempotent operations |
| **Circuit breaker** | Stop calling a failing dependency temporarily |
| **Bulkhead** | Isolate resource pools per dependency |
| **Fallback / graceful degradation** | Serve reduced functionality when a dependency is down |
| **Rate limiting and load shedding** | Protect services from overload |
| **Health and readiness probes** | Let orchestrators route around unhealthy instances |

#### 4.7 Service Contract and Versioning

Each service publishes a versioned contract (OpenAPI, Protocol Buffers, AsyncAPI, or event schemas). Additive changes preserve compatibility; breaking changes require a new version served in parallel during migration. Consumer-driven contract tests verify that providers do not break their consumers.

```yaml
# Example: minimal service descriptor for a service catalog
service: mission-service
owner: team-orchestration
version: 1.4.2
api:
  type: openapi
  spec: ./openapi/mission-v1.yaml
events_published:
  - mission.assigned.v1
  - mission.completed.v1
events_consumed:
  - fleet.robot-status-changed.v1
slo:
  availability: "99.9% monthly"
  p99_latency_ms: 300
```

The SLO values above are illustrative; real objectives derive from business need and measurement.

#### 4.8 Deployment and Operations

| Concern | Typical Approach |
| --- | --- |
| Packaging | Container images per service |
| Orchestration | Kubernetes or a lighter orchestrator at the edge |
| Configuration | Externalized configuration and secrets management |
| Delivery | Per-service CI/CD pipelines, automated tests, progressive rollout (canary, blue-green) |
| Observability | Centralized logging, metrics, distributed tracing with propagated trace IDs |
| Service discovery | DNS or registry-based |
| Networking | API gateway, optionally a service mesh for mutual TLS, retries, and telemetry |

**Example: Kubernetes Deployment sketch**

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: mission-service
spec:
  replicas: 3
  selector:
    matchLabels: { app: mission-service }
  template:
    metadata:
      labels: { app: mission-service }
    spec:
      containers:
        - name: app
          image: registry.example.com/fleet/mission-service:1.4.2
          ports: [{ containerPort: 8080 }]
          readinessProbe:
            httpGet: { path: /ready, port: 8080 }
          livenessProbe:
            httpGet: { path: /health, port: 8080 }
          resources:
            requests: { cpu: "250m", memory: "256Mi" }
            limits: { cpu: "1", memory: "512Mi" }
```

Image names and resource values are placeholders.

---

### Part 5: Choosing Between Them

#### 5.1 Decision Factors

| Factor | Leans Toward Modular Monolith | Leans Toward Microservices |
| --- | --- | --- |
| Team size | Small to medium (one or a few teams) | Many teams needing autonomy |
| Domain clarity | Boundaries still being discovered | Boundaries stable and well understood |
| Operations maturity | Limited CI/CD, monitoring, and on-call capacity | Strong platform engineering and automation |
| Release cadence | Shared cadence acceptable | Need independent, frequent releases per capability |
| Scaling profile | Uniform | Highly uneven across capabilities |
| Transactional needs | Strong cross-capability consistency | Eventual consistency acceptable |
| Deployment target | Edge device or constrained environment | Cloud or well-provisioned cluster |
| Technology needs | Single stack suffices | Need different runtimes per capability |
| Fault-isolation needs | Moderate | High blast-radius concerns |

#### 5.2 Decision Flow

```mermaid
flowchart TD
    A["Start: new system or refactor"] --> B{"Domain boundaries well understood?"}
    B -- No --> MM["Modular monolith: refine boundaries cheaply"]
    B -- Yes --> C{"Many teams needing independent releases?"}
    C -- No --> D{"Very uneven scaling or runtime needs?"}
    D -- No --> MM
    D -- Yes --> E["Modular monolith plus selective extraction"]
    C -- Yes --> F{"Platform and operations maturity in place?"}
    F -- No --> G["Invest in platform first; stay modular"]
    F -- Yes --> MS["Microservices for the capabilities that need them"]
```

#### 5.3 Robotics-Specific Placement Guidance

| Software Area | Suggested Structure | Rationale |
| --- | --- | --- |
| Hard real-time servo control | Tightly co-located modules or dedicated RTOS task; not networked services | Bounded timing and jitter |
| Safety functions | Independent, certified channel or isolated partition | Independence and verification requirements |
| On-robot perception, planning, behavior | Modular composition (for example, composable nodes in few processes) | Latency, resource limits |
| Hardware drivers | Isolated modules or processes with narrow interfaces | Fault containment, replaceability |
| Edge gateway | Modular monolith or few services | Constrained hardware |
| Fleet, mission, telemetry, updates, analytics (cloud) | Microservices or modular monolith depending on scale and team structure | Elastic scaling, independent releases |
| ML training and inference pipelines | Separate services or jobs | Different resource and runtime needs |

```mermaid
flowchart LR
    subgraph Robot["On Robot"]
        RT["Real-Time Control Modules (co-located)"]
        SAFE["Safety Channel (independent)"]
        AUTO["Autonomy Modules (few processes)"]
    end
    subgraph EdgeSite["Site Edge"]
        EG["Edge Gateway (modular monolith)"]
    end
    subgraph CloudPlat["Cloud Platform"]
        SVC["Fleet, Mission, Telemetry, Update Microservices"]
    end
    AUTO <--> EG
    EG <--> SVC
    AUTO --> RT
    SAFE -.independent path.-> RT
```

---

### Part 6: Evolution Strategies

#### 6.1 Monolith First, Extract Later

Many practitioners recommend beginning with a well-structured (modular) monolith and extracting services when concrete pressure emerges, since early boundary mistakes are cheap to fix in-process and expensive to fix across services. [Inference: this is a widely cited heuristic, not a universal rule; teams with well-known domains and mature platforms may reasonably start with services.]

**Signals that a module is a candidate for extraction:**

- It needs to **scale** independently (for example, telemetry ingestion volume).
- It changes at a **different rate** and blocks or is blocked by others.
- It needs a **different runtime** (for example, GPU-accelerated inference).
- It needs **stronger fault isolation** from the rest.
- A dedicated **team** owns it and is slowed by the shared release process.

#### 6.2 The Strangler Fig Pattern

To migrate incrementally, place a routing layer in front of the existing system and gradually redirect functionality to new services until the old code can be removed.

```mermaid
flowchart LR
    CL["Clients"] --> FAC["Routing Facade / Gateway"]
    FAC -->|legacy routes| MONO["Existing Monolith"]
    FAC -->|migrated routes| NEW["Extracted Telemetry Service"]
    MONO -. "shrinks over time" .-> MONO
```

**Example: A routing facade**

```python
ROUTES = {
    "/telemetry": "new_telemetry_service",   # migrated
    # everything else still handled by the monolith
}


def route(path: str) -> str:
    for prefix, target in ROUTES.items():
        if path.startswith(prefix):
            return target
    return "legacy_monolith"


print(route("/telemetry/amr07"))
print(route("/missions/12"))
```

**Output**

```text
new_telemetry_service
legacy_monolith
```

#### 6.3 Extraction Procedure

1. Confirm the module has a **clean public API** and no back-door data access.
2. Give it **its own schema** and migrate reads and writes through the module API only.
3. Introduce an **interface implementation that is remote** (a client stub) behind the same API abstraction.
4. Deploy the module as a **separate service**, initially behind a feature flag or gateway route.
5. Add **timeouts, retries, and observability** to the new remote calls.
6. Run **old and new paths in parallel** (shadowing or canary) and compare results.
7. **Cut over** and remove the in-process implementation.

**Example: Swapping an in-process module for a remote client**

```python
import json
import urllib.request


class RemoteFleetClient(FleetApi):
    """Same interface as the in-process FleetService, now over HTTP."""

    def __init__(self, base_url, timeout_s=1.0):
        self._base, self._timeout = base_url, timeout_s

    def find_available_robot(self, min_battery):
        url = f"{self._base}/v1/robots/available?min_battery={min_battery}"
        with urllib.request.urlopen(url, timeout=self._timeout) as resp:
            body = json.loads(resp.read())
        if not body:
            return None
        return RobotSummary(body["robot_id"], True, body["battery_percent"])

    def reserve(self, robot_id, mission_id):
        req = urllib.request.Request(
            f"{self._base}/v1/robots/{robot_id}/reservations",
            data=json.dumps({"mission_id": mission_id}).encode(),
            headers={"Content-Type": "application/json",
                     "Idempotency-Key": f"{robot_id}:{mission_id}"},
            method="POST",
        )
        with urllib.request.urlopen(req, timeout=self._timeout) as resp:
            return resp.status == 200
```

Because `MissionPlanner` depends only on `FleetApi`, the composition root can inject `RemoteFleetClient` instead of `FleetService` without changes to the missions module. Note the new failure modes that now exist (timeouts, partial failure, duplicates), which the in-process version did not have.

---

### Part 7: Testing Strategies

| Test Level | Modular Monolith | Microservices |
| --- | --- | --- |
| **Unit** | Module internals with fakes for other modules' APIs | Service internals with fakes for remote dependencies |
| **Module / component** | Exercise a module through its public API | Exercise a service through its network API |
| **Contract** | Interface tests on module APIs | Consumer-driven contract tests between services |
| **Integration** | Whole app in one process, real database | Multiple services with test containers or environments |
| **End-to-end** | Single process, simulated robots | Distributed environment; fewer, higher-value tests |
| **Architecture** | Automated boundary checks in CI | Contract and dependency checks; forbidden call graphs |
| **Resilience** | Fault injection inside process | Network faults, service crashes, latency injection |
| **Performance** | Whole-application benchmarks | Per-service and end-to-end latency percentiles |

**Example: A shared contract test that runs against both implementations**

```python
def fleet_api_contract(make_fleet):
    fleet = make_fleet()
    robot = fleet.find_available_robot(min_battery=0.0)
    assert robot is None or robot.available is True
    if robot:
        assert fleet.reserve(robot.robot_id, "m-test") is True
        assert fleet.reserve(robot.robot_id, "m-other") is False  # already reserved
```

Running the same contract against `FleetService` and `RemoteFleetClient` (backed by a test server) helps ensure the extracted service remains behaviorally equivalent.

---

### Part 8: Observability and Operations

#### 8.1 What Changes When Moving to Microservices

| Concern | Modular Monolith | Microservices |
| --- | --- | --- |
| Debugging | Single process, stack traces, debugger | Distributed tracing, correlated logs |
| Logging | One stream | Aggregated from many services |
| Deployment | One artifact | Many pipelines, version compatibility matrix |
| Configuration | One configuration | Per-service configuration and secrets |
| Security | One trust boundary, internal calls trusted | Every call crosses a trust boundary; mutual authentication and authorization |
| Data reporting | Direct joins | Data replication, event streams, or query services |
| Cost | Lower infrastructure and staff overhead | Higher baseline cost for platform and tooling |

#### 8.2 Minimum Observability for Microservices

- **Correlation and trace IDs** propagated across all calls and messages.
- **RED metrics** per service: request rate, error rate, duration (latency percentiles).
- **Saturation metrics**: CPU, memory, queue depth, connection pools.
- **Structured logs** with service name, version, and trace ID.
- **Dashboards and alerts** tied to service-level objectives.

**Example: Propagating a trace ID**

```python
import uuid


def handle_request(headers):
    trace_id = headers.get("X-Trace-Id") or str(uuid.uuid4())
    log = lambda msg: print(f"[trace={trace_id}] {msg}")
    log("mission-service: received request")
    call_fleet_service(trace_id, log)


def call_fleet_service(trace_id, log):
    outgoing_headers = {"X-Trace-Id": trace_id}
    log(f"calling fleet-service with headers {outgoing_headers}")


handle_request({"X-Trace-Id": "abc-123"})
```

**Output**

```text
[trace=abc-123] mission-service: received request
[trace=abc-123] calling fleet-service with headers {'X-Trace-Id': 'abc-123'}
```

#### 8.3 Security Considerations

| Concern | Modular Monolith | Microservices |
| --- | --- | --- |
| Internal calls | In-process; authorization enforced at module APIs | Network calls need authentication (mutual TLS, tokens) |
| Attack surface | Smaller | Larger (many endpoints) |
| Secrets | Fewer | Many, need managed secret storage |
| Blast radius of compromise | Whole process | Limited to service and its credentials, if least privilege is applied |

---

### Part 9: Common Pitfalls and Antipatterns

**Microservices**

- **Distributed monolith**: services that share a database or must be deployed together, combining the costs of both styles.
- **Nanoservices**: over-fragmentation where per-service overhead exceeds benefit.
- **Chatty services**: many fine-grained synchronous calls per user request, causing latency and cascading failure.
- **Shared database integration**: multiple services reading and writing the same tables.
- **Missing platform investment**: adopting services without CI/CD, observability, and automation.
- **Synchronous call chains**: deep A-to-B-to-C-to-D chains where availability multiplies downward.
- **Ignoring data consistency**: assuming distributed transactions or immediate consistency.
- **Unversioned contracts**: breaking consumers with silent changes.
- **Cloud dependency for robot safety or basic operation**: robot cannot function when disconnected.

**Modular Monoliths**

- **Boundaries by convention only**: no automated enforcement, leading to erosion.
- **Shared database tables across modules**: hidden coupling that makes later extraction painful.
- **Leaky module APIs**: exposing internal entities or ORM objects instead of stable data contracts.
- **Oversized shared kernel**: a "common" module that everything depends on and that becomes a dumping ground.
- **Modules split by technical layer**: creating "controllers", "services", "repositories" modules instead of capability modules.
- **Assuming a monolith cannot scale**: it can often scale horizontally by running multiple replicas, though the whole unit scales together.

**Both**

- **Choosing for fashion rather than need**: adopting an architecture without a concrete driver.
- **Wrong boundaries**: cutting along technical rather than business or change lines.
- **Real-time and safety logic placed behind network calls**: violates timing and independence needs.

---

### Part 10: Design Checklist

- [ ] Boundaries derive from business capabilities or bounded contexts, not technical layers.
- [ ] Each module or service has a documented public contract and owner.
- [ ] No module or service accesses another's internal data store or tables.
- [ ] Boundaries are enforced automatically (architecture tests, build visibility rules, or contract tests).
- [ ] Interfaces are coarse-grained, serializable, and free of shared mutable objects.
- [ ] The decision between modular monolith and microservices is tied to explicit drivers (team scale, release cadence, scaling, isolation, runtime needs).
- [ ] For microservices: every remote call has timeouts, bounded retries, and idempotency handling.
- [ ] For microservices: sagas or outbox patterns handle cross-service consistency and reliable event publication.
- [ ] For microservices: tracing, metrics, logging, health probes, and deployment automation are in place before scaling out the number of services.
- [ ] Modules intended for possible extraction depend on abstractions that can be reimplemented as remote clients.
- [ ] Real-time control and safety functions remain co-located, deterministic, and independent of networked services.
- [ ] The robot remains safe and, where feasible, functional when disconnected from edge and cloud services.
- [ ] Contract, integration, and fault-injection tests run in CI for every boundary.
- [ ] Versioning and deprecation rules exist for every published interface and event.

---

### Conclusion

Microservices and modular monoliths are two points on a continuum of decomposition, united by the goal of managing complexity through well-defined boundaries. The modular monolith enforces those boundaries in code within a single deployable, offering simplicity, fast in-process communication, local transactions, and low operational cost. Microservices enforce them at the network and deployment level, offering independent releases, per-service scaling, technology diversity, and fault isolation, but at the price of distributed-systems complexity, eventual consistency, and heavy operational demands. The most important design decision is not the deployment topology but the quality of the boundaries: derived from the domain, owning their data, exposing stable contracts, and enforced automatically. In robotics and automation, real-time control, safety functions, and on-robot autonomy generally favor tight, co-located modularity, while fleet-level back-end capabilities can benefit from service decomposition when scale, team structure, and platform maturity justify it. A pragmatic path is to begin with a disciplined modular monolith, design module interfaces as if they could become remote, and extract services selectively when concrete pressures appear.

**Related Topics**

- Domain-Driven Design: bounded contexts, aggregates, and context mapping
- Event storming and domain discovery workshops
- Strangler fig migration and incremental modernization
- Saga, outbox, and event sourcing patterns for distributed consistency
- API gateways, service meshes, and BFF patterns
- Consumer-driven contract testing and schema registries
- Container orchestration and edge deployment for robot fleets
- Architecture fitness functions and automated boundary enforcement
- Conway's Law and team topologies
- Platform engineering and internal developer platforms