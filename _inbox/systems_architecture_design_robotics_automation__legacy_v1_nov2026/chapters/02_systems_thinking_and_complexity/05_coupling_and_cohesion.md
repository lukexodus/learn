## Coupling and Cohesion


**Coupling** and **cohesion** are two complementary structural properties used to judge the quality of a system's decomposition. Cohesion describes how strongly the responsibilities *inside* a single module belong together. Coupling describes how strongly a module depends on *other* modules. The classical design guideline, introduced in structured design by Stevens, Myers, and Constantine in the 1970s, is to build systems from modules with **high cohesion and low coupling**. The guideline applies at every scale: functions, classes, software components, ROS 2 nodes, controllers, mechanical subassemblies, electrical subsystems, and whole cells in an automation plant.

In robotics and automation, the trade-offs are sharper than in pure software. Modules communicate across timing domains (hard real-time servo loops and best-effort perception), across physical domains (mechanical, electrical, thermal), and across organizational domains (OT and IT). Poor decomposition therefore produces failures that are hard to diagnose, such as timing interference, cascading faults, and integration deadlocks between teams.

---

### Core Definitions

| Concept | Definition | Design Goal |
| --- | --- | --- |
| **Module** | A unit with a defined interface that encapsulates internal implementation (function, class, node, controller, assembly, subsystem) | Clear boundaries |
| **Cohesion** | The degree to which elements within a module contribute to a single, well-defined purpose | Maximize |
| **Coupling** | The degree of interdependence between modules; how much one module must know about or rely on another | Minimize (to the necessary level) |
| **Interface** | The contract through which modules interact (API, message schema, electrical connector, mechanical mount) | Narrow, stable, explicit |
| **Encapsulation** | Hiding internal state and implementation behind the interface | Enables loose coupling |
| **Connascence** | A finer-grained taxonomy of coupling: two elements are connascent if a change to one requires a change to the other to preserve correctness | Convert strong forms to weak forms |

**Key Points**

- Cohesion and coupling are **not independent**: splitting a low-cohesion module into pieces often reveals hidden coupling, and merging tightly coupled modules often raises cohesion.
- They are **relative and contextual** properties. The same design can look well-decomposed from a software view and poorly decomposed from a safety or timing view.
- Zero coupling is not the goal. A system whose modules do not interact does nothing useful. The aim is **necessary, explicit, and minimal** coupling.
- Both properties strongly influence **maintainability, testability, reusability, and fault containment**.

---

### Cohesion

#### Types of Cohesion (Ordered from Weakest to Strongest)

| Level | Type | Description | Robotics Example |
| --- | --- | --- | --- |
| 1 (worst) | **Coincidental** | Elements grouped arbitrarily, with no meaningful relationship | A `utils.py` node containing gripper control, log rotation, and CSV parsing |
| 2 | **Logical** | Elements perform similar categories of operation, selected by a control flag | A single `handle_device(type, cmd)` function switching among motor, valve, and camera behavior |
| 3 | **Temporal** | Elements grouped because they execute at the same time | A `startup()` routine that initializes drivers, loads maps, opens log files, and starts UI |
| 4 | **Procedural** | Elements grouped because they follow a fixed sequence of execution | A function that reads a sensor, then logs, then moves the arm, only because they occur in order |
| 5 | **Communicational** | Elements operate on the same input or output data | A module that both filters and archives the same LiDAR scan |
| 6 | **Sequential** | Output of one element is input to the next | Image capture, rectification, then feature detection within a vision pipeline module |
| 7 (best) | **Functional** | All elements contribute to one single, well-defined task | A joint position controller that only computes torque commands from position error |

The levels 4 to 6 can be acceptable depending on the context. In practice, the target is functional cohesion at the module level, with sequential or communicational cohesion tolerated where dictated by performance or dataflow.

#### Example: Low vs. High Cohesion

**Example**

```python
# LOW COHESION: one class mixes perception, motion control, safety, and logging
class RobotManager:
    def __init__(self):
        self.camera = Camera()
        self.arm = Arm()
        self.log_file = open("log.txt", "a")

    def do_everything(self):
        img = self.camera.capture()
        pose = self.detect_part(img)           # perception
        traj = self.plan_trajectory(pose)      # motion planning
        if self.check_light_curtain():         # safety
            self.arm.execute(traj)             # actuation
        self.log_file.write(f"done {pose}\n")  # logging
```

```python
# HIGH COHESION: each class has a single responsibility
class PartDetector:
    def detect(self, image) -> "Pose": ...

class TrajectoryPlanner:
    def plan(self, start: "JointState", goal: "Pose") -> "Trajectory": ...

class ArmDriver:
    def execute(self, trajectory: "Trajectory") -> None: ...

class SafetyMonitor:
    def is_safe_to_move(self) -> bool: ...

class EventLogger:
    def record(self, event: str) -> None: ...

class PickCoordinator:
    """Orchestrates collaborators; contains only sequencing logic."""
    def __init__(self, detector, planner, driver, safety, logger):
        self.detector, self.planner = detector, planner
        self.driver, self.safety, self.logger = driver, planner if False else driver, safety, logger
```

The `PickCoordinator` above intentionally holds only orchestration logic. Its collaborators can be replaced, mocked, or tested independently.

#### Cohesion Across Domains

| Domain | High-Cohesion Example | Low-Cohesion Symptom |
| --- | --- | --- |
| **Software** | A node solely responsible for wheel odometry | A "driver" node that also runs path planning |
| **Electrical** | A motor drive cabinet containing power stage, drive, and safe-torque-off wiring for one axis group | A single cabinet mixing 400 V power, low-level I/O, and sensitive analog measurement without segregation |
| **Mechanical** | A wrist assembly containing joint actuators, brake, and encoder for that joint | A structure where the gripper mounting depends on modifying the arm's forearm casting |
| **Control** | A cascaded loop stage (current, velocity, position) with a single tuned responsibility | A single controller mixing motion control, tool logic, and safety interlock in one function block |
| **Organizational** | A team owning the perception stack end to end | A team responsible for unrelated subsystems with no shared interface |

---

### Coupling

#### Types of Coupling (Ordered from Tightest to Loosest)

| Level | Type | Description | Robotics Example |
| --- | --- | --- | --- |
| 1 (tightest) | **Content** | One module directly modifies or relies on the internals of another | A planner writes directly into a controller's private buffers |
| 2 | **Common** | Modules share global data | Several nodes read and write one global `robot_state` variable, or several PLC programs use the same global tag block |
| 3 | **External** | Modules depend on an externally imposed format, protocol, or device | All modules hard-coded to a specific vendor fieldbus frame layout |
| 4 | **Control** | One module controls the internal logic of another by passing control flags | Passing `mode=3` to force a driver into a specific internal branch |
| 5 | **Stamp (Data-structure)** | Modules share a composite data structure but use only part of it | Passing an entire `RobotState` struct to a function that only needs the joint angles |
| 6 | **Data** | Modules exchange only the required primitive data | Passing `target_velocity` (float, m/s) to a drive interface |
| 7 (loosest) | **Message** | Modules communicate only via messages with no knowledge of each other's identity or internals | Publish-subscribe topics over middleware |
| 8 | **None** | Modules are independent | Unrelated subsystems |

#### Dimensions of Coupling in Robotic Systems

Traditional coupling categories describe *structure*. Robotic systems add several additional dimensions:

| Dimension | Description | Typical Failure When Tight |
| --- | --- | --- |
| **Structural / Data** | Shared types, message schemas, APIs | Schema change forces synchronized redeployment of many components |
| **Temporal** | Dependence on timing, ordering, or rate of another module | Planner assumes sensor arrives every 10 ms; a jitter spike causes unsafe commands |
| **Spatial / Frame** | Dependence on shared coordinate frames and calibrations | A recalibration of one camera silently breaks grasp positioning downstream |
| **Deployment / Runtime** | Dependence on co-location, shared process, or shared hardware | One crashed process takes down unrelated functions |
| **Resource** | Contention for CPU, memory, bandwidth, power | Perception inference starves the control thread |
| **Physical / Dynamic** | Mechanical and electromagnetic interaction | Arm motion excites structural resonance in a mobile base; motor PWM noise corrupts an analog sensor |
| **Semantic** | Shared assumptions about meaning, units, or conventions | One module uses degrees, the other radians |
| **Organizational (Conway's Law)** | System structure mirrors the communication structure of the teams building it | Interface friction reflects team boundaries |
| **Safety / Fault propagation** | A failure in one module can cause failure in another | A non-safety component's failure defeats a safety function |
| **Lifecycle / Version** | Dependence on the same release cadence or library version | A middleware upgrade forces recompilation of every node |

**Key Points**

- **Temporal coupling** deserves special attention in robotics because real-time constraints make ordering and timing part of the interface contract. The consequences are often intermittent and load-dependent.
- **Semantic coupling** (units, frames, sign conventions) is often invisible to compilers and type checkers, so it must be made explicit through types, naming, and schema documentation.
- **Physical coupling** cannot be removed by software refactoring. It must be managed through mechanical design, isolation, shielding, or control compensation.

#### Example: Tight vs. Loose Coupling

**Example**

```python
# TIGHT COUPLING (content + control + temporal):
class Planner:
    def __init__(self, motor_driver):
        self.driver = motor_driver

    def go(self, target):
        self.driver._internal_pid.kp = 4.0   # reaches into internals
        self.driver.mode = 3                 # control flag
        self.driver.write_register(0x22, target)  # knows register map
        time.sleep(0.010)                    # assumes driver latency
```

```python
# LOOSE COUPLING (data/message coupling through an abstract interface):
from abc import ABC, abstractmethod
from dataclasses import dataclass

@dataclass(frozen=True)
class VelocityCommand:
    """Units: rad/s. Frame: joint space. Timestamp: monotonic seconds."""
    joint_velocities: tuple
    stamp: float

class MotionInterface(ABC):
    @abstractmethod
    def send(self, cmd: VelocityCommand) -> None: ...

class Planner:
    def __init__(self, motion: MotionInterface):
        self.motion = motion    # depends only on the abstraction

    def go(self, cmd: VelocityCommand):
        self.motion.send(cmd)   # no knowledge of registers, modes, or timing
```

The second design allows the real driver, a simulator, or a test double to be substituted without changing the planner.

---

### Connascence: A Finer-Grained Coupling Vocabulary

**Connascence** (Meilir Page-Jones) classifies coupling by its *form*, *strength*, *degree*, and *locality*. Two elements are connascent when a change to one requires a change to the other to keep the system correct.

#### Static Forms (Detectable at Compile or Design Time; Weaker)

| Form | Meaning | Robotics Example |
| --- | --- | --- |
| **Name** | Elements must agree on a name | Topic name `/cmd_vel` |
| **Type** | Elements must agree on a data type | Message type `geometry_msgs/Twist` |
| **Meaning (Convention)** | Elements must agree on the meaning of values | `0` means "stopped," `1` means "moving" |
| **Position** | Elements must agree on order of values | Positional arguments or fixed-offset byte frames |
| **Algorithm** | Elements must use the same algorithm | Both ends compute the same CRC or share the same kinematic model |

#### Dynamic Forms (Detectable Only at Runtime; Stronger)

| Form | Meaning | Robotics Example |
| --- | --- | --- |
| **Execution** | Order of execution matters | Must call `enable_drive()` before `move()` |
| **Timing** | Timing of execution matters | Command must arrive within 5 ms of a sync signal |
| **Value** | Several values must change together | Position setpoint, velocity limit, and mode must be updated consistently |
| **Identity** | Elements must reference the same instance | Multiple modules must operate on the same frame or calibration object |

**Refactoring guidance**: Move from strong toward weak forms (for example, replace Position connascence with Name connascence by using named fields or keyword arguments), and keep strong connascence **local** (within a single module) rather than spread across module boundaries.

**Example**

```python
# Connascence of Position (strong across boundaries):
send_frame(bytes([0x01, 0x10, 0x00, 0x64, 0x03]))   # reader must know byte order

# Improved to Connascence of Name/Type:
@dataclass(frozen=True)
class DriveFrame:
    device_id: int
    command: int
    setpoint_mm: int
    mode: int

send_frame(DriveFrame(device_id=1, command=0x10, setpoint_mm=100, mode=3))
```

---

### Metrics for Measuring Coupling and Cohesion

| Metric | Applies To | Description |
| --- | --- | --- |
| **Afferent coupling ($C_a$)** | Modules | Number of modules that depend on this module |
| **Efferent coupling ($C_e$)** | Modules | Number of modules this module depends on |
| **Instability ($I$)** | Modules | $I = \dfrac{C_e}{C_a + C_e}$; ranges from 0 (stable) to 1 (unstable) |
| **Abstractness ($A$)** | Packages | Ratio of abstract types to total types |
| **Distance from main sequence ($D$)** | Packages | $D = \lvert A + I - 1 \rvert$; measures balance between stability and abstraction |
| **CBO** (Coupling Between Objects) | Classes | Count of other classes coupled to a class |
| **LCOM** (Lack of Cohesion of Methods) | Classes | Measures how methods share instance variables; higher means lower cohesion |
| **Fan-in / Fan-out** | Functions or modules | Number of callers / number of callees |
| **Cyclomatic complexity** | Functions | Number of linearly independent paths; correlates with (not identical to) cohesion problems |
| **Dependency cycles** | Module graph | Number of strongly connected components larger than one |
| **Change coupling** | Version history | Frequency with which files change together in commits |

The instability and distance metrics are computed as:

$$I = \frac{C_e}{C_a + C_e}, \qquad D = \lvert A + I - 1 \rvert$$

A module with $I \approx 0$ is depended on heavily and depends on little, so it should change rarely and should tend toward abstraction. A module with $I \approx 1$ depends on many others and is easily changed. The **Stable Dependencies Principle** states that dependencies should point toward more stable modules (lower $I$).

**Example**

Computing coupling metrics from a dependency graph:

```python
from collections import defaultdict

# module -> set of modules it depends on
deps = {
    "planner":    {"kinematics", "world_model", "logger"},
    "controller": {"kinematics", "logger"},
    "perception": {"world_model", "logger"},
    "kinematics": set(),
    "world_model": set(),
    "logger":     set(),
}

Ce = {m: len(d) for m, d in deps.items()}
Ca = defaultdict(int)
for m, d in deps.items():
    for target in d:
        Ca[target] += 1

for m in deps:
    total = Ca[m] + Ce[m]
    I = Ce[m] / total if total else 0.0
    print(f"{m:12s} Ca={Ca[m]} Ce={Ce[m]} I={I:.2f}")
```

**Output**



```
planner      Ca=0 Ce=3 I=1.00
controller   Ca=0 Ce=2 I=1.00
perception   Ca=0 Ce=2 I=1.00
kinematics   Ca=2 Ce=0 I=0.00
world_model  Ca=2 Ce=0 I=0.00
logger       Ca=3 Ce=0 I=0.00
```

The output shows `kinematics`, `world_model`, and `logger` as stable foundations, and `planner`, `controller`, and `perception` as instable high-level modules, which is the desirable dependency direction.

**Key Points**

- Metrics are **indicators, not verdicts**. A high fan-in for a well-designed logging or math library is normal.
- Dependency-cycle detection is one of the highest-value automated checks: cycles prevent independent build, test, and deployment.
- Metric thresholds are project-specific and should be treated as heuristics. [Inference]

---

### Visual Overview: The Cohesion-Coupling Design Space

```mermaid
quadrantChart
    title Cohesion versus Coupling Design Space
    x-axis Low Coupling --> High Coupling
    y-axis Low Cohesion --> High Cohesion
    quadrant-1 Cohesive but entangled
    quadrant-2 Target design
    quadrant-3 Fragmented and scattered
    quadrant-4 Big ball of mud
    Well-factored ROS 2 nodes: [0.2, 0.85]
    Monolithic controller script: [0.8, 0.25]
    Shared global tag database: [0.9, 0.35]
    Over-fragmented micro-nodes: [0.3, 0.2]
    Tightly bound vision and grasp: [0.75, 0.7]
```

---

### SVG Illustration: Module Dependency Structure

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 360" width="720" height="360" font-family="sans-serif" font-size="13">
<text x="360" y="24" text-anchor="middle" font-weight="bold" font-size="15">Tight vs. Loose Coupling (svg_diagram)</text>

<text x="170" y="52" text-anchor="middle" font-weight="bold" fill="`#a02020`">Tightly Coupled</text>

<rect x="40" y="70" width="90" height="46" rx="6" fill="`#fde8e8`" stroke="`#a02020`" />

<text x="85" y="98" text-anchor="middle">Planner</text>

<rect x="210" y="70" width="90" height="46" rx="6" fill="`#fde8e8`" stroke="`#a02020`" />

<text x="255" y="98" text-anchor="middle">Driver</text>

<rect x="40" y="220" width="90" height="46" rx="6" fill="`#fde8e8`" stroke="`#a02020`" />

<text x="85" y="248" text-anchor="middle">Vision</text>

<rect x="210" y="220" width="90" height="46" rx="6" fill="`#fde8e8`" stroke="`#a02020`" />

<text x="255" y="248" text-anchor="middle">Safety</text>

<line x1="130" y1="93" x2="210" y2="93" stroke="`#a02020`" stroke-width="2" />

<line x1="85" y1="116" x2="85" y2="220" stroke="`#a02020`" stroke-width="2" />

<line x1="255" y1="116" x2="255" y2="220" stroke="`#a02020`" stroke-width="2" />

<line x1="130" y1="243" x2="210" y2="243" stroke="`#a02020`" stroke-width="2" />

<line x1="120" y1="116" x2="225" y2="222" stroke="`#a02020`" stroke-width="2" />

<line x1="220" y1="116" x2="115" y2="222" stroke="`#a02020`" stroke-width="2" />

<text x="170" y="300" text-anchor="middle" fill="`#a02020`">Every module knows the others' internals</text>

<line x1="360" y1="50" x2="360" y2="320" stroke="#999" stroke-dasharray="4 4" />

<text x="545" y="52" text-anchor="middle" font-weight="bold" fill="`#1b6b3d`">Loosely Coupled</text>

<rect x="440" y="70" width="90" height="46" rx="6" fill="`#e9f7ee`" stroke="`#1b6b3d`" />

<text x="485" y="98" text-anchor="middle">Planner</text>

<rect x="610" y="70" width="90" height="46" rx="6" fill="`#e9f7ee`" stroke="`#1b6b3d`" />

<text x="655" y="98" text-anchor="middle">Driver</text>

<rect x="440" y="220" width="90" height="46" rx="6" fill="`#e9f7ee`" stroke="`#1b6b3d`" />

<text x="485" y="248" text-anchor="middle">Vision</text>

<rect x="610" y="220" width="90" height="46" rx="6" fill="`#e9f7ee`" stroke="`#1b6b3d`" />

<text x="655" y="248" text-anchor="middle">Safety</text>

<rect x="470" y="150" width="200" height="34" rx="17" fill="`#fff8dc`" stroke="`#b08a00`" />

<text x="570" y="172" text-anchor="middle">Message bus / defined interfaces</text>

<line x1="485" y1="116" x2="510" y2="150" stroke="`#1b6b3d`" stroke-width="2" />

<line x1="655" y1="116" x2="630" y2="150" stroke="`#1b6b3d`" stroke-width="2" />

<line x1="485" y1="220" x2="510" y2="184" stroke="`#1b6b3d`" stroke-width="2" />

<line x1="655" y1="220" x2="630" y2="184" stroke="`#1b6b3d`" stroke-width="2" />

<text x="545" y="300" text-anchor="middle" fill="`#1b6b3d`">Modules interact only through explicit contracts</text>

</svg>

---

### Techniques for Achieving High Cohesion and Low Coupling

#### 1. Single Responsibility and Separation of Concerns

Assign each module one reason to change. Separate **perception, estimation, planning, control, safety, and supervision** into distinct modules with defined interfaces, and separate **policy** (what to do) from **mechanism** (how to do it).

#### 2. Interface-Based Design and Dependency Inversion

Depend on abstractions, not concrete implementations. High-level modules (task logic) should not depend on low-level modules (hardware drivers); both should depend on an abstract interface.

```mermaid
flowchart TD
    subgraph HighLevel["High-level policy"]
        TASK[Task Logic]
    end
    subgraph Abstraction["Abstraction layer"]
        IF[GripperInterface]
    end
    subgraph LowLevel["Low-level mechanism"]
        VAC[VacuumGripperDriver]
        PAR[ParallelGripperDriver]
        SIM[SimulatedGripper]
    end
    TASK --> IF
    VAC -. implements .-> IF
    PAR -. implements .-> IF
    SIM -. implements .-> IF
```

#### 3. Hardware Abstraction Layers (HAL)

Isolate vendor-specific and device-specific details behind a uniform interface. In ROS 2, `ros2_control` implements this pattern with hardware interfaces (command and state interfaces) separated from controllers, so controllers are reusable across hardware.

#### 4. Message-Based, Publish-Subscribe Communication

Publish-subscribe reduces coupling because producers need not know consumers. Trade-offs include harder end-to-end reasoning about latency and ordering, and potential for hidden dependencies (implicit coupling through topic names and message semantics).

**Example**

```python
# ROS 2 publisher and subscriber: coupled only through topic name and message type
import rclpy
from rclpy.node import Node
from sensor_msgs.msg import JointState
from std_msgs.msg import Float64MultiArray

class TorqueController(Node):
    """Cohesive: computes torque from joint state; nothing else."""
    def __init__(self):
        super().__init__("torque_controller")
        self.create_subscription(JointState, "joint_states", self.on_state, 10)
        self.pub = self.create_publisher(Float64MultiArray, "joint_torque_cmd", 10)
        self.target = [0.0, 0.5, -0.5]
        self.kp = 8.0

    def on_state(self, msg: JointState):
        torque = Float64MultiArray()
        torque.data = [self.kp * (t - p) for t, p in zip(self.target, msg.position)]
        self.pub.publish(torque)
```

Remaining coupling here is **Name** (topic strings) and **Type** (message types), both weak forms; remappings and launch files allow changing names without editing code.

#### 5. Explicit Data Contracts and Units

Define messages with named fields, units, frames, and timestamps. Prefer strongly typed schemas (ROS `.msg` files, Protocol Buffers, OPC UA information models, JSON Schema) to positional byte layouts.

#### 6. Layered and Hexagonal Architectures

Restrict dependencies to flow in one direction (higher layers depend on lower layers, or on abstractions owned by the core). Domain logic sits at the core; adapters connect it to sensors, actuators, networks, and UI.

#### 7. Component-Based and Behavior-Oriented Design

Encapsulate skills or capabilities (grasp, navigate, dock) as components with well-defined inputs, outputs, preconditions, and postconditions. Use behavior trees or state machines to compose them, keeping composition logic separate from skill implementation.

#### 8. Separating Timing Domains

Isolate hard real-time control loops from non-real-time perception, planning, and networking. Connect them through bounded, lock-free or wait-free queues, and use the most recent valid data pattern rather than blocking calls in the real-time thread.

```mermaid
flowchart LR
    subgraph NRT["Non-real-time domain"]
        PER[Perception]
        PLN[Planner]
    end
    subgraph Boundary["Decoupling boundary"]
        Q[Bounded lock-free queue / latest-value buffer]
    end
    subgraph RT["Hard real-time domain"]
        CTL[Servo Controller]
        SAF[Safety Monitor]
    end
    PER --> PLN
    PLN --> Q
    Q --> CTL
    SAF --> CTL
```

#### 9. Isolating Safety Functions

Keep safety-related functions **independent** of non-safety software: separate hardware or certified safety controllers, independent power and watchdogs, and minimal, well-defined interfaces. This limits common-cause failure and reduces the scope of safety certification effort. This follows the principles in functional safety standards such as IEC 61508 and ISO 13849-1, where freedom from interference between safety and non-safety elements is a requirement.

#### 10. Dependency Injection and Test Doubles

Provide collaborators to a module from outside instead of constructing them internally. This enables simulation, hardware-in-the-loop testing, and replacement of components.

**Example**

```python
class Docker:
    def __init__(self, lidar, drive, clock):
        self.lidar, self.drive, self.clock = lidar, drive, clock  # injected

    def step(self):
        range_m = self.lidar.nearest_range()
        self.drive.set_speed(0.1 if range_m > 0.3 else 0.0)

# In production: real hardware. In tests: fakes with scripted behavior.
class FakeLidar:
    def __init__(self, ranges): self.ranges = iter(ranges)
    def nearest_range(self): return next(self.ranges)

class FakeDrive:
    def __init__(self): self.commands = []
    def set_speed(self, v): self.commands.append(v)

fake_drive = FakeDrive()
dock = Docker(FakeLidar([1.0, 0.5, 0.2]), fake_drive, clock=None)
for _ in range(3):
    dock.step()
print(fake_drive.commands)
```

**Output**



```
[0.1, 0.1, 0.0]
```

---

### Coupling and Cohesion in Physical and Multi-Domain Systems

Robotics is a **mechatronic** discipline, so decomposition decisions must consider domains beyond software.

| Domain | Cohesion Practice | Coupling Management |
| --- | --- | --- |
| **Mechanical** | Modular joints, standardized flanges, tool changers | Standard mechanical interfaces (for example, ISO 9409-1 robot flange), tolerance stacks defined at interfaces |
| **Electrical** | Functionally grouped cabinets and harnesses (power, control, safety) | Segregated power/signal routing, shielding, galvanic isolation, standard connectors |
| **Thermal** | Localized heat-generating components | Defined thermal interfaces, isolation of temperature-sensitive sensors |
| **Software** | Single-responsibility nodes and libraries | Message-based interfaces, HALs, versioned schemas |
| **Networking** | Segmented networks by function (control, safety, enterprise) | VLANs, gateways, defined protocols, and deterministic industrial Ethernet for control traffic |
| **Dynamics / Control** | Decentralized joint controllers with local loops | Decoupling control, feedforward compensation of coupling terms |

#### Dynamic Coupling in Control: A Mathematical View

In multi-input multi-output (MIMO) systems, physical coupling appears as off-diagonal terms in the plant transfer matrix. For a two-input, two-output plant:

# $$ \begin{bmatrix} y_1(s) \ y_2(s) \end{bmatrix}

\begin{bmatrix} G_{11}(s) & G_{12}(s) \ G_{21}(s) & G_{22}(s) \end{bmatrix}

\begin{bmatrix} u_1(s) \ u_2(s) \end{bmatrix}

$$

If $G_{12}$ and $G_{21}$ are small relative to the diagonal terms, the axes can be controlled as independent single-input single-output loops (**decentralized control**). If the off-diagonal terms are significant, interaction between loops degrades performance and can destabilize the system. The **Relative Gain Array (RGA)** provides a measure of loop interaction:

$$\Lambda = G(0) \circ \left( G(0)^{-1} \right)^{T}$$

where $\circ$ denotes element-wise (Hadamard) multiplication. RGA elements near 1 on the diagonal indicate weak interaction for that input-output pairing, while values far from 1 (or negative) indicate strong or problematic coupling.

For robot manipulators, inertial coupling between joints is captured by the inertia matrix $M(q)$ in

$$M(q)\ddot{q} + C(q,\dot{q})\dot{q} + g(q) = \tau$$

Off-diagonal elements of $M(q)$ represent inertial coupling between joints. **Computed-torque (inverse dynamics) control** cancels these coupling terms:

$$\tau = M(q)\left(\ddot{q}_d + K_v \dot{e} + K_p e\right) + C(q,\dot{q})\dot{q} + g(q), \qquad e = q_d - q$$

Effectively, the controller **removes dynamic coupling through model-based compensation**, at the cost of coupling the controller to an accurate dynamic model (parameter and model-accuracy coupling). Geared joints with large reduction ratios reduce the effective inertial coupling seen at the motor side, which is why many industrial arms can use decentralized joint control acceptably. [Inference: suitability depends on gear ratio, speed, and accuracy requirements.]

**Key Points**

- Removing one form of coupling (dynamic) can introduce another (model dependence). Design decisions should identify **where coupling is intentionally placed**.
- Axiomatic design (Suh) formalizes this idea: an ideal design has an *uncoupled* design matrix relating functional requirements to design parameters, and a *decoupled* (triangular) matrix is acceptable.

---

### Design Structure Matrix (DSM) for Coupling Analysis

A **Design Structure Matrix** is a square matrix that records dependencies between elements. It is widely used in systems engineering to reveal coupling, feedback loops, and candidate module boundaries.

|  | Perception | Planner | Controller | Safety | HMI |
| --- | --- | --- | --- | --- | --- |
| **Perception** | – |  |  |  |  |
| **Planner** | X | – |  |  |  |
| **Controller** |  | X | – |  |  |
| **Safety** | X |  | X | – |  |
| **HMI** | X | X |  | X | – |

An "X" in row $i$, column $j$ indicates that element $i$ depends on (receives input from) element $j$. Analysis steps:

1. **Partitioning**: reorder rows and columns so that dependencies fall below the diagonal wherever possible.
2. **Identify feedback (above-diagonal marks)**: these indicate iteration or cyclic dependence.
3. **Clustering**: group elements into blocks that maximize internal dependencies (cohesion) and minimize dependencies across blocks (coupling).
4. **Define interfaces** for all remaining inter-cluster dependencies.

**Example**

```python
import numpy as np

names = ["Perception", "Planner", "Controller", "Safety", "HMI"]
# rows depend on columns
dsm = np.array([
    [0,0,0,0,0],
    [1,0,0,0,0],
    [0,1,0,0,0],
    [1,0,1,0,0],
    [1,1,0,1,0],
])

# Fan-in (how many things each element depends on) and fan-out (how many depend on it)
for i, n in enumerate(names):
    print(f"{n:11s} depends_on={dsm[i].sum()}  depended_on_by={dsm[:, i].sum()}")
```

**Output**



```
Perception  depends_on=0  depended_on_by=3
Planner     depends_on=1  depended_on_by=2
Controller  depends_on=1  depended_on_by=1
Safety      depends_on=2  depended_on_by=1
HMI         depends_on=3  depended_on_by=0
```

---

### Trade-Offs and When to Deliberately Accept Coupling

Dogmatic minimization of coupling can harm a system. Decomposition has costs: communication overhead, serialization latency, complexity of distributed debugging, and the cognitive burden of many small parts.

| Trade-Off | Consideration |
| --- | --- |
| **Performance vs. decoupling** | Zero-copy intra-process communication and shared memory improve latency for high-bandwidth data (point clouds, images) but couple modules to a process or machine. ROS 2 supports intra-process communication and loaned messages for this purpose. |
| **Determinism vs. flexibility** | Tight static scheduling in a single real-time process is more predictable than a dynamic distributed message graph. |
| **Granularity** | Too many tiny modules (over-fragmentation, sometimes called "nano-services" or "node explosion") raises integration cost and hides the system's behavior. |
| **Reuse vs. specialization** | Generic, loosely coupled components may sacrifice efficiency achievable by co-designed pairs (for example, a co-designed sensor and estimator). |
| **Safety independence vs. duplication** | Isolating safety functions often means duplicating sensing or computation; this cost is accepted deliberately. |
| **Standardization vs. innovation** | Using a standard interface improves interoperability but may limit access to vendor-specific features. |

**Guideline**: Place tight coupling **within** modules (where cohesion is high and changes travel together), keep coupling **between** modules loose, explicit, and stable, and document any intentional tight coupling as a design decision with rationale.

---

### Case Study: Decomposing a Mobile Manipulator Software Stack

**Scenario**: A mobile manipulator picks items from shelves in a warehouse. An initial prototype consists of one large process, `robot_main`, which handles navigation, vision, grasping, fleet communication, logging, and safety checks in a single loop.

#### Problems Observed

| Symptom | Underlying Issue |
| --- | --- |
| A vision-model update requires re-testing the entire system | Low cohesion; vision code intermixed with unrelated logic |
| Inference spikes cause missed control deadlines | Resource and temporal coupling between perception and control in one process |
| Cannot simulate the arm without the base | Deployment and hardware coupling |
| A fleet-protocol change breaks grasp code | Common coupling through shared global state |
| A crash in the logger halts motion | Fault propagation coupling |

#### Refactored Architecture

```mermaid
flowchart TD
    subgraph Supervisory["Supervisory Layer"]
        BT[Task Sequencer / Behavior Tree]
        FLT[Fleet Interface Adapter]
    end
    subgraph Skills["Skill Layer"]
        NAV[Navigation Skill]
        GRP[Grasping Skill]
        PER[Perception Service]
    end
    subgraph Control["Real-time Control Layer"]
        BASE[Base Velocity Controller]
        ARM[Arm Joint Controllers]
    end
    subgraph HW["Hardware Abstraction Layer"]
        BDRV[Base Drive Interface]
        ADRV[Arm Drive Interface]
        SENS[Sensor Drivers]
    end
    subgraph Safety["Independent Safety Layer"]
        SC[Safety Controller]
        SLID[Safety-rated Scanner]
    end
    FLT --> BT
    BT --> NAV
    BT --> GRP
    GRP --> PER
    NAV --> BASE
    GRP --> ARM
    BASE --> BDRV
    ARM --> ADRV
    PER --> SENS
    SLID --> SC
    SC -. safe stop .-> BDRV
    SC -. safe stop .-> ADRV
```

#### Outcome (Design Rationale)

| Change | Effect |
| --- | --- |
| Perception as an independent service with its own process and resources | Isolates inference load from control; vision updates tested independently |
| Fleet adapter isolates external protocol | External format change affects only the adapter (external coupling contained) |
| Skills expose action interfaces (goal, feedback, result) | Sequencer depends on abstract skill contracts, not implementations |
| Hardware abstraction layer with simulated backends | Enables software-in-the-loop and hardware-in-the-loop testing |
| Independent safety layer | Safety function does not depend on the health of the software stack; reduces certification scope |
| Real-time control separated from non-real-time layers | Bounded latency for servo loops |

---

### Architectural Smells Related to Coupling and Cohesion

| Smell | Description | Remedy |
| --- | --- | --- |
| **God module / God node** | One module accumulates many responsibilities | Split by responsibility; extract collaborators |
| **Shotgun surgery** | One logical change requires edits in many modules | Consolidate related logic (raise cohesion) |
| **Divergent change** | One module changes for many unrelated reasons | Split by reason to change |
| **Feature envy** | A module heavily uses data of another module | Move behavior next to the data it uses |
| **Cyclic dependencies** | Modules depend on each other directly or indirectly | Introduce an abstraction; invert one dependency; extract shared concept |
| **Hub-like dependency** | A module depends on or is depended on by an excessive number of modules | Introduce intermediaries or split responsibilities |
| **Shared global state / blackboard abuse** | Many modules read and write the same mutable data | Encapsulate state behind owned interfaces; use immutable messages |
| **Leaky abstraction** | Interface exposes implementation details | Tighten the interface; hide internals |
| **Chatty interface** | Many fine-grained calls or messages required per task | Coarsen interface; batch data |
| **Distributed monolith** | Separately deployed modules that must be released and changed together | Reduce shared schemas and lockstep dependencies; revisit boundaries |
| **Magic constants / implicit conventions** | Undocumented shared values (units, frame assumptions) | Encode in types, schemas, and configuration |

---

### Evaluating a Proposed Decomposition: A Checklist

1. **Purpose statement**: Can each module's purpose be stated in a single sentence without the word "and"?
2. **Reason to change**: Does each module have one dominant reason to change?
3. **Interface size**: Is each interface small, explicit, and documented with units, frames, timing, and error semantics?
4. **Dependency direction**: Do dependencies point toward stable, abstract modules? Are there cycles?
5. **Substitutability**: Can each module be replaced by a simulator or test double?
6. **Independent testability**: Can each module be tested without the whole system?
7. **Timing isolation**: Are hard real-time paths isolated from best-effort work?
8. **Fault containment**: Does a failure in a non-critical module leave critical modules operational?
9. **Safety independence**: Are safety functions independent of non-safety software and hardware?
10. **Change locality**: Do likely changes (sensor swap, new gripper, new fleet protocol) affect a small, predictable set of modules?
11. **Organizational fit**: Do module boundaries match team ownership boundaries?
12. **Observability**: Can interactions across boundaries be logged, traced, and measured?

---

### Common Pitfalls

| Pitfall | Explanation | Mitigation |
| --- | --- | --- |
| Confusing physical proximity with cohesion | Co-located hardware is not necessarily functionally related | Organize by function, then package |
| Treating message passing as automatic decoupling | Shared topic semantics, timing, and QoS assumptions remain coupling | Document and test message contracts, including rates and latency |
| Over-abstraction | Interfaces defined before there are two implementations, adding indirection with no benefit | Introduce abstractions when variation actually appears or is clearly foreseeable |
| Hidden temporal coupling | Correct operation depends on undocumented rates or ordering | Specify timing in interface contracts; add deadline monitoring |
| Ignoring physical coupling | Software modularity does not remove EMI, vibration, or thermal interactions | Include multi-domain interface control documents |
| Sharing databases as integration | Multiple components read and write the same tables or tag areas | Assign ownership; expose access via interfaces |
| Premature distribution | Splitting into networked services without need adds latency and failure modes | Start with modular boundaries inside a process; distribute when justified |
| Ignoring version coupling | Interface evolution breaks consumers | Use versioned schemas, backward-compatible changes, and contract tests |

---

### Conclusion

Cohesion and coupling provide a practical vocabulary for evaluating how a robotic or automated system is divided into parts. High cohesion keeps each module focused on one responsibility, making it understandable, testable, and reusable. Low, explicit coupling limits the spread of changes and faults across module boundaries. In robotics, the concepts extend beyond code structure to timing, resources, coordinate frames, physical dynamics, safety, and organizational boundaries. Effective architects use structural metrics, connascence analysis, and design structure matrices to make coupling visible, apply techniques such as abstraction layers, message-based interfaces, timing-domain separation, and independent safety layers to control it, and consciously accept tighter coupling where performance, determinism, or physical reality demands it, documenting those decisions as deliberate trade-offs.

**Related Topics**

- Modularity and Interface Design
- Layered, Hexagonal, and Component-Based Architectures
- Hardware Abstraction Layers and `ros2_control`
- Design Structure Matrices and Modular System Decomposition
- Connascence and Refactoring Strategies
- SOLID Principles and Dependency Inversion
- Real-Time Systems: Timing Isolation and Mixed-Criticality Design
- Freedom from Interference in Functional Safety (IEC 61508, ISO 13849)
- Conway's Law and Socio-Technical System Design
- Axiomatic Design and Functional Independence
- MIMO Control, Decoupling Control, and Relative Gain Array
- Architectural Smells and Automated Dependency Analysis