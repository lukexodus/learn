## Purpose of Modeling and Levels of Abstraction


### Overview

A **model** is a purposeful, simplified representation of a system, its environment, or a process, built so that questions about the real thing can be answered more cheaply, earlier, or more safely than by experimenting on the real thing. In robotics and automation, the "real thing" is often expensive, dangerous, slow to reset, or not yet built: a six-axis arm, a fleet of autonomous mobile robots (AMRs), a packaging line, a surgical manipulator.

**Abstraction** is the deliberate omission of detail that is irrelevant to the question being asked. A **level of abstraction** is a consistent choice of what is kept and what is dropped. A single system is normally described by many models at different levels, each answering different questions.

A useful summary is the attribution commonly credited to George Box: all models are wrong, but some are useful. A model is judged by fitness for purpose, not by completeness.

**Key Points**

- Every model exists to serve a stated purpose; a model without a purpose cannot be judged as good or bad.
- Abstraction removes detail that does not affect the question; it does not remove correctness.
- Different questions require different levels of abstraction, and one system needs a family of related models.
- Models at adjacent levels must be kept consistent through explicit relationships (refinement, allocation, traceability).
- Higher fidelity is not automatically better: it costs more to build, run, and maintain, and can hide the essential structure.
- A model is valid only for its intended use and within its stated assumptions and operating range.

### Why Model: The Purposes of Modeling

| Purpose | Question Answered | Robotics / Automation Example |
| --- | --- | --- |
| Understanding | What is this system and how do its parts relate? | Block diagram of a mobile manipulator: base, arm, gripper, sensors, compute |
| Communication | Can stakeholders share one view? | Concept-of-operations diagram for a warehouse cell shared by operators, safety engineers, and integrators |
| Specification | What must the system do and satisfy? | Interface and requirement models for a pick-and-place skill |
| Design and trade-off | Which architecture or parameter set is best? | Comparing a centralized versus distributed fleet controller |
| Prediction and analysis | How will it behave? | Simulating stopping distance, cycle time, or battery drain |
| Verification | Does the design satisfy requirements? | Model checking that a safety state machine never enables the drive in an e-stop state |
| Validation | Does the system meet real needs? | Digital-twin scenarios comparing simulated and observed throughput |
| Synthesis / generation | Can artifacts be produced automatically? | Generating controller code, ROS 2 interface stubs, or PLC logic from a model |
| Documentation and knowledge retention | How do we preserve design intent? | Architecture models linked to rationale and requirements |
| Training and operation | Can people learn or supervise the system safely? | Operator training simulator, runtime monitoring against a reference model |
| Risk reduction | Can we find failures before hardware exists? | Fault injection in simulation, hazard scenario analysis |

#### Descriptive, Predictive, and Prescriptive Models

- **Descriptive models** record structure or behavior as it is or as intended (block definitions, state machines, sequence diagrams).
- **Predictive (analytical) models** compute quantities such as dynamics, timing, reliability, or energy.
- **Prescriptive models** drive action: they are executed, transformed, or used to generate code and configuration (model-based design, code generation, planners).

A single artifact can play more than one role, but its purpose should be stated so readers know how much to trust it.

#### Benefits and Costs

Benefits:

- Earlier defect discovery, when change is cheap.
- Reduced physical prototyping and risk during commissioning.
- Shared vocabulary across mechanical, electrical, software, and safety disciplines.
- Traceable, analyzable design decisions.
- Reusable assets across product variants.

Costs and risks:

- Modeling effort, tooling, and training.
- Models that drift out of sync with the real system.
- False confidence when a model is used outside its validity range.
- Over-modeling: elaborate models that no one uses to make a decision.

[Inference] Modeling effort tends to pay off most where the system is complex, safety-critical, multi-disciplinary, or produced in variants; for small, short-lived scripts, lightweight sketches may be the better investment.

### Model Fitness for Purpose

A model should be evaluated against a stated context rather than in the abstract. Four properties are commonly discussed:

| Property | Meaning | Typical Check |
| --- | --- | --- |
| Validity | Represents the aspects that matter for the question | Compare predictions with measurements or expert review |
| Fidelity | Level of detail and accuracy of the represented behavior | Error bounds against reference data |
| Tractability | Can be built, analyzed, and executed within available time and compute | Solve time, model size |
| Consistency | Does not contradict related models | Cross-model checks, traceability |

The **validity envelope** (the range of inputs, operating conditions, and assumptions under which the model is trusted) should be recorded with the model. For example, a rigid-body vehicle model may be valid at low speeds on dry flooring and invalid during wheel slip.

### Levels of Abstraction

#### The Idea

Abstraction levels are ordered by how much detail is retained. Moving up hides implementation and physical detail and emphasizes intent and structure. Moving down adds detail and constraints until something can be built, coded, or simulated to a required accuracy.

There are two distinct, orthogonal senses of "level" that should not be confused:

1. **Abstraction level (detail):** how much of the system's internal detail is shown.
2. **Decomposition level (scope):** how many subsystem layers are expanded (system, subsystem, component).

A high-abstraction model of a single component and a low-abstraction model of the whole system are both possible.

#### A Common Layered View

```mermaid
flowchart TD
    A["Level 0: Context and Mission - stakeholders, goals, operational environment"] --> B["Level 1: System Requirements and Functions - what the system must do"]
    B --> C["Level 2: Logical / Functional Architecture - functions, interfaces, data and control flow"]
    C --> D["Level 3: Physical / Platform Architecture - hardware, software components, allocation"]
    D --> E["Level 4: Detailed Design - algorithms, state machines, equations, schematics, CAD"]
    E --> F["Level 5: Implementation - source code, PLC logic, firmware, hardware build"]
    F --> G["Level 6: Runtime / Deployed Instance - configured robots, parameters, logs"]
```

| Level | Focus | Typical Questions | Typical Notations |
| --- | --- | --- | --- |
| 0. Context / mission | Why the system exists and where it operates | Who are the stakeholders? What is in scope? | Context diagram, use cases, concept-of-operations (ConOps) |
| 1. Requirements / functions | What must be achieved | What capabilities, constraints, and quality attributes are needed? | Requirement models, use cases, functional flow |
| 2. Logical architecture | How functions interact, independent of technology | Which functions exist and what do they exchange? | SysML block definition and internal block diagrams, activity diagrams |
| 3. Physical / platform architecture | Which components realize the functions | What runs where? What are the interfaces and budgets? | Deployment diagrams, hardware block diagrams, interface control documents |
| 4. Detailed design | Behavior and structure at engineering precision | What are the algorithms, equations, timing, tolerances? | State machines, dynamics models, schematics, CAD, class diagrams |
| 5. Implementation | Executable and buildable artifacts | Does the code and hardware realize the design? | Source code, PLC languages, firmware, bills of materials |
| 6. Runtime instance | Actual deployed system | What is the current state and configuration of this unit? | Configuration records, telemetry, logs, digital twin state |

Real programs vary the number and names of levels. Systems engineering standards and methods (for example ISO/IEC/IEEE 15288 processes, the V-model, and architecture frameworks) use their own terminology; treat the table above as a teaching structure, not a mandatory scheme.

#### A Worked Example: Autonomous Mobile Robot Stopping

The same behavior, "the robot stops for a person", can be modeled at several levels:

| Level | Model Content |
| --- | --- |
| Mission / context | The AMR shares aisles with workers; collisions must be avoided |
| Requirement | The AMR shall stop within 0.8 m when a person enters the protective zone at 1.5 m/s (illustrative value) |
| Logical | Function "Detect person" sends "Protective stop request" to function "Command motion"; latency budget allocated |
| Physical | Lidar → safety controller → motor drive; safety controller is a certified device; non-safety navigation stack runs on the main computer |
| Detailed | Safety state machine with states Running, Protective Stop, Restart Pending; deceleration profile and timing equations |
| Implementation | Safety PLC program and drive parameters |
| Runtime | Serial number 0042 with configured zone geometry and firmware versions |

Each level answers a question the others cannot answer as well: the requirement level supports stakeholder agreement, the physical level supports hazard analysis of the architecture, and the detailed level supports timing calculation.

#### Kinematic vs Dynamic vs Contact-Level Models of a Manipulator

The same arm can be represented at increasing fidelity:

| Model | Retained | Omitted | Suitable For |
| --- | --- | --- | --- |
| Geometric / reachability | Link lengths, joint limits, workspace | Motion, forces | Cell layout, reach studies |
| Kinematic | Position/velocity relations between joints and end-effector | Masses, forces, compliance | Path planning, collision checking, coordinate frames |
| Rigid-body dynamic | Inertia, gravity, joint torque relations | Elasticity, backlash, friction details | Controller design, torque sizing |
| Detailed dynamic | Friction, backlash, flexibility, actuator dynamics, sensor noise | Some contact and thermal effects | High-accuracy control tuning, vibration analysis |
| Contact / multi-physics | Contact mechanics, thermal, electrical, and wear effects | Little | Grasping physics, fatigue, thermal design |

The rigid-body dynamic model is commonly written as:

$$M(q)\ddot{q} + C(q,\dot{q})\dot{q} + g(q) = \tau$$

where $q$ is the vector of joint positions, $M(q)$ the inertia matrix, $C(q,\dot{q})\dot{q}$ the Coriolis and centrifugal terms, $g(q)$ gravity torques, and $\tau$ the joint torques. Dropping the inertial terms leaves a static torque model; dropping dynamics altogether leaves a kinematic model. Each removal is an abstraction choice justified by the question and by the operating regime (slow motions make dynamics less important).

### Dimensions of Abstraction

Abstraction is not one scale. A modeling decision typically adjusts several independent dimensions:

| Dimension | Low-Detail End | High-Detail End | Robotics Example |
| --- | --- | --- | --- |
| Structural | Black box | Fully decomposed components | Perception module vs camera driver, feature extractor, tracker |
| Behavioral | Input/output relation, contract | Full state-transition or continuous dynamics | "Stops on person detection" vs a hybrid automaton |
| Temporal | Untimed ordering | Continuous or cycle-accurate timing | Sequence of skills vs 1 kHz control loop jitter |
| Spatial | Topological graph | Metric geometry, meshes | Roadmap of stations vs occupancy grid with footprints |
| Data | Symbolic values | Concrete types, units, precision | "Position" vs `float32` in meters in a named frame |
| Physical | Abstract resource | Multi-physics | "Battery has capacity" vs electrochemical model |
| Uncertainty | Deterministic | Probabilistic / noisy | Ideal sensor vs noise and false-detection models |
| Environment | Fixed scenario | Rich stochastic world | One scripted aisle vs randomized human traffic |
| Discipline view | Single viewpoint | Integrated multi-domain | Software-only vs mechanical, electrical, and software co-model |

Making dimensions explicit helps decide what to change when a model is too coarse or too heavy.

### Abstraction Mechanisms

Common techniques for creating and relating levels:

- **Encapsulation and interfaces:** expose a contract (inputs, outputs, guarantees) and hide internals.
- **Decomposition and composition:** split a system into parts and define how parts assemble.
- **Generalization and specialization:** capture common structure in a general type with variants (for example, a generic `Gripper` with vacuum and parallel-jaw specializations).
- **Aggregation of state:** merge many fine states into a few coarse states (for example, "Faulted" covering many specific error codes).
- **Time abstraction:** replace continuous or high-rate behavior with events or ordering.
- **Parameterization:** represent families of designs by parameters instead of separate models.
- **Views and viewpoints:** show different concerns (structure, behavior, safety, deployment) over the same underlying model.
- **Layering:** organize functions so each layer depends only on the layer below (for example, hardware abstraction, skills, tasks, mission).

### Relating Models Across Levels

Multiple levels are only useful if the links between them are defined.

| Relationship | Meaning | Example |
| --- | --- | --- |
| Refinement | A lower-level model adds detail but must preserve properties of the higher-level one | A state machine refined with timing while still satisfying "never drive while e-stop active" |
| Abstraction (inverse of refinement) | A higher-level model is derived by hiding detail | Summarizing a detailed controller as a contract |
| Allocation | A function or requirement is assigned to a component | "Detect person" allocated to lidar plus safety controller |
| Realization | A design element implements a logical element | ROS 2 node realizes the "Plan path" function |
| Satisfaction / verification | Model or evidence supports a requirement | Simulation result supports stopping-distance requirement |
| Traceability | Typed links between artifacts across levels | Requirement ↔ function ↔ component ↔ test |
| Abstraction-consistency | Coarse model over-approximates or correctly summarizes the fine model | Conservative bound on latency |

A key concept is **conservative abstraction**: if a property holds for an over-approximation (a model that allows at least all behaviors of the detailed system), it holds for the detailed system. If it fails only in the over-approximation, the failure may be spurious and may require refinement. [Inference] In safety analysis, conservative (worst-case) abstractions are usually preferred, at the cost of some pessimism.

```mermaid
flowchart LR
    R[Requirements Model] -->|allocated to| L[Logical Architecture]
    L -->|realized by| P[Physical Architecture]
    P -->|refined into| D[Detailed Design Models]
    D -->|generates / implemented as| I[Code and Hardware]
    D -->|simulated / analyzed against| R
    I -->|tested against| R
    D -.->|abstracted into contract| L
```

### Abstraction and the Lifecycle

Model use shifts along the development process:

| Phase | Dominant Model Purposes | Typical Abstraction |
| --- | --- | --- |
| Concept | Understanding, communication, feasibility | High: context, capabilities, rough sizing |
| Requirements | Specification, stakeholder agreement | High to medium: functions, constraints, scenarios |
| Architecture | Design trade-offs, allocation, interface definition | Medium: logical and physical architecture |
| Detailed design | Analysis, synthesis | Low: equations, state machines, schematics, CAD |
| Implementation | Generation, code and hardware realization | Very low: code and build artifacts |
| Integration and test | Verification, hardware-in-the-loop | Mixed: co-simulation with real components |
| Operation | Monitoring, diagnosis, prediction, updates | Runtime instance, digital twin |
| Maintenance / evolution | Impact analysis, variant management | All levels, kept consistent |

Robotics projects often move between simulation-only, software-in-the-loop, hardware-in-the-loop, and full physical testing; each is a different mix of modeled and real elements.

### Fidelity Selection

#### The Trade-Off

Higher fidelity gives more accurate predictions but increases model-building cost, parameter identification effort, simulation time, and the risk of hidden errors in unused detail. Lower fidelity is faster and easier to reason about but can miss effects that matter.

$$\text{Value of a model} \approx \text{decision quality gained} - \text{cost to build, run, and maintain}$$

This expression is a conceptual heuristic, not a computable formula.

#### Selection Heuristics

1. **Start from the decision.** Write down the question the model must answer and the acceptable error.
2. **Begin with the simplest model that could answer it.** Add detail only when a specific discrepancy or risk justifies it.
3. **Identify dominant effects.** For a mobile robot at low speed, kinematics may suffice; for high-speed cornering or heavy payloads, tire slip and load dynamics may dominate.
4. **Check time-scale separation.** Fast dynamics (current loops) can often be abstracted when studying slow behavior (route planning), and slow variables can be treated as constants when studying fast behavior.
5. **Validate against data or a higher-fidelity model** before using the model for decisions.
6. **Use multi-fidelity sets.** Fast, coarse models for exploration and optimization, high-fidelity models for final verification.
7. **Document validity limits.**

#### Model Reduction Example: Motor Speed Control

A DC motor with electrical and mechanical dynamics has a second-order transfer function from voltage to angular speed:

$$G(s) = \frac{\omega(s)}{V(s)} = \frac{K}{(Ls + R)(Js + b) + K^2}$$

where $L$ is armature inductance, $R$ resistance, $J$ rotor inertia, $b$ viscous friction, and $K$ the motor constant. If the electrical time constant $L/R$ is much smaller than the mechanical time constant, the inductance can be neglected, which reduces the model to first order:

$$G(s) \approx \frac{K}{RJ s + (Rb + K^2)}$$

This is an abstraction justified by time-scale separation. It is valid when the control bandwidth is well below the electrical dynamics, and it becomes invalid for very fast current-loop design.

### Practical Example: Comparing Two Abstraction Levels of the Same Behavior

The script below models stopping distance at two levels for the same requirement (stop within a limit when a person is detected). The coarse model uses a constant deceleration and a fixed latency. The refined model adds a ramp-up of deceleration (limited jerk) and a sensor-plus-communication latency with a worst-case value. Comparing the two shows how an over-optimistic abstraction can pass a requirement that the refined model fails.

```python
def stop_distance_coarse(v0, decel, latency):
    """Constant deceleration after a fixed latency."""
    return v0 * latency + v0 ** 2 / (2.0 * decel)


def stop_distance_refined(v0, decel_max, jerk, latency, dt=0.001):
    """Deceleration ramps up at 'jerk' until decel_max, after latency."""
    x = v0 * latency          # distance covered during latency
    v = v0
    a = 0.0                   # current deceleration magnitude
    while v > 0.0:
        a = min(a + jerk * dt, decel_max)
        v = max(v - a * dt, 0.0)
        x += v * dt
    return x


v0 = 1.5            # m/s
decel = 2.0         # m/s^2
jerk = 4.0          # m/s^3 (illustrative)
limit = 0.8         # m (illustrative requirement)

coarse = stop_distance_coarse(v0, decel, latency=0.10)
refined = stop_distance_refined(v0, decel, jerk, latency=0.25)

print(f"Coarse model  : {coarse:.3f} m -> {'PASS' if coarse <= limit else 'FAIL'}")
print(f"Refined model : {refined:.3f} m -> {'PASS' if refined <= limit else 'FAIL'}")
```

**Output**

```text
Coarse model  : 0.713 m -> PASS
Refined model : 0.968 m -> FAIL
```

The values are approximate and depend on the integration step. The refined figure combines a longer worst-case latency (0.25 s versus 0.10 s) and a finite deceleration ramp. The lesson is not that the refined model is "right" in general, but that the coarse model omitted effects (latency margin and jerk limit) that were dominant for this requirement. The choice between them should be justified by measured latency and actuator data, and the coarse model can remain useful for early exploration when its assumptions are recorded.

### Practical Example: Representing Abstraction Levels in Code

Software architectures for robots often mirror abstraction levels through interfaces. The sketch below defines a high-level `Skill` contract, independent of the mechanism, and a low-level implementation. Higher levels depend only on the contract.

```python
from abc import ABC, abstractmethod
from dataclasses import dataclass


@dataclass
class SkillResult:
    success: bool
    reason: str = ""


class NavigateSkill(ABC):
    """Abstract contract used by the task/mission level."""

    @abstractmethod
    def navigate_to(self, goal_name: str, timeout_s: float) -> SkillResult:
        ...


class GraphNavigator(NavigateSkill):
    """Coarse implementation: topological graph, no geometry."""

    def __init__(self, edges):
        self.edges = edges  # dict: node -> list of neighbor nodes

    def navigate_to(self, goal_name, timeout_s):
        reachable = goal_name in self.edges
        return SkillResult(reachable, "" if reachable else "unknown node")


class MetricNavigator(NavigateSkill):
    """Finer implementation: would call a metric planner and controller."""

    def navigate_to(self, goal_name, timeout_s):
        # Placeholder for planning on an occupancy grid and executing motion.
        return SkillResult(False, "not implemented in this sketch")


def run_mission(nav: NavigateSkill, stations):
    for s in stations:
        r = nav.navigate_to(s, timeout_s=60.0)
        print(f"{s}: {'ok' if r.success else 'failed - ' + r.reason}")
        if not r.success:
            return False
    return True


graph = {"dock": ["A"], "A": ["B"], "B": ["dock"]}
run_mission(GraphNavigator(graph), ["A", "B", "C"])
```

**Output**

```text
A: ok
B: ok
C: failed - unknown node
```

The mission logic is unchanged whether the coarse `GraphNavigator` or the fine `MetricNavigator` is plugged in. This is abstraction through interface: the mission-level model can be verified with the coarse implementation while the detailed one is developed.

### Modeling Languages and Their Typical Abstraction Roles

| Language / Approach | Typical Level | Focus |
| --- | --- | --- |
| Context diagrams, ConOps, use cases | Mission / requirements | Stakeholders, scope, scenarios |
| SysML (block definition, internal block, requirement, activity, state machine, parametric) | System and logical/physical architecture | Structure, behavior, requirements, constraints |
| UML | Software architecture and design | Classes, components, sequences, deployment |
| AADL, architecture description languages | Physical architecture | Components, timing, deployment, analyzable properties |
| Simulink / Modelica-style block and acausal models | Detailed design | Continuous and hybrid dynamics, controllers |
| Finite-state machines, statecharts, behavior trees | Detailed behavior | Discrete control and mission logic |
| Petri nets, timed automata | Analysis models | Concurrency and timing verification |
| URDF, SDF, CAD | Detailed mechanical | Robot geometry, kinematics, inertia |
| PLC languages (IEC 61131-3) | Implementation | Automation control logic |
| Simulators (physics engines, robotics simulators) | Executable environment models | Sensor, physics, and world behavior |
| Digital twin platforms | Runtime instance | Synchronized model of a deployed asset |

Tool and language features change across versions, so verify current capabilities before committing to a toolchain.

### Consistency, Traceability, and Model Management

Multi-level models require active management:

- **Single source of truth per concern.** Avoid two independently edited descriptions of the same fact (for example, a mass value in both CAD and a dynamics model). Derive one from the other or store it in one authoritative place.
- **Explicit interfaces between models.** Define signals, units, coordinate frames, and time bases; mismatches here cause many integration bugs.
- **Traceable links** between requirements, logical functions, components, and verification artifacts.
- **Versioning and baselines** for models, parameters, and toolchains.
- **Automated consistency checks** (naming, units, interface compatibility, allocation completeness).
- **Model review** with the same rigor as code review.
- **Co-simulation** when models from different tools must interact; standards such as the Functional Mock-up Interface (FMI) address exchange of dynamic models.

### Common Pitfalls and Anti-Patterns

- **Purpose-free modeling:** producing diagrams because they are expected, not because they support a decision.
- **Wrong abstraction level for the audience:** low-level schematics shown to stakeholders, or vague block diagrams given to implementers.
- **One model for everything:** overloaded models that are too detailed for communication and too coarse for analysis.
- **Mixing levels in one view:** showing requirements, physical components, and code modules on one diagram without a clear relationship.
- **Fidelity chasing:** adding detail without evidence it changes the decision.
- **Unvalidated models:** trusting simulation results without comparison against data or a reference.
- **Ignoring the validity envelope:** applying a model outside the regime it was built for.
- **Model drift:** models not updated when the system changes.
- **Hidden assumptions:** unstated assumptions about environment, timing, or sensor behavior.
- **Confusing model and reality:** treating a passing simulation as proof of physical safety.
- **No linkage between levels:** high-level and low-level models exist but nothing shows they agree.
- **Unit and frame errors:** inconsistent units or coordinate frames across models.

### Review Checklist

1. Is the purpose of each model stated, together with the decision or question it supports?
2. Is the intended audience identified, and is the abstraction level appropriate?
3. Are the retained and omitted aspects documented (structure, behavior, timing, physics, uncertainty)?
4. Is the validity envelope (assumptions, operating range) recorded?
5. Are relationships between adjacent levels (refinement, allocation, traceability) explicit?
6. Is there evidence of validation against data, experiments, or a higher-fidelity model?
7. Are interfaces, units, and coordinate frames defined between models?
8. Is there a single authoritative source for shared parameters?
9. Are models versioned and included in the configuration baseline?
10. Is fidelity justified by its effect on a decision rather than by default?

**Conclusion**

Modeling exists to support decisions about systems that are costly, risky, or not yet built. Abstraction makes that possible by keeping what matters for a question and discarding what does not, and levels of abstraction organize this from mission context down to runtime instances. Because different questions need different levels and different dimensions of detail, effective robotics and automation projects maintain a family of models that are linked through refinement, allocation, and traceability, and each model is valid only within its stated purpose and operating envelope. Specific fidelity choices, tools, and notations should be validated against the actual hardware, environment, and safety obligations of the project.

**Related Topics**

- Systems engineering lifecycle and the V-model
- SysML structure, behavior, requirement, and parametric diagrams
- Viewpoints, views, and architecture frameworks
- Model-based design and automatic code generation
- Simulation fidelity, sim-to-real gap, and validation of models
- Co-simulation and the Functional Mock-up Interface (FMI)
- Digital twins and runtime models
- Formal refinement, contracts, and assume-guarantee reasoning
- Hybrid systems modeling (continuous and discrete behavior)
- Model reduction and time-scale separation
- Traceability between models, requirements, and tests
- Model management, versioning, and consistency checking