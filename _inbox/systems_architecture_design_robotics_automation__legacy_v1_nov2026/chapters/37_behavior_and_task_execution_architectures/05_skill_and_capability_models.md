## Skill and Capability Models


### Prerequisites

A skill and capability model describes *what a robot can do* in a form that software can reason about, independent of *how* any one program implements it. Before the model, we need a few building blocks. We start with a concrete analogy, then extract the principles.

**Analogy: a job posting and a résumé.** A job posting lists what a role requires ("can operate a forklift, holds a certificate, needs a flat surface"). A résumé lists what a person offers. A hiring manager matches the two and checks that preconditions are met. A skill and capability model does the same for robots: tasks state requirements, robots advertise capabilities, and a matcher decides which robot and which skill can fulfill which task.

| Term | Definition | Concrete example |
| --- | --- | --- |
| Capability | An abstract, implementation-independent ability of a robot or resource, described by what it achieves | "Can transport an object of up to 5 kg" |
| Skill | A concrete, executable implementation of a capability, with a defined interface and lifecycle | A `PickObject` action server |
| Task | A goal to accomplish, expressed in terms of required capabilities | "Move the part from station A to station B" |
| Primitive (action) | A low-level, short, atomic operation that a skill builds on | `move_joint`, `close_gripper` |
| Precondition | A condition that must hold before a skill may start | "Gripper is empty," "Object is reachable" |
| Postcondition (effect) | A condition expected to hold after a skill succeeds | "Object is held" |
| Invariant | A condition that must hold throughout execution | "Speed below 0.25 m/s near humans" |
| Resource | A physical or logical asset a skill uses, possibly exclusively | An arm, a gripper, a charging dock |
| World model (knowledge base) | The robot's representation of objects, places, and its own state | `holding(robot1, cup)` |
| Ontology | A formal vocabulary of concepts and relations used to describe capabilities and tasks | A class hierarchy of `Transport`, `Grasp`, `Inspect` |
| Behavior tree / state machine | A control structure that sequences skills at run time | A BT with `Sequence(Navigate, Pick)` |

**Key Points**

- *Capability* is the "what" and *skill* is the "how." One capability may be realized by several skills, and one skill may realize several capabilities.
- A task refers to capabilities, never to a specific implementation. This indirection is what makes a model reusable across robots and tools.
- Pre- and postconditions are the glue: they let a planner chain skills and let an executor verify that each step did what it promised.

### Why Model Skills and Capabilities

- **Reuse across tasks.** A skill written once (`PickObject`) is composed into many tasks.
- **Portability across robots.** Tasks bind to a capability, and each robot supplies its own skill implementation.
- **Automated composition.** Planners can assemble task sequences from declared preconditions and effects instead of hand-written scripts.
- **Reconfiguration in manufacturing.** [Inference] Skill-based engineering is widely discussed in flexible production because new products can be introduced by recombining existing skills, rather than reprogramming the cell.
- **Multi-robot allocation.** A task allocator matches required capabilities against each robot's advertised capabilities.
- **Verification and safety.** Explicit contracts support static checks and runtime monitoring.
- **Separation of roles.** Engineers write skills. Domain experts or operators compose tasks from them.

### The Layered Picture

```mermaid
flowchart TD
    subgraph Task["Task layer"]
        T["Task: required capabilities, goal state"]
    end
    subgraph Cap["Capability layer (abstract)"]
        C1["Capability: Transport"]
        C2["Capability: Grasp"]
        C3["Capability: Inspect"]
    end
    subgraph Skill["Skill layer (executable)"]
        S1["Skill: PickObject"]
        S2["Skill: PlaceObject"]
        S3["Skill: NavigateTo"]
    end
    subgraph Prim["Primitive and device layer"]
        P1["Motion primitives"]
        P2["Gripper driver"]
        P3["Navigation stack"]
    end
    T -->|"requires"| C1
    T -->|"requires"| C2
    C1 -->|"realized by"| S3
    C2 -->|"realized by"| S1
    C2 -->|"realized by"| S2
    S1 --> P1
    S1 --> P2
    S3 --> P3
```

**Reading the layers.**

- **Task layer.** States the goal and which capabilities it needs.
- **Capability layer.** Abstract, implementation-independent descriptions. This is the matching interface.
- **Skill layer.** Executable units with lifecycle, parameters, and results.
- **Primitive layer.** Controllers, drivers, and planners that skills call.

### Anatomy of a Skill

A well-specified skill has a defined contract. The elements below are common across skill-based architectures, though terminology differs between frameworks.

| Element | Purpose | Example for `PickObject` |
| --- | --- | --- |
| Name and identifier | Unique reference | `pick_object` |
| Realized capability | Which abstract capability it implements | `Grasp` |
| Input parameters | What the caller must supply | `object_id`, `grasp_type`, `max_force` |
| Output parameters | What the skill returns | `grasp_pose_used`, `holding` |
| Preconditions | Must hold before start | `reachable(object)`, `gripper_empty` |
| Postconditions | Expected after success | `holding(object)` |
| Invariants | Must hold during execution | `force <= max_force`, `no_collision` |
| Resources | Assets required, with exclusivity | `arm: exclusive`, `gripper: exclusive` |
| Lifecycle | States the skill passes through | idle, running, succeeded, failed, aborted |
| Failure modes | Defined outcomes on failure | `no_grasp_found`, `slip_detected`, `timeout` |
| Duration and cost model | Estimates for planning | 4 to 10 s (measured range) |
| Safety properties | Constraints for safe operation | Reduced speed when a person is detected |

#### Skill Lifecycle

A common model uses a small state machine that every skill follows, so an executor can treat all skills uniformly.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Checking : start(params)
    Checking --> Running : preconditions_ok
    Checking --> Failed : preconditions_violated
    Running --> Succeeded : goal_achieved
    Running --> Failed : error
    Running --> Aborting : cancel
    Aborting --> Aborted : stopped_safely
    Succeeded --> Idle : reset
    Failed --> Idle : reset
    Aborted --> Idle : reset
```

[Unverified] Industrial standards and frameworks define similar lifecycles with different state names (for example, OPC UA state-machine-based skill models). Consult the specification you adopt for exact states and transitions.

**Key Points**

- The `Checking` state makes precondition verification explicit and observable instead of implicit.
- `Aborting` is distinct from `Aborted`, because stopping safely may take time.
- A uniform lifecycle lets one generic executor supervise every skill.

### Formal View: Skills as Operators

In classical planning, a skill corresponds to an *operator* with preconditions and effects. Let the world state be a set of facts $s$. A skill $a$ has precondition set $\text{pre}(a)$, add-effects $\text{add}(a)$, and delete-effects $\text{del}(a)$. It is applicable in state $s$ when

$$\text{pre}(a) \subseteq s$$

and applying it yields

$$s' = \big(s \setminus \text{del}(a)\big) \cup \text{add}(a)$$

A **plan** is a sequence of skills $a_1, \dots, a_n$ that transforms an initial state $s_0$ into a state satisfying the goal $G$:

$$s_n \supseteq G$$

**Example.** Facts: `at(robot, A)`, `at(cup, A)`, `gripper_empty`.

- `Pick(cup)`: pre = {`at(robot, A)`, `at(cup, A)`, `gripper_empty`}, add = {`holding(cup)`}, del = {`gripper_empty`, `at(cup, A)`}
- `Navigate(A→B)`: pre = {`at(robot, A)`}, add = {`at(robot, B)`}, del = {`at(robot, A)`}
- `Place(cup, B)`: pre = {`at(robot, B)`, `holding(cup)`}, add = {`at(cup, B)`, `gripper_empty`}, del = {`holding(cup)`}

A plan from the initial state to goal `at(cup, B)` is `Pick(cup)`, `Navigate(A→B)`, `Place(cup, B)`.

This is the STRIPS-style view. Real skills add continuous parameters, durations, resources, and uncertain outcomes, so the discrete model is an abstraction. The abstraction can be wrong, for example when a grasp succeeds on the symbolic level but the object slipped physically. Verification at run time (checking postconditions against sensing) closes that gap.

### Capability Matching

Let a task require a set of capabilities $R$ and let a robot $i$ offer a set $C_i$. A necessary condition for robot $i$ to handle the task is

$$R \subseteq C_i$$

For a team, a task may be split so the union of offered capabilities covers it. Parameterized capabilities need constraint checks. For example, "transport" with a payload limit $p_i$ matches a task needing payload $w$ only if $w \le p_i$.

**Allocation as optimization.** With tasks $j$, robots $i$, a cost $c_{ij}$ for robot $i$ performing task $j$ (infinite if capability or constraint checks fail), and a binary assignment $x_{ij}$, a basic allocation problem is

$$\min \sum_{i}\sum_{j} c_{ij}\, x_{ij} \quad \text{subject to} \quad \sum_{i} x_{ij} = 1 \;\; \forall j,\quad \sum_{j} x_{ij} \le 1 \;\; \forall i$$

This is the classic assignment problem. Real systems add time windows, multi-step tasks, and uncertainty, which makes allocation harder. The formulation above is a baseline, not a complete treatment.

**Example: capability matcher (Python).**

```python
from dataclasses import dataclass, field
from typing import Dict, List, Optional, Set

@dataclass
class Capability:
    name: str
    params: Dict[str, float] = field(default_factory=dict)   # e.g. {"max_payload_kg": 5.0}

@dataclass
class Requirement:
    name: str
    constraints: Dict[str, float] = field(default_factory=dict)  # e.g. {"payload_kg": 3.0}

@dataclass
class Robot:
    id: str
    capabilities: List[Capability]

def satisfies(cap: Capability, req: Requirement) -> bool:
    if cap.name != req.name:
        return False
    # Example constraint rule: requirement 'payload_kg' must not exceed capability 'max_payload_kg'
    if "payload_kg" in req.constraints:
        limit = cap.params.get("max_payload_kg")
        if limit is None or req.constraints["payload_kg"] > limit:
            return False
    return True

def eligible_robots(robots: List[Robot], reqs: List[Requirement]) -> List[str]:
    out = []
    for r in robots:
        if all(any(satisfies(c, q) for c in r.capabilities) for q in reqs):
            out.append(r.id)
    return out

robots = [
    Robot("amr_1", [Capability("transport", {"max_payload_kg": 2.0})]),
    Robot("amr_2", [Capability("transport", {"max_payload_kg": 8.0})]),
    Robot("arm_1", [Capability("grasp", {"max_payload_kg": 3.0})]),
]
task = [Requirement("transport", {"payload_kg": 5.0})]
print(eligible_robots(robots, task))
```

**Output**

```text
['amr_2']
```

Only `amr_2` offers transport with a limit that covers 5 kg. The matcher is intentionally simple. Production matchers also check availability, location, battery, and current load.

### Describing Skills in Code

#### Declarative Skill Descriptor

A machine-readable descriptor (here YAML) separates the contract from the implementation. The schema below is illustrative and not a standard.

```yaml
skill:
  id: pick_object
  realizes: grasp
  version: 1.2.0
  parameters:
    in:
      - {name: object_id, type: string, required: true}
      - {name: grasp_type, type: enum, values: [top, side], default: top}
      - {name: max_force_n, type: float, unit: N, default: 20.0}
    out:
      - {name: holding, type: bool}
  preconditions:
    - reachable(object_id)
    - gripper_empty
  postconditions:
    success: [holding(object_id)]
    failure: [gripper_empty]
  invariants:
    - force_n <= max_force_n
  resources:
    - {name: arm, mode: exclusive}
    - {name: gripper, mode: exclusive}
  failure_modes: [no_grasp_found, slip_detected, timeout, precondition_violated]
  timeout_s: 30
```

**Key Points**

- Units and types are part of the contract. A missing unit is a classic source of bugs when skills are combined.
- A version number allows tasks to depend on a specific contract and lets contract changes be detected.
- The failure postcondition (`gripper_empty` on failure) documents the state the world is left in, which a recovery branch needs.

#### Skill Base Class with Contract Enforcement

```python
from abc import ABC, abstractmethod
from enum import Enum
from typing import Any, Callable, Dict, List

class SkillState(Enum):
    IDLE = "idle"
    CHECKING = "checking"
    RUNNING = "running"
    SUCCEEDED = "succeeded"
    FAILED = "failed"
    ABORTING = "aborting"
    ABORTED = "aborted"

class Skill(ABC):
    """Skill with explicit contract and lifecycle. Implementations must keep step() non-blocking."""
    name: str = "skill"

    def __init__(self, world: Dict[str, Any]):
        self.world = world
        self.state = SkillState.IDLE
        self.failure_reason: str | None = None

    # ---- contract (override in subclasses) ----
    def preconditions(self, params) -> List[Callable[[Dict, Dict], bool]]:
        return []

    def postconditions(self, params) -> List[Callable[[Dict, Dict], bool]]:
        return []

    def invariants(self, params) -> List[Callable[[Dict, Dict], bool]]:
        return []

    @abstractmethod
    def on_start(self, params) -> None: ...
    @abstractmethod
    def on_step(self, params) -> SkillState: ...          # returns RUNNING / SUCCEEDED / FAILED
    @abstractmethod
    def on_abort(self) -> None: ...                       # must stop side effects safely

    # ---- generic lifecycle driven by an executor ----
    def start(self, params):
        self.state = SkillState.CHECKING
        for cond in self.preconditions(params):
            if not cond(self.world, params):
                self.failure_reason = "precondition_violated"
                self.state = SkillState.FAILED
                return
        self.on_start(params)
        self.state = SkillState.RUNNING

    def step(self, params):
        if self.state != SkillState.RUNNING:
            return self.state
        for inv in self.invariants(params):
            if not inv(self.world, params):
                self.on_abort()
                self.failure_reason = "invariant_violated"
                self.state = SkillState.FAILED
                return self.state
        result = self.on_step(params)
        if result == SkillState.SUCCEEDED:
            for post in self.postconditions(params):
                if not post(self.world, params):
                    self.failure_reason = "postcondition_violated"
                    self.state = SkillState.FAILED
                    return self.state
        self.state = result
        return self.state

    def cancel(self):
        if self.state == SkillState.RUNNING:
            self.state = SkillState.ABORTING
            self.on_abort()
            self.state = SkillState.ABORTED
```

The base class makes three things generic: precondition checking on start, invariant monitoring on every step, and postcondition verification on success. The `postcondition_violated` outcome is the formal expression of "the skill said it succeeded, but sensing disagrees."

**Example: a concrete skill.**

```python
class PickObject(Skill):
    name = "pick_object"

    def preconditions(self, p):
        return [
            lambda w, p: w.get("gripper_empty", False),
            lambda w, p: p["object_id"] in w.get("reachable", set()),
        ]

    def postconditions(self, p):
        return [lambda w, p: w.get("holding") == p["object_id"]]

    def invariants(self, p):
        return [lambda w, p: w.get("force_n", 0.0) <= p.get("max_force_n", 20.0)]

    def on_start(self, p):
        self._ticks = 0
        # send a non-blocking grasp request to the arm driver here

    def on_step(self, p):
        self._ticks += 1
        if self._ticks >= 3:                    # stand-in for "grasp finished"
            self.world["holding"] = p["object_id"]
            self.world["gripper_empty"] = False
            return SkillState.SUCCEEDED
        return SkillState.RUNNING

    def on_abort(self):
        # cancel the grasp request and stop gripper motion
        pass

world = {"gripper_empty": True, "reachable": {"cup"}}
skill = PickObject(world)
params = {"object_id": "cup", "max_force_n": 20.0}
skill.start(params)
while skill.step(params) == SkillState.RUNNING:
    pass
print(skill.state.value, world["holding"])
```

**Output**

```text
succeeded cup
```

### Composition of Skills

Skills are combined into higher-level behavior in several ways. The mechanisms differ in flexibility and verifiability.

| Composition mechanism | Description | Strength | Limitation |
| --- | --- | --- | --- |
| Hand-written script | Fixed sequence in code | Simple | Rigid, hard to reuse |
| State machine | Skills as states, outcomes as transitions | Explicit modes, verifiable | Edge growth without hierarchy |
| Behavior tree | Skills as leaf nodes under control nodes | Reactive, modular | Needs care with halting and memory |
| Task planner (PDDL, HTN) | Skills as operators or methods, plan generated | Flexible, goal-driven | Needs an accurate symbolic model |
| Constraint-based / reactive task specification | Task described as constraints, controller resolves | Tight sensor-coupled behavior | Specialized tooling |
| LLM-assisted composition [Inference] | A language model proposes a skill sequence from a natural-language goal | Flexible for open-ended requests | Outputs need validation against the skill contracts before execution |

**Hierarchy of skills.**

- **Primitive skills** wrap a single controller or driver (`move_to_joint_config`, `open_gripper`).
- **Compound skills** are fixed compositions of primitives with internal recovery (`PickObject` = approach, grasp, lift, verify).
- **Task-level skills** coordinate compound skills and resources (`FetchAndDeliver`).

A skill's *abstraction level* should match the level at which a planner or operator reasons. Too fine-grained and planning becomes intractable. Too coarse and reuse and recovery granularity are lost.

#### Skills as Behavior Tree Leaves

A common pattern is to wrap each skill as a leaf action node. The leaf starts the skill on its first tick, returns `RUNNING` while the skill runs, and cancels the skill when halted.

```python
class SkillLeaf:
    """Adapter exposing a Skill to a behavior-tree tick loop (statuses as strings for brevity)."""
    def __init__(self, skill: Skill, params):
        self.skill, self.params = skill, params
        self.started = False

    def tick(self, bb):
        if not self.started:
            self.skill.start(self.params)
            self.started = True
        state = self.skill.step(self.params)
        if state == SkillState.RUNNING:
            return "RUNNING"
        self.started = False
        return "SUCCESS" if state == SkillState.SUCCEEDED else "FAILURE"

    def halt(self, bb):
        self.skill.cancel()
        self.started = False
```

The mapping between lifecycle states and tree statuses is the whole adapter. This is why a uniform skill lifecycle pays off: one adapter serves every skill.

#### Skills as Planner Operators

The same descriptor can be translated into a planning-domain operator. A simplified PDDL form of `PickObject`:

```pddl
(:action pick_object
  :parameters (?o - object ?r - robot ?l - location)
  :precondition (and (at ?r ?l) (at ?o ?l) (gripper_empty ?r))
  :effect (and (holding ?r ?o)
               (not (gripper_empty ?r))
               (not (at ?o ?l))))
```

Keeping a single source of truth for the contract, and generating the planner operator, the executor checks, and the documentation from it, avoids drift between them. [Inference] Drift between a symbolic model and the executable skill is a common source of failures in deployed systems, so generating artifacts from one descriptor is generally preferable to maintaining several by hand.

### Ontologies and Semantic Capability Descriptions

An **ontology** gives capabilities, objects, and tasks a shared vocabulary, so different engineers, tools, and vendors describe the same thing the same way. Ontologies are commonly written in languages such as OWL or RDF-based formats, and queried with SPARQL. Specific industrial vocabularies and standards exist for manufacturing capabilities and skills. [Unverified] Their current scope and maturity vary, so check the status of any specific standard before depending on it.

**Illustrative class hierarchy.**

```mermaid
flowchart TD
    Cap["Capability"] --> Man["Manipulation"]
    Cap --> Loc["Locomotion"]
    Cap --> Per["Perception"]
    Man --> Grasp["Grasp"]
    Man --> Place["Place"]
    Loc --> Nav["Navigate"]
    Per --> Insp["Inspect"]
    Per --> Loc2["Localize"]
    Grasp --> Pinch["PinchGrasp"]
    Grasp --> Suction["SuctionGrasp"]
```

**What the hierarchy buys.**

- **Subsumption.** A requirement for `Grasp` is satisfied by a robot offering `PinchGrasp` or `SuctionGrasp`, because both are kinds of `Grasp`.
- **Consistency checking.** A reasoner can detect contradictory descriptions.
- **Discovery.** A query such as "all skills realizing a Manipulation capability with payload at least 3 kg" works across heterogeneous robots.

**Example: capability query (illustrative SPARQL).**

```sparql
PREFIX ex: <http://example.org/robotics#>
SELECT ?robot ?skill WHERE {
  ?skill ex:realizes ?cap .
  ?cap   a ex:Grasp .
  ?robot ex:offers ?skill .
  ?skill ex:maxPayloadKg ?p .
  FILTER (?p >= 3.0)
}
```

**Trade-offs.** Ontologies improve interoperability but cost effort to build and maintain, and a poorly maintained ontology becomes shelfware. Use one when multiple parties, tools, or product families need a shared meaning, not for a single self-contained robot.

### Resource Modeling and Conflict Handling

Skills use resources, and conflicts arise when two skills need the same resource at once.

| Resource mode | Meaning | Example |
| --- | --- | --- |
| Exclusive | Only one skill at a time | The arm's motion interface |
| Shared | Several skills may use it concurrently | A read-only camera stream |
| Consumable | Quantity decreases with use | Battery charge, glue volume |
| Reservable | Held for a time window before use | A shared charging dock |

**Rules a resource manager typically enforces.**

1. A skill declares resources in its contract.
2. The executor acquires all exclusive resources before starting, or does not start.
3. Resources are released on success, failure, and abort alike.
4. Acquisition order is fixed or deadlock detection is used.

**Example: resource guard.**

```python
import threading
from contextlib import contextmanager

class ResourceManager:
    def __init__(self):
        self._locks = {}
        self._guard = threading.Lock()

    def _lock_for(self, name):
        with self._guard:
            return self._locks.setdefault(name, threading.Lock())

    @contextmanager
    def acquire(self, names):
        # Fixed (sorted) order prevents deadlock between skills that need the same set.
        ordered = sorted(names)
        locks = [self._lock_for(n) for n in ordered]
        acquired = []
        try:
            for lk in locks:
                if not lk.acquire(blocking=False):
                    raise RuntimeError("resource busy")
                acquired.append(lk)
            yield
        finally:
            for lk in reversed(acquired):
                lk.release()

rm = ResourceManager()
with rm.acquire(["arm", "gripper"]):
    pass  # run the pick skill here
```

Sorted acquisition order is the standard way to avoid circular waits when skills request overlapping resource sets. Using non-blocking acquisition keeps the executor responsive. A blocked request becomes a visible failure that the task layer handles, instead of a silent stall.

### Parameterization, Binding, and Late Binding

Tasks are written in terms of capabilities, and a **binding** step selects the concrete skill, robot, and parameter values.

| Binding time | When decided | Benefit | Cost |
| --- | --- | --- | --- |
| Design time | When the task is authored | Predictable, verifiable | Rigid |
| Deployment time | When the system is configured | Adapts to the installation | Needs reconfiguration for changes |
| Run time (late binding) | At execution, based on current state | Handles failures and availability changes | Needs a matcher and consistent contracts |

**Parameter sources.** A skill parameter can come from a literal in the task, the world model (`object_pose` from perception), a configuration file (`max_force_n`), or an output of an earlier skill. Declaring types and units makes mismatches detectable when the task is assembled, instead of when the robot moves.

**Example: type and unit check at composition time.**

```python
def check_binding(skill_in, provided):
    """skill_in: {name: (type, unit)}, provided: {name: (type, unit)}"""
    problems = []
    for name, (typ, unit) in skill_in.items():
        if name not in provided:
            problems.append(f"missing {name}")
            continue
        ptyp, punit = provided[name]
        if ptyp != typ:
            problems.append(f"{name}: type {ptyp} != {typ}")
        if punit != unit:
            problems.append(f"{name}: unit {punit} != {unit}")
    return problems

print(check_binding({"max_force_n": ("float", "N")},
                    {"max_force_n": ("float", "lbf")}))
```

**Output**

```text
['max_force_n: unit lbf != N']
```

A unit mismatch caught at composition time is cheap. The same mismatch caught at run time may damage a part.

### Skills in a ROS 2 Architecture

A common mapping places each skill behind an **action server** and the matcher or executor above it.

| Skill concept | ROS 2 mechanism |
| --- | --- |
| Start with parameters, run, report result | Action goal, feedback, result |
| Cancel and abort | Action cancel request |
| Skill lifecycle | Lifecycle (managed) node for activation, or a skill-level state published on a topic |
| Capability advertisement | A discovery topic or service, or a parameter-based registry |
| Preconditions and world facts | Subscriptions to a world-model topic or a query service |
| Skill parameters | Goal fields, or node parameters for configuration |

**Example: capability advertisement message (illustrative definition).**

```text
# SkillAdvertisement.msg (illustrative, not a standard message)
string robot_id
string skill_id
string capability
string version
string action_name        # e.g. "/robot1/pick_object"
string[] preconditions
string[] postconditions
string[] resources
builtin_interfaces/Duration typical_duration
```

**Key Points**

- The action server interface gives each skill a uniform start, feedback, result, and cancel contract.
- An executor can discover skills at run time by listening for advertisements, which supports late binding.
- Keep preconditions as machine-checkable expressions evaluated against a world model. Free-text conditions cannot be verified.
- [Unverified] Specific skill-based frameworks and libraries exist in the ROS ecosystem, and their maintenance status and API stability vary. Evaluate the current state of a project before adopting it.

### Runtime Execution Flow

```mermaid
sequenceDiagram
    participant Task as Task layer
    participant Match as Capability matcher
    participant Exec as Skill executor
    participant Res as Resource manager
    participant Skill as Skill (action server)
    participant World as World model
    Task->>Match: required capability + constraints
    Match-->>Task: candidate skill(s) and robot(s)
    Task->>Exec: run skill with bound parameters
    Exec->>World: check preconditions
    World-->>Exec: satisfied
    Exec->>Res: acquire resources
    Res-->>Exec: granted
    Exec->>Skill: start(goal)
    loop while running
        Skill-->>Exec: feedback
        Exec->>World: check invariants
    end
    Skill-->>Exec: result
    Exec->>World: verify postconditions
    Exec->>Res: release resources
    Exec-->>Task: status + failure reason
```

The executor, not the skill, owns precondition checks, invariant monitoring, postcondition verification, and resource release. This keeps skills simple and keeps the safety-relevant checks in one place.

### Design Principles

1. **Capability is abstract, skill is concrete.** Write tasks against capabilities. Bind to skills late.
2. **One clear contract per skill.** Parameters with types and units, preconditions, postconditions, invariants, resources, failure modes.
3. **Machine-checkable conditions.** Express conditions as evaluable predicates over a world model, not as prose.
4. **Uniform lifecycle.** Every skill follows the same states so generic tooling can supervise it.
5. **Non-blocking execution and safe abort.** A skill must be cancellable at any time and must leave the system in a known state.
6. **Verify, do not trust.** Check postconditions against sensing, since a skill's "success" is a claim.
7. **Choose granularity deliberately.** Match skill size to the level at which planning and recovery happen.
8. **Declare resources.** Exclusive resources are acquired by the executor, released on every exit path.
9. **Single source of truth.** Generate planner operators, runtime checks, and documentation from one descriptor.
10. **Version contracts.** Changes to parameters or conditions get a new version, and tasks state which version they need.
11. **Separate skill from control structure.** Skills do not decide what runs next. Behavior trees, state machines, or planners do.
12. **Model failure.** Every skill declares failure modes and the world state left behind, so recovery can be designed.

### Skills Versus Related Concepts

| Concept | Relation to skills and capabilities |
| --- | --- |
| Behavior tree or state machine | Provides the control structure that sequences skills. Does not define what a skill is |
| Action (ROS 2) | A transport mechanism for a skill, not a model of its contract |
| Planner operator (PDDL) | The symbolic abstraction of a skill, with preconditions and effects |
| Controller | A low-level primitive that a skill calls |
| Service (microservice) | A skill exposed over a network interface. Similar contract ideas, but a skill adds lifecycle, resources, and physical effects |
| Task | The goal that requires capabilities. Not the same as a skill |
| Behavior (reactive) | Often a continuous low-level response. A skill is a discrete, goal-directed unit with a result |

### Testing and Verification

**Contract tests.** For each skill, assert that preconditions block a start when violated, that postconditions are verified, and that invariants abort the skill.

```python
def test_precondition_blocks_start():
    world = {"gripper_empty": False, "reachable": {"cup"}}
    s = PickObject(world)
    s.start({"object_id": "cup"})
    assert s.state == SkillState.FAILED
    assert s.failure_reason == "precondition_violated"

def test_invariant_aborts():
    world = {"gripper_empty": True, "reachable": {"cup"}, "force_n": 50.0}
    s = PickObject(world)
    p = {"object_id": "cup", "max_force_n": 20.0}
    s.start(p)
    assert s.step(p) == SkillState.FAILED
    assert s.failure_reason == "invariant_violated"
```

**Further test layers.**

- **Abort-anywhere tests.** Cancel every skill in every lifecycle state and assert the system returns to a safe, known state with resources released.
- **Descriptor validation.** Check that every parameter has a type and unit, that every referenced predicate exists, and that every failure mode is documented.
- **Planner consistency.** Check that a plan produced from descriptors is executable by the executor, and that executing it reaches the goal in simulation.
- **Matching tests.** Verify that capability matching handles constraint boundaries (payload exactly at the limit, just above it).
- **Simulation with fault injection.** Inject sensor dropouts, failed grasps, and unavailable resources, and assert that failure reasons and recovery behave as designed.
- **Abstraction-gap tests.** Compare symbolic postconditions to sensed state to find places where the symbolic model claims more than the robot achieved.

### Common Pitfalls

- **Capabilities defined by implementation.** Describing a capability as "uses MoveIt" ties tasks to a tool and defeats portability. Describe the achieved effect instead.
- **Prose conditions.** Preconditions written as free text cannot be checked by software.
- **Trusting skill success.** Skipping postcondition verification lets symbolic and physical state diverge.
- **Wrong granularity.** Primitives exposed to the planner explode the search space. Monolithic skills block reuse and recovery.
- **Missing units and types.** Unit mismatches between composed skills cause physical errors.
- **Hidden resource use.** A skill that uses a resource it did not declare causes conflicts that appear only in multi-skill runs.
- **No safe abort.** A skill that cannot be cancelled breaks preemption in the layers above.
- **Contract drift.** Planner operators, executor checks, and documentation maintained separately diverge over time.
- **Overbuilt ontology.** A large formal model for a single robot adds cost without benefit.
- **Unmodeled failure.** A skill that fails without declaring the resulting world state leaves the recovery logic guessing.
- **Skills deciding control flow.** A skill that internally chooses the next skill hides logic from the task layer and reduces reuse.
- **Treating the model as the safety system.** Contracts and monitors in application software do not replace safety-rated hardware and functional safety design.

### Design Checklist

| Check | Question |
| --- | --- |
| Abstraction | Are tasks written against capabilities rather than specific implementations? |
| Contract | Does each skill declare parameters with types and units, conditions, resources, and failure modes? |
| Checkability | Are all conditions machine-evaluable against a world model? |
| Lifecycle | Do all skills follow one lifecycle, including a safe abort path? |
| Verification | Are postconditions checked against sensing, not assumed? |
| Granularity | Does skill size match the level of planning and recovery? |
| Resources | Are resources declared, acquired by the executor, and released on every exit path? |
| Binding | Is it clear when capabilities are bound to skills (design, deployment, or run time)? |
| Versioning | Are contracts versioned, with tasks stating the version they need? |
| Single source | Are planner operators, runtime checks, and docs generated from one descriptor? |
| Failure | Does each skill declare its failure outcomes and the resulting world state? |
| Safety | Are safety-rated functions independent of the skill layer? |
| Testing | Are contract, abort, matching, and fault-injection tests in place? |

**Conclusion**

Skill and capability models separate *what a robot can do* from *how it does it*. Capabilities are abstract and implementation-independent, so tasks and matchers can reason about them. Skills are executable units with explicit contracts: typed parameters, preconditions, postconditions, invariants, resources, a uniform lifecycle, and declared failure modes. The same contract supports planning (as an operator with preconditions and effects), execution (precondition checks, invariant monitoring, postcondition verification), allocation (capability matching and constraints), and verification. The recurring design discipline is to keep conditions machine-checkable, verify rather than trust reported success, make every skill safely abortable, declare resources, generate artifacts from a single descriptor, and keep control flow in the layer above. Because frameworks, standards, and vocabularies differ in terminology and maturity, confirm the specifics of the ones you adopt.

**Related Topics**

- Task planning with PDDL and hierarchical task networks (HTN)
- Behavior trees and hybrid FSM/BT architectures with skills as leaves
- Capability ontologies and semantic descriptions (OWL, RDF, SPARQL)
- Multi-robot task allocation and market-based methods
- World models, knowledge bases, and state estimation for precondition checking
- OPC UA and industrial skill-based engineering models
- ROS 2 actions, lifecycle nodes, and skill discovery
- Runtime monitoring, contract-based design, and verification
- LLM-assisted task composition with validation against skill contracts
- Functional safety and safety-rated supervision