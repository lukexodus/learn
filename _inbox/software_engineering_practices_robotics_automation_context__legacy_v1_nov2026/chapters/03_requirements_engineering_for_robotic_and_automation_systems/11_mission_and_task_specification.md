## Mission and Task Specification


### Overview

A **mission** is a high-level objective that a robotic or automation system must accomplish in a given environment, subject to constraints (safety, time, energy, legal, ethical). A **task** is a bounded unit of work that can be assigned to, and executed by, one or more robots or automation agents in order to contribute to a mission. Mission and task specification is the requirements-engineering activity of stating these objectives precisely enough that they can be reviewed by stakeholders, decomposed, allocated, implemented, verified, and monitored at runtime.

Robotic systems raise specific difficulties compared with conventional software:

- **Physical environment:** actions have irreversible physical effects, and the world is only partially observable.
- **Uncertainty:** sensing, actuation, and human behavior are noisy or unpredictable.
- **Temporal structure:** missions are usually about ordering, repetition, deadlines, and reactions, not just input/output relations.
- **Multi-agent coordination:** fleets need explicit rules for who does what, and when.
- **Safety criticality:** an ambiguous requirement can turn into a hazard.

**Key Points**

- A mission specification says *what* must be achieved and under *which constraints*, not *how* the robot achieves it.
- A task specification defines an assignable, verifiable unit of work, with inputs, preconditions, effects, resources, and failure semantics.
- Specifications should be precise, verifiable, traceable, and explicit about environment assumptions.
- Formal notations (temporal logic, behavior trees, planning languages) complement, but do not replace, stakeholder-readable natural-language requirements.

### Terminology and Abstraction Levels

| Term | Definition | Typical Owner | Example |
| --- | --- | --- | --- |
| Mission | Overall objective with constraints and success criteria | Stakeholders / operators | "Deliver all totes for shift orders while keeping people safe" |
| Goal / Phase | Sub-objective or stage of a mission | Mission designer | "Transport tote from pickup to drop-off" |
| Task | Assignable unit of work with a defined outcome | Planner / allocator | "Navigate to pickup station A" |
| Skill | Reusable, parameterized robot capability | Robotics engineer | `navigate_to(pose)`, `grasp(object)` |
| Action / Primitive | Low-level executable behavior | Controller / driver | Velocity command, gripper close |

Each level refines the one above it. A higher level states intent; a lower level states an executable contract.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 420" width="780" height="420" font-family="Arial, Helvetica, sans-serif">
<rect width="780" height="420" fill="#ffffff" />
<text x="390" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Abstraction Hierarchy of Robotic Work (svg_diagram)</text>
<rect x="40" y="50" width="400" height="52" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="1.5" />
<text x="240" y="72" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Mission</text>
<text x="240" y="90" text-anchor="middle" font-size="12" fill="#222222">Objective + constraints + success criteria</text>
<text x="460" y="80" font-size="11" fill="#333333">Natural language, ConOps, goal models, LTL/STL</text>
<line x1="240" y1="102" x2="240" y2="123" stroke="#37474f" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="40" y="125" width="400" height="52" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="240" y="147" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Phases and Goals</text>
<text x="240" y="165" text-anchor="middle" font-size="12" fill="#222222">Ordered or reactive sub-objectives</text>
<text x="460" y="155" font-size="11" fill="#333333">Goal models, specification patterns, GR(1)</text>
<line x1="240" y1="177" x2="240" y2="198" stroke="#37474f" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="40" y="200" width="400" height="52" rx="8" fill="#fff8e1" stroke="#f9a825" stroke-width="1.5" />
<text x="240" y="222" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Tasks</text>
<text x="240" y="240" text-anchor="middle" font-size="12" fill="#222222">Assignable units with pre/post-conditions</text>
<text x="460" y="230" font-size="11" fill="#333333">Task models, PDDL/HTN, action interfaces</text>
<line x1="240" y1="252" x2="240" y2="273" stroke="#37474f" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="40" y="275" width="400" height="52" rx="8" fill="#fce4ec" stroke="#c2185b" stroke-width="1.5" />
<text x="240" y="297" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Skills</text>
<text x="240" y="315" text-anchor="middle" font-size="12" fill="#222222">Reusable parameterized capabilities</text>
<text x="460" y="305" font-size="11" fill="#333333">Contracts, behavior trees, state machines</text>
<line x1="240" y1="327" x2="240" y2="348" stroke="#37474f" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="40" y="350" width="400" height="52" rx="8" fill="#ede7f6" stroke="#5e35b1" stroke-width="1.5" />
<text x="240" y="372" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Primitives</text>
<text x="240" y="390" text-anchor="middle" font-size="12" fill="#222222">Controllers, drivers, sensor and actuator I/O</text>
<text x="460" y="380" font-size="11" fill="#333333">ROS 2 topics, services, actions, fieldbus</text>
</svg>

### Anatomy of a Mission Specification

A complete mission specification typically contains the following elements:

1. **Objective:** the outcome to achieve, in one or two sentences.
2. **Context and operational domain:** where, when, and under which conditions the mission runs (the Operational Design Domain, or ODD), including environment, lighting, payloads, and humans present.
3. **Actors and resources:** robots, human operators, infrastructure (elevators, doors, charging stations), and their capabilities.
4. **Goals and ordering:** what must be reached, visited, transported, or maintained, and in which order.
5. **Constraints:** spatial (keep-out zones), temporal (deadlines, durations), resource (energy, payload), and safety (minimum separation, maximum speed).
6. **Assumptions:** guarantees expected from the environment or other systems (for example, "the elevator responds within 30 s").
7. **Success and failure criteria:** measurable conditions for completion, partial completion, and abort.
8. **Contingencies:** what to do on failure, degradation, or unexpected events.
9. **Human interaction:** approvals, handovers, override authority, notifications.
10. **Priorities and conflict resolution:** which requirement wins when two conflict (safety over throughput, for example).
11. **Traceability metadata:** identifiers, version, rationale, source stakeholder, linked hazards.

### Requirements Engineering Workflow

Mission and task requirements come from stakeholder needs, operating scenarios, and hazard analysis. They are refined into formal specifications that drive design and verification.

```mermaid
flowchart TD
    A[Stakeholder Needs and ConOps] --> B[Mission Scenarios and Use Cases]
    Z[Hazard Analysis and Regulations] --> C
    B --> C[Mission Requirements]
    C --> D[Formal Mission Specification]
    D --> E[Task Decomposition and Allocation]
    E --> F[Skill and Interface Requirements]
    F --> G[Verification and Validation]
    G -->|Gaps or conflicts found| C
    G -->|Accepted| H[Baselined Specification]
```

#### Elicitation Techniques

- **Concept of Operations (ConOps):** a narrative description of how the system is used in its operational environment, from the operator's and stakeholders' viewpoint.
- **Scenario and use-case analysis:** nominal, alternative, and exceptional flows (for example, blocked aisle, dropped payload, lost communication).
- **Goal modeling (KAOS, i*):** goals are refined into sub-goals until they can be assigned to agents (robots, humans, software). Obstacles (things that can prevent goals) are identified and resolved.
- **Hazard-driven derivation:** hazard analysis methods (HARA, FMEA, STPA) produce safety constraints that become mission constraints.
- **Field observation and operator interviews:** these reveal implicit rules, such as "people cut through the aisle at shift change".
- **Standards and regulation review:** for example ISO 10218 (industrial robots), ISO/TS 15066 (collaborative operation), ISO 3691-4 (driverless industrial trucks), IEC 61508 (functional safety). Check the current editions and the applicability to your product.

#### Specification Quality Attributes

A good mission or task requirement is:

- **Unambiguous:** one interpretation, with units and tolerances.
- **Verifiable:** a test, simulation, analysis, or monitor can decide pass or fail.
- **Consistent:** no conflicts with other requirements.
- **Complete:** covers nominal, degraded, and failure modes.
- **Feasible:** achievable with available sensing, actuation, and compute.
- **Traceable:** linked upward to stakeholder needs and downward to design and tests.
- **Implementation-independent:** states the need, not the solution.

### Structured Natural-Language Specification

Free-form text invites ambiguity. Requirement templates such as **EARS** (Easy Approach to Requirements Syntax) constrain phrasing while staying readable.

| EARS Pattern | Template | Robotics Example (values illustrative) |
| --- | --- | --- |
| Ubiquitous | The `<system>` shall `<response>` | The AMR shall keep at least 0.5 m separation from any detected person while moving. |
| Event-driven | When `<trigger>`, the `<system>` shall `<response>` | When a delivery order is received, the AMR shall acknowledge it within 2 s. |
| State-driven | While `<state>`, the `<system>` shall `<response>` | While a person is within 2 m, the AMR shall limit speed to 0.3 m/s. |
| Unwanted behavior | If `<condition>`, then the `<system>` shall `<response>` | If battery charge falls below 20%, then the AMR shall abort pickup and navigate to the nearest charger. |
| Optional feature | Where `<feature>`, the `<system>` shall `<response>` | Where a lift attachment is installed, the AMR shall verify load stability before moving. |
| Complex | While `<state>`, when `<trigger>`, the `<system>` shall `<response>` | While carrying a tote, when the path is blocked for more than 10 s, the AMR shall request a replan. |

**Common ambiguity traps**

- Vague adverbs and adjectives: "safely", "quickly", "near", "robust". Replace them with measurable thresholds.
- Missing units and reference frames: "move 2 meters" (in which frame, with which tolerance?).
- Implicit environment assumptions: "the door is open".
- Unbounded liveness: "eventually returns to the charger" (when? within what time?).
- Mixing mission intent with implementation: "use A* to plan the route".

### Formal Mission Specification with Temporal Logic

Temporal logic expresses ordering, repetition, and reaction over the sequence of states a system passes through.

#### Linear Temporal Logic (LTL)

LTL formulas are evaluated over infinite execution traces. The core operators are:

- $\mathbf{X}\,\varphi$: $\varphi$ holds in the next step.
- $\mathbf{F}\,\varphi$: $\varphi$ eventually holds.
- $\mathbf{G}\,\varphi$: $\varphi$ always holds.
- $\varphi\ \mathbf{U}\ \psi$: $\varphi$ holds until $\psi$ holds (and $\psi$ eventually holds).

Atomic propositions describe observable facts, such as $\mathit{pickup}$ (the robot is in the pickup region) or $\mathit{lowBatt}$.

#### Mission Specification Patterns

Specification patterns are reusable templates that map common mission intents to temporal-logic formulas. A published catalog of robotic mission patterns (Menghi et al., IEEE TSE) organizes them into families such as movement (visit, patrol), reaction (trigger), and avoidance. Representative LTL forms:

| Pattern Intent | LTL Formula |
| --- | --- |
| Visit location $a$ | $\mathbf{F}\,a$ |
| Sequenced visit ($a$, then later $b$) | $\mathbf{F}(a \wedge \mathbf{F}\,b)$ |
| Strict ordered visit ($a$ never before $b$ is required first) | $(\neg a\ \mathbf{U}\ b)$ combined with $\mathbf{F}\,a$ |
| Patrolling (visit $a$ infinitely often) | $\mathbf{G}\,\mathbf{F}\,a$ |
| Global avoidance | $\mathbf{G}\,\neg a$ |
| Reaction (trigger $t$ leads to response $r$) | $\mathbf{G}(t \rightarrow \mathbf{F}\,r)$ |
| Instantaneous reaction | $\mathbf{G}(t \rightarrow r)$ |
| Precedence ($r$ only after $t$) | $(\neg r\ \mathbf{U}\ t)$ |

#### Worked Example: Warehouse Delivery Mission

For an autonomous mobile robot (AMR) that must deliver a tote:

$$\varphi_{deliver} = \mathbf{F}\big(\mathit{pickup} \wedge \mathbf{F}\,\mathit{dropoff}\big)$$



$$\varphi_{safe} = \mathbf{G}\,\neg\mathit{restricted} \;\wedge\; \mathbf{G}(\mathit{humanNear} \rightarrow \mathit{slow})$$



$$\varphi_{energy} = \mathbf{G}(\mathit{lowBatt} \rightarrow \mathbf{F}\,\mathit{charger})$$



$$\varphi_{order} = \neg\mathit{dropoff}\ \mathbf{U}\ \mathit{pickup}$$

The complete mission is the conjunction $\varphi_{mission} = \varphi_{deliver} \wedge \varphi_{safe} \wedge \varphi_{energy} \wedge \varphi_{order}$.

Note that $\varphi_{energy}$ and $\varphi_{deliver}$ can conflict if the battery is low mid-delivery. A priority rule (for example, safety and energy override delivery, with the delivery resumed after charging) must be stated explicitly, or the conjunction may be unsatisfiable in some situations.

#### Real-Time and Quantitative Extensions

Plain LTL has no notion of metric time. Robotic missions usually need deadlines, so extensions are common:

- **Metric Temporal Logic (MTL):** adds time bounds to operators, for example $\mathbf{G}(t \rightarrow \mathbf{F}_{[0,10]}\,r)$: every trigger is followed by the response within 10 time units.
- **Signal Temporal Logic (STL):** predicates over real-valued signals, such as distance or velocity. For example:

$$\varphi = \mathbf{G}_{[0,T]}\big(d_{human}(t) > 0.5\big) \;\wedge\; \mathbf{F}_{[0,600]}\big(\lVert x(t)-x_{goal}\rVert < 0.2\big)$$

STL also defines a *robustness* value $\rho(\varphi, x, t)$. A positive value indicates satisfaction with a margin, and a negative value indicates violation. This is useful for testing and optimization.

- **Probabilistic logics (PCTL and similar):** for stochastic models. For example, $P_{\geq 0.95}[\mathbf{F}^{\leq 600}\,\mathit{delivered}]$ states that with probability at least 0.95 the tote is delivered within 600 time units.

#### Assume-Guarantee and Reactive Synthesis

Robots operate in environments they do not control, so specifications should separate **environment assumptions** from **system guarantees**. A common form for reactive synthesis is GR(1) (Generalized Reactivity of rank 1):

$$\big(\theta_e \wedge \mathbf{G}\,\rho_e \wedge \textstyle\bigwedge_i \mathbf{G}\mathbf{F}\,J^e_i\big) \;\rightarrow\; \big(\theta_s \wedge \mathbf{G}\,\rho_s \wedge \textstyle\bigwedge_j \mathbf{G}\mathbf{F}\,J^s_j\big)$$

Here $\theta$ are initial conditions, $\rho$ are transition constraints, and $J$ are recurrent (fairness or goal) conditions, with subscripts $e$ for environment and $s$ for system. If the specification is *realizable*, synthesis tools can produce a controller that is correct by construction relative to the assumptions. If an assumption is wrong, the guarantee no longer applies, so assumptions must be reviewed and monitored at runtime.

**Key Points**

- Use temporal logic where ordering, reactions, or fairness matter and formal verification is valuable.
- Use STL or MTL when quantitative time or signals matter.
- Write environment assumptions explicitly, and treat them as requirements to validate.
- [Inference] Full formal specification is most cost-effective for safety-critical and reusable mission cores; less critical behaviors are often adequately specified with structured natural language and scenario tests.

### Executable and Structured Mission Representations

#### Behavior Trees

A **behavior tree (BT)** is a hierarchical, modular structure of nodes that returns SUCCESS, FAILURE, or RUNNING when ticked. Core node types: *Sequence* (run children in order until one fails), *Fallback* (try children until one succeeds), *Action* (execute a skill), and *Condition* (check a fact). BTs make the ordering and fallback logic of a mission explicit and readable.

The following example uses the XML style of BehaviorTree.CPP; node names such as `IsBatteryOk` are illustrative custom nodes, and exact attributes depend on the library version.

```xml
<root BTCPP_format="4" main_tree_to_execute="DeliverTote">
  <BehaviorTree ID="DeliverTote">
    <Sequence name="MissionPhases">
      <Fallback name="EnsureEnergy">
        <IsBatteryOk min_level="0.30"/>
        <NavigateToPose goal="{charger_pose}"/>
      </Fallback>
      <NavigateToPose goal="{pickup_pose}"/>
      <PickTote tote_id="{tote_id}"/>
      <RetryUntilSuccessful num_attempts="3">
        <NavigateToPose goal="{dropoff_pose}"/>
      </RetryUntilSuccessful>
      <PlaceTote tote_id="{tote_id}"/>
    </Sequence>
  </BehaviorTree>
</root>
```

BTs express structure and recovery, but they do not by themselves guarantee temporal properties. Pair them with model checking or runtime monitoring when guarantees are needed.

#### Mission Execution State Machine

A finite-state view of the mission lifecycle clarifies required states, transitions, and safe fallbacks.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Preparing: mission received
    Preparing --> Rejected: infeasible or invalid
    Preparing --> Executing: preconditions hold
    Executing --> Recovering: task failure
    Recovering --> Executing: retry or replan succeeded
    Recovering --> SafeState: recovery exhausted
    Executing --> SafeState: safety violation
    Executing --> Aborted: operator abort
    Executing --> Completed: success criteria met
    Rejected --> [*]
    Aborted --> SafeState
    SafeState --> [*]
    Completed --> [*]
```

#### Planning-Based Task Specification (PDDL)

The Planning Domain Definition Language describes tasks as actions with preconditions and effects, so a planner can compose them.

```lisp
(define (domain warehouse)
  (:requirements :strips :typing)
  (:types robot location tote)
  (:predicates
    (at ?r - robot ?l - location)
    (tote-at ?t - tote ?l - location)
    (holding ?r - robot ?t - tote)
    (gripper-free ?r - robot))

  (:action move
    :parameters (?r - robot ?from ?to - location)
    :precondition (at ?r ?from)
    :effect (and (at ?r ?to) (not (at ?r ?from))))

  (:action pick
    :parameters (?r - robot ?t - tote ?l - location)
    :precondition (and (at ?r ?l) (tote-at ?t ?l) (gripper-free ?r))
    :effect (and (holding ?r ?t) (not (tote-at ?t ?l)) (not (gripper-free ?r))))

  (:action place
    :parameters (?r - robot ?t - tote ?l - location)
    :precondition (and (at ?r ?l) (holding ?r ?t))
    :effect (and (tote-at ?t ?l) (gripper-free ?r) (not (holding ?r ?t)))))
```

Hierarchical Task Network (HTN) planning extends this idea by decomposing abstract tasks into subtasks through methods, which mirrors how humans describe procedures.

### Task Specification in Detail

A task specification is a contract between the planner or allocator and the executing agent.

#### Task Attributes

| Attribute | Purpose |
| --- | --- |
| Identifier and type | Unique reference and semantic category (transport, inspection, manipulation) |
| Parameters / inputs | Poses, object IDs, payload, tolerances |
| Preconditions | Facts that must hold before starting |
| Effects (postconditions) | Facts guaranteed after success, and facts that are removed |
| Invariants / hold conditions | Conditions that must hold throughout execution |
| Required capabilities | Sensors, end-effectors, payload, mobility |
| Resource needs | Energy, tools, workspace, shared infrastructure |
| Temporal constraints | Release time, deadline, maximum duration, ordering dependencies |
| Priority | Used for arbitration and preemption |
| Failure semantics | Failure codes, retry policy, fallback, escalation |
| Feedback and reporting | Progress signals, telemetry, result data |
| Quality criteria | Accuracy, repeatability, success rate |

#### Task Taxonomies for Multi-Robot Systems

When several agents are involved, tasks are classified to choose the right allocation method:

- **Gerkey and Matarić taxonomy:** single-task (ST) vs multi-task (MT) robots; single-robot (SR) vs multi-robot (MR) tasks; instantaneous (IA) vs time-extended (TA) assignment.
- **iTax (Korsah et al.):** extends the classification with inter-task dependencies (no dependencies, in-schedule, cross-schedule, and complex dependencies).

Requirement authors should state which class applies, since it determines whether a simple auction, a scheduler, or a full coordination planner is required.

#### Skill Contracts

Reusable skills should expose explicit contracts so that mission-level specifications can rely on them:

- **Precondition:** what must hold before invocation.
- **Hold condition (invariant):** what must remain true while running.
- **Postcondition:** what is guaranteed on success.
- **Failure modes:** enumerated error codes and their meaning.
- **Performance envelope:** timing, accuracy, and resource bounds.

#### ROS 2 Action Interface as a Task Contract

In ROS 2, a task with goal, feedback, and result maps naturally to an *action* definition:

```text
# DeliverTote.action
# Goal
string tote_id
string pickup_location
string dropoff_location
builtin_interfaces/Duration deadline
---
# Result
bool success
string failure_reason
---
# Feedback
string phase
float32 progress
```

The interface captures inputs, the deadline, structured failure reporting, and progress. The behavioral requirements (preconditions, cancellation semantics, timing) must still be documented and tested alongside the interface.

### Machine-Readable Mission Definition

A declarative, versioned mission document supports review, tooling, and validation. The schema below is illustrative, not a standard.

```yaml
mission:
  id: warehouse-delivery-001
  version: 1.2.0
  objective: Deliver tote T-4471 from station A to station D.
  operational_domain:
    site: warehouse-1
    conditions: [indoor, normal-lighting, mixed-human-traffic]
  assumptions:
    - id: ASM-01
      text: Aisle B lighting remains above 100 lux.
    - id: ASM-02
      text: Elevator responds within 30 s of a call.
  constraints:
    - id: CON-01
      text: Keep out of zone R3 at all times.
      type: spatial
    - id: CON-02
      text: Speed <= 0.3 m/s when a person is within 2 m.
      type: safety
  tasks:
    - id: T1
      skill: navigate_to
      params: {goal: station_A}
      deadline_s: 240
    - id: T2
      skill: pick_tote
      params: {tote_id: T-4471}
      requires: [T1]
    - id: T3
      skill: navigate_to
      params: {goal: station_D}
      requires: [T2]
      on_failure: {retry: 2, fallback: replan_route}
    - id: T4
      skill: place_tote
      params: {tote_id: T-4471}
      requires: [T3]
  success_criteria:
    - Tote T-4471 registered at station D within 600 s.
  contingencies:
    - trigger: battery < 0.20
      action: abort_task_and_go_to_charger
    - trigger: comms_lost > 15s
      action: stop_and_hold
  traceability:
    needs: [STK-12, STK-19]
    hazards: [HAZ-03, HAZ-07]
```

### Handling Uncertainty, Failure, and Human Interaction

- **Failure taxonomy:** distinguish *recoverable* failures (blocked path, grasp slip), *degrading* failures (sensor loss), and *unrecoverable* failures (hardware fault).
- **Recovery policies:** retry with backoff, replan, switch skill variant, reallocate to another robot, request human help, degrade to a safe mode, or abort.
- **Safe state:** every mission should define the state the system enters when it cannot continue (stopped, brakes engaged, hazardous tool disabled, position reported).
- **Timeouts and watchdogs:** each task should bound its execution time so failures are detected instead of hanging.
- **Human roles:** state who approves, supervises, overrides, or takes over. Specify handover conditions, latency expectations, and what the robot does if no human responds.
- **Priority arbitration:** specify a strict ordering, for example safety > legal > mission goals > efficiency, and how conflicts are logged.
- **Adaptivity:** if missions can change at runtime, specify what may be modified, who can modify it, and how the change is re-validated.

### Verification and Validation of Specifications

Specifications themselves must be checked before implementation.

| Check | Question | Typical Technique |
| --- | --- | --- |
| Syntax and schema | Is the document well-formed? | JSON Schema / linting |
| Consistency | Can all requirements hold simultaneously? | LTL satisfiability, conflict analysis |
| Realizability | Can a controller exist that meets the guarantees under the assumptions? | Reactive synthesis (GR(1)) |
| Vacuity | Are properties trivially true because a trigger never occurs? | Vacuity checking, coverage analysis |
| Completeness | Are nominal, degraded, and failure cases covered? | Scenario matrices, hazard trace |
| Feasibility | Can the platform meet the timing and resource demands? | Simulation, schedulability and energy analysis |
| Correctness of design | Does the design satisfy the specification? | Model checking (for example NuSMV/nuXmv, PRISM, UPPAAL) |
| Runtime conformance | Does the deployed system keep satisfying it? | Runtime monitors (for example STL monitoring libraries, ROS monitoring tools) |

Tool availability and features change between versions, so verify current capabilities before adopting a tool.

#### Requirement-to-Test Traceability

For each requirement, define a verification method: **Test** (hardware or simulation), **Analysis**, **Inspection**, or **Demonstration**. Maintain a traceability matrix from stakeholder need to mission requirement, task requirement, skill contract, and test case. Scenario-based simulation with randomized environments (obstacles, human trajectories, sensor noise) helps expose gaps that hand-written cases miss.

### Practical Example: Task Sequence Validation

The following Python script models tasks with symbolic preconditions and effects, and statically checks that a mission's task sequence is coherent before it is dispatched to a robot.

```python
from dataclasses import dataclass
from typing import Optional


@dataclass
class Task:
    task_id: str
    skill: str
    preconditions: frozenset = frozenset()
    effects: frozenset = frozenset()
    deletes: frozenset = frozenset()
    deadline_s: Optional[float] = None


def validate_sequence(initial, tasks, capabilities):
    errors = []
    state = set(initial)
    seen = set()
    for t in tasks:
        if t.task_id in seen:
            errors.append(f"{t.task_id}: duplicate task id")
        seen.add(t.task_id)

        if t.skill not in capabilities:
            errors.append(f"{t.task_id}: unknown skill '{t.skill}'")

        if t.deadline_s is not None and t.deadline_s <= 0:
            errors.append(f"{t.task_id}: non-positive deadline")

        missing = t.preconditions - state
        if missing:
            errors.append(
                f"{t.task_id}: unsatisfied preconditions {sorted(missing)}"
            )

        state |= t.effects
        state -= t.deletes
    return errors


capabilities = {"navigate_to", "pick_tote", "place_tote"}
initial = {"battery_ok", "gripper_free", "at_dock"}

nav_pickup = Task("nav_pickup", "navigate_to",
                  preconditions=frozenset({"battery_ok"}),
                  effects=frozenset({"at_pickup"}),
                  deletes=frozenset({"at_dock"}), deadline_s=240)
pick = Task("pick", "pick_tote",
            preconditions=frozenset({"at_pickup", "gripper_free"}),
            effects=frozenset({"holding_tote"}),
            deletes=frozenset({"gripper_free"}), deadline_s=30)
nav_drop = Task("nav_drop", "navigate_to",
                preconditions=frozenset({"holding_tote"}),
                effects=frozenset({"at_dropoff"}),
                deletes=frozenset({"at_pickup"}), deadline_s=240)
place = Task("place", "place_tote",
             preconditions=frozenset({"at_dropoff", "holding_tote"}),
             effects=frozenset({"tote_delivered", "gripper_free"}),
             deletes=frozenset({"holding_tote"}), deadline_s=30)

print("Nominal:", validate_sequence(initial, [nav_pickup, pick, nav_drop, place], capabilities))
print("Faulty: ", validate_sequence(initial, [nav_pickup, nav_drop, place], capabilities))
```

**Output**

```text
Nominal: []
Faulty:  ["nav_drop: unsatisfied preconditions ['holding_tote']", "place: unsatisfied preconditions ['holding_tote']"]
```

The faulty sequence skips the `pick` task, so the later tasks' preconditions cannot be satisfied. Catching this at specification time is cheaper than discovering it during execution.

### Practical Example: Runtime Monitor for a Reaction Requirement

This monitor checks the bounded-response requirement $\mathbf{G}(t \rightarrow \mathbf{F}_{[0,d]}\,r)$ on a recorded trace of timestamped propositions. It reports violations and also reports *inconclusive* cases, where the trace ended before the deadline elapsed.

```python
def check_bounded_response(trace, trigger, response, bound):
    """trace: list of (time_s, set_of_propositions), sorted by time."""
    violations, inconclusive = [], []
    end_time = trace[-1][0]
    for i, (t_i, props_i) in enumerate(trace):
        if trigger not in props_i:
            continue
        satisfied = False
        for t_j, props_j in trace[i:]:
            if t_j - t_i > bound:
                break
            if response in props_j:
                satisfied = True
                break
        if not satisfied:
            if end_time - t_i < bound:
                inconclusive.append(t_i)
            else:
                violations.append(t_i)
    return violations, inconclusive


trace = [
    (0,  {"idle"}),
    (2,  {"obstacle_detected"}),
    (3,  {"moving"}),
    (4,  {"stopped"}),
    (10, {"obstacle_detected"}),
    (20, {"moving"}),
    (25, {"moving"}),
]

v, inc = check_bounded_response(trace, "obstacle_detected", "stopped", bound=3)
print("Violations at t =", v)
print("Inconclusive at t =", inc)
```

**Output**

```text
Violations at t = [10]
Inconclusive at t = []
```

The first obstacle event at $t=2$ is satisfied by `stopped` at $t=4$ (within 3 s). The second event at $t=10$ has no response before the trace ends, so it is a violation of the requirement. The same idea generalizes to online monitors that consume live topics.

### Common Pitfalls and Anti-Patterns

- **Specifying the solution instead of the need:** locking in algorithms rather than outcomes.
- **Hidden assumptions:** assuming perfect localization, communications, or cooperative humans without stating it.
- **Only nominal scenarios:** no coverage of degraded modes, failures, or abort behavior.
- **Conflicting goals without priorities:** for example, "minimize time" and "never exceed speed limit near people" with no arbitration rule.
- **Unbounded or unmeasurable requirements:** "eventually", "quickly", "safely".
- **Over-formalization:** writing complex temporal formulas that stakeholders cannot review. Keep a natural-language rationale beside each formula.
- **Under-specified interfaces:** task contracts that omit cancellation, preemption, or timing behavior.
- **No versioning or traceability:** missions change, and unlinked requirements silently drift from tests.
- **Ignoring human factors:** unclear handover, operator workload, or override authority.

### Specification Review Checklist

1. Is every mission goal measurable, with explicit success and failure criteria?
2. Are all units, tolerances, and reference frames defined?
3. Are environment and operator assumptions listed and testable or monitorable?
4. Are safety constraints traced to hazards and standards?
5. Are timing bounds present for every liveness-type requirement?
6. Are priorities and conflict-resolution rules stated?
7. Are failure, degraded, and safe-state behaviors defined for each task?
8. Are task preconditions and effects consistent across the whole sequence?
9. Does each requirement have a verification method and a linked test?
10. Is the specification versioned, with a change-approval process?

### Selecting a Specification Approach

| Situation | Suggested Emphasis |
| --- | --- |
| Early stakeholder alignment | ConOps, scenarios, goal models, EARS requirements |
| Safety-critical ordering or reactions | Temporal logic (LTL/MTL/STL) and model checking |
| Adapting behavior in uncertain environments | Behavior trees with explicit fallbacks, runtime monitoring |
| Flexible task composition | PDDL/HTN planning with skill contracts |
| Unknown or adversarial environment | Assume-guarantee specifications and reactive synthesis |
| Fleet operations | Task taxonomy, allocation policies, shared-resource constraints |

[Inference] Real projects usually combine several of these, with natural-language requirements as the stakeholder-facing layer and formal or executable artifacts as the verification-facing layer.

**Conclusion**

Mission and task specification connects stakeholder intent to verifiable robot behavior. Effective specifications state objectives, constraints, and environment assumptions unambiguously. They decompose missions into tasks and skills with explicit contracts, use structured or formal notations where the risk justifies them, and define failure and safe-state behavior. They are checked for consistency and realizability before implementation and monitored at runtime after deployment. The behavior of any real system also depends on its platform, environment, and tool versions, so specifications should be validated in the target conditions.

**Related Topics**

- Concept of Operations (ConOps) authoring for robotic systems
- Operational Design Domain (ODD) definition
- Goal modeling with KAOS and i*
- Hazard analysis (STPA, HARA) and derivation of safety requirements
- Temporal logic specification patterns and tooling
- Signal Temporal Logic robustness and falsification testing
- Behavior trees and hierarchical state machines for mission execution
- PDDL and HTN task planning
- Multi-robot task allocation and scheduling
- Reactive synthesis and GR(1) specifications
- Runtime verification and monitoring for ROS 2
- Requirements traceability and verification planning
- Simulation-based scenario testing for missions