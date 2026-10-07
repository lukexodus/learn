## Publish-Subscribe and Service-Oriented Patterns

### Overview

Publish-subscribe and service-oriented patterns are the two dominant communication paradigms used to connect components in a robotic software system, corresponding to the "connector" concept introduced in general component-based design principles. They address fundamentally different interaction needs: publish-subscribe supports asynchronous, decoupled, often-continuous data streaming (sensor readings, state broadcasts) where publishers and subscribers need not know of each other's existence, while service-oriented (request-response) patterns support synchronous or semi-synchronous, on-demand invocation where a caller needs a specific result back before proceeding. Nearly every robotic middleware framework (ROS/ROS 2, DDS-based systems, and similar) is architected around some combination of these two patterns, plus a third hybrid pattern—action/goal-based interaction—layered on top for long-running tasks.

**Key Points**

- Publish-subscribe decouples producers and consumers in space, time, and synchronization; suited to continuous or event-driven data
- Service-oriented (request-response) patterns provide synchronous, on-demand computation with a guaranteed reply
- Action/goal-based patterns extend request-response with asynchronous feedback and cancellation, suited to long-running tasks
- Pattern choice should follow the nature of the interaction (continuous stream vs. one-off computation vs. long-running task), not be applied uniformly by convention

### Publish-Subscribe Pattern

**Structure**

Publishers emit messages to a named channel (commonly called a topic) without addressing any specific recipient. Subscribers register interest in a topic and receive every message published to it, without needing to know which component(s) are publishing. A broker or middleware layer (which may be centralized, as in a traditional message broker, or fully decentralized, as in many DDS-based implementations using peer-to-peer discovery) handles message routing between publishers and subscribers.

```mermaid
graph LR
    P1["Publisher: LiDAR Driver (svg_diagram)"] -->|/scan topic| T["Topic: /scan"]
    T --> S1["Subscriber: Obstacle Detector"]
    T --> S2["Subscriber: SLAM Component"]
    T --> S3["Subscriber: Logging Component"]
```

**Key Properties**

- **Spatial decoupling**: Publishers and subscribers do not hold direct references to each other, only to the shared topic name
- **Temporal decoupling**: Publishers and subscribers need not be active simultaneously in some implementations (depending on whether the middleware supports message persistence/queuing); in typical real-time robotics middleware, however, both are usually expected to be concurrently active, with only the most recent or a bounded history of messages retained
- **Multiplicity**: A topic can have zero, one, or many publishers and zero, one, or many subscribers, without any of them needing reconfiguration when the count changes
- **Quality-of-service (QoS) configurability**: Many robotics-oriented publish-subscribe implementations (particularly DDS-based systems) expose configurable QoS parameters per topic—reliability (best-effort vs. guaranteed delivery), history depth (how many past messages a late-joining subscriber receives), and delivery deadline constraints

**Appropriate Use Cases in Robotics**

- Continuous sensor data streams (camera frames, LiDAR scans, IMU readings)
- Periodic state broadcasts (current pose estimate, battery level, module connectivity status)
- Event notifications where multiple independent components may care about the same event (a detected fault, a completed reconfiguration phase) — this directly parallels the flooding/gossip propagation mechanisms used for consensus and state replication in distributed modular robot control
- Logging and diagnostic data, where the publisher should remain entirely unaware of how many (if any) logging subscribers exist

**Limitations**

- No built-in guarantee that a published message was received or acted upon by any particular subscriber (no acknowledgment by default, though some QoS profiles add reliability guarantees at the transport level)
- Not naturally suited to request-specific computation ("compute the inverse kinematics for this specific pose") since there is no mechanism for a subscriber to return a value specifically to the entity that "asked"

### Service-Oriented (Request-Response) Pattern

**Structure**

A client component issues a request to a named service and blocks (or asynchronously awaits) until the corresponding service provider returns a response. Unlike publish-subscribe, this is inherently a point-to-point, addressed interaction—the client explicitly invokes a specific service and receives a response correlated to that specific request.

```mermaid
graph LR
    C["Client: Task Planner (svg_diagram)"] -->|request: ComputeIK pose| SV["Service: InverseKinematics"]
    SV -->|response: joint angles| C
```

**Key Properties**

- **Synchronous semantics** (from the client's logical perspective, even if implemented with non-blocking async calls underneath): the client expects exactly one response per request
- **Point-to-point addressing**: unlike a topic, a service call is directed at a specific named service provider
- **Stateless by convention**: well-designed services typically do not maintain client-specific state between calls, treating each request independently, which preserves the substitutability principle from general CBSD (any conforming service implementation can serve any request)

**Appropriate Use Cases in Robotics**

- On-demand, bounded computations with a clear single result: inverse kinematics solving, path-segment collision checking, coordinate frame transform lookups
- Configuration/control operations expecting confirmation: "engage brake," "switch operating mode," where the caller needs to know the operation succeeded before proceeding
- Queries against a maintained data store: "what is the current map at this region," where a fresh, request-specific answer is needed rather than a continuously streamed one

**Limitations**

- Poor fit for long-running operations: a service call that blocks for an extended duration (minutes, not milliseconds) ties up client and communication resources and provides no intermediate feedback, and offers no standard mechanism for the client to cancel an in-progress request
- Introduces tighter temporal coupling than publish-subscribe: the service provider must be available and responsive at the moment of the call, unlike a topic where a late-joining subscriber simply misses prior messages without blocking anyone

### Action/Goal-Based Pattern (Long-Running Task Extension)

To address the service pattern's poor fit for long-running operations, most robotics middleware frameworks provide a third pattern combining elements of both: a client sends a goal request (like a service call), receives asynchronous feedback messages during execution (like a subscription), and eventually receives a final result, with an explicit cancellation mechanism available throughout.

```mermaid
graph TD
    C["Client (svg_diagram)"] -->|send goal| A["Action Server: NavigateToPose"]
    A -->|feedback: progress updates| C
    A -->|feedback: progress updates| C
    C -.optional: cancel goal.-> A
    A -->|final result| C
```

**Appropriate Use Cases in Robotics**

- Navigation to a goal pose (duration unknown in advance, progress feedback valuable, cancellation must be possible if conditions change)
- Executing a multi-step reconfiguration sequence (referencing the sequential reconfiguration locomotion action sequences described for modular robots), where feedback on which step is currently executing is useful to a monitoring or supervisory component
- Any task where the invoking component benefits from knowing intermediate progress, or must be able to abort the operation before completion

### Choosing the Right Pattern

| Interaction Characteristic | Recommended Pattern |
| --- | --- |
| Continuous or repeated data with multiple potential consumers | Publish-Subscribe |
| One-off, bounded-duration computation with a single needed result | Service (Request-Response) |
| Long-running task needing progress feedback and cancellation | Action/Goal-Based |
| Broadcast of state that any component may or may not care about | Publish-Subscribe |
| Explicit command expecting confirmation of execution | Service (Request-Response) |
| Event that should trigger reactions in multiple independent components | Publish-Subscribe |

### Worked Example: Pattern Selection in a Modular Robot Control Stack

Extending the layered distributed control stack referenced for modular robots, pattern selection can be mapped explicitly onto each interaction:



```
NeighborSensing --[publishes]--> /neighbor_state (Pub-Sub)
    Rationale: continuous state stream, multiple components (GradientPropagation,
    LocalMoveDecision) need it independently, no single "requester."

GradientPropagation --[publishes]--> /gradient_field (Pub-Sub)
    Rationale: same reasoning; field values are continuously updated and broadcast.

LocalMoveDecision --[calls service]--> ConnectivityCheck (Service)
    Rationale: a bounded, on-demand computation ("would this move disconnect the
    graph?") needed at a specific decision point, requiring a definite yes/no
    answer before proceeding — not a continuous stream.

Supervisor --[sends goal]--> ExecuteReconfigurationSequence (Action)
    Rationale: a multi-step, potentially long-running operation where the
    Supervisor benefits from step-by-step feedback and must be able to cancel
    if a fault is detected mid-sequence (see fault tolerance through
    distributed redundancy).
```

```mermaid
graph TD
    NS["NeighborSensing (svg_diagram)"] -->|pub: /neighbor_state| GP["GradientPropagation"]
    NS -->|pub: /neighbor_state| MD["LocalMoveDecision"]
    GP -->|pub: /gradient_field| MD
    MD -->|service call| CC["ConnectivityCheck"]
    SUP["Supervisor"] -->|goal| AR["ExecuteReconfigurationSequence"]
    AR -->|feedback/result| SUP
```

### Design Considerations and Pitfalls

- **Overusing services for streaming data**: Polling a service repeatedly to approximate a continuous data stream wastes communication overhead and introduces unnecessary latency compared to a native publish-subscribe topic designed for that purpose
- **Overusing publish-subscribe for commands expecting confirmation**: Publishing a "command" message with no response mechanism leaves the publisher unable to know whether the intended recipient received or successfully executed the command, which is inappropriate when confirmation genuinely matters (safety-relevant commands in particular)
- **QoS mismatch between publisher and subscriber**: In QoS-configurable middleware, a publisher using best-effort delivery paired with a subscriber expecting reliable delivery (or vice versa) can silently fail to connect or silently drop messages, a class of integration bug directly analogous to the interface-contract mismatches discussed under general component-based design principles
- **Blocking service calls on real-time control loops**: Issuing a synchronous, potentially slow service call from within a hard-real-time control loop risks violating the loop's timing budget; latency-sensitive control code should generally avoid blocking service calls in favor of pre-fetched or asynchronously-updated data via publish-subscribe

### Related Topics

- Principles of component-based software design
- Quality-of-service (QoS) configuration in DDS-based middleware
- Middleware frameworks for robotics (ROS/ROS 2 communication graph)
- Action servers and goal-cancellation semantics
- Distributed control architectures for modular robots
- Consensus and synchronization across modules
- Interface definition languages and message schema design