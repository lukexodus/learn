## Skill and Capability Based Architectures


### Scope and Context

**Skill- and capability-based architectures** structure robot software around **reusable, parameterized, self-describing units of functionality** that can be composed, selected, and reasoned about at run time. Instead of hardwiring a task as monolithic code, the system exposes a **library of skills** (executable procedures with explicit contracts) and, at a more abstract level, **capabilities** (declarative descriptions of what the robot or a component can do). A task is then expressed as a composition of skills, and an **executive, planner, or orchestrator** binds those skills to hardware resources.

This approach is the modern generalization of the skill layer in three-layer architectures. It is widely used in industrial automation (skill-based engineering, OPC UA skills, PackML-style state machines), flexible manufacturing, service robotics, and mobile manipulation, and it is the natural integration point for task planners, behavior trees, and learned policies.

**Terminology refresher:**

- **Skill**: An executable, parameterized unit of robot functionality with defined preconditions, parameters, status, termination conditions, and postconditions (for example, `pick(object, grasp_pose)`).
- **Capability**: A declarative description of a function that a robot, device, or software component can provide, independent of how it is implemented (for example, "can grasp objects up to 2 kg with a parallel gripper").
- **Task**: A goal-level specification composed of skill invocations and constraints.
- **Resource**: A physical or logical entity a skill uses exclusively or in shared fashion (arm, gripper, camera, workspace region, compute).
- **Behavior tree (BT)**: A re-ticked hierarchical structure of sequences, fallbacks, conditions, and actions, commonly used to compose skills.
- **Symbol grounding**: Mapping continuous sensor data to symbolic predicates used in preconditions and postconditions, and symbolic actions to parameterized skills.

---

### 1. Motivation

| Problem in monolithic robot programs | How skill/capability architectures respond |
| --- | --- |
| Task logic entangled with hardware details | Skills hide device specifics behind a uniform interface |
| Reprogramming for each product variant or robot | Reconfigure by recomposing skills and rebinding capabilities |
| Difficulty of reuse across projects | Skill libraries with versioned contracts |
| Planner cannot reason about what the robot can do | Capability models supply planner-usable descriptions |
| Hard to verify and monitor execution | Explicit pre/postconditions and status enable runtime monitoring |
| Integration of learned components is ad hoc | Learned policies wrapped as skills with the same contract |

The guiding principle: **separate what is to be done (task), what can be done (capabilities), and how it is done (skill implementation and hardware).**

---

### 2. Conceptual Model

```mermaid
flowchart TB
    subgraph TASK[Task Level]
        GOAL[Goal / Product Order]
        PLAN[Planner or Task Composer]
    end
    subgraph CAP[Capability Level]
        CM[(Capability Model / Skill Registry)]
        MATCH[Capability Matching and Resource Binding]
    end
    subgraph SKILL[Skill Level]
        EXEC[Skill Executive / Orchestrator]
        S1[Skill: Move To]
        S2[Skill: Pick]
        S3[Skill: Place]
        S4[Skill: Inspect]
    end
    subgraph HW[Hardware and Control Level]
        DRV[Drivers and Controllers]
        DEV[Robot, Gripper, Sensors]
    end
    GOAL --> PLAN
    PLAN -->|required capabilities| MATCH
    CM --> MATCH
    MATCH -->|bound skill invocations| EXEC
    EXEC --> S1
    EXEC --> S2
    EXEC --> S3
    EXEC --> S4
    S1 --> DRV
    S2 --> DRV
    S3 --> DRV
    S4 --> DRV
    DRV --> DEV
    S1 -->|status, events| EXEC
    S2 -->|status, events| EXEC
    EXEC -->|failure, replan request| PLAN
```

Three conceptual levels are commonly distinguished:

1. **Capability level (what is possible)**: Semantic, declarative, often expressed in an ontology or schema.
2. **Skill level (how it is executed)**: Executable software with a runtime interface.
3. **Primitive level (device operations)**: Drivers, controllers, and low-level motion commands.

A capability may be realized by several skills (different implementations or robots), and a skill may realize several capabilities.

---

### 3. Anatomy of a Skill

#### 3.1 Skill Contract

| Element | Description | Example (`pick`) |
| --- | --- | --- |
| Name and version | Identity and compatibility | `pick v2.1` |
| Parameters | Typed, ranged inputs | `object_id`, `grasp_pose`, `force_limit` in [5, 40] N |
| Preconditions | Conditions required at start | `hand_empty`, `object_visible`, `reachable(grasp_pose)` |
| Invariants | Conditions maintained while running | Force below limit, within workspace |
| Postconditions (effects) | Guaranteed on success | `holding(object)`, `not hand_empty` |
| Failure modes | Enumerated failure reasons | `no_grasp`, `slip`, `collision`, `timeout` |
| Resources | Exclusive and shared claims | `arm` (exclusive), `gripper` (exclusive), `camera` (shared) |
| Timing | Expected and maximum duration | Nominal 4 s, timeout 15 s |
| Safety properties | Limits and reflexes | Speed limit, protective stop behavior |
| Interface | Start, stop, preempt, status, feedback | Action-server style |

#### 3.2 Skill State Machine

A standardized lifecycle makes skills uniformly manageable. A common set of states, inspired by industrial state models (for example PackML-like models), is:

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Starting: start(params)
    Starting --> Running: preconditions OK
    Starting --> Failed: preconditions violated
    Running --> Succeeded: postconditions reached
    Running --> Failed: fault or timeout
    Running --> Suspended: hold
    Suspended --> Running: resume
    Running --> Stopping: preempt or stop
    Suspended --> Stopping: stop
    Stopping --> Stopped: safe state reached
    Succeeded --> Idle: reset
    Failed --> Idle: reset
    Stopped --> Idle: reset
```

**Key Points**

- The executive interacts only with this lifecycle, never with skill internals.
- `preempt` must reach a safe state in **bounded time**.
- `Failed` must carry a **structured reason** so the executive can choose recovery.

#### 3.3 Reference Implementation

```python
from dataclasses import dataclass, field
from enum import Enum
from typing import Any, Callable, Dict, FrozenSet, Optional

class State(Enum):
    IDLE = "idle"
    STARTING = "starting"
    RUNNING = "running"
    SUSPENDED = "suspended"
    STOPPING = "stopping"
    SUCCEEDED = "succeeded"
    FAILED = "failed"
    STOPPED = "stopped"

@dataclass
class SkillSpec:
    name: str
    version: str
    param_schema: Dict[str, Any]                 # name -> (type, min, max)
    preconditions: Callable[[Dict, "WorldState"], bool]
    postconditions: FrozenSet[str]               # predicates added on success
    deletes: FrozenSet[str] = frozenset()        # predicates removed on success
    exclusive: FrozenSet[str] = frozenset()      # resources needed exclusively
    shared: FrozenSet[str] = frozenset()
    timeout_s: float = 30.0

class Skill:
    def __init__(self, spec: SkillSpec):
        self.spec = spec
        self.state = State.IDLE
        self.reason: Optional[str] = None

    def start(self, params: Dict, world: "WorldState", now: float) -> bool:
        self._validate(params)                    # range and type checks
        self.state = State.STARTING
        if not self.spec.preconditions(params, world):
            self.state, self.reason = State.FAILED, "precondition_violated"
            return False
        self.params, self.deadline = params, now + self.spec.timeout_s
        self.state = State.RUNNING
        return True

    def tick(self, sensors: Dict, now: float) -> State:
        if self.state != State.RUNNING:
            return self.state
        if now > self.deadline:
            self.state, self.reason = State.FAILED, "timeout"
            return self.state
        self._step(sensors, now)                  # bounded-time, non-blocking
        return self.state

    def preempt(self):
        self._safe_stop()                         # must be bounded-time
        self.state = State.STOPPED

    # to be implemented by concrete skills
    def _validate(self, params): ...
    def _step(self, sensors, now): ...
    def _safe_stop(self): ...
```

#### 3.4 Skill Types

| Type | Description | Examples |
| --- | --- | --- |
| Primitive (atomic) skill | Wraps a controller or a single device operation | `move_joint`, `close_gripper`, `read_barcode` |
| Composite skill | Composed of other skills via a BT or state machine | `pick` = perceive + plan grasp + approach + grasp + retreat |
| Perception skill | Produces information rather than motion | `detect_object`, `localize`, `inspect_surface` |
| Coordination skill | Manages interaction with other agents or devices | `handover`, `wait_for_conveyor`, `request_elevator` |
| Learned skill | Wraps a learned policy behind the standard contract | Imitation-learned insertion, RL locomotion gait |
| Recovery skill | Restores a workable state after failure | `back_off`, `re_home`, `re_perceive` |

---

### 4. Capability Modeling

#### 4.1 Purpose

A capability model lets software answer: **Which resources can perform this function? Under what constraints? With which skills?** It enables automatic matching, planning, and reconfiguration.

#### 4.2 Typical Contents

- **Capability identity**: Semantic type (for example, `Grasping`, `Transporting`, `Screwing`).
- **Properties and limits**: Payload, reach, accuracy, speed, tool types.
- **Constraints**: Environmental (temperature, workspace), resource, and precondition constraints.
- **Realizing skills**: Links to executable skills and their interfaces.
- **Quality metrics**: Expected duration, success rate, energy use.

#### 4.3 Example Capability Description (YAML)

```yaml
capability:
  id: cap.grasp.parallel
  type: Grasping
  provided_by: robot_cell_2/arm_1
  properties:
    payload_kg: {max: 2.0}
    grip_width_mm: {min: 5, max: 85}
    repeatability_mm: 0.05
  constraints:
    workspace: [-0.6, 0.6, -0.6, 0.6, 0.0, 0.8]   # x_min, x_max, y_min, y_max, z_min, z_max (m)
    requires_resources: [arm_1, gripper_1]
  realized_by:
    - skill: pick
      version: ">=2.0"
      parameters_map:
        object_id: $task.object
        force_limit: $property.payload_kg * 10
  quality:
    nominal_duration_s: 4.0
    success_rate_estimate: 0.97
```

Success-rate and duration figures are model estimates [Unverified] and should be calibrated from logged execution data.

#### 4.4 Representations Used in Practice

| Representation | Typical use |
| --- | --- |
| Ontologies (OWL, RDF, knowledge graphs) | Semantic capability matching, reasoning, interoperability across vendors |
| Structured schemas (YAML, JSON, XML) | Practical configuration and skill registries |
| OPC UA information models | Industrial skill and device interfaces, discoverable over the network |
| Asset administration shells | Standardized digital descriptions of industrial assets and their capabilities |
| PDDL domains | Planner-facing abstraction of skills as actions with preconditions and effects |
| Behavior tree node manifests | Declaring ports, types, and semantics of BT action nodes |

Standards and vocabularies in this area evolve; check current specifications before committing to a schema [Unverified for specific versions].

---

### 5. Skill Composition

#### 5.1 Composition Mechanisms

| Mechanism | Strengths | Weaknesses |
| --- | --- | --- |
| Sequences and state machines | Simple, verifiable | Combinatorial growth with recovery logic |
| Behavior trees | Modular, reactive preemption, reusable subtrees | Hidden data flow via blackboard if not disciplined |
| Task planning (PDDL, HTN) | Automatic composition from goals, adapts to context | Requires accurate models and grounding |
| Reactive plan languages | Context-conditioned method selection with retries | Authoring effort |
| Dataflow graphs | Explicit data dependencies | Less natural for control flow and recovery |
| Learned or LLM-assisted composition | Flexible from high-level instructions | Reliability varies; needs validation [active research area] |

#### 5.2 Skills as Planning Operators

Each skill maps to a planning operator whose preconditions and effects come from its contract. For a state $s$ (set of true predicates), a skill $a$ is applicable if $\text{pre}(a) \subseteq s$ and yields

$$s' = (s \setminus \text{del}(a)) \cup \text{add}(a)$$

**Example: PDDL domain generated from skill contracts**

```lisp
(define (domain skill-cell)
  (:requirements :strips :typing)
  (:types object location)
  (:predicates
    (at ?o - object ?l - location)
    (robot-at ?l - location)
    (holding ?o - object)
    (hand-empty)
    (inspected ?o - object))

  (:action move_to
    :parameters (?from ?to - location)
    :precondition (robot-at ?from)
    :effect (and (robot-at ?to) (not (robot-at ?from))))

  (:action pick
    :parameters (?o - object ?l - location)
    :precondition (and (robot-at ?l) (at ?o ?l) (hand-empty))
    :effect (and (holding ?o) (not (at ?o ?l)) (not (hand-empty))))

  (:action place
    :parameters (?o - object ?l - location)
    :precondition (and (robot-at ?l) (holding ?o))
    :effect (and (at ?o ?l) (hand-empty) (not (holding ?o))))

  (:action inspect
    :parameters (?o - object)
    :precondition (holding ?o)
    :effect (inspected ?o)))
```

Every planner action name must correspond to a registered skill with a binding function from symbolic arguments to concrete skill parameters. Consistency between the PDDL model and the skill implementation (the contract actually holds) is the central engineering risk.

#### 5.3 Behavior Tree Composition of a `pick` Skill

```mermaid
flowchart TD
    PICK[Sequence: pick] --> PER[Action: detect_object]
    PICK --> GP[Action: plan_grasp]
    PICK --> APP[Fallback: approach]
    PICK --> GR[Action: close_gripper]
    PICK --> VER[Condition: grasp_verified]
    PICK --> RET[Action: retreat]
    APP --> MV[Action: move_to_pregrasp]
    APP --> REP[Sequence: replan approach]
    REP --> RG[Action: re_perceive]
    REP --> MV2[Action: move_to_pregrasp]
```

A composite skill exposes the **same contract** as a primitive skill, hiding its internal tree. This recursion (skills built from skills) is the main source of reuse.

#### 5.4 Data Flow and Parameter Binding

Parameters flow from the task to skills through a **binding layer** rather than through global variables:

- Task parameters and world-model queries resolve symbolic arguments (`?o = box_7`) into concrete values (`grasp_pose = T_world_grasp`).
- Frames and units are part of the parameter schema (for example, poses carry a frame ID and timestamp; distances are in SI units).
- Blackboard-style shared state should have a declared schema with key ownership, to avoid hidden coupling.

---

### 6. Resource Management and Arbitration

Skills contend for physical and logical resources. The orchestrator must prevent conflicts.

| Resource type | Policy |
| --- | --- |
| Exclusive (arm, gripper) | One skill at a time, locked on start, released on completion or preemption |
| Shared (camera stream, map) | Multiple readers, single-writer for updates |
| Spatial (workspace region) | Reserved via zones or reservations to prevent collisions between robots |
| Temporal (conveyor slot, machine time) | Scheduling with deadlines |
| Compute (GPU, real-time cores) | Static allocation or admission control |

```python
class ResourceManager:
    def __init__(self):
        self.owner = {}                          # resource -> skill instance

    def acquire(self, skill_id, exclusive, shared):
        if any(r in self.owner for r in exclusive):
            return False                         # conflict: caller waits, queues, or fails
        for r in exclusive:
            self.owner[r] = skill_id
        return True

    def release(self, skill_id):
        self.owner = {r: s for r, s in self.owner.items() if s != skill_id}
```

**Design rules**

- Acquire all resources **atomically** at skill start to avoid deadlock, or acquire in a global fixed order.
- Release resources on **every** exit path (success, failure, preemption).
- Provide lock timeouts and watchdogs so a crashed skill cannot hold resources indefinitely.
- Arbitrate the final actuator command path so exactly one authoritative writer commands each device.

---

### 7. Runtime Orchestration

#### 7.1 Skill Executive Loop

```python
def orchestrate(task_plan, registry, resources, world, monitor, now_fn):
    for step in task_plan.steps:
        skill = registry.instantiate(step.skill, version=step.version)
        params = bind(step.args, world)                        # grounding and binding
        if not resources.acquire(skill.id, skill.spec.exclusive, skill.spec.shared):
            return escalate("resource_conflict", step)
        try:
            if not skill.start(params, world, now_fn()):
                return recover_or_escalate(skill.reason, step)
            while True:
                state = skill.tick(read_sensors(), now_fn())
                monitor.check(skill, world)                    # invariants, progress, timing
                if state in (State.SUCCEEDED, State.FAILED, State.STOPPED):
                    break
                yield_to_scheduler()
            if state == State.SUCCEEDED:
                world.apply(skill.spec.postconditions, skill.spec.deletes)
            else:
                return recover_or_escalate(skill.reason, step)
        finally:
            resources.release(skill.id)
    return "task_complete"
```

Applying postconditions to the world model should ideally be conditioned on **sensed confirmation** (for example, verifying `holding(object)` from gripper width and force), not solely on the skill's self-reported success.

#### 7.2 Runtime Monitoring

| Check | Method |
| --- | --- |
| Precondition validity | Evaluate at start, and continuously for invariants |
| Postcondition confirmation | Independent sensing after completion |
| Progress | Displacement, force, or task-specific metrics compared to expectations |
| Timing | Per-skill timeout and watchdog on status updates |
| Resource integrity | Verify locks held and no illegal actuator writers |
| Safety limits | Speed, force, workspace bounds enforced in the controller layer, independent of the skill |

#### 7.3 Discovery and Dynamic Binding

In reconfigurable systems, skills and devices announce themselves (plug and produce). A **registry** stores skill descriptors and capabilities, and the orchestrator queries it:

$$\text{candidates}(c) = \{\, r \in R \;|\; c \in \text{cap}(r) \;\wedge\; \text{constraints}(c, r) \text{ satisfied} \,\}$$

Selection among candidates can minimize an expected cost, for example

$$r^* = \arg\min_{r \in \text{candidates}(c)} \Big( w_t\, T_r + w_e\, E_r + w_f\, (1 - p_r) \Big)$$

with expected duration $T_r$, energy $E_r$, success probability $p_r$, and weights $w_t, w_e, w_f$ reflecting priorities. These estimates should be measured and updated from execution logs [Unverified until calibrated].

---

### 8. Middleware and Implementation Options

| Layer | Options |
| --- | --- |
| Skill interfaces | ROS 2 actions (goal, feedback, result, cancel), OPC UA methods and state machines, gRPC or REST for cloud-connected cells |
| Composition | BehaviorTree.CPP style libraries, hierarchical state machines, PDDL-based planners, HTN planners |
| Capability and knowledge | RDF or OWL knowledge graphs, YAML or JSON registries, asset administration shell descriptions |
| Skill lifecycles | ROS 2 lifecycle nodes for configuration and activation stages |
| Real-time control | ros2_control controllers, real-time OS tasks for the primitive layer |
| Safety | Independent safety controllers and monitors, limiters, hardware safety chains |

**ROS 2 mapping sketch**

```mermaid
flowchart LR
    BT[BT Executive Node] -->|action goal| PK[Pick Skill Action Server]
    BT -->|action goal| MV[MoveTo Skill Action Server]
    PK -->|feedback, result| BT
    MV -->|feedback, result| BT
    PK --> MI[Motion Interface]
    MV --> NAV[Navigation Interface]
    REG[(Skill Registry / Capability Store)] --> BT
    MI --> RC[ros2_control Controllers]
    NAV --> RC
    RC --> HW[Hardware]
    ARB[Command Arbiter and Limiter] --> HW
```

Middleware behavior, executor semantics, and QoS defaults vary by distribution and configuration, so timing and preemption behavior must be validated on the target system.

---

### 9. Worked Example: Flexible Assembly Cell

**Goal**: A cell assembles a housing with a PCB and inspects it. Product variants change frequently.

**Resources**: Mobile base with arm (`arm_1`, `gripper_1`), fixed camera (`cam_1`), screwdriver tool (`tool_1`), conveyor (`conv_1`).

**Skill library**

| Skill | Type | Resources | Preconditions | Effects |
| --- | --- | --- | --- | --- |
| `move_to(loc)` | Primitive | base (excl.) | `robot-at(?from)` | `robot-at(loc)` |
| `detect(obj)` | Perception | cam_1 (shared) | camera calibrated | `pose_known(obj)` |
| `pick(obj)` | Composite | arm_1, gripper_1 (excl.) | `hand-empty`, `pose_known(obj)` | `holding(obj)` |
| `place(obj, loc)` | Composite | arm_1, gripper_1 (excl.) | `holding(obj)` | `at(obj, loc)`, `hand-empty` |
| `screw(part)` | Primitive | arm_1, tool_1 (excl.) | `at(part, fixture)` | `fastened(part)` |
| `inspect(obj)` | Perception | cam_1 (shared) | `at(obj, fixture)` | `inspected(obj)` |

**Task composition**

1. The product order (variant B) specifies: place housing, place PCB, fasten with 4 screws, inspect.
2. The task composer (HTN or a BT template parameterized by variant) generates the step list; a planner verifies feasibility against skill preconditions and effects.
3. Capability matching checks that resources exist for `Grasping`, `Screwing`, and `Inspecting`; if the screwdriver is unavailable, the matcher can reject the plan early or select an alternate cell.
4. The orchestrator executes steps, acquires resources, monitors status, and confirms effects via sensing.
5. Failure example: `pick(PCB)` fails with `no_grasp`. The executive retries after `re_perceive` with adjusted grasp parameters; after three failures it requests replanning (for example, alternate grasp pose or feeding the part again).

**Output** (behavior): Changing the product variant modifies only the task composition and parameters, while skills and capability descriptions remain unchanged. Reconfiguration time depends on the maturity of skill library and calibration.

**Cycle time estimate** (illustrative, requires measurement [Unverified]):

| Step | Duration (s) |
| --- | --- |
| Detect housing | 0.8 |
| Pick and place housing | 6.0 |
| Detect PCB | 0.8 |
| Pick and place PCB | 6.0 |
| Screw ×4 | 12.0 |
| Inspect | 2.0 |
| **Total** | **27.6** |

---

### 10. Skills and Learning

Learned components fit the architecture when wrapped as skills with the standard contract.

| Concern | Recommended practice |
| --- | --- |
| Unverifiable behavior | Wrap with **runtime monitors and safety filters** (limits, control barrier functions, shielding) |
| Unknown applicability | Define **preconditions** as the training distribution envelope (for example, object types, lighting) and check them at run time |
| Failure detection | Add progress metrics, timeouts, and outcome verification independent of the policy |
| Data collection | Log skill inputs, outputs, and outcomes to refine capability models and success estimates |
| Skill discovery | Segment demonstrations into candidate skills; validate and register them with explicit contracts |

A learned policy $a_t = \pi_\theta(o_t)$ is reactive and inherits speed but lacks inherent guarantees; the surrounding skill contract and monitoring provide the structure that makes it safe to compose.

**Language-model-assisted composition** proposes skill sequences from natural-language instructions. Proposed plans must be **validated** against skill schemas, preconditions and effects, resource availability, and safety constraints before execution, with unknown skills rejected, since generated plans may reference nonexistent skills or violate constraints [active research area; reliability varies].

---

### 11. Safety Structure

- **Safety functions live outside skills**: Emergency stop, speed and separation monitoring, force limits, and workspace limits are enforced by independent components, not by each skill's own code.
- **Skills cannot disable safety**: The orchestrator and skills have no authority over reflexes or the final limiter.
- **Hazard-oriented skill design**: Each skill declares hazards it can create (motion, force, tool activation) and required protective measures.
- **Safe-state definition per skill**: `preempt` drives to a defined safe state within a bounded time.
- **Independent hardware safety chain** for hazardous systems, designed against applicable standards (for example ISO 10218 for industrial robots, ISO 13849-1 and IEC 62061 for safety-related control systems, IEC 61508 as the generic framework) [consult current editions].
- **Change control**: Skill and capability version changes go through review and regression testing, since a new skill version can alter safety behavior.

---

### 12. Strengths

- **Reusability**: Skill libraries reused across products, cells, and robots.
- **Reconfigurability**: Recomposition and rebinding rather than reprogramming.
- **Planner integration**: Contracts yield planning operators automatically.
- **Uniform interfaces**: Same lifecycle and status for primitive, composite, and learned skills.
- **Testability**: Skills are testable in isolation against their contracts, with simulated resources.
- **Explainability**: Executed skill sequences with pre/postcondition checks give traceable task logs.
- **Vendor and platform decoupling**: Capability abstraction supports heterogeneous hardware.
- **Fit to industrial standards**: Maps to skill-based engineering, plug-and-produce, and standardized state models.

---

### 13. Limitations and Pitfalls

#### 13.1 Contract Drift and Unreliable Postconditions

If a skill's implementation no longer honors its declared effects, plans built on the contract fail. Verify postconditions via independent sensing and regression-test contracts.

#### 13.2 Over-Abstraction

Skills that hide too much (for example, a monolithic `assemble_product`) reduce reuse and observability; skills that are too fine-grained overwhelm planners and the executive. Choose granularity at natural task boundaries with meaningful preconditions and effects.

#### 13.3 Context-Dependent Success

Real skill success depends on continuous details (friction, lighting, object pose accuracy) not captured by symbolic preconditions. Treat success as probabilistic, add continuous feasibility checks (reachability, collision), and monitor.

#### 13.4 Grounding Errors

Wrong predicates from noisy sensing cause valid plans to fail. Use hysteresis and multi-sensor confirmation.

#### 13.5 Composition Explosion in Recovery Logic

Per-skill recovery branches multiply in composite skills. Prefer standardized recovery skills and structured escalation (retry, alternate parameters, alternate skill, replan, safe stop).

#### 13.6 Hidden Coupling Through Shared State

Blackboards and world models used as implicit global variables create unseen dependencies. Declare schemas and key ownership.

#### 13.7 Semantic Modeling Overhead

Ontologies and capability models require upfront effort and governance, and can diverge from actual system behavior. Start with minimal schemas and grow them as reuse needs appear.

#### 13.8 Timing Assumptions

Skills built on middleware actions inherit latency and jitter. Hard real-time loops belong in the primitive control layer, not in the skill orchestration layer.

---

### 14. Design Methodology

1. **Analyze tasks and variants** to identify recurring operations, and define candidate skills at meaningful task boundaries.
2. **Define hazards and safe states** per skill, and allocate protective functions to independent components.
3. **Write skill contracts** first: parameters, preconditions, invariants, effects, failure reasons, resources, timeouts.
4. **Model capabilities** with the minimum schema needed for matching and planning, linked to skills.
5. **Choose composition mechanisms**: BTs or state machines for execution structure, planners for automatic composition where models are reliable.
6. **Implement skills** with standard lifecycle and bounded-time `tick` and `preempt`.
7. **Build the registry and orchestrator** with resource management, monitoring, and structured escalation.
8. **Establish grounding**: sensing rules that verify preconditions and effects.
9. **Instrument**: log skill invocations, parameters, states, durations, failure reasons, and world snapshots for replay and calibration of capability estimates.
10. **Test** at levels: skill unit tests against mocked hardware, skill integration in simulation, orchestration with injected failures, then hardware with fault injection and regression suites on every skill version change.

**Testing checklist**: precondition violation handling; timeout and stall detection; preemption latency; resource deadlock and leak scenarios; stale world model rejection; contract regression across versions; grounding false positives and negatives; loss of orchestrator connection; combined faults.

---

**Key Points**

- Skill- and capability-based architectures organize robot software around **parameterized, self-describing skills** and **declarative capabilities**, separating task (what), capability (what is possible), and skill implementation (how).
- A **skill contract** (parameters, preconditions, invariants, effects, failure modes, resources, timing) and a **standard lifecycle** (idle, running, succeeded, failed, stopped) make skills composable, plannable, and monitorable.
- **Composition** uses behavior trees, state machines, and planners; composite skills expose the same contract as primitive ones, enabling recursive reuse.
- **Capability models** (schemas, ontologies, OPC UA models, asset administration shells) enable matching, dynamic binding, and reconfiguration.
- **Resource management and arbitration** prevent conflicts; safety functions stay in independent lower layers that skills cannot disable.
- Learned policies and language-model-generated plans integrate best when **wrapped in contracts, monitors, and validation**.
- Main risks are contract drift, grounding errors, over- or under-abstraction, recovery-logic explosion, and hidden shared-state coupling.

**Conclusion**

Skill- and capability-based architectures extend the skill layer of hybrid architectures into a systematic engineering approach: explicit contracts, uniform lifecycles, declarative capability descriptions, and runtime orchestration with resource management and monitoring. They deliver reuse and reconfigurability, provide a clean integration point for planners and learned components, and keep safety in independent layers. Their reliability depends on honest contracts verified by sensing, disciplined granularity, structured recovery, and regression testing; timing and behavior vary with platform, middleware, and configuration and should be validated on the target system.

**Related Topics**

- Three Layer Architectures
- Behavior Trees and Hierarchical State Machines
- Task and Motion Planning (TAMP)
- PDDL, HTN Planning, and Skill-Based Task Composition
- OPC UA Skills, Asset Administration Shells, and Plug-and-Produce
- Ontologies and Knowledge Graphs for Robotics
- ROS 2 Actions, Lifecycle Nodes, and ros2_control
- Learning from Demonstration and Skill Discovery
- Runtime Assurance, Safety Shields, and Control Barrier Functions
- Language-Model-Assisted Robot Task Planning and Validation