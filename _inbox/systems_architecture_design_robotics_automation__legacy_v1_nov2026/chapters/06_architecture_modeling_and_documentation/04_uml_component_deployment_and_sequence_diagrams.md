## UML Component, Deployment and Sequence Diagrams


### Overview

The Unified Modeling Language (UML) is a standardized visual notation (maintained by the Object Management Group, OMG) for specifying, visualizing, and documenting software and system architectures. UML 2.x defines 14 diagram types split into **structure diagrams** (static composition) and **behavior diagrams** (dynamic interaction). This reference covers three diagrams that are central to architecture documentation for robotics and automation systems:

- **Component diagram** (structure): decomposes a system into replaceable, modular units with explicitly declared interfaces.
- **Deployment diagram** (structure): maps software artifacts onto physical or virtual execution hardware and the communication paths between them.
- **Sequence diagram** (behavior, a subtype of interaction diagram): shows time-ordered message exchange between participants.

Used together, they answer three architectural questions: *what are the parts and their contracts* (component), *where does each part run* (deployment), and *how do the parts collaborate at runtime* (sequence).

**Key Points**

- Component diagrams describe **logical modularity and contracts**; deployment diagrams describe **physical topology**; sequence diagrams describe **temporal behavior**.
- A robotics system typically has hard real-time (motor control), soft real-time (perception, planning), and non-real-time (fleet management, UI) tiers. These three diagrams are the primary means of making tier boundaries and timing-critical interactions explicit.
- Notation details below follow UML 2.5.x; tool-specific rendering (PlantUML, Mermaid, Enterprise Architect, etc.) may deviate in minor ways.

---

### Running Example System

To keep examples concrete, all diagrams below model a simplified **Autonomous Mobile Robot (AMR) for warehouse logistics**, built with a ROS 2-style publish/subscribe middleware:

- **Perception**: LiDAR driver, obstacle detector
- **Navigation**: global planner, local planner (obstacle avoidance)
- **Motion control**: velocity controller, motor driver (real-time)
- **Fleet integration**: task client communicating with a central Fleet Manager over Wi-Fi
- **Safety**: an independent safety monitor wired to an emergency stop (E-stop)

---

### Part 1: Component Diagrams

#### Purpose and Scope

A component diagram shows the **organization and dependencies among components**. A UML *component* is a modular part of a system that encapsulates its content and whose manifestation is replaceable within its environment. Its behavior is defined entirely by its **provided** and **required** interfaces, so any component conforming to the same interfaces may substitute for it.

Typical uses:

- Defining the high-level software architecture (layers, subsystems, plug-in points)
- Documenting module boundaries for team ownership and integration contracts
- Analyzing coupling and dependency direction
- Planning replacement of vendors or algorithms (e.g., swapping a planner)

#### Core Notation Elements

| Element | Notation | Meaning |
| --- | --- | --- |
| Component | Rectangle with `«component»` stereotype or a small component icon | A modular, replaceable unit |
| Provided interface | "Lollipop" (circle on a stick) | A service the component offers |
| Required interface | "Socket" (half-circle) | A service the component needs from others |
| Assembly connector | Lollipop fitted into a socket | Binds a provider to a consumer |
| Port | Small square on the component boundary | A distinct interaction point; may group interfaces |
| Delegation connector | Arrow from an outer port to an inner part | Forwards a request to an internal element |
| Dependency | Dashed arrow (`«use»`) | One element depends on another without a formal interface binding |
| Subsystem | Component stereotyped `«subsystem»` | A large-grained component composed of others |
| Artifact realization | Dashed line with hollow arrowhead | A component is realized by a physical artifact |

**Interfaces** should be defined by operations, or by messages/topics in a publish/subscribe context. In ROS 2 terms, a *topic* publisher maps naturally to a provided interface and a subscriber to a required interface, while a *service* or *action server* maps to a provided interface with request/response semantics.

#### Design Principles for Component Diagrams

1. **Depend on interfaces, not implementations.** Consumers bind to interfaces, never to a concrete component.
2. **Acyclic dependencies.** Cycles between components hinder independent testing and deployment; break them by introducing an interface owned by the consumer (dependency inversion).
3. **High cohesion, low coupling.** Group by change reason and responsibility.
4. **Explicit real-time boundaries.** Annotate components with their timing tier (for example `{tier=hard-RT}`) so scheduling constraints are visible.
5. **One abstraction level per diagram.** Avoid mixing subsystem-level and class-level components in one view; use hierarchical decomposition instead.
6. **Isolate safety functions.** Safety-critical components should have minimal, well-audited interfaces and no dependency on non-safety components.

#### Example: AMR Component Diagram

```mermaid
flowchart LR
    subgraph Perception["Perception Subsystem"]
        LIDAR["LiDAR Driver"]
        OBS["Obstacle Detector"]
    end
    subgraph Navigation["Navigation Subsystem"]
        GP["Global Planner"]
        LP["Local Planner"]
    end
    subgraph Control["Motion Control Subsystem (hard-RT)"]
        VC["Velocity Controller"]
        MD["Motor Driver"]
    end
    subgraph Fleet["Fleet Integration"]
        TC["Task Client"]
    end
    subgraph Safety["Safety Subsystem"]
        SM["Safety Monitor"]
    end

    LIDAR -- "PointCloud (provided)" --> OBS
    OBS -- "ObstacleMap (provided)" --> LP
    TC -- "GoalRequest (provided)" --> GP
    GP -- "GlobalPath (provided)" --> LP
    LP -- "VelocityCommand (provided)" --> VC
    VC -- "MotorSetpoint (provided)" --> MD
    LIDAR -- "PointCloud" --> SM
    SM -- "StopSignal (provided)" --> VC
```

The Mermaid flowchart above approximates a component diagram because it has no native lollipop/socket notation. Each labeled edge represents an assembly connector from a provider's interface to a consumer's required interface. For strict UML fidelity, use PlantUML's `component` syntax or a full UML modeling tool.

**PlantUML source for a strict UML 2 component diagram:**

```plantuml
@startuml
skinparam componentStyle uml2

package "Navigation Subsystem" {
  component [Global Planner] as GP
  component [Local Planner] as LP
}

package "Motion Control Subsystem" {
  component [Velocity Controller] as VC
  component [Motor Driver] as MD
}

interface "GlobalPath" as IGlobalPath
interface "VelocityCommand" as IVelCmd
interface "MotorSetpoint" as IMotor

GP -- IGlobalPath
LP ..> IGlobalPath : requires
LP -- IVelCmd
VC ..> IVelCmd : requires
VC -- IMotor
MD ..> IMotor : requires
@enduml
```

#### Ports and Internal Structure

A **port** groups related interfaces and gives a component distinct connection points. For example, the Velocity Controller may expose:

- Port `cmd_in`: requires `VelocityCommand`
- Port `stop_in`: requires `StopSignal` (high priority, separate from normal commands)
- Port `motor_out`: provides `MotorSetpoint`

Separating `stop_in` from `cmd_in` makes the priority path explicit and lets reviewers verify that safety input cannot be starved by normal traffic.

A component may also show its **internal structure** (parts and connectors) via delegation connectors, which relay a port's interface to an internal part. This supports layered documentation: a top-level diagram shows the black box, and a child diagram shows internals.

#### Interface Documentation Template

For every provided interface, capture the following in a companion table:

| Attribute | Example (`VelocityCommand`) |
| --- | --- |
| Name | `VelocityCommand` |
| Provider | Velocity Controller |
| Consumers | Local Planner |
| Semantics | Desired linear velocity (m/s) and angular velocity (rad/s) in the robot base frame |
| Rate | 20 Hz nominal |
| Deadline / latency budget | Delivered within 10 ms of publication |
| Failure behavior | On timeout (no message within 200 ms), the controller ramps to zero velocity |
| QoS / reliability | Best-effort, keep-last(1) *(ROS 2-style QoS; actual policy names depend on middleware)* |

**Key Points**

- Treat interface contracts, including timing and failure semantics, as first-class architectural content.
- Numeric values in the table above are illustrative and must be replaced with values derived from your system's requirements.

---

### Part 2: Deployment Diagrams

#### Purpose and Scope

A deployment diagram models the **physical architecture**: the runtime processing resources (nodes) and how software **artifacts** are allocated to them. It bridges software design and hardware/infrastructure design, which makes it especially important in robotics, where computation is split across microcontrollers, embedded computers, edge devices, and cloud servers.

Typical uses:

- Allocating components to compute hardware and verifying capacity
- Documenting network topology and protocols between nodes
- Planning deployment, provisioning, and over-the-air (OTA) updates
- Identifying single points of failure and safety-isolation boundaries
- Analyzing latency-critical communication paths

#### Core Notation Elements

| Element | Notation | Meaning |
| --- | --- | --- |
| Node | 3D box | A computational resource, either a *device* (physical) or an *execution environment* (software platform) |
| Device | Node stereotyped `«device»` | Physical hardware (e.g., an industrial PC, MCU, or sensor) |
| Execution environment | Node stereotyped `«executionEnvironment»` | Software container hosting artifacts (OS, RTOS, container runtime, JVM, ROS 2 runtime) |
| Artifact | Rectangle stereotyped `«artifact»` | A physical file: executable, library, config, container image, firmware |
| Deployment | Artifact placed inside a node, or dashed `«deploy»` arrow | Artifact is installed on the node |
| Communication path | Solid line between nodes | A link that supports communication (labeled with protocol/medium) |
| Manifestation | Dashed arrow `«manifest»` from artifact to component | The artifact physically implements the component |
| Deployment specification | Artifact/property annotation | Configuration parameters governing deployment |

#### Design Principles for Deployment Diagrams

1. **Label every communication path** with protocol and medium (e.g., `CAN 2.0B @ 1 Mbit/s`, `Ethernet / DDS`, `Wi-Fi 802.11ac / MQTT`).
2. **Separate real-time and non-real-time nodes.** Hard real-time control belongs on an MCU or a real-time-configured OS, not alongside best-effort workloads.
3. **Show safety independence.** Safety controllers should be on separate hardware with an independent stop path (hardwired where standards require it).
4. **Annotate resources** (CPU, RAM, storage, power) as tagged values where capacity analysis matters.
5. **Show trust and network boundaries**, such as on-robot network, facility Wi-Fi, and cloud, to support security review.
6. **Model artifacts, not just components,** so the diagram traces to build and release outputs (container images, firmware binaries).

#### Example: AMR Deployment Diagram

```mermaid
flowchart TB
    subgraph Cloud["Facility Server / Cloud"]
        subgraph FM["«executionEnvironment» Container Runtime"]
            FMA["«artifact» fleet-manager:1.4"]
            DB["«artifact» postgres-db"]
        end
    end

    subgraph Robot["AMR On-Board"]
        subgraph EDGE["«device» Edge Computer"]
            subgraph ROS["«executionEnvironment» Linux + ROS 2 Runtime"]
                PERC["«artifact» perception_pkg"]
                NAV["«artifact» navigation_pkg"]
                TCA["«artifact» task_client"]
            end
        end
        subgraph MCU["«device» Motion Controller MCU"]
            subgraph RTOS["«executionEnvironment» RTOS"]
                VCA["«artifact» velocity_ctrl.bin"]
                MDA["«artifact» motor_driver.bin"]
            end
        end
        subgraph SAFE["«device» Safety PLC"]
            SMA["«artifact» safety_monitor.bin"]
        end
        LIDARDEV["«device» LiDAR Sensor"]
        ESTOP["«device» E-Stop Button"]
    end

    FMA <-- "Wi-Fi / MQTT over TLS" --> TCA
    LIDARDEV -- "Ethernet / UDP" --> EDGE
    EDGE -- "CAN bus / velocity commands" --> MCU
    LIDARDEV -- "Ethernet / UDP (safety zone data)" --> SAFE
    SAFE -- "Hardwired safe-stop signal" --> MCU
    ESTOP -- "Hardwired dual-channel" --> SAFE
```

Reading the diagram:

- The **Edge Computer** hosts non-hard-real-time software (perception, navigation, and the fleet task client) on a general-purpose OS.
- The **Motion Controller MCU** runs deterministic control loops on an RTOS.
- The **Safety PLC** is an independent device with its own sensor feed and a hardwired path to the motion controller, so a failure in the Edge Computer cannot prevent a safe stop.
- Labeled links specify protocol and medium, which supports bandwidth, latency, and security analysis.

**PlantUML source for a strict UML 2 deployment diagram:**

```plantuml
@startuml
node "Facility Server" \<\<device\>\> {
  node "Container Runtime" \<\<executionEnvironment\>\> {
    artifact "fleet-manager:1.4" as FMA
  }
}

node "Edge Computer" \<\<device\>\> {
  node "Linux + ROS 2" \<\<executionEnvironment\>\> {
    artifact "navigation_pkg" as NAV
    artifact "task_client" as TCA
  }
}

node "Motion Controller MCU" \<\<device\>\> {
  node "RTOS" \<\<executionEnvironment\>\> {
    artifact "velocity_ctrl.bin" as VCA
  }
}

FMA -- TCA : \<\<Wi-Fi / MQTT+TLS\>\>
NAV -- VCA : \<\<CAN bus\>\>
@enduml
```

#### Capacity and Allocation Analysis

Deployment diagrams support quantitative checks. A simple utilization check for a node hosting $n$ periodic tasks is:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i}$$

where $C_i$ is the worst-case execution time of task $i$ and $T_i$ is its period. For a set of independent periodic tasks under rate-monotonic scheduling on a single processor, the classical Liu and Layland sufficient bound is:

$$U \le n\left(2^{1/n} - 1\right)$$

This is a sufficient (not necessary) condition and assumes idealized conditions (independent tasks, deadlines equal to periods, negligible context-switch overhead); real systems with shared resources or interrupts need more detailed analysis such as response-time analysis.

Similarly, verify link capacity: the sum of message rates times message sizes on a shared bus (e.g., CAN) must remain below the usable bandwidth with margin.

**Key Points**

- Deployment diagrams are where **timing, capacity, and fault-isolation decisions become visible and reviewable**.
- Physical topologies vary widely by platform; the node split shown (edge computer, MCU, safety PLC) is one common pattern, not a universal prescription.

---

### Part 3: Sequence Diagrams

#### Purpose and Scope

A sequence diagram shows **how participants interact over time**, emphasizing the ordering of messages. It models a single scenario (or scenario family with fragments), such as a use case, an API call chain, or a fault-handling path.

Typical uses:

- Specifying the runtime protocol between components
- Validating that interfaces from the component diagram actually support required scenarios
- Identifying latency contributors and synchronization points
- Documenting error handling, timeouts, and recovery
- Communicating scenarios to testers and non-specialist stakeholders

#### Core Notation Elements

| Element | Notation | Meaning |
| --- | --- | --- |
| Lifeline | Vertical dashed line under a labeled box | A participant's existence over time |
| Actor | Stick figure | External entity (human, external system) |
| Synchronous message | Solid line, filled arrowhead | Sender blocks awaiting reply |
| Asynchronous message | Solid line, open arrowhead | Sender continues without waiting |
| Reply message | Dashed line, open arrowhead | Return of control/data |
| Self-message | Arrow looping to the same lifeline | Internal operation |
| Activation (execution) bar | Thin rectangle on lifeline | Period during which a participant is executing |
| Creation | Message to the lifeline's head box | Participant instantiated |
| Destruction | `X` at lifeline end | Participant terminated |
| Lost / found message | Line ending in / starting from a filled circle | Message with unknown receiver or sender |
| Combined fragment | Labeled frame with operator | Control-flow structure over a set of messages |
| Interaction use | Frame labeled `ref` | Reference to another interaction |
| Duration/time constraint | Annotation, e.g., `{d < 10 ms}` | Timing requirement |

#### Combined Fragment Operators

| Operator | Meaning | Robotics example |
| --- | --- | --- |
| `alt` | Alternatives (if/else); at most one operand executes | Path found vs. path not found |
| `opt` | Optional (if without else) | Replan only if the path is blocked |
| `loop` | Repeat while guard holds | Control loop at fixed rate |
| `par` | Parallel operands (interleaving permitted) | Perception and localization run concurrently |
| `break` | Exit enclosing fragment if guard true | Abort on E-stop |
| `critical` | Atomic region | Exclusive access to a shared resource |
| `seq` / `strict` | Weak / strict ordering | Enforcing an initialization order |
| `neg` | Invalid (forbidden) traces | Motor enable before safety check passes |
| `ref` | Reference another diagram | Reuse a standard "initialize" sequence |

#### Design Principles for Sequence Diagrams

1. **One scenario per diagram.** Model the normal path separately from significant failure paths, or use `alt`/`break` sparingly.
2. **Order participants by interaction flow** (left to right), with actors on the left and infrastructure on the right.
3. **Distinguish synchronous, asynchronous, and publish/subscribe interactions.** In a pub/sub middleware, a topic publish is asynchronous and one-to-many; model it as an asynchronous message and note the topic name.
4. **Attach timing constraints** to messages where deadlines matter.
5. **Explicitly model failure and timeout behavior** for safety-related scenarios.
6. **Keep message names aligned with interface names** from the component diagram so the views remain traceable.

#### Example 1: Nominal Task Execution

```mermaid
sequenceDiagram
    actor Op as Warehouse Operator
    participant FM as Fleet Manager
    participant TC as Task Client
    participant GP as Global Planner
    participant LP as Local Planner
    participant VC as Velocity Controller
    participant MD as Motor Driver

    Op->>FM: createTransportTask(pickup, dropoff)
    FM->>TC: assignTask(taskId, goalPose) [MQTT]
    TC->>GP: GoalRequest(goalPose)
    activate GP
    GP-->>TC: GlobalPath(waypoints)
    deactivate GP
    TC-->>FM: taskAccepted(taskId)

    loop every 50 ms (20 Hz)
        GP-)LP: GlobalPath (topic)
        LP->>LP: computeVelocity(obstacleMap)
        LP-)VC: VelocityCommand (topic)
        VC->>MD: MotorSetpoint
    end

    LP-)TC: goalReached
    TC-->>FM: taskCompleted(taskId)
```

**Explanation:** The operator creates a task; the Fleet Manager delegates it over MQTT to the robot's Task Client. The Task Client requests a global path (a synchronous request/response), then the inner `loop` fragment models the periodic 20 Hz control pipeline using asynchronous (open-arrow) topic messages. On completion, the Local Planner signals success and the Task Client reports upward. The 20 Hz rate is an illustrative value.

#### Example 2: Safety Stop with Timeout Handling

```mermaid
sequenceDiagram
    participant LD as LiDAR Driver
    participant SM as Safety Monitor
    participant VC as Velocity Controller
    participant MD as Motor Driver
    participant TC as Task Client

    loop safety scan cycle
        LD-)SM: SafetyScan(zoneData)
        SM->>SM: evaluateProtectiveField()
        alt intrusion detected
            SM->>VC: StopSignal (hardwired) 
            Note over SM,VC: deadline: < 50 ms from detection
            VC->>MD: MotorSetpoint(0, brakeEngage)
            VC-)TC: safetyStopActive
        else clear
            SM-)VC: HeartbeatOK
        end
    end

    Note over VC: If no HeartbeatOK within timeout, VC treats it as a fault and ramps to zero
```

**Explanation:** The `alt` fragment separates the intrusion path from the clear path. The heartbeat design is a **fail-safe** pattern: loss of the "OK" signal is treated as a stop condition, rather than relying only on receipt of an explicit stop message. The 50 ms deadline is a placeholder; real deadlines must derive from a hazard analysis (stopping distance, speed, and reaction times).

**PlantUML source (equivalent to Example 1, abbreviated):**

```plantuml
@startuml
actor Operator as Op
participant "Fleet Manager" as FM
participant "Task Client" as TC
participant "Global Planner" as GP

Op -> FM : createTransportTask(pickup, dropoff)
FM -> TC : assignTask(taskId, goalPose)
TC -> GP : GoalRequest(goalPose)
activate GP
GP --> TC : GlobalPath(waypoints)
deactivate GP
TC --> FM : taskAccepted(taskId)
@enduml
```

#### Reading Timing from Sequence Diagrams

Message ordering is defined by UML, but **absolute timing is not** unless you add explicit constraints. To derive an end-to-end latency budget for a chain of $k$ steps:

$$L_{e2e} = \sum_{j=1}^{k} \left( L_{\text{proc},j} + L_{\text{comm},j} \right)$$

where $L_{\text{proc},j}$ is processing time at step $j$ and $L_{\text{comm},j}$ is transport latency into step $j$. Compare $L_{e2e}$ against the deadline; for periodic chains with sampling at each stage, worst-case latency can additionally include up to one period per asynchronous hand-off *(a common conservative approximation; exact bounds depend on the scheduling and middleware configuration)*.

**Key Points**

- Sequence diagrams show **order**, not duration, unless annotated.
- Model **timeouts, retries, and fault reactions** explicitly for safety and reliability arguments.
- Asynchronous pub/sub interactions differ semantically from synchronous calls; the arrowhead choice matters.

---

### Part 4: Using the Three Diagrams Together

#### Traceability Across Views

| From | To | Link mechanism |
| --- | --- | --- |
| Component | Sequence | Lifelines represent component instances; message names correspond to provided-interface operations or topics |
| Component | Deployment | An `«artifact»` `«manifest»`s a component; artifacts are placed on nodes |
| Deployment | Sequence | Communication paths constrain the latency and reliability of messages crossing node boundaries |
| Sequence | Component | Discovering a message with no provided interface reveals a missing or incomplete interface |

#### Recommended Workflow

1. **Identify key scenarios** (use cases, hazard scenarios) from requirements.
2. **Sketch a component diagram** with candidate decomposition and interfaces.
3. **Validate with sequence diagrams:** walk each scenario through the components. Missing messages or awkward ping-pong reveal interface flaws.
4. **Refine components and interfaces** based on findings.
5. **Create the deployment diagram:** allocate components to nodes considering timing tier, safety independence, and capacity.
6. **Revisit sequence diagrams** to annotate cross-node latency, protocols, and failure modes.
7. **Review as a set** for consistency, and maintain them in version control alongside the code.

#### Documentation-as-Code Practices

- Store PlantUML or Mermaid sources in the repository next to the code they describe, and render them in CI to keep diagrams from drifting.
- Version diagrams together with interface definitions (e.g., `.msg`, `.srv`, `.proto`, or OpenAPI files) so changes are reviewed jointly.
- Name elements consistently across diagrams (same component name in component, deployment, and sequence views).
- Include a short legend and a scope statement (what is deliberately omitted) on each diagram.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Diagrams at inconsistent abstraction levels | Confusing, unreviewable views | One level per diagram; use hierarchy |
| Component diagram shows class-level detail | Loses architectural intent | Move detail to class or internal-structure diagrams |
| Unlabeled communication paths in deployment diagrams | Hidden latency/bandwidth/security assumptions | Always label protocol and medium |
| Sequence diagram for every trivial call | Documentation bloat | Diagram only architecturally significant or risky scenarios |
| Ignoring failure paths | Safety and reliability gaps unexamined | Add dedicated fault/timeout scenarios |
| Treating diagrams as one-time deliverables | Drift from implementation | Keep as code, review with changes |
| Using synchronous arrows for pub/sub | Misrepresents blocking semantics | Use asynchronous notation and name the topic |
| Safety functions depending on non-safety components | Undermines safety argument | Isolate on independent nodes and interfaces |

---

### Tooling Notes

- **PlantUML**: text-based, supports strict UML component (`component`, interface lollipops), deployment (`node`, `artifact`), and sequence syntax. Suited to version control.
- **Mermaid**: text-based; strong sequence-diagram support, but component and deployment diagrams are approximated through flowcharts and lack native UML lollipop/socket notation.
- **Enterprise Architect, Cameo Systems Modeler, Papyrus**: full UML/SysML modeling with model repositories, traceability, and code/model synchronization. Papyrus is open source.
- **SysML** (a UML profile) is often preferred for cyber-physical systems; its block definition and internal block diagrams play roles analogous to component and deployment views. *[Inference: choice between UML and SysML depends on organizational standards and toolchain, not on a technical necessity.]*

---

### Conclusion

Component, deployment, and sequence diagrams form a complementary triad for architecture documentation: components define **modular structure and contracts**, deployment defines **physical allocation and topology**, and sequences define **runtime collaboration and timing-relevant behavior**. In robotics and automation, where real-time constraints, safety independence, and distributed hardware are central, these diagrams are most valuable when interface contracts include timing and failure semantics, communication paths are fully labeled, and scenarios include fault handling. Keeping the diagrams consistent, traceable, and version-controlled turns them from static illustrations into verifiable architectural assets.

**Related Topics**

- UML Class, Object, and Package Diagrams
- UML State Machine and Activity Diagrams for robot behavior modeling
- SysML Block Definition and Internal Block Diagrams
- The C4 Model for software architecture
- ROS 2 node graphs, DDS QoS profiles, and interface definition files
- Real-time scheduling analysis (rate-monotonic, earliest-deadline-first, response-time analysis)
- Functional safety architecture (ISO 13849, IEC 61508, ISO 3691-4) and safety-related diagram conventions
- Architecture Description Languages (AADL) and model-based systems engineering (MBSE)
- Architecture Decision Records (ADRs) and documentation-as-code pipelines
- Architecture views frameworks (ISO/IEC/IEEE 42010, Kruchten 4+1 View Model)