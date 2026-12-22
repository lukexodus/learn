## The C4 Model


### Overview

The **C4 model** is a lightweight, hierarchical approach to visualizing software architecture, created by Simon Brown. "C4" stands for **Context, Containers, Components, and Code**, four levels of abstraction that work like "zooming in" on a map. Each level answers a different question for a different audience, so a single system can be explained coherently to executives, operators, developers, and integrators without one overloaded diagram.

C4 is **notation-independent** and **tooling-independent**. It prescribes a set of abstractions and a diagramming approach, but not a mandatory visual style. It is often described as an "abstraction-first" approach in contrast to notation-heavy standards such as UML. It is widely used in robotics and automation, where a system spans on-robot software, embedded controllers, fleet services, cloud back ends, and human operators.

**Key Points**

- C4 is a **hierarchy of maps** of one system, not four unrelated diagram types.
- Its value is **shared vocabulary**: consistent definitions of *person*, *software system*, *container*, and *component*.
- It complements, rather than replaces, UML, SysML, AADL, and Arcadia/Capella. Those provide deeper semantics or analysis, whereas C4 optimizes for communication.
- *[Unverified: exact details of the current C4 website wording, the status of any recent additions such as newer supplementary diagram guidance, and tooling feature sets. Verify against c4model.com and each tool's documentation.]*

---

### Core Abstractions

| Abstraction | Definition | Robotics/automation example |
| --- | --- | --- |
| **Person** | A human user or role that interacts with the system | Warehouse Operator, Maintenance Technician, Safety Officer |
| **Software System** | The highest level of abstraction: something that delivers value to its users, owned by a team | Fleet Management Platform, AMR Onboard Software, Warehouse Management System (external) |
| **Container** | An independently runnable or deployable unit that stores or processes data. It is **not** a Docker container by definition, though it may be one | ROS 2 node group in a process, RTOS firmware image, PostgreSQL database, web application, message broker |
| **Component** | A grouping of related functionality behind a well-defined interface, inside a container | Global Planner module, Velocity Controller module, MQTT client adapter |
| **Code** | Classes, functions, or modules that implement a component | Planner class, PID controller function |

**Important clarification:** a C4 *container* means a separately runnable/deployable process or data store. Confusing it with a Docker container is one of the most common misreadings.

---

### The Four Levels

```mermaid
flowchart TD
    L1["Level 1: System Context<br/>Who uses the system? What does it connect to?"]
    L2["Level 2: Container<br/>What are the deployable/runnable building blocks?"]
    L3["Level 3: Component<br/>What are the major parts inside one container?"]
    L4["Level 4: Code<br/>How is one component implemented?"]

    L1 -->|"zoom in on the system"| L2
    L2 -->|"zoom in on one container"| L3
    L3 -->|"zoom in on one component"| L4
```

| Level | Diagram | Scope | Primary audience | Typically created? |
| --- | --- | --- | --- | --- |
| 1 | **System Context** | One software system, its users, and external systems | Everyone, including non-technical stakeholders | Always |
| 2 | **Container** | Inside one software system: applications, data stores, and their interactions | Technical people inside and outside the team | Almost always |
| 3 | **Component** | Inside one container: components and their interactions | Architects and developers | Only where it adds value |
| 4 | **Code** | Inside one component: classes or functions | Developers | Rarely; often generated on demand from source |

#### Level 1: System Context Diagram

**Purpose:** show the system as a single box in its environment. It answers: *What is the system? Who uses it? What other systems does it depend on or integrate with?*

**Contents:** the system in focus, people (users, roles), and external software systems. Technologies, protocols, and internal structure are deliberately omitted.

**Example (AMR fleet):**

```mermaid
flowchart TB
    OP["Person: Warehouse Operator"]
    SO["Person: Safety Officer"]
    SYS["Software System:<br/>AMR Fleet Platform"]
    WMS["External System:<br/>Warehouse Management System"]
    IOT["External System:<br/>Facility Infrastructure<br/>(doors, elevators)"]
    IDP["External System:<br/>Corporate Identity Provider"]

    OP -->|"Requests transport tasks, monitors fleet"| SYS
    SO -->|"Reviews safety events and audit reports"| SYS
    WMS -->|"Sends pick/drop orders"| SYS
    SYS -->|"Requests door and elevator access"| IOT
    SYS -->|"Authenticates users"| IDP
```

**Guidance:**

- Keep it understandable by a non-technical reader.
- Label every relationship with a short verb phrase describing the purpose of the interaction.
- The central box should stand out visually from external systems.

#### Level 2: Container Diagram

**Purpose:** show the high-level technical shape of the system: what is runnable or deployable, what stores data, and how they communicate. It answers: *What are the major technology choices? How do responsibilities divide across containers?*

**Contents:** containers (each with name, technology, and responsibility), people and external systems from Level 1, and the relationships between them, including protocols.

**Example:**

```mermaid
flowchart TB
    OP["Person: Warehouse Operator"]
    WMS["External: Warehouse Management System"]

    subgraph FLEET["Software System: AMR Fleet Platform"]
        WEB["Container: Operator Web App<br/>[React SPA]<br/>Task and fleet dashboard"]
        API["Container: Fleet API<br/>[Service, REST/gRPC]<br/>Task assignment, robot registry"]
        DB[("Container: Fleet Database<br/>[PostgreSQL]<br/>Tasks, robots, audit log")]
        BROKER["Container: Message Broker<br/>[MQTT]<br/>Robot telemetry and commands"]
        subgraph ROBOT["AMR Onboard Software"]
            EDGE["Container: Edge Autonomy Stack<br/>[Linux, ROS 2 nodes]<br/>Perception, planning"]
            MCU["Container: Motion Firmware<br/>[C on RTOS]<br/>Velocity control, motor drive"]
            SAFE["Container: Safety Controller<br/>[Safety PLC firmware]<br/>Protective field, safe stop"]
        end
    end

    OP -->|"Uses [HTTPS]"| WEB
    WEB -->|"Calls [HTTPS/JSON]"| API
    WMS -->|"Sends orders [HTTPS]"| API
    API -->|"Reads/writes [SQL]"| DB
    API -->|"Publishes commands [MQTT/TLS]"| BROKER
    BROKER -->|"Delivers tasks, receives status [MQTT/TLS]"| EDGE
    EDGE -->|"Sends velocity commands [CAN]"| MCU
    SAFE -->|"Safe-stop signal [hardwired]"| MCU
```

**Guidance:**

- Each container should show **name, technology, and responsibility**.
- Include the **protocol or mechanism** on each relationship (HTTPS, MQTT, CAN, DDS, hardwired signal).
- In robotics, an MCU firmware image, a safety controller, and a ROS 2 process group are all legitimate containers because each is separately runnable and deployable.
- Do not show deployment infrastructure details such as load balancers or replicas here. Use a deployment diagram for those.

#### Level 3: Component Diagram

**Purpose:** decompose a **single container** into its major structural building blocks and show their responsibilities and interactions. It answers: *What are the main parts of this container? How are they organized and what technologies implement them?*

**Contents:** components (name, technology, responsibility), the neighboring containers and external elements they interact with, and relationships.

**Example (Edge Autonomy Stack container):**

```mermaid
flowchart LR
    TC["Component: Task Client<br/>[ROS 2 node]<br/>Receives tasks from broker"]
    GP["Component: Global Planner<br/>[C++ plugin]<br/>Computes route to goal"]
    LP["Component: Local Planner<br/>[C++ plugin]<br/>Obstacle avoidance"]
    OD["Component: Obstacle Detector<br/>[C++ node]<br/>Builds obstacle map from scans"]
    LD["Component: LiDAR Driver<br/>[vendor SDK wrapper]<br/>Publishes point clouds"]
    CB["Component: CAN Bridge<br/>[C++ node]<br/>Sends velocity commands"]

    BROKER["Container: Message Broker"]
    MCU["Container: Motion Firmware"]

    BROKER -->|"Task messages [MQTT]"| TC
    TC -->|"Goal request [ROS 2 service]"| GP
    GP -->|"Global path [topic]"| LP
    LD -->|"Point cloud [topic]"| OD
    OD -->|"Obstacle map [topic]"| LP
    LP -->|"Velocity command [topic]"| CB
    CB -->|"Frames [CAN]"| MCU
```

**Guidance:**

- Create Level 3 diagrams only for containers whose complexity justifies them.
- Components should map to **real structures in the codebase** (packages, modules, namespaces, plugins) so the diagram stays verifiable.
- Avoid showing every class. Show only components significant to the audience.

#### Level 4: Code Diagram

**Purpose:** show how one component is implemented, typically with a UML class diagram, entity-relationship diagram, or similar.

**Guidance:**

- Optional and often **not recommended for manual creation**, because it drifts quickly from the code.
- Prefer generating it from source using IDE or tooling features, limited to the classes relevant to the point being made.
- For control software, a state machine or class diagram of a critical component (for example, a safety supervisor state machine) can be a worthwhile Level 4 artifact.

**Key Points**

- Levels 1 and 2 provide most of the value for most teams.
- Each additional level increases maintenance cost, so add levels deliberately.

---

### Supplementary Diagrams

Beyond the four core levels, C4 defines supporting diagram types.

| Diagram | Purpose | Robotics use |
| --- | --- | --- |
| **System Landscape** | Shows the people and software systems across an enterprise or portfolio, without focusing on one system | Facility-wide view of fleet platform, WMS, MES, and building systems |
| **Dynamic** | Shows how elements collaborate at runtime for a specific scenario, similar to a UML communication or sequence diagram, with numbered interactions | Task dispatch, safe-stop sequence, OTA update flow |
| **Deployment** | Shows how containers map to infrastructure (servers, devices, cloud, orchestration) in a specific environment | Which container runs on the edge computer, MCU, safety PLC, or cloud cluster, per environment such as production, staging, and simulation |

#### Dynamic Diagram Example (task dispatch)

```mermaid
flowchart LR
    WMS["External: WMS"]
    API["Fleet API"]
    BROKER["Message Broker"]
    EDGE["Edge Autonomy Stack"]
    MCU["Motion Firmware"]

    WMS -->|"1. Submit order [HTTPS]"| API
    API -->|"2. Publish task [MQTT]"| BROKER
    BROKER -->|"3. Deliver task [MQTT]"| EDGE
    EDGE -->|"4. Send velocity commands [CAN]"| MCU
    EDGE -->|"5. Report progress [MQTT]"| BROKER
    BROKER -->|"6. Forward status"| API
```

Numbering the interactions conveys ordering. Where strict timing semantics matter, a UML sequence diagram may be a better fit.

#### Deployment Diagram Notes

- Model **deployment nodes** (physical device, virtual machine, container runtime, execution environment) as nested boxes, with **container instances** placed inside them.
- Show a separate deployment diagram per environment where they differ.
- For robots, distinguish on-robot nodes from facility and cloud nodes, and label physical links with protocol and medium (CAN, Ethernet, Wi-Fi, hardwired safety signals).
- Mark redundancy and instance counts where they matter (for example, "2 instances" or "dual-channel").

---

### Diagram Notation Guidelines

C4 does not mandate notation, but it gives strong recommendations so diagrams are understandable without a verbal explanation.

| Guideline | Rationale |
| --- | --- |
| **Every diagram has a title** stating its type and scope (for example, "Container diagram for AMR Fleet Platform") | Prevents ambiguity about what the diagram shows |
| **Every element has a name, type, and short description**; containers and components also show technology | Diagrams should be self-describing |
| **Every relationship is labeled** with a directional verb phrase, plus protocol/technology where relevant | Unlabeled lines hide meaning |
| **Include a key/legend** for shapes, colors, line styles, and borders | Avoids relying on unstated conventions |
| **Use color and shape consistently, and do not rely on color alone** | Accessibility, and printing in grayscale |
| **Avoid bidirectional arrows** unless the interaction is truly symmetric; prefer one arrow per dominant direction of intent | Direction communicates who initiates the interaction |
| **Keep diagrams focused**, so a diagram that needs scrolling or dense zooming should be split | Readability |
| **Be consistent between diagrams**: same name means the same element | Traceability across levels |

---

### Diagrams as Code and Model-Based Tooling

There are two broad approaches to producing C4 diagrams.

| Approach | Description | Example tooling *(verify current status)* |
| --- | --- | --- |
| **Diagrams as code** | Text-based definitions rendered into diagrams; stored and reviewed in version control | Structurizr DSL, PlantUML (C4-PlantUML library), Mermaid (C4 syntax, considered experimental), D2 |
| **Model-based tools** | A single underlying model from which multiple diagrams are derived, keeping views consistent | Structurizr, some general modeling tools with C4 support |
| **Free-form drawing tools** | Manually drawn diagrams | draw.io/diagrams.net, Excalidraw, Lucidchart *(risk of drift; no shared model)* |

*[Unverified: current feature sets, licensing, and maintenance status of each tool. Verify before selecting one.]*

The advantage of a **model-based** approach is that an element defined once appears consistently in every diagram, so renaming or changing a relationship updates all views.

#### Structurizr DSL Example

The following is an illustrative Structurizr DSL fragment. *[Inference: syntax is representative of the Structurizr DSL and should be validated against the current Structurizr documentation and your tool version before use.]*

```structurizr
workspace "AMR Fleet Platform" "Illustrative C4 model" {

    model {
        operator = person "Warehouse Operator" "Requests transport tasks and monitors the fleet."
        wms = softwareSystem "Warehouse Management System" "Source of pick and drop orders." "External"

        fleet = softwareSystem "AMR Fleet Platform" "Coordinates autonomous mobile robots." {
            web = container "Operator Web App" "Task and fleet dashboard." "React SPA"
            api = container "Fleet API" "Task assignment and robot registry." "Service (REST/gRPC)"
            db = container "Fleet Database" "Tasks, robots, audit log." "PostgreSQL" "Database"
            broker = container "Message Broker" "Robot telemetry and commands." "MQTT"
            edge = container "Edge Autonomy Stack" "Perception and planning on the robot." "Linux, ROS 2"
        }

        operator -> web "Uses" "HTTPS"
        web -> api "Calls" "HTTPS/JSON"
        wms -> api "Sends orders" "HTTPS"
        api -> db "Reads from and writes to" "SQL"
        api -> broker "Publishes commands" "MQTT/TLS"
        broker -> edge "Delivers tasks, receives status" "MQTT/TLS"
    }

    views {
        systemContext fleet "Context" {
            include *
            autolayout lr
        }

        container fleet "Containers" {
            include *
            autolayout lr
        }

        styles {
            element "External" {
                background #999999
                color #ffffff
            }
            element "Database" {
                shape Cylinder
            }
        }
    }
}
```

**Explanation:** the `model` block defines elements and relationships once. The `views` block declares which diagrams to generate from that model. Styling is separated from the model, which supports consistent presentation across views.

---

### Applying C4 to Robotics and Automation Systems

Robotics systems present specific modeling questions. The following conventions are common practice, not part of the official C4 definition. *[Inference: conventions vary by organization.]*

| Question | Suggested convention |
| --- | --- |
| What is a container on a robot? | Any separately deployable or runnable unit: a Linux process group hosting several ROS 2 nodes, an RTOS firmware image, a PLC program, a container image |
| Is each ROS 2 node a container or a component? | If nodes are deployed and versioned together in one process or image, treat the group as one container and each node or plugin as a component. If nodes are independently deployed, treat each as a container |
| How to show pub/sub topics? | Show relationships between elements labeled with the topic and message type, or introduce the middleware or broker as its own container when it is a distinct runtime element |
| How to show hard real-time boundaries? | Use container-level annotations (for example "hard real-time, RTOS") and a legend; show timing budgets in a dynamic diagram or in supporting documentation |
| How to show safety independence? | Represent the safety controller as its own container, and label the independent safe-stop path distinctly (for example a different line style) |
| How to show hardware? | Use **deployment diagrams** for physical nodes and links; keep Level 2 focused on software containers |
| How to show simulation vs. production? | Create separate deployment diagrams per environment, reusing the same container definitions |

C4 has no native support for timing analysis, schedulability, or fault propagation. Where those matter, pair C4 with a language such as AADL, or with SysML or Arcadia models, and use C4 as the communication layer above them.

---

### Relationship to Other Modeling Approaches

| Aspect | C4 | UML | SysML | AADL | Capella/Arcadia |
| --- | --- | --- | --- | --- | --- |
| Primary purpose | Communication of software architecture | General-purpose modeling | Systems engineering | Analyzable embedded architecture | Method and tool for system architecture |
| Abstraction levels | Four fixed levels | Not prescribed | Not prescribed | Not prescribed | Four layers (OA/SA/LA/PA) |
| Formal semantics | Informal by design | Partially formal | Partially formal | Strong | Defined by Capella metamodel |
| Learning curve | Low | Moderate to high | High | High | Moderate to high |
| Analysis support | None built in | Via extensions | Via extensions | Schedulability, latency, error model | Viewpoints, limited built-in analysis |
| Typical audience | Developers and stakeholders | Developers and analysts | Systems engineers | Embedded and safety engineers | Systems architects |

**Mapping to UML views:** the C4 Container level is roughly comparable to a UML deployment/component view at coarse granularity, and the C4 Component level is comparable to a UML component diagram. C4 deliberately uses simpler, more prescriptive abstractions. *[Inference: the mapping is approximate and there are cases where the correspondence breaks down.]*

---

### Recommended Workflow

```mermaid
flowchart TD
    A["1. Identify the system, users, and external systems"] --> B["2. Draw the System Context diagram"]
    B --> C["3. Identify runnable/deployable units"]
    C --> D["4. Draw the Container diagram"]
    D --> E{"5. Is any container complex or risky enough to need detail?"}
    E -->|"Yes"| F["6. Draw a Component diagram for that container"]
    E -->|"No"| G["7. Add Dynamic diagrams for key scenarios"]
    F --> G
    G --> H["8. Add Deployment diagrams per environment"]
    H --> I["9. Review with audiences: clarity check"]
    I --> J["10. Store as code or model in version control"]
    J --> K["11. Update diagrams with architecture changes"]
```

**Practical steps:**

1. **Start at Level 1.** Agree on the system boundary and its neighbors with stakeholders.
2. **Draw Level 2 next.** This is usually the most valuable diagram for onboarding and design discussion.
3. **Zoom in selectively.** Draw Level 3 only for containers where the internal structure is non-obvious or high-risk.
4. **Add dynamic views for critical scenarios**, such as startup, task execution, fault handling, and software update.
5. **Add deployment views** for each significant environment.
6. **Test the diagrams.** Ask someone unfamiliar with the system to explain what they see. Ambiguities reveal missing labels or mixed abstraction levels.
7. **Keep diagrams in source control** and update them in the same change as the architecture they describe.

---

### Best Practices

1. **Do not mix abstraction levels.** A single diagram should not show containers next to classes.
2. **Name things consistently** across diagrams and match names to code, repositories, and deployment artifacts.
3. **Label every relationship** with intent and, where useful, technology.
4. **Describe responsibilities in a sentence.** A name alone is rarely enough.
5. **Prefer several focused diagrams** over one dense diagram.
6. **Use a legend on every diagram** so it can be read on its own.
7. **Treat diagrams as living artifacts.** Review them in design reviews and pull requests.
8. **Keep architectural decisions alongside diagrams**, for example with Architecture Decision Records (ADRs), so the diagrams show the *what* and the records explain the *why*.
9. **Use a model-based tool or diagrams-as-code** for anything beyond a few diagrams, to prevent inconsistency.
10. **Choose the right level of effort.** Levels 1 and 2 are nearly always worth maintaining, whereas Levels 3 and 4 should be justified by need.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating "container" as "Docker container" | Confusion, and missing non-Docker units such as firmware and databases | Use the C4 definition: separately runnable or deployable unit |
| Unlabeled or vaguely labeled arrows | Ambiguous interactions and hidden protocols | Label with a verb phrase and technology |
| Mixing abstraction levels in one diagram | Unreadable, unreviewable views | One level per diagram |
| Boxes with names only | Readers guess responsibilities | Add short descriptions and technology |
| Drawing Level 4 by hand for everything | Rapid drift and heavy maintenance | Generate from code, and only where useful |
| Bidirectional arrows everywhere | Loss of information about who initiates | One arrow per dominant direction, with a clear label |
| Diagrams stored only as images | Impossible to review or update reliably | Keep the source (DSL or model) in version control |
| Inconsistent naming across diagrams | Traceability lost | Use a shared model or a naming convention |
| Expecting C4 to support timing or safety analysis | False assurance | Pair with AADL, SysML, or Arcadia for analysis, and use C4 for communication |
| No legend or key | Readers misinterpret shapes and colors | Always include a key |

---

### Conclusion

The C4 model offers a small, memorable set of abstractions and a zoom-based hierarchy that makes software architecture communicable to varied audiences with low overhead. Its strength is disciplined simplicity: clear scope per diagram, labeled relationships, and consistent naming. For robotics and automation, it works well as the communication layer that shows how on-robot software, embedded controllers, safety functions, and cloud services fit together, especially when combined with deployment and dynamic views. It does not provide formal semantics, timing analysis, or fault analysis, so teams with strict real-time or safety obligations should combine it with more analyzable languages and methods, and keep the diagrams versioned alongside the code and interfaces they describe.

**Related Topics**

- Structurizr DSL and workspace management
- C4-PlantUML and Mermaid C4 syntax
- Architecture Decision Records (ADRs) and documentation-as-code
- Arc42 architecture documentation template and its relationship to C4
- Kruchten 4+1 View Model and ISO/IEC/IEEE 42010 viewpoints
- UML component, deployment, and sequence diagrams
- AADL for timing and fault analysis of embedded architectures
- Capella and the Arcadia method for system-level architecture
- ROS 2 node graphs and their mapping to C4 containers and components
- Architecture fitness functions and automated architecture conformance checks
- Threat modeling on C4 diagrams (trust boundaries and data flows)