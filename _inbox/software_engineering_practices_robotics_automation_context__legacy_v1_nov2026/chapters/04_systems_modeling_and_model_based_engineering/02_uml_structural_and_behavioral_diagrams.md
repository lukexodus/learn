## UML Structural and Behavioral Diagrams


### Overview

The **Unified Modeling Language (UML)** is a general-purpose, graphical modeling language standardized by the Object Management Group (OMG). The current specification line is UML 2.5.x (verify the latest published version). UML provides 14 diagram types that present different views of one underlying model. They fall into two families:

- **Structural diagrams** describe what the system is made of and how the parts are related: classes, objects, components, deployment nodes, packages, and extension mechanisms. They capture static structure and configuration.
- **Behavioral diagrams** describe what the system does over time: interactions, state changes, activities, and use-case-level functionality.

In robotics and automation, these two views map onto recurring engineering questions:

- Which software components, skills, and hardware nodes exist, and how are they wired? (structure)
- In what order do the mission manager, planner, safety controller, and drive exchange messages? (interaction)
- Which states can the safety function be in, and which events move it between them? (state behavior)
- How does a pick-and-place workflow branch, run in parallel, and recover from failure? (activity)

A **diagram** is a view of a **model**. The model holds the elements (a `SafetyController` class, a `Running` state) and the diagrams display selected elements and relationships. Editing an element in a UML tool should update every diagram that shows it. Drawing boxes in a general-purpose graphics tool gives only pictures and no model.

**Key Points**

- UML 2.x defines 14 diagram types: 7 structural and 7 behavioral (interaction diagrams are a sub-family of behavioral).
- Structural diagrams answer "what exists and how is it connected"; behavioral diagrams answer "what happens, in what order, under which conditions".
- Choose the diagram by the question and audience, not by habit. A class diagram cannot show message order, and a sequence diagram cannot show the full state space.
- Diagrams must be kept consistent through shared model elements: messages map to operations, events map to signals or operations, and components map to deployment artifacts.
- UML is not executable by default. Precise behavior needs explicit semantics (state machine run-to-completion rules, OCL constraints, or executable subsets such as fUML), and generated code needs a toolchain that supports it.
- For systems engineering, SysML reuses and extends much of UML. For robotics, UML is common at the software-architecture and behavior level.

### UML Diagram Taxonomy

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 400" width="800" height="400" font-family="Arial, Helvetica, sans-serif">
<rect width="800" height="400" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">UML 2.x Diagram Taxonomy (svg_diagram)</text>
<rect x="300" y="42" width="200" height="34" rx="6" fill="#eceff1" stroke="#455a64" stroke-width="1.5" />
<text x="400" y="64" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">UML Diagram</text>
<line x1="400" y1="76" x2="200" y2="108" stroke="#37474f" stroke-width="1.5" />
<line x1="400" y1="76" x2="600" y2="108" stroke="#37474f" stroke-width="1.5" />
<rect x="40" y="108" width="320" height="34" rx="6" fill="#e3f2fd" stroke="#1565c0" stroke-width="1.5" />
<text x="200" y="130" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Structural Diagrams (static)</text>
<rect x="40" y="148" width="320" height="232" rx="6" fill="#f5faff" stroke="#1565c0" stroke-width="1" />
<text x="60" y="176" font-size="13" fill="#111111">1. Class Diagram</text>
<text x="60" y="204" font-size="13" fill="#111111">2. Object Diagram</text>
<text x="60" y="232" font-size="13" fill="#111111">3. Component Diagram</text>
<text x="60" y="260" font-size="13" fill="#111111">4. Composite Structure Diagram</text>
<text x="60" y="288" font-size="13" fill="#111111">5. Deployment Diagram</text>
<text x="60" y="316" font-size="13" fill="#111111">6. Package Diagram</text>
<text x="60" y="344" font-size="13" fill="#111111">7. Profile Diagram</text>
<rect x="440" y="108" width="320" height="34" rx="6" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="600" y="130" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Behavioral Diagrams (dynamic)</text>
<rect x="440" y="148" width="320" height="232" rx="6" fill="#f6fbf6" stroke="#2e7d32" stroke-width="1" />
<text x="460" y="172" font-size="13" fill="#111111">1. Use Case Diagram</text>
<text x="460" y="198" font-size="13" fill="#111111">2. Activity Diagram</text>
<text x="460" y="224" font-size="13" fill="#111111">3. State Machine Diagram</text>
<text x="460" y="250" font-size="13" font-weight="bold" fill="#111111">Interaction Diagrams:</text>
<text x="480" y="276" font-size="13" fill="#111111">4. Sequence Diagram</text>
<text x="480" y="302" font-size="13" fill="#111111">5. Communication Diagram</text>
<text x="480" y="328" font-size="13" fill="#111111">6. Interaction Overview Diagram</text>
<text x="480" y="354" font-size="13" fill="#111111">7. Timing Diagram</text>
</svg>

| Family | Diagram | Primary Focus | Typical Robotics Question |
| --- | --- | --- | --- |
| Structural | Class | Types, attributes, operations, relationships | What are the skill, task, and safety abstractions? |
| Structural | Object | Instances and values at one moment | What is the configured state of robot `amr_01`? |
| Structural | Component | Modular parts and provided/required interfaces | Which nodes offer and consume which interfaces? |
| Structural | Composite Structure | Internal parts, ports, connectors of one element | How is a mobile manipulator assembled internally? |
| Structural | Deployment | Artifacts mapped to hardware and execution environments | What runs on the edge PC, safety PLC, and drive? |
| Structural | Package | Namespaces, grouping, dependencies | How is the model or codebase partitioned? |
| Structural | Profile | Domain-specific extensions (stereotypes, tags) | How do we mark elements as `\<\<SafetyFunction\>\>`? |
| Behavioral | Use Case | Actor goals and system functionality | Who uses the robot and for what? |
| Behavioral | Activity | Control and data flow, concurrency | How does the pick-and-place workflow branch and recover? |
| Behavioral | State Machine | Lifecycle states, events, transitions | What states can the safety controller be in? |
| Behavioral | Sequence | Message order between participants | How do the mission manager and action server interact? |
| Behavioral | Communication | Message flow emphasizing links | Which objects talk to which, in what numbered order? |
| Behavioral | Interaction Overview | Flow between interaction fragments | How are several scenarios sequenced? |
| Behavioral | Timing | State changes against a time axis | Is the stop chain within its latency budget? |

### Choosing a Diagram

| Question | Best First Choice | Complement With |
| --- | --- | --- |
| Who interacts with the system and why? | Use Case | Activity (scenarios) |
| What are the domain concepts and design types? | Class | Object (examples) |
| How is the software modularized? | Component, Package | Class |
| Where does each piece run? | Deployment | Component |
| In what order do collaborators exchange messages? | Sequence | Communication |
| What are the modes and transitions of an element? | State Machine | Timing |
| What is the workflow with branches and parallelism? | Activity | Interaction Overview |
| Does a chain of events meet a time constraint? | Timing | Sequence with time constraints |
| How do we adapt UML to our domain vocabulary? | Profile | Class |

The best abstraction level depends on the audience. Stakeholders and operators benefit most from use-case and activity views. Software and integration engineers need class, component, sequence, and state machine detail. Safety engineers need state machines, sequences with timing, and deployment allocation.

### Structural Diagrams

#### Class Diagram

A **class diagram** shows classes, interfaces, their attributes and operations, and the relationships among them. It is the most widely used UML diagram and the closest to code.

**Class notation**

A class is drawn as a box with up to three compartments: name, attributes, operations.

- Attribute syntax: `visibility name : Type [multiplicity] = default`
- Operation syntax: `visibility name(param : Type) : ReturnType`
- Visibility marks: `+` public, `-` private, `#` protected, `~` package.
- Abstract classes and operations are shown with an italic name (or the `{abstract}` property). Static members are underlined.
- **Stereotypes** in guillemets (`\<\<interface\>\>`, `\<\<enumeration\>\>`, `\<\<signal\>\>`) refine the meaning of an element.

**Relationships**

| Relationship | Notation | Meaning | Robotics Example |
| --- | --- | --- | --- |
| Association | Solid line, optional arrowhead for navigability | Structural link between instances | `Task` uses a `Skill` |
| Aggregation | Hollow diamond at the whole | Whole/part, parts may exist independently | `Fleet` holds `Robot`s |
| Composition | Filled diamond at the whole | Whole/part with exclusive ownership and lifetime | `MissionManager` owns its `Task`s |
| Generalization | Solid line, hollow triangle at the parent | "is-a", inheritance | `VacuumGripper` is a `Gripper` |
| Realization | Dashed line, hollow triangle | Class implements an interface | `NavigateSkill` realizes `Skill` |
| Dependency | Dashed line, open arrow | Uses temporarily or weakly | `MissionManager` depends on `SafetyMonitor` |

**Multiplicity** is written at association ends:

| Notation | Meaning |
| --- | --- |
| `1` | Exactly one |
| `0..1` | Optional |
| `*` or `0..*` | Zero or more |
| `1..*` | At least one |
| `2..4` | Range |

Association ends can also carry a role name and a navigability arrow. **Association classes** attach attributes to a link (for example, a `Calibration` class on the link between `Camera` and `Arm` holding a transform and a date).

**Example**

The Mermaid class diagram below models a skill-based control architecture. Mermaid's notation covers common class-diagram features but not every UML construct.

```mermaid
classDiagram
    class Skill {
        \<\<interface\>\>
        +execute(goal) Result
        +cancel() void
    }
    class NavigateSkill {
        -planner : PathPlanner
        -timeoutS : double
        +execute(goal) Result
        +cancel() void
    }
    class PickSkill {
        -gripper : Gripper
        +execute(goal) Result
        +cancel() void
    }
    class PathPlanner {
        +plan(start, goal) Path
    }
    class Gripper {
        \<\<abstract\>\>
        +open() void
        +close(forceN) bool
    }
    class VacuumGripper
    class ParallelJawGripper
    class MissionManager {
        -tasks : List~Task~
        +start() void
        +abort() void
    }
    class Task {
        +id : string
        +deadlineS : double
    }
    class SafetyMonitor {
        \<\<interface\>\>
        +isSafe() bool
    }

    Skill <|.. NavigateSkill
    Skill <|.. PickSkill
    Gripper <|-- VacuumGripper
    Gripper <|-- ParallelJawGripper
    NavigateSkill o-- PathPlanner
    PickSkill --> Gripper
    MissionManager "1" *-- "0..*" Task : owns
    Task "1" --> "1" Skill : invokes
    MissionManager ..> SafetyMonitor : queries
```

**Design guidance for robotics class models**

- Use domain types for physical quantities (`Length`, `Angle`, `Pose`, `Duration`) or record units and reference frames in names or stereotypes. Unit and frame mismatches are a frequent source of integration faults.
- Separate the **domain model** (concepts such as Order, Tote, Station) from the **design model** (skills, drivers, adapters). The two answer different questions.
- Model hardware abstraction as interfaces so simulation and real drivers can be swapped.
- Use OCL (below) or property constraints for invariants that a diagram cannot show.

**Mapping to code (typical)**

| UML Element | C++ / Python Analogue |
| --- | --- |
| Class | `class` |
| Interface | Abstract base class, pure virtual class, `Protocol` |
| Realization | Inheriting and overriding |
| Composition | Member owned by value or `unique_ptr` |
| Aggregation / association | Reference, pointer, or shared pointer |
| Dependency | Parameter, local variable, or include/import |
| Enumeration | `enum class` / `Enum` |

#### Object Diagram

An **object diagram** shows instances (objects), their attribute values, and their links at one moment. It is a snapshot of a class diagram and is useful for examples, test fixtures, and for explaining a configuration.

Instance names are written `name : Type` (underlined in formal notation).

```text
amr_01 : Robot
    serial = "0042"
    maxSpeedMps = 1.5
|-- nav : NavigateSkill
|       timeoutS = 60.0
|-- safety : SafetyMonitor
            protectiveZoneM = 2.0

order_77 : Task
    id = "T-4471"
    deadlineS = 600
    linked to --> nav
```

Object diagrams help check whether a class model can actually express a real configuration. If a real site configuration cannot be drawn as an object diagram of the class model, the class model is probably missing a concept.

#### Component Diagram

A **component diagram** shows modular parts of a system, the interfaces they **provide** and **require**, and the connectors between them. A component is a replaceable unit encapsulating behavior behind well-defined interfaces.

- **Provided interface:** drawn as a "lollipop", a service the component offers.
- **Required interface:** drawn as a "socket", a service the component needs.
- **Port:** a named interaction point on a component's boundary, which can group interfaces.
- **Assembly connector:** joins a required interface to a provided one.

Mapping to a ROS 2 style architecture: a **node** or **lifecycle node** is a component. Its **topics**, **services**, and **actions** correspond to interfaces (the message, service, and action types define the contracts). Publish and subscribe endpoints correspond to ports.

The Mermaid flowchart below approximates a UML component diagram. Mermaid has no native UML component syntax.

```mermaid
flowchart LR
    subgraph Perception["\<\<component\>\> Perception"]
        PDet["provides: IDetections"]
    end
    subgraph Planner["\<\<component\>\> Planner"]
        PReqDet["requires: IDetections"]
        PPlan["provides: IPlan"]
    end
    subgraph Executor["\<\<component\>\> TrajectoryExecutor"]
        EReqPlan["requires: IPlan"]
        EReqSafe["requires: ISafetyStatus"]
    end
    subgraph Safety["\<\<component\>\> SafetyController"]
        SSafe["provides: ISafetyStatus"]
    end

    PDet --- PReqDet
    PPlan --- EReqPlan
    SSafe --- EReqSafe
```

**Guidance**

- Define interfaces (data types, rates, latency, QoS, error semantics) before defining component internals.
- A component diagram is a design contract. Keep it aligned with the actual package and launch structure.
- Avoid one giant diagram. Use one diagram per subsystem, plus a system-level overview.

#### Composite Structure Diagram

A **composite structure diagram** shows the internal structure of a classifier: its **parts**, **ports**, and **connectors**, and how they collaborate. It differs from a component diagram by focusing on the inside of one element and on part multiplicity.

Typical uses: showing that a `MobileManipulator` contains one `Base`, one `Arm`, one `Gripper`, and a `Controller`, with connectors between named ports (for example `Arm.jointCmd` to `Controller.armOut`).

```mermaid
flowchart TB
    subgraph MM["MobileManipulator (composite)"]
        Ctrl["ctrl : Controller"]
        Base["base : DifferentialBase [1]"]
        Arm["arm : SixAxisArm [1]"]
        Grip["gripper : Gripper [1]"]
        Cam["cameras : Camera [1..2]"]
    end
    Ctrl -- "baseCmd" --> Base
    Ctrl -- "armCmd" --> Arm
    Ctrl -- "gripCmd" --> Grip
    Cam -- "images" --> Ctrl
```

The **collaboration** construct describes a set of roles cooperating to achieve a goal, independent of the concrete classes that fill the roles. It is useful for patterns such as "sensor, filter, estimator".

#### Deployment Diagram

A **deployment diagram** maps **artifacts** (executables, libraries, configuration files, models) onto **nodes** (hardware devices) and **execution environments** (operating systems, runtimes, containers), and shows the **communication paths** between nodes.

Robotics example elements:

- Nodes: edge computer, safety PLC, motor drive, lidar, cloud server.
- Execution environments: Linux with a ROS 2 distribution, container runtime, PLC runtime.
- Artifacts: node executables, container images, parameter files, trained models, PLC programs.
- Communication paths: Ethernet, EtherCAT, CAN, fieldbus (annotated with protocol and bandwidth where relevant).

```mermaid
flowchart LR
    subgraph EdgePC["\<\<device\>\> Edge Computer"]
        subgraph Linux["\<\<execution environment\>\> Linux + ROS 2"]
            A1["\<\<artifact\>\> navigation_container"]
            A2["\<\<artifact\>\> perception_model.onnx"]
            A3["\<\<artifact\>\> site_params.yaml"]
        end
    end
    subgraph SafetyPLC["\<\<device\>\> Safety PLC"]
        A4["\<\<artifact\>\> safety_program_v5"]
    end
    subgraph Drive["\<\<device\>\> Motor Drive"]
        A5["\<\<artifact\>\> drive_firmware"]
    end
    subgraph Lidar["\<\<device\>\> Safety Lidar"]
        A6["\<\<artifact\>\> scanner_firmware"]
    end

    EdgePC ---|"Ethernet"| SafetyPLC
    SafetyPLC ---|"Safe fieldbus"| Drive
    Lidar ---|"Safety I/O"| SafetyPLC
    Lidar ---|"Ethernet"| EdgePC
```

Deployment diagrams support hazard analysis (which path carries a safety signal, which node is a single point of failure), timing budgets (how many hops between detection and actuation), and release management (which artifact versions constitute a deployed configuration).

#### Package Diagram

A **package diagram** groups model elements into namespaces and shows dependencies between packages. Standard package relationships:

| Relationship | Meaning |
| --- | --- |
| `\<\<import\>\>` | Public members of the target become visible in the importing package's namespace |
| `\<\<access\>\>` | Private import, members visible but not re-exported |
| `\<\<merge\>\>` | Contents of the target are merged into the source (used in metamodeling) |
| Dependency | General "uses" relationship |

```mermaid
flowchart TD
    Mission["pkg: mission"]
    Skills["pkg: skills"]
    Planning["pkg: planning"]
    Safety["pkg: safety"]
    HAL["pkg: hardware_abstraction"]
    Common["pkg: common_types"]

    Mission -.->|import| Skills
    Skills -.->|import| Planning
    Skills -.->|import| HAL
    Mission -.->|import| Safety
    Planning -.-> Common
    Safety -.-> Common
    HAL -.-> Common
```

Good package structure has few cyclic dependencies and depends "downward" toward stable abstractions. Cyclic package dependencies are a signal of architectural erosion.

#### Profile Diagram

A **profile diagram** shows how UML is extended for a domain by defining **stereotypes**, **tag definitions** (properties of a stereotype, often called tagged values when applied), and **constraints**. A stereotype extends a UML **metaclass** (such as Class, Component, or Association).

Profiles let a team say `\<\<SafetyFunction\>\>` and attach a required performance level, without changing UML itself. SysML v1 is defined as a UML profile, and MARTE (Modeling and Analysis of Real-Time and Embedded Systems) is an OMG profile for real-time modeling. SysML v2 uses a new metamodel rather than a UML profile (verify the current status of each specification).

Illustrative profile (not a standard):

```text
\<\<profile\>\> RoboticsProfile

\<\<stereotype\>\> SafetyFunction    extends: Class, Component
    performanceLevel : PL        {a, b, c, d, e}
    maxResponseMs    : Real
    hazardRef        : String [1..*]

\<\<stereotype\>\> RosNode           extends: Component
    namespace        : String
    lifecycle        : Boolean

\<\<stereotype\>\> Topic             extends: Interface
    messageType      : String
    qos              : String

Constraint: every \<\<SafetyFunction\>\> shall have at least one hazardRef.
```

**Applying a profile:** once applied to a model, elements are marked as `\<\<SafetyFunction\>\> SafetyController {performanceLevel = d, maxResponseMs = 100}`. Tools can then check constraints and generate reports (for example, list all safety functions and their linked hazards).

### Behavioral Diagrams

#### Use Case Diagram

A **use case diagram** shows the **actors** (humans or external systems), the **use cases** (goal-oriented capabilities the system offers), and the **system boundary** (subject).

| Element | Notation | Note |
| --- | --- | --- |
| Actor | Stick figure or `\<\<actor\>\>` box | External role, not a specific individual |
| Use case | Ellipse | A goal-level function with observable value |
| Association | Line actor to use case | Actor participates in the use case |
| `\<\<include\>\>` | Dashed arrow from base to included use case | Included behavior is always executed |
| `\<\<extend\>\>` | Dashed arrow from extending to base use case | Optional or conditional addition at an extension point |
| Generalization | Solid line, hollow triangle | Specialized actor or use case |

```mermaid
flowchart LR
    OP([Operator])
    ENG([Safety Engineer])
    WMS([Warehouse System])

    subgraph Boundary["Autonomous Mobile Robot"]
        UC1([Execute Transport Mission])
        UC2([Plan Route])
        UC3([Perform Protective Stop])
        UC4([Request Human Assistance])
        UC5([Configure Safety Zones])
    end

    WMS --- UC1
    OP --- UC1
    OP --- UC4
    ENG --- UC5
    UC1 -.->|include| UC2
    UC3 -.->|extend| UC1
    UC4 -.->|extend| UC1
```

Use case diagrams are only a table of contents. The value is in the **use case descriptions** (preconditions, main flow, alternative flows, exceptions, postconditions), which are refined by activity or sequence diagrams. Use cases describe black-box behavior, so avoid naming internal design elements in them.

#### Activity Diagram

An **activity diagram** models workflows as a flow of **actions** with control flow and, optionally, data flow. Its semantics are token-based, similar to Petri nets.

| Element | Meaning |
| --- | --- |
| Initial node | Filled circle, where flow starts |
| Action | Rounded rectangle, a unit of behavior |
| Activity final | Circle with inner filled dot, ends all flows |
| Flow final | Circle with X, ends one flow only |
| Decision / merge | Diamond; guards `[condition]` on outgoing edges |
| Fork / join | Thick bar; parallel split and synchronization |
| Object node / pins | Data passed between actions |
| Partition (swimlane) | Groups actions by responsible element (robot, operator, PLC) |
| Send / accept signal, time event | Interaction with events and time |
| Interruptible region | Region that can be aborted by an event (for example, an emergency stop) |
| Exception handler | Handling of exceptions raised by an action |

```mermaid
flowchart TD
    S((Start)) --> A1["Receive transport order"]
    A1 --> D1{"Battery above 30 percent?"}
    D1 -->|"no"| A2["Navigate to charger"]
    A2 --> A3["Charge until 80 percent"]
    A3 --> D1
    D1 -->|"yes"| FK["fork"]
    FK --> B1["Navigate to pickup"]
    FK --> B2["Pre-position gripper"]
    B1 --> JN["join"]
    B2 --> JN
    JN --> C1["Pick tote"]
    C1 --> D2{"Grasp verified?"}
    D2 -->|"no, retries left"| C1
    D2 -->|"no, retries exhausted"| E1["Request human assistance"]
    D2 -->|"yes"| C2["Navigate to drop-off"]
    C2 --> C3["Place tote"]
    C3 --> F((End))
    E1 --> F
```

Activity diagrams can serve as an executable-specification style description of mission flow and are often the first step before choosing a behavior tree or a state machine implementation. Use partitions to make responsibility explicit.

#### State Machine Diagram

A **state machine diagram** models the lifecycle of one element (a class instance, a component, a device) as **states** and **transitions** triggered by **events**. It is the natural notation for modes, safety logic, and protocol behavior.

**Core notation**

| Element | Meaning |
| --- | --- |
| State | Rounded rectangle; a condition during which the element waits or performs an activity |
| Transition | Arrow labeled `trigger [guard] / effect` |
| `entry`, `exit`, `do` | Behaviors run on entering, on leaving, or while in the state |
| Initial pseudostate | Filled circle |
| Final state | Circle with inner dot |
| Choice / junction | Dynamic or static branching |
| Fork / join | Enter or leave orthogonal regions |
| History (`H`, `H*`) | Return to the last active substate (shallow or deep) |
| Composite state | State containing substates (one region or several orthogonal regions) |
| Submachine state | Reference to a reusable state machine |
| Internal transition | Reacts to an event without exiting or re-entering the state |
| Deferred event | Event held until a state that can handle it |

**Event types:** call events (operation invocation), signal events (asynchronous messages), change events (`when(condition)`), and time events (`after(duration)`, `at(time)`).

**Semantics notes**

- UML state machines use **run-to-completion** processing: an event is dispatched only after the previous event has been fully processed.
- Several details are **semantic variation points** in the standard (for example, event pool ordering), so tool behavior can differ. Generated code should be tested against the intended semantics. The OMG also publishes PSSM (Precise Semantics of UML State Machines), and tool support varies.

**Flat safety state machine**

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Running: start [not eStop]
    Running --> ProtectiveStop: personDetected / disableDrive
    ProtectiveStop --> Idle: reset [zoneClear]
    Running --> Faulted: fault / latchFault
    ProtectiveStop --> Faulted: fault / latchFault
    Faulted --> Idle: serviceReset
```

**Composite state with orthogonal regions**

Regions run concurrently: the robot's motion mode and its battery health evolve independently while both belong to `Operational`.

```mermaid
stateDiagram-v2
    [*] --> Operational
    state Operational {
        [*] --> Stopped
        Stopped --> Moving: goalReceived
        Moving --> Stopped: goalReached
        --
        [*] --> BatteryOk
        BatteryOk --> BatteryLow: socBelow20
        BatteryLow --> BatteryOk: charged
    }
    Operational --> Faulted: hardwareFault
    Faulted --> [*]
```

A transition leaving a composite state (here `hardwareFault`) applies from every substate. This "group transition" compactly captures emergency behavior that would otherwise need one transition per substate.

**Robotics guidance**

- Use state machines for **modes** (idle, manual, automatic, protective stop, fault), **communication protocols**, and **device lifecycles**.
- Make every state's response to every relevant event explicit, or state the default (ignore, defer, or fault). Unspecified event handling is a common source of safety gaps.
- Keep hierarchy shallow enough to be reviewable. For large mission logic, behavior trees or hierarchical activity models may be easier to maintain [Inference].

#### Sequence Diagram

A **sequence diagram** shows the ordered exchange of messages between **lifelines** (participants) over time, with time flowing downward.

| Element | Notation / Meaning |
| --- | --- |
| Lifeline | Vertical dashed line under a participant box |
| Execution specification | Thin rectangle on a lifeline while it is active |
| Synchronous message | Solid line, filled arrowhead; caller waits |
| Asynchronous message | Solid line, open arrowhead; caller continues |
| Reply message | Dashed line with open arrowhead |
| Create / destroy | Message to the object's box; X at end of lifeline |
| Found / lost message | Message with unknown sender or receiver |
| Gate | Message crossing the diagram frame boundary |
| State invariant | Condition that must hold at a point on a lifeline |
| Duration / time constraint | Bound on time between events, e.g. `{0..100 ms}` |

**Combined fragments** (rectangular frames with an operator):

| Operator | Meaning |
| --- | --- |
| `alt` | Alternatives with guards (if/else) |
| `opt` | Optional fragment (if without else) |
| `loop` | Repetition, with optional min/max or guard |
| `par` | Parallel operands |
| `break` | Exit the enclosing fragment |
| `critical` | Atomic region |
| `neg` | Forbidden (invalid) trace |
| `assert` | Only this trace is valid |
| `ref` | Reference to another interaction |
| `seq`, `strict` | Weak or strict sequencing |
| `ignore`, `consider` | Filter message types |

The diagram below is a simplified action-style navigation protocol (goal, feedback, result, cancel), similar in spirit to the ROS 2 action pattern. Real ROS 2 actions use separate goal, cancel, and result services plus a feedback topic, so treat this as an abstraction.

```mermaid
sequenceDiagram
    participant M as MissionManager
    participant N as NavigateActionServer
    participant S as SafetyController

    M->>N: send_goal(pose)
    N-->>M: goal_accepted
    loop every 100 ms while active
        N-)M: feedback(distance_remaining)
    end
    alt goal reached
        N-->>M: result(SUCCEEDED)
    else person enters protective zone
        S-)N: protective_stop
        N-->>M: result(ABORTED, reason)
    else cancel requested
        M->>N: cancel_goal
        N-->>M: result(CANCELED)
    end
```

**Latency budgets on sequences.** For a reaction chain, annotate each hop with a duration and check the sum against the requirement:

$$L_{e2e} = l_{detect} + l_{decide} + l_{comm} + l_{actuate} \le D_{max}$$

**Guidance**

- One sequence diagram per scenario (nominal, failure, timeout), with a `ref` to shared sub-interactions.
- Lifelines should be architecture elements (components, nodes), not every class.
- Show timeouts, retries, and error replies. A sequence diagram with only the happy path hides the failure semantics that matter in robotics.

#### Communication Diagram

A **communication diagram** shows the same kind of interaction as a sequence diagram but emphasizes **links between objects**, with messages numbered by execution order (`1`, `1.1`, `2`, and so on, using nesting for sub-calls). It is useful for seeing which participants are structurally connected.

```mermaid
flowchart LR
    M["mgr : MissionManager"]
    N["nav : NavigateSkill"]
    P["planner : PathPlanner"]
    S["safety : SafetyMonitor"]

    M -->|"1: execute(goal)"| N
    N -->|"1.1: plan(start, goal)"| P
    N -->|"1.2: isSafe()"| S
    S -->|"2: protectiveStop()"| N
```

Choose a sequence diagram when order and timing matter most, and a communication diagram when the wiring between collaborators matters most. Most tools can convert between the two views of the same interaction.

#### Interaction Overview Diagram

An **interaction overview diagram** is an activity-diagram-like flow whose nodes are **interactions** (inline sequence diagrams or references to them). It sequences and branches over several scenarios.

```mermaid
flowchart TD
    S((Start)) --> R1["ref: sd Startup and Self-Test"]
    R1 --> D1{"Self-test passed?"}
    D1 -->|"no"| R2["ref: sd Report Fault"]
    D1 -->|"yes"| R3["ref: sd Accept Mission"]
    R3 --> R4["ref: sd Execute Transport"]
    R4 --> D2{"Mission outcome"}
    D2 -->|"success"| R5["ref: sd Report Completion"]
    D2 -->|"protective stop"| R6["ref: sd Safe Stop and Recovery"]
    R6 --> R4
    R2 --> E((End))
    R5 --> E
```

#### Timing Diagram

A **timing diagram** shows state or value changes of one or more lifelines against a linear time axis, with explicit time constraints. It suits real-time, sensor-actuator, and protocol timing questions.

The ASCII sketch below (one character is about 4 ms; values are illustrative) shows a detection-to-power-off chain with a 60 ms constraint.

```text
time (ms)      0    20   40   60   80   100  120  140
PersonInZone   FALSE-----+TRUE----------------------
SafetyState    Running--------+ProtStop-----------
DrivePower     ON-----------------------+OFF------
                         +- d <= 60 ms -+
```

Timing diagrams are the clearest way to state and review a stop-time budget, a watchdog period, or a handshake with a fieldbus device. Support for timing diagrams in tools is less uniform than for sequence and state machine diagrams, so verify your tool.

### Consistency Across Diagrams

UML value comes from a single model viewed through many diagrams. Key consistency relationships:

| From | To | Rule |
| --- | --- | --- |
| Sequence message | Class operation or signal | The receiver's class shall define the operation or signal |
| Sequence message | Association or dependency | A structural path shall exist (navigability) between sender and receiver |
| State machine event | Class signal/operation | Events shall correspond to declared receptions or operations |
| Use case | Activity or sequence | Each use case is refined by at least one scenario |
| Component interface | Class realization | Provided interfaces are realized by classes inside the component |
| Component | Deployment artifact | Each component is manifested by an artifact allocated to a node |
| Class attribute (with units) | Requirement | Constrained quantities trace to requirements |
| State machine transition timing | Timing diagram | Time constraints agree |

Traceability to requirements uses dependency relationships such as `\<\<trace\>\>`, `\<\<refine\>\>`, and `\<\<derive\>\>` from the UML standard stereotypes. SysML adds `\<\<satisfy\>\>` and `\<\<verify\>\>` for requirement links (check the current SysML version in use).

### Constraints with OCL

The **Object Constraint Language (OCL)** is a declarative language for invariants, preconditions, postconditions, and derived values that diagrams cannot express graphically.

```text
context SafetyController
inv stopTimeBound: self.maxStopTimeMs <= 100

context NavigateSkill::execute(goal : Pose) : Result
pre  goalReachable: self.planner.isReachable(goal)
post finished:      result.status <> Status::RUNNING

context Robot
inv payloadLimit: self.payloadKg <= self.model.maxPayloadKg
```

Tool support for OCL evaluation varies. Some tools check constraints on models, some only store them as text.

### Practical Example: Executing a State Machine Model

The following Python sketch turns the flat safety state machine into an executable table of transitions with guards and effects. It illustrates run-to-completion processing (each event is handled fully before the next) and how unspecified events are ignored. The group transition `fault` from the composite state is flattened into one transition per source state.

```python
from dataclasses import dataclass
from typing import Callable, Optional


@dataclass(frozen=True)
class Transition:
    source: str
    event: str
    target: str
    guard: Optional[Callable[[dict], bool]] = None
    effect: Optional[Callable[[dict], None]] = None


class StateMachine:
    def __init__(self, initial, transitions):
        self.state = initial
        self.transitions = transitions
        self.ctx = {"estop": False, "zone_clear": True, "log": []}

    def dispatch(self, event):
        """Handle one event to completion. Return True if a transition fired."""
        for t in self.transitions:
            if t.source != self.state or t.event != event:
                continue
            if t.guard is not None and not t.guard(self.ctx):
                continue
            if t.effect is not None:
                t.effect(self.ctx)
            self.state = t.target
            return True
        return False  # event ignored in this state


def log(msg):
    return lambda ctx: ctx["log"].append(msg)


def build_transitions():
    ts = [
        Transition("Idle", "start", "Running",
                   guard=lambda c: not c["estop"], effect=log("drive enabled")),
        Transition("Running", "person_detected", "ProtectiveStop",
                   effect=log("drive disabled, brakes applied")),
        Transition("ProtectiveStop", "reset", "Idle",
                   guard=lambda c: c["zone_clear"], effect=log("stop cleared")),
        Transition("Faulted", "service_reset", "Idle",
                   effect=log("fault cleared by service")),
    ]
    # Flattened group transition: 'fault' applies from every operational substate
    for s in ("Running", "ProtectiveStop"):
        ts.append(Transition(s, "fault", "Faulted", effect=log("fault latched")))
    return ts


sm = StateMachine("Idle", build_transitions())

steps = [
    ("start", {}),
    ("person_detected", {"zone_clear": False}),
    ("reset", {}),                      # guard fails: zone not clear
    ("reset", {"zone_clear": True}),
    ("start", {"estop": True}),         # guard fails: e-stop active
    ("start", {"estop": False}),
    ("fault", {}),
    ("start", {}),                      # no transition defined from Faulted
]

for event, updates in steps:
    sm.ctx.update(updates)
    handled = sm.dispatch(event)
    print(f"{event} -> {sm.state} (handled={handled})")

print(sm.ctx["log"])
```

**Output**

```text
start -> Running (handled=True)
person_detected -> ProtectiveStop (handled=True)
reset -> ProtectiveStop (handled=False)
reset -> Idle (handled=True)
start -> Idle (handled=False)
start -> Running (handled=True)
fault -> Faulted (handled=True)
start -> Faulted (handled=False)
['drive enabled', 'drive disabled, brakes applied', 'stop cleared', 'drive enabled', 'fault latched']
```

The guarded `reset` shows why guards matter: restart is only permitted when the zone is clear. The ignored `start` in `Faulted` is a deliberate, visible default. In a safety-related implementation, unspecified events would be reviewed rather than silently ignored, and the safety logic itself would be implemented on certified hardware or software according to the applicable standard.

### Practical Example: Checking Sequence Messages Against a Class Model

This script performs a simple cross-diagram consistency check. It verifies that each message in a sequence diagram targets an existing class, calls a declared operation, and follows a declared association.

```python
class_model = {
    "MissionManager":   {"operations": {"start_mission", "abort"}},
    "NavigationSkill":  {"operations": {"navigate_to", "cancel"}},
    "SafetyController": {"operations": {"request_stop", "get_state"}},
    "GripperDriver":    {"operations": {"open", "close"}},
}

associations = {
    ("MissionManager", "NavigationSkill"),
    ("MissionManager", "GripperDriver"),
    ("NavigationSkill", "SafetyController"),
}

# (sender, receiver, message) in diagram order
sequence = [
    ("MissionManager",   "NavigationSkill",  "navigate_to"),
    ("NavigationSkill",  "SafetyController", "get_state"),
    ("SafetyController", "NavigationSkill",  "cancel"),
    ("MissionManager",   "GripperDriver",    "grasp"),
    ("MissionManager",   "PathPlanner",      "plan"),
]


def check(sequence, class_model, associations):
    problems = []
    for i, (src, dst, op) in enumerate(sequence, start=1):
        if dst not in class_model:
            problems.append(f"message {i}: unknown class '{dst}'")
            continue
        if op not in class_model[dst]["operations"]:
            problems.append(f"message {i}: '{dst}' has no operation '{op}'")
        if (src, dst) not in associations:
            problems.append(
                f"message {i}: no navigable association {src} -> {dst}"
            )
    return problems


issues = check(sequence, class_model, associations)
for p in issues:
    print(p)
print(f"{len(issues)} inconsistencies found")
```

**Output**

```text
message 3: no navigable association SafetyController -> NavigationSkill
message 4: 'GripperDriver' has no operation 'grasp'
message 5: unknown class 'PathPlanner'
3 inconsistencies found
```

Message 3 is a callback the class diagram does not permit, so either an association or a listener interface is missing. Message 4 calls an operation that is not declared, and message 5 references a class that is not in the model. Modeling tools perform similar checks on the real model; a scripted check like this can also run in CI on exported model data.

### Modeling Process and Practices

1. **Start with purpose.** Write the question each diagram answers and the audience. Skip diagrams that support no decision.
2. **Work top-down and iterate.** Typical order: use cases and scenarios, domain class model, component and deployment architecture, then interaction and state behavior for the critical parts.
3. **Model the risky parts in detail.** Safety logic, timing-critical chains, and integration interfaces deserve more depth than routine features.
4. **Use one model, many views.** Prefer a modeling tool with a repository over freehand drawings. Store models or their text form (for example PlantUML or Mermaid sources) in version control.
5. **Define conventions.** Naming, stereotypes, units, frames, and diagram size limits.
6. **Review models like code.** Text-based formats make diffs and pull requests practical. XMI (XML Metadata Interchange) exists for tool interchange, although round-tripping between tools is often imperfect.
7. **Link to requirements and tests.** Add trace relationships and use scenarios as the basis for acceptance tests.
8. **Keep models current.** Decide up front whether models are the source of truth (generation, reverse engineering) or documentation (updated on a schedule), and make that explicit.

**Tooling landscape (verify current features):** commercial UML/SysML tools (for example Enterprise Architect, Cameo/MagicDraw-class tools, Rhapsody), open-source tools (Eclipse Papyrus, Modelio), and text-to-diagram tools (PlantUML, Mermaid). Text tools are convenient but usually do not enforce a full UML model.

### UML and Related Modeling Languages

| Language | Relationship to UML | Robotics Relevance |
| --- | --- | --- |
| SysML (Systems Modeling Language) | v1.x is a UML profile that adds requirements, block, and parametric diagrams; v2 has a new metamodel | System-level architecture, requirements, physical interfaces |
| MARTE | UML profile for real-time and embedded modeling | Timing, schedulability annotations |
| fUML / Alf | Executable subset of UML and an action language | Executable behavior models |
| Behavior trees, statecharts (SCXML) | Alternative or complementary behavior notations | Mission and task execution |
| Domain-specific robotics languages (for example RoboChart) | Often UML-like notations with formal semantics | Verification of robotic controllers |
| AADL | Architecture description language with analyzable timing | Real-time deployment analysis |

Use UML where broad tool and skills support matter, and use SysML or a robotics-specific language where physical-system modeling or formal verification is required. Language versions and tool support evolve, so confirm currency before committing.

### Common Pitfalls and Anti-Patterns

- **Diagram as decoration:** drawing UML after the fact with no link to the code or requirements, and never updating it.
- **One diagram to show everything:** dense diagrams that serve neither stakeholders nor implementers.
- **Class diagrams without behavior:** structure that ignores state machines and sequences, hiding protocol and mode logic.
- **Happy-path-only sequences:** no timeouts, retries, error replies, or safe-state transitions.
- **Incomplete state machines:** unspecified event handling in some states, missing fault and reset paths.
- **Over-inheritance:** deep generalization hierarchies where composition and interfaces would be simpler.
- **Wrong abstraction level:** internal classes on a stakeholder-facing diagram, or vague boxes on an implementer-facing one.
- **Misused relationships:** composition and aggregation used interchangeably, or `include` and `extend` reversed.
- **Ignoring physical reality:** software-only models with no deployment view, no latency, and no hardware failure modes.
- **Missing units and frames:** attributes such as `position : double` without unit or reference frame.
- **Tool-dependent semantics:** relying on unspecified state machine details that differ between generators.
- **Model drift:** implementation evolves and the model does not.

### Review Checklist

1. Does each diagram state its purpose and audience?
2. Are structural and behavioral views consistent (messages to operations, events to signals, components to artifacts)?
3. Do class models define interfaces, multiplicities, and navigability clearly, with units and frames for physical quantities?
4. Does the component view identify provided and required interfaces with their contracts?
5. Does the deployment view show where safety-related and timing-critical elements run?
6. Are state machines complete, with explicit fault, reset, and safe-state behavior and stated guard conditions?
7. Do sequence diagrams cover nominal, timeout, and failure scenarios, with timing constraints where relevant?
8. Are use cases refined by scenarios that can be turned into tests?
9. Are stereotypes and profile extensions defined and applied consistently?
10. Are models versioned, reviewed, and traced to requirements?

**Conclusion**

UML structural diagrams (class, object, component, composite structure, deployment, package, profile) define the vocabulary, modularity, and physical allocation of a robotic or automation system. UML behavioral diagrams (use case, activity, state machine, and the interaction family of sequence, communication, interaction overview, and timing diagrams) define what the system does, in which order, and under which conditions and time bounds. Their value comes from using them together as consistent views of one model, choosing each for a specific question and audience, and tying them to requirements, code, and tests. Tool semantics, generated-code behavior, and safety implications depend on the specific toolchain, target platform, and applicable standards, so validate models and generated artifacts in the target context.

**Related Topics**

- SysML block, requirement, and parametric diagrams
- Model-driven engineering, code generation, and model transformations
- OCL and formal constraint specification
- Statecharts, SCXML, and hierarchical state machine implementation
- Behavior trees versus state machines for robot mission logic
- ROS 2 architecture modeling (nodes, topics, services, actions, lifecycle)
- UML profiles and domain-specific modeling languages
- MARTE and AADL for timing and schedulability analysis
- fUML, Alf, and executable UML semantics
- Formal verification of state machine models (model checking)
- Architecture description frameworks, viewpoints, and views
- Model versioning, diffing, and model-based traceability