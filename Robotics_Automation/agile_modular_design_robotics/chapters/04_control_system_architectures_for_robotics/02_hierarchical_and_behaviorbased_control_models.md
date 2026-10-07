## Hierarchical and Behavior-Based Control Models


### Overview

Hierarchical and behavior-based control represent two contrasting philosophies for organizing robotic decision-making. Hierarchical control decomposes a task into layers of increasing abstraction, with each layer commanding the one below it. Behavior-based control instead composes robot behavior from parallel, loosely coordinated modules that each map sensing directly to action. Both models remain foundational to how modular robotic control software is structured.

### Hierarchical Control Models

#### Structure

Hierarchical control organizes the system into layers, typically:

1. **Deliberative layer**: task planning, mission-level decision-making, world modeling (slow, high-level, computationally expensive)
2. **Executive/coordination layer**: sequencing subtasks, monitoring plan execution, resolving conflicts between subsystems
3. **Reactive/control layer**: fast closed-loop control (trajectory tracking, joint control, obstacle avoidance) operating directly on sensor and actuator data

Information flows downward as commands (goals → subtasks → setpoints) and upward as status/feedback (sensor state → execution status → plan replanning triggers).

#### The Sense-Plan-Act (SPA) Paradigm

The classical hierarchical model, often called Sense-Plan-Act, processes information sequentially:

$$\text{Sensors} \rightarrow \text{World Model} \rightarrow \text{Planner} \rightarrow \text{Actuators}$$

- Each cycle builds a complete world model before planning, then executes the plan
- Well-suited to structured, predictable environments where planning latency is acceptable
- Poorly suited to dynamic environments, since a full sense-plan-act cycle may be too slow to react to fast-changing conditions [Inference — the severity of this limitation depends on environment dynamics and cycle time]

#### Advantages

- Clear separation of concerns: each layer can be developed, tested, and verified somewhat independently
- Naturally supports complex, long-horizon tasks requiring explicit planning and world representation
- Predictable, traceable decision-making — useful where certifiability or explainability matters

#### Disadvantages

- Latency accumulates through the layers, limiting reactivity to fast disturbances
- A failure or bottleneck in an upper layer (e.g., planner) can stall the entire system
- Rigid layering can make it difficult to handle situations that fall outside the anticipated plan structure

### Behavior-Based Control Models

#### Structure

Behavior-based control, most notably formalized in Rodney Brooks' Subsumption Architecture, decomposes control into a set of parallel, independent behavior modules, each of which:

- Directly maps a subset of sensor inputs to a subset of actuator outputs
- Operates without requiring a complete, centralized world model
- Runs concurrently with other behaviors

#### Subsumption Architecture

- Behaviors are organized in layers ordered by priority (not by abstraction level as in hierarchical control)
- Higher-priority behaviors can *suppress* the outputs of lower-priority behaviors or *inhibit* their inputs, allowing simple behaviors (e.g., "avoid obstacle") to override more complex ones (e.g., "explore") when necessary
- No central planner is required; complex-looking behavior emerges from the interaction of simple behaviors with the environment (emergent behavior)

#### Advantages

- Fast reactivity: each behavior operates on a short sense-act loop, without waiting for a full world model or plan
- Robust to unmodeled situations, since behaviors respond directly to current sensor state rather than a potentially outdated internal model
- Naturally parallelizable and well-suited to distributed modular hardware, since each behavior can map cleanly onto a module's local sensing and actuation

#### Disadvantages

- Difficult to guarantee globally coherent or optimal behavior, since no component has full-system awareness
- Emergent behavior can be difficult to predict, debug, or formally verify
- Complex, long-horizon tasks requiring deliberate multi-step planning are awkward to express purely as reactive behaviors

### Behavior Arbitration Diagram (svg_diagram)

```mermaid
flowchart TB
    S[Sensors] --> B1[Behavior: Avoid Obstacle - High Priority]
    S --> B2[Behavior: Follow Wall - Medium Priority]
    S --> B3[Behavior: Explore - Low Priority]
    B1 -- suppresses --> B2
    B2 -- suppresses --> B3
    B1 --> O[Actuator Command]
    B2 --> O
    B3 --> O
```

### Hybrid Deliberative/Reactive Architectures

Most modern robotic systems combine both models rather than adopting either in pure form:

- A **deliberative layer** performs high-level planning (task sequencing, path planning) at a low update rate
- A **reactive/behavior-based layer** handles fast, safety-critical responses (collision avoidance, balance recovery) at a high update rate, and can override deliberative commands when necessary
- A **sequencing/executive layer** mediates between the two, translating plans into behavior activations and monitoring execution

This three-layer structure (often called a "three-tier architecture") is common in mobile robots and modular manipulator systems, since it captures the deliberative layer's long-horizon reasoning while preserving the reactive layer's fast response to unexpected conditions.

**Example**

```plaintext
Modular mobile robot navigation stack:

Deliberative layer (1 Hz):     Global path planning (A*/RRT)
                                over a known map
Executive layer (10 Hz):       Waypoint sequencing, monitors
                                progress, triggers replanning
                                on failure
Reactive layer (100 Hz):       Obstacle avoidance behavior
                                directly overrides waypoint
                                velocity commands when a
                                sensor detects an imminent
                                collision
```

#### Key Points

- Hierarchical control decomposes tasks by abstraction level; behavior-based control decomposes tasks by concurrent, priority-arbitrated behaviors
- Hierarchical models excel at structured, long-horizon planning but suffer from planning latency and single-point bottlenecks
- Behavior-based models excel at fast, robust reactivity but struggle to guarantee globally optimal or coherent behavior
- Hybrid three-tier architectures (deliberative, executive, reactive) are the dominant practical pattern, combining planning capability with reactive safety
- In modular robotics specifically, behavior-based reactive control maps naturally onto per-module local controllers, while deliberative planning is typically retained at a system-wide coordination level

### Comparison Table

| Aspect | Hierarchical (SPA) | Behavior-Based (Subsumption) |
| --- | --- | --- |
| Decomposition basis | Abstraction level | Behavior/priority |
| World model | Explicit, centralized | Minimal or none |
| Reactivity | Lower (planning latency) | High |
| Predictability | High | Lower (emergent behavior) |
| Best suited for | Structured, long-horizon tasks | Dynamic, unpredictable environments |
| Modular hardware fit | Central planner + distributed execution | Naturally distributed per-module behaviors |

**Next Steps**

- Subsumption architecture case studies and behavior arbitration schemes
- Three-tier (deliberative/executive/reactive) robot architectures in depth
- Finite state machines and behavior trees for robot task sequencing
- Real-time constraints and scheduling in layered control systems
- Hybrid architectures combining learned reactive policies with classical planners