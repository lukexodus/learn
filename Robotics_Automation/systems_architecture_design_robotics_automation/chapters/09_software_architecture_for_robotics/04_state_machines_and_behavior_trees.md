## State Machines and Behavior Trees


### Overview and Purpose

State machines and behavior trees are the two dominant architectural formalisms for structuring **decision-making and task orchestration logic** in robotics — the layer that decides *what a robot should be doing right now* given its goals, sensed environment, and internal status. Both are graph-based models of control flow, but they differ fundamentally in how they compose and scale, which drives their respective sweet spots in robotic architecture.

Neither formalism replaces the lower-level control loops discussed in real-time software design; rather, they sit above them, sequencing and selecting which behaviors or controllers are active at a given moment — a state machine or behavior tree node typically issues a goal or activates a controller, not a raw torque command.

### Finite State Machines (FSMs)

A Finite State Machine models a system as a fixed set of discrete **states**, with **transitions** between them triggered by events or conditions. At any moment, the system occupies exactly one state, and behavior is defined per-state (what the robot does while in that state) plus the transition rules (what causes it to leave that state).

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Navigating: goal_received
    Navigating --> Idle: goal_canceled
    Navigating --> ObstacleAvoidance: obstacle_detected
    ObstacleAvoidance --> Navigating: path_clear
    Navigating --> GoalReached: at_target
    GoalReached --> Idle: reset
    Navigating --> Fault: sensor_failure
    ObstacleAvoidance --> Fault: sensor_failure
    Fault --> Idle: fault_cleared
```

#### Formal Structure

An FSM is formally a 5-tuple: $(S, \Sigma, \delta, s_0, F)$, where $S$ is the finite set of states, $\Sigma$ is the input alphabet (events), $\delta: S \times \Sigma \rightarrow S$ is the transition function, $s_0$ is the initial state, and $F \subseteq S$ is the set of accepting/terminal states. In robotics, this formalism is usually implemented less rigidly than automata theory demands — practical robotic FSMs often carry additional data (a "goal pose" attached to the `Navigating` state) that pure finite automata theory does not include, technically making them extended state machines or statecharts.

#### Hierarchical State Machines (HSMs)

A flat FSM's state count grows combinatorially as behaviors compose — needing an `Idle_LowBattery` and `Navigating_LowBattery` state for every existing state, for example, to handle a cross-cutting condition. **Hierarchical State Machines** (statecharts, per Harel's formalism) address this by allowing states to contain nested sub-states, with transitions and event handling inheritable from parent states — a `LowBattery` transition defined once on a parent "Operational" superstate applies to all its substates without duplication.

```mermaid
stateDiagram-v2
    [*] --> Operational
    state Operational {
        [*] --> Idle
        Idle --> Navigating: goal_received
        Navigating --> Idle: goal_canceled
    }
    Operational --> LowBatteryReturn: battery_critical
    LowBatteryReturn --> Operational: charged
```

#### FSM Architectural Trade-offs

**Strengths**: FSMs are simple to reason about, formally verifiable (model checking, exhaustive state-space analysis are well-established for finite automata), and predictable — for a given state, exactly the defined transitions can fire, nothing else. This makes them well-suited to safety-critical mode management (e.g., a robot's top-level operating mode: `Manual`, `Autonomous`, `EStopped`, `Fault`), where an auditable, closed set of states and transitions is a genuine architectural requirement, not just a convenience.

**Weaknesses**: FSMs scale poorly for complex, compositional behavior. Reactivity to many cross-cutting conditions (obstacle detected, battery low, communication lost, each potentially interrupting many different states) causes state and transition count to grow rapidly, and flat FSMs in particular become difficult to modify without introducing unintended transitions — a well-documented maintainability failure mode in game AI and robotics alike that motivated the shift toward behavior trees in both domains.

### Behavior Trees (BTs)

A Behavior Tree structures decision-making as a tree of nodes, evaluated top-down, left-to-right, on every **tick** (a periodic evaluation signal, analogous to a game loop or control loop iteration). Each node returns one of three statuses when ticked: `SUCCESS`, `FAILURE`, or `RUNNING` (the node is still executing and needs further ticks to complete).

#### Core Node Types

- **Leaf nodes** perform actual work:
  - **Action nodes**: execute a task (e.g., "navigate to pose," "close gripper") and return `RUNNING` while in progress, then `SUCCESS`/`FAILURE` on completion.
  - **Condition nodes**: check a predicate (e.g., "is battery above 20%?") and return `SUCCESS`/`FAILURE` immediately, never `RUNNING`.
- **Control nodes** (composites) route ticks to their children and determine overall status from children's results:
  - **Sequence**: ticks children left-to-right; returns `FAILURE` immediately if any child fails; returns `SUCCESS` only if all children succeed. Models "do A, then B, then C" — analogous to logical AND.
  - **Fallback / Selector**: ticks children left-to-right; returns `SUCCESS` immediately if any child succeeds; returns `FAILURE` only if all children fail. Models "try A, if that fails try B" — analogous to logical OR.
  - **Parallel**: ticks all children simultaneously (in the same tick), succeeding/failing based on a configurable threshold (e.g., succeed if at least N of M children succeed).
- **Decorator nodes** wrap a single child and modify its behavior or result: `Inverter` (flips SUCCESS/FAILURE), `Retry` (re-attempts a failed child up to N times), `Timeout` (fails the child if it runs too long), `RateController` (limits tick frequency to the child).

```mermaid
graph TD
    Root["Fallback (svg_diagram)"] --> C1["Sequence: Deliver Package (svg_diagram)"]
    Root --> C2["Action: Return to Charging Dock (svg_diagram)"]

    C1 --> A1["Condition: Battery > 20%? (svg_diagram)"]
    C1 --> A2["Action: Navigate to Pickup (svg_diagram)"]
    C1 --> A3["Action: Grasp Package (svg_diagram)"]
    C1 --> A4["Action: Navigate to Dropoff (svg_diagram)"]
    C1 --> A5["Action: Release Package (svg_diagram)"]
```

In this example, the root Fallback first attempts the full delivery Sequence; if battery is insufficient (the Condition fails, short-circuiting the Sequence via `FAILURE`), the Fallback proceeds to its second child and returns to the charging dock instead — reactive behavior achieved purely through tree structure, with no explicit "if low battery, interrupt and transition to charging" rule written anywhere.

#### Why Behavior Trees Scale Better Than FSMs for Complex Behavior

The central architectural advantage of BTs is **modularity and compositional reuse**: a subtree (e.g., "Navigate To Pose With Obstacle Avoidance") can be authored once and reused as a black-box node within many larger trees, without the author of the larger tree needing to know its internal structure — analogous to function composition in software engineering. FSMs lack an equivalent clean composition mechanism; embedding one state machine inside another (as HSMs attempt) still requires explicit modeling of how the outer machine's events interact with the inner one.

Additionally, BTs express reactivity implicitly through **re-ticking from the root**: because the tree is re-evaluated from the top on every tick, a condition node earlier in a Fallback naturally re-checks itself continuously, causing the tree to automatically abandon a `RUNNING` action and switch branches the moment conditions change — no explicit "interrupt" transition needs to be authored, unlike an FSM where every possible interrupting condition needs an explicit transition defined on every relevant state.

#### Behavior Tree Architectural Trade-offs

**Strengths**: composability, reuse, designer-friendly (often authored visually, e.g., Groot2 for BehaviorTree.CPP), naturally reactive, easier to extend without touching existing subtrees.

**Weaknesses**: the flip side of implicit reactivity is reduced formal verifiability — exhaustively reasoning about every possible tick sequence and resulting behavior is generally harder for large behavior trees than for an equivalently-scoped FSM, since BT semantics are typically defined operationally (by their execution engine) rather than via a compact, closed formalism with mature model-checking tooling. [Inference] For this reason, purely safety-critical mode arbitration (e-stop handling, hardware fault states) is still commonly implemented as a simple, auditable FSM even in systems where higher-level task planning uses behavior trees — treating the two formalisms as complementary rather than as a strict replacement of one by the other.

### Comparative Summary

| Property | Finite State Machine | Behavior Tree |
| --- | --- | --- |
| Structure | Graph of states + transitions | Tree of composable nodes |
| Reactivity | Explicit transitions required per condition | Implicit via re-ticking from root |
| Reuse/composition | Poor — embedding requires manual integration | Strong — subtrees as black-box components |
| Formal verifiability | Well-established (model checking) | Comparatively immature |
| Best fit | Small, closed, safety-critical mode management | Complex, extensible task/mission logic |
| Common robotics implementations | `SMACH`, `ros2_smach`, custom statecharts | `BehaviorTree.CPP` (used by Nav2), `py_trees` |

### Behavior Trees in Practice: Nav2 Case Study

ROS2's navigation stack, Nav2, uses `BehaviorTree.CPP` as its core task-orchestration engine, replacing the monolithic, hard-to-extend "move_base" state-driven architecture from ROS1's navigation stack. In Nav2's architecture, the behavior tree coordinates calls to modular ROS2 action servers (e.g., `ComputePathToPose`, `FollowPath`, `Spin`, `BackUp`) as leaf action nodes, with recovery behaviors (clearing costmaps, rotating in place, waiting) composed as Fallback branches that activate specifically when primary navigation actions fail — a direct, production illustration of the composability argument above, since operators can modify recovery logic or add new fallback strategies by editing the tree's XML definition without touching the underlying navigation algorithms.

```mermaid
graph TD
    Root["Fallback: NavigateWithRecovery (svg_diagram)"] --> Nav["Action: FollowPath (svg_diagram)"]
    Root --> Recovery["Sequence: Recovery Actions (svg_diagram)"]
    Recovery --> Clear["Action: ClearCostmap (svg_diagram)"]
    Recovery --> Spin["Action: Spin in Place (svg_diagram)"]
    Recovery --> Wait["Action: Wait (svg_diagram)"]
```

### Design Guidance: Choosing Between FSM and BT

- Use an **FSM** when: the state count is small and bounded, the system requires formal safety auditing or certification, the states represent genuinely distinct top-level operating modes (manual/autonomous/fault), or the behavior needs to be exhaustively testable against every transition.
- Use a **Behavior Tree** when: the logic is compositional and likely to grow/change over the system's lifetime, multiple related but distinct missions/tasks share common sub-behaviors, designers (not only programmers) need to author or adjust logic, or reactive interruption of long-running tasks by many independent conditions is a core requirement.
- In practice, many production robotic architectures use **both**: an outer FSM for coarse, safety-relevant operating mode (a small, auditable set of states), with a behavior tree operating *within* the "Autonomous" state to drive mission-level task execution — combining the FSM's verifiability for safety-critical mode arbitration with the BT's compositional flexibility for complex task logic.

**Key Points**

- FSMs model behavior as a fixed set of states and explicit transitions; behavior trees model it as a re-ticked, composable tree returning SUCCESS/FAILURE/RUNNING.
- BTs achieve reactivity implicitly through root re-ticking, avoiding the combinatorial explosion of explicit cross-cutting transitions that flat FSMs suffer from.
- Hierarchical State Machines (statecharts) mitigate some FSM scaling issues via nested states with inherited transitions, but still lack BTs' black-box subtree composability.
- FSMs remain preferred for small, safety-critical, formally auditable mode management; BTs are preferred for large, evolving, compositional task/mission logic.
- Nav2's use of BehaviorTree.CPP for navigation orchestration, with recovery behaviors as Fallback branches, is a canonical production example of BT composability.
- The two formalisms are commonly combined — an outer FSM for coarse operating mode, an inner BT for mission-level task execution — rather than treated as mutually exclusive choices.

**Related Topics**

- BehaviorTree.CPP architecture, blackboards, and XML tree definitions
- Nav2 recovery behaviors and custom BT node plugin development
- Hierarchical Task Networks (HTN) as an alternative planning-oriented formalism
- Petri nets for modeling concurrent robotic task execution
- SMACH and executive-level task orchestration in ROS1/ROS2
- Formal verification and model checking of robotic state machines