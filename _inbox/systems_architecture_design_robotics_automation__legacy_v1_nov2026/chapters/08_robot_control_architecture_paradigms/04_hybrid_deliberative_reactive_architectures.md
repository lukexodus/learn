## Hybrid Deliberative Reactive Architectures


### Scope and Context

**Hybrid deliberative/reactive architectures** combine a slow, model-based **deliberative** component (planning, goal reasoning, world modeling) with a fast, sensor-driven **reactive** component (feedback control, reflexes, obstacle avoidance) inside one control system. The intent is to obtain the foresight and goal-directedness of Sense-Plan-Act (SPA) systems together with the responsiveness and robustness of behavior-based systems, while avoiding the latency and brittleness of the former and the lack of look-ahead of the latter.

The dominant realization is the **three-layer architecture** (often abbreviated 3T, for three tiers): a **controller** (reactive skill layer), a **sequencer** (executive), and a **deliberator** (planner). Most practical robot software stacks, including navigation and manipulation stacks with global and local planners, behavior trees, and execution monitors, are hybrid systems even when not labeled as such.

**Terminology refresher:**

- **Deliberative layer**: Components that reason over an explicit model to choose goals and plans (task planning, route planning, scheduling). Typically slow and non-real-time.
- **Reactive layer / skill layer**: Fast sensor-to-actuator control loops and behaviors with bounded latency (servo control, obstacle avoidance, reflexes).
- **Sequencer / executive**: Middle layer that selects, parameterizes, activates, and monitors reactive behaviors according to the current plan step and sensed conditions.
- **Skill**: A reusable, parameterized reactive behavior with defined activation, termination, and failure conditions (for example, `follow_wall(distance)`).
- **Plan execution monitoring**: Comparing expected and actual outcomes to detect failure and trigger repair or replanning.

---

### 1. Motivation

| Paradigm | Strength | Weakness addressed by hybrid |
| --- | --- | --- |
| Deliberative (SPA) | Goal-directed, optimal or complete search, explainable | Slow response, brittle to model error, open-loop execution |
| Reactive / behavior-based | Fast, robust, graceful degradation | No look-ahead, local minima, difficulty with multi-step tasks |
| Hybrid | Deliberation sets *what* and *where*; reactivity handles *how* under real-world uncertainty | Interface complexity between layers |

A useful design rule: **deliberate about goals and structure; react to disturbances.** The reaction time of the reflex layer is set by sensing and a short computation, not by planning time:

$$T_{\text{react,reactive}} \approx T_{\text{sense}} + T_{\text{control}} + T_{\text{act}} \ll T_{\text{sense}} + T_{\text{model}} + T_{\text{plan}} + T_{\text{act}}$$

**Example**: For a robot travelling at $v = 1.0\ \text{m/s}$, a reactive layer with a 40 ms response covers $1.0 \times 0.040 = 0.04\ \text{m}$ before reacting. A pure SPA loop with 800 ms latency covers $0.8\ \text{m}$. The hybrid design keeps safety-relevant reactions on the fast path and lets the planner take as long as it needs, provided the robot remains safe while waiting.

---

### 2. Three-Layer Architecture

```mermaid
flowchart TB
    subgraph DELIB[Deliberative Layer - seconds to minutes]
        GOAL[Goal / Mission Management]
        TP[Task and Route Planner]
        WM[(World Model / Maps)]
        GOAL --> TP
        WM --> TP
    end
    subgraph SEQ[Sequencing Layer - 10 ms to seconds]
        EXEC[Executive: task sequencing]
        MON[Execution Monitor]
        EXEC --- MON
    end
    subgraph CTRL[Controller / Skill Layer - 1 ms to 100 ms]
        B1[Skill: Navigate / Track Path]
        B2[Skill: Avoid Obstacle]
        B3[Skill: Grasp / Servo]
        B4[Reflexes: Stop, Limit Enforcement]
    end
    TP -->|plan| EXEC
    MON -->|failure, replan request| TP
    EXEC -->|activate, parameterize| B1
    EXEC -->|activate, parameterize| B2
    EXEC -->|activate, parameterize| B3
    B1 -->|status, events| MON
    B2 -->|status, events| MON
    B3 -->|status, events| MON
    B4 -->|status, events| MON
    SENS[Sensors] --> B1
    SENS --> B2
    SENS --> B3
    SENS --> B4
    SENS --> WM
    B1 --> ACT[Actuators]
    B2 --> ACT
    B3 --> ACT
    B4 --> ACT
```

#### 2.1 Controller (Skill) Layer

- Runs feedback loops and reactive behaviors at high rate, tightly coupled to sensors and actuators.
- Each skill exposes an interface: **enable/disable**, **parameters**, **status** (running, succeeded, failed), and **events** (for example, `goal_reached`, `blocked`).
- Contains safety reflexes that operate regardless of higher-layer state.
- Keeps little or no world model beyond local state.

#### 2.2 Sequencer (Executive) Layer

- Chooses **which skills to activate**, with **which parameters**, in **what order**, based on the current plan step and sensed events.
- Handles conditional branching, retries, timeouts, and fallbacks.
- Implemented as state machines, reactive plan languages, behavior trees, or rule-based systems.
- Detects failures reported by skills and either recovers locally or requests replanning.

Representative sequencing formalisms:

| Formalism | Idea |
| --- | --- |
| Reactive Action Packages (RAPs, Firby) | Library of context-conditioned methods for achieving goals, retried on failure |
| Finite state machines / hierarchical state machines | Explicit states and event-driven transitions |
| Behavior trees | Re-ticked hierarchy of sequences, fallbacks, and conditions |
| Procedural reasoning systems (PRS) | Intentions and procedures selected by context |
| Task description languages (for example, TDL, ESL) | Task trees with synchronization and exception handling constructs |

#### 2.3 Deliberative Layer

- Performs symbolic task planning, route and motion planning, scheduling, and goal management.
- Maintains world models at task time scales (maps, object inventories, resource states).
- Runs at low rate or on demand, and **never sits in the safety-critical control loop**.
- Produces plans expressed at the abstraction level the sequencer can execute (skill invocations with parameters), not raw actuator commands.

**Key Points**

- Information flows **downward as commands** (goals, plans, skill activations) and **upward as status and events**.
- Time scale, abstraction, and reasoning cost increase going up; response speed and grounding in sensing increase going down.
- Each layer can be developed, tested, and replaced independently if interfaces are well defined.

---

### 3. Historical Development and Major Architectures

| Architecture | Key contribution |
| --- | --- |
| Arkin's AuRA (Autonomous Robot Architecture) | Deliberative planner selects and configures motor schema behaviors; reactive execution with vector fusion |
| Firby's RAPs | Reactive plan execution layer between planner and skills |
| Bonasso et al., 3T (three-tier) | Skill manager, RAP-based sequencer, and planner, deployed on many robots |
| Gat's ATLANTIS | Controller, Sequencer, Deliberator; planner advises rather than commands, and the sequencer stays in control |
| Saridis, intelligent machines | Organization, coordination, and execution levels with decreasing intelligence and increasing precision toward the bottom |
| NASREM / 4D/RCS | Hierarchical reference models with matched sensory processing, world modeling, and task decomposition at each level |
| Saphira (SRI) | Local perceptual space with reactive behaviors and planning layers |
| CLARAty (NASA JPL) | Two-layer functional and decision layers for planetary rovers, with tight coupling of planning and execution |
| Modern stacks (for example, ROS 2 navigation, MoveIt-based manipulation, behavior-tree executives) | Deliberative planners under executive behavior trees over feedback controllers |

Gat's design principle is notable: the deliberator runs **asynchronously and advisory**, so the robot never waits on the planner. If the deliberator is slow or crashes, the sequencer continues with current behaviors.

---

### 4. Styles of Hybrid Integration

Hybrid architectures differ in how deliberation and reaction relate.

#### 4.1 Hierarchical (Planner Directs Reactor)

The planner produces a plan, and the reactive layer executes it, with the planner invoked when execution fails. This is the classical top-down form.

#### 4.2 Planning-to-Guide (Planner Configures Reactor)

The planner sets parameters, weights, and active behavior sets, and the reactive layer operates autonomously within that configuration. Example: a planner chooses a route and sets behavior gains (such as increasing obstacle-avoidance weight in a crowded area). AuRA follows this style.

#### 4.3 Coupled Planning and Reaction (Reactive Layer Informs Planner)

Reactive-layer feedback modifies the planner's model directly (for example, newly detected obstacles updating a costmap that triggers replanning). Most modern navigation stacks follow this style.

#### 4.4 Selection

Behavior-based selection, where the deliberative layer picks among predefined behaviors (Selection style), is common in commercial robots with limited planning.

| Style | Planner's role | Reactive layer's role | Typical example |
| --- | --- | --- | --- |
| Hierarchical | Produces full plans | Executes steps | Classical three-layer |
| Planning-to-guide | Configures behaviors | Autonomous within configuration | AuRA |
| Coupled | Continuously updated by sensing | Feeds planner, follows its output | Global/local planner navigation |
| Advisory | Suggests, sequencer decides | Retains authority | ATLANTIS |

---

### 5. Interfaces Between Layers

Well-designed interfaces determine whether a hybrid architecture works in practice.

#### 5.1 Skill Interface Contract

Each skill should define:

- **Preconditions**: What must hold for activation (sensor availability, required frames).
- **Parameters**: Typed inputs (target pose, speed limit).
- **Progress and status**: Feedback such as distance remaining.
- **Termination conditions**: Success, failure, timeout, preemption.
- **Postconditions**: Effects the planner can rely upon.
- **Resource claims**: Actuators or sensors used, so the sequencer can avoid conflicts.

```python
from dataclasses import dataclass
from enum import Enum

class Status(Enum):
    IDLE = 0
    RUNNING = 1
    SUCCEEDED = 2
    FAILED = 3
    PREEMPTED = 4

@dataclass
class SkillResult:
    status: Status
    reason: str = ""

class Skill:
    resources: frozenset = frozenset()     # e.g. {"base"} or {"arm", "gripper"}

    def start(self, params, now): ...
    def tick(self, sensors, now) -> SkillResult: ...   # called at skill's own rate
    def preempt(self): ...                              # must stop safely, bounded time
```

#### 5.2 Plan Representation

Plans handed to the sequencer are commonly partially ordered or hierarchical structures of skill invocations with conditions, not raw geometric trajectories, so the sequencer can retry and adapt.

#### 5.3 Abstraction and Symbol Grounding

The deliberator reasons over symbols (`at(box, shelf)`) while the reactive layer works in continuous signals. A **grounding** mechanism must map sensed data to predicates (for example, "the gripper holds an object" from force and vision) and map symbolic actions to parameterized skills. Grounding errors are a leading source of hybrid-architecture failures.

#### 5.4 Timing and Data Freshness

Model snapshots supplied to the planner carry timestamps, and plans record the model version they were based on. The sequencer rejects or revalidates plans computed on stale models.

---

### 6. Plan Execution and Monitoring

An execution monitor compares **expected** and **observed** outcomes for each step. Deviation classes and typical responses:

| Deviation | Example | Response |
| --- | --- | --- |
| Transient disturbance | Person crosses path briefly | Reactive layer handles; no replan |
| Recoverable step failure | Grasp slipped | Sequencer retries with different parameters |
| Plan invalidation | Aisle permanently blocked | Replan route |
| Model contradiction | Object not where the model states | Update model, re-perceive, replan |
| Unrecoverable failure | Sensor or actuator fault | Safe state, request assistance |

```mermaid
flowchart TD
    START[Receive plan step] --> ACT[Activate skill with parameters]
    ACT --> RUN{Skill status}
    RUN -->|RUNNING| CHK{Progress on schedule?}
    CHK -->|yes| RUN
    CHK -->|no, stalled| RETRY{Retries left?}
    RUN -->|SUCCEEDED| NEXT[Next plan step]
    RUN -->|FAILED| RETRY
    RETRY -->|yes| ADJ[Adjust parameters, restart skill]
    ADJ --> ACT
    RETRY -->|no| REPLAN[Request replan from deliberator]
    REPLAN -->|new plan| START
    REPLAN -->|no plan found| SAFE[Safe state, report failure]
```

**Key Points**

- Handle failures at the **lowest layer that can resolve them**, escalating only when necessary; this preserves responsiveness and reduces planner load.
- Every skill and plan step needs a **timeout**, since lack of progress is itself a failure signal (this addresses local minima and livelock inherited from reactive layers).
- Recovery behaviors themselves must be bounded and safe.

---

### 7. Worked Example: Autonomous Delivery Robot

**Task**: Deliver a package from room A to room B in a building, with people and doors along the route.

**Layer allocation**

| Layer | Component | Rate | Function |
| --- | --- | --- | --- |
| Deliberative | Mission manager | On demand | Accepts delivery goal, schedules |
| Deliberative | Route planner (A* on topological or grid map) | On demand, up to a few Hz | Computes route through building graph |
| Sequencer | Behavior-tree executive | 10 to 20 Hz | Steps through waypoints, handles door and recovery logic |
| Controller | Local planner / path tracker | 20 to 50 Hz | Follows path, avoids dynamic obstacles |
| Controller | Velocity controller | 100 Hz to 1 kHz | Tracks wheel velocities |
| Controller | Safety reflex | Sensor rate | Stops on close obstacle or bumper contact |

**Sequencer behavior tree (structure)**

```mermaid
flowchart TD
    ROOT[Fallback: Mission] --> SAFEB[Sequence: Safety Override]
    ROOT --> DELIV[Sequence: Deliver]
    ROOT --> HOLD[Action: Hold and Report]
    SAFEB --> C1{Condition: Emergency Condition?}
    SAFEB --> A1[Action: Controlled Stop]
    DELIV --> RP[Action: Request Route]
    DELIV --> FOLLOW[Fallback: Follow Route]
    FOLLOW --> NAV[Action: Navigate Segment]
    FOLLOW --> REC[Sequence: Recovery]
    REC --> BK[Action: Back Off]
    REC --> RR[Action: Request Replan]
    DELIV --> HAND[Action: Handover]
```

**Sequencer pseudocode**

```python
def deliver(exec, planner, skills, goal):
    route = planner.plan_route(exec.world.snapshot(), goal)
    if route is None:
        return exec.report("no route")
    for seg in route.segments:
        for attempt in range(MAX_RETRIES):
            res = skills["navigate"].run(target=seg.end, speed_limit=seg.speed, timeout=seg.timeout)
            if res.status == Status.SUCCEEDED:
                break
            if res.reason == "blocked":
                skills["backoff"].run(distance=0.5)
                route = planner.replan(exec.world.snapshot(), goal)   # world model now has obstacle
                if route is None:
                    return exec.safe_stop("replan failed")
                break                                                   # continue with new route
        else:
            return exec.safe_stop("segment retries exhausted")
    return skills["handover"].run(timeout=30)
```

**Output** (behavior): The robot follows a planned route, autonomously avoids people locally without consulting the planner, backs off and replans when a corridor is blocked, and stops safely if retries are exhausted. Exact timings depend on environment and tuning.

---

### 8. Timing and Scheduling Considerations

#### 8.1 Rate Separation

Layers should operate at distinct rates with a sufficient separation. A common guideline is that inner loops run several times faster than outer loops so that the outer layer sees an approximately settled inner response. For a cascade of a fast loop with bandwidth $\omega_i$ and an outer loop with bandwidth $\omega_o$, a practical rule is

$$\omega_i \gtrsim (3 \text{ to } 10)\,\omega_o$$

[rule of thumb; exact separation depends on plant and stability margins].

#### 8.2 Non-Blocking Deliberation

Planning must never block the reactive or sequencing layers. Use asynchronous planner invocation with **anytime** algorithms (return the best plan found within a deadline) and cancelable requests.

While the planner runs, the executive continues the current plan or holds a safe state. The plan latency budget is

$$T_{\text{plan}} + T_{\text{transfer}} \le T_{\text{validity}}$$

where $T_{\text{validity}}$ is how long the environment model remains valid for the planned segment. If not satisfied, plan only over a shorter horizon or use receding-horizon replanning.

#### 8.3 Real-Time Partitioning

Assign the controller layer to a real-time context (real-time OS or real-time thread group with priority scheduling, memory locking, and isolation), the sequencer to a medium-priority soft real-time context, and deliberative computation to best-effort processes, potentially on separate hardware. In middleware-based systems (for example ROS 2), separate executors, callback groups, or processes prevent planning from starving control callbacks. Achievable timing depends on hardware, kernel, and middleware configuration and must be measured.

**Example utilization sketch** (illustrative, requires measurement on the target [Unverified]):

| Task | Period | WCET | Utilization |
| --- | --- | --- | --- |
| Velocity controller | 1 ms | 0.15 ms | 0.15 |
| Local planner | 50 ms | 8 ms | 0.16 |
| Executive tick | 100 ms | 3 ms | 0.03 |
| Safety monitor | 10 ms | 0.3 ms | 0.03 |

Total is about 0.37 on the real-time cores, leaving margin. The route planner runs outside this budget.

---

### 9. Arbitration Between Layers

Conflicting commands can arrive from the sequencer's chosen skill, safety reflexes, and manual overrides. A **command arbiter** resolves them.

```mermaid
flowchart LR
    NAV[Navigation Skill] -->|priority 3| ARB[Command Arbiter<br/>priority and timeout]
    TELE[Teleoperation] -->|priority 2| ARB
    AVOID[Reactive Avoidance] -->|priority 1| ARB
    SAFE[Safety Reflex] -->|priority 0| ARB
    ARB --> LIM[Limiter: velocity, accel, workspace]
    LIM --> ACT[Actuators]
```

Design rules:

- Highest priority for safety reflexes, then operator overrides, then autonomous skills.
- Each input has a **timeout**, so silent sources relinquish control.
- A final **limiter** enforces kinematic and safety bounds independent of the sources.
- Exactly one authoritative writer per actuator interface after arbitration.

---

### 10. Strengths

- **Balanced capability**: Long-horizon reasoning combined with fast, robust reactions.
- **Graceful degradation**: If deliberation fails, reactive skills continue safely; the robot can hold or continue the current plan segment.
- **Modularity**: Independent development and testing per layer and per skill.
- **Reuse**: Skill libraries reused across tasks; planners reused across robots.
- **Explainability at task level**: Plans and executive traces are inspectable.
- **Fit to real-time partitioning**: Layers map naturally to hard, firm, and soft real-time contexts.

---

### 11. Limitations and Pitfalls

#### 11.1 Interface Complexity and Grounding Gaps

Mismatches between symbolic plan assumptions and continuous skill behavior cause failures: preconditions that the skill does not truly guarantee, effects that are only probabilistic, or predicates that are ambiguous when grounded from noisy sensing.

#### 11.2 Inconsistent Models Across Layers

Each layer may hold its own model (planner map, local costmap, skill state), and they can disagree. Define a single source of truth for shared state or explicit synchronization with timestamps.

#### 11.3 Planner-Executor Oscillation

Frequent replanning triggered by noisy observations causes dithering between routes. Use hysteresis (require a significant cost improvement before switching), minimum commitment times, and filtered triggers.

#### 11.4 Livelock and Missing Progress Detection

Reactive layers can trap the robot (avoid versus goal attraction); the sequencer must detect stalled progress by timeouts and displacement or progress metrics, and trigger recovery.

#### 11.5 Layer Bypass and Safety Erosion

Higher layers that command actuators directly, or reflexes that can be disabled by the executive, erode safety guarantees. Keep safety reflexes and limiters outside the authority of the deliberative and sequencing layers, and pair them with independent hardware safety functions for hazardous systems.

#### 11.6 Design and Tuning Burden

Coordination among layers involves many parameters (timeouts, retries, thresholds, hysteresis). Systematic scenario testing, logging, and simulation are needed to avoid brittle configurations.

#### 11.7 Verification Difficulty

Combining symbolic planners, executives, and learned or emergent reactive behaviors complicates formal verification. Approaches include formal specification of executive logic (for example, model checking of state machines and behavior trees), runtime monitors, and safety shields over the reactive layer.

---

### 12. Design Methodology

1. **Define hazards and the safe state first**, and allocate protective functions to the lowest, highest-priority layer and to independent hardware.
2. **Identify time scales** of the task: what must react within milliseconds, what within seconds, and what can take minutes.
3. **Partition into layers** by time scale and abstraction; avoid placing planning in loops that need bounded latency.
4. **Define skills** with explicit contracts (preconditions, parameters, status, timeouts, resources, postconditions).
5. **Design the executive** with explicit failure handling, retries, hysteresis, and escalation policy.
6. **Define plan representation** and grounding rules between symbols and sensed data.
7. **Set up arbitration** with priorities, timeouts, and a final limiter.
8. **Assign real-time partitioning** and measure worst-case timing and jitter on target hardware.
9. **Instrument**: log plans, skill activations, status transitions, arbitration decisions, and model snapshots with timestamps for replay.
10. **Test** each skill alone, the executive with simulated skills, the full stack in simulation, then on hardware with fault injection (blocked routes, sensor dropouts, delayed planner, contradictory model).

**Testing checklist**: planner timeout and crash while robot is moving; stale-plan rejection; repeated blocked-path replans (oscillation); skill preemption time; arbiter timeout behavior; grounding errors (false predicates); loss of higher-layer commands; combined faults.

---

### 13. Modern Practice and Extensions

- **Behavior-tree executives** over navigation and manipulation skills, with action-server style interfaces (goal, feedback, result, cancel) for skills.
- **Global/local planner pairs** with costmaps updated by sensing, a coupled deliberative-reactive design.
- **Task and motion planning (TAMP)** integrating symbolic task planners with geometric feasibility checks, fed into skill execution.
- **Model predictive control** as a reactive-but-anticipatory layer: receding-horizon optimization bridges planning and control, re-solved at each control step over a short horizon.
- **Learning-based skills**: Learned policies as skills within a symbolic or behavior-tree executive, wrapped with safety filters (control barrier functions, shielding) and timeouts because learned reactive policies lack inherent guarantees.
- **Large-model-assisted planning**: Language-model or learned planners proposing task plans that a verified executive grounds and constrains; plans should be validated against skill preconditions and safety constraints before execution [an active research area; reliability varies].
- **Multi-robot and fleet architectures**: A fleet-level deliberator allocating tasks, with each robot running a local three-layer stack.
- **Formal runtime assurance**: A simple verified monitor (safety bag) between the complex layers and the actuators.

---

### 14. Comparison of Paradigms

| Aspect | Deliberative | Reactive / Subsumption | Hybrid (Three-Layer) |
| --- | --- | --- | --- |
| World model | Central | None or minimal | Held by deliberative layer; local state in skills |
| Planning | Core | Absent | Upper layer, asynchronous |
| Reaction time | Slow | Very fast | Fast in controller layer |
| Long-horizon tasks | Strong | Weak | Strong |
| Robustness to model error | Low | High | High (reactive layer corrects) |
| Verifiability | Higher (model-based) | Lower (emergent) | Mixed; modular verification possible |
| Main difficulty | Latency, brittleness | Coordination, no foresight | Layer interfaces, grounding, integration |

---

**Key Points**

- Hybrid architectures combine deliberative planning with reactive control, most commonly as a **controller, sequencer, deliberator** three-layer structure.
- The **sequencer** is the critical integrating layer: it maps plan steps to parameterized skills, monitors execution, retries, and escalates failures.
- Safety and fast disturbance rejection belong in the **reactive layer**, independent of deliberation, and planning must never block the control path.
- Interfaces need explicit **skill contracts, timeouts, status reporting, and grounding rules**; most hybrid failures occur at layer boundaries.
- Handle failures at the lowest capable layer, use **hysteresis** to prevent replanning oscillation, and monitor progress to detect livelock.
- Arbitration with priorities, timeouts, and a final limiter provides single-writer command paths.
- Modern stacks (global/local planners, behavior-tree executives, MPC, TAMP, learned skills with safety filters) are instances of the hybrid pattern.

**Conclusion**

Hybrid deliberative/reactive architectures resolve the central tension of robot control by assigning each kind of reasoning to the time scale where it belongs: planning for goals and structure, sequencing for coordination and recovery, and reactive control for real-time interaction with the physical world. Their success depends less on the layering itself than on disciplined interfaces, bounded timing, explicit failure handling, and safety mechanisms that remain independent of the deliberative layers. Timing, grounding, and recovery behavior vary with platform, middleware, and configuration, so they must be validated by measurement and fault-injection testing on the target system.

**Related Topics**

- Reactive and Behavior-Based Architectures
- Subsumption Architecture
- Sense-Plan-Act and Deliberative Architectures
- Behavior Trees and Hierarchical State Machines
- Task and Motion Planning (TAMP)
- Reactive Action Packages and Plan Execution Languages
- Model Predictive Control and Receding-Horizon Planning
- Symbol Grounding and World-Model Consistency
- Runtime Assurance, Safety Shields, and Control Barrier Functions
- ROS 2 Action Servers, Executors, and Real-Time Partitioning