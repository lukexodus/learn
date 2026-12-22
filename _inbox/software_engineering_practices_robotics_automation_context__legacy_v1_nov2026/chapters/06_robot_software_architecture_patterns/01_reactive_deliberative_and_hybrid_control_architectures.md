## Reactive, Deliberative, and Hybrid Control Architectures


### Overview

A **robot control architecture** defines how sensing, decision-making, and actuation are organized into software components, how information flows among them, and how they are scheduled. Three classical paradigms dominate the literature and practice:

- **Deliberative (Sense-Plan-Act, SPA):** the robot builds an internal world model, reasons over it to produce a plan, and then executes the plan.
- **Reactive:** the robot maps sensor input directly to actuator output through tightly coupled behaviors, with little or no internal world model.
- **Hybrid (Reactive-Deliberative):** the robot combines a slow, model-based planning layer with a fast, reactive execution layer, typically joined by a coordinating middle layer.

The choice among them is fundamentally an architectural tradeoff between **response time**, **optimality and foresight**, **robustness to uncertainty**, and **design complexity**.

**Key Points**

- Deliberative architectures excel at goal-directed, long-horizon tasks but are sensitive to model errors and computational delay.
- Reactive architectures respond within milliseconds and cope well with dynamic environments but lack foresight and can get trapped in local minima.
- Hybrid architectures dominate modern robotics because real systems need both fast reflexes and long-term reasoning.
- The three paradigms differ chiefly in how they use **world models**, **time scales**, and **the sense-plan-act coupling**.

### Terminology and Core Concepts

**World Model**

An internal representation of the environment and robot state (maps, object poses, symbolic facts) maintained and used for reasoning.

**Sense-Plan-Act (SPA)**

A sequential control cycle: sensors update the world model, a planner computes an action sequence, and an executor carries it out.

**Behavior**

A reusable control law mapping perception to action for a specific purpose (for example, "avoid obstacle" or "follow wall").

**Coordination / Arbitration**

The mechanism that resolves conflicts when several behaviors or layers propose incompatible actions.

**Situatedness and Embodiment**

The reactive-robotics principle that intelligent behavior emerges from tight interaction between an embodied agent and its environment rather than from abstract reasoning alone.

**Local Minimum**

A configuration where reactive behaviors cancel each other out or trap the robot (for example, in a U-shaped obstacle) with no mechanism to escape.

**Time Horizon**

How far into the future a component reasons, from milliseconds (reflexes) to minutes or hours (mission planning).

### Deliberative Architectures

#### Concept

Deliberative control follows the classical artificial intelligence view that intelligence requires explicit representation and reasoning. The robot perceives, updates a model, plans, and then acts. Early systems such as Shakey (SRI) exemplify this approach and used symbolic planners (STRIPS).

```mermaid
flowchart LR
    S[Sense] --> M[Update World Model]
    M --> P[Plan]
    P --> A[Act]
    A -. environment changes .-> S
```

#### Typical Components

| Component | Role |
| --- | --- |
| Perception and state estimation | Build and update the world model (SLAM, object recognition) |
| World model / knowledge base | Store maps, objects, symbolic facts |
| Task and motion planner | Compute a sequence of actions or a trajectory |
| Plan executor | Send commands to the low-level controller |
| Monitor | Compare execution against the plan |

#### Strengths

- Can produce globally optimal or near-optimal plans within model assumptions.
- Supports complex, multi-step, goal-directed tasks.
- Behavior is explainable and inspectable because plans are explicit.
- Amenable to formal verification of plans against a model.

#### Weaknesses

- **Latency:** planning time can be long relative to environment dynamics.
- **Model dependence:** plans built on stale or wrong models fail (the frame problem and closed-world assumption issues).
- **Brittleness:** small unexpected events may invalidate the plan and require replanning.
- **Computational cost:** search spaces grow rapidly with problem size.

#### Example: Deliberative Pick Planner

```python
from dataclasses import dataclass
from typing import List, Tuple

@dataclass
class WorldModel:
    robot_pose: Tuple[float, float]
    object_pose: Tuple[float, float]
    goal_pose: Tuple[float, float]
    obstacles: List[Tuple[float, float, float]]  # x, y, radius

def plan_path(model: WorldModel, target: Tuple[float, float]) -> List[Tuple[float, float]]:
    """Placeholder for A*, RRT*, or another planner over the model."""
    return [model.robot_pose, target]

def deliberative_cycle(sense, actuate):
    model = sense()                                  # Sense + update model
    to_object = plan_path(model, model.object_pose)  # Plan phase 1
    to_goal = plan_path(model, model.goal_pose)      # Plan phase 2
    plan = to_object + to_goal
    for waypoint in plan:                            # Act (open loop w.r.t. new sensing)
        actuate(waypoint)
```

The executor here does not consult new sensor data during execution, which illustrates why pure SPA is fragile in dynamic settings.

### Reactive Architectures

#### Concept

Reactive control removes or minimizes the world model and couples perception directly to action. It is associated with Rodney Brooks and the **subsumption architecture**, which argued that complex behavior can be built from layers of simple, concurrently running behaviors. Other reactive approaches include **motor schemas**, **potential fields**, and **behavior-based robotics** more broadly.

```mermaid
flowchart LR
    SENS[Sensors] --> B1[Behavior: Avoid Obstacle]
    SENS --> B2[Behavior: Wander]
    SENS --> B3[Behavior: Seek Goal]
    B1 --> ARB[Arbitration]
    B2 --> ARB
    B3 --> ARB
    ARB --> ACT[Actuators]
```

#### Subsumption Architecture

Behaviors are organized in layers of competence. Higher layers can **subsume** (override) lower layers by suppressing their inputs or inhibiting their outputs, while lower layers continue to function on their own.

| Layer | Competence |
| --- | --- |
| 0 | Avoid collisions |
| 1 | Wander |
| 2 | Explore |
| 3 | Build a map and navigate toward goals |

Each layer is implemented as a network of augmented finite state machines communicating by simple message wires, and layers have no shared global model.

#### Arbitration Strategies

| Strategy | Description | Example |
| --- | --- | --- |
| **Priority-based (subsumption)** | Higher-priority behavior overrides lower ones | Emergency stop overrides navigation |
| **Vector summation (motor schemas)** | Weighted sum of behavior output vectors | Attraction to goal plus repulsion from obstacles |
| **Voting** | Each behavior votes on candidate actions | Distributed Architecture for Mobile Navigation (DAMN) |
| **Winner-take-all / action selection** | One behavior selected by activation level | Activation-based selection networks |

#### Strengths

- Very low latency, since there is no planning bottleneck.
- Robust to sensor noise and environmental change when behaviors are well designed.
- Modular and incrementally extensible: add a behavior without redesigning the system.
- Low computational requirements, suitable for embedded controllers.

#### Weaknesses

- No foresight: cannot reason about goals beyond the immediate stimulus.
- Susceptible to **local minima** and oscillation.
- Difficult to predict emergent behavior when many behaviors interact.
- Hard to verify against high-level task specifications.
- Poor fit for tasks requiring sequencing or explicit memory.

#### Example: Priority-Based Reactive Controller

```python
import math

def avoid_obstacle(sensors):
    """Highest priority: stop turning away from close obstacles."""
    if sensors["front_range_m"] < 0.4:
        return {"v": 0.0, "omega": 1.0}   # rotate in place
    return None

def seek_goal(sensors):
    """Steer toward the goal bearing."""
    bearing = sensors["goal_bearing_rad"]
    return {"v": 0.5, "omega": 1.5 * bearing}

def wander(sensors):
    """Fallback behavior."""
    return {"v": 0.3, "omega": 0.0}

BEHAVIORS = [avoid_obstacle, seek_goal, wander]  # ordered by priority

def reactive_step(sensors):
    for behavior in BEHAVIORS:
        command = behavior(sensors)
        if command is not None:
            return command
    return {"v": 0.0, "omega": 0.0}
```

**Example: Vector-Summation (Potential Field) Behavior**

```python
import numpy as np

def potential_field_command(robot, goal, obstacles, k_att=1.0, k_rep=0.5, influence=1.0):
    robot = np.asarray(robot, dtype=float)
    goal = np.asarray(goal, dtype=float)

    force = k_att * (goal - robot)                      # attractive component

    for obs in obstacles:
        diff = robot - np.asarray(obs, dtype=float)
        dist = np.linalg.norm(diff)
        if 1e-6 < dist < influence:
            magnitude = k_rep * (1.0 / dist - 1.0 / influence) / dist**2
            force += magnitude * (diff / dist)          # repulsive component

    return force  # direction and magnitude to drive the robot
```

Potential-field methods are known to suffer from local minima and oscillation in narrow passages; the gain values above are illustrative and must be tuned per platform.

### Hybrid Architectures

#### Concept

Hybrid architectures combine deliberation for long-horizon reasoning with reactivity for fast response. The dominant pattern is the **three-layer architecture** (often abbreviated 3T), popularized in systems such as Gat's ATLANTIS and Bonasso's 3T.

```mermaid
flowchart TD
    subgraph DELIB[Deliberative Layer - Planner]
        PLAN[Task and Mission Planning]
        WM[World Model]
    end
    subgraph SEQ[Sequencing Layer - Executive]
        EXEC[Plan Sequencer and Monitor]
        SKILLS[Skill Selection and Activation]
    end
    subgraph REACT[Reactive Layer - Controller]
        BEH[Behaviors and Control Loops]
    end
    PLAN --> EXEC
    WM --> PLAN
    EXEC --> SKILLS
    SKILLS --> BEH
    BEH --> ACT[Actuators]
    SENS[Sensors] --> BEH
    SENS --> WM
    EXEC -. failure and replan request .-> PLAN
    BEH -. status events .-> EXEC
```

#### The Three Layers

| Layer | Also called | Time scale | Responsibility |
| --- | --- | --- | --- |
| **Deliberative** | Planner, mission layer | Seconds to minutes or longer | Goal reasoning, task and route planning, resource allocation |
| **Sequencing** | Executive, middle layer | Sub-second to seconds | Convert plan steps into behavior activations, monitor progress, handle contingencies |
| **Reactive** | Skill layer, controller | Milliseconds | Tight sensing-to-actuation loops, reflexes, closed-loop control |

The **sequencer** is the critical piece: it decides *when* to run which reactive skills, detects completion or failure, and requests replanning only when necessary.

#### Common Hybrid Variants

| Variant | Idea |
| --- | --- |
| **Three-layer (3T, ATLANTIS)** | Controller, sequencer, deliberator as described above |
| **Planner-guided reactive** | Planner produces subgoals or waypoints; reactive layer handles local navigation |
| **Reactive-guided with deliberative assist** | Reactive control is primary; planner is consulted when the robot is stuck |
| **Hierarchical / layered planning** | Multiple planning layers at different abstraction levels (for example, NASREM) |
| **Behavior-tree based executive** | A behavior tree serves as the sequencing layer coordinating skills |
| **Hierarchical task networks (HTN)** | The deliberative layer decomposes tasks hierarchically and hands primitives to the executive |

#### Strengths

- Balances foresight with responsiveness.
- Isolates fast safety-critical behavior from slow, variable-latency planning.
- Scales to complex missions through abstraction and modularity.
- Allows independent development, testing, and replacement of each layer.

#### Weaknesses

- Greater architectural complexity and integration effort.
- Interfaces between layers (and their abstractions) are hard to design well.
- Inconsistent world representations across layers can cause faulty decisions.
- Debugging failures that span layers can be difficult.

#### Example: Three-Layer Skeleton

```python
import threading
import time
from queue import Queue, Empty

class ReactiveLayer:
    """Fast loop: runs the active skill and always enforces safety."""
    def __init__(self, get_sensors, send_command):
        self.get_sensors = get_sensors
        self.send_command = send_command
        self.active_skill = None
        self.events = Queue()

    def set_skill(self, skill):
        self.active_skill = skill

    def step(self):
        sensors = self.get_sensors()
        if sensors["front_range_m"] < 0.3:                      # reflex overrides everything
            self.send_command({"v": 0.0, "omega": 0.0})
            self.events.put("BLOCKED")
            return
        if self.active_skill:
            command, done = self.active_skill(sensors)
            self.send_command(command)
            if done:
                self.events.put("SKILL_DONE")

class Sequencer:
    """Medium loop: steps through plan actions, reacts to events."""
    def __init__(self, reactive, skill_library, request_replan):
        self.reactive = reactive
        self.skill_library = skill_library
        self.request_replan = request_replan
        self.plan = []

    def load_plan(self, plan):
        self.plan = list(plan)
        self._start_next()

    def _start_next(self):
        if self.plan:
            action = self.plan.pop(0)
            self.reactive.set_skill(self.skill_library[action])
        else:
            self.reactive.set_skill(None)

    def tick(self):
        try:
            event = self.reactive.events.get_nowait()
        except Empty:
            return
        if event == "SKILL_DONE":
            self._start_next()
        elif event == "BLOCKED":
            self.request_replan()                               # escalate to planner

class Deliberator:
    """Slow loop: produces plans from the world model."""
    def make_plan(self, world_model, goal):
        # Placeholder for PDDL, HTN, or graph-search planning
        return ["goto_shelf", "grasp_item", "goto_dock", "release_item"]
```

In a real system, the three loops would run at different rates (for example, 100 Hz to 1 kHz, 10 Hz, and event-driven or 1 Hz), often in separate threads, processes, or nodes. Rates here are illustrative.

### Behavior Trees and State Machines as Executives

Modern hybrid systems frequently implement the sequencing layer with **finite state machines (FSMs)** or **behavior trees (BTs)**.

| Aspect | FSM | Behavior Tree |
| --- | --- | --- |
| Structure | Graph of states and transitions | Tree of control-flow and leaf nodes |
| Reactivity | Transitions must be enumerated | Re-evaluated from the root each tick |
| Modularity | Transition count can grow quickly | Subtrees are reusable and composable |
| Typical tools | SMACH, FlexBE | BehaviorTree.CPP, py_trees, Nav2 |

**Example: Behavior Tree Structure (text notation)**

```plaintext
Sequence "DeliverItem"
├── Action: GoToShelf
├── Fallback "AcquireItem"
│   ├── Action: GraspItem
│   └── Sequence "RecoverGrasp"
│       ├── Action: Reposition
│       └── Action: GraspItem
├── Action: GoToDock
└── Action: ReleaseItem
```

A **Sequence** node succeeds only if all children succeed in order; a **Fallback** (selector) node tries children until one succeeds. This gives recovery behavior without explicit transition wiring.

### Comparative Analysis

| Criterion | Deliberative | Reactive | Hybrid |
| --- | --- | --- | --- |
| **World model** | Rich, explicit, central | Minimal or none | Layered, at different abstraction levels |
| **Response latency** | High (planning-bound) | Very low | Low for reflexes, higher for plan changes |
| **Foresight / optimality** | Strong | Weak | Strong at planner level |
| **Robustness to dynamic change** | Weak without replanning | Strong | Strong |
| **Predictability** | High | Low to moderate (emergent behavior) | Moderate |
| **Verification** | Plans can be checked against a model | Difficult | Layered verification possible |
| **Compute demand** | High | Low | Moderate to high |
| **Design complexity** | Moderate | Low per behavior, high in aggregate | High |
| **Failure mode** | Acting on outdated plans | Getting trapped or oscillating | Layer inconsistency or interface mismatch |
| **Typical fit** | Structured, static, well-modeled settings | Fast, unstructured, dynamic settings | Most autonomous field and service robots |

### Selecting an Architecture

```mermaid
flowchart TD
    Q1{Is the environment structured and mostly static?}
    Q1 -- Yes --> Q2{Are tasks long-horizon or multi-step?}
    Q1 -- No --> Q3{Are tasks purely short-horizon and local?}
    Q2 -- Yes --> D[Deliberative, possibly with light replanning]
    Q2 -- No --> R1[Simple scripted or reactive control]
    Q3 -- Yes --> R2[Reactive or behavior-based]
    Q3 -- No --> H[Hybrid three-layer architecture]
```

Practical considerations beyond this decision flow include real-time guarantees, functional safety requirements, available compute, team expertise, and the need to explain or certify behavior.

### Robotics Examples

| System | Architecture Fit | Rationale |
| --- | --- | --- |
| Fixed industrial arm in a cell | Deliberative or scripted with reactive safety | Environment is controlled; motion planning offline or online |
| Robot vacuum | Primarily reactive with light mapping | Local obstacle response dominates; coverage planning is modest |
| Warehouse AMR fleet | Hybrid | Fleet-level planning plus on-robot local avoidance and safety stop |
| Autonomous vehicle | Hybrid (route, behavior, motion planning, control) | Strict layering across time scales |
| Legged robot | Hybrid with strong reactive layer | Balance and gait control are reflexive; footstep planning is deliberative |
| Space or planetary rover | Hybrid | Long communication delay favors onboard executive with reactive hazard handling |

### Mapping to ROS 2 Concepts

The paradigms map naturally onto common ROS 2 structures, though ROS 2 does not enforce any of them.

| Layer | Common ROS 2 Realization |
| --- | --- |
| Deliberative | Mission planner nodes, task planners, Nav2 global planner, map and costmap servers |
| Sequencing | Behavior tree executive (Nav2 BT Navigator), state machine nodes, action clients |
| Reactive | Local controller (Nav2 controller server), `ros2_control` controllers, collision monitor, safety nodes |

**Example: Layered Action Interface (conceptual)**

```plaintext
Mission Planner  --(NavigateToPose action goal)-->  BT Navigator (sequencer)
BT Navigator     --(ComputePathToPose action)--->   Planner Server (deliberative)
BT Navigator     --(FollowPath action)--------->    Controller Server (reactive)
Controller       --(cmd_vel)-------------------->   Base driver
Collision Monitor --(cmd_vel override)---------->   Base driver (reflex layer)
```

Exact package names, action names, and behavior depend on the ROS 2 distribution and Nav2 version in use.

### Design Guidelines for Hybrid Systems

1. **Keep safety in the fastest, simplest layer.** Reflexes such as emergency stop should not depend on planners, networks, or non-real-time components.
2. **Define clean abstractions between layers.** The planner should reason about symbolic or coarse actions; the reactive layer should handle continuous control.
3. **Use events and status, not shared mutable state.** Layers communicate through goals, feedback, and results (for example, actions) to limit coupling.
4. **Bound planner latency.** Provide anytime planners or timeouts, and let the executive continue safely if no new plan arrives.
5. **Plan for replanning.** Treat plan failure as normal; define escalation paths from reactive to sequencing to deliberative.
6. **Manage world-model consistency.** Timestamp data, define ownership of each model, and handle staleness explicitly.
7. **Test each layer independently, then together.** Use unit tests, simulation, and hardware-in-the-loop tests, including fault injection across layer boundaries.
8. **Instrument time scales.** Track loop rates, deadline misses, and planning latency as observable metrics.

### Common Pitfalls

**Key Points**

- **Planner in the control loop:** running slow planning inside a real-time loop causes deadline misses.
- **Reactive oscillation:** poorly tuned competing behaviors cause dithering near obstacles.
- **Local-minimum entrapment:** purely reactive navigation stalls in concave obstacles; add a deliberative or recovery mechanism.
- **Stale models:** executing plans built on outdated maps or object poses.
- **Leaky abstractions:** the planner assumes capabilities the skill layer cannot deliver reliably.
- **Hidden coupling between layers:** layers sharing internal state make independent change and testing difficult.
- **Over-engineering:** using a full three-layer stack for a task that a simple state machine can handle.
- **Missing recovery behaviors:** no defined response when a skill fails or times out.

### Worked Example: Hybrid Navigation with Recovery

**Scenario:** A mobile robot must travel to a goal in a building with moving people.

**Layer responsibilities:**

| Layer | Behavior |
| --- | --- |
| Deliberative | Computes a global route through the map to the goal |
| Sequencing | Executes route segments, monitors progress, triggers recovery or replanning |
| Reactive | Follows the local path, avoids nearby obstacles, stops on imminent collision |

```mermaid
stateDiagram-v2
    [*] --> PlanGlobalRoute
    PlanGlobalRoute --> FollowRoute: route found
    PlanGlobalRoute --> Fail: no route
    FollowRoute --> Arrived: goal reached
    FollowRoute --> Recover: blocked or no progress
    Recover --> FollowRoute: recovery succeeded
    Recover --> PlanGlobalRoute: replan needed
    Recover --> Fail: retries exhausted
    Arrived --> [*]
    Fail --> [*]
```

**Example: Sequencer with Escalating Recovery**

```python
from enum import Enum, auto

class State(Enum):
    PLAN = auto()
    FOLLOW = auto()
    RECOVER = auto()
    DONE = auto()
    FAILED = auto()

class NavigationExecutive:
    MAX_RECOVERIES = 3

    def __init__(self, planner, follower):
        self.planner = planner
        self.follower = follower
        self.state = State.PLAN
        self.route = None
        self.recoveries = 0

    def tick(self, goal):
        if self.state is State.PLAN:
            self.route = self.planner.plan(goal)
            self.state = State.FOLLOW if self.route else State.FAILED

        elif self.state is State.FOLLOW:
            status = self.follower.follow(self.route)   # reactive layer does the work
            if status == "ARRIVED":
                self.state = State.DONE
            elif status in ("BLOCKED", "NO_PROGRESS"):
                self.state = State.RECOVER

        elif self.state is State.RECOVER:
            self.recoveries += 1
            if self.recoveries > self.MAX_RECOVERIES:
                self.state = State.FAILED
            elif self.recoveries == 1:
                self.follower.clear_local_state()       # cheap local recovery
                self.state = State.FOLLOW
            else:
                self.state = State.PLAN                 # escalate: replan globally

        return self.state
```

**Output** (representative trace when a person blocks the route twice):



```
PLAN -> FOLLOW -> RECOVER -> FOLLOW -> RECOVER -> PLAN -> FOLLOW -> DONE
```

The trace demonstrates escalation: the first block triggers a cheap local recovery, the second triggers global replanning, and the goal is then reached. Actual sequences depend on the environment, sensor data, and the planner and follower implementations.

### Historical and Related Architectures

| Architecture | Paradigm | Notes |
| --- | --- | --- |
| **Shakey / STRIPS** | Deliberative | Early symbolic planning robot |
| **Subsumption (Brooks)** | Reactive | Layered competence with suppression and inhibition |
| **Motor schemas (Arkin)** | Reactive | Vector-summed perceptual and motor schemas |
| **AuRA (Arkin)** | Hybrid | Deliberative planner plus schema-based reactive execution |
| **ATLANTIS (Gat)** | Hybrid | Controller, sequencer, deliberator |
| **3T (Bonasso et al.)** | Hybrid | Skills, sequencing (RAPs), planning |
| **NASREM** | Hierarchical | Multi-level sensory-processing, world-modeling, task-decomposition hierarchy |
| **CLARAty** | Hybrid | Functional and decision layers for planetary rovers |
| **BDI agents** | Deliberative agent model | Beliefs, desires, intentions as a reasoning framework |

Details of individual systems vary across publications and implementations.

### Conclusion

Reactive, deliberative, and hybrid control architectures represent three points on a spectrum between fast, model-free responsiveness and slow, model-based foresight. Pure deliberative designs offer optimality and explainability but struggle with dynamic uncertainty; pure reactive designs offer robustness and speed but lack foresight and can stall in local minima. Hybrid three-layer architectures, which separate planning, sequencing, and reactive control by time scale, are the practical default for most modern autonomous robots. Success depends less on choosing a label than on defining clean layer interfaces, keeping safety in the fastest loop, bounding planner latency, and designing explicit recovery paths.

**Related Topics**

- Subsumption Architecture and Behavior-Based Robotics
- Behavior Trees and Hierarchical Finite State Machines
- Task and Motion Planning (PDDL, HTN, Sampling-Based Planners)
- Sense-Plan-Act Pipelines and World Model Management
- ROS 2 Nav2 Architecture and Behavior Tree Navigator
- Safety Controllers and Runtime Monitoring Patterns
- Real-Time Scheduling and Deadline Management for Control Loops
- Fault Detection, Recovery, and Graceful Degradation Patterns
- Simulation-Based Testing of Layered Control Architectures
- Learning-Based Components within Hybrid Architectures