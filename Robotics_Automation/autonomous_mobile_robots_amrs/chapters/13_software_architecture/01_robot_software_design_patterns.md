## Robot Software Design Patterns


### Overview

Robot software design patterns are reusable solutions to recurring structural and behavioral problems in the software of Autonomous Mobile Robots (AMRs). They combine classical object-oriented and distributed-systems patterns (observer, state machine, strategy, publish/subscribe) with patterns specific to robotics: sense-plan-act loops, layered control, behavior arbitration, hardware abstraction, and real-time-safe data flow.

AMR software must fuse noisy, asynchronous sensor data, run computation at multiple time scales (milliseconds for motor control, seconds for planning), tolerate partial failure, and stay maintainable across hardware variants. Patterns provide a shared vocabulary and proven structures that address these constraints.

**Key Points**

- Patterns fall into several families: architectural (how the whole system is organized), behavioral (how decisions and modes are represented), structural (how components are decoupled), communication (how data flows), and robustness (how failures are contained).
- Robotics adds concerns that ordinary application patterns ignore: real-time deadlines, sensor timing and time stamps, coordinate frame consistency, and physical safety.
- Patterns trade flexibility for complexity; apply them where the problem calls for them rather than by default.
- Framework specifics (ROS 2 concepts such as nodes, topics, services, actions, lifecycle nodes) are used below as concrete examples. Behavior may vary by framework, version, and configuration.

### Pattern Families

```mermaid
flowchart TD
    A[Robot software design patterns] --> B[Architectural]
    A --> C[Behavioral / decision]
    A --> D[Structural / decoupling]
    A --> E[Communication]
    A --> F[Robustness and safety]
    B --> B1[Sense-Plan-Act]
    B --> B2[Layered / three-tier]
    B --> B3[Subsumption]
    B --> B4[Component-based]
    C --> C1[Finite State Machine]
    C --> C2[Behavior Tree]
    C --> C3[Behavior arbitration]
    D --> D1[Hardware Abstraction Layer]
    D --> D2[Plugin / Strategy]
    D --> D3[Adapter / Facade]
    E --> E1[Publish-Subscribe]
    E --> E2[Request-Response]
    E --> E3[Action / Goal-Feedback-Result]
    F --> F1[Watchdog and Heartbeat]
    F --> F2[Lifecycle management]
    F --> F3[Safety supervisor]
```

### Architectural Patterns

#### Sense-Plan-Act (Deliberative)

The robot repeatedly senses the world, builds a model, plans using the model, and executes the plan.

- **Strengths**: clear separation of perception, planning, and control; supports optimal planning.
- **Weaknesses**: latency from the full loop makes it slow to react in dynamic scenes; depends on an accurate world model.
- **Use**: global route planning, mission planning, task allocation.

#### Reactive (Sense-Act)

Sensor inputs map directly to actions with little or no world model. Examples: bump-and-turn, wall following, potential-field avoidance.

- **Strengths**: fast, robust to model error, simple.
- **Weaknesses**: no long-term goal reasoning; susceptible to local minima.

#### Subsumption Architecture

Introduced by Brooks, it organizes behaviors in layers of competence, where higher layers can suppress (override) the outputs or inhibit the inputs of lower layers. Lower layers (avoid obstacles) keep running independently of higher layers (explore, map).

- **Strengths**: incremental development, robustness (lower layers keep the robot safe when higher layers fail).
- **Weaknesses**: hard to scale and reason about as interactions grow; behaviors are tightly coupled through suppression wiring.

#### Three-Layer (Hybrid Deliberative/Reactive) Architecture

Combines the two approaches with distinct time scales:

| Layer | Role | Typical time scale | AMR examples |
| --- | --- | --- | --- |
| Controller (reactive) | Tight sensor-actuator loops | 1 to 100 ms | Velocity control, obstacle avoidance, motor drivers |
| Sequencer (executive) | Selects and monitors behaviors, handles contingencies | 100 ms to seconds | Behavior tree, state machine, docking sequence |
| Deliberator (planner) | Long-horizon reasoning | Seconds to minutes | Route planning, task scheduling, fleet coordination |

```mermaid
flowchart TD
    D[Deliberator: mission and route planning] --> S[Sequencer: behavior tree / state machine]
    S --> C[Controller: local planner, velocity control, safety]
    C --> HW[Hardware: sensors and actuators]
    HW --> C
    C --> S
    S --> D
```

The three-layer pattern is the most common structure in deployed AMRs, and ROS 2 Navigation2 loosely follows it (planner server, controller server, behavior tree navigator).

#### Component-Based Architecture

The system is decomposed into independently deployable components with well-defined interfaces (ports and connectors). ROS nodes, OROCOS components, and SmartSoft components are examples.

- **Strengths**: reuse, independent testing, replaceability, distributed deployment.
- **Weaknesses**: interface design effort; serialization and middleware overhead between components.

#### Blackboard

Components read and write a shared data store (the blackboard) rather than communicating pairwise. Behavior trees use a blackboard for shared variables.

- **Strengths**: loose coupling between producers and consumers.
- **Weaknesses**: hidden dependencies, concurrency hazards, and potential for the blackboard to become a global-state dumping ground.

### Behavioral and Decision Patterns

#### Finite State Machine (FSM)

An FSM has a finite set of states, transitions triggered by events, and actions on entry, exit, or during states. It suits linear or small mode-based logic.

$$M = (S, \Sigma, \delta, s_0, F), \qquad \delta : S \times \Sigma \rightarrow S$$

where $S$ is the state set, $\Sigma$ the event alphabet, $\delta$ the transition function, $s_0$ the initial state, and $F$ the set of terminal states.

**Example**

```python
from enum import Enum, auto

class State(Enum):
    IDLE = auto()
    NAVIGATING = auto()
    DOCKING = auto()
    CHARGING = auto()
    ERROR = auto()

class Event(Enum):
    GOAL = auto()
    ARRIVED = auto()
    DOCKED = auto()
    BATTERY_FULL = auto()
    FAULT = auto()
    RESET = auto()

TRANSITIONS = {
    (State.IDLE, Event.GOAL): State.NAVIGATING,
    (State.NAVIGATING, Event.ARRIVED): State.DOCKING,
    (State.DOCKING, Event.DOCKED): State.CHARGING,
    (State.CHARGING, Event.BATTERY_FULL): State.IDLE,
    (State.ERROR, Event.RESET): State.IDLE,
}

class AmrFsm:
    def __init__(self):
        self.state = State.IDLE

    def handle(self, event):
        if event is Event.FAULT:                  # global transition from any state
            self.state = State.ERROR
            return self.state
        nxt = TRANSITIONS.get((self.state, event))
        if nxt is None:
            print(f"ignored {event.name} in {self.state.name}")
        else:
            self.state = nxt
        return self.state

fsm = AmrFsm()
for e in [Event.GOAL, Event.ARRIVED, Event.DOCKED, Event.BATTERY_FULL]:
    print(e.name, "->", fsm.handle(e).name)
```

**Output**

```text
GOAL -> NAVIGATING
ARRIVED -> DOCKING
DOCKED -> CHARGING
BATTERY_FULL -> IDLE
```

**Variants**: hierarchical state machines (statecharts) add nested states and shared transitions, reducing transition explosion; SMACC and YASMIN are robotics libraries built around state machines. [Unverified] Library maturity and supported ROS 2 distributions vary; check current repositories.

**Limitation**: as the number of states and cross-cutting transitions grows, flat FSMs become hard to maintain (state explosion).

#### Behavior Tree (BT)

A behavior tree is a rooted tree that is evaluated ("ticked") periodically from the root. Nodes return `SUCCESS`, `FAILURE`, or `RUNNING`.

| Node type | Semantics |
| --- | --- |
| Sequence | Ticks children in order; fails on the first failure, succeeds if all succeed |
| Fallback (Selector) | Ticks children in order; succeeds on the first success, fails if all fail |
| Parallel | Ticks children concurrently with a success/failure policy |
| Decorator | Modifies one child (Retry, Timeout, Inverter, RateController) |
| Condition | Evaluates a boolean check without side effects |
| Action | Performs work, may return `RUNNING` |

```mermaid
flowchart TD
    R[Root: Fallback] --> S1[Sequence: Deliver item]
    R --> S2[Sequence: Recover]
    S1 --> C1[Condition: battery OK]
    S1 --> A1[Action: NavigateToPickup]
    S1 --> A2[Action: Load]
    S1 --> A3[Action: NavigateToDrop]
    S2 --> A4[Action: ClearCostmap]
    S2 --> A5[Action: Retry navigation]
    S2 --> A6[Action: Request assistance]
```

- **Strengths**: modular and reusable subtrees, explicit failure handling, readable structure, easy to extend without rewiring transitions.
- **Weaknesses**: reactive semantics require care (nodes re-evaluated each tick; conditions with side effects cause bugs); debugging needs visualization tools.
- **Frameworks**: BehaviorTree.CPP (used by Navigation2), py_trees. [Unverified] Confirm current versions and APIs against upstream documentation.

**FSM versus BT**:

| Aspect | FSM | Behavior Tree |
| --- | --- | --- |
| Modularity | Low to moderate | High (subtrees reusable) |
| Reactivity | Event-driven | Re-evaluated every tick |
| Scaling | State explosion | Grows more linearly |
| Best for | Mode management, protocols | Task execution with fallbacks and recovery |

#### Behavior Arbitration and Coordination

When multiple behaviors propose commands simultaneously, an arbiter resolves them:

- **Priority-based (subsumption style)**: the highest-priority active behavior wins. Simple and predictable.
- **Voting**: behaviors vote over candidate actions, and the highest weighted total wins (as in DAMN-style architectures).
- **Command fusion / vector summation**: outputs are combined (potential-field summation), which can yield compromise commands that satisfy none of the behaviors.
- **Command filtering (safety gating)**: a downstream filter clamps or vetoes commands, for example a velocity multiplexer with priorities (`twist_mux`) where the emergency-stop input has the highest priority.

#### Planner-Executor with Recovery (Escalation Ladder)

On failure, escalate through progressively costlier recovery actions: retry, clear costmap, back up, rotate in place, replan globally, request human help. This pattern is expressible as a BT fallback node or as an FSM error hierarchy.

### Structural and Decoupling Patterns

#### Hardware Abstraction Layer (HAL)

A HAL hides device-specific details behind a stable interface so that application logic is independent of the exact sensor or motor driver.

**Example**

```python
from abc import ABC, abstractmethod
from dataclasses import dataclass

@dataclass
class ScanData:
    stamp: float
    ranges: list
    angle_min: float
    angle_increment: float

class RangeSensor(ABC):
    @abstractmethod
    def read(self) -> ScanData: ...

class VendorALidar(RangeSensor):
    def read(self) -> ScanData:
        raw = self._vendor_a_driver_call()        # vendor-specific
        return ScanData(raw.t, raw.dist, raw.a0, raw.da)

class SimLidar(RangeSensor):
    def read(self) -> ScanData:
        return ScanData(0.0, [5.0] * 360, -3.14159, 0.0174533)

class ObstacleDetector:
    def __init__(self, sensor: RangeSensor):
        self.sensor = sensor                       # dependency injection
    def nearest(self):
        return min(self.sensor.read().ranges)
```

In ROS, `ros2_control` provides a hardware interface abstraction for actuators and sensors, and standard message types (`sensor_msgs/LaserScan`) act as an interface contract.

#### Strategy and Plugin Pattern

Interchangeable algorithms behind a common interface, selected at configuration time. Navigation2 uses plugins for planners, controllers, costmap layers, and recovery behaviors, loaded through `pluginlib`. This allows swapping a global planner (for example a grid-based A* variant versus a lattice planner) through configuration files without recompilation of the surrounding system.

#### Adapter and Facade

- **Adapter**: translates a vendor or legacy API into the interface the system expects (for example, a fleet adapter connecting a proprietary robot API to a common fleet interface).
- **Facade**: presents a simplified interface over a complex subsystem (a single `navigate_to(pose)` call hiding planner, controller, and recovery orchestration).

#### Layered Costmap (Composite of Layers)

Static map, obstacle, inflation, and social layers each update a shared grid, and a master grid combines them. This is an application of the composite/pipeline pattern where each layer is independently replaceable.

#### Dependency Injection and Inversion of Control

Components receive collaborators (sensors, clocks, publishers) from outside rather than constructing them. This makes unit testing with mocks and simulated hardware straightforward and is a prerequisite for hardware-in-the-loop and simulation testing.

### Communication Patterns

| Pattern | Semantics | ROS 2 mechanism | Typical use |
| --- | --- | --- | --- |
| Publish-Subscribe | Decoupled, many-to-many streaming | Topics | Sensor data, odometry, state |
| Request-Response | Synchronous or asynchronous call | Services | Configuration queries, map save |
| Action (Goal-Feedback-Result) | Long-running, cancellable, with progress | Actions | Navigation, docking, manipulation |
| Parameter server | Named, typed runtime configuration | Parameters | Tuning, mode flags |
| Event / Signal | One-time notifications | Topics with latched (transient-local) QoS | Mode changes, alarms |
| Data-flow pipeline | Chained transformations | Composable nodes, intra-process comms | Perception pipelines |

#### Publish-Subscribe and the Observer Pattern

Publishers do not know their subscribers. This decouples perception from consumers and supports adding logging, visualization, or a second consumer without modifying the publisher. Design cautions: unbounded queues cause latency build-up, so use `KEEP_LAST` with small depth for state data and tune QoS (reliability and durability) per data class.

#### Action Pattern

Long-running tasks expose three interfaces: send goal (with acceptance or rejection), stream feedback, and return a result, plus cancel. Clients can preempt the goal, which is essential for AMR navigation where goals change dynamically.

#### Transform (Frame) Tree

A tree of coordinate frames (`map`, `odom`, `base_link`, sensor frames) with time-buffered transforms (`tf2` in ROS). The pattern separates global drift-corrected pose (`map` to `odom`) from smooth local odometry (`odom` to `base_link`), so local controllers use continuous odometry while localization corrects global error without discontinuities.

$${}^{map}T_{base} = {}^{map}T_{odom} \cdot {}^{odom}T_{base}$$

#### Sensor Fusion Pipeline / Filter Chain

Raw data passes through a sequence of stages (deskew, downsample, filter, transform, fuse). Each stage has a well-defined input and output type and timestamp semantics, which makes stages testable and reorderable.

#### Zero-Copy and Intra-Process Communication

Components in the same process share pointers instead of serializing messages, which reduces latency and CPU for large payloads (images, point clouds). Composable nodes in ROS 2 support this. [Unverified] The exact zero-copy guarantees depend on the middleware, message type, and QoS configuration.

### Lifecycle and Configuration Patterns

#### Managed (Lifecycle) Components

Components follow an explicit lifecycle so the system can bring them up and down in a controlled order.

```mermaid
stateDiagram-v2
    [*] --> Unconfigured
    Unconfigured --> Inactive: configure
    Inactive --> Active: activate
    Active --> Inactive: deactivate
    Inactive --> Unconfigured: cleanup
    Active --> Finalized: shutdown
    Inactive --> Finalized: shutdown
    Unconfigured --> Finalized: shutdown
    Active --> ErrorProcessing: error
    ErrorProcessing --> Unconfigured: recovered
```

- `configure` allocates resources and reads parameters.
- `activate` starts publishing and processing.
- `deactivate` stops processing but keeps resources.
- A lifecycle manager orchestrates ordered startup and shutdown across many components and can restart a failed subsystem.

#### Externalized Configuration

Parameters live in YAML or a configuration service rather than in code. Recommended practices: schema validation at load time, per-robot overlays on fleet-wide defaults, dynamic reconfiguration only for parameters that are safe to change at runtime, and versioned configs tied to software releases.

#### Feature Flags and Mode Switching

Capabilities (for example, an experimental planner) are toggled at runtime or by configuration, enabling staged rollouts and rollback without redeployment.

### Robustness and Safety Patterns

#### Watchdog and Heartbeat

A watchdog expects periodic proof of liveness and triggers a defined safe reaction when the proof stops.

$$t_{now} - t_{last\_heartbeat} > T_{timeout} \;\Rightarrow\; \text{trigger safe state}$$

**Example**

```python
import time

class Watchdog:
    def __init__(self, timeout_s, on_timeout):
        self.timeout = timeout_s
        self.on_timeout = on_timeout
        self.last = time.monotonic()
        self.tripped = False

    def kick(self):
        self.last = time.monotonic()
        self.tripped = False

    def check(self):
        if not self.tripped and time.monotonic() - self.last > self.timeout:
            self.tripped = True
            self.on_timeout()

# Stop the base if the velocity command stream stalls for more than 0.5 s
def stop_robot():
    print("cmd_vel timeout -> publishing zero velocity")

wd = Watchdog(0.5, stop_robot)
wd.kick()
time.sleep(0.6)
wd.check()
```

**Output**

```text
cmd_vel timeout -> publishing zero velocity
```

Use a monotonic clock for timeouts so wall-clock adjustments (NTP steps) do not trigger or mask a timeout.

#### Safety Supervisor and Command Gate

A supervisor sits between the navigation stack and the motor controllers, enforcing velocity, acceleration, and stopping-distance limits and honoring emergency stops. Design points:

- The supervisor should be simple, independently testable, and free of dependencies on complex planning code.
- Certified safety functions (safety-rated LiDAR protective fields, safety PLC, safe torque off) run on dedicated safety hardware; the software supervisor is a performance layer that cooperates with, but does not replace, certified functions. Regulatory requirements differ by region and application, so consult applicable standards (for example ISO 3691-4 for driverless industrial trucks and ISO 13849 for safety-related control systems) and a qualified safety engineer.

#### Circuit Breaker

After repeated failures of a dependency (a remote service, a sensor driver), the circuit breaker stops calling it for a cool-down period and uses a fallback instead of repeatedly blocking or failing.

#### Graceful Degradation

Define capability levels: full autonomy, reduced-speed autonomy (degraded localization), assisted or teleoperated mode, and safe stop. Each level lists required inputs (for example, "LiDAR localization confidence above threshold"), and the mode manager steps down when requirements are not met.

#### Redundancy and Voting

Redundant sensors or computations with voting or cross-checking (2-out-of-3 wheel odometry sources, dual LiDAR overlap check) detect faults. Diverse redundancy (different sensing principles) reduces common-cause failures.

#### Time-Stamped, Stale-Data-Aware Processing

Every message carries an acquisition timestamp. Consumers check age before use and reject data older than a bound, since acting on stale obstacle data is a common safety defect.

$$\text{age} = t_{now} - t_{stamp}, \qquad \text{reject if } \text{age} > T_{max}$$

#### Idempotent Commands and Sequence Numbers

Commands carry IDs so a repeated or reordered delivery does not cause repeated physical actions (the same "dock now" command applied twice).

### Real-Time and Concurrency Patterns

- **Separate real-time and non-real-time paths**: the control loop runs with fixed-priority scheduling (`SCHED_FIFO`, PREEMPT_RT Linux, or a microcontroller), while planning and perception run best-effort. Real-time code avoids dynamic allocation, blocking I/O, and unbounded locks.
- **Executor and callback-group design**: in ROS 2, single-threaded executors serialize callbacks (simple, no data races), while multi-threaded executors and callback groups allow parallelism but require thread-safe shared state.
- **Producer-consumer with bounded queues**: decouples sensor rate from processing rate; drop-oldest policies keep latency bounded.
- **Lock-free or double-buffered data exchange** (ring buffers, triple buffering) between real-time and non-real-time threads.
- **Actor model**: each component owns its state and communicates via messages, avoiding shared-memory locking.
- **Rate-decoupled loops**: fast inner control loops (100 Hz to 1 kHz) and slower outer loops (planning at 1 to 20 Hz), with the inner loop consuming the latest setpoint.

$$T_{loop} \geq \sum_{i} C_i, \qquad U = \sum_{i}\frac{C_i}{P_i} \le 1 \;\; \text{(EDF schedulability bound)}$$

where $C_i$ is the worst-case execution time and $P_i$ the period of task $i$. For fixed-priority rate-monotonic scheduling, the sufficient bound is $U \le n(2^{1/n} - 1)$.

### Perception and State Estimation Patterns

- **Pipes-and-filters**: sequential filters for point cloud processing.
- **Sensor abstraction with uncertainty**: every measurement carries covariance, enabling consistent fusion.
- **Estimator-as-a-service**: one component owns the pose estimate (EKF or factor graph) and publishes it; consumers never compute their own competing estimate.
- **Multi-hypothesis and confidence reporting**: localization publishes a confidence or covariance, which the mode manager uses for graceful degradation.
- **Map server with versioning**: maps are versioned artifacts with metadata (creation time, frame, resolution), loaded through a lifecycle-managed component, so map updates do not silently change behavior.

### Fleet and Integration Patterns

- **Gateway / anti-corruption layer**: a boundary component translates external protocols (fleet standards, warehouse management system APIs) into internal message types, preventing external data models from leaking into core logic.
- **Command Query Responsibility Segregation (CQRS)**: commands (orders, mode changes) and queries (state, telemetry) use separate paths, which suits robot-to-fleet interfaces.
- **Event sourcing and logging**: recording all commands and state transitions as an append-only log supports post-incident analysis and replay. Rosbag recording of inputs allows deterministic replay of perception and planning for debugging.
- **Leader election and leases** for shared resources (elevators, narrow corridors) so ownership expires if a robot fails. [Unverified] Specific lease durations and protocols are deployment-dependent.

### Testing Patterns

| Pattern | Purpose |
| --- | --- |
| Unit tests with mocks | Test logic against fake sensors and clocks (via dependency injection) |
| Simulation-in-the-loop | Run the full stack in Gazebo, Isaac Sim, or Webots |
| Hardware-in-the-loop | Real controllers with simulated environment |
| Record and replay | Deterministic reproduction from recorded sensor logs |
| Property-based and fuzz testing | Randomized inputs to message parsers and planners |
| Fault injection | Kill nodes, drop messages, corrupt sensor data, and verify safe behavior |
| Behavior-tree and state-machine tests | Assert on tick sequences and transitions |
| Regression scenario suites | Curated hard scenarios run in CI |

A controllable clock (simulated time) allows deterministic tests of timeouts and watchdogs, which is why components should take their time source as an injected dependency (ROS 2 `use_sim_time`).

### Anti-Patterns

| Anti-pattern | Problem | Remedy |
| --- | --- | --- |
| God node | One node handles perception, planning, and control | Decompose by responsibility and time scale |
| Global mutable state / blackboard abuse | Hidden coupling, race conditions | Explicit interfaces, scoped blackboards |
| Blocking calls in callbacks | Starves the executor, delays control | Use async APIs, separate callback groups or threads |
| Unbounded queues | Latency grows silently, stale commands are executed | Bounded queues, drop-oldest, message age checks |
| Hard-coded frames, topics, and constants | Poor reuse across robots | Parameters, remapping, namespaces |
| Ignoring timestamps | Fusion errors, stale-data hazards | Always propagate and validate stamps |
| Safety logic buried in the planner | Cannot be verified independently | Isolated supervisor and certified hardware |
| Reinventing message types | Interoperability loss | Prefer standard message definitions |
| Polling everywhere | Wasted CPU, added latency | Event-driven subscriptions |
| Flat FSM with many cross-cutting transitions | State explosion | Hierarchical FSM or behavior tree |
| Tuning by editing code | No traceability | Versioned configuration |

### Choosing Patterns: Decision Guide

| Need | Suggested pattern |
| --- | --- |
| Fast obstacle reaction independent of planner | Reactive controller layer with priority arbitration |
| Mode logic (idle, navigate, charge, error) | (Hierarchical) state machine |
| Task execution with retries and fallbacks | Behavior tree |
| Swap planners per site | Plugin/strategy with configuration |
| Support multiple LiDAR vendors | HAL with standard message interface |
| Long-running, cancellable tasks | Action pattern |
| Ordered bring-up and restart of subsystems | Lifecycle management |
| Prevent runaway motion on comms loss | Watchdog and safe-stop reaction |
| Multi-vendor fleet integration | Gateway/adapter to a standard interface |
| Reproducible debugging | Record and replay plus simulated time |

### Worked Example: Composing Patterns in an AMR Stack

```mermaid
flowchart LR
    subgraph Deliberative
        FM[Fleet gateway - adapter] --> MP[Mission planner]
        MP --> GP[Global planner - plugin]
    end
    subgraph Executive
        BT[Behavior tree navigator] --> AS[Action servers]
    end
    subgraph Reactive
        LP[Local controller - plugin] --> MUX[Velocity mux / safety gate]
        OA[Obstacle avoidance behavior] --> MUX
    end
    subgraph Hardware
        HAL[HAL: drive, LiDAR, IMU] 
        SAFE[Safety PLC / safe torque off]
    end
    GP --> BT
    AS --> LP
    MUX --> HAL
    HAL --> EST[Estimator: EKF/SLAM - single pose owner]
    EST --> BT
    EST --> LP
    SAFE -.-> HAL
    WD[Watchdog / lifecycle manager] -.-> BT
    WD -.-> LP
```

Patterns in use: adapter (fleet gateway), plugin/strategy (planners and controllers), behavior tree (executive), action (long-running navigation), command gate and mux (safety filtering), HAL (devices), single estimator owner, lifecycle manager and watchdog (robustness), and an independent safety controller on dedicated hardware.

### Illustration: Layered Control with Time Scales

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" font-family="sans-serif" font-size="12">
<text x="320" y="20" text-anchor="middle" font-weight="bold">Three-Layer Robot Architecture (svg_diagram)</text>
<rect x="120" y="40" width="400" height="60" fill="#dbeafe" stroke="#1e40af" />
<text x="320" y="65" text-anchor="middle" font-weight="bold">Deliberator</text>
<text x="320" y="85" text-anchor="middle">Route and task planning (seconds to minutes)</text>
<rect x="120" y="120" width="400" height="60" fill="#fef9c3" stroke="#854d0e" />
<text x="320" y="145" text-anchor="middle" font-weight="bold">Sequencer</text>
<text x="320" y="165" text-anchor="middle">Behavior tree / state machine (100 ms to seconds)</text>
<rect x="120" y="200" width="400" height="60" fill="#dcfce7" stroke="#166534" />
<text x="320" y="225" text-anchor="middle" font-weight="bold">Controller</text>
<text x="320" y="245" text-anchor="middle">Velocity control, avoidance, safety gate (1 to 100 ms)</text>
<line x1="560" y1="230" x2="560" y2="70" stroke="#333" marker-end="url(#ap)" />
<text x="590" y="150" text-anchor="middle" transform="rotate(90 590 150)">sensor feedback</text>
<line x1="60" y1="70" x2="60" y2="230" stroke="#333" marker-end="url(#ap)" />
<text x="30" y="150" text-anchor="middle" transform="rotate(-90 30 150)">commands</text>
<text x="320" y="285" text-anchor="middle">Lower layers keep the robot safe if higher layers stall</text>
</svg>

### Conclusion

Robot software design patterns give AMR developers a structured way to manage the combination of real-time control, uncertain perception, long-horizon planning, and physical safety. Layered architectures separate time scales, behavior trees and state machines organize decisions, hardware abstraction and plugins decouple algorithms from devices, publish/subscribe and actions structure communication, and lifecycle, watchdog, and supervisor patterns contain failures. The choice among patterns should follow the actual requirements (reactivity, modularity, verifiability, and team scale), and safety-critical functions belong on independently verified components rather than inside general-purpose planning code. Outcomes depend on the framework, hardware, and operating environment, so validate patterns through simulation, fault injection, and field testing.

### Related Topics

- Behavior tree design in BehaviorTree.CPP and Navigation2 customization
- Hierarchical state machines and statechart tooling
- ROS 2 lifecycle nodes, executors, and callback groups
- `ros2_control` and hardware interface design
- Real-time Linux (PREEMPT_RT) and deterministic control loops
- Plugin architectures with `pluginlib`
- Functional safety standards (ISO 13849, ISO 3691-4, IEC 61508) and safety architectures
- Model-driven engineering and domain-specific languages for robotics
- Record-and-replay debugging and simulation-based CI
- Digital twins and continuous deployment for robot fleets
- Skill-based and capability-based robot software architectures