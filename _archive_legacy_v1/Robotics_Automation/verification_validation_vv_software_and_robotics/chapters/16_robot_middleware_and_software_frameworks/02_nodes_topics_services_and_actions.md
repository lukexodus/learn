## Nodes, Topics, Services, and Actions

### Overview

Nodes, topics, services, and actions are the four foundational communication primitives in ROS 2 (and, with some differences, ROS 1), each suited to a distinct interaction pattern: continuous data streaming, request-response queries, and long-running goal-oriented tasks. Choosing the correct primitive for a given interaction is a design decision with direct Verification & Validation (V&V) consequences, since each primitive has different failure semantics, timing guarantees, and testability characteristics.

### Nodes

A **node** is a single-purpose process responsible for one piece of robot functionality — a sensor driver, a controller, a planner. Nodes are the unit of modularity in a ROS-based system: each runs independently, with its own process isolation, and communicates with other nodes exclusively through the primitives described below rather than shared memory or global state.

**Key Points**

- Node isolation means a crash in one node does not necessarily crash others, but it does mean the system's correctness depends on how well other nodes detect and respond to a missing or unresponsive peer.
- A well-designed node has a single, clearly bounded responsibility, which simplifies both unit-level testing (mocking its inputs/outputs) and fault isolation during system-level diagnosis.

### Topics (Publish-Subscribe)

**Topics** implement a publish-subscribe pattern for continuous, asynchronous, many-to-many data streaming. A publisher node sends messages on a named topic without knowing who (if anyone) is subscribed; subscriber nodes receive messages without knowing who published them.

```mermaid
flowchart LR
    PUB1[Camera Node] -->|Publishes /image_raw| TOPIC((/image_raw Topic))
    TOPIC -->|Delivers| SUB1[Perception Node]
    TOPIC -->|Delivers| SUB2[Logging Node]
```

**Characteristics**

- **Many-to-many**: multiple publishers and multiple subscribers can share a single topic.
- **Asynchronous, no acknowledgment by default**: a publisher does not know whether any subscriber received a given message unless a Reliable QoS policy with acknowledgment semantics is configured.
- **Best fit for**: continuous sensor streams (LiDAR scans, camera frames), state estimates published at a fixed rate, and command velocities.

**V&V Focus**: Since topics have no built-in delivery confirmation at the application level, tests should explicitly verify message arrival rate and staleness (e.g., "has `/scan` published within the last N milliseconds?") rather than assuming a subscriber is always receiving fresh data.

### Services (Request-Response)

**Services** implement a synchronous request-response pattern: a client node sends a request and blocks (or asynchronously waits) for a single response from a server node.

```mermaid
flowchart LR
    CLIENT[Client Node] -->|Request: e.g. GetMap| SERVER[Map Server Node]
    SERVER -->|Response: Map Data| CLIENT
```

**Characteristics**

- **One-to-one**: a single client communicates with a single server per call.
- **Synchronous semantics**: the call is expected to complete quickly; services are not intended for long-running operations, since a blocked client cannot perform other work while waiting (unless using an async client pattern).
- **Best fit for**: quick, discrete queries or commands with a clear success/failure result — e.g., "reset odometry," "get current map," "trigger calibration."

**V&V Focus**: Because services block or await a bounded response, test plans must characterize worst-case response latency and explicitly verify server-side timeout/error handling — an unresponsive service server with no timeout on the client side can cause an indefinite hang in the calling node.

### Actions (Goal-Oriented, Long-Running Tasks)

**Actions** are built on top of topics and services to support long-running, preemptible tasks that require ongoing feedback and an explicit result, such as robot navigation or a multi-step manipulation sequence.

```mermaid
flowchart TD
    CLIENT[Action Client] -->|Goal Request| SERVER[Action Server]
    SERVER -->|Goal Accepted/Rejected| CLIENT
    SERVER -->|Periodic Feedback e.g. percent complete| CLIENT
    CLIENT -->|Optional Cancel Request| SERVER
    SERVER -->|Final Result| CLIENT
```

**Structure**: An action combines three communication channels internally:

- A **goal** service (client requests a goal; server accepts or rejects it).
- A **feedback** topic (server publishes ongoing progress while executing).
- A **result** service (server returns the final outcome once complete or canceled).

**Best fit for**: tasks with a duration measured in seconds to minutes, where the client needs interim status and the ability to cancel — e.g., "navigate to waypoint X," "execute grasp sequence."

**V&V Focus**: Action-based interactions require validating the full state machine — goal acceptance/rejection logic, feedback delivery during execution, correct behavior on client-initiated cancellation, and correct terminal result reporting (success, aborted, canceled) — since a state machine with an incorrectly handled transition (e.g., a cancel request ignored mid-execution) can leave the robot in an ambiguous or unsafe state.

### Comparative Summary

| Primitive | Pattern | Synchronicity | Cardinality | Typical Use Case | Key Failure Mode |
| --- | --- | --- | --- | --- | --- |
| Topic | Publish-Subscribe | Asynchronous | Many-to-many | Sensor streams, continuous state | Silent staleness, no delivery confirmation |
| Service | Request-Response | Synchronous (blocking or async-await) | One-to-one | Quick discrete queries/commands | Indefinite hang on unresponsive server |
| Action | Goal-Feedback-Result | Asynchronous, long-running | One-to-one (per goal) | Navigation, multi-step manipulation | Incorrect state transition (e.g., ignored cancel) |

### Choosing the Right Primitive

**Example**

Consider a mobile robot's "go to waypoint" capability:

- Implementing it as a **topic** (publishing a target pose) would provide no way to know when the robot arrives or whether the goal was rejected as unreachable — inappropriate for a task requiring completion tracking.
- Implementing it as a **service** would block the calling node for the entire duration of travel (potentially minutes), and provide no incremental feedback or ability to cancel mid-route.
- Implementing it as an **action** is the correct choice: the client receives goal acceptance, periodic progress feedback (e.g., remaining distance), the ability to cancel, and a definitive final result (reached, aborted, or canceled).

[Inference] Using a service for an inherently long-running operation is a common design anti-pattern that surfaces during V&V as client-side timeout failures or apparent "hangs," since services were not designed with cancellation or progress-reporting semantics in mind.

### V&V Considerations Across All Three Primitives

- **Message/interface contract testing**: verify that message, service, and action type definitions (field names, units, semantics) are consistent between all communicating nodes — a frequent integration bug source when nodes are developed independently.
- **Timeout and failure-path testing**: for services and actions, explicitly test behavior when the server is slow, unresponsive, or returns an error/rejection, not only the nominal success path.
- **QoS-aware topic testing**: since topics rely on configurable Quality of Service policies, verify that reliability and durability settings match expectations under network stress (dropped packets, high latency).
- **Action state machine coverage**: systematically test every valid state transition (goal accepted → feedback → result; goal accepted → cancel requested → canceled result; goal rejected) to ensure no transition is silently mishandled.

**Next Steps**

- ROS 2 Message, Service, and Action Interface Definition (.msg/.srv/.action files)
- Quality of Service (QoS) Policy Deep Dive for Topics
- Action Server State Machine Design and Testing
- Node Lifecycle Management and Managed Nodes
- Integration Testing Strategies for Multi-Node ROS 2 Systems