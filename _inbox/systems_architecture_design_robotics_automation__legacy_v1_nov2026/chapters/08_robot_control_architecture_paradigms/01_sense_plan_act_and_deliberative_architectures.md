## Sense Plan Act and Deliberative Architectures


### Scope and Context

The **Sense-Plan-Act (SPA)** paradigm is the earliest and most foundational organizing principle for robot control software. A robot repeatedly (1) **senses** the world, (2) builds or updates an internal **world model**, (3) **plans** a sequence of actions using symbolic or geometric reasoning over that model, and (4) **acts** by executing the plan. A **deliberative architecture** is any control architecture whose behavior is primarily produced by explicit reasoning over an internal representation, in contrast to **reactive architectures**, where behavior emerges from direct sensor-to-actuator couplings without a central world model.

SPA thinking underlies classical AI planning robots (Shakey, 1960s–70s), the NASREM reference model for telerobotics, most modern motion-planning pipelines (perception, mapping, path planning, trajectory execution), and the deliberative layers of hybrid three-layer architectures.

**Terminology refresher:**

- **World model**: The robot's internal representation of the environment and itself (geometric map, object poses, symbolic predicates, robot state).
- **Planner**: A component that searches a space of states or actions to find a sequence achieving a goal.
- **Closed-world assumption**: Anything not represented in the model is assumed false or absent.
- **Frame problem**: The difficulty of specifying which aspects of the world remain unchanged after an action.
- **Reactive control**: Tight sensing-to-action mappings with little or no internal state or planning.

---

### 1. The SPA Loop

```mermaid
flowchart LR
    ENV[Environment] --> SENSE[Sense<br/>raw sensor acquisition]
    SENSE --> PERC[Perception and Fusion<br/>state estimation]
    PERC --> WM[(World Model)]
    WM --> PLAN[Plan<br/>goal reasoning, search]
    GOAL[Goals / Task Specification] --> PLAN
    PLAN --> EXEC[Act<br/>plan execution, low-level control]
    EXEC --> ENV
```

The essential property is **serial, centralized information flow**: all sensor data pass through a single model, and all actions derive from a plan computed over that model.

**Pseudocode of a canonical SPA controller**

```python
def spa_loop(robot, goal):
    world = WorldModel()
    while not goal.satisfied(world):
        observations = robot.sense()              # SENSE
        world.update(observations)                # model update / fusion
        plan = planner.solve(world, goal)         # PLAN (may be slow)
        if plan is None:
            robot.stop(); report_failure(); break
        for action in plan:                       # ACT
            robot.execute(action)                 # open-loop w.r.t. new sensing
```

**Key Points**

- The loop period equals sensing time + modeling time + planning time + execution time.
- During planning the robot is effectively blind to changes, unless the architecture adds interleaving or monitoring.
- Correctness depends on the model matching reality at execution time.

---

### 2. Historical Development

| Era | System / Framework | Contribution |
| --- | --- | --- |
| Late 1960s–1970s | Shakey (SRI) with STRIPS planner | First integrated mobile robot with symbolic planning, perception, and action; introduced STRIPS operator representation |
| 1970s–1980s | Stanford Cart, early visual navigation | Slow "move, stop, think" cycles due to compute limits |
| 1980s | NASREM (NASA/NBS) | Hierarchical layered reference model with sensory processing, world modeling, and task decomposition columns |
| Mid-1980s | Brooks' subsumption critique | Argued SPA is too slow and brittle; motivated reactive architectures |
| 1990s | Hybrid (three-layer) architectures | Recombined deliberation with reactivity |
| 2000s–present | Modern navigation and manipulation stacks, task-and-motion planning | SPA-like pipelines with faster planners, replanning, and learned components |

---

### 3. Components of a Deliberative Architecture

#### 3.1 Perception and World Modeling

Perception converts raw data into model updates: filtering, feature extraction, object recognition, localization, and mapping. Common world-model forms:

- **Metric maps**: Occupancy grids, voxel maps (including signed-distance fields), point clouds.
- **Topological maps**: Graphs of places and connections.
- **Object-centric models**: Poses and properties of known objects, scene graphs.
- **Symbolic state**: Logical predicates such as `on(cup, table)`, `holding(gripper, cup)`.
- **Robot state**: Joint positions, velocities, battery, tool status.

State estimation commonly uses recursive Bayesian filtering. For a state $x_k$, control $u_k$, and measurement $z_k$:

$$\text{Predict: } \; p(x_k \mid z_{1:k-1}) = \int p(x_k \mid x_{k-1}, u_k)\, p(x_{k-1} \mid z_{1:k-1})\, dx_{k-1}$$



$$\text{Update: } \; p(x_k \mid z_{1:k}) \propto p(z_k \mid x_k)\, p(x_k \mid z_{1:k-1})$$

Kalman, extended Kalman, unscented, and particle filters are practical realizations. The model is only as good as the estimate: uncertainty must be tracked, or the planner will treat the estimate as truth.

**Occupancy grid update (log-odds form)** for cell $m_i$:

$$l_k(m_i) = l_{k-1}(m_i) + \log\frac{p(m_i \mid z_k)}{1 - p(m_i \mid z_k)} - l_0$$

where $l_0$ is the prior log-odds. The additive form makes updates cheap and numerically stable.

#### 3.2 Planning Layers

Deliberative architectures typically contain several planning granularities:

| Level | Question answered | Representative methods | Typical time scale |
| --- | --- | --- | --- |
| Mission / task planning | What sequence of high-level tasks achieves the goal? | STRIPS/PDDL planners, HTN planning, temporal planners | Seconds to minutes |
| Route / global path planning | Which route through the environment? | A*, Dijkstra, D* Lite, graph search on topological or grid maps | 10 ms to seconds |
| Motion planning | Which collision-free configuration-space path? | RRT, RRT*, PRM, CHOMP, trajectory optimization | 10 ms to seconds |
| Trajectory generation | How to time-parameterize the path within dynamic limits? | Splines, time-optimal path parameterization, MPC | ms to 100 ms |
| Low-level control | How to track the trajectory? | PID, computed torque, impedance control | 0.1 to 10 ms |

#### 3.3 Plan Execution and Monitoring

Execution converts plan steps into commands and supervises outcomes. A deliberative system needs an **execution monitor** that compares expected effects with sensed effects and triggers replanning on divergence.

---

### 4. Symbolic Task Planning

#### 4.1 State-Space Formulation

A classical planning problem is a tuple $\langle S, A, T, s_0, G \rangle$: a set of states $S$, actions $A$, a deterministic transition function $T: S \times A \to S$, an initial state $s_0$, and a goal set $G \subseteq S$. A plan is an action sequence $a_1, \dots, a_n$ such that repeated application of $T$ from $s_0$ reaches a state in $G$. Under the classical assumptions the world is fully observable, deterministic, static (changes only by the robot's actions), and actions are instantaneous.

#### 4.2 STRIPS-Style Operators

An operator has **preconditions**, an **add list**, and a **delete list**. Applying the action $a$ in state $s$ (a set of true predicates) yields:

$$s' = (s \setminus \text{del}(a)) \cup \text{add}(a) \quad \text{if } \text{pre}(a) \subseteq s$$

The STRIPS representation resolves the frame problem by assumption: anything not deleted or added persists.

**Example: PDDL domain for a pick-and-place robot**

```lisp
(define (domain pick-place)
  (:requirements :strips :typing)
  (:types object location)
  (:predicates
    (at ?o - object ?l - location)
    (robot-at ?l - location)
    (holding ?o - object)
    (hand-empty))

  (:action move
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
    :effect (and (at ?o ?l) (hand-empty) (not (holding ?o)))))
```

```lisp
(define (problem move-box)
  (:domain pick-place)
  (:objects box - object shelf table - location)
  (:init (robot-at table) (at box shelf) (hand-empty))
  (:goal (at box table)))
```

**Output** (one valid plan a classical planner may return):



```
1. (move table shelf)
2. (pick box shelf)
3. (move shelf table)
4. (place box table)
```

Plan length and ordering depend on the planner and heuristic used.

#### 4.3 Planning Algorithms

- **Forward state-space search**: Search from $s_0$ using heuristics (for example, delete-relaxation heuristics such as $h_{\text{add}}$, $h_{\text{FF}}$, and landmark-based heuristics).
- **Backward (regression) search**: Search from the goal toward $s_0$.
- **Partial-order planning**: Leave step ordering unspecified until necessary.
- **Hierarchical Task Network (HTN) planning**: Decompose abstract tasks into subtasks using domain-specific methods, embedding expert knowledge and greatly reducing search.
- **Temporal and resource-aware planning**: Actions with durations, concurrency, and resource constraints.

Classical planning is PSPACE-complete in general, so practical systems rely on heuristics and domain structure [standard complexity result for propositional STRIPS planning].

---

### 5. Geometric Path and Motion Planning

#### 5.1 Configuration Space

Motion planning is conventionally posed in **configuration space** ($\mathcal{C}$-space): the set of all robot configurations $q \in \mathcal{C}$, with obstacle region $\mathcal{C}_{\text{obs}}$ and free space $\mathcal{C}_{\text{free}} = \mathcal{C} \setminus \mathcal{C}_{\text{obs}}$. The problem is to find a continuous path $\tau:[0,1] \to \mathcal{C}_{\text{free}}$ with $\tau(0) = q_{\text{start}}$ and $\tau(1) = q_{\text{goal}}$. Dimension of $\mathcal{C}$ equals the robot's degrees of freedom, so explicit obstacle mapping becomes intractable for manipulators, motivating sampling-based approaches.

#### 5.2 A* Graph Search

A* expands nodes in order of the evaluation function

$$f(n) = g(n) + h(n)$$

where $g(n)$ is the cost from the start to $n$ and $h(n)$ is a heuristic estimate of cost from $n$ to the goal. If $h$ is **admissible** ($h(n) \le h^*(n)$, never overestimating true cost), A* returns an optimal path; if $h$ is also **consistent** ($h(n) \le c(n,n') + h(n')$), each node is expanded at most once.

```python
import heapq

def astar(start, goal, neighbors, cost, heuristic):
    open_heap = [(heuristic(start, goal), 0.0, start)]
    g = {start: 0.0}
    parent = {start: None}
    closed = set()
    while open_heap:
        f, g_n, n = heapq.heappop(open_heap)
        if n in closed:
            continue
        if n == goal:
            path = []
            while n is not None:
                path.append(n); n = parent[n]
            return path[::-1]
        closed.add(n)
        for m in neighbors(n):
            g_m = g_n + cost(n, m)
            if g_m < g.get(m, float("inf")):
                g[m] = g_m
                parent[m] = n
                heapq.heappush(open_heap, (g_m + heuristic(m, goal), g_m, m))
    return None   # no path
```

For grids with 8-connectivity, the octile distance is an admissible and consistent heuristic; Euclidean distance is also admissible.

**Incremental variants**: D* Lite and Lifelong Planning A* reuse prior search effort when edge costs change (for example, newly detected obstacles), which is why they are common in navigation with partially known maps.

#### 5.3 Sampling-Based Planners

| Planner | Idea | Guarantees |
| --- | --- | --- |
| PRM (Probabilistic Roadmap) | Sample configurations, connect nearby collision-free pairs, query graph | Probabilistically complete; good for multi-query |
| RRT (Rapidly-exploring Random Tree) | Grow a tree biased toward unexplored space | Probabilistically complete; single-query; non-optimal paths |
| RRT* | RRT with rewiring | Asymptotically optimal |
| BIT*, informed RRT* | Informed sampling in a shrinking ellipsoid | Asymptotically optimal, faster convergence |

**RRT core loop**

```python
def rrt(q_start, q_goal, sample, nearest, steer, collision_free, iters, goal_tol):
    tree = {q_start: None}
    for _ in range(iters):
        q_rand = sample()                       # goal-biased sampling in practice
        q_near = nearest(tree, q_rand)
        q_new = steer(q_near, q_rand)           # step limited by max extension
        if collision_free(q_near, q_new):
            tree[q_new] = q_near
            if dist(q_new, q_goal) < goal_tol:
                return extract_path(tree, q_new)
    return None
```

**Probabilistic completeness** means the probability of finding a solution (if one exists) approaches 1 as samples go to infinity; there is no finite-time guarantee, and non-existence of a path cannot be certified.

#### 5.4 Trajectory Optimization

Optimization-based planners minimize a cost over a discretized trajectory $\xi = (q_1,\dots,q_N)$:

$$\min_{\xi} \; \sum_{i=1}^{N} \left( w_s \lVert \dot q_i \rVert^2 + w_o\, c_{\text{obs}}(q_i) \right) \quad \text{subject to joint limits, dynamics}$$

Examples: CHOMP, STOMP, TrajOpt. Gradient-based methods are local and may need a good initial guess (often supplied by a sampling-based planner).

---

### 6. Classic Deliberative Architectures

#### 6.1 Shakey and STRIPS

Shakey used a **sense-model-plan-act** cycle: camera and range sensors updated a first-order-logic model, STRIPS produced action sequences, and a plan-execution layer (PLANEX) monitored execution using triangle tables to determine which plan suffix remained valid after unexpected outcomes. Cycle times were on the order of minutes on the computers of the era [historical characterization].

#### 6.2 NASREM (NASA/NBS Standard Reference Model)

NASREM organizes robot control into hierarchical levels, each containing three coupled modules:

- **Sensory Processing (SP)**: Filtering and recognition at that level's granularity.
- **World Modeling (WM)**: Maintains model, predictions, and evaluations.
- **Task Decomposition (TD)**: Converts a goal at that level into subgoals for the level below.

A global **operator interface** and shared **global memory** span all levels. Higher levels operate at lower rates and larger spatial and temporal scales; lower levels are fast and local.

```mermaid
flowchart TB
    subgraph L5[Level 5: Mission]
        TD5[Task Decomposition] --- WM5[World Model] --- SP5[Sensory Processing]
    end
    subgraph L4[Level 4: Task / Object]
        TD4[Task Decomposition] --- WM4[World Model] --- SP4[Sensory Processing]
    end
    subgraph L3[Level 3: Elementary Move / Trajectory]
        TD3[Task Decomposition] --- WM3[World Model] --- SP3[Sensory Processing]
    end
    subgraph L2[Level 2: Primitive / Dynamics]
        TD2[Task Decomposition] --- WM2[World Model] --- SP2[Sensory Processing]
    end
    subgraph L1[Level 1: Servo]
        TD1[Task Decomposition] --- WM1[World Model] --- SP1[Sensory Processing]
    end
    TD5 --> TD4 --> TD3 --> TD2 --> TD1
    SP1 --> SP2 --> SP3 --> SP4 --> SP5
    TD1 --> ACT[Actuators]
    SENS[Sensors] --> SP1
```

Level names and counts vary across published descriptions of NASREM and its derivatives (such as 4D/RCS); the essential idea is recursive decomposition with matching sensory abstraction.

#### 6.3 Modern Deliberative Pipelines

Contemporary navigation and manipulation stacks are structurally SPA even when not described so:

```mermaid
flowchart LR
    S[Sensors: LiDAR, cameras, IMU, encoders] --> LOC[Localization and Mapping]
    LOC --> COST[Costmap / Scene Representation]
    COST --> GP[Global Planner]
    GP --> LP[Local Planner / Trajectory Generator]
    LP --> CTRL[Controller]
    CTRL --> ACT[Actuators]
    ACT --> ENV[Environment]
    ENV --> S
    MON[Execution Monitor and Recovery Behaviors] -.-> GP
    MON -.-> LP
```

Here the global planner runs at low rate, the local planner and controller at higher rates, and a monitor triggers replanning or recovery behaviors when progress stalls.

---

### 7. Strengths of Deliberative Architectures

- **Goal-directed, explainable behavior**: Plans can be inspected, verified, and justified.
- **Optimality and completeness properties**: Search-based methods can offer formal guarantees under model assumptions.
- **Look-ahead**: Avoids dead ends by reasoning about future consequences.
- **Reusability and generality**: A domain model plus a general planner handles many tasks without hand-coded behaviors for each.
- **Verifiability**: Explicit models permit formal analysis, constraint checking, and safety validation before execution.
- **Integration of complex constraints**: Kinematic limits, resource budgets, temporal constraints, and preferences can be handled declaratively.

---

### 8. Limitations and Failure Modes

#### 8.1 Latency and Responsiveness

If planning takes $T_p$ seconds and the environment changes on a time scale $T_e < T_p$, plans are obsolete on arrival. The effective reaction time to a sudden obstacle is bounded below by the full sense-model-plan latency:

$$T_{\text{react}} \ge T_{\text{sense}} + T_{\text{model}} + T_{\text{plan}} + T_{\text{act}}$$

**Example**: A mobile robot travelling at $v = 1.5\ \text{m/s}$ with $T_{\text{react}} = 0.8\ \text{s}$ travels $1.5 \times 0.8 = 1.2\ \text{m}$ before any response begins. The stopping distance is then this reaction distance plus the braking distance $v^2 / (2a)$; for $a = 1.0\ \text{m/s}^2$ that is $1.125\ \text{m}$, giving a total of roughly $2.3\ \text{m}$ before it stops. A pure SPA loop at this latency requires a much larger safety margin or lower speed than a reactive obstacle-avoidance layer with a 50 ms response.

#### 8.2 Model Fidelity and Brittleness

- Plans rely on the closed-world and complete-model assumptions, which fail in unstructured environments.
- **Perception errors** (misclassification, localization drift) corrupt the model, and the planner confidently optimizes over wrong facts.
- **Symbol grounding gap**: Mapping continuous sensor data to discrete symbols (`on(cup, table)`) is itself error-prone.

#### 8.3 Computational Cost

Search spaces grow exponentially with state dimension and horizon. Manipulation planning in high-dimensional $\mathcal{C}$-space, long-horizon task planning, and planning under uncertainty (for example, POMDPs, which are PSPACE-hard or worse in general) can exceed real-time budgets.

#### 8.4 Open-Loop Execution

Executing a full plan without sensing between steps lets small errors accumulate. The variance of dead-reckoned position after $n$ steps with independent step error variance $\sigma^2$ grows as $n\sigma^2$, so position uncertainty grows without external correction.

#### 8.5 Static-World Assumption

Classical planners assume nothing changes except through the robot's actions; dynamic obstacles, other agents, and human collaborators violate this.

#### 8.6 Single Point of Failure

The central model and planner form a bottleneck: if perception or planning stalls, the whole robot stalls, and there is no built-in graceful degradation.

---

### 9. Mitigations Within the Deliberative Paradigm

| Limitation | Mitigation |
| --- | --- |
| Slow planning | Anytime planners, precomputed roadmaps, hierarchical decomposition, caching, GPU-accelerated collision checking |
| Stale plans | **Interleaved planning and execution**, receding-horizon replanning (MPC-style), incremental replanners (D* Lite) |
| Model errors | Explicit uncertainty representation, belief-space planning, active sensing, verification steps in plans |
| Open-loop drift | Closed-loop tracking of each trajectory segment, sensing between actions, execution monitoring |
| Dynamic environments | Time-parameterized planning in space-time, dynamic obstacle prediction, fast local replanning |
| Failures | Contingency plans, conditional (contingent) planning, recovery behaviors, human-in-the-loop fallback |

**Receding-horizon (MPC) formulation** at time $k$, over horizon $N$:

$$\min_{u_{k:k+N-1}} \; \sum_{i=0}^{N-1} \ell(x_{k+i}, u_{k+i}) + \ell_f(x_{k+N}) \quad \text{s.t.} \; x_{k+i+1} = f(x_{k+i}, u_{k+i}),\; x \in \mathcal{X},\; u \in \mathcal{U}$$

Only the first control $u_k$ is applied; the problem is re-solved at the next step with the new state estimate. This turns a deliberative optimizer into a closed-loop controller, and blurs the line between planning and control.

---

### 10. Deliberative vs Reactive vs Hybrid

| Aspect | Deliberative (SPA) | Reactive | Hybrid (three-layer) |
| --- | --- | --- | --- |
| World model | Central, explicit | Minimal or none | Present in the deliberative layer only |
| Planning | Core mechanism | None | Deliberative layer |
| Response time | Slow | Fast | Fast at low level, slow at high level |
| Goal-directedness | Strong | Weak, emergent | Strong |
| Predictability / verifiability | Higher (model-based) | Lower for emergent behavior | Mixed |
| Robustness to model error | Low | Higher | Higher |
| Typical failure | Stale or wrong model | Local minima, no long-term reasoning | Layer-interface complexity |

```mermaid
flowchart TB
    DELIB[Deliberative Layer<br/>Mission and task planning<br/>slow, model-based]
    SEQ[Sequencing / Executive Layer<br/>Task activation, monitoring]
    REACT[Reactive / Skill Layer<br/>Feedback control, obstacle avoidance<br/>fast, sensor-driven]
    DELIB --> SEQ --> REACT
    REACT -->|status, failures| SEQ
    SEQ -->|replan requests| DELIB
    REACT --> ACT[Actuators]
    SENS[Sensors] --> REACT
    SENS --> SEQ
    SENS --> DELIB
```

The **three-layer architecture** (controller, sequencer, deliberator, as in Gat's ATLANTIS and related systems) is the standard resolution: planning proposes, the sequencer selects and monitors, the reactive layer disposes.

---

### 11. Worked Example: Warehouse Mobile Manipulator

**Task**: Retrieve item X from shelf 12 and deliver it to packing station 3.

**Deliberative decomposition**

1. **Task planning** (HTN or PDDL): `navigate(shelf12)`, `perceive(X)`, `pick(X)`, `navigate(station3)`, `place(X)`.
2. **Global path planning**: A* over a topological/costmap of the warehouse for each `navigate` step.
3. **Motion planning**: For `pick`, an RRT-Connect or optimization-based planner computes an arm trajectory from the pre-grasp pose, checked against a scene model updated from a depth camera.
4. **Execution and monitoring**: After each step, compare sensed state with predicted state (for example, confirm grasp via gripper force and vision). On mismatch, replan.

```mermaid
flowchart TD
    G[Goal: deliver X to station 3] --> TP[Task Planner]
    TP --> N1[navigate shelf12]
    N1 --> P1[perceive X]
    P1 --> PK[pick X]
    PK --> N2[navigate station3]
    N2 --> PL[place X]
    N1 -.->|blocked aisle| RP[Replan route]
    PK -.->|grasp failed| RG[Regrasp / re-perceive]
    RP -.-> N1
    RG -.-> P1
```

**Timing budget** (illustrative values requiring measurement on the actual system [Unverified]):

| Stage | Period / Latency |
| --- | --- |
| Task planning | 50 to 500 ms (once per task, or on failure) |
| Global path planning | 20 to 200 ms |
| Motion planning (arm) | 50 to 1000 ms |
| Local planner replanning | 50 to 100 ms |
| Servo control | 1 ms |

The hybrid arrangement keeps slow deliberation off the critical safety path: obstacle stopping and joint-limit protection run in the fast layer regardless of what the planners are doing.

---

### 12. Implementation Considerations

#### 12.1 Interface Design Between Perception, Planning, and Execution

- Define planner inputs (world-model snapshot, goal) and outputs (plan, status, failure reasons) as typed, versioned interfaces.
- Timestamp every model snapshot; reject plans computed on models older than a staleness threshold.
- Make planners **preemptible and cancelable**, with anytime behavior (return best-so-far on timeout).

#### 12.2 Concurrency Structure

Run sensing, modeling, planning, and execution as separate concurrent components so that planning does not block sensing or control. Planning results are handed to the executor through a bounded buffer with explicit validity checks, and the executor continues the current plan (or holds a safe state) until a new validated plan arrives.

```python
# Sketch: asynchronous planner with plan validity check
def planner_thread(world_snapshot_queue, plan_slot):
    while True:
        snap = world_snapshot_queue.get_latest()          # drop stale snapshots
        plan = planner.solve(snap.model, snap.goal, timeout=0.2)
        if plan is not None:
            plan_slot.publish(plan, based_on=snap.stamp)

def executor_thread(plan_slot, world, robot):
    current = None
    while True:
        candidate = plan_slot.take_if_new()
        if candidate and plan_still_valid(candidate, world.latest()):
            current = candidate
        if current and not current.collides_with(world.latest()):
            robot.follow(current)
        else:
            robot.hold_safe()                              # never execute an invalid plan
```

#### 12.3 Failure Handling

Define failure taxonomies (no plan, plan invalid, execution deviation, sensor failure) and map each to a policy: replan, retry with different parameters, request help, or move to a safe state.

#### 12.4 Testing

Unit-test planners on benchmark problem sets; test the perception-to-model pipeline with recorded data; simulate execution with injected model errors and delays; measure worst-case planning time, not only mean.

---

### 13. Design Guidelines

- Use deliberation for **what** and **where**, and fast feedback control for **how**.
- Keep planners' model assumptions explicit and monitor them at runtime.
- Prefer **replanning with monitoring** to long open-loop plans.
- Represent uncertainty in the world model and propagate it to planning.
- Bound planning time and provide anytime fallbacks.
- Keep safety-critical reflexes (stop, limit enforcement) outside the deliberative loop.
- Choose the planning abstraction level that matches the task: symbolic for discrete task structure, geometric for continuous motion, and their combination (task-and-motion planning) for manipulation.

**Key Points**

- SPA organizes control as a serial pipeline of sensing, world modeling, planning, and acting, with a central model that all decisions depend on.
- Deliberative architectures excel at goal-directed, explainable, verifiable behavior and long-horizon reasoning, but suffer from latency, model brittleness, computational cost, and open-loop drift.
- Classical planning (STRIPS/PDDL, HTN) handles discrete task structure; A*, sampling-based planners, and trajectory optimization handle geometric problems.
- Reference architectures such as NASREM decompose control hierarchically by time scale and abstraction; modern navigation and manipulation stacks retain this SPA structure.
- Mitigations (interleaved planning and execution, receding-horizon control, incremental replanning, execution monitoring, anytime algorithms) address most weaknesses, and the dominant practical solution is the hybrid three-layer architecture.
- Response time and stopping distance must be computed from the full pipeline latency, not from the planner's nominal rate.

**Conclusion**

Sense-Plan-Act remains the conceptual backbone of robot autonomy: explicit models and planning provide the foresight and explainability that purely reactive schemes lack. Its historical weaknesses (slow response, sensitivity to model error, open-loop execution) are real, but modern practice treats deliberation as one layer within a hybrid system, using fast feedback loops for safety and disturbance rejection, monitored and replanned execution for robustness, and uncertainty-aware models for realism. Behavior of specific planners and stacks varies by implementation, version, and configuration, so timing and correctness claims should always be validated on the target system.

**Related Topics**

- Reactive Architectures and Subsumption
- Hybrid Three-Layer Architectures (Controller, Sequencer, Deliberator)
- Behavior-Based Robotics and Behavior Trees
- Task and Motion Planning (TAMP)
- Belief-Space Planning, POMDPs, and Planning Under Uncertainty
- Model Predictive Control and Receding-Horizon Planning
- SLAM and World-Model Construction
- Execution Monitoring, Plan Repair, and Recovery Behaviors
- 4D/RCS and Other Hierarchical Reference Architectures
- Learning-Based Planning and Learned World Models