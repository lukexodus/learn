## Architecture Selection Guidelines


### Overview

Selecting a robot control architecture is a systems-engineering decision that balances task requirements, environmental uncertainty, timing constraints, safety obligations, team capability, and long-term maintainability. No single architecture is universally superior. The goal of selection guidelines is to convert project requirements into a defensible choice among candidate paradigms, and to document the rationale so it can be revisited when requirements change.

The candidate paradigms typically considered are:

- **Deliberative (sense-plan-act)**: builds a world model, plans, then executes.
- **Reactive / behavior-based (for example, subsumption)**: maps sensing directly to action through layered behaviors, with little or no explicit world model.
- **Hybrid deliberative/reactive (for example, three-layer architectures)**: combines a deliberative planner, a sequencing executive, and a reactive skill layer.
- **Hierarchical multi-rate reference architectures (for example, 4D/RCS, NASREM)**: uniform functional nodes organized by planning horizon and resolution.
- **Layered coupled architectures (for example, CLARAty)**: a declarative decision layer coupled with a procedural, object-oriented functional layer.
- **Component/graph middleware architectures (for example, ROS 2 node graphs)**: publish/subscribe components rather than fixed layers.
- **Learning-based and hybrid learned architectures**: learned policies or perception embedded in a modular skeleton or used end-to-end.

**Key Points**

- Selection should be requirement-driven, not technology-driven.
- Most real systems are hybrids; the practical question is where to place boundaries and which time scales each layer serves.
- Exact thresholds in this material are heuristics, and should be validated by prototyping and measurement for the target platform.

---

### Selection Workflow

```mermaid
flowchart TD
    A["Define mission and operational design domain"] --> B["Elicit requirements: timing, safety, autonomy level"]
    B --> C["Characterize environment: dynamics, uncertainty, observability"]
    C --> D["Identify constraints: compute, team, legacy, certification"]
    D --> E["Shortlist candidate paradigms"]
    E --> F["Score candidates against weighted criteria"]
    F --> G["Prototype critical paths and measure"]
    G --> H{"Meets requirements?"}
    H -- "No" --> I["Revise candidate or boundaries"]
    I --> E
    H -- "Yes" --> J["Document decision and rationale"]
    J --> K["Define revisit triggers"]
```

The steps below expand each stage.

#### Step 1: Define Mission and Operational Design Domain

State what the robot must do and under what conditions. The operational design domain (ODD) is the set of environments, speeds, weather, payloads, and interaction conditions the system is designed to handle. A narrow, structured ODD (a fenced warehouse cell) supports simpler architectures than an open, unstructured one (off-road navigation among people).

#### Step 2: Elicit Requirements

Capture requirements as measurable quantities:

| Requirement class | Example measurable statement |
| --- | --- |
| Reaction latency | Stop within a given distance from a detected obstacle at maximum speed |
| Control rate | Joint servo loop at a specified rate with bounded jitter |
| Planning horizon | Plan routes spanning minutes to hours |
| Autonomy level | Fully autonomous, supervised, or teleoperated with assistance |
| Safety integrity | Applicable functional-safety and assurance standards |
| Availability | Required uptime and degraded-mode behavior |
| Adaptability | Ability to add tasks, robots, or sensors after deployment |

#### Step 3: Characterize the Environment

Key environmental properties:

- **Observability**: can the state relevant to the task be sensed directly, or must it be inferred?
- **Dynamics**: how fast does the environment change relative to the robot's decision rate?
- **Structure**: is it engineered and predictable, or unstructured and novel?
- **Multi-agent presence**: are other robots, vehicles, or humans acting?
- **Predictability of outcomes**: how reliable are action models?

#### Step 4: Identify Constraints

Include compute budget, power, communication links (latency, bandwidth, dropouts), certification obligations, existing codebases, team expertise, and vendor or middleware mandates.

---

### Paradigm Characteristics

| Paradigm | Strengths | Weaknesses | Typical fit |
| --- | --- | --- | --- |
| Deliberative | Optimal or goal-directed plans, explicit reasoning, verifiable plans | Latency, brittleness to model error, poor reactivity in dynamic settings | Structured, slowly changing environments; offline planning |
| Reactive / behavior-based | Fast response, robustness, minimal modeling | Difficult to achieve long-horizon goals, emergent behavior hard to predict and verify | Simple tasks in cluttered or dynamic settings; low-cost platforms |
| Hybrid (three-layer) | Combines goal-directed planning with fast reflexes; widely understood | Interface between layers needs careful design; risk of inconsistent world views | General-purpose mobile and manipulation robots |
| Hierarchical multi-rate (4D/RCS, NASREM) | Explicit time scaling, uniform node structure, clear command/status flow, operator insertion points | Heavy modeling effort, possible slow propagation of high-level responses | Large, multi-echelon systems; teams needing systematic decomposition |
| Coupled layered (CLARAty) | Global resource-aware planning with modular reusable functional code | Planner integration complexity; requires disciplined class design | Multi-platform research programs and resource-constrained missions |
| Component graph (ROS 2) | Rapid integration, large ecosystem, flexible topology | Not an architecture by itself; real-time behavior depends on configuration | Prototyping through production with disciplined design |
| Learning-based | Handles perception and behavior hard to hand-code | Limited inspectability, data dependence, validation difficulty | Perception-heavy tasks; components inside a monitored skeleton |

Component graph frameworks are a *software substrate* rather than a control paradigm: a hybrid or hierarchical architecture is typically implemented on top of one.

---

### Decision Criteria and Heuristics

#### Timing and Reactivity

Compare the required reaction time with the end-to-end latency of a deliberative path. If the deliberative path cannot meet the requirement, a reactive layer or dedicated fast path is needed. The stopping-distance relation makes this quantitative:

$$d_{stop} = v \cdot L_{total} + \frac{v^2}{2a}$$

where $v$ is speed, $L_{total}$ is total reaction latency, and $a$ is achievable deceleration. If measured $L_{total}$ of the planning path yields an unacceptable $d_{stop}$, safety-relevant reactions should not depend on that path.

**Example**

A mobile robot moves at $v = 2\ \text{m/s}$ with $a = 2\ \text{m/s}^2$. With a planning-path latency of $L_{total} = 0.5\ \text{s}$:

$$d_{stop} = 2 \cdot 0.5 + \frac{4}{4} = 1 + 1 = 2\ \text{m}$$

A dedicated reflex path with $L_{total} = 0.05\ \text{s}$ gives:

$$d_{stop} = 2 \cdot 0.05 + 1 = 1.1\ \text{m}$$

The reflex path recovers 0.9 m of margin, which supports placing obstacle-triggered stopping in a reactive layer. This assumes constant deceleration and ignores brake ramp-up; real values vary.

#### Environmental Uncertainty and Dynamics

| Environment | Guidance |
| --- | --- |
| Structured, static, well modeled | Deliberative or hierarchical planning is effective |
| Structured but with occasional disturbances | Hybrid with replanning triggers |
| Unstructured and highly dynamic | Strong reactive layer plus deliberative guidance |
| Partially observable | Explicit world model with state estimation; consider probabilistic planning |

#### Task Horizon and Complexity

Long-horizon, multi-step, resource-constrained tasks (missions with energy and time windows) benefit from an explicit planner and executive. Short-horizon, single-behavior tasks (wall following, line tracking) may need only reactive control.

#### Safety and Assurance

- Favor architectures where an **independent safety monitor** with a simple, verifiable design can override the main stack.
- Avoid placing unverifiable components (for example, large learned models) on the sole path to actuators without runtime monitoring.
- Choose structures that make interfaces explicit so each can be tested, simulated, and traced to requirements.
- Consult the applicable standards for the domain, such as ISO 26262, ISO 21448, ISO 10218 and ISO/TS 15066 for industrial robots and collaborative operation, and UL 4600 for autonomous products. Clause details and revision status should be verified against the current versions.

#### Scalability and Multi-Robot Operation

Hierarchical echelon models scale naturally to teams through command and status flow between levels. Graph architectures scale through decentralized topics but require deliberate design of coordination and namespace management.

#### Reuse and Maintainability

If the same software must run on several robot platforms, prioritize hardware abstraction, generic algorithm classes, and stable interfaces, as emphasized by coupled layered architectures.

#### Team and Ecosystem Factors

Available expertise, library ecosystems, tooling, and vendor support often dominate technical differences among reasonable candidates. [Inference: for many teams, ecosystem maturity has a larger practical effect on schedule than architectural elegance.]

---

### Weighted Decision Matrix

A weighted scoring matrix makes the trade-off explicit and auditable. Let criterion $j$ have weight $w_j$ (with $\sum_j w_j = 1$) and candidate $i$ have score $s_{ij}$ on a fixed scale. The total score is:

$$S_i = \sum_{j} w_j \, s_{ij}$$

**Example**

Criteria and weights for an indoor delivery robot: reactivity 0.30, long-horizon planning 0.15, safety verifiability 0.25, development speed 0.20, reuse 0.10. Scores on a 1 to 5 scale:

| Criterion | Weight | Reactive | Three-layer hybrid | Deliberative |
| --- | --- | --- | --- | --- |
| Reactivity | 0.30 | 5 | 4 | 2 |
| Long-horizon planning | 0.15 | 1 | 4 | 5 |
| Safety verifiability | 0.25 | 2 | 4 | 4 |
| Development speed | 0.20 | 4 | 3 | 3 |
| Reuse | 0.10 | 2 | 4 | 3 |

Totals:

- Reactive: $0.30\cdot5 + 0.15\cdot1 + 0.25\cdot2 + 0.20\cdot4 + 0.10\cdot2 = 1.5 + 0.15 + 0.5 + 0.8 + 0.2 = 3.15$
- Three-layer hybrid: $0.30\cdot4 + 0.15\cdot4 + 0.25\cdot4 + 0.20\cdot3 + 0.10\cdot4 = 1.2 + 0.6 + 1.0 + 0.6 + 0.4 = 3.80$
- Deliberative: $0.30\cdot2 + 0.15\cdot5 + 0.25\cdot4 + 0.20\cdot3 + 0.10\cdot3 = 0.6 + 0.75 + 1.0 + 0.6 + 0.3 = 3.25$

The hybrid ranks highest under these weights. The scores are subjective illustrations, so run a sensitivity analysis by varying weights to see whether the ranking is stable.

```python
from typing import Dict

def weighted_scores(weights: Dict[str, float],
                    scores: Dict[str, Dict[str, float]]) -> Dict[str, float]:
    """Return total weighted score per candidate."""
    total_w = sum(weights.values())
    if abs(total_w - 1.0) > 1e-9:
        raise ValueError(f"Weights must sum to 1.0, got {total_w}")
    return {
        cand: sum(weights[c] * s[c] for c in weights)
        for cand, s in scores.items()
    }

weights = {"reactivity": 0.30, "planning": 0.15, "safety": 0.25,
           "dev_speed": 0.20, "reuse": 0.10}
scores = {
    "reactive": {"reactivity": 5, "planning": 1, "safety": 2, "dev_speed": 4, "reuse": 2},
    "hybrid":   {"reactivity": 4, "planning": 4, "safety": 4, "dev_speed": 3, "reuse": 4},
    "delib":    {"reactivity": 2, "planning": 5, "safety": 4, "dev_speed": 3, "reuse": 3},
}

for name, total in sorted(weighted_scores(weights, scores).items(),
                          key=lambda kv: kv[1], reverse=True):
    print(f"{name}: {total:.2f}")
```

**Output**



```
hybrid: 3.80
delib: 3.25
reactive: 3.15
```

---

### Selection by Application Scenario

| Scenario | Characteristics | Suggested starting point |
| --- | --- | --- |
| Industrial manipulator cell | Structured, deterministic, high-rate servo, strict safety | Hierarchical task/motion/servo split with a hard real-time control layer and safety-rated monitoring |
| Warehouse mobile robot fleet | Semi-structured, multi-robot, throughput-driven | Three-layer hybrid per robot, plus fleet-level supervisory layer |
| Outdoor unmanned ground vehicle | Unstructured, dynamic, long routes, perception-heavy | Hierarchical multi-rate (4D/RCS-style) or hybrid with strong perception and world model |
| Planetary or remote rover | High communication latency, tight resources, autonomy needed | Coupled decision/functional layers with resource-aware planning (CLARAty-style) |
| Consumer service robot | Cost-sensitive, human-facing, varied tasks | Hybrid built on a component graph, with behavior trees for task logic |
| Swarm or simple educational robots | Limited compute, simple behaviors | Reactive or behavior-based |
| Teleoperated or supervised systems | Human in the loop, variable autonomy | Hierarchical with operator insertion at multiple levels |
| Perception-dominated tasks | Complex sensing, difficult to hand-code | Modular skeleton with learned perception, wrapped by rule-based monitors |

These are starting points to be refined through prototyping, not prescriptions.

---

### Mapping Requirements to Architectural Features

| If you need... | Then favor... |
| --- | --- |
| Hard real-time control | Dedicated real-time execution context for servo loops, isolated from planning |
| Fast obstacle response | Reactive layer or fast-path safety controller bypassing planning |
| Long-horizon planning with resources | Explicit planner and executive with resource models |
| Operator override at several levels | Hierarchical command/status interfaces |
| Cross-platform code reuse | Hardware abstraction layer and object-oriented capability classes |
| Fault tolerance | Redundancy, independent monitor, defined minimal-risk fallback |
| Rapid prototyping | Component-graph middleware with existing packages |
| Multi-robot coordination | Standardized message contracts and a supervisory layer |
| Explainability and auditing | Explicit interfaces, logged decisions, inspectable planners |

---

### Prototype and Validate

Before committing, validate the riskiest assumptions:

1. **Critical-path latency**: instrument timestamps at each stage and measure the distribution, not just the mean, including worst-case percentiles.
2. **Integration effort**: implement one representative vertical slice (sensor to actuator) through the candidate architecture.
3. **Fault injection**: drop sensor data, delay messages, and kill components to verify degraded-mode behavior.
4. **Simulation and replay**: confirm that logged data can be replayed through the architecture for regression testing.
5. **Scaling test**: add a second robot, sensor, or task and observe the change required.

Measured behavior depends on hardware, operating system scheduling, middleware configuration, and load, so results should be re-measured on the target platform rather than assumed from other systems.

---

### Architecture Decision Record

Document the decision so that it can be audited and revisited. A minimal record:

```markdown
### ADR-001: Control Architecture

**Status**: Accepted

**Context**: Indoor delivery robot, shared spaces with people, speed up to 2 m/s,
fleet of tens of units, small software team.

**Decision**: Three-layer hybrid architecture implemented on a component-graph
middleware, with an independent safety controller on the actuator path.

**Alternatives Considered**: Purely reactive; purely deliberative.

**Rationale**: Weighted matrix (see analysis), latency budget for obstacle
stopping, team familiarity with the middleware ecosystem.

**Consequences**: Requires explicit interface contracts between layers;
fleet supervisor is a separate component; safety controller must be
maintained independently.

**Revisit Triggers**: Speed increase beyond design limit, ODD expansion to
outdoor use, change in applicable safety standard.
```

---

### Common Pitfalls

- Choosing an architecture by fashion or familiarity without deriving requirements.
- Conflating a middleware framework with a control architecture.
- Assigning safety-critical reactions to a path with unbounded or unmeasured latency.
- Over-engineering a full hierarchical architecture for a simple, structured task.
- Under-engineering a purely reactive design for long-horizon, resource-constrained missions.
- Copying level counts, rates, and thresholds from published systems without re-deriving them.
- Treating scoring matrices as objective; unexamined weights can encode bias toward a preferred answer.
- Omitting revisit triggers, so that the architecture persists after requirements have changed.

---

### Design Guidance Summary

1. Begin with the ODD and measurable requirements.
2. Derive latency budgets and identify which functions need a fast path.
3. Shortlist two or three candidates and score them with explicit, reviewed weights.
4. Separate the safety path from the primary stack.
5. Prototype a vertical slice and measure before committing.
6. Record the decision, alternatives, and revisit triggers.
7. Expect to evolve the architecture; keep interfaces explicit so components can be replaced.

---

### Related Topics

- Three-Layer (3T) Architectures
- Subsumption and Behavior-Based Architectures
- Hybrid Deliberative/Reactive Architectures
- Reference Architectures: 4D/RCS, NASREM, and CLARAty
- Autonomy Stack Reference Models
- Behavior Trees and Hierarchical State Machines
- Runtime Assurance and Safety Monitoring
- Latency Budgeting and Real-Time Scheduling
- Architecture Trade-off Analysis Methods (ATAM)
- Simulation-Based Architecture Validation