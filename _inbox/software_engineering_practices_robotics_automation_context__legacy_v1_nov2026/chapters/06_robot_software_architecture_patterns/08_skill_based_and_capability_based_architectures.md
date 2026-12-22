## Skill Based and Capability Based Architectures


### Overview

**Skill-based** and **capability-based** architectures organize robot software around *what the robot can do* rather than *which algorithms or devices it contains*. A **skill** is a reusable, parameterized, executable unit of robot behavior with a defined interface, preconditions, postconditions, and lifecycle (for example, `pick`, `place`, `move_to_pose`, `open_door`). A **capability** is a declarative description of an ability that the system (or a specific resource) offers, independent of how it is implemented (for example, "can grasp objects up to 2 kg," "can localize in a 2D map," "can transport payloads").

The two ideas are complementary:

- **Capabilities** describe *what is possible* and are used for **matching, planning, and resource allocation**.
- **Skills** are the *executable realizations* of capabilities, invoked by an executive, planner, or operator.

These architectures arose from industrial automation and manufacturing research (flexible, reconfigurable production and plug-and-produce cells), from the three-layer robotics tradition (the skill layer beneath a sequencer and planner), and from semantic and ontology-driven approaches to describing resources. Well-known lines of work include the three-layer "skills" of 3T, task-level programming in industrial robotics, the **capability-skill-service** model used in Industry 4.0 research, the **RobMoSys** ecosystem's separation of roles, and skill frameworks in research platforms such as SkiROS and CoSTAR [Inference: exact feature sets differ by project and version].

**Key Points**

- A skill is an *executable* unit with a contract; a capability is a *declarative* description used for reasoning and matching.
- The approach shifts the programming unit from low-level motions to task-relevant abilities, enabling reuse across tasks, robots, and sites.
- A skill contract typically includes **parameters, preconditions, postconditions, invariants, resources, timeouts, and outcomes**.
- Explicit contracts enable **automatic planning, validation, monitoring, and runtime reconfiguration**.
- The main costs are modeling effort, ontology and interface governance, and the risk of leaky or overly coarse abstractions.

### Motivation

| Driver | Problem Without Skills/Capabilities | Benefit |
| --- | --- | --- |
| Task variability | Each task is programmed as a bespoke motion script | Compose tasks from reusable skills |
| Robot heterogeneity | Task logic hard-wired to one robot | Match required capabilities to whatever robot provides them |
| Reconfigurable production | Retooling requires reprogramming | Plug-and-produce by capability discovery |
| Non-expert programming | Only roboticists can change behavior | Operators compose and parameterize skills |
| Validation | Errors found only at runtime | Check preconditions and resource conflicts before execution |
| Fleet operation | Manual assignment of tasks to robots | Allocate tasks by advertised capabilities and availability |
| Traceability and safety | Implicit assumptions in code | Explicit contracts, assumptions, and limits |

### Core Concepts and Terminology

**Skill**

A parameterized, reusable, executable behavior with a defined interface and semantics, capable of reporting progress and outcome.

**Primitive (Motion/Device Primitive)**

A low-level action such as a Cartesian move or gripper command. Skills are often composed of primitives.

**Capability**

An abstract, implementation-independent description of an ability, including its inputs, outputs, and quality or constraint properties.

**Service (in capability-skill-service models)**

The externally invocable interface through which a skill is offered and executed in a system, often network-accessible.

**Skill Contract**

The formal or semi-formal specification of a skill: parameters, preconditions, postconditions, invariants, effects, resources, and failure modes.

**Precondition / Postcondition / Invariant**

Conditions required before execution, guaranteed after successful execution, and maintained during execution, respectively.

**Resource**

An entity a skill needs exclusively or shared (arm, gripper, workspace region, conveyor, compute budget).

**Task**

A goal-directed composition of skills, often produced by a planner, behavior tree, or workflow engine.

**Capability Matching**

Determining which resources or robots can satisfy the capabilities a task requires.

**Skill Library / Skill Registry**

A catalog of available skills and their descriptions, used for discovery and instantiation.

### Relationship Among Capability, Skill, Task, and Primitive

```mermaid
flowchart TD
    TASK[Task: assemble part]
    TASK -->|requires| CAP1[Capability: grasp object]
    TASK -->|requires| CAP2[Capability: insert part]
    CAP1 -->|realized by| SK1[Skill: pick]
    CAP2 -->|realized by| SK2[Skill: peg_in_hole]
    SK1 --> PR1[Primitive: move_linear]
    SK1 --> PR2[Primitive: close_gripper]
    SK2 --> PR3[Primitive: force_controlled_insert]
    SK1 -->|offered by| RES[Resource: arm + gripper]
    SK2 -->|offered by| RES
```

| Level | Nature | Answers the Question | Example |
| --- | --- | --- | --- |
| **Task** | Goal-oriented composition | What must be achieved? | Assemble product A |
| **Capability** | Declarative ability | What can be done? | "Can insert cylindrical parts, tolerance 0.1 mm" |
| **Skill** | Executable behavior | How is it executed here? | `peg_in_hole(part, target)` |
| **Primitive** | Device-level action | Which low-level action runs? | Force-guarded linear move |

### Anatomy of a Skill

A well-defined skill exposes more than a function signature.

| Element | Description | Example (`pick`) |
| --- | --- | --- |
| **Name and version** | Identity and compatibility | `pick`, v1.2 |
| **Parameters** | Typed inputs with units and ranges | `object_id`, `grasp_type`, `approach_speed_mps` |
| **Preconditions** | Must hold before start | Gripper empty, object reachable, workspace clear |
| **Postconditions** | Guaranteed on success | Object held, gripper closed on object |
| **Invariants** | Hold during execution | Force below limit, arm within joint limits |
| **Effects** | World-state changes | `holding(object_id)` becomes true |
| **Required resources** | What it uses | `arm_1`, `gripper_1`, `workspace_zone_A` |
| **Outcomes** | Result set | `SUCCESS`, `NOT_REACHABLE`, `GRASP_FAILED`, `TIMEOUT`, `ABORTED` |
| **Timing** | Expected and maximum duration | Nominal 3 s, timeout 10 s |
| **Feedback** | Progress reporting | Phase: approach, grasp, lift |
| **Preemption** | Behavior on cancel | Stop safely, release resources |
| **Safety assumptions** | Conditions relied on | Speed limits enforced by host |

#### Skill Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> CheckingPreconditions: start(params)
    CheckingPreconditions --> Running: preconditions satisfied
    CheckingPreconditions --> Failed: precondition violated
    Running --> Succeeded: postconditions verified
    Running --> Failed: fault or invariant violated
    Running --> Preempting: cancel requested
    Preempting --> Aborted: safe stop complete
    Succeeded --> Idle: reset
    Failed --> Idle: reset
    Aborted --> Idle: reset
```

### Skill Interface Example

The following Python sketch defines a skill contract, a world-state model, and a simple pick skill. It is illustrative, not a production framework.

```python
from abc import ABC, abstractmethod
from dataclasses import dataclass, field
from enum import Enum, auto
from typing import Dict, FrozenSet, Set


class Outcome(Enum):
    SUCCESS = auto()
    PRECONDITION_FAILED = auto()
    EXECUTION_FAILED = auto()
    TIMEOUT = auto()
    ABORTED = auto()


@dataclass(frozen=True)
class SkillResult:
    outcome: Outcome
    detail: str = ""


@dataclass
class WorldState:
    facts: Set[str] = field(default_factory=set)

    def holds(self, fact: str) -> bool:
        return fact in self.facts

    def apply(self, add: FrozenSet[str], remove: FrozenSet[str]) -> None:
        self.facts -= remove
        self.facts |= add


@dataclass(frozen=True)
class SkillContract:
    name: str
    preconditions: FrozenSet[str]
    add_effects: FrozenSet[str]
    delete_effects: FrozenSet[str]
    resources: FrozenSet[str]
    timeout_s: float


class Skill(ABC):
    contract: SkillContract

    def check_preconditions(self, world: WorldState) -> bool:
        return all(world.holds(p) for p in self.contract.preconditions)

    @abstractmethod
    def execute(self, params: Dict, world: WorldState) -> SkillResult: ...

    def cancel(self) -> None:
        """Request safe preemption. Default: nothing to stop."""
```

```python
class PickSkill(Skill):
    def __init__(self, arm):
        self._arm = arm
        self.contract = SkillContract(
            name="pick",
            preconditions=frozenset({"gripper_empty", "object_reachable"}),
            add_effects=frozenset({"holding_object"}),
            delete_effects=frozenset({"gripper_empty"}),
            resources=frozenset({"arm_1", "gripper_1"}),
            timeout_s=10.0,
        )

    def execute(self, params, world):
        if not self.check_preconditions(world):
            return SkillResult(Outcome.PRECONDITION_FAILED, "unmet precondition")
        if not self._arm.move_to(params["pregrasp_pose"]):
            return SkillResult(Outcome.EXECUTION_FAILED, "approach failed")
        if not self._arm.close_gripper(force_n=params.get("force_n", 20.0)):
            return SkillResult(Outcome.EXECUTION_FAILED, "grasp failed")
        world.apply(self.contract.add_effects, self.contract.delete_effects)
        return SkillResult(Outcome.SUCCESS)
```

The contract is data. That property lets a planner reason over `preconditions` and effects without executing the skill.

### Capability Descriptions

A capability description is declarative and implementation-independent. It commonly states:

- **What** the ability is (a name drawn from a shared vocabulary or ontology).
- **Inputs and outputs** with types.
- **Constraints and quality properties** (payload, reach, accuracy, speed).
- **Which skills or services realize it** on which resource.

**Example: capability advertisement (YAML)**

```yaml
capability:
  id: grasp_object
  description: Acquire and hold a rigid object with a gripper
  inputs:
    - name: object_pose
      type: pose3d
  outputs:
    - name: grasp_result
      type: outcome
  properties:
    max_payload_kg: 2.0
    max_object_width_mm: 80
    repeatability_mm: 0.1
realized_by:
  - skill: pick
    version: "1.2"
    resource: robot_cell_3/arm_1
```

**Example: capability matching (Python)**

```python
from dataclasses import dataclass
from typing import Dict, List


@dataclass(frozen=True)
class CapabilityOffer:
    resource: str
    capability: str
    properties: Dict[str, float]


@dataclass(frozen=True)
class CapabilityRequirement:
    capability: str
    minimums: Dict[str, float]   # property -> required minimum value


def satisfies(offer: CapabilityOffer, req: CapabilityRequirement) -> bool:
    if offer.capability != req.capability:
        return False
    return all(offer.properties.get(k, float("-inf")) >= v
               for k, v in req.minimums.items())


def match(offers: List[CapabilityOffer],
          req: CapabilityRequirement) -> List[str]:
    return [o.resource for o in offers if satisfies(o, req)]


offers = [
    CapabilityOffer("cell1/arm", "grasp_object", {"max_payload_kg": 1.0}),
    CapabilityOffer("cell2/arm", "grasp_object", {"max_payload_kg": 5.0}),
]
req = CapabilityRequirement("grasp_object", {"max_payload_kg": 2.0})
print(match(offers, req))
```

**Output**



```
['cell2/arm']
```

Only `cell2/arm` meets the required payload. Real systems add more property types (ranges, enumerations, units), preference ordering, and availability checks.

### Architecture Overview

```mermaid
flowchart TD
    subgraph TASKLAYER[Task Layer]
        PLAN[Task Planner / Workflow Engine]
        BT[Behavior Tree or Sequencer]
    end
    subgraph KNOW[Knowledge]
        ONT[Capability Ontology / Vocabulary]
        WM[World Model and State]
        REG[Skill and Capability Registry]
    end
    subgraph SKILLLAYER[Skill Layer]
        SM[Skill Manager: lifecycle, resources, monitoring]
        SK1[Skill: pick]
        SK2[Skill: place]
        SK3[Skill: navigate]
    end
    subgraph DEVLAYER[Device Layer]
        HAL[Hardware Abstraction Layer]
        CTRL[Controllers]
    end
    PLAN --> BT
    PLAN --> REG
    PLAN --> WM
    ONT --> REG
    BT --> SM
    SM --> SK1
    SM --> SK2
    SM --> SK3
    SK1 --> HAL
    SK2 --> HAL
    SK3 --> HAL
    HAL --> CTRL
    SM -. effects and status .-> WM
```

| Component | Responsibility |
| --- | --- |
| **Task planner / workflow engine** | Selects and orders skills to achieve goals |
| **Sequencer / behavior tree** | Executes and monitors the ordered skills, handles recovery |
| **Registry** | Catalog of skills and capabilities, with metadata |
| **Ontology / vocabulary** | Shared, agreed terms for capabilities and world facts |
| **World model** | State used to evaluate preconditions and record effects |
| **Skill manager** | Instantiates skills, arbitrates resources, enforces timeouts, reports status |
| **Skills** | Execute behaviors using controllers and device interfaces |
| **HAL and controllers** | Hardware-facing execution |

### From Capabilities to Plans to Execution

```mermaid
sequenceDiagram
    participant User as Operator / Goal Source
    participant Plan as Task Planner
    participant Reg as Registry
    participant Man as Skill Manager
    participant Sk as Skill
    User->>Plan: goal (holding tool at station B)
    Plan->>Reg: which skills achieve required effects?
    Reg-->>Plan: pick, navigate, place with contracts
    Plan->>Plan: order skills, check preconditions and resources
    Plan->>Man: plan [navigate(A), pick(tool), navigate(B), place(tool)]
    Man->>Sk: start navigate(A)
    Sk-->>Man: SUCCESS, effects applied
    Man->>Sk: start pick(tool)
    Sk-->>Man: EXECUTION_FAILED (grasp)
    Man->>Plan: failure report, replan request
    Plan->>Man: revised plan
```

### Planning With Skill Contracts

Because a skill contract states preconditions and effects, a planner can search over skill sequences. This mirrors classical planning (STRIPS/PDDL-style action models).

**Example: a compact forward-search planner over skill contracts**

```python
from collections import deque
from typing import List, Optional


def plan(initial: frozenset, goal: frozenset, skills: List[SkillContract],
         max_depth: int = 8) -> Optional[List[str]]:
    frontier = deque([(initial, [])])
    seen = {initial}
    while frontier:
        state, steps = frontier.popleft()
        if goal <= state:
            return steps
        if len(steps) >= max_depth:
            continue
        for c in skills:
            if c.preconditions <= state:
                nxt = frozenset((state - c.delete_effects) | c.add_effects)
                if nxt not in seen:
                    seen.add(nxt)
                    frontier.append((nxt, steps + [c.name]))
    return None


skills = [
    SkillContract("pick", frozenset({"gripper_empty", "at_source"}),
                  frozenset({"holding"}), frozenset({"gripper_empty"}),
                  frozenset({"arm"}), 10.0),
    SkillContract("move_to_dest", frozenset({"holding"}),
                  frozenset({"at_dest"}), frozenset({"at_source"}),
                  frozenset({"base"}), 30.0),
    SkillContract("place", frozenset({"holding", "at_dest"}),
                  frozenset({"placed", "gripper_empty"}), frozenset({"holding"}),
                  frozenset({"arm"}), 8.0),
]

print(plan(frozenset({"gripper_empty", "at_source"}),
           frozenset({"placed"}), skills))
```

**Output**



```
['pick', 'move_to_dest', 'place']
```

Production planners (PDDL planners, HTN planners, or task-and-motion planners) handle numeric fluents, durations, resource conflicts, and geometric feasibility, which this breadth-first sketch omits.

### Skill Composition

| Composition Mechanism | Description | Suitability |
| --- | --- | --- |
| **Sequence** | Skills run in order | Simple procedures |
| **Fallback / selector** | Try alternatives until one succeeds | Recovery and robustness |
| **Parallel** | Independent skills run concurrently | Drive while scanning |
| **Conditional / loop** | Branching and repetition | Inspection routines |
| **Behavior trees** | Hierarchical, reactive composition | Common executive representation |
| **Hierarchical task networks** | Abstract tasks decomposed into skills | Planning with domain knowledge |
| **State machines** | Explicit transitions | Small, well-bounded procedures |
| **Graphical / block-based tools** | Non-expert composition | Shop-floor programming |
| **Compound (macro) skills** | A skill defined as a composition of others | Reuse at higher abstraction |

**Example: compound skill built from primitives and skills**

```python
class PickAndPlace(Skill):
    def __init__(self, pick: Skill, place: Skill):
        self._pick, self._place = pick, place
        self.contract = SkillContract(
            name="pick_and_place",
            preconditions=pick.contract.preconditions,
            add_effects=place.contract.add_effects,
            delete_effects=frozenset(),
            resources=pick.contract.resources | place.contract.resources,
            timeout_s=pick.contract.timeout_s + place.contract.timeout_s,
        )

    def execute(self, params, world):
        r = self._pick.execute(params["pick"], world)
        if r.outcome is not Outcome.SUCCESS:
            return r
        return self._place.execute(params["place"], world)
```

The compound skill derives its contract from its parts: it aggregates resources and timeouts and inherits the first skill's preconditions. Deriving contracts automatically from compositions is an area where simplifications (as here) can hide interactions, so validation remains necessary.

### Resource Management

Skills that need the same physical resource must not run concurrently.

| Concern | Mechanism |
| --- | --- |
| **Exclusive resources** | Locks or leases held for the duration of a skill |
| **Shared resources** | Read-only or capacity-limited access |
| **Deadlock avoidance** | Acquire in a fixed global order, or acquire all-or-nothing |
| **Priority and preemption** | Higher-priority skills can preempt with safe stop |
| **Lease expiry** | Timed leases so crashed skills release resources |
| **Workspace zones** | Spatial resources shared among robots |

**Example: all-or-nothing resource acquisition**

```python
import threading

class ResourceManager:
    def __init__(self):
        self._lock = threading.Lock()
        self._held = {}                       # resource -> owner

    def acquire(self, owner: str, resources: frozenset) -> bool:
        with self._lock:
            if any(r in self._held for r in resources):
                return False
            for r in resources:
                self._held[r] = owner
            return True

    def release(self, owner: str) -> None:
        with self._lock:
            for r in [r for r, o in self._held.items() if o == owner]:
                del self._held[r]
```

The all-or-nothing rule prevents partial acquisition, which is a common source of deadlock.

### Skill Manager and Execution Monitoring

```python
import time

class SkillManager:
    def __init__(self, resources: ResourceManager, world: WorldState):
        self._res = resources
        self._world = world

    def run(self, skill: Skill, params: dict, owner: str) -> SkillResult:
        c = skill.contract
        if not skill.check_preconditions(self._world):
            return SkillResult(Outcome.PRECONDITION_FAILED, c.name)
        if not self._res.acquire(owner, c.resources):
            return SkillResult(Outcome.EXECUTION_FAILED, "resources busy")
        start = time.monotonic()
        try:
            result = skill.execute(params, self._world)
            if time.monotonic() - start > c.timeout_s:
                return SkillResult(Outcome.TIMEOUT, "exceeded contract timeout")
            return result
        except Exception as exc:
            skill.cancel()
            return SkillResult(Outcome.EXECUTION_FAILED, str(exc))
        finally:
            self._res.release(owner)
```

This sketch checks the timeout after the fact. A production manager would enforce it during execution by cancelling the skill, since a hung skill would otherwise never return.

### Standards, Models, and Frameworks

| Model / Framework | Idea |
| --- | --- |
| **Three-layer architectures (3T, ATLANTIS)** | A skill layer below a sequencer and planner |
| **Capability-Skill-Service model** | Layered description of manufacturing abilities, executable skills, and network-exposed services |
| **Asset Administration Shell (Industry 4.0)** | Standardized digital description of assets, which can carry capability and skill submodels |
| **OPC UA (including skill-oriented information models)** | Interoperable information modeling and invocation of machine functions |
| **PackML / state models** | Standard machine state machines for automation units |
| **RobMoSys** | Model-driven ecosystem separating roles, with composable building blocks |
| **SkiROS and similar research frameworks** | Ontology-backed skills and task planning on ROS |
| **Behavior tree ecosystems** | Executive layer that invokes skills as leaf nodes |
| **PDDL / HTN** | Planning languages over action models |
| **ROS 2 actions** | Common transport for long-running skills with goal, feedback, result, and cancel |

Details of these models differ by publication and version, and mappings here are simplified.

### Mapping Skills to ROS 2

ROS 2 **actions** fit the skill lifecycle naturally: a goal (parameters), periodic feedback (progress), a result (outcome), and cancellation (preemption).

| Skill Concept | ROS 2 Realization |
| --- | --- |
| Skill invocation | Action goal |
| Parameters | Goal message fields |
| Progress | Action feedback |
| Outcome | Result code and message |
| Preemption | Action cancel request |
| Lifecycle | Lifecycle nodes hosting the action server |
| Registry | Parameter-driven list, service, or a dedicated skill-registry node |
| Executive | Behavior tree with action-client leaf nodes |
| Resource arbitration | Dedicated manager node or shared lock service |

**Example: skill action definition (conceptual)**



```
# PickObject.action
# Goal
string object_id
string grasp_type
float32 approach_speed_mps
---
# Result
uint8 outcome              # 0 SUCCESS, 1 NOT_REACHABLE, 2 GRASP_FAILED, 3 TIMEOUT
string detail
---
# Feedback
string phase               # approach, grasp, lift
float32 progress
```

**Example: behavior tree invoking skills (text notation)**

```plaintext
Sequence "FetchTool"
├── Action: NavigateSkill (target: tool_station)
├── Fallback "AcquireTool"
│   ├── Action: PickSkill (object: tool)
│   └── Sequence "Retry"
│       ├── Action: RescanSkill
│       └── Action: PickSkill (object: tool)
├── Action: NavigateSkill (target: bench)
└── Action: PlaceSkill (location: bench)
```

### Dynamic Discovery and Plug-and-Produce

Capability-based architectures support **runtime reconfiguration**: resources announce what they can do, and the system adapts.

```mermaid
sequenceDiagram
    participant New as New Resource
    participant Reg as Registry
    participant Val as Validator
    participant Orch as Orchestrator
    New->>Reg: announce capabilities and skill interfaces
    Reg->>Val: validate descriptions and versions
    Val-->>Reg: accepted or rejected with reasons
    Reg->>Orch: capability set changed
    Orch->>Orch: re-evaluate task-to-resource assignment
    Orch->>New: assign tasks matching its capabilities
```

| Concern | Practice |
| --- | --- |
| **Trust and authentication** | Verify identity and integrity of announcing resources |
| **Description validation** | Schema and semantic checks before registration |
| **Version compatibility** | Match skill interface versions, refuse incompatible ones |
| **Health and liveness** | Heartbeats; remove capabilities of failed resources |
| **Safety re-assessment** | New combinations may require renewed safety analysis |
| **Graceful removal** | Reassign in-flight work when a resource disappears |

Automatic reconfiguration does not remove the need for risk assessment; adding a new resource to a cell can change hazards in ways a capability match does not capture.

### Skill Parameterization and Reuse

| Technique | Purpose |
| --- | --- |
| **Typed parameters with units** | Prevent unit and frame errors |
| **Frames and reference objects** | Express poses relative to objects or stations, not absolute coordinates |
| **Defaults and ranges** | Safe defaults, validated limits |
| **Skill teaching / learning from demonstration** | Acquire parameters or trajectories from examples |
| **Parameter sets per context** | Different force limits per material or product |
| **Skill specialization** | Derive a specialized skill (for example, `pick_delicate`) from a general one |

**Example: parameter schema with validation**

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class PickParams:
    object_id: str
    approach_speed_mps: float = 0.2
    grip_force_n: float = 20.0

    def __post_init__(self):
        if not (0.01 <= self.approach_speed_mps <= 0.5):
            raise ValueError("approach_speed_mps must be within [0.01, 0.5]")
        if not (1.0 <= self.grip_force_n <= 60.0):
            raise ValueError("grip_force_n must be within [1.0, 60.0]")
```

The bounds shown are illustrative; real limits depend on the gripper, the object, and applicable safety requirements.

### Verification, Testing, and Safety

| Technique | Purpose |
| --- | --- |
| **Contract tests** | Confirm each skill honors its declared pre/postconditions and outcomes |
| **Simulation scenarios** | Exercise skills and compositions across variations |
| **Pre-execution plan validation** | Check preconditions, resource conflicts, and reachability before running |
| **Runtime monitors** | Watch invariants, timeouts, and postconditions during execution |
| **Fault injection** | Force skill failures to test recovery logic |
| **Formal methods** | Model checking of compositions and contracts where warranted |
| **Hardware-in-the-loop** | Validate timing and physical behavior |
| **Safety layer independence** | Speed, force, and stop functions enforced beneath skills |

**Example: postcondition monitor**

```python
def run_with_postcondition_check(skill, params, world, expected_facts):
    result = skill.execute(params, world)
    if result.outcome is Outcome.SUCCESS:
        missing = [f for f in expected_facts if not world.holds(f)]
        if missing:
            return SkillResult(Outcome.EXECUTION_FAILED,
                               f"postcondition not satisfied: {missing}")
    return result
```

**Example: contract test**

```python
def test_pick_skill_reports_precondition_failure():
    class FakeArm:
        def move_to(self, pose): return True
        def close_gripper(self, force_n): return True

    world = WorldState(facts={"gripper_empty"})      # object_reachable missing
    result = PickSkill(FakeArm()).execute({"pregrasp_pose": None}, world)
    assert result.outcome is Outcome.PRECONDITION_FAILED

def test_pick_skill_applies_effects_on_success():
    class FakeArm:
        def move_to(self, pose): return True
        def close_gripper(self, force_n): return True

    world = WorldState(facts={"gripper_empty", "object_reachable"})
    result = PickSkill(FakeArm()).execute({"pregrasp_pose": None}, world)
    assert result.outcome is Outcome.SUCCESS
    assert world.holds("holding_object") and not world.holds("gripper_empty")
```

**Output** (expected from a standard `pytest` run of the two tests)



```
2 passed
```

Skill-level checks are software measures. Safety-critical functions such as protective stops, speed and separation monitoring, and force limiting must be implemented in independently verified safety-rated systems rather than inside skills.

### Skill-Based Versus Capability-Based Emphasis

| Aspect | Skill-Based Emphasis | Capability-Based Emphasis |
| --- | --- | --- |
| **Primary artifact** | Executable behavior with contract | Declarative ability description |
| **Main use** | Execution, composition, reuse | Matching, planning, allocation, discovery |
| **Typical consumer** | Executive, behavior tree, operator | Planner, orchestrator, fleet manager |
| **Binding time** | Design or deployment | Often runtime |
| **Knowledge form** | Code plus contract | Ontology, properties, constraints |
| **Typical domain** | Single robot or cell programming | Reconfigurable production, heterogeneous fleets |
| **Main risk** | Skills too low-level or too specific | Vocabulary drift, over-modeling, brittle matching |

Most practical systems use both: capabilities to decide *which* resource and skill to use, and skills to *do* it.

### Comparison With Related Architectures

| Architecture | Relationship |
| --- | --- |
| **Three-layer architectures** | Skill layer corresponds to the reactive/skill tier; capabilities extend the deliberative tier with matching |
| **Behavior-based / subsumption** | Behaviors are reactive and implicit; skills carry explicit contracts and are invoked deliberately |
| **Plugin architectures** | Skills are often delivered as plugins loaded into a skill manager |
| **Service-oriented architecture** | Capability-skill-service models expose skills as network services |
| **Hardware abstraction layers** | Skills consume HAL interfaces; capabilities describe what HAL-backed resources permit |
| **Behavior trees** | Executive that composes and monitors skills |
| **Workflow/BPMN engines** | Coordinate skills in business-process style at cell or factory level |

### Design Guidelines

1. **Define contracts before code.** Write parameters, preconditions, effects, resources, outcomes, and timeouts first.
2. **Choose the right granularity.** Skills should be meaningful to task designers yet reusable; avoid both single-motion micro-skills and monolithic task scripts.
3. **Keep skills free of mission logic.** Sequencing and recovery belong to the executive or planner.
4. **Make effects and conditions machine-readable,** so planners and validators can use them.
5. **Use a controlled vocabulary.** Share capability and fact names through an ontology or schema registry.
6. **Model resources explicitly** and arbitrate them centrally.
7. **Report structured outcomes,** not only success or failure.
8. **Support cancellation** with safe, bounded preemption.
9. **Verify postconditions** rather than trusting return codes alone.
10. **Version skills and capabilities,** and check compatibility on registration.
11. **Enforce safety independently** below the skill layer.
12. **Test skills in isolation and in composition,** including failure paths.

### Common Pitfalls

**Key Points**

- **Wrong granularity:** skills so fine-grained that composition becomes programming in disguise, or so coarse that they cannot be reused.
- **Contracts that lie:** declared preconditions or effects that the implementation does not honor, silently invalidating plans.
- **Incomplete world models:** preconditions that cannot be evaluated because the needed state is not observed.
- **Vocabulary drift:** capability and fact names diverging between teams and vendors.
- **Hidden coupling:** skills communicating through shared mutable state instead of declared effects.
- **Ignoring resource conflicts:** two skills commanding one arm.
- **Unbounded execution:** skills without timeouts or cancellation.
- **Frame and unit confusion:** parameters with implicit frames or units.
- **Over-modeling:** heavy ontologies maintained at more cost than benefit.
- **Static matching only:** capability matches that ignore current availability, health, or wear.
- **Trusting effects blindly:** assuming postconditions hold without sensing.
- **Safety embedded in skills:** relying on skill code instead of independent safety functions.
- **Plan-execution gap:** plans that pass symbolic checks but are geometrically or dynamically infeasible.

### Worked Example: Reconfigurable Assembly Cell

**Scenario:** An assembly cell has two robots and a conveyor. A new product variant requires screwing a cover onto a housing. A third station with a screwdriving robot is added without reprogramming the existing cell.

| Element | Description |
| --- | --- |
| **Task** | Assemble housing, insert PCB, fasten cover |
| **Required capabilities** | `grasp_object`, `insert_part`, `fasten_screw`, `transport_part` |
| **Existing offers** | Robot 1: `grasp_object`, `insert_part`; Conveyor: `transport_part` |
| **New offer** | Robot 3: `fasten_screw` (torque range 0.5 to 3 N·m) |
| **Skills** | `pick`, `peg_in_hole`, `screw`, `convey` |

```mermaid
flowchart LR
    subgraph TASK[Task: assemble variant B]
        T1[grasp housing] --> T2[insert PCB] --> T3[transport] --> T4[fasten cover]
    end
    T1 -. requires grasp_object .-> R1[Robot 1 - pick]
    T2 -. requires insert_part .-> R1
    T3 -. requires transport_part .-> CV[Conveyor - convey]
    T4 -. requires fasten_screw .-> R3[Robot 3 - screw]
    NEW[Robot 3 announces fasten_screw] --> REG[Registry]
    REG --> ORCH[Orchestrator re-matches]
    ORCH --> R3
```

**Steps**

1. Robot 3 announces its `fasten_screw` capability with torque properties and its skill interface.
2. The registry validates the description and version.
3. The orchestrator re-evaluates the task, finds the previously unmatched `fasten_screw` requirement satisfied, and assigns it.
4. The planner regenerates the sequence and checks preconditions, resources, and the conveyor hand-over.
5. The executive runs the plan; failures trigger local retry, then alternative resources, then replanning.
6. Before production release, the changed cell configuration undergoes a risk assessment and safety validation, since adding a robot and shared workspace changes the hazard profile.

**Example: capability requirement and offers**

```yaml
task_requirements:
  - capability: fasten_screw
    minimums:
      torque_max_nm: 2.5

offers:
  - resource: station3/robot
    capability: fasten_screw
    properties:
      torque_max_nm: 3.0
  - resource: station1/robot
    capability: grasp_object
    properties:
      max_payload_kg: 2.0
```

**Output** (result of matching `fasten_screw` with a minimum of 2.5 N·m)



```
fasten_screw -> station3/robot
```

The existing skills and task logic are unchanged. The system needed a new resource description, a registry update, and a re-plan. Actual plug-and-produce deployments also require interface compatibility, network configuration, calibration, and commissioning, which capability matching alone does not provide.

### Governance and Lifecycle of Skill Libraries

| Practice | Description |
| --- | --- |
| **Ownership** | Named owner for each skill and capability definition |
| **Review** | Contract review for safety and semantics before release |
| **Semantic versioning** | Major changes for contract-breaking updates |
| **Deprecation policy** | Announce, warn, and remove over documented releases |
| **Documentation** | Machine-readable contract plus human-readable usage notes |
| **Telemetry** | Success rates, durations, and failure modes per skill |
| **Regression suites** | Simulation scenarios run on every release |
| **Certification evidence** | Trace skills to hazard analyses where safety-relevant |

### Conclusion

Skill-based and capability-based architectures shift robot software organization from algorithms and devices to abilities. Skills package executable behaviors behind explicit contracts of parameters, preconditions, effects, resources, timeouts, and outcomes, while capabilities describe those abilities declaratively so planners and orchestrators can match tasks to resources, validate plans, and reconfigure at runtime. Executives such as behavior trees compose skills, planners reason over their contracts, and resource managers arbitrate shared hardware. Success depends on choosing the right granularity, keeping contracts honest and machine-readable, using a controlled vocabulary, verifying postconditions, and anchoring safety in independent layers beneath the skill abstraction.

**Related Topics**

- Three Layer Architectures
- Behavior Trees and Hierarchical Finite State Machines
- Task Planning with PDDL and HTN
- Plugin Architectures for Planners and Controllers
- Ontologies and Knowledge Representation for Robotics
- Asset Administration Shell and OPC UA for Automation
- Reconfigurable Manufacturing and Plug-and-Produce Systems
- ROS 2 Actions and Lifecycle Nodes
- Learning from Demonstration and Skill Acquisition
- Multi-Robot Task Allocation and Fleet Orchestration