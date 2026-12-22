## Layered Architecture


### Overview

**Layered architecture** is an architectural pattern that organizes a system into horizontal **layers**, each with a cohesive responsibility and a restricted dependency relationship to the others. The central rule is that a layer may depend only on layers below it (strict layering) or on any lower layer (relaxed layering), and never on layers above it. This yields a system that is easier to understand, replace piece by piece, and test in isolation.

The pattern is one of the oldest and most widely used in software and systems engineering. It appears in operating systems, network protocol stacks (OSI and TCP/IP), enterprise applications (presentation, business logic, data access), and robotics and automation control software, where it separates hardware access, real-time control, perception and planning, and mission or fleet management. It is often the *default* structure when a team has not chosen another one, so understanding both its strengths and its failure modes is essential.

**Key Points**

- Layers group responsibilities by **level of abstraction** and enforce a **directional dependency rule**.
- The pattern optimizes for **separation of concerns, replaceability, and comprehensibility**. It does not by itself optimize for performance, scalability of independent parts, or independent deployability.
- In robotics, layering commonly follows **time scale and criticality**: fast, deterministic, safety-critical layers at the bottom, slower, deliberative layers at the top.
- Layers are a **logical** structuring mechanism. A **tier** is a **physical** deployment unit. One tier may host several layers, and one layer may span tiers.
- Descriptions of specific frameworks or standards below are representative. Verify details against current documentation. *[Unverified: exact naming and layer counts in individual reference architectures vary between sources and versions.]*

---

### Core Concepts

| Term | Meaning | Robotics example |
| --- | --- | --- |
| **Layer** | A cohesive group of modules with a defined responsibility and interface | Hardware abstraction layer, motion control layer |
| **Dependency rule** | The allowed direction of "uses" relationships between layers | Planning uses control, never the reverse |
| **Strict layering** | Layer *N* may use only layer *N-1* | Skill layer calls only the control layer |
| **Relaxed (open) layering** | Layer *N* may use any layer below it | Mission layer reads sensor status directly from the hardware abstraction layer |
| **Closed layer** | A layer that requests must pass through | All motor commands go through the control layer |
| **Open layer** | A layer that upper layers may bypass | A utility or logging layer available to all |
| **Layer interface** | The contract a layer exposes upward | `MotionController` interface with `set_velocity()` |
| **Layer of abstraction** | Each layer hides details of those below | Planner sees "velocity command", not CAN frames |
| **Tier** | A physical or process-level deployment boundary | Edge computer versus MCU |
| **Upcall / callback** | A lower layer notifying an upper layer, done through an interface owned by the upper layer | Sensor driver invokes a registered callback |

**Uses versus calls.** The layering rule constrains the **"uses/depends-on" relation**, not the direction of data or control flow. A lower layer can still deliver data or events upward provided it does so through an abstraction (callback, observer, message) that it does not statically depend on.

---

### Structure and Dependency Rules

```mermaid
flowchart TD
    L4["Layer 4: Presentation / Mission<br/>(highest abstraction)"]
    L3["Layer 3: Application / Task and Planning"]
    L2["Layer 2: Domain / Control and Services"]
    L1["Layer 1: Infrastructure / Hardware Abstraction<br/>(lowest abstraction)"]

    L4 -->|"uses"| L3
    L3 -->|"uses"| L2
    L2 -->|"uses"| L1
```

The diagram shows **strict layering**: each layer depends only on the one immediately beneath it. In relaxed layering, additional arrows from higher layers to non-adjacent lower layers would be allowed.

#### Dependency Rule Variants

| Variant | Rule | Advantage | Drawback |
| --- | --- | --- | --- |
| **Strict** | Depend only on the layer directly below | Maximum isolation. Replacing one layer affects only its neighbor | Pass-through code and possible performance overhead |
| **Relaxed** | Depend on any lower layer | Fewer trivial forwarding functions, better performance | Weaker isolation, more coupling to lower layers |
| **Inverted (ports and adapters style)** | Inner layers define interfaces. Outer layers implement them. Dependencies point inward | Domain logic independent of infrastructure | More interfaces to design and maintain |

*[Inference: a common practical compromise is relaxed layering for cross-cutting utilities, and strict layering for the core layers.]*

#### Design Principles

1. **Single reason to change per layer.** Group by responsibility and rate of change.
2. **Depend downward, abstract upward.** Higher layers see abstractions, not implementations.
3. **Stable interfaces between layers.** Interface changes ripple through all upper layers, so keep them small and stable.
4. **Acyclic dependencies.** Cycles between layers defeat the purpose. Break them with interfaces owned by the higher layer (dependency inversion).
5. **Cohesion inside, low coupling between.** Modules that change together stay together.
6. **Keep layer count purposeful.** Every layer must earn its existence through a distinct abstraction.
7. **Make the rules checkable.** Enforce the dependency rule with tooling instead of convention alone.

---

### Classic Layered Styles

#### Three-Layer Enterprise Style

| Layer | Responsibility | Typical contents |
| --- | --- | --- |
| Presentation | User interaction and display | Web UI, operator dashboard, API controllers |
| Business (domain / application) | Rules, workflows, and orchestration | Task assignment, scheduling, validation |
| Data access / persistence | Storage and retrieval | Repositories, database mapping, file storage |

Variants add a **service layer** (application-specific orchestration and transaction boundaries), a **domain layer** (pure business rules), and an **infrastructure layer** (technical services such as messaging, persistence, and external integration).

#### Network Protocol Stacks

Protocol stacks are a canonical layered design: each layer offers a service to the layer above and consumes the service below, with **encapsulation** of the payload at each level.

| OSI layer | Role | Automation example |
| --- | --- | --- |
| 7 Application | Application protocols | MQTT, OPC UA, HTTP |
| 4 Transport | End-to-end delivery | TCP, UDP |
| 3 Network | Routing | IP |
| 2 Data link | Framing and medium access | Ethernet, CAN data link |
| 1 Physical | Signaling | Twisted pair, transceivers |

The TCP/IP model collapses these into fewer layers. *[Unverified: exact mapping of specific fieldbuses to OSI layers varies by standard. Many industrial buses define only a subset of layers.]*

#### Operating-System and Middleware Layering

Operating systems commonly separate hardware, kernel, system services, and applications, while middleware (for example a publish/subscribe framework) forms a layer between the operating system and the application. The **hardware abstraction layer (HAL)** and **board support package (BSP)** isolate portable software from processor and peripheral details.

---

### Layered Architecture for Robotics and Automation

Robotic systems layer naturally by **time scale, determinism requirements, and abstraction level**. Several established reference structures exist.

#### Common Reference Structures

| Structure | Description | Notes |
| --- | --- | --- |
| **Three-layer robot architecture (reactive, executive, deliberative)** | Bottom: fast reactive control. Middle: sequencing and task execution. Top: planning and reasoning | Widely described in robotics literature under varying names *(terminology differs between authors)* |
| **Sense-Plan-Act (SPA) layering** | Pipeline of perception, world modeling, planning, and execution | Often combined with reactive layers to reduce latency |
| **Subsumption-style layering** | Behavior layers where higher layers can suppress or inhibit lower ones | Behavior-based rather than strict abstraction layering |
| **Automation pyramid (ISA-95 / IEC 62264 style levels)** | Field devices, control, supervision, manufacturing operations, enterprise | Organizational and information-flow layering across a plant *(verify level definitions in the current standard)* |
| **Layered Robotic Reference Architecture from component-based initiatives** | Separates levels such as functional, skill, and task layers | Used in model-driven robotics work *(verify specifics per project)* |

#### An Illustrative Robot Software Layering

*[Inference: pedagogical decomposition of an autonomous mobile robot (AMR). Actual boundaries depend on the project.]*

| Layer | Responsibility | Typical time scale *(illustrative)* | Criticality |
| --- | --- | --- | --- |
| **L5 Fleet and mission** | Task allocation, traffic management, operator interface | Seconds to minutes | Non-real-time |
| **L4 Task and behavior** | Task sequencing, behavior selection, mode management | Hundreds of milliseconds to seconds | Soft real-time |
| **L3 Navigation and perception** | Localization, mapping, global and local planning, obstacle detection | Tens to hundreds of milliseconds | Soft real-time |
| **L2 Motion control** | Velocity and trajectory control, kinematics, actuator coordination | Milliseconds | Hard real-time |
| **L1 Hardware abstraction and drivers** | Motor drivers, encoders, sensor drivers, bus access | Microseconds to milliseconds | Hard real-time |
| **Safety (orthogonal)** | Protective functions, independent stop path | Deterministic, deadline-bound | Safety-related |

```mermaid
flowchart TD
    subgraph STACK["Layered robot software"]
        L5["L5 Fleet and Mission"]
        L4["L4 Task and Behavior"]
        L3["L3 Navigation and Perception"]
        L2["L2 Motion Control (hard real-time)"]
        L1["L1 Hardware Abstraction and Drivers"]
    end
    HW["Hardware: motors, encoders, LiDAR, buses"]
    SAFE["Safety controller<br/>(independent, orthogonal to the stack)"]

    L5 --> L4 --> L3 --> L2 --> L1 --> HW
    SAFE -. "hardwired stop path" .-> HW
    SAFE -. "status" .-> L4
```

**Important design point:** safety functions are frequently kept **outside** the main layer stack, on independent hardware with an independent stop path, so that a failure or change in the layered application software cannot defeat them. The layered stack may *observe* safety status, but it does not sit between the safety function and the actuators.

#### Timing Characteristics of Layers

Layering by time scale simplifies real-time reasoning. Lower layers run periodic, deterministic tasks. Upper layers run event-driven or best-effort tasks. The end-to-end latency of a command that traverses several layers can be bounded by summing the stage delays:

$$L_{e2e} \le \sum_{j=1}^{k} \left( L_{\text{proc},j} + L_{\text{comm},j} + L_{\text{sampling},j} \right)$$

where $L_{\text{proc},j}$ is the processing time in layer $j$, $L_{\text{comm},j}$ is the transport delay into it, and $L_{\text{sampling},j}$ is the wait for the next dispatch at a periodic stage (up to one period). *[Inference: this additive bound is a conservative approximation. Tighter bounds depend on scheduling and middleware configuration.]*

Each additional layer on a time-critical path adds latency and jitter potential, which is why **hard real-time control paths are often kept short and flat**.

---

### Example: Layered Design in Code

The following sketch shows a layered structure in C++ with dependency inversion at the boundary between motion control and hardware. *[Inference: illustrative code. Real implementations add error handling, real-time constraints, and threading design.]*

```cpp
// ---------- L1: Hardware abstraction (lowest layer) ----------
// Interface owned by the layer ABOVE it (motion control) so that the
// dependency points downward at compile time via implementation only.
class MotorPort {
public:
  virtual ~MotorPort() = default;
  virtual void set_torque(double left, double right) = 0;
  virtual void read_encoders(double& left, double& right) = 0;
};

class CanMotorDriver : public MotorPort {   // hardware-specific
public:
  void set_torque(double left, double right) override { /* CAN frames */ }
  void read_encoders(double& left, double& right) override { /* CAN read */ }
};

// ---------- L2: Motion control ----------
class VelocityController {
public:
  explicit VelocityController(MotorPort& motors) : motors_(motors) {}
  void set_velocity(double linear, double angular) {
    // control law: compute wheel torques from the velocity error
    double left = 0.0, right = 0.0;  // placeholder computation
    motors_.set_torque(left, right);
  }
private:
  MotorPort& motors_;
};

// ---------- L3: Navigation ----------
class LocalPlanner {
public:
  explicit LocalPlanner(VelocityController& ctrl) : ctrl_(ctrl) {}
  void step(/* obstacle map, path */) {
    ctrl_.set_velocity(0.5, 0.0);           // uses only the layer below
  }
private:
  VelocityController& ctrl_;
};
```

**Explanation**

- `LocalPlanner` depends only on `VelocityController` (strict layering).
- `VelocityController` depends on the abstract `MotorPort`, not on CAN specifics. Replacing the driver (for example with a simulator) requires no change above L1.
- Swapping in a `SimulatedMotorDriver` supports testing each layer in isolation, a major benefit of layering.

---

### Enforcing Layer Rules

Layering that exists only on a diagram erodes quickly. Enforcement options:

| Mechanism | Description | Example approach *(verify tools)* |
| --- | --- | --- |
| **Package/module structure** | One package or directory per layer | `layer1_hal/`, `layer2_control/` |
| **Build-system visibility** | Build targets can only link against permitted lower layers | Bazel visibility, CMake target link restrictions |
| **Static dependency checks** | Tools verify that dependencies follow the rule | ArchUnit-style tests (JVM), dependency-linting scripts, include-graph analysis |
| **Architecture fitness functions** | Automated tests asserting structural properties | A CI test that fails on an upward include |
| **Code review checklists** | Human verification of boundary changes | Pull request template question about layer impact |
| **Interface-only exports** | Layers expose headers or packages for interfaces, hiding implementation | Public/internal header separation |

Illustrative dependency check *(sketch; adapt to your language and layout)*:

```python
#!/usr/bin/env python3
"""Fail if a lower layer includes a header from a higher layer."""
import pathlib, re, sys

LAYER_ORDER = ["layer1_hal", "layer2_control", "layer3_nav", "layer4_task"]
rank = {name: i for i, name in enumerate(LAYER_ORDER)}
include_re = re.compile(r'#include\s+"(layer\d_[a-z]+)/')

violations = []
for layer in LAYER_ORDER:
    for path in pathlib.Path(layer).rglob("*.[ch]pp"):
        for line in path.read_text(encoding="utf-8").splitlines():
            m = include_re.search(line)
            if m and rank[m.group(1)] > rank[layer]:
                violations.append(f"{path}: {layer} depends upward on {m.group(1)}")

if violations:
    print("\n".join(violations))
    sys.exit(1)
print("Layer dependency rules satisfied.")
```

---

### Benefits and Liabilities

| Benefits | Explanation |
| --- | --- |
| **Separation of concerns** | Each layer addresses one class of problem |
| **Replaceability** | A layer can be re-implemented behind its interface (new hardware, new planner) |
| **Testability** | Layers can be tested with stubs or simulators for the layer below |
| **Comprehensibility** | Developers can reason about one abstraction level at a time |
| **Team organization** | Layers map to team or skill boundaries (drivers, control, autonomy) |
| **Reuse** | Lower layers are reusable across products |
| **Standardization** | Well-defined interfaces enable supplier interchange |
| **Real-time reasoning** | Time-scale layering simplifies scheduling and timing analysis |

| Liabilities | Explanation |
| --- | --- |
| **Performance overhead** | Every crossing adds indirection, copying, or latency |
| **Cascading changes** | A change needed at the bottom can require changes in all layers above |
| **Pass-through layers** | Layers that only forward calls add cost without value |
| **Lack of independence** | A single deployable unit often couples layers at release time |
| **Poor fit for cross-cutting concerns** | Logging, security, and diagnostics do not sit neatly in one layer |
| **"Sinkhole" anti-pattern** | Most requests traverse all layers without meaningful processing *(a widely cited heuristic is that if the majority of requests are pure pass-through, the layering may be unjustified. Treat any specific percentage as a rule of thumb.)* |
| **Scalability limits** | Scaling one layer independently is difficult in a monolithic deployment |
| **Rigid data flow** | Reactive behaviors that need to bypass layers fit awkwardly |

---

### Cross-Cutting Concerns

Concerns such as logging, error handling, security, configuration, and diagnostics affect many layers. Approaches:

| Approach | Description | Trade-off |
| --- | --- | --- |
| **Vertical/open utility layer** | A shared layer usable by all others | Simple, but can become a dumping ground |
| **Interfaces plus injection** | Each layer receives services (logger, clock, configuration) through injected interfaces | Clean dependencies, more wiring |
| **Aspect-style or interceptor mechanisms** | Wrap layer calls with common behavior | Reduces duplication, can hide behavior |
| **Sidecar or separate service** | Concern handled by an independent process | Isolation, added infrastructure |
| **Standardized data and interfaces** | Common diagnostic and health message conventions across layers | Consistency, requires governance |

In robotics, **time** (a common clock or synchronization service), **diagnostics and health monitoring**, and **parameter/configuration handling** are typical cross-cutting concerns. Define them explicitly in the architecture documentation.

---

### Layers, Tiers, and Deployment

| Concept | Nature | Example |
| --- | --- | --- |
| **Layer** | Logical | Motion control layer |
| **Tier** | Physical / process boundary | MCU tier, edge computer tier, cloud tier |

Mapping layers to tiers is a deployment decision.

| Mapping | Description | Consideration |
| --- | --- | --- |
| **All layers in one process** | Monolithic deployment | Lowest latency, simplest deployment, weakest fault isolation |
| **Layers split across processes** | Inter-process communication between layers | Fault isolation, added latency and serialization |
| **Layers split across devices** | Lower layers on an MCU, upper layers on an edge computer | Real-time isolation, network and bus latency and failure modes to design for |
| **Layers spanning edge and cloud** | Fleet and mission layers in the cloud | Connectivity loss must be tolerated, with lower layers operating autonomously |

```mermaid
flowchart LR
    subgraph CLOUD["Cloud / facility tier"]
        FL["Fleet and mission layer"]
    end
    subgraph EDGE["Edge computer tier (Linux)"]
        TB["Task and behavior layer"]
        NP["Navigation and perception layer"]
    end
    subgraph MCUT["MCU tier (RTOS)"]
        MC["Motion control layer"]
        HAL["Hardware abstraction layer"]
    end

    FL <-->|"Wi-Fi / MQTT"| TB
    TB --> NP
    NP -->|"CAN"| MC
    MC --> HAL
```

**Design rule for distributed layering:** each layer boundary that becomes a network or bus boundary needs an explicit **interface contract** covering data format, rate, latency budget, and behavior on timeout or loss. Higher layers should tolerate degraded or missing input from lower layers, and lower layers should reach a **safe state** if higher layers stop responding (for example through a heartbeat or command-timeout mechanism).

---

### Relationship to Other Architectural Patterns

| Pattern | Relationship to layered architecture |
| --- | --- |
| **Hexagonal / ports and adapters / clean architecture** | Reinterpret layering with inverted dependencies so the domain core does not depend on infrastructure |
| **Client-server** | Often implemented as layers across a network boundary |
| **Microservices** | Replace horizontal layers with vertical, independently deployable services, each of which may be internally layered |
| **Pipe-and-filter** | Data-flow style. Layered style is call/use-oriented |
| **Event-driven / publish-subscribe** | Often used for communication between layers, or to avoid upward dependencies |
| **Blackboard / shared world model** | Layers may share a common data store, which changes coupling characteristics |
| **Component-based architecture** | Components can be grouped into layers for organization |
| **Microkernel / plug-in** | Core plus extensions, which can coexist with layered internals |
| **Behavior-based / subsumption** | Vertical behavior slices rather than horizontal abstraction layers |

In practice, real systems are **hybrids**: layered within components, event-driven between them, and deployed as several tiers.

---

### Documenting Layered Architectures

| Artifact | Content |
| --- | --- |
| **Layer diagram** | Layers, allowed dependencies, and explicitly permitted exceptions |
| **Layer responsibility table** | One row per layer with purpose, contents, and owner |
| **Interface specifications** | Contracts at each layer boundary, including timing and failure semantics |
| **Deployment view** | Mapping of layers to tiers, nodes, and communication paths |
| **Runtime scenarios** | Sequence of calls and messages through layers for key use cases, including fault handling |
| **Decision records** | Why these layers, why strict or relaxed, and why the safety function is outside the stack |
| **Enforcement description** | How the dependency rule is checked automatically |

In an arc42 document these map to the building block view (layers as level-1 blocks), the runtime view, the deployment view, and the decisions section. In C4 terms, layers usually appear as groupings of components within a container, or as containers when layers are deployed separately. *[Inference: mapping conventions vary by team.]*

---

### Evaluation and Trade-offs

Assess a layered design against the system's quality goals.

| Quality attribute | Effect of layering | Typical mitigation of downsides |
| --- | --- | --- |
| **Modifiability** | Positive when interfaces are stable | Keep interfaces narrow, version them |
| **Testability** | Positive with substitutable lower layers | Provide simulators and mocks per boundary |
| **Performance / latency** | Often negative because of crossings | Relax layering on hot paths, keep real-time paths short |
| **Real-time determinism** | Neutral to positive when layers align with time scales | Avoid blocking calls from fast layers into slow layers |
| **Availability / fault isolation** | Depends on deployment mapping | Split into processes or tiers, use watchdogs and timeouts |
| **Safety** | Depends on independence of safety functions | Keep safety functions orthogonal and independent |
| **Scalability** | Limited when deployed as one unit | Deploy layers as separate services where scaling matters |
| **Portability** | Positive through hardware abstraction | Maintain the abstraction interface carefully |
| **Security** | Layers provide checkpoints for enforcement | Enforce authentication and validation at layer boundaries deliberately |

**Decision guide (heuristic):**

| Situation | Layered architecture fit |
| --- | --- |
| Clear levels of abstraction, moderate performance demands, need for replaceable hardware or platforms | Strong |
| Very tight latency budget across the whole path | Use with caution. Keep critical paths flat |
| Requirements to scale or deploy parts independently | Consider service-oriented or event-driven styles alongside layering |
| Highly reactive, behavior-centric autonomy | Consider behavior-based or hybrid structures |
| Small system with few responsibilities | A lightweight or single-layer design may suffice |

---

### Design Workflow

```mermaid
flowchart TD
    A["1. Identify responsibilities and quality goals<br/>(safety, latency, portability, maintainability)"] --> B["2. Group responsibilities by abstraction level<br/>and rate of change"]
    B --> C["3. Order groups into candidate layers"]
    C --> D["4. Choose dependency rule<br/>(strict, relaxed, or inverted)"]
    D --> E["5. Define layer interfaces<br/>(data, timing, failure behavior)"]
    E --> F["6. Place cross-cutting concerns"]
    F --> G["7. Decide safety placement<br/>(orthogonal and independent where required)"]
    G --> H["8. Map layers to tiers and nodes"]
    H --> I["9. Validate with runtime scenarios<br/>and timing budgets"]
    I --> J{"Goals met?"}
    J -->|"No"| B
    J -->|"Yes"| K["10. Encode rules in build and CI checks"]
    K --> L["11. Document views and record decisions"]
```

---

### Best Practices

1. **Layer by abstraction and change rate,** not by arbitrary technical grouping.
2. **Keep the number of layers small** and justify each with a distinct responsibility.
3. **Define narrow, stable interfaces** at every boundary, including timing and failure semantics.
4. **Use dependency inversion** so lower layers can be replaced or simulated without changing upper layers.
5. **Enforce the dependency rule automatically** in the build or CI pipeline.
6. **Allow controlled exceptions,** document them, and review them periodically.
7. **Keep hard real-time paths short** and avoid blocking calls from fast layers into slower layers.
8. **Place safety functions independently** of the application layer stack where the safety concept requires it.
9. **Design for degraded operation:** upper layers tolerate missing lower-layer data, and lower layers reach a safe state when upper layers fail.
10. **Treat cross-cutting concerns explicitly** instead of letting them leak through layers.
11. **Test each layer in isolation** with simulators or stubs, then test integration across layers.
12. **Record layering decisions** (number of layers, strictness, placement of safety and cross-cutting concerns) as Architecture Decision Records.
13. **Measure the cost of layer crossings** on critical paths before relaxing or flattening the design.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Layers defined only on diagrams | Silent erosion, upward dependencies appear | Enforce rules with tooling |
| Too many thin layers | Pass-through code, latency, confusion | Merge layers that lack a distinct responsibility |
| Sinkhole pattern | Overhead without value | Reevaluate layering or allow relaxed access for simple requests |
| Leaky abstractions | Upper layers depend on lower-layer details | Design interfaces around what upper layers need, not what lower layers offer |
| Business or control logic in the wrong layer | Hard-to-change, hard-to-test code | Review responsibility tables during design and refactoring |
| Upward dependencies through shared globals | Hidden coupling | Use injected interfaces and callbacks |
| Ignoring cross-cutting concerns | Duplicated or inconsistent logging, security, and diagnostics | Define cross-cutting mechanisms early |
| Treating layers as tiers by default | Unplanned latency and failure modes | Decide the deployment mapping deliberately |
| Placing safety logic inside the application layer stack without independence | Safety evidence scope grows with every application change | Keep safety functions orthogonal and independently verifiable where required |
| Blocking calls from real-time layers into non-real-time layers | Missed deadlines | Use asynchronous, bounded-latency interfaces |
| Assuming layering guarantees modularity | Layers may still contain tangled internals | Apply modularity principles inside each layer as well |
| Unversioned layer interfaces | Breaking changes ripple upward | Version interfaces and manage compatibility |
| Over-reliance on layering for all structure | Poor fit for reactive or distributed behaviors | Combine with event-driven, component-based, or behavior-based patterns where appropriate |

---

### Conclusion

Layered architecture organizes a system by levels of abstraction with a one-directional dependency rule, delivering separation of concerns, replaceability, testability, and comprehensibility at modest conceptual cost. Its main liabilities are performance overhead, cascading changes, pass-through layers, and weak support for independent scaling and cross-cutting concerns. In robotics and automation, layering by time scale and criticality gives a natural structure: hardware abstraction and hard real-time control at the bottom, perception and navigation in the middle, task and mission logic above, with safety functions kept orthogonal and independent. The pattern works best when the number of layers is small and justified, interfaces are narrow and versioned, dependency rules are enforced by tooling, layer-to-tier deployment is decided deliberately, and time-critical paths are kept short. It is rarely used in isolation: real systems combine layering with event-driven communication, component-based composition, and, where needed, behavior-based or service-oriented structures.

**Related Topics**

- Hexagonal architecture, ports and adapters, and clean architecture
- Hardware abstraction layers and board support packages
- Three-layer robot architectures (reactive, executive, deliberative)
- Automation pyramid and ISA-95 / IEC 62264 levels
- Event-driven and publish-subscribe architectures
- Microservices and service-oriented architecture
- Component-based architecture and interface design
- Dependency inversion and dependency injection
- Architecture fitness functions and conformance checking
- Real-time scheduling and end-to-end latency analysis
- Safety architecture patterns (independent safety controller, watchdog, heartbeat)
- Cross-cutting concerns: logging, diagnostics, and configuration management