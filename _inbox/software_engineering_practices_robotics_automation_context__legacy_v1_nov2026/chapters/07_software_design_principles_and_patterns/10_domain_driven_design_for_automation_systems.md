## Domain Driven Design for Automation Systems


### Overview

**Domain-Driven Design (DDD)** is an approach to software design, introduced by Eric Evans in *Domain-Driven Design: Tackling Complexity in the Heart of Software*, in which the structure and vocabulary of the code are derived from a deep, shared model of the business or technical domain. DDD separates two concerns:

- **Strategic design:** how to carve a large problem into bounded areas of responsibility, align them with teams, and define how they relate.
- **Tactical design:** the building blocks (entities, value objects, aggregates, domain services, domain events, repositories, factories) used to express the model inside one area.

Automation systems (manufacturing cells, warehouse robotics, process control, fleet management, laboratory automation) are strong candidates for DDD because they combine rich domain rules (recipes, work orders, safety zones, tolerances, scheduling constraints), multiple specialist vocabularies (mechanical, electrical, controls, operations, quality), long-lived assets, and a hard boundary between deterministic real-time control and higher-level orchestration.

**Key Points**

- The **ubiquitous language** is the foundation: one precise vocabulary shared by domain experts and code.
- A **bounded context** limits where a model and its language apply; the same word (for example, "Job") can legitimately mean different things in different contexts.
- **Aggregates** define consistency boundaries; **domain events** communicate facts across those boundaries.
- Keep the **domain model free of infrastructure** (PLC protocols, fieldbus drivers, databases, message brokers) by using ports and adapters.
- DDD governs the *design of business and orchestration logic*. Hard real-time control loops and safety functions are typically implemented separately and should not depend on the domain layer's timing or availability.
- Examples use Python 3.10+ with type hints. Framework and library behavior varies by product and version.

### When DDD Fits and When It Does Not

| Situation | DDD Suitability | Reason |
| --- | --- | --- |
| Complex scheduling, recipe, or work-order rules | High | Rich business logic benefits from an explicit model |
| Multi-vendor cell orchestration and fleet management | High | Needs anti-corruption layers and clear boundaries |
| Manufacturing execution, traceability, quality workflows | High | Many invariants, audit needs, and events |
| Simple data logging or dashboarding | Low | Little domain logic; CRUD or pipeline design suffices |
| Hard real-time servo loops, safety PLC logic | Not applicable as the primary design tool | Governed by timing analysis, IEC 61131-3 / functional safety practices |
| Thin protocol gateways | Low | Translation only; use adapters |

[Inference] Investing in DDD is most justified in the "core domain," the part that differentiates the product or delivers the main business value, while supporting and generic subdomains can use simpler approaches or off-the-shelf components.

### Strategic Design

#### Ubiquitous Language

The ubiquitous language is a rigorously defined vocabulary used in conversation, documentation, tests, and code. Names in the code must match the terms domain experts use.

| Vague / Technical Term | Domain Term | Meaning |
| --- | --- | --- |
| `job` | **Work Order** | An authorized request to produce a quantity of a product |
| `task` | **Operation** | A step in a routing performed at a work center |
| `recipe` (overloaded) | **Process Recipe** vs. **Recipe Parameter Set** | Definition of a process vs. a concrete parameterization |
| `zone` | **Safety Zone** vs. **Storage Zone** | Different concepts, different contexts |
| `stop` | **Protective Stop** vs. **Pause** vs. **Abort** | Distinct behaviors with different recovery rules |

**Practice:** maintain a glossary per bounded context, and refactor code when the language evolves.

#### Subdomains

A **domain** is the problem space; **subdomains** partition it.

| Subdomain Type | Definition | Automation Example | Strategy |
| --- | --- | --- | --- |
| Core | Differentiating, complex, high-value | Adaptive pick planning, proprietary process optimization | Invest heavily; model carefully |
| Supporting | Necessary, specific to the business, not differentiating | Work order management, maintenance scheduling | Build simply or customize |
| Generic | Solved problem, common across industries | Authentication, notifications, time-series storage | Buy or use open source |

#### Bounded Contexts

A **bounded context** is an explicit boundary within which a particular model, and its ubiquitous language, is consistent. Boundaries commonly align with teams, deployment units, and data ownership.

```mermaid
flowchart TD
    subgraph PLAN[Production Planning Context]
        WO[Work Order]
        SCH[Schedule]
    end
    subgraph EXEC[Cell Execution Context]
        JOB[Job]
        STEP[Step Sequence]
    end
    subgraph EQUIP[Equipment Management Context]
        ASSET[Asset]
        MAINT[Maintenance Plan]
    end
    subgraph QUAL[Quality Context]
        INSP[Inspection Result]
        NC[Nonconformance]
    end
    subgraph SAFE[Safety Supervision Context]
        ZONE[Safety Zone]
        INTLK[Interlock State]
    end
    PLAN -->|releases work| EXEC
    EXEC -->|reports results| QUAL
    EXEC -->|reads status| EQUIP
    SAFE -->|constrains| EXEC
```

Note how the same real-world thing appears differently: the **Planning** context sees a `WorkOrder` with due dates and quantities; the **Execution** context sees a `Job` with a step sequence and live progress; the **Equipment** context sees an `Asset` with wear counters. Each context keeps only the attributes it needs.

#### Context Mapping

A **context map** documents how bounded contexts relate. Common relationship patterns:

| Pattern | Description | Automation Example |
| --- | --- | --- |
| Shared Kernel | Two contexts share a small, jointly owned model | Common `Pose` and `Unit` value types |
| Customer-Supplier | Downstream context depends on upstream; upstream considers downstream needs | Execution consumes released work from Planning |
| Conformist | Downstream adopts upstream model as-is | Adopting a vendor's fixed data model |
| Anti-Corruption Layer (ACL) | Downstream translates upstream model to protect its own | Wrapping a vendor robot SDK or a legacy MES |
| Open Host Service | Upstream publishes a stable protocol for many consumers | Fleet API used by several applications |
| Published Language | Well-documented shared exchange format | OpenAPI, Protocol Buffers, OPC UA information models |
| Separate Ways | No integration; contexts are independent | Unrelated back-office system |
| Partnership | Teams coordinate changes together | Tightly co-developed perception and planning contexts |

```mermaid
flowchart LR
    PLAN[Planning] -- "Customer-Supplier" --> EXEC[Cell Execution]
    EXEC -- "ACL" --> VENDOR[Vendor Robot SDK]
    EXEC -- "Published Language: events" --> QUAL[Quality]
    LEGACY[Legacy MES] -- "ACL" --> PLAN
    EXEC -. "Shared Kernel: Pose, Units" .- EQUIP[Equipment]
```

### Tactical Design

#### Building Blocks Overview

| Building Block | Identity | Mutability | Purpose |
| --- | --- | --- | --- |
| Value Object | By attributes | Immutable | Describe a measurement or concept (Pose, Speed, Tolerance) |
| Entity | By unique ID | Mutable over time | Thing with a lifecycle (Robot, WorkOrder) |
| Aggregate | Root entity's ID | Changed only via root | Consistency and transaction boundary |
| Domain Service | Stateless | n/a | Domain logic that fits no single entity |
| Domain Event | By occurrence | Immutable | Fact that something meaningful happened |
| Repository | n/a | n/a | Collection-like access to aggregates |
| Factory | n/a | n/a | Complex creation logic |
| Application Service | n/a | n/a | Orchestrates use cases; contains no business rules |

#### Value Objects

Value objects are immutable, compared by value, and validate themselves at construction. They are especially effective for eliminating unit and frame ambiguity.

```python
from __future__ import annotations
from dataclasses import dataclass
import math

@dataclass(frozen=True)
class Speed:
    """Meters per second; non-negative."""
    m_per_s: float

    def __post_init__(self) -> None:
        if math.isnan(self.m_per_s) or self.m_per_s < 0.0:
            raise ValueError(f"invalid speed: {self.m_per_s}")

    def capped_at(self, limit: "Speed") -> "Speed":
        return Speed(min(self.m_per_s, limit.m_per_s))

@dataclass(frozen=True)
class Position:
    """Meters in the named frame."""
    x_m: float
    y_m: float
    z_m: float
    frame: str = "cell_base"

    def distance_to(self, other: "Position") -> float:
        if self.frame != other.frame:
            raise ValueError(f"frame mismatch: {self.frame} vs {other.frame}")
        return math.dist((self.x_m, self.y_m, self.z_m),
                         (other.x_m, other.y_m, other.z_m))

@dataclass(frozen=True)
class Tolerance:
    plus_mm: float
    minus_mm: float

    def accepts(self, nominal_mm: float, measured_mm: float) -> bool:
        return nominal_mm - self.minus_mm <= measured_mm <= nominal_mm + self.plus_mm

print(Speed(1.5).capped_at(Speed(1.0)))
print(Tolerance(0.05, 0.05).accepts(10.0, 10.03))
```

**Output**

```plaintext
Speed(m_per_s=1.0)
True
```

#### Entities

An entity has a stable identity that persists as its attributes change.

```python
from dataclasses import dataclass, field
from enum import Enum, auto
from uuid import UUID, uuid4

class RobotStatus(Enum):
    OFFLINE = auto()
    IDLE = auto()
    BUSY = auto()
    FAULTED = auto()

@dataclass
class Robot:
    id: UUID = field(default_factory=uuid4)
    name: str = "robot"
    status: RobotStatus = RobotStatus.OFFLINE

    def __eq__(self, other: object) -> bool:
        return isinstance(other, Robot) and self.id == other.id   # identity equality

    def __hash__(self) -> int:
        return hash(self.id)
```

#### Aggregates

An **aggregate** is a cluster of entities and value objects treated as one unit for data changes. One entity is the **aggregate root**; outside code holds references only to the root and modifies internals only through root methods, which enforce **invariants**.

**Aggregate design rules of thumb**

- Protect true invariants inside one aggregate; keep aggregates small.
- Reference other aggregates **by ID**, not by object reference.
- One transaction modifies one aggregate; use domain events and eventual consistency across aggregates.
- Size aggregates around consistency requirements, not around data relationships.

```mermaid
classDiagram
    class WorkOrder {
        \<\<Aggregate Root\>\>
        +WorkOrderId id
        +ProductId product
        +int quantity_ordered
        +int quantity_completed
        +WorkOrderStatus status
        +release()
        +record_completion(n)
        +cancel(reason)
    }
    class Operation {
        \<\<Entity\>\>
        +OperationId id
        +WorkCenterId work_center
        +OperationStatus status
    }
    class Quantity {
        \<\<Value Object\>\>
        +int value
    }
    WorkOrder "1" *-- "many" Operation
    WorkOrder --> Quantity
```

```python
from __future__ import annotations
from dataclasses import dataclass, field
from enum import Enum, auto
from typing import Protocol
from uuid import UUID, uuid4

class WorkOrderStatus(Enum):
    DRAFT = auto()
    RELEASED = auto()
    IN_PROGRESS = auto()
    COMPLETED = auto()
    CANCELLED = auto()

class DomainError(Exception):
    """Violation of a business rule (an expected, handleable failure)."""

# ---- Domain events (immutable facts, past-tense names) ----
@dataclass(frozen=True)
class WorkOrderReleased:
    work_order_id: UUID

@dataclass(frozen=True)
class WorkOrderCompleted:
    work_order_id: UUID
    quantity: int

class WorkOrder:
    """Aggregate root. Invariants:
       - 0 <= completed <= ordered
       - cannot change once COMPLETED or CANCELLED
       - can be released only from DRAFT
    """
    def __init__(self, product_id: str, quantity_ordered: int) -> None:
        if quantity_ordered <= 0:
            raise DomainError("quantity must be positive")
        self.id: UUID = uuid4()
        self.product_id = product_id
        self._ordered = quantity_ordered
        self._completed = 0
        self._status = WorkOrderStatus.DRAFT
        self._events: list[object] = []

    @property
    def status(self) -> WorkOrderStatus:
        return self._status

    @property
    def completed(self) -> int:
        return self._completed

    def release(self) -> None:
        if self._status is not WorkOrderStatus.DRAFT:
            raise DomainError(f"cannot release from {self._status.name}")
        self._status = WorkOrderStatus.RELEASED
        self._events.append(WorkOrderReleased(self.id))

    def record_completion(self, n: int) -> None:
        if self._status not in (WorkOrderStatus.RELEASED, WorkOrderStatus.IN_PROGRESS):
            raise DomainError(f"cannot record output in {self._status.name}")
        if n <= 0:
            raise DomainError("completed quantity must be positive")
        if self._completed + n > self._ordered:
            raise DomainError("completion would exceed ordered quantity")
        self._completed += n
        self._status = WorkOrderStatus.IN_PROGRESS
        if self._completed == self._ordered:
            self._status = WorkOrderStatus.COMPLETED
            self._events.append(WorkOrderCompleted(self.id, self._completed))

    def cancel(self, reason: str) -> None:
        if self._status in (WorkOrderStatus.COMPLETED, WorkOrderStatus.CANCELLED):
            raise DomainError(f"cannot cancel from {self._status.name}")
        self._status = WorkOrderStatus.CANCELLED

    def pull_events(self) -> list[object]:
        events, self._events = self._events, []
        return events

wo = WorkOrder("gearbox-A", quantity_ordered=3)
wo.release()
wo.record_completion(2)
wo.record_completion(1)
print(wo.status.name, [type(e).__name__ for e in wo.pull_events()])
try:
    wo.record_completion(1)
except DomainError as e:
    print("DomainError:", e)
```

**Output**

```plaintext
COMPLETED ['WorkOrderReleased', 'WorkOrderCompleted']
DomainError: cannot record output in COMPLETED
```

The invariants live inside the aggregate; no caller can move the work order into an invalid state.

#### Domain Events

A **domain event** records something that happened that domain experts care about, named in the past tense (`PartInspected`, `GripperFaulted`, `WorkOrderReleased`). Events decouple aggregates and contexts, feed audit trails, and drive reactive workflows.

| Event Category | Example | Consumers |
| --- | --- | --- |
| Business fact | `WorkOrderCompleted` | Planning, Quality, ERP integration |
| Equipment fact | `RobotFaulted` | Maintenance, Scheduler |
| Quality fact | `PartRejected` | Traceability, Nonconformance workflow |
| Integration event | `CellStatusChanged` (published across contexts) | Dashboards, fleet services |

**Domain event vs. integration event:** domain events are internal to a context; integration events are deliberately shaped, versioned contracts published to other contexts. Do not leak internal model structure through them.

```python
from collections import defaultdict
from typing import Callable, Type

class EventBus:
    def __init__(self) -> None:
        self._handlers: dict[type, list[Callable[[object], None]]] = defaultdict(list)

    def subscribe(self, event_type: Type, handler: Callable[[object], None]) -> None:
        self._handlers[event_type].append(handler)

    def publish(self, event: object) -> None:
        for handler in self._handlers[type(event)]:
            handler(event)

bus = EventBus()
bus.subscribe(WorkOrderCompleted, lambda e: print(f"Notify ERP: order {e.work_order_id} done ({e.quantity})"))
for ev in wo.pull_events():
    bus.publish(ev)
```

#### Repositories

A **repository** presents aggregates as an in-memory collection, hiding persistence details. The interface belongs to the domain; the implementation belongs to infrastructure.

```python
from abc import ABC, abstractmethod
from uuid import UUID

class WorkOrderRepository(ABC):
    @abstractmethod
    def get(self, work_order_id: UUID) -> WorkOrder: ...
    @abstractmethod
    def add(self, work_order: WorkOrder) -> None: ...
    @abstractmethod
    def save(self, work_order: WorkOrder) -> None: ...

class InMemoryWorkOrderRepository(WorkOrderRepository):
    def __init__(self) -> None:
        self._items: dict[UUID, WorkOrder] = {}
    def get(self, work_order_id: UUID) -> WorkOrder:
        return self._items[work_order_id]
    def add(self, work_order: WorkOrder) -> None:
        self._items[work_order.id] = work_order
    def save(self, work_order: WorkOrder) -> None:
        self._items[work_order.id] = work_order
```

The in-memory implementation doubles as a fast test fake; production implementations may use a relational database, document store, or event store.

#### Domain Services

Use a **domain service** when a business operation involves several aggregates or does not naturally belong to one entity. It is stateless and named in domain terms.

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class Capability:
    max_payload_kg: float
    reach_m: float

@dataclass(frozen=True)
class PickRequirement:
    payload_kg: float
    distance_m: float

class RobotAssignmentService:
    """Chooses the least-loaded robot that can satisfy a requirement."""
    def choose(self, candidates: list[tuple[str, Capability, int]],
               req: PickRequirement) -> str:
        eligible = [
            (name, load) for name, cap, load in candidates
            if cap.max_payload_kg >= req.payload_kg and cap.reach_m >= req.distance_m
        ]
        if not eligible:
            raise DomainError("no robot satisfies the pick requirement")
        return min(eligible, key=lambda item: item[1])[0]

svc = RobotAssignmentService()
fleet = [("R1", Capability(5.0, 1.2), 3), ("R2", Capability(10.0, 1.5), 1)]
print(svc.choose(fleet, PickRequirement(payload_kg=4.0, distance_m=1.0)))
```

**Output**

```plaintext
R2
```

#### Application Services

An **application service** coordinates a use case: load aggregates, invoke domain behavior, persist, publish events. It contains no business rules and manages transactions and authorization.

```python
class ReleaseWorkOrder:
    def __init__(self, repo: WorkOrderRepository, bus: EventBus) -> None:
        self._repo, self._bus = repo, bus

    def __call__(self, work_order_id: UUID) -> None:
        wo = self._repo.get(work_order_id)     # load
        wo.release()                           # domain behavior
        self._repo.save(wo)                    # persist
        for event in wo.pull_events():         # publish after successful save
            self._bus.publish(event)

repo = InMemoryWorkOrderRepository()
order = WorkOrder("bracket-7", 10)
repo.add(order)
ReleaseWorkOrder(repo, bus)(order.id)
print(repo.get(order.id).status.name)
```

**Output**

```plaintext
RELEASED
```

#### Factories

Use a factory when construction is complex or must enforce invariants that span multiple objects, for example building a validated `ProcessRecipe` from a vendor file format.

### Layered and Hexagonal Architecture

```mermaid
flowchart TD
    subgraph INFRA[Infrastructure / Adapters]
        OPC[OPC UA Adapter]
        ROS[ROS 2 Adapter]
        DB[(Database Adapter)]
        API[REST / gRPC API]
    end
    subgraph APP[Application Layer]
        UC[Use Cases / Application Services]
    end
    subgraph DOM[Domain Layer]
        AGG[Aggregates, Entities, Value Objects]
        DS[Domain Services]
        EV[Domain Events]
        PORTS[Ports: repository and gateway interfaces]
    end
    API --> UC
    UC --> AGG
    UC --> DS
    AGG --> EV
    UC --> PORTS
    OPC -. implements .-> PORTS
    ROS -. implements .-> PORTS
    DB -. implements .-> PORTS
```

The **dependency rule**: source-code dependencies point inward. The domain layer imports nothing from infrastructure. Adapters implement domain-defined ports (an application of the Dependency Inversion Principle, which states that high-level policy should depend on abstractions, not on low-level details).

| Layer | Contents | May Depend On |
| --- | --- | --- |
| Domain | Entities, value objects, aggregates, domain services, events, port interfaces | Nothing outside itself |
| Application | Use cases, transaction and authorization coordination | Domain |
| Infrastructure | PLC/OPC UA/ROS adapters, databases, brokers, HTTP servers | Domain and application (implements ports) |

### Anti-Corruption Layer for Equipment Integration

Vendor SDKs and legacy systems have their own models, naming, and quirks. An **ACL** translates between them and your model so that foreign concepts do not spread through the domain.

```python
from abc import ABC, abstractmethod
from dataclasses import dataclass

# ---- Domain-owned port (ubiquitous language) ----
@dataclass(frozen=True)
class GripResult:
    succeeded: bool
    holding_part: bool

class GripperPort(ABC):
    @abstractmethod
    def grip(self, force_n: float) -> GripResult: ...

# ---- Foreign vendor SDK (illustrative; cryptic model we do not control) ----
class VendorGripperSDK:
    def cmd(self, code: int, arg: int) -> dict:
        # code 7 = close, arg = force in tenths of newtons; returns status word
        return {"ST": 0x03, "ERR": 0}

# ---- ACL adapter translating between the two models ----
class VendorGripperAdapter(GripperPort):
    _CLOSE = 7
    _ST_MOVING_DONE = 0x01
    _ST_PART_DETECTED = 0x02

    def __init__(self, sdk: VendorGripperSDK) -> None:
        self._sdk = sdk

    def grip(self, force_n: float) -> GripResult:
        raw = self._sdk.cmd(self._CLOSE, int(round(force_n * 10)))
        ok = raw["ERR"] == 0 and bool(raw["ST"] & self._ST_MOVING_DONE)
        holding = bool(raw["ST"] & self._ST_PART_DETECTED)
        return GripResult(succeeded=ok, holding_part=holding)

print(VendorGripperAdapter(VendorGripperSDK()).grip(20.0))
```

**Output**

```plaintext
GripResult(succeeded=True, holding_part=True)
```

The status-word bit layout, force units, and command codes are confined to the adapter. Replacing the vendor changes one class, not the domain.

### Modeling Behavior: State, Sagas, and Policies

#### Lifecycles as State Machines

Many automation entities have explicit lifecycles (work order, robot session, batch, calibration). Represent legal transitions inside the aggregate (as in `WorkOrder` above) rather than in scattered `if` statements across services.

```mermaid
stateDiagram-v2
    [*] --> Draft
    Draft --> Released: release()
    Released --> InProgress: record_completion()
    InProgress --> InProgress: record_completion()
    InProgress --> Completed: quantity reached
    Draft --> Cancelled: cancel()
    Released --> Cancelled: cancel()
    InProgress --> Cancelled: cancel()
    Completed --> [*]
    Cancelled --> [*]
```

#### Process Managers and Sagas

Workflows that span multiple aggregates or contexts, with no single transaction, are coordinated by a **process manager** (also called a saga). It reacts to events, issues commands, and defines **compensating actions** for failures.

```mermaid
sequenceDiagram
    participant PM as Batch Process Manager
    participant PLAN as Planning
    participant EXEC as Cell Execution
    participant QUAL as Quality
    PLAN->>PM: WorkOrderReleased
    PM->>EXEC: StartJob
    EXEC-->>PM: JobCompleted
    PM->>QUAL: RequestInspection
    alt inspection passes
        QUAL-->>PM: InspectionPassed
        PM->>PLAN: ConfirmCompletion
    else inspection fails
        QUAL-->>PM: InspectionFailed
        PM->>EXEC: ScheduleRework
    end
```

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class InspectionPassed:
    job_id: str

@dataclass(frozen=True)
class InspectionFailed:
    job_id: str
    reason: str

class ReworkPolicy:
    """Domain policy: 'when inspection fails, schedule rework up to N times'."""
    def __init__(self, max_attempts: int) -> None:
        self._max = max_attempts
        self._attempts: dict[str, int] = {}

    def on_failed(self, event: InspectionFailed) -> str:
        n = self._attempts.get(event.job_id, 0) + 1
        self._attempts[event.job_id] = n
        return "schedule_rework" if n <= self._max else "quarantine_and_alert"

policy = ReworkPolicy(max_attempts=2)
for _ in range(3):
    print(policy.on_failed(InspectionFailed("J1", "burr")))
```

**Output**

```plaintext
schedule_rework
schedule_rework
quarantine_and_alert
```

### Integrating DDD with Real-Time Control and Safety

Automation adds a constraint most enterprise domains lack: some behavior must be deterministic, low-latency, and safe regardless of software above it.

```mermaid
flowchart TD
    subgraph HL[Domain / Orchestration: non-real-time]
        D[Domain Model + Application Services]
    end
    subgraph MID[Supervisory Interface]
        P[Ports and Adapters: OPC UA, ROS 2, fieldbus gateway]
    end
    subgraph RT[Real-Time Control]
        C[Motion control, PLC scan cycle]
    end
    subgraph SF[Safety Function]
        S[Safety PLC, e-stop circuits, light curtains]
    end
    D -->|commands with intent and limits| P
    P --> C
    C -->|status, events| P
    P -->|events| D
    S -. independent authority .-> C
```

**Guidelines**

- The domain layer expresses **intent** (a `Job` to run, a `Recipe` to apply); the real-time layer executes it.
- Domain-level safety concepts (for example, a `SafetyZone` value object and rules about which robots may enter) support planning and validation, but they do **not** replace certified safety functions. [Inference] Functional safety standards generally require safety functions to be independent of general-purpose orchestration software; consult the applicable standards and a qualified safety engineer.
- Treat commands to the equipment layer as **requests that can be refused or fail**; model the responses (acknowledged, rejected, timed out) explicitly as events or results.
- Keep the domain model deterministic and clock-injected so it can be tested in simulation. Use time as an injected dependency, not a global call.
- Model **telemetry** (high-rate, low-semantic-value) separately from **domain events** (low-rate, business-meaningful). Streaming every sensor sample through the domain model is usually inappropriate.

### Event Sourcing and CQRS in Automation

| Concept | Description | Automation Benefit | Caution |
| --- | --- | --- | --- |
| Event Sourcing | Persist the sequence of domain events as the source of truth; rebuild state by replaying | Complete audit trail, traceability, time travel debugging, replay in simulation | Event schema evolution, snapshotting, replay cost |
| CQRS (Command Query Responsibility Segregation) | Separate write model (commands) from read models (queries/projections) | Fast dashboards and reports without burdening the write model | Eventual consistency, added moving parts |

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class ItemProduced:
    count: int

@dataclass(frozen=True)
class ItemRejected:
    count: int

def project_yield(events: list[object]) -> float:
    """Read-model projection computed by replaying events."""
    produced = sum(e.count for e in events if isinstance(e, ItemProduced))
    rejected = sum(e.count for e in events if isinstance(e, ItemRejected))
    return 0.0 if produced == 0 else (produced - rejected) / produced

print(project_yield([ItemProduced(100), ItemRejected(4), ItemProduced(50), ItemRejected(1)]))
```

**Output**

```plaintext
0.9666666666666667
```

[Inference] Event sourcing is a strong fit where traceability is a regulatory or contractual requirement, but it is not required for DDD and adds complexity; adopt it deliberately for specific aggregates rather than system-wide.

### Interoperability with Industry Standards

DDD complements, and does not replace, industry information models. Map external standards into bounded contexts through published languages and ACLs.

| Standard / Technology | Role | DDD Placement |
| --- | --- | --- |
| OPC UA | Information modeling and communication for industrial equipment | Adapter and published language at the equipment boundary |
| ISA-95 / IEC 62264 | Enterprise-control system integration model (levels, activity models) | Source of vocabulary for Planning, Execution, and Quality contexts |
| ISA-88 / IEC 61512 | Batch control (recipes, procedures, phases) | Vocabulary for Process Recipe and Batch aggregates |
| PackML | State model for packaging machines | Reference for machine lifecycle state machines |
| ROS 2 | Robotics middleware (topics, services, actions) | Infrastructure adapter; domain stays middleware-agnostic |
| MQTT / Sparkplug | Lightweight telemetry transport | Integration event transport |
| IEC 61131-3 | PLC programming languages | Implementation of real-time logic, outside the domain layer |

Use the standards' terminology to seed the ubiquitous language where it fits the team's domain experts, but avoid importing entire standard data models into the core domain when only a subset is needed.

### Discovering the Model

| Technique | Purpose | Output |
| --- | --- | --- |
| Event Storming | Collaborative workshop where experts and developers map domain events on a timeline | Events, commands, aggregates, hot spots, context boundaries |
| Domain Storytelling | Narrated pictographic scenarios of work | Shared understanding of actors, activities, work objects |
| Context Mapping workshop | Draw relationships among contexts and teams | Context map with integration patterns |
| Glossary building | Define terms with experts | Ubiquitous language per context |
| Example Mapping / BDD | Concrete scenarios to specify rules | Executable specifications |

```mermaid
flowchart LR
    A[Orange: Domain Events on a timeline] --> B[Blue: Commands that trigger them]
    B --> C[Yellow: Actors and roles]
    C --> D[Pink: Aggregates that handle commands]
    D --> E[Purple: Policies: when X then Y]
    E --> F[Draw bounded context boundaries]
```

An example event-storm fragment for a machine-tending cell:

```plaintext
Command: ReleaseWorkOrder        -> Aggregate: WorkOrder    -> Event: WorkOrderReleased
Policy: When WorkOrderReleased then ScheduleJob
Command: StartJob                -> Aggregate: Job          -> Event: JobStarted
Event: PartLoaded  ->  Event: MachiningCompleted  ->  Command: RequestInspection
Command: RecordInspection        -> Aggregate: Inspection   -> Event: PartAccepted | PartRejected
Policy: When PartRejected then RaiseNonconformance
Hot spot: Who decides between rework and scrap? (unresolved with quality team)
```

### Testing in a DDD Automation System

| Test Level | Target | Technique |
| --- | --- | --- |
| Domain unit tests | Aggregates, value objects, domain services | Pure in-memory tests; no I/O; given/when/then on behavior and events |
| Application tests | Use cases | In-memory repositories and fake ports |
| Contract tests | Adapters against ports and vendor behavior | Shared suite run against each port implementation |
| Integration tests | Adapters against real or simulated equipment | Simulator, OPC UA test server, hardware-in-the-loop |
| Scenario tests | Cross-context flows | Event-driven tests replaying recorded event streams |

```python
import unittest

class TestWorkOrder(unittest.TestCase):
    def test_cannot_exceed_ordered_quantity(self):
        wo = WorkOrder("p", 2)
        wo.release()
        wo.record_completion(2)
        with self.assertRaises(DomainError):
            wo.record_completion(1)

    def test_completion_emits_event(self):
        wo = WorkOrder("p", 1)
        wo.release()
        wo.record_completion(1)
        events = wo.pull_events()
        self.assertTrue(any(isinstance(e, WorkOrderCompleted) for e in events))

class TestGripperContract(unittest.TestCase):
    """Any GripperPort implementation must pass the same behavioral tests."""
    def make_port(self) -> GripperPort:
        return VendorGripperAdapter(VendorGripperSDK())

    def test_successful_grip_reports_part(self):
        self.assertTrue(self.make_port().grip(10.0).holding_part)
```

### Evolving the Model

- **Refactor toward deeper insight:** when experts describe behavior the code cannot express, revise the model and rename accordingly.
- **Version integration events** using the same practices as any public contract: additive changes where possible, explicit versions for breaking changes, and a published deprecation policy.
- **Split or merge contexts** when language diverges within one model or when two models are constantly synchronized; use the context map to track the decision.
- **Track ownership:** each bounded context has an owning team responsible for its language, model, and published contracts.

### Common Pitfalls

- **Anemic domain model:** entities that are only data holders, with all rules in service classes. The invariants then become unenforced conventions.
- **Model shaped by the equipment or database:** letting a PLC tag list or table schema dictate class structure instead of domain concepts.
- **One giant bounded context:** a single "Robot" or "Machine" model serving planning, control, maintenance, and quality leads to bloated, conflicting definitions.
- **Oversized aggregates:** loading an entire cell or plant as one aggregate causes contention and slow transactions; split around true invariants.
- **Cross-aggregate transactions:** modifying several aggregates atomically; prefer domain events and eventual consistency, with compensating actions.
- **Leaking infrastructure into the domain:** importing fieldbus libraries, ROS message types, or ORM classes into entities.
- **Treating the domain layer as a real-time or safety layer:** domain code running on general-purpose schedulers cannot provide deterministic timing or certified safety.
- **Ignoring failure semantics:** modeling equipment commands as always succeeding; physical actions time out, are refused, or partially complete.
- **Event flooding:** publishing every sensor sample as a domain event; separate telemetry from meaningful domain facts.
- **Applying full tactical DDD to trivial subdomains:** the ceremony outweighs the benefit; use simple CRUD or generic components for supporting and generic areas.
- **Skipping the language work:** adopting the patterns (repositories, aggregates) without a shared vocabulary yields structure without insight.
- **Exposing internal models across contexts:** consumers coupled to another context's internals break whenever it evolves; publish a stable integration contract.

### Design Checklist

| Area | Question |
| --- | --- |
| Language | Do code names match the terms domain experts use, per context? |
| Subdomains | Which subdomains are core, supporting, and generic, and is investment aligned? |
| Boundaries | Does each bounded context have an owner, a glossary, and explicit relationships on a context map? |
| Aggregates | Is each aggregate small, protecting real invariants, referencing others by ID? |
| Value objects | Are units, frames, and ranges captured in immutable, self-validating types? |
| Events | Are domain events past-tense facts, and are integration events versioned contracts? |
| Purity | Does the domain layer import nothing from infrastructure? |
| Anti-corruption | Are vendor SDKs, legacy systems, and standards wrapped behind ports and adapters? |
| Control boundary | Are real-time control and certified safety functions separate from the domain layer? |
| Failure | Are refused, failed, and timed-out equipment commands modeled explicitly? |
| Workflows | Are cross-aggregate processes handled by process managers with compensations? |
| Testing | Can domain rules be tested without hardware, databases, or a broker? |
| Evolution | Is there a process for refining the model and versioning cross-context contracts? |

**Conclusion**

Domain-Driven Design gives automation software a disciplined way to manage business and orchestration complexity: strategic design divides the problem into bounded contexts with explicit relationships and a shared ubiquitous language, while tactical design encodes rules in value objects, aggregates, domain events, and services that remain independent of hardware and middleware. Anti-corruption layers and ports-and-adapters architecture isolate vendor SDKs, legacy systems, and industry standards from the core model. In automation specifically, the model must respect the boundary with deterministic real-time control and independent safety functions, treat equipment interaction as fallible, and keep high-rate telemetry separate from meaningful domain events. Applied selectively to the core domain and validated through event storming, contract tests, and simulation, DDD yields systems whose code reflects how the plant actually works and can evolve as that understanding deepens.

**Related Topics**

- Event Storming and Domain Storytelling Workshops
- Hexagonal (Ports and Adapters) and Clean Architecture
- Event Sourcing, CQRS, and Event Stores
- Saga and Process Manager Patterns
- Anti-Corruption Layer and Integration Patterns
- ISA-95, ISA-88, and PackML Modeling Standards
- OPC UA Information Modeling
- Microservices Boundaries and Team Topologies
- Behavior-Driven Development and Executable Specifications
- Dependency Injection and Inversion of Control
- Functional Safety Standards and Software Architecture for Safety Systems
- Digital Twin Architecture