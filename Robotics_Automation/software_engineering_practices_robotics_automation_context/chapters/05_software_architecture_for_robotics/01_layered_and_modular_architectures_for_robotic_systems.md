## Layered and Modular Architectures for Robotic Systems


### Overview

Layered and modular architecture is the dominant organizing pattern for robotic software systems, structuring functionality into distinct levels of abstraction—from low-level hardware interaction up through high-level decision-making—while decomposing each level into independently replaceable modules. This architectural approach addresses robotics-specific concerns: hardware variability, the need for independent testing of perception/planning/control subsystems, real-time constraints that differ by layer, and the practical necessity of swapping components (a new sensor, a new planning algorithm) without rewriting the entire system.

### The Classic Layered Model

Robotic system architectures are commonly described in terms of three broad layers, each operating at different timescales and abstraction levels:

```mermaid
graph TD
    subgraph Deliberative Layer
    A[Mission Planning] --> B[Task Planning]
    end
    subgraph Executive / Sequencing Layer
    C[Task Sequencing] --> D[Behavior Coordination]
    end
    subgraph Reactive Layer
    E[Control Loops] --> F[Sensor Processing]
    F --> G[Actuator Commands]
    end
    B --> C
    D --> E
    G -.feedback.-> F
```

**Key Points**

- **Deliberative layer**: slow timescale (seconds to minutes), handles goal-directed reasoning—mission planning, high-level task sequencing, resource allocation. Often tolerant of latency and non-real-time.
- **Executive/sequencing layer**: intermediate timescale, translates deliberative goals into ordered behaviors/actions, monitors execution progress, handles contingencies (retries, replanning triggers).
- **Reactive layer**: fast timescale (milliseconds), handles direct sensor-to-actuator control loops, safety reflexes, and low-level feedback control—typically hard real-time.

This is often called a **three-tier** or **hybrid deliberative/reactive architecture**, since pure deliberative (plan everything, then act) and pure reactive (stimulus-response only) architectures each have well-known limitations that the hybrid model addresses—deliberative-only systems are too slow to react to dynamic environments, reactive-only systems lack goal-directed long-term behavior.

### Modularity Within and Across Layers

Beyond the layered timescale separation, each layer is further decomposed into modules with well-defined interfaces, enabling independent development, testing, and replacement.

**Common modular decomposition (perception-planning-control pattern)**

- **Perception modules**: sensor drivers, object detection, localization/SLAM, state estimation.
- **Planning modules**: path/motion planning, task planning, behavior trees or state machines for decision logic.
- **Control modules**: trajectory tracking, low-level joint/motor control, safety monitoring.

**Key Points**

- Well-defined message/interface contracts between modules (e.g., a standardized pose message, a standardized occupancy grid format) allow a perception module to be swapped (different SLAM algorithm) without requiring changes to downstream planning modules, provided the interface contract is preserved.
- This modularity is what enables independent unit and simulation testing of, say, a path planner against synthetic perception outputs, without requiring the full physical robot or even the actual perception stack to be running.

### Middleware as the Modularity Enabler

Modern robotics architectures typically rely on a middleware framework to implement the module boundaries as actual software interfaces (not just conceptual diagram boxes):

- **ROS/ROS 2**: publish-subscribe topics, services, and actions provide the inter-module communication substrate; each module is a node (or component in ROS 2's composable node model) with declared interfaces.
- **DDS (Data Distribution Service)**: the underlying pub-sub middleware ROS 2 builds on, providing configurable QoS (reliability, durability, deadline) per topic—important because different layers have different real-time/reliability needs (a reactive control topic needs different QoS than a deliberative-layer status topic).

**Example: layer-appropriate QoS configuration (ROS 2 concept)**

```yaml
# Reactive layer: control loop feedback - needs low latency, best-effort acceptable
control_feedback_topic:
  reliability: best_effort
  deadline: 5ms
  history: keep_last(1)

# Deliberative layer: mission status - needs reliability, latency tolerant
mission_status_topic:
  reliability: reliable
  deadline: 1000ms
  history: keep_last(10)
```

**Key Points**

- Middleware QoS settings should be deliberately matched to the layer's timing characteristics—applying uniform "reliable, keep everything" QoS across all topics can introduce unacceptable latency into reactive-layer control loops, while applying "best-effort, keep only latest" to deliberative-layer status messages can silently drop information the mission planner needed.

### Architectural Patterns Within the Reactive/Control Layer

- **Sense-Plan-Act (SPA) loops**: the classical control loop pattern—read sensors, compute control action, issue actuator command—executed at a fixed control-loop rate.
- **Behavior-based architectures** (e.g., subsumption architecture): decompose reactive behavior into parallel, prioritized behavior modules (obstacle avoidance, wall following, goal seeking) that can override or suppress each other based on priority, rather than a single monolithic control loop.
- **Hybrid state machines / behavior trees**: increasingly used at the executive layer to sequence and arbitrate between reactive behaviors and deliberative goals in a structured, composable way, replacing hand-coded if/else sequencing logic with a more maintainable and visually inspectable structure.

### Cross-Cutting Concerns in Layered Architectures

Certain concerns don't fit cleanly into a single layer and must be architected as cross-cutting services accessible from multiple layers:

- **Safety monitoring**: often implemented as an independent, high-priority module with direct access to actuator cutoff, capable of intervening regardless of what the deliberative or executive layers are currently doing—architecturally separate from (and with authority over) the normal layered control flow.
- **Diagnostics and logging**: needs visibility into all layers without becoming a bottleneck or introducing timing interference in the reactive layer.
- **Configuration/calibration data access**: needed across layers (perception needs sensor calibration, control needs actuator calibration) and should be served from a single consistent source rather than duplicated per module.

```mermaid
graph TD
    SM[Safety Monitor<br/>independent, highest priority] -.can override.-> A[Deliberative Layer]
    SM -.can override.-> B[Executive Layer]
    SM -.can override.-> C[Reactive Layer]
    SM -->|direct access| D[Actuator Cutoff]
```

**Key Points**

- Placing safety monitoring architecturally *outside and above* the normal layered flow (rather than as just another module within the reactive layer) reflects the principle that a safety function must remain effective even if a bug or fault exists elsewhere in the layered stack—a safety monitor that depended on the same layer it's meant to override could fail to intervene precisely when needed.

### Trade-offs of Layered/Modular Architecture

**Key Points**

- **Benefit**: independent module testability, hardware/algorithm substitutability, clearer ownership boundaries for larger teams, and alignment with the different real-time requirements of different functional concerns.
- **Cost**: inter-module communication overhead (serialization, middleware latency) that a monolithic architecture would avoid—relevant for very tight real-time budgets where even microseconds of middleware overhead matter.
- **Cost**: interface contract management overhead—changing a shared message definition ripples across every module consuming it, requiring the same coordinated versioning discipline covered in cross-domain and firmware/software/config versioning practices.
- [Inference] The appropriate granularity of modularity (very fine-grained microservice-like nodes vs. coarser composed modules) is generally a trade-off between team-scaling benefits and communication-overhead cost, tuned per project rather than following one fixed rule.

### Common Anti-Patterns

- **Blurring layer boundaries under schedule pressure**, e.g., embedding deliberative-layer logic (complex conditional mission reasoning) directly inside a reactive control loop, making it both harder to reason about timing guarantees and harder to test the reasoning logic independently.
- **Tightly coupling modules through implicit shared state** (e.g., global variables or shared memory accessed ad hoc) rather than explicit, versioned interface contracts—undermines the substitutability that modularity is meant to provide.
- **Applying uniform middleware QoS/timing assumptions across all layers**, causing either unacceptable reactive-layer latency or dropped deliberative-layer information.
- **Embedding safety monitoring as "just another module" within the normal layered flow** rather than as an architecturally independent, higher-authority component.
- **Allowing interface contracts to drift without versioning discipline**, so that a module swap silently breaks a downstream consumer due to an undocumented format change.

**Conclusion**

Layered and modular architecture for robotics organizes functionality by timescale and abstraction level (deliberative, executive, reactive) while decomposing each layer into independently testable, replaceable modules connected through explicit interface contracts, typically implemented via a middleware framework like ROS/ROS 2 with per-topic QoS tuned to each layer's timing needs. Safety monitoring and similar cross-cutting concerns should be architected with independent authority over the layered flow rather than embedded within it. The architecture's central value is enabling substitutability and independent testing of perception, planning, and control components—at the cost of communication overhead and interface-contract management discipline that must be maintained as the system evolves.

**Related Topics**

- Middleware and communication frameworks (ROS 2, DDS QoS configuration)
- Behavior trees and hierarchical state machines for executive-layer sequencing
- Safety monitor architecture and independent safety authority patterns
- Requirements Traceability Across Hardware and Software
- Monorepo Versus Polyrepo Structures in Robotics Projects
- Real-time scheduling and worst-case execution time analysis for reactive-layer control loops