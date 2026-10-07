## Nodes, Topics, Services, and Actions


### Conceptual Overview

ROS 2 applications are composed from a small set of communication primitives — nodes, topics, services, and actions — each suited to a different interaction pattern. Nodes are the units of computation; topics, services, and actions are the three distinct ways those units exchange data, distinguished primarily by whether communication is one-way or two-way, and whether it is instantaneous or long-running.

| Primitive | Pattern | Directionality | Typical Use |
| --- | --- | --- | --- |
| Topic | Publish/Subscribe | One-to-many, asynchronous | Continuous data streams (sensor data, state) |
| Service | Request/Response | One-to-one, synchronous | Quick, discrete queries or commands |
| Action | Goal/Feedback/Result | One-to-one, asynchronous, long-running | Long-duration, preemptible tasks with progress reporting |

### Nodes

A node is the fundamental unit of computation in ROS 2 — a process (or part of a process, when composed) that performs a specific function and communicates with other nodes through topics, services, and actions. Each node is instantiated within a specific OS process and assigned a unique identifier within the middleware domain, which allows the underlying DDS (or other RMW) layer to route messages to the correct endpoints.

Nodes are typically organized around a single responsibility — a driver node for a sensor, a node for a perception algorithm, a node implementing a planner — following a microservices-like decomposition of the overall robot software system. Multiple nodes can be composed into a single OS process (composition) to reduce inter-process communication overhead when low latency matters, while still preserving logical separation in source code.

### Topics: Publish/Subscribe Communication

Topics implement an asynchronous, many-to-many publish/subscribe pattern and are the most heavily used communication primitive in typical robotics stacks, particularly for continuous sensor and state data.

- **Publisher**: A node-owned endpoint that emits messages of a specific type on a named topic.
- **Subscription**: A node-owned endpoint that registers interest in a named topic and type, and receives messages asynchronously via a callback.
- **Matching**: The middleware forms logical associations between endpoints based on matching topic names and type definitions. A publisher and subscription only connect if both the topic name and the message type match, and their QoS profiles are compatible.

Because topics are inherently asynchronous and multicast (any number of subscribers can listen to any publisher), they are the natural fit for data such as LiDAR scans, camera images, joint states, odometry, and IMU readings — data that is continuously produced and may be consumed by several different downstream nodes simultaneously (e.g., both a visualization tool and a planning node subscribing to the same laser scan topic).

QoS policy selection materially changes topic behavior. Reliable delivery guarantees retransmission of dropped packets at the cost of latency, while Best Effort delivery is preferred for high-frequency sensor streams, since retransmitting stale sensor data after the fact provides no value and can even be counterproductive once the robot has already moved past the state that data described.

### Services: Request/Response Communication

Services implement a synchronous-style request/response pattern for a single node to ask another node to perform a discrete, quick operation and return a result.

- **Service server**: Advertises a named service with a defined request/response type pair, and processes incoming requests, returning a response for each.
- **Service client**: Sends a request to a named service and awaits (synchronously or asynchronously, depending on client library usage) a single response.

Services are appropriate for operations with a bounded, short execution time — querying a piece of state, triggering a one-off computation, toggling a mode — where the caller genuinely needs to wait for a definitive answer before proceeding. They are a poor fit for long-running operations: because a service call blocks (conceptually) until a response arrives, using a service for something that may take seconds or minutes (such as a navigation goal) ties up the calling pattern without offering intermediate feedback or the ability to cancel.

### Actions: Goal/Feedback/Result Communication

Actions extend the request/response idea to long-running, preemptible tasks by adding a feedback channel and explicit goal lifecycle management, and are implemented on top of topics and services rather than as a wholly separate transport mechanism.

An action interaction involves three logically distinct message exchanges:

1. **Goal request/response**: The client sends a goal; the server accepts or rejects it.
2. **Feedback**: While the goal is being executed, the server publishes periodic feedback messages (e.g., percentage complete, current pose during navigation).
3. **Result request/response**: Once execution finishes (successfully, is canceled, or aborts), the client retrieves the final result.

This structure makes actions the correct primitive for tasks such as navigating to a goal pose, executing a multi-step manipulation sequence, or performing a lengthy calibration routine — anywhere the caller needs to know the task is progressing, and may need to cancel it before completion.

### Architectural Relationship

```mermaid
flowchart TB
    subgraph NodeA["Node A"]
        PA[Publisher]
        SCA[Service Client]
        ACA[Action Client]
    end

    subgraph NodeB["Node B"]
        SUB[Subscription]
        SSB[Service Server]
        ASB[Action Server]
    end

    PA -->|Topic: async, 1-to-many| SUB

    SCA -->|Service Request| SSB
    SSB -->|Service Response| SCA

    ACA -->|Goal Request| ASB
    ASB -->|Goal Accepted/Rejected| ACA
    ASB -->|Feedback Topic: periodic progress| ACA
    ACA -->|Result Request| ASB
    ASB -->|Result Response| ACA
```

### Underlying Middleware Mapping

Regardless of which of the three primitives an application uses, the RMW layer maps them onto a common set of concrete middleware constructs. At the RCL layer, endpoints correspond to publishers, subscriptions, service clients, and service servers, which the RMW interface layer maps to concrete middleware constructs such as DDS DataWriter/DataReader entities. Because a service is itself implemented internally as a pair of topics (one for requests, one for responses) under most RMW implementations, and an action is implemented as a composition of services (for goal and result) plus a topic (for feedback), all three primitives ultimately reduce to the same publish/subscribe substrate at the DDS layer, differing only in the interaction pattern the client libraries impose on top.

**[Inference]** This layered implementation — services as paired topics, actions as composed services plus a topic — means QoS tuning considerations that apply to raw topics (Reliable vs. Best Effort, History depth) are also relevant, if less commonly adjusted, for the service and action layers, since they ultimately traverse the same DDS DataWriter/DataReader machinery.

### Choosing the Right Primitive

| Scenario | Correct Primitive | Reasoning |
| --- | --- | --- |
| Streaming camera images to multiple consumers | Topic | Continuous, multicast, no response needed |
| Querying current battery percentage | Service | Quick, bounded, single response |
| Toggling a debug visualization flag | Service | Discrete state change, immediate answer |
| Sending a robot to a destination pose | Action | Long-running, needs progress feedback and cancellation |
| Executing a pick-and-place manipulation sequence | Action | Multi-step, preemptible, benefits from intermediate feedback |
| Publishing joint state at 100Hz | Topic (Best Effort QoS) | High frequency, latest-value semantics preferred over guaranteed delivery |

### Practical Design Guidance

1. Default to topics for any data that is naturally continuous or streaming; reserve services for genuinely quick, one-shot interactions.
2. Never implement a long-running operation as a blocking service call — the lack of a feedback channel and cancellation semantics makes services unsuitable once execution time becomes unpredictable or user-cancelable.
3. When designing a new action interface, keep the feedback message payload lightweight, since it is published repeatedly over the lifetime of goal execution and adds to overall topic traffic.
4. Match QoS settings to the primitive's actual traffic pattern — Best Effort for high-rate topics where only the newest value matters, Reliable for state or command topics where every message must arrive.
5. Keep node responsibilities narrow; a node that both publishes sensor topics and hosts an unrelated long-running action server can complicate lifecycle management and testing.

**Related Topics / Next Steps:**

- ROS2 architecture and DDS communication (QoS policies underlying all three primitives)
- Message and service/action interface definition (`.msg`, `.srv`, `.action` files)
- Executor models and callback group scheduling for concurrent topic/service/action handling
- Node lifecycle management and managed nodes
- Component composition for intra-process communication
- Action server goal handling: accept/reject, preemption, and cancellation policies
- Launch system design for multi-node ROS 2 systems