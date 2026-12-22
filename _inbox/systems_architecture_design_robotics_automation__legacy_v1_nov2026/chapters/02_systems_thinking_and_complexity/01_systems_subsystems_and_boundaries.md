## Systems, Subsystems and Boundaries


### Overview

A **system** is a set of interacting components organized to achieve one or more purposes, whose collective behavior cannot be fully explained by examining its components in isolation. In robotics and automation, systems appear at every scale: a single servo actuator with its driver and encoder, a mobile manipulator with perception, planning, and control stacks, an automated warehouse with hundreds of robots and a fleet orchestrator, or an entire factory integrating PLCs, MES, ERP, and human operators.

Three concepts form the foundation of systems architecture:

- **System**: The whole under consideration, defined by its purpose, elements, and the relationships among them.
- **Subsystem**: A component that is itself a system, nested within a larger system, with its own purpose, elements, and internal structure.
- **Boundary**: The conceptual or physical demarcation that separates the system from its environment and determines what is inside (controllable, designed) versus outside (context, constraints, disturbances).

Deciding where to draw boundaries is the first and most consequential architectural decision. Every later choice (interfaces, requirements, testing, safety analysis, team structure) inherits the consequences of that choice.

### Defining a System

A system is commonly characterized by four ingredients:

| Ingredient | Description | Robotics Example |
| --- | --- | --- |
| **Elements** | The parts that make up the system | Sensors, actuators, compute modules, software nodes, chassis |
| **Relationships** | Interactions, flows, and dependencies between elements | CAN bus messages, ROS 2 topics, power distribution, mechanical coupling |
| **Purpose / Function** | The reason the system exists; its intended emergent behavior | Autonomously transport pallets between stations |
| **Environment** | Everything outside the system that interacts with it | Floor surface, humans, Wi-Fi infrastructure, lighting, WMS software |

**Key Points**

- A system is defined relative to an observer's purpose. The same physical assembly can be modeled as different systems depending on the question being asked.
- The **whole is more than the sum of its parts**: behaviors such as stability, autonomy, or throughput arise from interactions, not from any single component.
- Removing or altering a relationship can destroy a system's function even if every element remains intact.

### System Properties

#### Emergence

**Emergent properties** are behaviors or characteristics that arise from component interactions and are not present in any single component. A mobile robot's ability to navigate is not a property of its lidar, its wheels, or its planner alone; it emerges from their coordinated interaction.

- **Desirable emergence**: Navigation, coordinated swarm behavior, and fault-tolerant redundancy.
- **Undesirable emergence**: Resonance between a control loop and structural flexibility, deadlocks in multi-robot traffic, and cascading failures.

#### Hierarchy

Complex systems are typically organized as **hierarchies** of nested subsystems. Herbert Simon argued that complex systems tend to evolve faster and remain more stable when they are **nearly decomposable**: interactions within a subsystem are much stronger than interactions between subsystems.

#### Cohesion and Coupling

- **Cohesion**: The degree to which elements inside a subsystem belong together (shared purpose, shared data, shared change reasons). High cohesion is desirable.
- **Coupling**: The degree of interdependence between subsystems. Low coupling is desirable because it limits the propagation of change and failure.

A common quantitative intuition treats coupling as the ratio of inter-subsystem interactions to total interactions:

$$C = \frac{I_{\text{inter}}}{I_{\text{inter}} + I_{\text{intra}}}$$

where $I_{\text{inter}}$ is the number (or weighted strength) of interactions crossing subsystem boundaries and $I_{\text{intra}}$ is the number (or weighted strength) of interactions inside subsystems. Lower $C$ generally indicates a more modular decomposition. This is a heuristic measure, not a standardized metric.

#### Open vs. Closed Systems

| Type | Definition | Robotics Example |
| --- | --- | --- |
| **Open system** | Exchanges matter, energy, or information with its environment | A mobile robot receiving missions over Wi-Fi, drawing battery power, sensing surroundings |
| **Closed system** | Exchanges energy but not matter (thermodynamic sense); in engineering usage, often means *isolated from external information input* | A sealed embedded controller running a fixed control law (idealized) |
| **Isolated system** | Exchanges neither matter nor energy | Purely theoretical for real hardware |

Practically every robotic system is an **open system**, so boundary definition must account for continuous exchanges with the environment.

### Subsystems and Decomposition

#### What Makes a Subsystem

A subsystem is a part of a system that:

1. Has a well-defined **purpose** that contributes to the parent system's purpose.
2. Has its own **boundary** and **interfaces**.
3. Can often be **developed, tested, and replaced** with limited knowledge of the rest of the system.
4. May itself be decomposed further into sub-subsystems.

#### Common Decomposition Strategies

| Strategy | Basis for Splitting | Robotics Example |
| --- | --- | --- |
| **Functional** | What the parts do | Perception, localization, planning, control, actuation |
| **Physical** | Where the parts are | Mobile base, arm, gripper, end-effector tooling, control cabinet |
| **Domain / Discipline** | Engineering discipline | Mechanical, electrical, embedded firmware, application software |
| **Temporal / Rate** | Timescale of operation | 1 kHz current loop, 100 Hz motion control, 10 Hz planning, 0.1 Hz fleet scheduling |
| **Lifecycle / Change rate** | How often parts change | Stable hardware abstraction layer vs. rapidly evolving task logic |
| **Organizational** | Which team owns it | Perception team, motion team, platform team (see Conway's Law below) |

No single strategy is universally correct. Real architectures typically **combine** strategies, for example a functional decomposition at the top level with physical allocation of functions to hardware nodes at the next level.

#### Worked Decomposition: Autonomous Mobile Robot (AMR)



```
AMR (System)
├── Mobility Subsystem
│   ├── Drive motors and gearboxes
│   ├── Motor drivers / ESCs
│   ├── Wheel encoders
│   └── Chassis and suspension
├── Perception Subsystem
│   ├── 2D/3D Lidar
│   ├── Depth cameras
│   ├── IMU
│   └── Sensor fusion / preprocessing
├── Navigation Subsystem
│   ├── Localization (SLAM / map-based)
│   ├── Global planner
│   ├── Local planner / obstacle avoidance
│   └── Behavior / mission executive
├── Power Subsystem
│   ├── Battery pack and BMS
│   ├── DC-DC converters
│   └── Charging interface
├── Safety Subsystem
│   ├── Emergency stop circuit
│   ├── Safety-rated lidar / scanner
│   └── Safety PLC or safety controller
├── Communications Subsystem
│   ├── Wi-Fi / 5G modem
│   ├── Fleet management client
│   └── Diagnostics and telemetry
└── Payload Subsystem
    ├── Lift or conveyor mechanism
    └── Payload presence sensors
```

### System Boundaries

#### Definition and Purpose

A **boundary** separates a system from its **environment**. Anything crossing the boundary is an **input** (into the system) or an **output** (from the system). The boundary defines:

- **Scope of responsibility**: what the design team must build, verify, and guarantee.
- **Scope of control**: what the system can directly influence versus merely observe.
- **Interface obligations**: the points where contracts with the outside world must be specified.

#### Boundary Types

| Boundary Type | Description | Example |
| --- | --- | --- |
| **Physical** | Enclosures, housings, mechanical envelopes | Robot chassis, control cabinet, safety cage |
| **Functional** | Division by responsibility or capability | "The robot decides how to reach the goal; the WMS decides which goal" |
| **Logical / Software** | Module, process, namespace, or API separation | ROS 2 node graph, container boundary, service API |
| **Temporal** | Separation by timing domain or execution class | Hard real-time control loop vs. best-effort planning |
| **Trust / Security** | Separation by privilege and trust level | OT network vs. IT network, robot safety domain vs. application domain |
| **Safety** | Separation by integrity requirement | SIL/PL-rated safety functions vs. non-safety functions |
| **Organizational / Ownership** | Separation by who owns or maintains it | Vendor-supplied arm controller vs. in-house application |
| **Conceptual / Analytical** | Chosen for the purpose of a model or analysis | "System of interest" in a hazard analysis |

#### System of Interest, Enabling Systems, and Context

Systems engineering standards (such as ISO/IEC/IEEE 15288) use the following vocabulary:

- **System of Interest (SoI)**: The system whose boundary is currently being analyzed and designed.
- **Enabling systems**: Systems that support the SoI during its life cycle but are not part of its operational function (test rigs, simulators, CI pipelines, manufacturing tooling).
- **Context / operating environment**: External systems, humans, and physical conditions the SoI interacts with during operation.
- **Supersystem**: A larger system of which the SoI is a component (for example, the warehouse is the supersystem of an AMR).

#### Boundary Selection Heuristics

Choosing a boundary is a design judgment. Useful heuristics:

1. **Draw boundaries where interactions are weakest** (or where interface bandwidth is lowest), consistent with near-decomposability.
2. **Draw boundaries around what you can control and verify.** Elements you cannot influence belong in the environment and should be treated as assumptions or constraints.
3. **Align boundaries with responsibility.** Every element on one side should have an owner who can be held accountable for it.
4. **Align boundaries with rate of change.** Isolate volatile parts behind stable interfaces.
5. **Align boundaries with safety and security domains.** Keep high-integrity functions separated from low-integrity ones.
6. **Prefer boundaries that are observable.** If you cannot measure or log what crosses the boundary, you cannot diagnose failures at it.
7. **Revisit the boundary when analysis questions change.** A boundary suited for throughput analysis may be wrong for hazard analysis.

**Example: Boundary shifts with purpose**

For a pick-and-place cell:

- For **cycle-time analysis**, the boundary may include the conveyor, the vision system, the robot arm, and the gripper, but exclude upstream production.
- For **safety analysis**, the boundary must expand to include human operators entering the cell, light curtains, interlocks, and maintenance procedures.
- For **cybersecurity analysis**, the boundary extends to network connections, remote access paths, and software update channels.

### Interfaces: The Boundary in Practice

An **interface** is the concrete mechanism at a boundary through which elements interact. A boundary without a specified interface is only a drawing; a specified interface turns it into an enforceable contract.

#### Interface Dimensions

| Dimension | Questions to Specify |
| --- | --- |
| **Mechanical** | Mounting pattern, tolerances, load limits, connectors |
| **Electrical / Power** | Voltage, current limits, grounding, protection, EMC |
| **Data / Signal** | Protocol, message schema, units, coordinate frames, rates |
| **Timing** | Latency bounds, jitter, update rate, deadlines, synchronization |
| **Behavioral / Semantic** | Preconditions, postconditions, error handling, state machines |
| **Safety** | Failure modes, safe states, diagnostic coverage |
| **Security** | Authentication, authorization, encryption, trust assumptions |

#### Example: A Typed Interface Contract for a Motion Subsystem

The following Python sketch expresses a subsystem boundary as an explicit contract using an abstract base class. The consumer (planner) depends only on the interface, not the implementation.

```python
from abc import ABC, abstractmethod
from dataclasses import dataclass
from enum import Enum, auto
from typing import Sequence


class MotionStatus(Enum):
    IDLE = auto()
    EXECUTING = auto()
    FAULT = auto()
    E_STOPPED = auto()


@dataclass(frozen=True)
class JointCommand:
    positions_rad: Sequence[float]   # units: radians
    max_velocity_rad_s: float        # units: rad/s
    deadline_s: float                # command must be accepted within this time


@dataclass(frozen=True)
class JointState:
    positions_rad: Sequence[float]
    velocities_rad_s: Sequence[float]
    timestamp_ns: int                # monotonic clock, nanoseconds


class MotionSubsystem(ABC):
    """Boundary contract between the planning layer and the motion layer.

    Preconditions: status() must not be FAULT or E_STOPPED to accept commands.
    Postconditions: execute() returns True only if the command was accepted,
    not necessarily completed.
    """

    @abstractmethod
    def execute(self, cmd: JointCommand) -> bool: ...

    @abstractmethod
    def state(self) -> JointState: ...

    @abstractmethod
    def status(self) -> MotionStatus: ...

    @abstractmethod
    def stop(self) -> None:
        """Must be idempotent and complete within a bounded time."""
```

**Key Points**

- Units, coordinate frames, timing, and error semantics are part of the boundary definition, not optional documentation.
- The `stop()` contract states behavioral guarantees (idempotent, bounded time) that the planner can rely on without knowing the implementation.
- Because the planner depends only on `MotionSubsystem`, the real driver can be swapped for a simulator without crossing the boundary in an unexpected way.

### Boundary Diagram

Below is a context diagram showing an AMR as the system of interest, with its environment and external interfaces.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 460" width="760" height="460" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>AMR System Boundary and Context (svg_diagram)</title>
<rect x="0" y="0" width="760" height="460" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold">AMR System Boundary and Context (svg_diagram)</text>
<rect x="200" y="60" width="360" height="350" rx="14" fill="#eef5ff" stroke="#2b5fb3" stroke-width="3" stroke-dasharray="10 5" />
<text x="380" y="84" text-anchor="middle" font-weight="bold" fill="#2b5fb3">System Boundary: AMR (System of Interest)</text>
<rect x="225" y="105" width="140" height="60" rx="8" fill="#ffffff" stroke="#333" />
<text x="295" y="130" text-anchor="middle">Perception</text>
<text x="295" y="148" text-anchor="middle" font-size="11" fill="#555">Lidar, Camera, IMU</text>
<rect x="395" y="105" width="140" height="60" rx="8" fill="#ffffff" stroke="#333" />
<text x="465" y="130" text-anchor="middle">Navigation</text>
<text x="465" y="148" text-anchor="middle" font-size="11" fill="#555">Localize, Plan</text>
<rect x="225" y="205" width="140" height="60" rx="8" fill="#ffffff" stroke="#333" />
<text x="295" y="230" text-anchor="middle">Mobility</text>
<text x="295" y="248" text-anchor="middle" font-size="11" fill="#555">Motors, Drivers</text>
<rect x="395" y="205" width="140" height="60" rx="8" fill="#ffffff" stroke="#333" />
<text x="465" y="230" text-anchor="middle">Safety</text>
<text x="465" y="248" text-anchor="middle" font-size="11" fill="#555">E-Stop, Scanner</text>
<rect x="225" y="305" width="140" height="60" rx="8" fill="#ffffff" stroke="#333" />
<text x="295" y="330" text-anchor="middle">Power</text>
<text x="295" y="348" text-anchor="middle" font-size="11" fill="#555">Battery, BMS</text>
<rect x="395" y="305" width="140" height="60" rx="8" fill="#ffffff" stroke="#333" />
<text x="465" y="330" text-anchor="middle">Comms</text>
<text x="465" y="348" text-anchor="middle" font-size="11" fill="#555">Wi-Fi, Telemetry</text>
<rect x="20" y="110" width="140" height="60" rx="8" fill="#fff4e0" stroke="#b36b00" />
<text x="90" y="135" text-anchor="middle">Fleet Manager</text>
<text x="90" y="153" text-anchor="middle" font-size="11" fill="#555">Missions, Traffic</text>
<rect x="20" y="210" width="140" height="60" rx="8" fill="#fff4e0" stroke="#b36b00" />
<text x="90" y="235" text-anchor="middle">Human Workers</text>
<text x="90" y="253" text-anchor="middle" font-size="11" fill="#555">Shared Space</text>
<rect x="20" y="310" width="140" height="60" rx="8" fill="#fff4e0" stroke="#b36b00" />
<text x="90" y="335" text-anchor="middle">Charging Dock</text>
<text x="90" y="353" text-anchor="middle" font-size="11" fill="#555">Power Source</text>
<rect x="600" y="140" width="140" height="60" rx="8" fill="#fff4e0" stroke="#b36b00" />
<text x="670" y="165" text-anchor="middle">Warehouse Floor</text>
<text x="670" y="183" text-anchor="middle" font-size="11" fill="#555">Surface, Obstacles</text>
<rect x="600" y="260" width="140" height="60" rx="8" fill="#fff4e0" stroke="#b36b00" />
<text x="670" y="285" text-anchor="middle">Pallets / Racks</text>
<text x="670" y="303" text-anchor="middle" font-size="11" fill="#555">Payload, Stations</text>
<line x1="160" y1="140" x2="200" y2="140" stroke="#333" stroke-width="2" />
<line x1="160" y1="240" x2="200" y2="240" stroke="#333" stroke-width="2" />
<line x1="160" y1="340" x2="200" y2="340" stroke="#333" stroke-width="2" />
<line x1="560" y1="170" x2="600" y2="170" stroke="#333" stroke-width="2" />
<line x1="560" y1="290" x2="600" y2="290" stroke="#333" stroke-width="2" />

<text x="380" y="440" text-anchor="middle" font-size="11" fill="#555">Solid lines crossing the dashed boundary represent interfaces (inputs and outputs).</text>

</svg>

### Decomposition Hierarchy Diagram

```mermaid
flowchart TD
    W["Warehouse Automation System (Supersystem)"]
    W --> F["Fleet Orchestrator"]
    W --> S["Station Equipment"]
    W --> R["AMR (System of Interest)"]
    R --> M["Mobility"]
    R --> P["Perception"]
    R --> N["Navigation"]
    R --> SF["Safety"]
    R --> PW["Power"]
    R --> C["Comms"]
    N --> L["Localization"]
    N --> GP["Global Planner"]
    N --> LP["Local Planner"]
    P --> LD["Lidar Driver"]
    P --> SFUS["Sensor Fusion"]
    M --> MC["Motor Control Loop"]
    M --> EN["Encoder Interface"]
```

### Coupling Patterns Across Boundaries

Not all couplings are equal. Identifying the *type* of coupling helps predict how changes and failures propagate.

| Coupling Type | Description | Robotics Example | Risk |
| --- | --- | --- | --- |
| **Data coupling** | Subsystems share only necessary data via explicit interfaces | Planner publishes `/cmd_vel`; driver subscribes | Low |
| **Stamp coupling** | Subsystems share composite structures but use only part of them | Passing a full robot state message when only pose is needed | Moderate |
| **Control coupling** | One subsystem controls another's flow via flags or modes | Planner toggles a driver's internal mode via magic values | Moderate to high |
| **Common coupling** | Subsystems share global state | Shared memory or global parameter server modified by many nodes | High |
| **Content coupling** | One subsystem depends on another's internals | Reading another module's private buffers | Very high |
| **Timing coupling** | Correctness depends on relative timing | Control loop assumes sensor arrives within 2 ms | High if not bounded |
| **Physical coupling** | Shared mechanical, thermal, or electrical paths | Motor current spikes causing sensor noise or brownouts | Often hidden |

**Key Points**

- Physical and timing couplings are frequently **implicit** and do not appear in software interface diagrams; they must be identified through analysis and testing.
- Prefer **data coupling** over the other types when defining software boundaries.
- Where coupling cannot be avoided (e.g., a shared power bus), make it **explicit**, monitor it, and budget for it.

### Conway's Law and Organizational Boundaries

Melvin Conway observed that organizations design systems whose structure mirrors their own communication structure. In practice, team boundaries often become subsystem boundaries whether or not that is architecturally optimal.

**Implications for robotics teams**

- If mechanical, electrical, and software teams rarely communicate, expect **weak interface definitions** at the electromechanical and hardware-software boundaries, which is where integration failures tend to cluster.
- The **Inverse Conway Maneuver** deliberately structures teams to match the desired architecture, rather than letting architecture be dictated by org charts.
- Cross-functional ownership of interface specifications (for example, a joint interface control document reviewed by both sides) reduces boundary defects.

### Interface Control and Documentation

In systems engineering practice, boundaries are formalized with **Interface Control Documents (ICDs)** or equivalent artifacts.

**Typical ICD contents**

1. Interface identifier and version
2. Parties on each side of the boundary (provider and consumer)
3. Physical and logical description (connector pinout, protocol, message schema)
4. Data definitions (units, ranges, coordinate frames, resolution)
5. Timing (update rate, latency, jitter, timeouts)
6. Error handling and fault behavior
7. Safety and security considerations
8. Verification method (how compliance is tested)
9. Change control (who may modify, how consumers are notified)

**Example: Message schema fragment (ROS 2 style)**



```
# MotionCommand.msg
# Interface: Planner -> Motion Controller
# Version: 1.2
# Rate: 50 Hz nominal; controller declares timeout after 100 ms without update

std_msgs/Header header        # frame_id must be "base_link"
float64[] positions_rad       # length must equal joint_count; units: radians
float64 max_velocity_rad_s    # must be > 0 and <= joint velocity limit
uint8 mode                    # 0 = position hold, 1 = trajectory follow
```

### Boundaries and Safety

Safety architecture relies heavily on well-drawn boundaries.

- **Safety partitioning**: Isolate safety-critical functions (e.g., protective stop, speed and separation monitoring) from non-safety functions so that failures or software updates in the latter cannot compromise the former. Relevant standards commonly referenced include ISO 13849-1 (performance levels), IEC 61508 and IEC 62061 (functional safety), ISO 10218 (industrial robots), and ISO 3691-4 (driverless industrial trucks). Applicability depends on the specific product and jurisdiction.
- **Freedom from interference**: A safety-rated subsystem must be demonstrably protected from interference by lower-integrity subsystems sharing hardware or software resources (memory, CPU time, communication bandwidth).
- **Independent safe state**: The safety subsystem should be able to drive the system to a safe state (e.g., remove motor torque) without depending on the correct functioning of the application software.

**Example: Layered safety boundary**



```
[Application Software]  ──requests──▶  [Motion Controller]  ──▶  [Motor Drives]
                                                                        ▲
[Safety Controller] ── safe torque off (STO) hardwired path ───────────┘
        ▲
        └── E-stop, safety scanner, door interlocks
```

The safety controller acts on the drives through an independent path, so a fault anywhere in the application or motion software does not remove the safety function.

### Boundaries and Security

Security boundaries define **trust zones** and the **conduits** between them, a concept formalized in IEC 62443 for industrial automation and control systems.

**Practices**

- Segment networks into zones (safety, control, supervisory, enterprise) and restrict conduits with firewalls or gateways.
- Apply least privilege across boundaries: a subsystem should have only the access it needs.
- Authenticate and validate everything crossing a trust boundary. Treat data from outside as untrusted, even when it originates from a "friendly" subsystem in a different zone.
- Log boundary crossings to support incident investigation.

### Boundaries in Software Architecture for Robotics

#### Process and Node Boundaries

In frameworks such as ROS 2, each **node** is a process-level (or component-level) boundary with communication through typed topics, services, and actions. Middleware (DDS implementations) provides discovery, quality-of-service policies, and transport across boundaries.

```python
# Minimal ROS 2 (rclpy) subscriber illustrating a boundary at the topic interface.
import rclpy
from rclpy.node import Node
from geometry_msgs.msg import Twist


class DriveInterface(Node):
    def __init__(self):
        super().__init__("drive_interface")
        # Boundary: this node knows only the Twist contract, not who publishes it.
        self.subscription = self.create_subscription(
            Twist, "cmd_vel", self.on_cmd, 10
        )

    def on_cmd(self, msg: Twist):
        # Validate inputs at the boundary before acting.
        if abs(msg.linear.x) > 1.5:
            self.get_logger().warn("Linear velocity command exceeds limit; clamping")
            msg.linear.x = 1.5 if msg.linear.x > 0 else -1.5
        # ... forward to motor control


def main():
    rclpy.init()
    rclpy.spin(DriveInterface())
    rclpy.shutdown()


if __name__ == "__main__":
    main()
```

**Key Points**

- **Validate at the boundary.** Clamp, range-check, and sanity-check incoming data instead of trusting upstream subsystems.
- Publisher and subscriber are decoupled in identity but coupled through the message type, QoS, and timing expectations; document all three.
- Behavior of QoS and discovery may vary by middleware implementation and configuration.

#### Real-Time vs. Non-Real-Time Boundaries

Hard real-time control loops (motor current, joint torque) should be isolated from non-deterministic components (planning, perception with variable latency, network I/O). Common mechanisms include:

- Separate processors or microcontrollers connected by a well-defined bus (CAN, EtherCAT, SPI).
- Separate threads with real-time scheduling priorities and CPU affinity on a real-time-capable OS (e.g., PREEMPT_RT Linux), with lock-free or bounded-latency communication between them.
- Hypervisor or partitioning kernels for mixed-criticality consolidation.

#### Anti-Corruption Layers

When integrating a legacy or third-party subsystem whose model differs from yours (e.g., a vendor arm controller with a proprietary protocol), introduce an **adapter** or **anti-corruption layer** at the boundary so that the foreign model does not leak into the rest of the system.

```python
class VendorArmAdapter(MotionSubsystem):
    """Translates the internal MotionSubsystem contract into vendor-specific calls."""

    def __init__(self, vendor_client):
        self._client = vendor_client

    def execute(self, cmd: JointCommand) -> bool:
        # Convert radians -> vendor units (e.g., degrees * 100), enforce limits here.
        vendor_units = [int(p * 5729.5779) for p in cmd.positions_rad]
        return self._client.send_joint_target(vendor_units)

    def state(self) -> JointState:
        raw = self._client.read_state()
        # Convert back to internal units and frames.
        ...

    def status(self) -> MotionStatus:
        ...

    def stop(self) -> None:
        self._client.halt()
```

### Analyzing Boundaries: Methods and Tools

| Method | Purpose |
| --- | --- |
| **Context diagram** | Show the SoI as a single node with external entities and flows |
| **Block definition / internal block diagrams (SysML)** | Describe structure, parts, and connections of subsystems |
| **N² (N-squared) diagram** | Matrix listing subsystems on the diagonal and interfaces in off-diagonal cells; reveals coupling density |
| **Design Structure Matrix (DSM)** | Matrix of dependencies used to cluster elements and find modular partitions |
| **Interface matrix / ICD register** | Track every interface, owner, and verification status |
| **FMEA / FTA / STPA** | Identify how failures and unsafe interactions propagate across boundaries |
| **Trade study** | Compare alternative decompositions against criteria (cost, risk, performance, modularity) |

#### N² Diagram Example

For subsystems A (Perception), B (Navigation), C (Motion), D (Safety), the N² matrix reads: the diagonal holds the subsystem, and a cell in row *i*, column *j* holds the output flowing from subsystem *i* to subsystem *j*.

|  | **Perception** | **Navigation** | **Motion** | **Safety** |
| --- | --- | --- | --- | --- |
| **Perception** | Perception | Obstacle map, pose | (none) | Raw scan for safety zones |
| **Navigation** | (none) | Navigation | Velocity commands | (none) |
| **Motion** | Odometry | Odometry, status | Motion | Motion state |
| **Safety** | (none) | Stop request | Torque-off signal | Safety |

Reading the matrix helps reveal unexpected feedback paths (e.g., Motion feeding Perception via odometry) and heavily connected subsystems that may deserve merging or a redesigned boundary.

### Common Pitfalls and Anti-Patterns

| Anti-Pattern | Description | Consequence | Mitigation |
| --- | --- | --- | --- |
| **Boundary too wide** | Including uncontrollable elements in the system | Unverifiable requirements | Move them to the environment; state assumptions |
| **Boundary too narrow** | Excluding elements that materially affect behavior (e.g., ignoring cable-induced EMI) | Integration surprises | Broaden analysis scope; include physical and timing couplings |
| **Leaky abstraction** | Consumers depend on implementation details | Changes ripple across boundaries | Tighten interfaces; hide internals |
| **Implicit interface** | Dependence on undocumented behavior (timing, ordering, defaults) | Fragile integration | Specify semantics and timing in the interface contract |
| **God subsystem** | One subsystem absorbs many responsibilities | Bottleneck for change; poor testability | Decompose by cohesive responsibilities |
| **Chatty boundary** | Excessive fine-grained interactions across a boundary | Latency, coupling, bandwidth waste | Coarsen the interface; batch or aggregate |
| **Shared mutable state** | Global variables or shared memory across subsystems | Race conditions, hidden coupling | Message passing or ownership rules |
| **Ignoring the human** | Treating operators and maintainers as outside the boundary | Usability and safety gaps | Include human roles as part of the socio-technical system |
| **Arbitrary decomposition** | Splitting by convenience or org chart only | Poor cohesion, high coupling | Justify with coupling analysis and trade studies |
| **Static thinking** | Never revisiting boundaries as requirements evolve | Architectural erosion | Review boundaries at milestones |

### Socio-Technical Boundaries

Robotic and automation systems are rarely purely technical. Operators, maintainers, safety officers, and even customers interact with and shape system behavior. A **socio-technical** view places people and procedures inside the system boundary when their actions affect outcomes.

**Examples**

- A maintenance procedure that requires lockout/tagout is part of the safety architecture.
- Operator override behaviors affect the effective autonomy level and must be included when analyzing failure modes.
- Training and documentation are enabling elements that influence system reliability.

### Worked Example: Redrawing a Boundary

**Scenario.** A team builds a robotic palletizing cell. Initially, the "robot system" boundary includes the arm, gripper, and controller, while the conveyor and pallet dispenser belong to the "line system" maintained by a different team. Field tests reveal frequent stoppages.

**Analysis**

1. Trace stoppage causes: 60% originate from pallets arriving misaligned or late (per the team's incident log in this hypothetical scenario).
2. Recognize that the arm's success depends on pallet position accuracy, an element outside the current boundary and owned by another team.
3. Options:
   - **Expand the boundary** to include the pallet dispenser and its alignment mechanism under one owner.
   - **Keep the boundary but tighten the interface**: specify pallet position tolerance (e.g., ±5 mm) and add a vision-based verification step at the boundary that rejects out-of-tolerance pallets before the arm commits.
4. Trade study: the second option preserves team ownership and adds a verification component at the boundary; the first reduces interface complexity but increases scope and coordination cost.

**Outcome (illustrative).** The team adopts the second option and formalizes an ICD specifying tolerance, arrival timing, and a "pallet not ready" signal. The boundary is unchanged, but the interface becomes explicit, monitored, and testable.

**Conclusion**

Boundaries are design decisions, not facts about nature. They should be chosen deliberately, documented as contracts, monitored at runtime, and revisited as evidence accumulates.

### Design Checklist

- [ ] Purpose of the system of interest stated in one or two sentences
- [ ] Environment and external actors enumerated (including humans and enabling systems)
- [ ] Boundary justified against control, ownership, and verification criteria
- [ ] Decomposition strategy chosen and rationale recorded
- [ ] Each subsystem has a single, cohesive responsibility
- [ ] Every boundary crossing has a specified interface (mechanical, electrical, data, timing, behavioral)
- [ ] Units, coordinate frames, rates, and error semantics documented
- [ ] Physical, thermal, power, and timing couplings identified, not just software ones
- [ ] Safety and security boundaries defined with independence arguments
- [ ] Inputs validated at each boundary; outputs constrained to contract
- [ ] Interfaces observable (logging, metrics, diagnostics)
- [ ] Interface ownership and change control assigned
- [ ] Boundaries reviewed when requirements, technology, or team structure change

### Summary

| Concept | Core Idea |
| --- | --- |
| **System** | Interacting elements organized for a purpose; behavior emerges from relationships |
| **Subsystem** | A nested system with its own purpose, boundary, and interfaces |
| **Boundary** | The line separating system from environment; defines scope, control, and responsibility |
| **Interface** | The enforceable contract at a boundary |
| **Cohesion / Coupling** | Aim for high cohesion within subsystems and low, explicit coupling between them |
| **Decomposition** | Multiple valid strategies; combine and justify them with analysis |
| **Boundary selection** | Depends on purpose; weakest-interaction, control, ownership, safety, and change-rate heuristics guide choices |

**Related Topics**

- Emergence and Emergent Behavior in Complex Systems
- Feedback Loops and Control Structures
- Modularity, Abstraction, and Information Hiding
- Interface Control Documents and Interface Management
- SysML and Model-Based Systems Engineering (MBSE)
- Design Structure Matrices and N² Analysis
- Functional Safety Partitioning and Freedom from Interference
- IEC 62443 Zones and Conduits
- Conway's Law and Team Topologies
- Hierarchical and Layered Robot Control Architectures
- System of Systems (SoS) Engineering
- STPA and Systems-Theoretic Hazard Analysis