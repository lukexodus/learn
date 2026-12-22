## Hierarchy, Abstraction and Decomposition


### Overview

Three ideas form the structural backbone of every large engineered system:

- **Hierarchy** is the organization of a system into nested levels, where each level is composed of elements from the level below and contributes to the level above.
- **Abstraction** is the deliberate suppression of detail so that a component, level, or interface can be reasoned about through the properties that matter for a given purpose, while everything else is hidden.
- **Decomposition** is the act of dividing a system or problem into smaller parts that can be understood, designed, built, verified, and owned separately, and later recomposed into the whole.

They are mutually dependent. Decomposition produces the parts; hierarchy arranges them into levels; abstraction gives each part and level a simplified, stable face so that the levels can be reasoned about independently. Without abstraction, hierarchy collapses into a flat tangle of details. Without disciplined decomposition, abstraction hides the wrong things. Without hierarchy, decomposition yields an unstructured heap of parts.

In robotics and automation the payoff is concrete. A mobile manipulator has mechanical, electrical, firmware, and software concerns spanning time scales from microseconds (current loops) to hours (mission scheduling). No engineer holds all of that in mind at once. Layered architectures, interface contracts, and modular decomposition are what make such systems buildable by teams and maintainable over years.

**Key Points**

- Hierarchy, abstraction, and decomposition are **tools for managing complexity**, not sources of it. Poorly chosen ones, however, create the very complexity they were meant to control.
- Herbert Simon's observation about **near-decomposability** explains why hierarchy works: interactions within a subsystem are typically much stronger and faster than interactions between subsystems.
- Every abstraction has a cost: hidden detail can leak back as a performance, timing, or safety surprise. Architecture is largely the discipline of choosing **what to hide and what to expose**.

### Hierarchy

#### Definition and Types

A **hierarchy** is a system of elements arranged in levels, with elements at one level related to elements at adjacent levels. Several distinct kinds of hierarchy appear in systems architecture, and confusing them is a common source of design error.

| Hierarchy Type | Relationship Between Levels | Example |
| --- | --- | --- |
| **Containment (part-of / composition)** | A higher-level element is composed of lower-level elements | Robot contains arm; arm contains joint; joint contains motor, encoder, and driver |
| **Control (command)** | Higher levels issue goals or commands; lower levels execute and report | Mission planner commands navigator; navigator commands velocity controller |
| **Abstraction (layering)** | Higher levels use services of lower levels without knowing their internals | Application uses a hardware abstraction layer, which uses drivers, which use registers |
| **Specialization (is-a / inheritance)** | Lower levels are more specific variants of higher-level concepts | `MotionController` specialized to `JointController` and `CartesianController` |
| **Temporal (rate)** | Levels operate on different time scales | 10 kHz current loop, 1 kHz torque loop, 100 Hz motion loop, 10 Hz planner, 0.1 Hz scheduler |
| **Scale (spatial / organizational)** | Levels correspond to increasing physical or organizational extent | Component, subsystem, robot, cell, line, factory, supply network |

A single system usually exhibits several of these at once, and the hierarchies do not have to align. The control hierarchy may cut across the containment hierarchy: a safety controller may have authority over drives that physically belong to the motion subsystem.

#### Levels of a Robotic and Automation System

A widely used containment and scale view for automation systems runs from the physical process up to the enterprise. A common model is the Purdue Enterprise Reference Architecture, later adapted in ISA-95 and used in IEC 62443 zone models. The exact number and naming of levels differs among sources, so treat the following as an illustrative representation.

| Level | Typical Contents | Time Scale |
| --- | --- | --- |
| **Level 0: Process / Field** | Sensors, actuators, motors, drives | Microseconds to milliseconds |
| **Level 1: Basic Control** | PLCs, motion controllers, embedded firmware | Milliseconds |
| **Level 2: Area Supervisory Control** | HMI, SCADA, cell controllers, robot application logic | Milliseconds to seconds |
| **Level 3: Operations Management** | MES, scheduling, fleet orchestration, quality | Seconds to hours |
| **Level 4: Business Planning** | ERP, logistics, planning | Hours to weeks |

**Key Points**

- Each level's **time scale and information granularity** differ from its neighbors. Effective hierarchies exploit this so that upper levels can be slow and abstract while lower levels are fast and detailed.
- Levels are typically connected by **narrow, well-defined interfaces** carrying summarized information upward (status, aggregates, exceptions) and goals or setpoints downward.
- Skipping levels (a business system reaching directly into a motor drive) usually indicates an architectural violation with security and safety consequences.

#### Near-Decomposability

Herbert Simon (*The Architecture of Complexity*, 1962) argued that complex systems that evolve or are designed successfully tend to be hierarchical and **nearly decomposable**: interactions among subsystems are weak but not negligible compared with interactions inside subsystems. Two consequences follow:

1. **Short-run behavior** of each subsystem is approximately independent of the others.
2. **Long-run behavior** of each subsystem depends on the others only in an aggregate way.

Simon illustrated this with a parable of two watchmakers, Hora and Tempus. Both assemble watches of about 1000 parts. Tempus builds each watch in one continuous sequence, so an interruption destroys all partial progress. Hora builds stable sub-assemblies of about 10 parts, combines ten of those into a larger sub-assembly, and combines ten of those into a watch. Interrupted work costs Hora only the current small sub-assembly. Under Simon's illustrative assumptions (a small probability of interruption per part added), Hora finishes vastly faster than Tempus. The lesson is that **stable intermediate forms** make complex construction feasible, and the same holds for engineering and evolution.

#### Hierarchy Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 480" width="800" height="480" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>Layered Control Hierarchy of a Mobile Manipulator (svg_diagram)</title>
<rect x="0" y="0" width="800" height="480" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-size="16" font-weight="bold">Layered Control Hierarchy of a Mobile Manipulator (svg_diagram)</text>
<rect x="80" y="50" width="520" height="65" rx="10" fill="#fdeaea" stroke="#b33a3a" stroke-width="2" />
<text x="340" y="76" text-anchor="middle" font-weight="bold">Mission Layer</text>
<text x="340" y="96" text-anchor="middle" font-size="12" fill="#555">Task allocation, scheduling (about 0.1 Hz to 1 Hz)</text>
<rect x="80" y="135" width="520" height="65" rx="10" fill="#fff4e0" stroke="#b36b00" stroke-width="2" />
<text x="340" y="161" text-anchor="middle" font-weight="bold">Planning Layer</text>
<text x="340" y="181" text-anchor="middle" font-size="12" fill="#555">Path, grasp, and motion planning (about 1 Hz to 20 Hz)</text>
<rect x="80" y="220" width="520" height="65" rx="10" fill="#eef5ff" stroke="#2b5fb3" stroke-width="2" />
<text x="340" y="246" text-anchor="middle" font-weight="bold">Motion Control Layer</text>
<text x="340" y="266" text-anchor="middle" font-size="12" fill="#555">Trajectory tracking, kinematics, impedance (about 100 Hz to 1 kHz)</text>
<rect x="80" y="305" width="520" height="65" rx="10" fill="#eaf7ea" stroke="#2e7d32" stroke-width="2" />
<text x="340" y="331" text-anchor="middle" font-weight="bold">Actuator and Drive Layer</text>
<text x="340" y="351" text-anchor="middle" font-size="12" fill="#555">Torque and current loops (about 1 kHz to 20 kHz)</text>
<rect x="80" y="390" width="520" height="55" rx="10" fill="#f0f0f0" stroke="#666" stroke-width="2" />
<text x="340" y="422" text-anchor="middle" font-weight="bold">Physical Plant: motors, gearboxes, links, payload</text>
<line x1="660" y1="420" x2="660" y2="90" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<text x="700" y="260" text-anchor="middle" font-size="12" transform="rotate(90 700 260)">Status and aggregates (upward)</text>
<line x1="630" y1="90" x2="630" y2="420" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<text x="608" y="260" text-anchor="middle" font-size="12" transform="rotate(-90 608 260)">Goals and setpoints (downward)</text>
</svg>

### Abstraction

#### Definition

**Abstraction** is the process of identifying the essential characteristics of an entity relevant to a purpose and deliberately omitting the rest. An abstraction presents a **simplified model** and a **defined interface**; the omitted detail is the **implementation**. The separation between what something does (the contract) and how it does it (the mechanism) is the central mechanism of managing complexity.

An abstraction is always **relative to a purpose and an audience**. A motor is a torque source to a motion controller, a thermal mass to a thermal engineer, and a line item to a procurement analyst. None of these views is wrong; each is a different abstraction of the same physical object.

#### Kinds of Abstraction

| Kind | What Is Hidden | Robotics Example |
| --- | --- | --- |
| **Procedural / functional** | The algorithm behind an operation | `plan_path(start, goal)` hides the search algorithm |
| **Data abstraction** | The internal representation of data | A `Pose` type hides whether rotation is stored as quaternion or matrix |
| **Interface abstraction** | The provider's identity and implementation | A `RangeSensor` interface hides whether the sensor is lidar, sonar, or radar |
| **Hardware abstraction** | Device-specific registers, protocols, and quirks | A hardware abstraction layer exposes `set_torque()` regardless of the drive vendor |
| **Platform abstraction** | The operating system or middleware | A middleware API hides the transport (shared memory, UDP, DDS) |
| **Behavioral abstraction** | Internal state and timing | A state machine specification hides how transitions are implemented |
| **Model abstraction** | Physical detail in a mathematical model | A rigid-body dynamics model hides link flexibility and joint friction |
| **Architectural abstraction** | Internal structure of a subsystem | A "Perception" block hides its sensor pipeline |

#### Levels of Abstraction and Refinement

Design proceeds by **stepwise refinement**: starting from an abstract statement of what is needed and progressively adding detail. Each step adds design decisions and constraints.



```
Need:         "Move pallets between stations safely"
   ↓ refine
Function:     "Navigate", "Detect obstacles", "Lift payload", "Stop safely"
   ↓ refine
Logical arch: Navigation, Perception, Lift, Safety subsystems and their data flows
   ↓ refine
Physical arch: Lidar on front bumper, compute board in chassis, hydraulic lift, safety PLC
   ↓ refine
Implementation: Firmware, ROS 2 nodes, wiring, mounts, calibration procedures
```

**Key Points**

- Abstraction levels in systems engineering commonly move from **operational need** to **functional (logical) architecture** to **physical (allocated) architecture** to **implementation**. Keeping these separate delays commitment to specific technologies until the functional problem is understood.
- Higher levels should be **stable** while lower levels change. Volatile details belong behind stable abstractions.

#### Interfaces as Contracts

An abstraction is only useful if its contract is precise. A good interface contract specifies:

- **Signature**: inputs, outputs, types, units, coordinate frames.
- **Preconditions**: what the caller must guarantee.
- **Postconditions**: what the provider guarantees.
- **Invariants**: properties that always hold.
- **Non-functional guarantees**: timing bounds, throughput, failure behavior.
- **Error semantics**: what is reported, and how.

This is the idea of **Design by Contract**, associated with Bertrand Meyer. It can be expressed in code:

```python
from abc import ABC, abstractmethod
from dataclasses import dataclass


@dataclass(frozen=True)
class Range:
    """A single range measurement.

    distance_m : meters, in the sensor frame's +x direction
    timestamp_ns : monotonic clock, nanoseconds
    valid : False if the sensor could not produce a trustworthy reading
    """
    distance_m: float
    timestamp_ns: int
    valid: bool


class RangeSensor(ABC):
    """Abstraction over any distance-measuring device.

    Preconditions : start() has been called and stop() has not.
    Postconditions: read() returns within max_read_latency_s or raises TimeoutError.
    Invariant     : if Range.valid is True, 0 < distance_m <= max_range_m.
    """

    max_range_m: float
    max_read_latency_s: float

    @abstractmethod
    def start(self) -> None: ...

    @abstractmethod
    def stop(self) -> None: ...

    @abstractmethod
    def read(self) -> Range: ...


class UltrasonicSensor(RangeSensor):
    max_range_m = 4.0
    max_read_latency_s = 0.05

    def start(self) -> None:
        ...  # device-specific initialization hidden here

    def stop(self) -> None:
        ...

    def read(self) -> Range:
        ...  # trigger pulse, measure echo, convert to meters
        return Range(distance_m=1.23, timestamp_ns=0, valid=True)


def obstacle_ahead(sensor: RangeSensor, threshold_m: float) -> bool:
    """Depends only on the abstraction, not on any particular sensor."""
    r = sensor.read()
    return r.valid and r.distance_m < threshold_m
```

**Key Points**

- `obstacle_ahead` works with any `RangeSensor`, so a lidar-based implementation can replace the ultrasonic one without changing the caller, provided it honors the contract.
- The contract includes **units, timing, and validity semantics**. Omitting these is the most common way abstractions fail in practice.

#### Abstraction Layers in a Software Stack

```mermaid
flowchart TB
    A["Application: Task Logic and Behaviors"]
    B["Capability Layer: Navigation, Manipulation, Perception APIs"]
    C["Middleware: Messaging, Services, Scheduling"]
    D["Hardware Abstraction Layer: Uniform Device Interfaces"]
    E["Drivers and Firmware: Protocols, Registers, Timing"]
    F["Hardware: Sensors, Actuators, Compute"]
    A --> B
    B --> C
    C --> D
    D --> E
    E --> F
```

Each layer depends only on the layer directly beneath it. This restriction is the essence of a **strict layered architecture**. Relaxed layering lets a layer use any layer below it, trading purity for efficiency.

#### The Cost of Abstraction

| Cost | Explanation | Example |
| --- | --- | --- |
| **Performance overhead** | Indirection, copying, marshaling | A generic message bus adds latency versus direct shared memory |
| **Lost information** | Detail hidden from callers they later need | A generic `set_velocity()` hides acceleration limits that matter for payload stability |
| **Leaky abstraction** | Hidden detail affects observable behavior | A "reliable" network abstraction still exhibits latency spikes that break a control loop (the phrase is associated with Joel Spolsky's "Law of Leaky Abstractions") |
| **Premature abstraction** | Generalizing before understanding the variation | A universal actuator interface designed before two real actuators are known |
| **Cognitive overhead** | Too many layers make behavior hard to trace | Debugging through six wrapper layers |
| **Timing opacity** | Real-time guarantees are not expressible in the abstraction | A function signature says nothing about worst-case execution time |

**Key Points**

- **Timing, safety, and resource use** are properties that abstractions most often fail to capture. In real-time and safety-critical robotics, these must be made explicit in the interface contract, not left implicit.
- A guideline often cited in software design is to avoid generalizing until there are at least two or three concrete cases (the "rule of three"). This is a heuristic, not a law.

### Decomposition

#### Definition and Purpose

**Decomposition** divides a system, function, or problem into parts. Its purposes include:

- **Cognitive**: fit each part within human understanding.
- **Organizational**: assign parts to teams or suppliers.
- **Parallel development**: allow work to proceed concurrently.
- **Verification**: test parts in isolation before integration.
- **Reuse and replacement**: swap or reuse parts.
- **Risk isolation**: contain failures and changes.

A decomposition is only as good as the **recomposition** it permits. Parts must be combinable, through their interfaces, into a whole that meets system-level requirements.

#### Decomposition Strategies

| Strategy | Basis | Strengths | Weaknesses | Robotics Example |
| --- | --- | --- | --- | --- |
| **Functional decomposition** | What the system does | Traceable to requirements; technology-neutral | May ignore physical and reuse realities; can yield many cross-cutting interfaces | Sense, plan, act; navigate, avoid, dock |
| **Physical (structural) decomposition** | What the system is made of | Maps to bill of materials and assembly | May hide functional interactions | Chassis, drive module, arm, compute box |
| **Object-oriented decomposition** | Entities and their responsibilities | Aligns data with behavior | Can over-model; poor for control flows | `Robot`, `Joint`, `Gripper`, `Pose` classes |
| **Data-flow decomposition** | Transformations of data | Natural for pipelines | Ignores control and timing | Sensor to filter to fusion to map |
| **Behavioral (state) decomposition** | Modes and states | Captures mode-dependent logic | State explosion without hierarchy | Idle, navigating, docking, faulted (hierarchical state machine) |
| **Temporal (rate) decomposition** | Time scales | Aligns with scheduling and control design | Interactions across rates need care | Fast inner loop, slow outer loop |
| **Domain / discipline decomposition** | Engineering discipline | Matches expertise and tooling | Interfaces between disciplines are frequent failure points | Mechanical, electrical, software |
| **Change-based (information hiding) decomposition** | Likelihood and reasons for change | Localizes change; supports evolution | Requires foresight about future change | Isolate vendor-specific drive protocol in one module |
| **Risk / criticality decomposition** | Safety or security integrity | Enables partitioning and independent assurance | Adds interface overhead | Separate safety-rated from non-safety functions |
| **Organizational decomposition** | Team boundaries | Reduces coordination cost | Architecture may mirror org chart (Conway's Law) | One team per subsystem |

#### Parnas and Information Hiding

David Parnas (1972, *On the Criteria To Be Used in Decomposing Systems into Modules*) argued that modules should be defined not by the steps of processing (flowchart decomposition) but by **design decisions likely to change**. Each module hides one such decision behind an interface. This criterion, **information hiding**, underlies most modern modular design.

**Example.** Consider a robot needing to store and retrieve calibration parameters.

- *Flowchart-style decomposition*: modules for "read file", "parse", "validate", "apply". Changing the file format affects all four.
- *Information-hiding decomposition*: one `CalibrationStore` module hides the storage format and location behind `get(name)` and `set(name, value)`. Changing the format affects one module.

```python
class CalibrationStore:
    """Hides storage format and location. Callers see only named values."""

    def __init__(self, backend):
        self._backend = backend  # could be YAML file, database, EEPROM, etc.

    def get(self, name: str) -> float:
        return float(self._backend.load(name))

    def set(self, name: str, value: float) -> None:
        self._backend.save(name, float(value))
```

#### Coupling and Cohesion

Quality of a decomposition is commonly judged by **cohesion** (how strongly related the contents of a part are) and **coupling** (how strongly parts depend on each other).

| Cohesion Level (weakest to strongest) | Description |
| --- | --- |
| Coincidental | Elements grouped arbitrarily |
| Logical | Elements grouped by category but perform different functions |
| Temporal | Elements grouped because they run at the same time (e.g., "startup" module) |
| Procedural | Elements grouped because they follow a sequence |
| Communicational | Elements operate on the same data |
| Sequential | Output of one element is input of the next |
| Functional | Elements contribute to a single well-defined task |

| Coupling Level (loosest to tightest) | Description |
| --- | --- |
| Data | Parts share only necessary data via parameters |
| Stamp | Parts share composite data structures |
| Control | One part controls another's flow through flags |
| External | Parts depend on an external format, protocol, or device |
| Common | Parts share global data |
| Content | One part uses another's internals |

A widely used design goal is **high cohesion and low coupling**. A rough interaction-based measure of decomposition quality, using inter-part and intra-part interaction strengths:

$$Q = \frac{I_{\text{intra}}}{I_{\text{intra}} + I_{\text{inter}}}$$

where $I_{\text{intra}}$ is the total interaction strength within parts and $I_{\text{inter}}$ is the total across parts. Values near 1 indicate near-decomposability. This is a heuristic index for comparing alternative partitions, not a standardized metric. A related, formally defined measure used in network science is **modularity**:

$$M = \frac{1}{2m}\sum_{i,j}\left(A_{ij} - \frac{k_i k_j}{2m}\right)\delta(c_i, c_j)$$

where $A_{ij}$ is the adjacency matrix, $k_i$ the degree of node $i$, $m$ the number of edges, and $\delta(c_i, c_j) = 1$ when nodes $i$ and $j$ are in the same cluster.

#### Functional Decomposition Example: Pick-and-Place Task



```
Level 0: Move object from A to B
├── 1. Perceive
│   ├── 1.1 Acquire image
│   ├── 1.2 Detect object
│   └── 1.3 Estimate pose
├── 2. Plan
│   ├── 2.1 Select grasp
│   ├── 2.2 Plan approach trajectory
│   └── 2.3 Plan placement trajectory
├── 3. Act
│   ├── 3.1 Move to pre-grasp
│   ├── 3.2 Close gripper
│   ├── 3.3 Transport
│   └── 3.4 Release
└── 4. Verify and recover
    ├── 4.1 Confirm grasp
    ├── 4.2 Confirm placement
    └── 4.3 Handle failure
```

**Key Points**

- A functional decomposition is a **tree of functions** that is later **allocated** to physical elements. One physical element may host several functions, and one function may be distributed across several elements.
- Decomposition should stop when each leaf function is **specifiable, testable, and assignable to an owner**. Going deeper than necessary invites over-specification.

#### Hierarchical State Machines

Behavioral decomposition avoids state explosion by nesting states. A flat machine with combined modes multiplies states, while a hierarchical machine shares transitions at the parent level.

```python
from enum import Enum, auto


class Top(Enum):
    OPERATIONAL = auto()
    FAULTED = auto()


class Op(Enum):
    IDLE = auto()
    NAVIGATING = auto()
    DOCKING = auto()


class RobotFSM:
    """Two-level hierarchical state machine.

    A fault event is handled once at the top level and applies to every
    operational sub-state, instead of being duplicated on each.
    """

    def __init__(self):
        self.top = Top.OPERATIONAL
        self.sub = Op.IDLE

    def on_event(self, event: str) -> None:
        # Parent-level transition: applies regardless of sub-state.
        if event == "fault":
            self.top = Top.FAULTED
            return
        if event == "reset" and self.top is Top.FAULTED:
            self.top, self.sub = Top.OPERATIONAL, Op.IDLE
            return

        # Sub-state transitions apply only when operational.
        if self.top is Top.OPERATIONAL:
            if self.sub is Op.IDLE and event == "goal":
                self.sub = Op.NAVIGATING
            elif self.sub is Op.NAVIGATING and event == "near_dock":
                self.sub = Op.DOCKING
            elif self.sub is Op.DOCKING and event == "docked":
                self.sub = Op.IDLE
```

**Key Points**

- Handling `fault` once at the parent level is the behavioral analogue of hierarchy: shared behavior lives at the higher level, specific behavior at the lower.
- Hierarchical state machines are the basis of statecharts (Harel) and are supported by many robotics behavior frameworks.

### Hierarchical Control Architectures

Robotic control is a canonical example where hierarchy, abstraction, and decomposition converge.

#### Reactive, Deliberative, and Hybrid Layers

| Layer | Role | Characteristics |
| --- | --- | --- |
| **Reactive (low level)** | Immediate sensor-to-actuator responses | Fast, simple, robust; limited foresight |
| **Executive / sequencing (middle)** | Coordinates behaviors and manages task execution | Handles modes, monitoring, recovery |
| **Deliberative (high level)** | Planning, reasoning, goal management | Slow, model-based, global |

The **three-layer architecture** (often associated with Gat's ATLANTIS and related work, sometimes called 3T) combines these. Higher layers set goals and constraints; lower layers handle real-time details and can override upward requests when safety demands.

#### Cascade Control and Bandwidth Separation

In a cascade, an outer loop provides the setpoint to an inner loop, so decomposition follows the time-scale hierarchy:



```
Position loop (slow) ──▶ Velocity loop ──▶ Current/Torque loop (fast) ──▶ Motor
        ▲                       ▲                     ▲
    Encoder                 Encoder                Current sensor
```

A common design guideline is that each inner loop should have substantially higher bandwidth than the loop that commands it, often by a factor of roughly 3 to 10, so the outer loop can treat the inner loop as approximately instantaneous. This is the control-theoretic realization of **abstraction by time-scale separation**: the outer loop's model of the inner loop reduces to a simple gain or first-order lag. If the separation is insufficient, the abstraction leaks and the loops interact.

For an inner loop approximated as a first-order lag with bandwidth $\omega_i$, the outer loop sees:

$$G_{\text{inner}}(s) \approx \frac{1}{\tau_i s + 1}, \quad \tau_i = \frac{1}{\omega_i}$$

and the abstraction is valid when the outer loop crossover $\omega_o \ll \omega_i$. [Inference] The precise separation ratio needed depends on the plant, the required margins, and the accuracy demanded of the outer loop model.

#### Task Decomposition: Behavior Trees and Task Hierarchies

Higher-level task logic is also decomposed hierarchically. **Behavior trees** compose behaviors with sequence, fallback, and parallel nodes, and each node can itself be a subtree. **Hierarchical Task Networks (HTN)** decompose abstract tasks into subtasks via methods until primitive actions remain.



```
Task: DeliverPallet
├── Sequence
│   ├── Action: GoToPickup
│   ├── Fallback
│   │   ├── Action: LiftPallet
│   │   └── Action: RetryLiftOrAbort
│   ├── Action: GoToDropoff
│   └── Action: LowerPallet
```

The tree is both a decomposition (of the delivery task) and an abstraction (each node hides its internals).

### Hierarchy, Abstraction, and Decomposition in Systems Engineering

#### Requirements Decomposition and Allocation

System-level requirements are decomposed and allocated to subsystems, and this decomposition must preserve **traceability**.



```
System requirement: "The AMR shall stop within 1.0 m when an obstacle is detected at 1.5 m while traveling at 1.5 m/s."
   ├── Perception: "Detect a 200 mm object at 1.5 m with latency < 50 ms."
   ├── Decision:   "Command stop within 20 ms of detection."
   ├── Motion:     "Decelerate from 1.5 m/s to 0 within a defined distance."
   └── Safety:     "Independent protective stop path with response time < 100 ms."
```

A **budget** approach makes the allocation explicit. For a stopping-distance budget, the total distance is the sum of the distance traveled during latency plus the braking distance:

$$d_{\text{stop}} = v\,t_{\text{latency}} + \frac{v^2}{2a}$$

where $v$ is the travel speed, $t_{\text{latency}}$ the total latency from detection to brake onset, and $a$ the sustained deceleration. Substituting $v = 1.5$ m/s, $t_{\text{latency}} = 0.17$ s, and $a = 1.5$ m/s² gives $d_{\text{stop}} = 0.255 + 0.75 = 1.005$ m. Every subsystem's latency and deceleration contributes to a single system-level property, so allocation must be consistent across the decomposition. (Values are illustrative.)

#### Architectural Views

Because a single diagram cannot convey every concern, architectures are described through multiple **views**, each an abstraction emphasizing certain aspects.

| View | Emphasis |
| --- | --- |
| **Context** | System versus environment |
| **Functional / logical** | Functions and data flow |
| **Physical / deployment** | Hardware, allocation of software to nodes |
| **Interface** | Connections and protocols |
| **Behavioral** | Modes, states, sequences |
| **Safety / security** | Partitions, trust zones, protective functions |
| **Timing / performance** | Latency budgets, rates, resource use |

Modeling languages such as **SysML** support multiple views (block definition, internal block, requirement, activity, state machine, parametric diagrams) with consistency between them.

#### N-Squared and Design Structure Matrices

A **Design Structure Matrix (DSM)** records dependencies among elements. Reordering rows and columns to cluster mutually dependent elements near the diagonal reveals a candidate hierarchical decomposition, and off-diagonal marks outside clusters reveal coupling that violates it.



```
          A  B  C  D  E  F
      A [ A  x  .  .  .  . ]
      B [ x  B  x  .  .  . ]
      C [ .  x  C  .  .  x ]
      D [ .  .  .  D  x  . ]
      E [ .  .  .  x  E  x ]
      F [ .  .  x  .  x  F ]
```

Clusters {A, B, C} and {D, E, F} are apparent, with weak links C–F and E–F between clusters. Those inter-cluster links are the ones to define as explicit interfaces.

### Common Pitfalls and Anti-Patterns

| Anti-Pattern | Description | Consequence | Mitigation |
| --- | --- | --- | --- |
| **Decomposition by org chart only** | Boundaries follow team structure rather than coupling | Poor cohesion, chatty interfaces (Conway's Law) | Justify boundaries by coupling analysis; adjust teams to architecture where feasible |
| **Over-decomposition** | Too many tiny parts | Interface explosion, integration overhead | Stop when parts are cohesive and ownable |
| **Under-decomposition** | Monolithic "god" components | Poor testability, change ripple | Split by responsibility and change reasons |
| **Layer bypass** | Upper layers reach into lower layers directly | Hidden coupling, security and safety violations | Enforce layering rules with tooling and reviews |
| **Leaky abstraction** | Callers depend on hidden behavior (timing, ordering) | Fragile integration | Put timing and error semantics in the contract |
| **Premature abstraction** | Generalizing before variation is understood | Wrong abstractions that are costly to undo | Wait for concrete cases; refactor as patterns emerge |
| **Abstraction inversion** | Reimplementing a low-level feature on top of a high-level API that hid it | Inefficiency and complexity | Expose necessary primitives |
| **Ignoring cross-cutting concerns** | Safety, security, logging, and timing spread across all parts | Inconsistent handling | Treat as architectural concerns with dedicated mechanisms |
| **Functional decomposition without allocation** | Functions defined but not mapped to physical elements | Late discovery of infeasible allocation | Perform allocation and trade studies early |
| **Ignoring emergent interactions** | Assuming parts compose trivially | Integration surprises | Integrate early; analyze interactions across levels |
| **Single-hierarchy thinking** | Assuming one hierarchy fits all concerns | Conflicts between views | Use multiple coordinated views |

**Cross-cutting concerns** deserve emphasis. Safety, security, logging, timing, and fault handling do not respect a single decomposition. They are typically addressed through architectural mechanisms (safety partitions, security zones, common diagnostics frameworks) that cut across the primary hierarchy.

### Worked Example: Decomposing an Automated Storage-and-Retrieval Cell

**Goal.** Design a robotic cell that retrieves items from storage bins and places them in shipping containers.

**Step 1: Define the top-level abstraction (system of interest).**

*"The cell receives pick orders and outputs packed containers, satisfying throughput, safety, and accuracy requirements."*

**Step 2: Functional decomposition (level 1).**

- Receive and validate orders
- Retrieve bin
- Identify and grasp item
- Place item in container
- Present completed container
- Monitor safety and health

**Step 3: Choose a decomposition strategy and justify it.** Combine functional decomposition (for traceability) with information hiding (isolate volatile choices: gripper type, vision algorithm, bin format) and a safety-criticality partition (isolate protective functions).

**Step 4: Allocate functions to physical subsystems.**

| Function | Allocated To |
| --- | --- |
| Receive and validate orders | Cell controller (software) |
| Retrieve bin | Shuttle or conveyor subsystem |
| Identify and grasp item | Vision subsystem plus manipulator and gripper |
| Place item | Manipulator |
| Present container | Output conveyor |
| Monitor safety | Safety PLC, light curtains, safety-rated drives |

**Step 5: Define abstractions and interfaces.**

- `OrderSource`: provides validated orders (hides upstream ERP details).
- `Manipulator`: `move_to(pose)`, `grasp()`, `release()`, `stop()` (hides arm vendor).
- `VisionService`: `locate(item_id) -> Pose | None` (hides camera and algorithm).
- `BinHandler`: `present(bin_id)`, `return_bin()` (hides shuttle mechanics).
- `SafetyStatus`: `is_safe() -> bool` (read-only for non-safety software; the safety function itself is independent).

**Step 6: Establish the hierarchy of control and time scales.**

| Level | Component | Approximate Rate |
| --- | --- | --- |
| Cell supervision | Cell controller | 1 to 10 Hz |
| Task sequencing | Pick-and-place executive | 10 to 50 Hz |
| Motion | Manipulator motion controller | 1 kHz |
| Drive | Servo current loops | 10 kHz or higher |
| Safety | Safety PLC | Independent, deterministic cycle |

**Step 7: Check decomposition quality.**

- Inter-subsystem interactions are limited to defined interfaces (data coupling).
- Physical couplings (power, EMC, shared floor vibration) are identified and budgeted.
- The safety subsystem has an independent path to remove drive torque.
- Each subsystem has an owner, requirements, and a test plan.

**Step 8: Plan recomposition (integration).**

Integrate in stages: subsystem tests with mocks, software-in-the-loop, hardware-in-the-loop, cell commissioning, then throughput trials. At each stage, verify that system-level properties (throughput, safety response, accuracy) are met, since these are not guaranteed by component compliance alone.

**Conclusion.** The design is a hierarchy of levels connected by narrow interfaces, with abstractions that hide vendor and algorithm choices, and a decomposition justified by function, change likelihood, and safety criticality. Volatile decisions are contained, and the interfaces that must be specified most carefully are exactly the weak inter-cluster links.

### Design Checklist

- [ ] Purpose and audience for each abstraction stated
- [ ] Hierarchies identified by type (containment, control, abstraction, temporal) and their relationships understood
- [ ] Levels connected by narrow interfaces carrying goals downward and summarized status upward
- [ ] Decomposition strategy chosen deliberately, with rationale recorded
- [ ] Parts exhibit high cohesion and low, explicit coupling
- [ ] Volatile design decisions hidden behind stable interfaces (information hiding)
- [ ] Interface contracts specify units, frames, preconditions, postconditions, timing, and errors
- [ ] Time-scale separation between nested control loops verified
- [ ] Requirements decomposed and allocated with end-to-end traceability and budgets
- [ ] Cross-cutting concerns (safety, security, logging, diagnostics) handled by explicit mechanisms
- [ ] Layering rules enforced; layer bypass detected in reviews or tooling
- [ ] Abstraction cost (latency, overhead, hidden detail) evaluated for critical paths
- [ ] Decomposition depth stops where parts are specifiable, testable, and ownable
- [ ] Integration plan verifies recomposed system-level behavior, not only components
- [ ] Multiple architectural views maintained and kept consistent

### Summary

| Concept | Core Idea |
| --- | --- |
| **Hierarchy** | Nested levels; several coexisting types (containment, control, abstraction, temporal, scale) |
| **Near-decomposability** | Strong intra-subsystem and weak inter-subsystem interactions make hierarchical design tractable |
| **Abstraction** | Expose essential properties, hide the rest; always relative to purpose and audience |
| **Interface contract** | Precise specification of signature, conditions, invariants, timing, and errors |
| **Decomposition** | Dividing into parts by function, structure, change, time scale, risk, or discipline |
| **Cohesion and coupling** | Aim for high cohesion within parts and low, explicit coupling between them |
| **Information hiding** | Modularize around design decisions likely to change |
| **Cross-cutting concerns** | Safety, security, timing, and diagnostics require mechanisms that span the hierarchy |
| **Recomposition** | Integrate and verify that system-level properties emerge as required |
| **Pitfalls** | Leaky or premature abstractions, org-chart decomposition, layer bypass, over- and under-decomposition |

**Related Topics**

- Systems, Subsystems and Boundaries
- Emergence and Holism
- Feedback Loops and Causal Structure
- Modularity, Cohesion, and Coupling Metrics
- Layered and Hexagonal Architectures
- Interface Control Documents and Interface Management
- Design Structure Matrices and Clustering Algorithms
- Hierarchical State Machines and Statecharts
- Behavior Trees and Hierarchical Task Networks
- Three-Layer Robot Control Architectures
- Requirements Allocation and Traceability
- SysML and Multi-View Architecture Modeling
- Conway's Law and Team Topologies