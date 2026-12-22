## Architectural Views and Documentation


### Overview

A software architecture is too complex to capture in a single diagram. Different stakeholders (developers, integrators, safety engineers, operators, project managers) ask different questions, and each question is best answered by a different representation. An **architectural view** is a representation of a system from a particular perspective that addresses a specific set of stakeholder concerns. A **viewpoint** is the convention that defines how such a view is constructed and interpreted (its notation, modeling techniques, and the concerns it addresses). This concept is codified in ISO/IEC/IEEE 42010, the international standard for architecture description.

In robotics and automation, architecture documentation must communicate software structure (nodes, services, libraries), runtime behavior (threads, real-time tasks, message flows), physical deployment (embedded controllers, edge computers, PLCs, cloud fleet managers), and safety boundaries. Two widely used approaches are the **4+1 View Model** (Philippe Kruchten, 1995) and the **C4 Model** (Simon Brown). This topic covers both, along with the broader documentation practices that surround them.

**Key Points**

- A view addresses specific stakeholder concerns; no single view is sufficient.
- A viewpoint defines the rules for a view; a view is an instance of a viewpoint applied to a specific system.
- The 4+1 model organizes views by concern (logical, process, development, physical, plus scenarios).
- The C4 model organizes diagrams by level of zoom (context, containers, components, code).
- Both approaches are notation-flexible and complementary rather than mutually exclusive.
- Documentation should be kept close to the code and updated as part of normal development to avoid drift.

---

### Part 1: Foundations of Architecture Description

#### 1.1 ISO/IEC/IEEE 42010 Vocabulary

| Term | Definition |
| --- | --- |
| **Stakeholder** | An individual or group with an interest in the system (operator, safety assessor, developer, maintainer) |
| **Concern** | An interest in the system relevant to one or more stakeholders (latency, safety, maintainability) |
| **Architecture view** | A work product expressing the architecture from the perspective of specific concerns |
| **Viewpoint** | Conventions for creating, interpreting, and analyzing a view |
| **Model** | A representation (diagram, table, formal notation) used within a view |
| **Correspondence** | A relationship between elements in different views (for example, a logical component mapped to a deployed process) |
| **Rationale** | The reasoning behind architectural decisions |

#### 1.2 Why Multiple Views

Consider a robot arm cell with a vision system. A safety assessor cares which software runs on the certified safety controller. A perception engineer cares about the pipeline structure. A DevOps engineer cares about which container runs on which edge computer. These are different concerns, and a single box-and-arrow diagram that mixes them becomes unreadable and ambiguous.

#### 1.3 View Categories

Architecture views are commonly grouped into three styles (following the Software Architecture in Practice tradition):

- **Module views**: static code structure (packages, layers, dependencies).
- **Component-and-connector (C&C) views**: runtime structure (processes, message channels, data flows).
- **Allocation views**: mapping of software to non-software structures (hardware, teams, file systems).

The 4+1 model and C4 model each map onto these categories in different ways.

---

### Part 2: The 4+1 View Model

#### 2.1 Overview

The 4+1 model describes architecture using four primary views plus a fifth view (scenarios) that ties them together. Each view targets a distinct stakeholder group.

```mermaid
flowchart TD
    SC["Scenarios (Use Cases)"]
    L["Logical View (Functionality)"]
    P["Process View (Concurrency)"]
    D["Development View (Organization)"]
    PH["Physical View (Deployment)"]
    SC --- L
    SC --- P
    SC --- D
    SC --- PH
    L --> P
    L --> D
    P --> PH
    D --> PH
```

#### 2.2 Logical View

- **Audience**: end users, analysts, designers.
- **Concern**: functionality the system provides; key abstractions and their relationships.
- **Typical notation**: UML class diagrams, component diagrams, domain models.
- **Robotics example**: abstractions such as `Manipulator`, `Trajectory`, `PlanningScene`, `GraspCandidate`, and `PerceptionResult`, along with their relationships and responsibilities.

```mermaid
classDiagram
    class MotionPlanner {
        +plan(goal, scene) Trajectory
    }
    class PlanningScene {
        +obstacles
        +robotState
    }
    class Trajectory {
        +waypoints
        +duration
    }
    class ControllerInterface {
        \<\<interface\>\>
        +execute(trajectory)
    }
    MotionPlanner --> PlanningScene : reads
    MotionPlanner --> Trajectory : produces
    ControllerInterface --> Trajectory : consumes
```

#### 2.3 Process View

- **Audience**: integrators, performance engineers, real-time engineers.
- **Concern**: concurrency, synchronization, runtime behavior, throughput, latency, fault tolerance.
- **Typical notation**: UML activity and sequence diagrams, process/thread diagrams, data-flow diagrams.
- **Robotics example**: the control loop thread, sensor acquisition threads, planner process, and their communication channels; scheduling priorities; message rates.

```mermaid
sequenceDiagram
    participant Cam as Camera Driver (30 Hz)
    participant Perc as Perception Process
    participant Plan as Planner Process
    participant Ctrl as Real-Time Controller (1 kHz)
    Cam->>Perc: Image frame
    Perc->>Plan: Object poses
    Plan->>Ctrl: Trajectory setpoints
    loop Every 1 ms
        Ctrl->>Ctrl: Compute control command
    end
```

The rates shown are illustrative; actual rates depend on hardware, the middleware, and the application.

#### 2.4 Development View

- **Audience**: developers, build engineers, project managers.
- **Concern**: software organization in the development environment; module decomposition, layering, dependency rules, build structure, team ownership.
- **Typical notation**: UML package diagrams, layered diagrams, dependency graphs.
- **Robotics example**: repository layout, ROS 2 packages, shared libraries, and layer rules such as "drivers must not depend on planning."

```mermaid
flowchart TD
    APP[application_tasks] --> PLAN[motion_planning]
    APP --> PERC[perception]
    PLAN --> CORE[robot_core_library]
    PERC --> CORE
    CORE --> HAL[hardware_abstraction]
    HAL --> DRV[device_drivers]
```

#### 2.5 Physical View

- **Audience**: system engineers, operations, deployment engineers.
- **Concern**: mapping of software onto hardware; networks, nodes, redundancy, physical topology.
- **Typical notation**: UML deployment diagrams, network topology diagrams.
- **Robotics example**: safety PLC, real-time controller, GPU edge computer, fleet-management cloud service, and the network links between them (EtherCAT, Ethernet, wireless).

```mermaid
flowchart LR
    subgraph Robot
        RT[Real-Time Controller]
        EDGE[Edge Computer with GPU]
        SAFE[Safety Controller]
    end
    CAM[Camera] --> EDGE
    EDGE -->|Ethernet| RT
    RT -->|EtherCAT| DRIVES[Servo Drives]
    SAFE -->|Safety channel| DRIVES
    EDGE -->|Wi-Fi/5G| CLOUD[Fleet Manager]
```

#### 2.6 Scenarios (The "+1")

- **Purpose**: validate and illustrate the four views by showing how they work together on important use cases; also used to discover architectural elements during design.
- **Method**: choose a small set of significant scenarios; for each, trace the interaction through the logical elements, the processes that run them, the modules that implement them, and the nodes that host them.
- **Notation**: use case diagrams, sequence diagrams that combine elements from multiple views.

**Example: "Pick and place a detected object"**

1. The camera driver (Process View) publishes a frame to the perception process.
2. The perception process (Logical: `PerceptionResult`) computes an object pose.
3. The planner (Logical: `MotionPlanner`) generates a `Trajectory`.
4. The controller (Physical: real-time controller) executes setpoints while the safety controller monitors the zone.
5. Module ownership for each step is identified in the Development View.

#### 2.7 4+1 Summary Table

| View | Primary Concern | Stakeholders | Typical Diagrams | Related Category |
| --- | --- | --- | --- | --- |
| Logical | Functionality, abstractions | Users, designers | Class, component | Module |
| Process | Concurrency, performance | Integrators, RT engineers | Sequence, activity | C&C |
| Development | Code organization | Developers, managers | Package, layer | Module |
| Physical | Deployment, topology | System engineers, ops | Deployment | Allocation |
| Scenarios | Validation, integration | All | Use case, sequence | Cross-cutting |

**Key Points**

- Not every system needs every view at full detail; choose views that address real stakeholder concerns.
- Consistency between views is maintained through explicit correspondences and by the scenarios.
- The model prescribes concerns, not a specific notation; UML is common but not required.

---

### Part 3: The C4 Model

#### 3.1 Overview

The C4 model, created by Simon Brown, describes software architecture through a hierarchy of four diagram types, each zooming in one level further: **Context**, **Containers**, **Components**, and **Code**. It is intentionally notation-independent and uses simple boxes and lines with clear labels. The analogy is a map: zooming from a world view to country, city, and street level.

```mermaid
flowchart TD
    L1["Level 1: System Context (who and what interacts with the system)"]
    L2["Level 2: Containers (deployable/runnable units)"]
    L3["Level 3: Components (building blocks inside a container)"]
    L4["Level 4: Code (classes, optional)"]
    L1 -->|zoom in| L2
    L2 -->|zoom in| L3
    L3 -->|zoom in| L4
```

#### 3.2 C4 Abstractions

| Abstraction | Definition | Robotics Example |
| --- | --- | --- |
| **Person** | A human user or role | Operator, maintenance technician |
| **Software System** | The highest level of abstraction; delivers value to users | Pick-and-Place Robot System |
| **Container** | A separately runnable or deployable unit (not a Docker container specifically) | ROS 2 node group, real-time controller application, database, web UI |
| **Component** | A grouping of related functionality behind a well-defined interface inside a container | Trajectory Generator, Grasp Planner, Collision Checker |
| **Code element** | A class, function, or similar | `TrajectoryGenerator` class |

Note that "container" in C4 means an application or data store that must be running for the system to work; it does not imply Docker or any specific packaging technology.

#### 3.3 Level 1: System Context Diagram

**Purpose**: show the system as a single box and its relationships with users and external systems. Audience includes both technical and non-technical stakeholders.

```mermaid
flowchart TD
    OP["Person: Line Operator"]
    MT["Person: Maintenance Technician"]
    SYS["Software System: Pick-and-Place Robot Cell"]
    MES["External System: Manufacturing Execution System"]
    FLEET["External System: Fleet Monitoring Service"]
    OP -->|Starts jobs, views status| SYS
    MT -->|Runs diagnostics| SYS
    MES -->|Sends work orders| SYS
    SYS -->|Publishes telemetry| FLEET
```

**Guidelines**

- Focus on people and systems, not technologies or protocols.
- Every relationship line carries a short description of the interaction.
- Keep it to one page that anyone can understand.

#### 3.4 Level 2: Container Diagram

**Purpose**: show the high-level technology choices and how responsibilities are distributed across runnable units. Audience includes developers and operations staff.

```mermaid
flowchart TD
    OP["Person: Line Operator"]
    subgraph Cell["Pick-and-Place Robot Cell"]
        UI["Container: Operator UI (Web app)"]
        ORCH["Container: Task Orchestrator (C++/ROS 2)"]
        PERC["Container: Perception Service (Python, GPU)"]
        PLAN["Container: Motion Planning Service (C++)"]
        RTC["Container: Real-Time Controller (C++ on RTOS)"]
        DB[("Container: Job and Event Store (SQLite)")]
    end
    MES["External System: MES"]
    OP -->|HTTPS| UI
    UI -->|Commands, status| ORCH
    MES -->|Work orders REST| ORCH
    ORCH -->|Detect request| PERC
    ORCH -->|Plan request| PLAN
    PLAN -->|Trajectory| RTC
    ORCH -->|Persists| DB
```

**Guidelines**

- Label each container with its technology.
- Label each interaction with its intent and, where useful, protocol.
- This level is typically where most architectural discussion happens.

#### 3.5 Level 3: Component Diagram

**Purpose**: decompose a single container into its major components and show their responsibilities and interactions. Audience includes developers working on that container.

```mermaid
flowchart TD
    subgraph PlanningService["Container: Motion Planning Service"]
        API["Component: Planning API"]
        SCENE["Component: Planning Scene Manager"]
        IK["Component: Inverse Kinematics Solver"]
        TRAJ["Component: Trajectory Generator"]
        COLL["Component: Collision Checker"]
    end
    ORCH["Container: Task Orchestrator"] -->|Plan request| API
    API --> SCENE
    API --> IK
    API --> TRAJ
    TRAJ --> COLL
    IK --> COLL
    SCENE --> COLL
    TRAJ -->|Trajectory| RTC["Container: Real-Time Controller"]
```

**Guidelines**

- Show only components that matter for understanding; do not diagram every class.
- Name responsibilities, not just nouns.

#### 3.6 Level 4: Code Diagram

**Purpose**: optionally show implementation detail for an important component, using UML class diagrams, entity-relationship diagrams, or IDE-generated diagrams. Brown recommends this level only when it adds value and ideally generated automatically from code, because hand-maintained code diagrams drift quickly.

#### 3.7 Supplementary C4 Diagrams

| Diagram | Purpose | Robotics Example |
| --- | --- | --- |
| **System Landscape** | Shows all systems in an organization or enterprise scope | Factory-wide view of all robot cells, MES, ERP |
| **Dynamic** | Shows runtime interaction for a scenario (numbered steps) | Sequence of a pick operation across containers |
| **Deployment** | Maps containers to infrastructure nodes | Containers mapped to edge PC, RT controller, cloud |

```mermaid
flowchart LR
    subgraph EdgePC["Deployment Node: Edge Computer (Ubuntu, GPU)"]
        P["Perception Service"]
        O["Task Orchestrator"]
        PL["Motion Planning Service"]
    end
    subgraph RTNode["Deployment Node: Real-Time Controller (RTOS)"]
        R["Real-Time Controller App"]
    end
    subgraph Cloud["Deployment Node: Cloud"]
        F["Fleet Monitoring Service"]
    end
    PL -->|Ethernet| R
    O -->|MQTT over TLS| F
```

#### 3.8 C4 Notation Guidance

- Every element has a **name**, **type**, **technology** (where relevant), and a short **description**.
- Every diagram has a **title** stating its type and scope (for example, "Container diagram for Pick-and-Place Robot Cell").
- Include a **legend/key** explaining shapes, colors, and line styles, even when the notation seems obvious.
- Avoid ambiguous, unlabeled arrows; make the direction reflect the dependency or data flow and label it.
- Consistent use of color and shape helps, but meaning should not depend on color alone.

---

### Part 4: Comparing and Combining 4+1 and C4

| Aspect | 4+1 View Model | C4 Model |
| --- | --- | --- |
| Organizing principle | Stakeholder concern (perspective) | Level of abstraction (zoom) |
| Number of views | Four plus scenarios | Four levels plus supplementary diagrams |
| Notation | UML commonly assumed, not mandated | Notation-independent, simple boxes and lines |
| Runtime concurrency | Dedicated Process View | Not a dedicated level; use dynamic diagrams or supplementary notes |
| Deployment | Physical View | Deployment diagram (supplementary) |
| Code organization | Development View | Component/Code levels, plus repository documentation |
| Validation via use cases | Scenarios (+1) | Dynamic diagrams |
| Best for | Systems where concurrency and deployment concerns dominate | Communicating structure to mixed audiences at multiple zoom levels |

#### 4.1 Mapping Between Them

| C4 Element | Closest 4+1 View |
| --- | --- |
| System Context | Scenarios / high-level Logical |
| Container | Logical, Process, and Physical (containers are runtime units placed on nodes) |
| Component | Logical and Development |
| Code | Development |
| Deployment diagram | Physical |
| Dynamic diagram | Process and Scenarios |

This mapping is approximate; the two models were designed with different organizing ideas, so correspondences are interpretive.

#### 4.2 Practical Combination Strategy

1. Start with C4 Levels 1 and 2 to establish shared understanding of scope and major building blocks.
2. Add a Process-style view (sequence or timing diagrams, thread/task tables) for real-time and concurrent behavior that C4 does not natively emphasize.
3. Add a Deployment diagram mapping containers to hardware nodes.
4. Add C4 Level 3 diagrams only for containers that are complex or risky.
5. Use scenarios (dynamic diagrams) to validate the set of views on the most architecturally significant use cases.

---

### Part 5: Documentation Practices

#### 5.1 Documenting Beyond Diagrams

Views are necessary but not sufficient. A useful architecture document also includes:

- **Element catalog**: for each element, its responsibilities, interfaces, properties, and constraints.
- **Interface documentation**: message types, service definitions, timing and rate expectations, error behavior.
- **Rationale**: why key decisions were made and which alternatives were rejected.
- **Constraints and drivers**: the requirements and quality attribute scenarios that shaped the design.
- **Cross-view mapping**: how elements in one view relate to elements in another.
- **Variability and configuration**: how the architecture supports hardware or product variants.

#### 5.2 Architecture Decision Records (ADRs)

An ADR captures a single significant decision in a short, versioned document stored with the code.

**Example**

```markdown
# ADR-007: Use a Separate Real-Time Controller for the Servo Loop

## Status
Accepted

## Context
The 1 kHz servo loop requires bounded jitter. The edge computer runs a
general-purpose OS with GPU workloads that may interfere with timing.

## Decision
Run the servo loop on a dedicated controller under an RTOS. The edge
computer sends trajectory setpoints over Ethernet.

## Consequences
+ Bounded, testable timing on the control path.
+ Fault isolation between perception workloads and control.
- Additional hardware cost and an extra network interface to maintain.
- Requires a defined, versioned setpoint interface between the two nodes.
```

#### 5.3 Docs-as-Code and Diagrams-as-Code

Keeping documentation in version control alongside source code reduces drift. Common approaches include:

- Text-based diagram tools (Mermaid, PlantUML, Structurizr DSL, D2) so diagrams are diffable and reviewable.
- Generating diagrams from a single model so that different views stay consistent.
- Reviewing documentation changes in the same pull requests as code changes.

**Example: Structurizr DSL (single model, multiple views)**

```text
workspace "Pick-and-Place Robot Cell" {

    model {
        operator = person "Line Operator" "Runs and monitors jobs"
        mes = softwareSystem "MES" "Manufacturing Execution System" "External"

        cell = softwareSystem "Pick-and-Place Robot Cell" "Picks and places parts" {
            ui = container "Operator UI" "Job control and status" "Web app"
            orchestrator = container "Task Orchestrator" "Coordinates tasks" "C++/ROS 2"
            planner = container "Motion Planning Service" "Plans trajectories" "C++"
            rtc = container "Real-Time Controller" "Servo loop" "C++/RTOS"
        }

        operator -> ui "Uses"
        ui -> orchestrator "Sends commands"
        mes -> orchestrator "Sends work orders"
        orchestrator -> planner "Requests plans"
        planner -> rtc "Sends trajectories"
    }

    views {
        systemContext cell "Context" {
            include *
            autolayout lr
        }
        container cell "Containers" {
            include *
            autolayout lr
        }
        theme default
    }
}
```

Syntax details can vary across Structurizr versions; consult the current Structurizr DSL language reference when adopting it.

#### 5.4 Generating a Development View from Code

The following Python snippet builds a simple package dependency listing from a ROS 2-style workspace by parsing `package.xml` files. It can feed a diagram tool to keep the Development View current.

**Example**

```python
import pathlib
import xml.etree.ElementTree as ET


def read_package_deps(package_xml: pathlib.Path):
    root = ET.parse(package_xml).getroot()
    name = root.findtext("name")
    deps = set()
    for tag in ("depend", "build_depend", "exec_depend"):
        for node in root.findall(tag):
            if node.text:
                deps.add(node.text.strip())
    return name, deps


def build_graph(workspace: pathlib.Path):
    graph = {}
    for pkg_xml in workspace.rglob("package.xml"):
        name, deps = read_package_deps(pkg_xml)
        graph[name] = deps
    internal = set(graph)
    return {n: sorted(d & internal) for n, d in graph.items()}


def to_mermaid(graph):
    lines = ["flowchart TD"]
    for pkg, deps in sorted(graph.items()):
        if not deps:
            lines.append(f"    {pkg}")
        for dep in deps:
            lines.append(f"    {pkg} --> {dep}")
    return "\n".join(lines)


if __name__ == "__main__":
    graph = build_graph(pathlib.Path("./src"))
    print(to_mermaid(graph))
```

**Output**

```text
flowchart TD
    motion_planning --> robot_core
    perception --> robot_core
    robot_core --> hardware_abstraction
    hardware_abstraction
```

The actual output depends on the packages present in the workspace.

#### 5.5 Enforcing Development View Rules

A documented layering rule is more valuable when automatically checked. A simple check can fail the build when a forbidden dependency appears.

**Example**

```python
FORBIDDEN = {
    ("device_drivers", "motion_planning"),
    ("hardware_abstraction", "perception"),
}


def check_layer_rules(graph):
    violations = []
    for pkg, deps in graph.items():
        for dep in deps:
            if (pkg, dep) in FORBIDDEN:
                violations.append((pkg, dep))
    return violations


violations = check_layer_rules({
    "device_drivers": ["motion_planning"],
    "motion_planning": ["robot_core"],
})
for pkg, dep in violations:
    print(f"VIOLATION: {pkg} must not depend on {dep}")
```

**Output**

```text
VIOLATION: device_drivers must not depend on motion_planning
```

---

### Part 6: Views for Robotics-Specific Concerns

Standard view sets can be extended with viewpoints tailored to robotics and automation concerns.

| Additional View | Concern | Content |
| --- | --- | --- |
| **Safety view** | Hazard containment and safety integrity | Safety functions, safety-rated vs non-safety-rated components, independent channels, safe-state behavior |
| **Timing/real-time view** | Deadlines, jitter, scheduling | Task periods, priorities, worst-case execution time budgets, end-to-end latency chains |
| **Data flow view** | Sensor-to-actuator information paths | Topics, message types, rates, QoS settings |
| **Coordinate frame view** | Spatial relationships | Frame tree (world, base, tool, camera), transform sources and rates |
| **Security view** | Trust boundaries and threats | Network zones, authentication points, data protection |
| **Behavior/state view** | Modes and mission logic | State machines or behavior trees for operating modes (idle, teach, auto, fault) |

**Example: Timing budget table**

| Stage | Budget (ms) | Notes |
| --- | --- | --- |
| Sensor acquisition | 5 | Includes driver and timestamping |
| Perception | 20 | GPU inference |
| Planning | 10 | Per request, bounded search |
| Command transport | 1 | Dedicated link |
| Controller execution | 1 | Per cycle |

Budgets shown are illustrative. Real values must be derived from measurement and analysis on the target platform.

---

### Part 7: Choosing and Tailoring Views

#### 7.1 Selection Procedure

1. List the key stakeholders and their concerns.
2. Match each concern to one or more viewpoints.
3. Choose a minimal set of views that covers all significant concerns.
4. Define the notation and a legend for each.
5. Assign an owner responsible for each view's accuracy.
6. Decide the update trigger (for example, "on any change to the container topology").

#### 7.2 Stakeholder-to-View Matrix

| Stakeholder | Suggested Views |
| --- | --- |
| Executive / product owner | C4 Context, high-level Container |
| Software developer | Container, Component, Development View |
| Real-time / performance engineer | Process View, timing view, deployment |
| Safety assessor | Safety view, deployment, dynamic scenarios |
| DevOps / field engineer | Deployment, Physical View |
| Security reviewer | Security view, Container with trust boundaries |
| New team member | Context, Container, Scenarios |

---

### Part 8: Common Pitfalls and Antipatterns

- **The single "everything" diagram**: mixes logical, physical, and runtime concerns; readable by no one.
- **Undefined notation**: arrows and boxes without a legend or consistent meaning.
- **Diagram drift**: hand-drawn diagrams that no longer match the code. Mitigate with diagrams-as-code and generated views.
- **Wrong level of detail**: showing classes in a context diagram, or ignoring key runtime behavior in a container diagram.
- **Technology-only labeling**: naming boxes "ROS Node 1" instead of describing responsibilities.
- **Missing rationale**: recording what the architecture is without recording why.
- **Ignoring runtime concerns**: static structure diagrams alone hide timing, concurrency, and failure behavior that dominate robotics systems.
- **Over-documentation**: producing views nobody reads. Tie each view to a concrete stakeholder and concern.
- **No correspondences**: elements appearing under different names in different views with no mapping.

---

### Part 9: Review Checklist

Use this checklist to evaluate architecture documentation:

- [ ] Every diagram has a title, legend, and a stated scope.
- [ ] Every element has a name, type, and short description.
- [ ] Every relationship is labeled and its direction is clear.
- [ ] Stakeholders and their concerns are explicitly listed.
- [ ] Each significant concern is addressed by at least one view.
- [ ] Runtime behavior (concurrency, timing, failure handling) is documented for control-critical paths.
- [ ] Deployment mapping to hardware is documented.
- [ ] Key decisions are recorded with rationale (ADRs).
- [ ] Cross-view element names are consistent.
- [ ] Documentation lives in version control and has an update trigger.

---

### Conclusion

Architectural views let each stakeholder see the system through the lens of their own concerns, while a shared model keeps those perspectives consistent. The 4+1 View Model organizes documentation by concern, ensuring that logical structure, concurrency, code organization, and physical deployment are each explicitly addressed and validated through scenarios. The C4 Model organizes documentation by zoom level, giving teams a lightweight, notation-agnostic way to move from system context down to components. In robotics and automation, the most effective practice combines them: C4 for structural communication, process and timing views for real-time behavior, deployment diagrams for hardware allocation, and additional safety and security views where the domain demands them. Treating documentation as code, recording decisions in ADRs, and automating consistency checks keep the architecture description accurate as the system evolves.

**Related Topics**

- ISO/IEC/IEEE 42010 architecture description requirements
- Views and Beyond documentation approach (module, C&C, allocation styles)
- Arc42 architecture documentation template
- Structurizr, PlantUML, and Mermaid tooling for diagrams-as-code
- Architecture Decision Records and decision logs
- UML and SysML for system and software modeling
- Architecture conformance checking and fitness functions
- Safety-oriented documentation (safety cases, GSN notation)
- Documenting real-time behavior (timing analysis, WCET, schedulability)
- Interface specification and contract documentation (IDL, message schemas, OpenAPI)