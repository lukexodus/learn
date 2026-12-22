## Separation of Concerns (Communication, Computation, Coordination, Configuration, Composition)


### Overview

**Separation of Concerns (SoC)** is a design principle, articulated by Edsger Dijkstra, in which a system is decomposed so that each part addresses a distinct concern and can be understood, developed, tested, and changed with minimal knowledge of the others. In robotics, the principle was formalized for component-based software engineering through the **"5Cs"** model, advocated by the robotics software engineering community (notably in work associated with Christian Schlegel, the SmartSoft approach, and the BRICS project, and by Herman Bruyninckx and colleagues):

1. **Communication:** moving data and events between components.
2. **Computation:** the functional algorithms that transform data (perception, planning, control).
3. **Coordination:** deciding *when* and *in what order* computations and activities run, including task sequencing and mode changes.
4. **Configuration:** setting parameters, policies, and structural options of components and deployments.
5. **Composition:** assembling components into a complete system, including wiring, deployment, and lifecycle.

Robot software is unusually prone to concern entanglement. A single ROS node may contain a control algorithm, hard-coded topic names, a hidden state machine, magic-number parameters, and an assumption about which other nodes exist. Such code is difficult to reuse across robots, test without hardware, or reconfigure at runtime.

**Key Points**

- The 5Cs give a shared vocabulary for deciding where a piece of logic belongs.
- Each concern changes for different reasons and at different rates, so isolating them limits the blast radius of change.
- The goal is reusable **computation** components with explicit, minimal interfaces, while the other four concerns are handled by dedicated mechanisms.
- The separation is a discipline, not a framework feature. Middleware such as ROS 2 supports it but does not enforce it.
- Perfect separation is rarely achievable; the practical aim is to make the coupling that remains explicit and intentional.

### Why Separation of Concerns Matters in Robotics

| Pressure | Consequence of Entangled Concerns | Benefit of Separation |
| --- | --- | --- |
| Hardware variation | Algorithm code contains driver-specific logic | Swap hardware without touching algorithms |
| Middleware migration | Business logic calls middleware APIs directly | Replace communication layer with limited rework |
| Multiple deployments | Parameters and wiring baked into source | One codebase, many configurations |
| Task changes | Task logic buried inside control code | Modify behavior without recompiling controllers |
| Safety certification | Safety logic mixed with non-critical code | Isolate and verify the safety-relevant portion |
| Testing | Components cannot run without full system | Test computation with mock communication |
| Team organization | Everyone edits the same files | Specialists own separate concerns |

### The 5Cs at a Glance

```mermaid
flowchart TD
    subgraph SYS[Robot Software System]
        COMP[Composition: assemble and deploy components]
        CONF[Configuration: parameters and policies]
        COORD[Coordination: sequencing and mode logic]
        subgraph CMP[Components]
            C1[Computation A]
            C2[Computation B]
        end
        COMM[Communication: data and event exchange]
    end
    COMP --> CMP
    CONF --> CMP
    CONF --> COMM
    COORD --> CMP
    C1 <--> COMM
    C2 <--> COMM
```

| Concern | Core Question | Changes When | Typical Owner |
| --- | --- | --- | --- |
| **Communication** | How do parts exchange information? | Topology, middleware, network, or QoS needs change | Systems / middleware engineers |
| **Computation** | What is calculated? | The algorithm or model improves | Domain specialists (perception, control, planning) |
| **Coordination** | When and in what order do things happen? | Task, mission, or mode logic changes | Application / behavior engineers |
| **Configuration** | With what settings does it run? | Robot, site, or tuning changes | Integrators, field engineers |
| **Composition** | Which parts make up the system and how are they connected? | Product variants or deployment targets change | Architects, DevOps engineers |

### Concern 1: Communication

#### Definition

Communication covers the transport of data and events between computational units, including the interaction pattern, data representation, delivery semantics, and timing properties.

#### Interaction Patterns

| Pattern | Description | Typical Use |
| --- | --- | --- |
| **Publish/subscribe (topics)** | One-to-many streaming without reply | Sensor streams, state estimates |
| **Request/response (services)** | Synchronous query with reply | Configuration queries, short computations |
| **Action (goal/feedback/result)** | Long-running task with progress and cancellation | Navigation, manipulation |
| **Blackboard / shared state** | Shared data store accessed by multiple parties | Behavior tree data, world model |
| **Event/signal** | Notification of a discrete occurrence | Fault, mode change |
| **Shared memory / intra-process** | Zero-copy exchange within a machine | High-rate perception data |

#### Design Concerns Within Communication

- **Message definitions:** typed, versioned schemas that form the public contract.
- **Delivery semantics:** reliability, ordering, durability, and deadlines (in ROS 2, expressed through Quality-of-Service profiles over DDS).
- **Timing:** latency budgets, rates, timestamps, and clock synchronization.
- **Security:** authentication, authorization, and encryption of channels.
- **Discovery and addressing:** how endpoints find each other.

#### Anti-pattern and Remedy

**Example: entangled communication and computation**

```python
# Anti-pattern: the algorithm is welded to the middleware.
import rclpy
from rclpy.node import Node
from sensor_msgs.msg import LaserScan
from geometry_msgs.msg import Twist

class ObstacleAvoider(Node):
    def __init__(self):
        super().__init__("obstacle_avoider")
        self.sub = self.create_subscription(LaserScan, "/scan", self.on_scan, 10)
        self.pub = self.create_publisher(Twist, "/cmd_vel", 10)

    def on_scan(self, msg):
        closest = min(msg.ranges)
        cmd = Twist()
        cmd.linear.x = 0.0 if closest < 0.4 else 0.3   # algorithm + magic numbers
        self.pub.publish(cmd)
```

**Example: separated computation with a thin communication adapter**

```python
# Computation: pure logic, no middleware imports.
from dataclasses import dataclass
from typing import Sequence

@dataclass(frozen=True)
class AvoidanceParams:
    stop_distance_m: float
    cruise_speed_mps: float

def avoid_obstacle(ranges: Sequence[float], params: AvoidanceParams) -> float:
    """Return a forward speed command in m/s."""
    closest = min(ranges)
    return 0.0 if closest < params.stop_distance_m else params.cruise_speed_mps
```

```python
# Communication adapter: translates between middleware messages and pure data.
import rclpy
from rclpy.node import Node
from sensor_msgs.msg import LaserScan
from geometry_msgs.msg import Twist

class AvoiderAdapter(Node):
    def __init__(self, params):
        super().__init__("avoider_adapter")
        self.params = params
        self.sub = self.create_subscription(LaserScan, "scan", self.on_scan, 10)
        self.pub = self.create_publisher(Twist, "cmd_vel", 10)

    def on_scan(self, msg):
        cmd = Twist()
        cmd.linear.x = avoid_obstacle(msg.ranges, self.params)
        self.pub.publish(cmd)
```

The computation function can now be unit-tested with plain lists, reused under another middleware, or run offline against recorded data. Topic names are relative (`scan`, `cmd_vel`) so that composition can remap them.

### Concern 2: Computation

#### Definition

Computation is the functional core: algorithms and models that turn inputs into outputs, such as state estimation, path planning, inverse kinematics, and control laws. It should be the most reusable and testable part of the system.

#### Guidelines

- Prefer **pure functions or components with explicit state** and no hidden side effects.
- Express inputs, outputs, and preconditions as typed interfaces.
- Avoid embedding middleware calls, file paths, thread management, or task logic.
- Keep timing behavior explicit: state whether the computation is bounded and whether it is safe to call in a real-time loop.
- Make numerical parameters injectable (see Configuration).

**Example: controller as a reusable computation unit**

```python
class PIDController:
    def __init__(self, kp, ki, kd, out_min, out_max):
        self.kp, self.ki, self.kd = kp, ki, kd
        self.out_min, self.out_max = out_min, out_max
        self._integral = 0.0
        self._prev_error = None

    def reset(self):
        self._integral = 0.0
        self._prev_error = None

    def update(self, setpoint, measurement, dt):
        error = setpoint - measurement
        self._integral += error * dt
        derivative = 0.0 if self._prev_error is None else (error - self._prev_error) / dt
        self._prev_error = error
        output = self.kp * error + self.ki * self._integral + self.kd * derivative
        return max(self.out_min, min(self.out_max, output))
```

This class has no knowledge of ROS, threads, or files. The caller supplies `dt`, which keeps it deterministic and testable. Anti-windup handling beyond output clamping is omitted here for brevity.

### Concern 3: Coordination

#### Definition

Coordination governs the **order, timing, and conditions** under which computations and activities run: task sequencing, mode switching, event handling, error recovery, and scheduling. It answers "what should the robot do now?" rather than "how is this computed?"

#### Coordination Mechanisms

| Mechanism | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Finite state machine** | Explicit states and transitions | Simple, analyzable | Transition explosion |
| **Hierarchical state machine** | Nested states | Shared transitions | Semantic complexity |
| **Behavior tree** | Tree ticked from the root with sequence and fallback nodes | Modular, reactive | Blackboard discipline needed |
| **Lifecycle management** | Managed component states (unconfigured, inactive, active) | Standardized startup and shutdown | Covers component state, not task logic |
| **Petri nets / statecharts** | Formal concurrency models | Verifiable | Modeling effort |
| **Task planner / executive** | Automated plan generation and execution | Flexible | Latency and complexity |
| **Scheduler / executor** | Determines when callbacks or tasks execute | Deterministic timing | Requires timing analysis |

#### Separating Coordination From Computation

Coordination logic should *invoke and monitor* computation, not be embedded within it.

**Example: coordination as an explicit state machine**

```python
from enum import Enum, auto

class Mode(Enum):
    IDLE = auto()
    NAVIGATING = auto()
    DOCKING = auto()
    FAULT = auto()

class MissionCoordinator:
    """Decides which activity runs. Contains no control math or messaging."""

    def __init__(self, nav, dock, battery_threshold_pct=20):
        self.nav = nav                # abstract activity interfaces
        self.dock = dock
        self.threshold = battery_threshold_pct
        self.mode = Mode.IDLE

    def step(self, battery_pct, goal, fault):
        if fault:
            self.mode = Mode.FAULT
        elif self.mode is Mode.IDLE and goal is not None:
            self.mode = Mode.NAVIGATING
            self.nav.start(goal)
        elif self.mode is Mode.NAVIGATING and battery_pct < self.threshold:
            self.nav.cancel()
            self.mode = Mode.DOCKING
            self.dock.start()
        elif self.mode is Mode.DOCKING and self.dock.finished():
            self.mode = Mode.IDLE
        return self.mode
```

The coordinator depends on abstract activity interfaces (`nav`, `dock`). It does not know how navigation is computed or how messages travel.

**Example: behavior tree coordination (text notation)**

```plaintext
Fallback "MissionRoot"
├── Sequence "LowBatteryHandling"
│   ├── Condition: BatteryLow
│   ├── Action: CancelNavigation
│   └── Action: DockAndCharge
└── Sequence "NormalOperation"
    ├── Condition: GoalAvailable
    └── Action: NavigateToGoal
```

### Concern 4: Configuration

#### Definition

Configuration covers the **parameters, policies, and structural options** that customize a component or system without changing its code: gains, thresholds, frame names, topic remappings, QoS profiles, enabled features, and site-specific data.

#### Levels of Configuration

| Level | Examples | Time of Binding |
| --- | --- | --- |
| **Build-time** | Compiler flags, enabled modules, target platform | Compile or package time |
| **Deployment-time** | Robot model, launch arguments, network addresses | Launch or install time |
| **Startup-time** | Parameter files, calibration data | Component start |
| **Run-time** | Dynamically reconfigurable parameters, mode-dependent settings | While operating |

#### Guidelines

- Keep configuration **outside source code** in versioned files (YAML, JSON, TOML) or a parameter service.
- Give every parameter a **type, unit, default, valid range, and description**.
- Validate configuration on load and **fail fast** with clear messages.
- Distinguish **safety-relevant** parameters, which need controlled change procedures, from ordinary tuning parameters.
- Separate **robot-specific** from **site-specific** from **task-specific** configuration.
- Record which configuration produced a given run, for reproducibility.

**Example: declarative parameter file**

```yaml
obstacle_avoider:
  ros__parameters:
    stop_distance_m: 0.4
    cruise_speed_mps: 0.3
    scan_topic: scan
    cmd_topic: cmd_vel
```

**Example: parameter validation at startup**

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class AvoidanceConfig:
    stop_distance_m: float
    cruise_speed_mps: float

    def __post_init__(self):
        if not (0.05 <= self.stop_distance_m <= 5.0):
            raise ValueError("stop_distance_m must be within [0.05, 5.0] m")
        if not (0.0 < self.cruise_speed_mps <= 2.0):
            raise ValueError("cruise_speed_mps must be within (0.0, 2.0] m/s")

def load_config(raw: dict) -> AvoidanceConfig:
    return AvoidanceConfig(
        stop_distance_m=float(raw["stop_distance_m"]),
        cruise_speed_mps=float(raw["cruise_speed_mps"]),
    )
```

**Example: layered configuration overrides**

```plaintext
base.yaml            # defaults valid for all robots
  └── robot_modelA.yaml   # overrides for a specific hardware model
        └── site_warehouse3.yaml   # overrides for one installation
              └── run_overrides.yaml   # temporary, experiment-specific values
```

Later layers override earlier ones. The merge order should be documented and deterministic.

### Concern 5: Composition

#### Definition

Composition is the assembly of independently developed components into a working system: selecting components, wiring their interfaces, allocating them to processes and machines, and managing startup, lifecycle, and shutdown.

#### Composition Mechanisms

| Mechanism | Description | Example |
| --- | --- | --- |
| **Launch files / orchestration scripts** | Declarative or programmatic startup of nodes with remappings and parameters | ROS 2 launch (Python, XML, YAML) |
| **Component containers** | Multiple components loaded into one process | ROS 2 composable nodes |
| **Containers and orchestration** | Packaged deployments across machines | Docker, Kubernetes variants for robots |
| **Model-driven composition** | Architecture models transformed into deployments | SmartMDSD, RobMoSys-style tooling |
| **Dependency injection** | Objects receive collaborators instead of creating them | Constructor injection in application code |
| **Plugin loading** | Implementations selected at runtime by name | `pluginlib` in ROS |

#### Guidelines

- Components should **not** name their peers. Wiring is done by the composer through remapping or injection.
- Prefer **interface-based** dependencies so implementations can be substituted (real driver, simulator, replay).
- Keep composition **declarative** where practical, so the system structure can be inspected and validated.
- Define **lifecycle** behavior: ordered startup, readiness checks, graceful shutdown.
- Support **variants**: one component set composed differently per robot or site.

**Example: ROS 2 launch composition with remapping and configuration**

```python
from launch import LaunchDescription
from launch_ros.actions import Node

def generate_launch_description():
    return LaunchDescription([
        Node(
            package="my_robot_nav",
            executable="obstacle_avoider",
            name="obstacle_avoider",
            parameters=["config/avoider.yaml"],
            remappings=[
                ("scan", "front_lidar/scan"),
                ("cmd_vel", "safety/cmd_vel_in"),
            ],
        ),
        Node(
            package="my_robot_safety",
            executable="velocity_gate",
            name="velocity_gate",
            remappings=[("cmd_vel_in", "safety/cmd_vel_in")],
        ),
    ])
```

Package, executable, and topic names here are illustrative. This one launch file expresses composition (which nodes), configuration (which parameter file), and communication wiring (remappings) in a declarative form, while the node code contains none of them.

**Example: dependency injection for swappable implementations**

```python
from abc import ABC, abstractmethod

class RangeSensor(ABC):
    @abstractmethod
    def read_ranges(self) -> list[float]: ...

class LidarSensor(RangeSensor):
    def read_ranges(self):
        ...  # read from real hardware driver

class SimulatedSensor(RangeSensor):
    def __init__(self, scripted):
        self.scripted = list(scripted)
    def read_ranges(self):
        return self.scripted.pop(0)

class Avoider:
    def __init__(self, sensor: RangeSensor, config):
        self.sensor = sensor        # injected by the composer
        self.config = config

    def step(self):
        ranges = self.sensor.read_ranges()
        return 0.0 if min(ranges) < self.config.stop_distance_m else self.config.cruise_speed_mps
```

### How the Five Concerns Interact

```mermaid
flowchart LR
    CONF[Configuration files] -->|parameters| COMPOSER[Composition / launch]
    COMPOSER -->|instantiate and wire| N1[Computation A]
    COMPOSER -->|instantiate and wire| N2[Computation B]
    COORD[Coordination: state machine / BT] -->|start, stop, monitor| N1
    COORD -->|start, stop, monitor| N2
    N1 <-->|topics, actions| COMMLAYER[Communication layer]
    N2 <-->|topics, actions| COMMLAYER
    COORD <-->|events| COMMLAYER
```

| Concern Pair | Typical Relationship |
| --- | --- |
| Composition and Communication | Composition wires endpoints; communication carries data across the wires |
| Composition and Configuration | Composition selects components; configuration parameterizes them |
| Coordination and Computation | Coordination triggers and monitors; computation performs the work |
| Coordination and Communication | Coordination uses events and actions; communication delivers them |
| Configuration and Coordination | Configuration supplies thresholds and policies that coordination applies |

### Mapping the 5Cs to ROS 2

| Concern | ROS 2 Mechanism |
| --- | --- |
| **Communication** | Topics, services, actions, QoS profiles, DDS, message and interface definitions |
| **Computation** | Node internals, libraries, `ros2_control` controllers, plugins (planners, controllers) |
| **Coordination** | Behavior trees (BehaviorTree.CPP, Nav2), state machines, lifecycle nodes and lifecycle manager, executors and callback groups for scheduling |
| **Configuration** | Parameters, YAML parameter files, launch arguments, dynamic parameter callbacks |
| **Composition** | Launch files, composable nodes and containers, remappings, namespaces, packaging |

ROS 2 provides mechanisms for each concern but does not prevent mixing them; discipline is required. Exact feature availability varies by distribution.

### Applying the 5Cs: Decision Guide

Use these questions to place a piece of logic.

| If the logic decides... | It belongs to |
| --- | --- |
| How a value is calculated | Computation |
| Which topic, service, or protocol carries it | Communication |
| Whether to start, stop, or switch an activity | Coordination |
| What number, name, or option to use | Configuration |
| Which components exist and how they connect | Composition |

**Example: refactoring a monolithic node**

| Entangled Code | Concern Revealed | Refactoring |
| --- | --- | --- |
| `if closest < 0.4:` | Configuration (magic number) | Move to a validated parameter |
| `create_subscription(LaserScan, "/scan", ...)` | Communication and Composition | Use a relative name and a launch remapping |
| `min(msg.ranges)` and speed rule | Computation | Extract into a pure function |
| `if state == "DOCKING": ...` | Coordination | Move to a state machine or behavior tree |
| `import my_other_node` | Composition | Replace with an interface plus injection or wiring |

### Benefits and Costs

**Benefits**

- **Reuse:** computation components move between robots and projects.
- **Testability:** each concern is verifiable in isolation with mocks or simulators.
- **Adaptability:** change middleware, hardware, task logic, or parameters independently.
- **Clearer ownership:** teams specialize by concern.
- **Certification support:** safety-relevant logic is easier to isolate and review.
- **Reproducibility:** explicit configuration and composition allow systems to be rebuilt precisely.

**Costs**

- More indirection, interfaces, and files to maintain.
- Risk of over-abstraction for small projects.
- Tooling and conventions must be learned and enforced.
- Performance overhead is possible when abstraction boundaries add copies or context switches [Inference: the magnitude depends on the implementation and platform].
- Concerns are not fully orthogonal in practice; for example, real-time scheduling affects communication, computation, and coordination simultaneously.

### Common Pitfalls

**Key Points**

- **Hidden coordination:** state machines emerging from flags and callbacks scattered through computation code.
- **Hard-coded topic names and frames:** prevents composition by remapping.
- **Magic numbers:** tuning constants embedded in algorithms.
- **Middleware types in the core:** message classes leaking into algorithm code, hindering reuse and testing.
- **Configuration sprawl:** hundreds of unvalidated, undocumented parameters.
- **Over-separation:** fragmenting trivial logic across many layers, obscuring the flow.
- **Composition by convention:** components that only work if another specific component is present.
- **Shared mutable global state:** bypasses communication and creates invisible coupling.
- **Ignoring timing:** treating separation as purely logical when deadlines and jitter cut across all concerns.
- **Unsafe runtime reconfiguration:** changing safety-relevant parameters while the robot is moving without validation.

### Testing Each Concern

| Concern | Test Approach |
| --- | --- |
| **Computation** | Unit tests with plain data; property-based tests; regression against recorded data |
| **Communication** | Contract tests on message schemas; QoS compatibility checks; latency measurement |
| **Coordination** | State machine or behavior tree tests with mocked activities; scenario tests; fault-injection tests |
| **Configuration** | Schema validation; range checks; tests that every shipped config file loads |
| **Composition** | Launch-file smoke tests; dependency checks; integration tests in simulation |

**Example: computation and configuration tests**

```python
import pytest

def test_avoider_stops_when_close():
    params = AvoidanceParams(stop_distance_m=0.4, cruise_speed_mps=0.3)
    assert avoid_obstacle([2.0, 0.3, 1.5], params) == 0.0

def test_avoider_cruises_when_clear():
    params = AvoidanceParams(stop_distance_m=0.4, cruise_speed_mps=0.3)
    assert avoid_obstacle([2.0, 1.0, 1.5], params) == 0.3

def test_config_rejects_out_of_range():
    with pytest.raises(ValueError):
        AvoidanceConfig(stop_distance_m=-1.0, cruise_speed_mps=0.3)
```

**Output** (expected result from a standard `pytest` run)



```
3 passed
```

### Worked Example: Reusing One Controller Across Two Robots

**Scenario:** A team wants the same obstacle-avoidance capability on a small indoor robot and a larger warehouse robot with different sensors, speeds, and mission logic.

| Concern | Indoor Robot | Warehouse Robot | Shared? |
| --- | --- | --- | --- |
| Computation | `avoid_obstacle` function | Same function | Yes |
| Communication | 2D lidar over `scan`; `cmd_vel` output | Same scan; output passes through a safety gate | Mostly |
| Coordination | Simple wander-and-dock state machine | Behavior tree tied to a fleet manager | No |
| Configuration | `stop_distance_m: 0.3`, speed `0.25` | `stop_distance_m: 0.8`, speed `1.2` | Schema shared, values differ |
| Composition | Single launch file, one process | Multi-machine deployment with containers | No |

```mermaid
flowchart TD
    CORE[Shared: avoid_obstacle computation and config schema]
    CORE --> A[Indoor robot]
    CORE --> B[Warehouse robot]
    A --> A1[Coordination: wander and dock FSM]
    A --> A2[Config: 0.3 m stop, 0.25 m/s]
    A --> A3[Composition: single launch file]
    B --> B1[Coordination: behavior tree and fleet manager]
    B --> B2[Config: 0.8 m stop, 1.2 m/s]
    B --> B3[Composition: containerized multi-host launch]
```

**Example: robot-specific configuration files**

```yaml
# config/indoor.yaml
obstacle_avoider:
  ros__parameters:
    stop_distance_m: 0.3
    cruise_speed_mps: 0.25
```

```yaml
# config/warehouse.yaml
obstacle_avoider:
  ros__parameters:
    stop_distance_m: 0.8
    cruise_speed_mps: 1.2
```

Because the algorithm, adapter, and configuration schema are shared, the two robots differ only in coordination logic, parameter values, and launch composition. Appropriate stopping distances for a real robot depend on its mass, speed, braking capability, and applicable safety requirements, and should be determined through proper analysis rather than copied from an example.

### Related Frameworks and Practices

| Framework or Practice | Relation to the 5Cs |
| --- | --- |
| **RobMoSys** | Model-driven, composition-oriented ecosystem built on explicit separation of roles and concerns |
| **SmartSoft / SmartMDSD** | Component model with separated communication patterns, coordination, and configuration |
| **BRICS component model** | Early formalization of the 5Cs for robotics |
| **Hexagonal (ports and adapters) architecture** | Isolates computation from communication via adapters |
| **Dependency injection and inversion of control** | Realizes composition without hard-coded dependencies |
| **Twelve-Factor style configuration** | Strict separation of configuration from code |
| **Managed lifecycle nodes** | Standardized coordination of component state |
| **Behavior trees** | Dedicated coordination formalism separate from computation |

Details of individual frameworks and their terminology vary by publication and version.

### Conclusion

The 5Cs model of Communication, Computation, Coordination, Configuration, and Composition gives robotics teams a practical checklist for structuring software so that algorithms stay reusable, task logic stays explicit, parameters stay external, wiring stays declarative, and message transport stays replaceable. The most effective applications keep computation free of middleware and mission logic, place sequencing in state machines or behavior trees, validate and layer configuration, and assemble systems through launch files, remapping, and dependency injection. The separation is never perfect, especially where real-time timing crosses every concern, but making the remaining couplings explicit yields systems that are easier to test, adapt, certify, and maintain.

**Related Topics**

- Component-Based Software Engineering for Robotics
- Hexagonal Architecture and Ports and Adapters
- Dependency Injection and Inversion of Control
- ROS 2 Launch System, Parameters, and Composable Nodes
- Behavior Trees and Hierarchical Finite State Machines
- Lifecycle Managed Nodes and System Startup Orchestration
- Model-Driven Engineering and RobMoSys
- Quality-of-Service Design for Robot Middleware
- Configuration Management and Parameter Validation
- Real-Time Scheduling and Executors Across Concerns