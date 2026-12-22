## Three Layer Architectures


### Scope and Context

A **three-layer architecture** (commonly abbreviated **3T**, for three tiers) organizes robot control into three concurrently operating layers with distinct time scales, abstraction levels, and computational styles:

1. **Controller (skill / reactive layer)**: Fast, sensor-coupled feedback loops and behaviors.
2. **Sequencer (executive layer)**: Selects, parameterizes, activates, and monitors skills according to the current task and sensed events.
3. **Deliberator (planning layer)**: Slow, model-based reasoning about goals, tasks, routes, and schedules.

It is the standard resolution of the tension between Sense-Plan-Act (SPA) systems (foresight but latency and brittleness) and reactive systems (speed and robustness but no look-ahead). Its central design rule is: **deliberate about goals and structure; react to disturbances; and let a middle layer translate between the two.**

**Terminology refresher:**

- **Skill**: A reusable, parameterized reactive behavior with defined activation, termination, and failure conditions (for example, `follow_path(path, speed_limit)`).
- **Executive / sequencer**: The component that turns plan steps into skill activations and handles branching, retries, timeouts, and recovery.
- **Deliberator**: A planner or reasoner (task planner, route planner, scheduler) that runs asynchronously to execution.
- **Plan execution monitoring**: Comparing expected and observed outcomes to detect failure and trigger repair or replanning.
- **Symbol grounding**: Mapping continuous sensor data to discrete predicates used by planners and executives, and mapping symbolic actions to parameterized skills.
- **Anytime algorithm**: An algorithm that can be interrupted and returns the best solution found so far.

---

### 1. Architecture Overview

```mermaid
flowchart TB
    subgraph DELIB[Deliberator - seconds to minutes, best-effort]
        GM[Goal / Mission Manager]
        TP[Task Planner]
        RP[Route / Motion Planner]
        WM[(World Model)]
        GM --> TP --> RP
        WM --> TP
        WM --> RP
    end
    subgraph SEQ[Sequencer - 10 ms to seconds, soft real-time]
        EX[Task Executive]
        MN[Execution Monitor]
        EX --- MN
    end
    subgraph CTL[Controller - 0.1 ms to 100 ms, hard or firm real-time]
        S1[Skill: Path Tracking]
        S2[Skill: Obstacle Avoidance]
        S3[Skill: Grasp / Servo]
        S4[Reflexes: Stop and Limits]
    end
    DELIB -->|plan / goals| SEQ
    SEQ -->|replan request, failure report| DELIB
    SEQ -->|enable, disable, parameters| CTL
    CTL -->|status, events| SEQ
    SENS[Sensors] --> CTL
    SENS --> WM
    CTL --> ACT[Actuators]
```

Information flows **downward as commands** (goals, plans, skill activations) and **upward as status and events** (progress, success, failure, exceptions). Each layer only depends on the interface of the layer beneath it.

| Layer | Typical rate | Reasoning style | Model held | Failure consequence |
| --- | --- | --- | --- | --- |
| Controller | 100 Hz to 10 kHz | Feedback control, reactive rules | Local state only | Immediate physical effect |
| Sequencer | 1 to 100 Hz | State machines, behavior trees, reactive plans | Task and skill state | Stalled or wrongly ordered tasks |
| Deliberator | On demand to a few Hz | Search, optimization, symbolic planning | Global world model | Poor or late plans |

---

### 2. The Controller Layer

The controller layer contains **skills**: closed-loop behaviors tightly coupled to sensors and actuators.

**Characteristics**

- Runs at high rate with bounded, analyzable latency.
- Holds little or no world model beyond local state (filters, integrators).
- Exposes a uniform skill interface: enable/disable, parameters, status, and events.
- Contains **reflexes** (emergency stop, joint and velocity limits, collision reaction) that operate regardless of higher-layer state.

**Typical skills**: velocity and position control, path tracking, obstacle avoidance, wall following, visual servoing, force-controlled insertion, grasp closure, docking.

**Skill interface contract**

| Element | Purpose |
| --- | --- |
| Preconditions | Conditions required for activation (sensor availability, valid frames) |
| Parameters | Typed inputs (target pose, speed limit, force threshold) |
| Status | `IDLE`, `RUNNING`, `SUCCEEDED`, `FAILED`, `PREEMPTED` |
| Events | Named signals such as `goal_reached`, `blocked`, `slip_detected` |
| Termination | Success, failure, timeout, and preemption conditions |
| Postconditions | Effects the planner and executive may rely on |
| Resource claims | Actuators and sensors used, to detect conflicts |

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
    resources: frozenset = frozenset()      # e.g. {"base"} or {"arm", "gripper"}

    def start(self, params, now):
        """Validate preconditions, latch parameters, set timeout."""
        raise NotImplementedError

    def tick(self, sensors, now) -> SkillResult:
        """Called at the skill's own rate; must be bounded-time and non-blocking."""
        raise NotImplementedError

    def preempt(self):
        """Bring the actuators to a safe state within a bounded time."""
        raise NotImplementedError
```

**Example: proportional path-tracking skill with timeout and progress check**

```python
import math

class PathTrack(Skill):
    resources = frozenset({"base"})

    def start(self, params, now):
        self.target = params["target"]
        self.v_max = params.get("speed_limit", 0.5)
        self.deadline = now + params.get("timeout", 30.0)
        self.best_dist = float("inf")
        self.last_progress = now

    def tick(self, sensors, now):
        x, y, yaw = sensors["pose"]
        dx, dy = self.target[0] - x, self.target[1] - y
        dist = math.hypot(dx, dy)
        if dist < 0.1:
            return SkillResult(Status.SUCCEEDED)
        if dist < self.best_dist - 0.05:              # measurable progress
            self.best_dist, self.last_progress = dist, now
        if now - self.last_progress > 5.0:            # stalled: livelock detection
            return SkillResult(Status.FAILED, "no_progress")
        if now > self.deadline:
            return SkillResult(Status.FAILED, "timeout")
        err = math.atan2(math.sin(math.atan2(dy, dx) - yaw),
                         math.cos(math.atan2(dy, dx) - yaw))   # wrapped heading error
        self.cmd = (min(self.v_max, 0.8 * dist), 1.5 * err)
        return SkillResult(Status.RUNNING)
```

The wrapped angular error uses

$$e_\theta = \operatorname{atan2}\big(\sin(\theta_d-\theta),\ \cos(\theta_d-\theta)\big)$$

to avoid discontinuities near $\pm\pi$.

**Key Points**

- Every skill needs a **timeout and a progress criterion**; lack of progress is a failure signal that compensates for reactive local minima.
- `preempt()` must be bounded-time and leave actuators in a safe condition.
- Skills report **status and events upward**; they do not call the planner.

---

### 3. The Sequencer Layer

The sequencer is the **integrating layer**. It decides which skills run, with which parameters, in which order, and what to do when things go wrong.

#### 3.1 Responsibilities

- Translate plan steps into skill activations with parameters.
- Activate and deactivate skills, including **sets of concurrent skills** (for example, path tracking plus obstacle avoidance plus a speed limiter).
- Monitor skill status and events, and react to them.
- Handle conditional branching, retries, timeouts, fallbacks, and preemption.
- Escalate failures to the deliberator only when local recovery is exhausted.
- Manage **resource conflicts** between skills that claim the same actuators.

#### 3.2 Sequencing Formalisms

| Formalism | Idea | Notes |
| --- | --- | --- |
| Finite / hierarchical state machines | Explicit states and event-driven transitions | Simple, verifiable; can become unwieldy with many states |
| Behavior trees | Re-ticked tree of sequences, fallbacks, conditions, actions | Reactive preemption, modular, widely used in current stacks |
| Reactive Action Packages (RAPs, Firby) | Library of context-conditioned methods for each goal, retried on failure | Historic core of the 3T system |
| Procedural Reasoning Systems | Procedures selected by context and intentions | Rich but heavier |
| Task description languages (for example, TDL, ESL) | Task trees with synchronization and exception handling | Used in research and space robotics |

#### 3.3 Skill Sets (Behavior Configurations)

The sequencer typically activates a **configuration** of skills for each plan step rather than one skill:

| Plan step | Active skills | Parameters |
| --- | --- | --- |
| `navigate(corridor)` | Path tracking, obstacle avoidance, speed limiter | Speed limit 0.8 m/s, clearance 0.5 m |
| `navigate(crowd)` | Path tracking, obstacle avoidance (high weight), speed limiter | Speed limit 0.4 m/s, clearance 0.8 m |
| `dock(charger)` | Visual servoing, bumper reflex | Approach speed 0.1 m/s |
| `pick(object)` | Arm motion, force guard, gripper closure | Force limit 20 N |

Configuration selection by the sequencer, rather than by the planner, is what keeps the deliberator out of the timing-critical path.

#### 3.4 Example: Sequencer for a Pick-and-Deliver Task

```python
MAX_RETRIES = 3

def run_step(step, skills, now_fn):
    skill = skills[step.skill]
    for attempt in range(MAX_RETRIES):
        skill.start(step.params, now_fn())
        while True:
            res = skill.tick(read_sensors(), now_fn())
            if res.status == Status.RUNNING:
                yield_to_scheduler()
                continue
            break
        if res.status == Status.SUCCEEDED:
            return res
        # local recovery, escalating parameter changes
        if res.reason == "no_progress":
            skills["backoff"].run(distance=0.5)
        elif res.reason == "grasp_slip":
            step.params["force"] *= 1.2                 # bounded parameter adjustment
        step.params = adjust(step.params, attempt)
    return SkillResult(Status.FAILED, "retries_exhausted")

def execute_plan(plan, skills, deliberator, world):
    i = 0
    while i < len(plan.steps):
        res = run_step(plan.steps[i], skills, monotonic)
        if res.status == Status.SUCCEEDED:
            i += 1
        else:
            new_plan = deliberator.replan(world.snapshot(), plan.goal, timeout=2.0)
            if new_plan is None:
                return safe_stop("replan_failed")
            plan, i = new_plan, 0
    return SkillResult(Status.SUCCEEDED)
```

#### 3.5 Behavior Tree Executive Structure

```mermaid
flowchart TD
    ROOT[Fallback: Mission] --> SAFEB[Sequence: Safety Override]
    ROOT --> TASK[Sequence: Task]
    ROOT --> HOLD[Action: Hold and Report]
    SAFEB --> C1{Condition: Emergency?}
    SAFEB --> A1[Action: Controlled Stop]
    TASK --> RQ[Action: Request Plan]
    TASK --> FOL[Fallback: Execute Step]
    FOL --> RUN[Action: Run Skill Set]
    FOL --> REC[Sequence: Recovery]
    REC --> BK[Action: Back Off]
    REC --> RT[Action: Retry or Replan]
    TASK --> FIN[Action: Complete and Report]
```

Because the tree is re-ticked from the root, the safety branch is re-evaluated every cycle and preempts lower-priority actions.

---

### 4. The Deliberator Layer

The deliberator handles reasoning that is too slow or too global for the lower layers.

**Typical functions**

| Function | Methods |
| --- | --- |
| Mission and goal management | Goal queues, priorities, scheduling |
| Task planning | STRIPS or PDDL planners, hierarchical task network (HTN) planning, temporal planning |
| Route planning | A*, Dijkstra, D* Lite on topological or grid maps |
| Motion planning | Sampling-based planners (RRT, PRM), trajectory optimization |
| Resource and time reasoning | Scheduling, constraint satisfaction |
| World model maintenance | Mapping, object inventory, long-term state |

**A* evaluation function** used in route planning:

$$f(n) = g(n) + h(n)$$

where $g(n)$ is the cost so far and $h(n)$ an admissible heuristic estimate to the goal; with admissible $h$, A* returns an optimal path.

**Key design properties**

- **Asynchronous and advisory**: In Gat's ATLANTIS design, the deliberator advises and the sequencer retains control, so the robot never waits for the planner.
- **Anytime and cancelable**: Planners return the best plan found within a deadline and accept cancellation.
- **Output at the executive's abstraction level**: Plans are sequences or hierarchies of skill invocations with parameters and conditions, not raw actuator trajectories.
- **Model snapshots with timestamps**: Plans record the model version on which they were computed, so stale plans can be rejected.
- **Never in the safety-critical loop**.

**Plan validity budget**: A plan is useful only if it arrives before the environment changes enough to invalidate it:

$$T_{\text{plan}} + T_{\text{transfer}} \le T_{\text{validity}}$$

When this fails, plan over a shorter horizon or use receding-horizon replanning.

---

### 5. Historical and Reference Architectures

| Architecture | Contribution |
| --- | --- |
| Firby's RAPs | Reactive plan execution layer between planner and skills |
| Bonasso et al., 3T | Skill manager, RAP sequencer, planner; deployed on multiple robots and space-related systems |
| Gat's ATLANTIS | Controller, sequencer, deliberator, with the deliberator advisory and asynchronous |
| Arkin's AuRA | Deliberative planner configures motor schema behaviors; vector-summation reactive execution |
| Saridis' intelligent machines | Organization, coordination, execution levels with increasing precision and decreasing intelligence downward |
| NASREM / 4D/RCS | Multi-level hierarchy with matched sensory processing, world modeling, and task decomposition at each level |
| CLARAty (NASA JPL) | Functional and decision layers for planetary rovers |
| Modern stacks | Global planner, local planner, behavior-tree executive, feedback controllers |

Level counts and naming vary across published descriptions; the shared principle is separation by time scale and abstraction with well-defined interfaces.

---

### 6. Variants of Layer Interaction

| Style | Planner role | Reactive layer role | Example |
| --- | --- | --- | --- |
| Hierarchical | Produces full plans | Executes steps | Classical 3T |
| Planning-to-guide | Configures behaviors, weights, and active sets | Operates autonomously within configuration | AuRA |
| Coupled | Continuously updated by sensing | Feeds planner, follows its output | Global and local planner navigation with costmaps |
| Advisory | Suggests, sequencer decides | Retains authority | ATLANTIS |

---

### 7. Layer Interfaces in Detail

#### 7.1 Downward Interfaces

- **Deliberator to sequencer**: Plan (ordered or partially ordered steps, conditions, deadlines), goal, constraints, and the model version used.
- **Sequencer to controller**: Skill enable/disable, parameters, mode, and priorities.

#### 7.2 Upward Interfaces

- **Controller to sequencer**: Skill status, events, progress metrics, fault codes.
- **Sequencer to deliberator**: Replan requests with failure reasons, model updates (newly discovered obstacles), and progress reports.

#### 7.3 Symbol Grounding

The deliberator reasons over predicates such as `holding(gripper, box)` while skills produce signals (force, position, camera detections). A **grounding module** must:

- Map sensed data to predicates with uncertainty and hysteresis (for example, declare `holding` only after stable force and vision agreement).
- Map symbolic actions to parameterized skill sets.
- Convert skill outcomes into effects on the symbolic state.

Grounding errors are among the most common sources of failure in three-layer systems, since a wrong predicate leads a correct planner to a wrong plan.

#### 7.4 Data Freshness and Single Source of Truth

Each layer may hold its own view of the world (planner map, local costmap, skill state). Define authoritative sources, timestamp all shared data, and reject stale inputs.

---

### 8. Plan Execution Monitoring and Recovery

| Deviation | Example | Response layer | Action |
| --- | --- | --- | --- |
| Transient disturbance | Person crosses path briefly | Controller | Avoidance skill handles; no escalation |
| Recoverable step failure | Grasp slipped | Sequencer | Retry with adjusted parameters |
| Repeated step failure | Three grasp attempts failed | Sequencer to deliberator | Request replan (alternate grasp or object) |
| Plan invalidation | Aisle permanently blocked | Deliberator | Replan route |
| Model contradiction | Object not where model says | Sequencer and deliberator | Update model, re-perceive, replan |
| Unrecoverable failure | Actuator or sensor fault | Sequencer | Safe state, request assistance |

```mermaid
flowchart TD
    A[Plan step received] --> B[Activate skill set]
    B --> C{Skill status}
    C -->|RUNNING, progressing| C
    C -->|SUCCEEDED| N[Next plan step]
    C -->|FAILED or stalled| R{Retries left?}
    R -->|yes| J[Adjust parameters, recover locally]
    J --> B
    R -->|no| RP[Request replan from deliberator]
    RP -->|new plan| A
    RP -->|no plan or timeout| S[Safe state and report]
```

**Key Points**

- **Handle failures at the lowest layer that can resolve them**, to keep response fast and planner load low.
- Every plan step and recovery behavior needs a **timeout and bounded resource use**.
- Use **hysteresis** for replanning triggers so noise does not cause route dithering.

**Hysteresis rule example**: switch from the current route with cost $C_{\text{cur}}$ to a candidate with cost $C_{\text{new}}$ only if

$$C_{\text{new}} < (1 - \epsilon)\,C_{\text{cur}}$$

with $\epsilon$ (for example 0.1) chosen to suppress oscillation, together with a minimum commitment time [tuning values depend on the environment].

---

### 9. Timing, Scheduling, and Real-Time Partitioning

#### 9.1 Rate Separation

Inner loops should run faster than outer loops so that outer layers see an approximately settled inner response. A practical rule of thumb is

$$\omega_{\text{inner}} \gtrsim (3 \text{ to } 10)\ \omega_{\text{outer}}$$

[rule of thumb; exact separation depends on plant and stability margins].

#### 9.2 Reaction Time by Layer

$$T_{\text{react,controller}} \approx T_{\text{sense}} + T_{\text{control}} + T_{\text{act}}$$



$$T_{\text{react,deliberative}} \approx T_{\text{sense}} + T_{\text{model}} + T_{\text{plan}} + T_{\text{act}}$$

**Example**: A robot at $v = 1.0\ \text{m/s}$ with a 40 ms controller reflex travels $0.04\ \text{m}$ before reacting, whereas an 800 ms deliberative response travels $0.8\ \text{m}$. With braking deceleration $a = 1.0\ \text{m/s}^2$ the braking distance is $v^2/(2a) = 0.5\ \text{m}$, so the reflex layer yields a total stop distance of about $0.54\ \text{m}$ versus $1.3\ \text{m}$ for the deliberative path.

#### 9.3 Real-Time Partitioning

| Layer | Execution context | Notes |
| --- | --- | --- |
| Controller | Real-time OS or real-time thread group, fixed priorities, memory locked, isolated cores | Bounded latency; no dynamic allocation or blocking calls in loops |
| Sequencer | Medium-priority, soft real-time | Deadline monitoring; non-blocking calls to skills |
| Deliberator | Best-effort processes, possibly separate hardware | Anytime algorithms, cancelable |

In middleware-based systems (for example, ROS 2), use separate processes or executors and callback groups so planning callbacks cannot starve control callbacks. Achievable timing depends on hardware, kernel, and middleware configuration and must be measured.

**Illustrative utilization sketch** [Unverified; measure on target]:

| Task | Period | WCET | Utilization |
| --- | --- | --- | --- |
| Velocity controller | 1 ms | 0.15 ms | 0.150 |
| Safety reflex | 10 ms | 0.30 ms | 0.030 |
| Local planner / avoidance | 50 ms | 8 ms | 0.160 |
| Executive tick | 100 ms | 3 ms | 0.030 |

The sum is about 0.37 on the real-time cores. Under rate-monotonic scheduling with $n = 4$ tasks the sufficient bound is $n(2^{1/n}-1) \approx 0.757$, so the set passes the sufficient test with margin, before accounting for interrupt overhead and blocking.

---

### 10. Command Arbitration and Safety Structure

Multiple sources may command the same actuators: navigation skills, avoidance, teleoperation, and safety reflexes. A **command arbiter** enforces single-writer semantics.

```mermaid
flowchart LR
    SAFE[Safety Reflex] -->|priority 0| ARB[Command Arbiter<br/>priority and timeouts]
    AVOID[Reactive Avoidance] -->|priority 1| ARB
    TELE[Teleoperation] -->|priority 2| ARB
    NAV[Navigation Skill] -->|priority 3| ARB
    ARB --> LIM[Limiter: velocity, acceleration, workspace, force]
    LIM --> ACT[Actuators]
    HW[Independent Hardware E-Stop Chain] -.-> ACT
```

**Design rules**

- Safety reflexes have the highest priority and cannot be disabled by the sequencer or deliberator.
- Every input has a **timeout** so silent sources relinquish control.
- A final **limiter** enforces kinematic and safety bounds regardless of source.
- For hazardous systems, an **independent hardware safety function** (for example, an emergency-stop chain designed to applicable functional-safety standards such as ISO 13850, ISO 13849-1, and IEC 61508) does not depend on any software layer.

---

### 11. Worked Example: Hospital Delivery Robot

**Task**: Deliver supplies from a storeroom to ward 4 through corridors with people, doors, and elevators.

**Layer allocation**

| Layer | Component | Rate | Function |
| --- | --- | --- | --- |
| Deliberator | Mission manager and scheduler | On demand | Queues deliveries, assigns priorities |
| Deliberator | Route planner (graph search on building map) | On demand | Computes route including elevator use |
| Sequencer | Behavior-tree executive | 10 Hz | Steps through route segments, door and elevator logic, recovery |
| Controller | Local planner / path tracker | 20 to 50 Hz | Follows segment, avoids dynamic obstacles |
| Controller | Velocity controller | 1 kHz | Wheel velocity tracking |
| Controller | Safety reflex | Sensor rate | Stops on close obstacle or bumper contact |

**Execution trace (typical)**

1. Deliberator computes the route: storeroom, corridor A, elevator, corridor C, ward 4.
2. Sequencer activates the `navigate` skill set for corridor A (speed limit 0.8 m/s, clearance 0.5 m).
3. A person steps into the corridor: the avoidance skill reduces speed and steers around them; **no replanning** occurs.
4. The corridor becomes blocked by a cart for more than the progress timeout: the skill reports `no_progress`.
5. The sequencer backs off, marks the segment blocked in the shared model, and requests a replan.
6. The deliberator finds an alternate corridor within its deadline; the executive validates the plan against the current model version and resumes.
7. If the replan fails, the executive holds position safely and reports for assistance.

**Output** (behavior): Disturbances are absorbed locally, structural obstructions cause replanning, and failures end in a defined safe state. Timing and behavior depend on environment and tuning.

---

### 12. Strengths

- **Balanced capability**: Long-horizon reasoning plus fast, robust reactions.
- **Graceful degradation**: If the deliberator fails or is slow, the sequencer and skills continue with the current plan or hold safely.
- **Modularity and reuse**: Skill libraries reused across tasks; planners and executives reused across robots.
- **Independent development and testing** of each layer through defined interfaces.
- **Natural real-time partitioning** aligned with hard, firm, and soft timing needs.
- **Task-level explainability**: Plans, executive traces, and skill status logs are inspectable.
- **Clear place for safety**: Protective functions sit in the lowest layer, independent of deliberation.

---

### 13. Limitations and Pitfalls

#### 13.1 Interface and Grounding Failures

Preconditions that skills do not truly guarantee, probabilistic effects treated as deterministic, and ambiguous predicates from noisy sensing cause plan-execution mismatches.

#### 13.2 Model Inconsistency Across Layers

Planner map, local costmap, and skill state may diverge. Use timestamped shared state and a single source of truth.

#### 13.3 Replanning Oscillation

Noisy triggers lead to route dithering. Apply hysteresis, minimum commitment times, and filtered triggers.

#### 13.4 Livelock and Missing Progress Detection

Reactive layers can trap the robot in cycles. The executive must detect stalled progress via timeouts and displacement metrics.

#### 13.5 Executive Complexity

Retry logic, recovery branches, and mode combinations grow quickly and are a frequent source of defects. Prefer structured formalisms (behavior trees, hierarchical state machines) over ad hoc flags, and test recovery paths explicitly.

#### 13.6 Safety Erosion Through Layer Bypass

Higher layers commanding actuators directly, or executives that can disable reflexes, weaken guarantees. Keep reflexes, arbitration, and limiters outside the authority of upper layers.

#### 13.7 Verification Difficulty

Symbolic planners, executives, and reactive or learned skills are hard to verify jointly. Approaches include model checking of executive logic, runtime monitors, contract-based skill specifications, and safety shields.

#### 13.8 Tuning Burden

Timeouts, retry counts, hysteresis margins, and gains interact. Use scenario suites, simulation, and logged replay to tune systematically.

---

### 14. Design Methodology

1. **Identify hazards and define the safe state**; allocate protective functions to the controller layer and independent hardware.
2. **Analyze time scales** of the task: what must react in milliseconds, seconds, or minutes.
3. **Partition into layers** by time scale and abstraction; keep planning out of loops needing bounded latency.
4. **Specify skills** with explicit contracts (preconditions, parameters, status, timeouts, resources, postconditions).
5. **Design the executive** with explicit failure taxonomy, retry limits, escalation rules, and hysteresis.
6. **Define plan representation and grounding rules** between symbols and sensed data.
7. **Design arbitration** with priorities, timeouts, and a final limiter.
8. **Assign real-time partitioning** and measure worst-case latency and jitter on target hardware.
9. **Instrument**: log plans, skill activations, status transitions, arbitration decisions, and model snapshots with timestamps for replay.
10. **Test** in stages: skills alone, executive with simulated skills, full stack in simulation, then hardware with fault injection.

**Testing checklist**: planner crash or timeout while moving; stale-plan rejection; repeated blocked-path replans; skill preemption time; arbiter timeout behavior; grounding errors (false predicates); loss of upper-layer commands; sensor dropout; combined faults.

---

### 15. Modern Practice and Extensions

- **Behavior-tree executives** over action-server style skills (goal, feedback, result, cancel) in current ROS 2 systems.
- **Global and local planner pairs** with costmaps, a coupled deliberative-reactive design.
- **Task and motion planning (TAMP)** combining symbolic planning with geometric feasibility checks.
- **Model predictive control** as an anticipatory reactive layer that re-solves a short-horizon optimization at each step.
- **Learned skills** (reinforcement or imitation learning) wrapped in safety filters such as control barrier functions or shields, with timeouts and progress checks, since learned policies offer no inherent guarantees.
- **Language-model-assisted planning**: Proposed task plans are validated against skill preconditions and safety constraints by a verified executive before execution [active research area; reliability varies].
- **Fleet-level deliberation**: A fleet manager allocates tasks, while each robot runs its own local three-layer stack.
- **Runtime assurance**: A simple verified monitor between complex layers and actuators.

---

### 16. Comparison with Other Paradigms

| Aspect | Deliberative (SPA) | Reactive / Subsumption | Three-Layer Hybrid |
| --- | --- | --- | --- |
| World model | Central, explicit | None or minimal | In deliberator; local state in skills |
| Planning | Core | Absent | Top layer, asynchronous |
| Reaction time | Slow | Very fast | Fast in controller layer |
| Long-horizon tasks | Strong | Weak | Strong |
| Robustness to model error | Low | High | High |
| Verifiability | Higher (model-based) | Lower (emergent) | Mixed; modular verification possible |
| Main difficulty | Latency and brittleness | Coordination, no foresight | Interfaces, grounding, integration |

---

**Key Points**

- Three-layer architectures split control into a **controller** (fast skills and reflexes), a **sequencer** (skill activation, monitoring, recovery), and a **deliberator** (planning and world modeling).
- The **sequencer** is the critical integrating layer: it maps plan steps to skill configurations and resolves failures locally before escalating.
- Commands flow **downward**, status and events flow **upward**; each layer depends only on the interface of the layer beneath it.
- Safety and disturbance rejection belong in the controller layer, independent of deliberation, and planning must never block the control path.
- Most failures occur at layer boundaries: grounding errors, stale models, missing timeouts, and oscillating replans.
- Arbitration with priorities, timeouts, and a final limiter provides single-writer actuator command paths, and hazardous systems need an independent hardware safety chain.
- Modern navigation and manipulation stacks, behavior-tree executives, TAMP, MPC, and learned skills with safety filters are instances of this pattern.

**Conclusion**

Three-layer architectures assign each kind of reasoning to the time scale where it belongs: feedback control for real-time interaction with the physical world, sequencing for coordination and recovery, and planning for goals and structure. Their success depends on disciplined interfaces (skill contracts, grounding rules, timestamped models), bounded timing, explicit failure handling, and safety mechanisms that remain independent of the upper layers. Timing, grounding behavior, and recovery performance vary with platform, middleware, and configuration, so they should be validated by measurement and fault-injection testing on the target system.

**Related Topics**

- Sense-Plan-Act and Deliberative Architectures
- Reactive and Behavior-Based Architectures
- Subsumption Architecture
- Behavior Trees and Hierarchical State Machines
- Reactive Action Packages and Plan Execution Languages
- Task and Motion Planning (TAMP)
- Symbol Grounding and World-Model Consistency
- Command Arbitration and Priority Multiplexers
- Model Predictive Control and Receding-Horizon Planning
- Runtime Assurance, Safety Shields, and Control Barrier Functions