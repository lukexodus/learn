## Client-Server and Service-Oriented Patterns in Automation

### Overview

While publish-subscribe dominates continuous data-stream communication in robotics, client-server and service-oriented patterns fill the complementary need for discrete, request-response interactions and structured, contract-based service composition across distributed automation systems. This is especially relevant in industrial automation, where robotics components must interoperate with PLCs, SCADA systems, MES (Manufacturing Execution Systems), and enterprise IT layers that have their own long-established service-oriented conventions (OPC UA being the dominant example). This topic covers request-response patterns at the robotics-middleware level and the broader service-oriented integration patterns connecting automation systems to the wider industrial software stack.

### Client-Server Basics in Robotics Middleware

**Key Points**

- A **service** exposes a request-response contract: a client sends a request message, blocks (or registers a callback) for a bounded operation, and receives a single response—appropriate for operations with a discrete, well-defined answer rather than an ongoing stream.
- Unlike pub-sub's fire-and-forget decoupling, a service call is a synchronous-style contract: the client generally needs to know a response is expected and handle the case where the server is unavailable or the call times out.

**Example (ROS 2 service concept)**



```
Service Definition: ComputeInverseKinematics.srv
---
Request:
  geometry_msgs/Pose target_pose
  string frame_id
---
Response:
  float64[] joint_angles
  bool success
  string error_message
```

```mermaid
sequenceDiagram
    participant Client as Motion Planner (Client)
    participant Server as IK Solver Service
    Client->>Server: Request: target_pose, frame_id
    Server->>Server: Compute inverse kinematics
    alt Solution found
        Server-->>Client: Response: joint_angles, success=true
    else No solution
        Server-->>Client: Response: success=false, error_message
    end
```

**Key Points**

- Service definitions function as explicit API contracts—versioning and change-impact discipline should apply to service request/response schemas just as it does to pub-sub message schemas, since a client and server built against different contract versions will fail incompatibly.
- Services introduce a temporal coupling absent from pub-sub: a client blocked on (or awaiting) a service response is implicitly dependent on the server's availability and response latency at that moment—this coupling should be explicitly reasoned about for any service call on a real-time-sensitive execution path.

### When to Use Services vs. Topics vs. Actions

| Interaction Characteristic | Appropriate Pattern |
| --- | --- |
| Continuous stream, no reply needed | Topic (pub-sub) |
| Discrete question, immediate bounded answer | Service (request-response) |
| Long-running task, needs progress feedback and cancellation | Action |
| Cross-system interoperability with formalized service contracts | OPC UA / service-oriented integration |

**Key Points**

- A common architectural mistake is using a service call for what is actually a long-running operation (e.g., "navigate to this pose" implemented as a blocking service call)—this starves the client of the ability to monitor progress or cancel, which the action pattern is specifically designed to provide.

### Service-Oriented Architecture in Industrial Automation: OPC UA

**OPC UA (Open Platform Communications Unified Architecture)** is the dominant service-oriented interoperability standard connecting robotics/automation equipment with PLCs, SCADA, MES, and enterprise systems—distinct from and complementary to robotics-internal middleware like ROS 2.

**Key Points**

- OPC UA defines an **information model**: a structured, object-oriented representation of a device or system's data and capabilities (variables, methods, events), exposed via a standardized address space that any compliant client can browse and interact with, regardless of vendor.
- OPC UA supports both service-oriented request-response (calling a "Method" on a server, reading/writing "Variables") and pub-sub-style patterns (OPC UA Pub-Sub extension, useful for high-frequency data distribution across the same standardized information model).
- Because OPC UA is vendor-neutral and widely adopted across industrial automation equipment (PLCs, HMIs, historians), it functions as the primary integration point when a robotics system (often ROS 2-based internally) needs to interoperate with the broader factory automation stack, commonly via a ROS 2 ↔ OPC UA bridge node.

```mermaid
graph TD
    subgraph Robotics Internal - ROS 2
    A[Perception Node]
    B[Planning Node]
    C[Control Node]
    end
    D[ROS 2 <-> OPC UA Bridge]
    subgraph Factory Automation Layer
    E[PLC]
    F[SCADA / HMI]
    G[MES]
    end
    A --- D
    B --- D
    C --- D
    D <--> E
    D <--> F
    D <--> G
```

**Key Points**

- This bridging pattern reflects a common architectural reality: internal robot software typically uses robotics-native middleware for its own subsystem communication, while a dedicated integration layer translates to/from the industrial-standard service-oriented protocol (OPC UA) expected by the surrounding factory automation ecosystem—rather than forcing the entire factory stack onto robotics-specific middleware, or forcing internal robot communication into an OPC UA-only model that lacks the real-time QoS tuning robotics control loops need.

### Other Service-Oriented Industrial Protocols

- **MQTT**: a lightweight pub-sub protocol (not strictly service-oriented/request-response, but frequently used alongside OPC UA in IIoT contexts) well-suited to telemetry aggregation across distributed and potentially bandwidth-constrained automation nodes.
- **REST/HTTP APIs**: increasingly used for higher-level integration (fleet management dashboards, MES/ERP integration, cloud connectivity) where human-readable, widely-tooled interfaces are more valuable than the tighter real-time guarantees robotics-internal protocols provide.
- **gRPC**: used in some robotics and automation contexts requiring structured, strongly-typed service contracts with better performance characteristics than REST/JSON, particularly for service-to-service communication in fleet backend systems rather than on-robot real-time paths.

[Inference] The choice among these industrial-facing protocols generally depends on the existing automation vendor ecosystem and the specific integration target (PLC vs. cloud fleet management vs. MES) rather than a single protocol being correct for all automation integration needs.

### Architectural Placement of Service-Oriented Boundaries

**Key Points**

- Service-oriented request-response patterns are generally well-suited to boundaries between systems with different lifecycles, ownership, or update cadences (robot ↔ factory PLC, robot fleet ↔ MES)—the explicit contract and versioning discipline of a service interface provides the stability such boundaries need.
- Within a single robot's internal architecture, over-reliance on service calls for what could be pub-sub interactions can introduce unnecessary temporal coupling and latency into paths that don't actually require a synchronous request-response contract—reserving services for genuinely discrete, bounded-answer interactions (as in the earlier IK-solver example) keeps this coupling to where it's actually needed.

### Common Anti-Patterns

- **Implementing long-running, cancelable operations as blocking service calls**, losing progress feedback and cancellation capability that the action pattern provides natively.
- **Treating continuous sensor/state data as a service (poll-based request-response)** rather than a topic, introducing unnecessary polling overhead and latency compared to a subscribed data stream.
- **Bypassing standardized industrial protocols (OPC UA) in favor of ad hoc custom integration** with PLCs/SCADA systems, sacrificing the vendor interoperability and tooling ecosystem the standard protocol provides.
- **Treating a service/OPC UA method contract as an internal implementation detail** rather than a versioned API, leading to breaking changes when either side of a cross-system boundary is updated independently.
- **Using synchronous service calls on a hard real-time control path** without accounting for the server's response latency variability, introducing timing uncertainty into a loop that requires deterministic bounds.

**Conclusion**

Client-server and service-oriented patterns complement publish-subscribe by providing discrete, contract-based request-response interactions—appropriate both within robotics-internal middleware (ROS 2 services, reserved for bounded-answer operations distinct from streaming topics or long-running actions) and, at a broader integration scale, via industrial standards like OPC UA that connect robotics systems to the wider factory automation and enterprise IT stack. Choosing the correct pattern for a given interaction—and placing service-oriented contract boundaries where system lifecycles and ownership genuinely diverge—avoids both the unnecessary coupling of over-using services internally and the interoperability cost of bypassing standardized industrial protocols at system boundaries.

**Related Topics**

- Publish-Subscribe and Message-Passing Architectures
- OPC UA information modeling and Pub-Sub extension
- Actions and long-running task management in ROS 2
- Layered and Modular Architectures for Robotic Systems
- MES/SCADA integration patterns for factory automation
- Message and service contract versioning strategies