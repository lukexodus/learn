## Definition and Purpose of Architecture


### Overview

Systems architecture is the fundamental organization of a system, embodied in its components, their relationships to each other and to the environment, and the principles governing its design and evolution. This is the widely cited framing used by ISO/IEC/IEEE 42010. A closely related definition from Bass, Clements, and Kazman describes software architecture as the set of structures needed to reason about a system, comprising software elements, relations among them, and the properties of both.

In robotics and automation, architecture spans several interacting domains: mechanical structure, electrical and power distribution, sensing and actuation hardware, real-time control software, perception and planning software, communication networks, safety systems, and human-machine interfaces. An architecture describes how these domains are partitioned, how they interact, and why they were organized that way.

**Key Points**

- Architecture is about **structure and rationale**: which elements exist, how they relate, and why those decisions were made.
- Architecture captures the **significant decisions** that are costly to change later, not every design detail.
- Architecture is the primary vehicle for satisfying **quality attributes** (latency, safety, reliability, modularity, and others), which are rarely achieved by local implementation alone.
- Architecture is an **abstraction**: it deliberately omits detail so that stakeholders can reason about the whole.
- Every system has an architecture, whether it is documented and deliberate or implicit and accidental.

### Core Definitions

| Source | Definition (paraphrased) |
| --- | --- |
| ISO/IEC/IEEE 42010 | Fundamental concepts or properties of a system in its environment, embodied in its elements, relationships, and the principles of its design and evolution |
| Bass, Clements, Kazman | The set of structures needed to reason about the system, including elements, relations, and their properties |
| Perry and Wolf | Elements, form, and rationale |
| Garlan and Shaw | Components, connectors, and the constraints on their composition |

These definitions share three ideas: decomposition into parts, relationships among those parts, and guiding principles or constraints.

### Architecture Versus Design

Architecture and design lie on a continuum rather than being strictly separate activities. A common working distinction:

| Aspect | Architecture | Detailed Design |
| --- | --- | --- |
| Scope | Whole system or major subsystems | Individual component internals |
| Concern | Structure, interfaces, quality attributes | Algorithms, data structures, code-level logic |
| Cost of change | High | Lower |
| Audience | Broad stakeholder set | Mostly implementers |
| Example | Splitting perception, planning, and control into separate processes with a defined message bus | Choosing a specific kinematics solver or filter tuning |

A useful heuristic: a decision is architectural if changing it later would force changes across many components or would threaten a key quality attribute.

### Key Elements of an Architecture

- **Components:** units of computation or storage (for example, a motion planner node, a motor driver, a state estimator).
- **Connectors:** interaction mechanisms (topics, services, shared memory, fieldbus, REST APIs, message queues).
- **Interfaces:** the contracts that define how elements interact, including data formats, timing, and error behavior.
- **Configuration and topology:** how components and connectors are arranged and deployed onto hardware.
- **Constraints and principles:** rules such as layering, separation of safety-critical functions, or a required real-time operating system.
- **Rationale:** the documented reasons behind decisions, including alternatives considered.

### Purpose of Architecture

#### 1. Enable Reasoning About the System Before It Is Built

Architecture lets teams analyze feasibility and quality attributes early, when changes are cheap. For instance, a latency budget across a sense-plan-act pipeline can be checked against the architecture before any code exists.

$$T_{loop} = T_{sense} + T_{perceive} + T_{plan} + T_{act} + T_{comm}$$

If the control loop must run at 100 Hz, then $T_{loop} \le 10\ \text{ms}$, and the architecture must allocate this budget among stages and communication links.

#### 2. Achieve Quality Attributes

Quality attributes such as performance, safety, availability, modifiability, and security are determined largely by structural decisions. Examples:

- **Safety:** isolating a certified safety controller from non-critical software.
- **Real-time performance:** placing time-critical control loops on a real-time OS or dedicated microcontroller.
- **Modifiability:** hiding a sensor behind an abstraction layer so it can be swapped without affecting planning code.
- **Availability:** redundant sensing or watchdog and failover structures.

#### 3. Serve as a Communication Vehicle

Architecture provides a shared vocabulary and abstraction for stakeholders with different concerns, including mechanical engineers, software engineers, safety assessors, operators, and managers.

#### 4. Capture and Preserve Early Design Decisions

The earliest decisions constrain everything that follows. Recording them, with rationale, prevents knowledge loss and reduces repeated debate.

#### 5. Manage Complexity

Decomposition, layering, and encapsulation limit the amount of the system any one person must understand at once. Robotic systems mix hardware, real-time software, and AI components, so managing this complexity is a primary function of architecture.

#### 6. Support Organization and Planning

Architecture shapes work breakdown, team boundaries, schedules, and cost estimates. [Inference] This is consistent with Conway's observation that system structure tends to mirror the communication structure of the organization that builds it, though the strength of this effect varies by organization.

#### 7. Enable Reuse and Product Lines

Well-defined components and interfaces support reuse across projects and product variants, for example a common navigation stack across different robot platforms.

#### 8. Support Evolution and Maintenance

Architecture determines how easily the system can absorb new sensors, algorithms, or requirements over its lifetime.

#### 9. Provide a Basis for Analysis, Verification, and Certification

Regulators and auditors often require architectural evidence, such as separation of safety functions, traceability, and fault-handling structure. Standards commonly relevant to robotics and automation include ISO 10218 and IEC 61508, though applicability depends on the product and jurisdiction.

### Architecture, Stakeholders, and Concerns

ISO/IEC/IEEE 42010 organizes architecture description around **stakeholders**, their **concerns**, and **viewpoints** and **views** that address those concerns.

| Stakeholder | Example Concern | Addressed By |
| --- | --- | --- |
| Safety assessor | Are hazardous functions isolated and monitored? | Safety and fault-containment view |
| Control engineer | Are timing and jitter bounded? | Runtime and timing view |
| Integrator | How do components connect physically and logically? | Deployment and interface view |
| Software developer | How is code organized and how do modules depend on each other? | Module and dependency view |
| Operator | How does the system behave under fault? | Behavioral and mode view |

No single diagram captures all concerns, which is why architecture is described through multiple complementary views.

### Common Architectural Views

- **Module (static) view:** decomposition of code and packages, dependencies, layers.
- **Component-and-connector (runtime) view:** processes, threads, data flow, message passing.
- **Allocation (deployment) view:** mapping of software to compute hardware, networks, and physical devices.
- **Functional view:** functions and information flow, independent of implementation.
- **Physical view:** mechanical, electrical, and power layout.

### Example: Layered Robotic Architecture

The following diagram shows a simplified layered architecture for a mobile manipulator, illustrating decomposition and interfaces.

```mermaid
flowchart TD
    subgraph Application Layer
        M[Mission Manager]
        UI[Operator Interface]
    end
    subgraph Autonomy Layer
        P[Perception]
        L[Localization and Mapping]
        PL[Motion Planner]
    end
    subgraph Control Layer
        C[Real-Time Controller]
        SM[Safety Monitor]
    end
    subgraph Hardware Abstraction Layer
        S[Sensor Drivers]
        A[Actuator Drivers]
    end
    M --> PL
    UI --> M
    P --> L
    L --> PL
    PL --> C
    SM --> C
    S --> P
    S --> L
    C --> A
    S --> SM
```

**Explanation**

- The **hardware abstraction layer** isolates device specifics, supporting modifiability when hardware changes.
- The **control layer** hosts time-critical control and an independent **safety monitor**, supporting real-time and safety attributes.
- The **autonomy layer** contains computationally heavier perception, localization, and planning, which may run on non-real-time compute.
- The **application layer** handles mission logic and human interaction.

### Example: Architectural Decision Record

Documenting rationale is part of architecture. A lightweight Architectural Decision Record (ADR) captures a decision, context, alternatives, and consequences.

**Example**

```markdown
# ADR-004: Separate Safety Monitor from Motion Planner

## Status
Accepted

## Context
The planner uses learned components whose failures are hard to bound.
The system must prevent unsafe motion near humans.

## Decision
Implement an independent safety monitor on a dedicated safety-rated
controller that can inhibit motion regardless of planner output.

## Alternatives Considered
1. Embed safety checks inside the planner (rejected: shares failure modes)
2. Software-only monitor on the same compute node (rejected: common-cause risk)

## Consequences
+ Safety function can be verified independently
+ Planner can evolve without recertifying the safety path
- Additional hardware cost and interface to maintain
- Added latency on the inhibit path that must be budgeted
```

### Architecture Drivers

Architectural decisions are shaped by inputs often called architecture drivers:

- **Functional requirements:** what the system must do.
- **Quality attribute requirements:** how well it must do it, and under what conditions.
- **Constraints:** fixed decisions imposed by cost, regulation, legacy systems, hardware, or schedule.
- **Business goals:** time to market, product-line strategy, and cost targets.
- **Environment:** operating conditions, connected systems, and human interaction.

The most influential drivers, often called **architecturally significant requirements (ASRs)**, deserve explicit attention because they have a disproportionate effect on structure.

### Architectural Styles and Patterns (Preview)

Architecture is frequently expressed through recurring patterns that trade off qualities differently:

| Pattern | Typical Benefit | Typical Cost |
| --- | --- | --- |
| Layered | Separation of concerns, modifiability | Possible latency and rigidity |
| Publish-subscribe | Loose coupling, extensibility | Harder to guarantee ordering and timing |
| Client-server or service-oriented | Clear interfaces, reuse | Communication overhead |
| Blackboard or shared world model | Shared state for cooperating modules | Contention and consistency management |
| Sense-plan-act | Clear reasoning pipeline | Latency in dynamic environments |
| Behavior-based or subsumption | Reactivity and robustness | Difficult global reasoning |
| Hybrid deliberative-reactive (three-layer) | Balances planning and fast response | Integration complexity |

Which pattern is appropriate depends on the drivers of a specific system. Behavior can vary with implementation and deployment.

### Good Architecture: Characteristics

- Driven by explicit requirements and quality attribute priorities.
- Built on well-defined, minimal, stable interfaces.
- Separates concerns and limits coupling while keeping cohesion high.
- Isolates volatile elements (for example, sensors and AI models) behind stable boundaries.
- Documents rationale and known tradeoffs.
- Supports incremental development, testing, and evolution.
- Is evaluated against scenarios rather than assumed adequate.

### Evaluating an Architecture

Architectures are assessed against quality attribute scenarios and known risks. Established approaches include the Architecture Tradeoff Analysis Method (ATAM), which identifies sensitivity points, tradeoffs, and risks, and scenario-based reviews. Prototyping, simulation, and timing analysis complement these methods, especially for real-time and safety properties. [Inference] Formal methods and model-based analysis can add rigor where the cost is justified by risk.

### Common Pitfalls

- Treating architecture as a one-time diagram rather than an evolving set of decisions.
- Documenting structure without rationale, so future teams cannot judge whether decisions still hold.
- Ignoring quality attributes until late, when structural change is expensive.
- Over-engineering for speculative future needs.
- Letting the implemented system drift from the documented architecture (architectural erosion).
- Designing only the software while neglecting hardware, timing, and physical integration.
- Assuming a single view is sufficient for all stakeholders.

### Conclusion

Architecture is the set of significant structural decisions, with their rationale, that shape a system and determine whether it can meet its quality attribute goals. Its purposes include enabling early reasoning, achieving quality attributes, communicating across stakeholders, managing complexity, preserving decisions, supporting organization and reuse, and enabling evolution and certification. In robotics and automation, where mechanical, electrical, real-time, and AI-driven elements interact under safety and timing constraints, deliberate architecture is a central discipline that connects requirements to a buildable, verifiable, and maintainable system.

**Related Topics**

- Quality attributes and quality attribute scenarios
- Architecturally significant requirements
- Architectural views, viewpoints, and ISO/IEC/IEEE 42010
- Architectural styles and patterns for robotic systems
- Architecture evaluation methods such as ATAM
- Architectural decision records and documentation practices
- Layered, component-based, and service-oriented robotics architectures
- Real-time and safety-critical architecture tactics
- Architectural erosion and technical debt