## Software Architecture Patterns for Robotics Stacks


### Why Architecture Matters More in Robotics

A robotics software stack must integrate heterogeneous concerns — real-time control, asynchronous sensor streams, computationally heavy perception, longer-horizon planning, and hardware drivers — each with different timing requirements, failure modes, and computational profiles. Architectural choices determine whether these concerns can evolve, scale, and fail independently, or whether they become tightly entangled in ways that make the system fragile and hard to extend.

**Key Points**

- Robotics systems uniquely combine hard real-time constraints (motor control) with soft real-time and non-real-time components (perception, planning) in a single overall system, unlike most pure software or pure embedded domains — architecture must explicitly manage this heterogeneity rather than treating the system as uniformly real-time or uniformly best-effort.
- Failure isolation is a first-order architectural concern: a crash or slowdown in a non-critical component (e.g., a logging subsystem or a visualization node) should not be able to compromise a safety-critical control loop — driving architectural patterns that favor process/component isolation over a single monolithic process.
- Testability at the component level (in isolation, and via simulation before hardware) is a practical architectural goal, since full-system hardware testing is expensive, slow, and sometimes unsafe to run for every change.

### The Node-Based / Publish-Subscribe Pattern

**Key Points**

- **ROS (Robot Operating System) and ROS 2** popularize a **node-based, publish-subscribe (pub/sub)** architecture: independent processes ("nodes") communicate by publishing/subscribing to named, typed **topics**, without nodes needing direct knowledge of each other's existence.
- This decoupling allows components (a camera driver, an object detector, a planner) to be developed, tested, restarted, and versioned independently, and enables flexible reconfiguration (e.g., swapping a simulated camera node for a real one without changing downstream consumers).
- Beyond pub/sub topics, ROS 2 (built on DDS middleware) also provides **services** (synchronous request/response, suited to occasional on-demand queries like "recompute this transform") and **actions** (asynchronous, long-running, cancelable/preemptible tasks with feedback, suited to goals like "navigate to this waypoint").
- **Quality of Service (QoS)** policies in ROS 2/DDS (reliability, durability, history depth) allow the same architectural pattern to accommodate very different data criticality: best-effort, high-rate camera streams vs. reliably-delivered, low-rate control commands.
- The pattern's main architectural cost is added communication latency and serialization overhead relative to in-process function calls, and a harder-to-trace end-to-end data flow across many independently-versioned nodes — mitigated by careful topic/interface design and tooling (e.g., visualization of the node/topic graph).

### Layered Architecture: Sense-Plan-Act and Its Evolution

**Key Points**

- The classical **sense-plan-act (deliberative)** architecture processes sensor data into a world model, plans a full course of action against that model, then executes it — conceptually clean, but historically criticized for being too slow to react to a dynamic environment, since a full plan-then-act cycle can be too slow for time-pressured obstacle avoidance.
- **Reactive architectures** (e.g., Brooks' subsumption architecture) instead wire sensors more directly to actions through layered behaviors (e.g., "avoid obstacles" as a low-level behavior that can override higher-level "go to goal" behavior), trading long-horizon planning capability for fast, robust reactive response.
- Most modern robotics stacks adopt a **hybrid/three-layer architecture**: a fast reactive/control layer (motor control, immediate obstacle avoidance) for millisecond-scale response, a mid-level sequencing/executive layer coordinating behaviors and monitoring task execution, and a slower deliberative planning layer (global path planning, task planning) operating on a longer time horizon — combining the responsiveness of reactive control with the capability of deliberative planning.

### The Perception-Planning-Control Pipeline

**Key Points**

- A common practical decomposition in autonomous mobile robots and manipulation systems separates **perception** (turning raw sensor data into a structured world representation: object detections, occupancy maps, pose estimates), **planning** (deciding a sequence of actions or a trajectory given that world representation and a goal), and **control** (executing the planned trajectory via feedback control against actual sensor/actuator state) as distinct, interface-bound stages.
- Each stage typically has a different natural update rate: perception may run at camera frame rate (tens of Hz), planning might replan at a lower rate (1-10 Hz) or on-demand when the world model changes significantly, and low-level control often runs at the highest rate (hundreds of Hz to kHz) to maintain stability and responsiveness.
- Well-defined, versioned interfaces between these stages (e.g., a stable message schema for "detected obstacles" or "planned trajectory") allow each stage to be developed, tested, and even swapped (e.g., a new perception algorithm) independently, provided the interface contract is honored — a direct benefit of decoupled architecture.

### Behavior Trees and Finite State Machines for Task-Level Logic

**Key Points**

- **Finite State Machines (FSMs)** represent task-level robot behavior as a set of discrete states and transitions (as also used at the embedded control level, but here applied to higher-level task sequencing, e.g., "searching" → "approaching" → "grasping" → "returning"), offering simplicity and easy traceability for a bounded number of states.
- **Behavior Trees (BTs)** have become a widely adopted alternative for more complex task logic (notably in ROS 2's Nav2 navigation stack and in game AI, from which the pattern originated), composing simple leaf tasks and condition checks under control nodes (sequence, fallback/selector, parallel) into a tree structure that is more modular and reusable than an equivalently complex flat FSM.
- BTs' key architectural advantage over large FSMs is compositionality: a subtree encapsulating a reusable behavior (e.g., "recover from being stuck") can be inserted at multiple points in a larger tree without duplicating transition logic, and the tree's hierarchical structure tends to remain comprehensible as complexity grows in a way flat state-transition tables often do not.

### Middleware and Communication Patterns

**Key Points**

- Beyond ROS 2/DDS, alternative middleware patterns include direct **shared memory** communication (lowest latency, used for tightly-coupled components on the same machine, such as passing large sensor buffers without a serialization/copy overhead) and **message queue** brokers (e.g., ZeroMQ, or higher-level brokers) for more general distributed messaging outside the ROS ecosystem.
- **Client-server (request-response)** patterns suit synchronous, on-demand interactions (a planning service being asked to compute a single path) but are architecturally less suited to continuous, high-rate streaming data, where pub/sub's decoupled, asynchronous nature fits better.
- Architectural choice of communication pattern per interface (pub/sub for streaming sensor data, request/response for on-demand queries, actions for long-running preemptible goals) rather than forcing a single pattern everywhere is a common practical principle, reflected directly in ROS 2's provision of all three primitives.

### Simulation-in-the-Loop Architecture

**Key Points**

- Architecting the perception/planning/control stack so that it can run identically against either simulated sensor data (e.g., from Gazebo, Isaac Sim, or a custom simulator) or real hardware — by placing a consistent interface boundary at the sensor-driver/actuator-driver layer — is a widely adopted practice enabling extensive automated testing without physical hardware.
- This **hardware abstraction layer** pattern (swappable simulated vs. real drivers behind a common interface) is a direct architectural enabler of the simulation-based CI testing tier discussed in software engineering practice for robotics, and reduces the "sim-to-real gap" risk of divergent code paths between simulated and real operation, since the same higher-level code runs in both cases.

### Diagram: Three-Layer Hybrid Architecture

```mermaid
flowchart TD
    A["Deliberative layer: global path/task planning, seconds-scale"] --> B["Sequencing/executive layer: behavior tree or FSM, sub-second scale"]
    B --> C["Reactive/control layer: obstacle avoidance, motor control, millisecond scale"]
    C --> D["Actuators"]
    E["Sensors"] --> F["Perception: world model construction"]
    F --> A
    F --> B
    F --> C
```

### Diagram: Publish-Subscribe Node Graph (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 260">
<text x="260" y="20" text-anchor="middle" font-size="15" font-weight="bold" fill="#222">Publish-Subscribe Node Graph (svg_diagram)</text>
<rect x="30" y="60" width="110" height="50" rx="6" fill="#eaf2fb" stroke="#2166ac" />
<text x="85" y="90" text-anchor="middle" font-size="11" fill="#2166ac">Camera node</text>
<rect x="30" y="150" width="110" height="50" rx="6" fill="#eaf2fb" stroke="#2166ac" />
<text x="85" y="180" text-anchor="middle" font-size="11" fill="#2166ac">LIDAR node</text>
<rect x="200" y="105" width="120" height="50" rx="6" fill="#eafbea" stroke="#2b8a3e" />
<text x="260" y="135" text-anchor="middle" font-size="11" fill="#2b8a3e">Perception node</text>
<rect x="370" y="60" width="120" height="50" rx="6" fill="#fde6c9" stroke="#c07a00" />
<text x="430" y="90" text-anchor="middle" font-size="11" fill="#c07a00">Planner node</text>
<rect x="370" y="150" width="120" height="50" rx="6" fill="#fbeaea" stroke="#b2182b" />
<text x="430" y="180" text-anchor="middle" font-size="11" fill="#b2182b">Controller node</text>
<line x1="140" y1="85" x2="198" y2="120" stroke="#333" stroke-width="1.5" marker-end="url(#afn)" />
<line x1="140" y1="175" x2="198" y2="140" stroke="#333" stroke-width="1.5" marker-end="url(#afn)" />
<line x1="320" y1="120" x2="368" y2="90" stroke="#333" stroke-width="1.5" marker-end="url(#afn)" />
<line x1="320" y1="140" x2="368" y2="170" stroke="#333" stroke-width="1.5" marker-end="url(#afn)" />
<line x1="430" y1="110" x2="430" y2="148" stroke="#333" stroke-width="1.5" marker-end="url(#afn)" />
<text x="260" y="230" text-anchor="middle" font-size="11" fill="#666">Nodes publish/subscribe to named topics; no direct coupling between nodes</text>
</svg>

### Computational Considerations

- Cross-node/cross-process communication (as in ROS 2's DDS-based pub/sub) introduces serialization and IPC latency that in-process function calls do not; latency-sensitive control loops are typically kept within a single tightly-coupled process or thread rather than crossing this boundary on every control cycle.
- Behavior tree and FSM execution frequency must be matched to the timescale of the decisions being made; running task-level logic at control-loop frequency wastes computation, while running it too slowly can make the robot appear unresponsive to changing conditions.
- [Unverified] The relative maintainability benefit of behavior trees over well-structured hierarchical FSMs is generally reported favorably in practitioner experience for complex task logic, but rigorous comparative studies quantifying this benefit across diverse robotics applications are limited.

**Related Topics**

- ROS 2 architecture, DDS middleware, and QoS policy configuration
- Behavior trees vs. finite state machines for task-level robot logic
- Hardware abstraction layers and sim-to-real transfer
- Real-time vs. non-real-time component separation
- Nav2 navigation stack architecture (behavior-tree-based)
- Microservices-inspired patterns applied to robotics node design
- Fault detection, isolation, and recovery (FDIR) architecture
- Simulation platforms (Gazebo, Isaac Sim) for architecture validation