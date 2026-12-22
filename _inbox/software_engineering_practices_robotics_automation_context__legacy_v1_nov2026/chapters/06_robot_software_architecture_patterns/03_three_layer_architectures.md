## Three Layer Architectures


### Overview

A **three-layer architecture** (often abbreviated **3T**, from Bonasso et al.) is a hybrid robot control architecture that separates control into three tiers organized by **time scale** and **level of abstraction**:

1. **Reactive (Skill/Controller) Layer:** fast, closed-loop sensing-to-actuation behaviors.
2. **Sequencing (Executive) Layer:** activates and deactivates skills in the right order, monitors progress, and handles contingencies.
3. **Deliberative (Planner) Layer:** reasons over a world model to produce goals, plans, and schedules.

The pattern emerged in the late 1980s and early 1990s as researchers reconciled two limitations. Pure Sense-Plan-Act (a sequential cycle of sensing, model-updating, planning, and acting) reacts too slowly to a changing world, while purely reactive, behavior-based control lacks foresight and cannot sequence long tasks. Three-layer designs assign each concern to the layer best suited to it. Well-known instances include Gat's **ATLANTIS** (Controller, Sequencer, Deliberator), Bonasso's **3T** (Skills, RAPs, Planner), and Arkin's **AuRA**. Related hierarchical systems include NASA's **CLARAty** and **NASREM**.

**Key Points**

- Layers are separated by time scale: milliseconds (reactive), sub-second to seconds (sequencing), seconds to minutes or longer (deliberative).
- The **sequencing layer** is the defining element; it is the glue that translates abstract plans into skill activations and translates skill events into plan-level state.
- Safety and reflexes live in the fastest, simplest layer so they never depend on slow or variable-latency planning.
- Information flows *down* as goals and skill activations and *up* as events, status, and failures.
- The architecture trades higher integration complexity for a good balance of foresight and responsiveness.

### Why Three Layers

| Concern | Reactive-Only | Deliberative-Only | Three-Layer |
| --- | --- | --- | --- |
| Response to sudden obstacles | Excellent | Poor | Excellent (reactive layer) |
| Long-horizon goal achievement | Poor | Excellent | Excellent (planner) |
| Task sequencing and recovery | Weak | Brittle | Explicit (executive) |
| Compute predictability | High | Low | Layered: bounded at the bottom |
| Design and integration effort | Low | Moderate | High |

The layered split also aligns naturally with **different engineering disciplines and runtime constraints**: control engineers own the skill layer (real-time, deterministic), robotics software engineers own the executive (event-driven), and AI/planning specialists own the deliberator (search-based, variable latency).

### Layer-by-Layer Description

```mermaid
flowchart TD
    subgraph L3[Layer 3 - Deliberative / Planner]
        GOAL[Goal and Mission Management]
        PLAN[Task and Route Planner]
        WM[World Model and Maps]
    end
    subgraph L2[Layer 2 - Sequencing / Executive]
        SEQ[Plan Sequencer]
        MON[Monitor and Exception Handler]
        SKM[Skill Manager]
    end
    subgraph L1[Layer 1 - Reactive / Skill]
        SK[Skills: behaviors and control loops]
        SAFE[Reflexes and Safety Monitors]
    end
    GOAL --> PLAN
    WM --> PLAN
    PLAN -- plan / task network --> SEQ
    SEQ --> SKM
    SKM -- activate / configure --> SK
    SK -- events: done, failed, blocked --> MON
    MON --> SEQ
    SEQ -- replan request / failure report --> PLAN
    SENS[Sensors] --> SK
    SENS --> SAFE
    SENS --> WM
    SK --> ACT[Actuators]
    SAFE --> ACT
```

#### Layer 1: Reactive (Skill / Controller) Layer

**Responsibility:** Real-time, closed-loop control. Each **skill** is a continuously running control law or behavior with well-defined inputs, outputs, and lifecycle (for example, `follow_wall`, `move_to_pose`, `grasp`, `track_line`).

**Characteristics**

- Time scale: milliseconds to tens of milliseconds (loop rates commonly from tens of Hz to kHz, depending on the platform).
- Little or no explicit world model; uses sensor data directly.
- Skills are **enabled and disabled** by the layer above and emit **events** (for example, `SKILL_DONE`, `BLOCKED`).
- Hosts **reflexes and safety monitors** (emergency stop, velocity limiting, collision avoidance) that can override skill outputs.

**Typical technologies:** real-time control loops, `ros2_control` controllers, PLC or microcontroller firmware, motor drivers, reactive local planners.

#### Layer 2: Sequencing (Executive) Layer

**Responsibility:** Turn a plan into a coordinated series of skill activations, watch for events, and decide what happens next, including recovery.

**Characteristics**

- Time scale: sub-second to seconds; event-driven rather than fixed-rate.
- Selects **which skills to run** and **with what parameters** given the current context.
- Monitors skill outcomes and handles **contingencies** (retry, use alternate method, abort, escalate).
- Maintains **task-level state** (which step is active, what has been achieved).
- Typically implemented as **finite state machines, hierarchical state machines, behavior trees, or a reactive plan language** (such as RAPs, PRS, or TDL).

**Typical technologies:** BehaviorTree.CPP, py_trees, SMACH, FlexBE, Nav2 BT Navigator, action clients and servers.

#### Layer 3: Deliberative (Planner) Layer

**Responsibility:** Reason about goals, resources, and the future to produce plans.

**Characteristics**

- Time scale: seconds to minutes or longer; may be event-triggered or run periodically.
- Uses a **world model** (maps, object poses, symbolic facts) and planning techniques.
- Produces **task plans** (sequences or hierarchies of actions), **global routes**, and **schedules**.
- Responds to **replan requests** from the executive, not to every sensor update.

**Typical technologies:** PDDL planners, hierarchical task network (HTN) planners, task-and-motion planning (TAMP), A* or Dijkstra global planners, mission schedulers, fleet managers.

### Summary Table of the Layers

| Attribute | Reactive | Sequencing | Deliberative |
| --- | --- | --- | --- |
| **Time scale** | ms | sub-second to seconds | seconds to minutes+ |
| **Activation** | Continuous, periodic | Event-driven | Event-driven or periodic |
| **World model** | Minimal | Task state | Rich, global |
| **Output** | Actuator commands, events | Skill activations, replan requests | Plans, goals, routes |
| **Primary concern** | Stability and safety | Coordination and recovery | Optimality and foresight |
| **Typical representation** | Control laws, behaviors | State machines, behavior trees, reactive plans | Symbolic or metric plans |
| **Failure impact** | Immediate physical effect | Task stalls or aborts | Suboptimal or delayed plans |

### Information Flow and Interfaces

Interfaces between layers determine whether the architecture succeeds. A common convention:

| Direction | Content | Example |
| --- | --- | --- |
| Deliberative to Executive | Plan, goals, constraints, deadlines | Ordered task list, route waypoints |
| Executive to Reactive | Skill activation, parameters, enable/disable | `activate(follow_wall, distance=0.5)` |
| Reactive to Executive | Events, status, feedback | `SKILL_DONE`, `BLOCKED`, `NO_PROGRESS` |
| Executive to Deliberative | Failure reports, replan requests, progress | `REPLAN(reason=blocked_corridor)` |
| Sensors to Deliberative | Filtered, abstracted state for the world model | Updated occupancy map |
| Sensors to Reactive | Raw or lightly filtered data | Range scans, encoder ticks |

**Design principle:** Layers should communicate through **goals, feedback, and results** (message- or action-style interfaces) instead of shared mutable state, which limits coupling and simplifies independent testing.

```mermaid
sequenceDiagram
    participant D as Deliberator
    participant E as Executive
    participant R as Reactive Skills
    D->>E: Plan [goto_shelf, grasp_item, goto_dock]
    E->>R: activate goto_shelf
    R-->>E: event SKILL_DONE
    E->>R: activate grasp_item
    R-->>E: event FAILED (object not found)
    E->>R: activate reposition, then grasp_item again
    R-->>E: event FAILED again
    E->>D: replan request (grasp failed twice)
    D-->>E: Revised plan [goto_alt_shelf, grasp_item, goto_dock]
    E->>R: activate goto_alt_shelf
```

### The Sequencing Layer in Depth

Because the executive is the distinguishing component, it merits detailed treatment.

#### Responsibilities

- **Task decomposition:** expand abstract plan steps into skill-level actions.
- **Skill orchestration:** start, stop, configure, and parameterize skills.
- **Event handling:** react to skill completion, failure, timeouts, and external events.
- **Contingency management:** apply retries, alternate methods, and escalation.
- **Resource management:** avoid conflicting use of actuators or sensors.
- **Synchronization:** coordinate concurrent skills (for example, drive while scanning).

#### Sequencer Implementation Approaches

| Approach | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Finite state machine (FSM)** | States and explicit transitions | Simple, analyzable | Transition count grows quickly |
| **Hierarchical state machine** | Nested states with shared transitions | Reuses common behavior | More complex semantics |
| **Behavior tree (BT)** | Tree of sequence, fallback, and leaf nodes ticked from the root | Modular, reactive, reusable subtrees | Requires discipline with blackboard state |
| **Reactive plan language (RAPs, PRS, TDL)** | Declarative procedures with contexts and fallbacks | Expressive recovery logic | Steeper learning curve, less common tooling |
| **Petri net / statechart formalisms** | Formal concurrency models | Verifiable concurrency | Heavy modeling effort |

#### Example: Behavior Tree Executive (text notation)

```plaintext
Sequence "FetchAndDeliver"
├── Action: NavigateToShelf
├── Fallback "AcquireItem"
│   ├── Action: GraspItem
│   └── Sequence "RecoverGrasp"
│       ├── Action: Reposition
│       └── Action: GraspItem
├── Action: NavigateToDock
└── Action: ReleaseItem
```

A **Sequence** node succeeds only if every child succeeds in order. A **Fallback** node tries each child until one succeeds. This structure encodes recovery locally, so the deliberator is consulted only if the whole subtree fails.

### Reference Implementation

The following Python code is a compact, runnable illustration of the pattern. It uses threads and queues to represent different loop rates and is intended for teaching, not production real-time use.

```python
import threading
import time
from queue import Queue, Empty

# ---------------------------------------------------------------
# Layer 1: Reactive / Skill layer
# ---------------------------------------------------------------
class ReactiveLayer:
    def __init__(self, get_sensors, send_command, rate_hz=50):
        self.get_sensors = get_sensors
        self.send_command = send_command
        self.period = 1.0 / rate_hz
        self.skill = None
        self.events = Queue()
        self._lock = threading.Lock()
        self._running = True

    def activate(self, skill):
        with self._lock:
            self.skill = skill

    def stop(self):
        self._running = False

    def run(self):
        while self._running:
            start = time.monotonic()
            sensors = self.get_sensors()

            # Reflex: always overrides skills
            if sensors["front_range_m"] < 0.25:
                self.send_command({"v": 0.0, "omega": 0.0})
                self.events.put(("BLOCKED", None))
            else:
                with self._lock:
                    skill = self.skill
                if skill is not None:
                    command, status = skill(sensors)
                    self.send_command(command)
                    if status in ("DONE", "FAILED"):
                        self.events.put((status, None))
                        with self._lock:
                            self.skill = None

            time.sleep(max(0.0, self.period - (time.monotonic() - start)))

# ---------------------------------------------------------------
# Layer 2: Sequencing / Executive layer
# ---------------------------------------------------------------
class Executive:
    MAX_LOCAL_RETRIES = 2

    def __init__(self, reactive, skills, request_replan):
        self.reactive = reactive
        self.skills = skills
        self.request_replan = request_replan
        self.plan = []
        self.current = None
        self.retries = 0
        self.done = threading.Event()

    def load_plan(self, plan):
        self.plan = list(plan)
        self.retries = 0
        self._advance()

    def _advance(self):
        if not self.plan:
            self.current = None
            self.reactive.activate(None)
            self.done.set()
            return
        self.current = self.plan.pop(0)
        self.retries = 0
        self.reactive.activate(self.skills[self.current])

    def tick(self):
        try:
            event, _ = self.reactive.events.get(timeout=0.05)
        except Empty:
            return
        if event == "DONE":
            self._advance()
        elif event in ("FAILED", "BLOCKED"):
            if self.retries < self.MAX_LOCAL_RETRIES:
                self.retries += 1
                self.reactive.activate(self.skills[self.current])  # local retry
            else:
                self.request_replan(self.current, event)            # escalate

# ---------------------------------------------------------------
# Layer 3: Deliberative / Planner layer
# ---------------------------------------------------------------
class Deliberator:
    def __init__(self, world_model):
        self.world_model = world_model

    def make_plan(self, goal, exclude=()):
        # Placeholder for PDDL, HTN, or graph search
        candidates = ["goto_shelf_A", "goto_shelf_B"]
        target = next(c for c in candidates if c not in exclude)
        return [target, "grasp_item", "goto_dock", "release_item"]
```

**Example (wiring the layers together)**

```python
import threading

def build_system(get_sensors, send_command, skills, world_model):
    reactive = ReactiveLayer(get_sensors, send_command)
    deliberator = Deliberator(world_model)
    failed_targets = set()

    def request_replan(action, reason):
        failed_targets.add(action)
        new_plan = deliberator.make_plan("deliver_item", exclude=failed_targets)
        executive.load_plan(new_plan)

    executive = Executive(reactive, skills, request_replan)

    threading.Thread(target=reactive.run, daemon=True).start()
    executive.load_plan(deliberator.make_plan("deliver_item"))
    while not executive.done.is_set():
        executive.tick()
    reactive.stop()
```

Notes on the illustration:

- The reactive loop runs at a fixed rate; the executive is **event-driven** via a queue.
- Replanning is invoked only after local retries are exhausted, demonstrating **escalation**.
- Python threading does not provide hard real-time guarantees. Production systems place the reactive layer on a real-time OS, microcontroller, or real-time executor.

### Concrete Instances

| Architecture | Reactive Layer | Sequencing Layer | Deliberative Layer |
| --- | --- | --- | --- |
| **ATLANTIS (Gat)** | Controller (reactive skills) | Sequencer (conditional sequencing) | Deliberator (planning and world modeling) |
| **3T (Bonasso et al.)** | Skill manager with continuous skills | RAP interpreter (Reactive Action Packages) | Planner (for example, AP planner) |
| **AuRA (Arkin)** | Schema-based reactive execution | Plan sequencer and cartographer | Mission planner and navigator |
| **CLARAty (NASA)** | Functional layer | (Decision layer contains executive and planner) | Decision layer |
| **Modern ROS 2 stack (typical)** | Controller server, `ros2_control`, collision monitor | BT Navigator or behavior-tree executive, action clients | Planner server, mission planner, task planner |

Details of these systems differ across publications, and mappings above are simplified for comparison.

### Mapping to ROS 2 and Nav2

The pattern maps cleanly to common ROS 2 structures, although ROS 2 does not enforce it.

```mermaid
flowchart LR
    MISSION[Mission / Task Planner] -- NavigateToPose goal --> BTNAV[BT Navigator - Sequencer]
    BTNAV -- ComputePathToPose --> PLANSRV[Planner Server - Deliberative]
    BTNAV -- FollowPath --> CTRL[Controller Server - Reactive]
    CTRL -- cmd_vel_nav --> SMOOTH[Velocity Smoother]
    SMOOTH --> COLL[Collision Monitor - Reflex]
    COLL -- cmd_vel --> BASE[Base Driver]
    BTNAV -- recovery actions --> REC[Recovery Behaviors]
```

| Layer | Typical ROS 2 Realization |
| --- | --- |
| Deliberative | Mission planner nodes, Nav2 planner server, costmap and map servers, task planners |
| Sequencing | Nav2 BT Navigator, behavior-tree executive, state-machine nodes, action clients |
| Reactive | Controller server, `ros2_control`, collision monitor, motor drivers |

Package names, action names, and parameters depend on the ROS 2 distribution and Nav2 version.

### Timing and Execution Model

Each layer runs at a different rate and often on different execution resources.

| Layer | Execution Style | Scheduling Considerations |
| --- | --- | --- |
| Reactive | Periodic, deterministic | Fixed priority, bounded jitter, real-time OS or dedicated controller |
| Sequencing | Event-driven | Must respond quickly to events without blocking on planning |
| Deliberative | Asynchronous, variable duration | Run in separate thread or process; use timeouts or anytime algorithms |

**Design rule:** the reactive layer must **never block** waiting on the executive or planner. If higher layers are late or absent, skills should continue safely or fall back to a safe state.

**Example: bounded planner call with timeout and fallback**

```python
from concurrent.futures import ThreadPoolExecutor, TimeoutError

_pool = ThreadPoolExecutor(max_workers=1)

def plan_with_deadline(planner, goal, timeout_s=2.0, fallback=None):
    future = _pool.submit(planner.make_plan, goal)
    try:
        return future.result(timeout=timeout_s)
    except TimeoutError:
        return fallback  # executive continues with prior plan or safe hold
```

### Strengths and Limitations

**Strengths**

- Balances foresight with rapid reaction.
- Isolates safety-critical, fast control from slow, variable-latency planning.
- Supports independent development, testing, and replacement of each layer.
- Provides an explicit place for recovery logic (the executive).
- Scales to complex missions through abstraction.

**Limitations**

- Greater architectural complexity and integration cost.
- Layer interfaces and abstractions are difficult to define well.
- World representations may diverge across layers, causing inconsistent decisions.
- Failures spanning layers are harder to debug.
- The boundary between executive and planner is often blurred in practice, leading to duplicated logic.
- Excessive for simple tasks that a single state machine can handle.

### Design Guidelines

1. **Keep safety in the lowest, fastest layer.** Emergency stops and collision reflexes must not depend on the planner, network, or non-real-time code.
2. **Define skills with clear contracts.** Specify preconditions, postconditions, parameters, events, and timeouts for each skill.
3. **Keep the executive thin but explicit.** Encode task flow and recovery there rather than burying it in skills or the planner.
4. **Escalate gradually.** Try skill-level recovery first, then executive-level alternatives, then replanning.
5. **Bound planner latency.** Use timeouts, anytime planners, and safe behavior when no plan arrives.
6. **Manage world-model consistency.** Timestamp data, assign clear ownership of each model, and handle staleness.
7. **Prefer message and action interfaces over shared state.** This aids testing and distribution across processes or machines.
8. **Instrument each layer.** Track loop rates, deadline misses, event latency, and replanning frequency.
9. **Test layers independently, then integrated.** Use unit tests, simulation, hardware-in-the-loop, and fault injection at layer boundaries.

**Example: skill contract (YAML)**

```yaml
skill: move_to_pose
preconditions:
  - localization_confidence >= 0.8
  - estop_released
parameters:
  goal_pose: {type: pose2d, required: true}
  max_speed_mps: {type: float, default: 0.8}
events:
  - SKILL_DONE
  - BLOCKED
  - NO_PROGRESS
timeouts:
  no_progress_s: 10
  total_s: 120
postconditions:
  - distance_to_goal <= 0.1
```

### Common Pitfalls

**Key Points**

- **Planner in the control loop:** slow planning inside a real-time loop causes deadline misses.
- **Fat executive or fat skills:** logic leaking between layers blurs responsibilities and hinders reuse.
- **Leaky abstractions:** the planner assumes capabilities that skills cannot reliably deliver.
- **Missing recovery paths:** no defined response when a skill fails or times out.
- **Replan storms:** repeated replanning triggered by transient events, causing thrashing. Add hysteresis and retry limits.
- **Stale world models:** plans built on outdated maps or poses.
- **Skill interference:** concurrent skills fighting over the same actuator without arbitration.
- **Untested layer boundaries:** each layer passes its tests while integration fails.
- **Over-engineering:** applying three layers to a task that does not need deliberation.

### Worked Example: Hospital Delivery Robot

**Scenario:** A robot delivers supplies between hospital rooms, avoiding people, using elevators, and returning to charge.

| Layer | Responsibilities in This Scenario |
| --- | --- |
| **Deliberative** | Prioritize delivery requests, compute room-to-room routes, schedule charging, choose alternate routes when corridors are closed |
| **Sequencing** | Run the delivery procedure: navigate, call elevator, board, exit, hand over, handle blockage or failure |
| **Reactive** | Follow paths, avoid people and carts, stop on imminent contact, align to elevator doors, limit speed near people |

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> PlanDelivery: request received
    PlanDelivery --> GoToElevator: route found
    PlanDelivery --> Idle: no feasible route
    GoToElevator --> CallElevator: arrived
    GoToElevator --> Recover: blocked
    CallElevator --> BoardElevator: door open
    CallElevator --> Recover: timeout
    BoardElevator --> ExitElevator: floor reached
    ExitElevator --> GoToRoom: exited
    GoToRoom --> Handover: arrived
    GoToRoom --> Recover: blocked
    Handover --> ReturnToDock: item delivered
    Recover --> GoToElevator: local retry succeeded
    Recover --> PlanDelivery: replan needed
    Recover --> Escalate: retries exhausted
    Escalate --> Idle: operator assistance requested
    ReturnToDock --> Idle: docked
```

**Example: escalation policy (configuration)**

```yaml
recovery_policy:
  blocked_corridor:
    - action: wait
      duration_s: 10
    - action: clear_local_costmap
    - action: replan_route
      excluded: [blocked_segment]
    - action: request_operator
  elevator_timeout:
    - action: recall_elevator
      max_attempts: 2
    - action: replan_route
      avoid: [elevators]
```

**Output** (representative event trace when a person blocks the corridor once):



```
PlanDelivery -> GoToElevator -> Recover(wait) -> GoToElevator -> CallElevator -> BoardElevator
-> ExitElevator -> GoToRoom -> Handover -> ReturnToDock -> Idle
```

The trace shows local recovery (a short wait) resolving the block without involving the deliberative layer. If the block persisted, the executive would escalate to route replanning and, finally, an operator request. Actual traces depend on environment, timing, and implementation.

### Testing and Verification

| Technique | Target Layer | Purpose |
| --- | --- | --- |
| **Skill unit tests** | Reactive | Verify stimulus-response and contract adherence |
| **Real-time timing analysis** | Reactive | Confirm loop rates and jitter bounds on target hardware |
| **State machine or BT tests** | Sequencing | Verify transitions, fallbacks, and recovery |
| **Mocked-skill executive tests** | Sequencing | Test task logic without hardware |
| **Planner benchmark suites** | Deliberative | Measure plan quality and latency |
| **Fault injection at boundaries** | All | Simulate skill failure, late plans, lost events |
| **Simulation scenarios** | All | Test dynamic obstacles, blockages, and replanning |
| **Hardware-in-the-loop** | All | Validate integration with real timing and sensors |

**Example: executive test with a mocked reactive layer**

```python
class FakeReactive:
    def __init__(self, scripted_events):
        self.events = Queue()
        for e in scripted_events:
            self.events.put(e)
        self.activated = []

    def activate(self, skill):
        self.activated.append(skill)

def test_executive_escalates_after_retries():
    replans = []
    reactive = FakeReactive([("FAILED", None)] * 3)
    skills = {"grasp": "grasp_skill"}
    ex = Executive(reactive, skills, lambda action, reason: replans.append((action, reason)))
    ex.load_plan(["grasp"])
    for _ in range(3):
        ex.tick()
    assert replans == [("grasp", "FAILED")]
    assert reactive.activated.count("grasp_skill") == 3   # initial + 2 retries
```

### Variants and Related Patterns

| Variant | Idea |
| --- | --- |
| **Two-layer (planner plus reactive)** | Omits explicit executive; planner talks directly to skills |
| **Hierarchical (more than three layers)** | Additional abstraction levels, as in NASREM |
| **Behavior-tree-centric hybrid** | A BT acts as executive and sometimes embeds planner calls |
| **Planner-in-the-loop executive** | Executive invokes planner frequently (continuous replanning) |
| **Distributed or multi-robot three-layer** | Fleet-level deliberation with per-robot executives and skills |
| **Learning-enabled layers** | Learned policies as skills or learned components inside the planner, wrapped by safety layers |

### Conclusion

Three-layer architectures organize robot software by time scale into a reactive skill layer, a sequencing executive, and a deliberative planner. The reactive layer provides fast, safe, closed-loop control; the executive translates plans into skill activations and manages recovery; and the deliberator supplies foresight through world-model-based planning. The pattern's strength lies in its clear separation of concerns and its graceful escalation from local recovery to global replanning, while its costs are integration complexity and the difficulty of designing clean interfaces. Success depends on keeping safety in the fastest layer, defining explicit skill contracts, bounding planner latency, and testing the boundaries between layers.

**Related Topics**

- Reactive, Deliberative, and Hybrid Control Architectures
- Subsumption and Behavior Based Architectures
- Behavior Trees and Hierarchical Finite State Machines
- Task and Motion Planning (PDDL, HTN)
- ROS 2 Nav2 Architecture and Behavior Tree Navigator
- Reactive Action Packages (RAPs) and Reactive Plan Languages
- Safety Controllers and Runtime Monitoring Patterns
- Real-Time Scheduling and Executors in ROS 2
- Fault Detection, Recovery, and Graceful Degradation Patterns
- World Model Management and State Estimation