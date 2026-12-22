## arc42 Documentation Template


### Overview

**arc42** is a pragmatic, open-source template for documenting and communicating software and system architectures. It was created by Gernot Starke and Peter Hruschka and is freely available (documentation and template are published under a permissive Creative Commons license; verify the current license terms on arc.42.org). It is **notation-independent** and **tool-independent**: it prescribes *what to document and where to put it*, not which diagram language or tool to use. You can fill its sections with UML, C4, SysML, AADL, Arcadia/Capella views, plain prose, tables, or photographs of whiteboards.

The template consists of **12 numbered sections** that together answer the recurring questions of architecture work: *why does the system exist, what constrains it, how is it structured, how does it behave at runtime, where does it run, which decisions shaped it, what quality is required, and what are the risks?*

**Key Points**

- arc42 is a **structure for documentation**, not a modeling language and not a method. It pairs naturally with C4 (for structure diagrams), UML/SysML (for detailed views), and Architecture Decision Records (for section 9).
- It is explicitly **lean-friendly**: sections are optional in depth. Teams are encouraged to document only what is relevant and to skip or minimally fill sections that add no value.
- Official distributions exist in multiple formats (for example AsciiDoc, Markdown, Word, Confluence, and others) and multiple languages. *[Unverified: the exact list of current formats, languages, and template version number. Verify against arc42.org.]*
- In robotics and automation, arc42 gives a single place to record real-time constraints, safety requirements, hardware/software allocation, and integration interfaces that otherwise scatter across documents.

---

### The 12 Sections at a Glance

| # | Section | Central question | Typical audience |
| --- | --- | --- | --- |
| 1 | Introduction and Goals | Why does the system exist, and what matters most? | Everyone, especially management and stakeholders |
| 2 | Architecture Constraints | What restricts our design freedom? | Architects, management |
| 3 | Context and Scope | Where are the system boundaries, and who/what interacts with it? | Everyone |
| 4 | Solution Strategy | What are the fundamental approaches to the key problems? | Architects, developers |
| 5 | Building Block View | What is the static decomposition? | Developers, integrators |
| 6 | Runtime View | How do the building blocks collaborate in key scenarios? | Developers, testers |
| 7 | Deployment View | On what infrastructure does the system run? | Operations, hardware and safety engineers |
| 8 | Cross-cutting Concepts | Which principles and solutions apply across many building blocks? | Developers |
| 9 | Architecture Decisions | What important decisions were made, and why? | Architects, reviewers, new team members |
| 10 | Quality Requirements | What quality goals and scenarios must be met? | Architects, QA, stakeholders |
| 11 | Risks and Technical Debt | What could go wrong, and what shortcuts exist? | Management, architects |
| 12 | Glossary | What do domain and technical terms mean? | Everyone |

```mermaid
flowchart TD
    subgraph WHY["Why and boundaries"]
        S1["1 Introduction and Goals"]
        S2["2 Architecture Constraints"]
        S3["3 Context and Scope"]
    end
    subgraph HOW["Structure and behavior"]
        S4["4 Solution Strategy"]
        S5["5 Building Block View"]
        S6["6 Runtime View"]
        S7["7 Deployment View"]
    end
    subgraph SUPPORT["Concepts, rationale, quality"]
        S8["8 Cross-cutting Concepts"]
        S9["9 Architecture Decisions"]
        S10["10 Quality Requirements"]
        S11["11 Risks and Technical Debt"]
        S12["12 Glossary"]
    end

    S1 --> S4
    S2 --> S4
    S3 --> S5
    S4 --> S5
    S5 --> S6
    S5 --> S7
    S5 --> S8
    S8 --> S9
    S10 --> S11
```

The arrows show typical *content dependency*, not a mandatory writing order. Teams often start with sections 1, 3, and 5, then iterate.

---

### Section-by-Section Reference

#### 1. Introduction and Goals

Describes the relevant requirements and driving forces the architects must consider.

| Subsection | Content |
| --- | --- |
| Requirements overview | Short description of the functional requirements, essential features, and business context; link to detailed requirements documents instead of duplicating them |
| Quality goals | The top quality goals (arc42 suggests limiting them to a small number, commonly three to five) with priority |
| Stakeholders | Table of roles or persons, their expectations, and their contact or involvement |

**Robotics example (AMR fleet):**

| Quality goal | Motivation |
| --- | --- |
| Safety | Robots operate near humans, so hazard detection and safe stop take precedence over throughput |
| Availability | Warehouse operations depend on continuous transport |
| Maintainability | Field updates to planners without re-certifying safety functions |

| Stakeholder | Expectation |
| --- | --- |
| Safety Officer | Traceable evidence that safety functions are independent and verifiable |
| Warehouse Operator | Predictable task completion, clear fault feedback |
| Maintenance Team | Diagnosable failures, safe update procedure |

#### 2. Architecture Constraints

Documents anything that limits the freedom of design and implementation decisions. Constraints are usually imposed from outside and are not negotiable by the architects.

Common categories:

- **Technical**: mandated hardware, operating system or RTOS, programming languages, middleware, existing interfaces
- **Organizational**: team structure, schedules, budgets, suppliers, process and certification requirements
- **Conventions**: coding, naming, and documentation standards
- **Regulatory and standards**: functional safety standards, machinery and workplace safety regulations, data protection

**Robotics example:**

| Constraint | Background |
| --- | --- |
| Safety functions on independent certified hardware | Required by the safety concept and applicable machinery-safety standards (verify the specific standards for your domain and jurisdiction) |
| ROS 2 as on-robot middleware | Existing team expertise and ecosystem |
| Hard real-time loops on an RTOS-based MCU | Deterministic motor control |

#### 3. Context and Scope

Delimits the system from its communication partners. It usually contains two perspectives:

- **Business context**: partners (people, external systems), and the domain-specific inputs and outputs exchanged with them.
- **Technical context**: the technical channels, protocols, and infrastructure connecting the system to its environment, often with a mapping from domain inputs and outputs to those channels.

A C4 System Context diagram fits the business context well. The technical context can be a table:

| Neighbor | Data exchanged | Channel / protocol |
| --- | --- | --- |
| Warehouse Management System | Pick and drop orders | HTTPS / JSON |
| Facility infrastructure (doors, elevators) | Access requests and grants | Facility-specific protocol *(project-dependent)* |
| Identity provider | Authentication assertions | OIDC / HTTPS *(if applicable)* |

#### 4. Solution Strategy

A short summary of the fundamental decisions and solution approaches that shape the architecture. It should give readers the "big picture" and link forward to details.

Typical content:

- Technology decisions (languages, frameworks, platforms)
- Top-level decomposition approach (for example layers, pipes and filters, microservices, or a hybrid)
- Approaches to reach the top quality goals, in a table mapping each quality goal to a strategy
- Relevant organizational decisions

**Robotics example:**

| Quality goal | Solution approach | Where detailed |
| --- | --- | --- |
| Safety | Independent safety controller with hardwired stop path; fail-safe heartbeat pattern | Sections 5, 6, 7 |
| Availability | Stateless fleet services behind a broker; robots continue current task on connectivity loss | Sections 5, 8 |
| Maintainability | Plugin-based planners behind stable interfaces | Sections 5, 8 |

#### 5. Building Block View

The static decomposition of the system into building blocks (modules, components, subsystems, packages, services) with their dependencies. arc42 recommends a **hierarchical, zoom-in** presentation:

- **Level 1**: the whole system as a white box, showing its main building blocks (black boxes) and their relationships.
- **Level 2 and beyond**: selected building blocks opened up as white boxes, only where needed.

For each important building block, document a black-box description (purpose, interfaces, quality characteristics, location of code or artifacts, open issues) and, where useful, its white-box internals.

**Black-box template example:**

| Attribute | Content |
| --- | --- |
| Name | Safety Supervisor |
| Responsibility | Evaluate protective fields and command a safe stop on hazard or heartbeat loss |
| Interfaces | Provides `StopSignal` (hardwired), consumes `SafetyScan` |
| Quality characteristics | Deterministic reaction; deadline derived from hazard analysis *(value project-specific)* |
| Location | `safety/` repository, safety PLC firmware image |
| Open issues | Diagnostic coverage evidence pending |

```mermaid
flowchart LR
    subgraph SYS["Level 1: AMR System (white box)"]
        PERC["Perception"]
        NAV["Navigation"]
        MC["Motion Control"]
        SAFE["Safety Supervisor"]
        TM["Task Manager"]
    end
    FM["Fleet Manager (external)"]

    FM -->|"tasks"| TM
    TM -->|"goal"| NAV
    PERC -->|"obstacle map"| NAV
    NAV -->|"velocity command"| MC
    PERC -->|"safety scan"| SAFE
    SAFE -->|"stop signal"| MC
```

C4 container and component diagrams map naturally onto levels 1 and 2 of this view.

#### 6. Runtime View

Describes concrete behavior and interaction of the building blocks as scenarios. Choose scenarios that are **architecturally relevant**, such as:

- The most important use cases or features
- Interactions at critical external interfaces
- Startup, shutdown, and error or exception behavior
- Scenarios tied to top quality goals (for example a safe-stop sequence)

Notation options include numbered lists of steps, sequence diagrams, activity diagrams, state machines, or C4 dynamic diagrams.

**Example scenario: safe stop on hazard**

1. Perception publishes a safety scan to the Safety Supervisor at each scan cycle.
2. The Safety Supervisor evaluates the protective field.
3. On intrusion, it asserts the hardwired stop signal to Motion Control.
4. Motion Control commands zero velocity and engages the brake.
5. Motion Control reports the stop state to the Task Manager, which informs the Fleet Manager.
6. If the periodic "OK" heartbeat is missing beyond its timeout, Motion Control treats this as a fault and performs the same stop *(fail-safe design)*.

Timing budgets (for example the maximum time from detection to stop command) belong here or in section 10 as quality scenarios, and their values must come from hazard analysis, not from this template.

#### 7. Deployment View

Describes the technical infrastructure on which the system runs and the mapping of building blocks to infrastructure elements. It should cover:

- Infrastructure levels (devices, servers, networks, cloud environments)
- Mapping of software building blocks or artifacts to nodes
- Environments (production, staging, test, simulation), documented separately when they differ

**Robotics example (mapping table):**

| Building block | Deployed on | Runtime / OS | Link |
| --- | --- | --- | --- |
| Perception, Navigation, Task Manager | Edge computer | Linux + ROS 2 | Ethernet (DDS), CAN to MCU |
| Motion Control | Motion controller MCU | RTOS | CAN |
| Safety Supervisor | Safety PLC | PLC runtime | Hardwired stop path |
| Fleet Manager | Facility server or cloud | Container runtime | Wi-Fi / MQTT over TLS |

UML deployment diagrams and C4 deployment diagrams are both suitable notations. Label communication paths with protocol and medium, and show safety independence explicitly.

#### 8. Cross-cutting Concepts

Documents principles and solutions that apply to many building blocks and do not belong to a single one. Choose only concepts relevant to your system.

Commonly documented concepts:

| Concept area | Robotics and automation examples |
| --- | --- |
| Domain model | Robot, task, map, zone, payload |
| Safety concept | Safety functions, fault reaction, diagnostic strategy, safe states |
| Real-time and timing | Task periods, priorities, jitter handling, clock synchronization |
| Error handling and fault tolerance | Timeouts, retries, degraded modes, watchdogs |
| Communication and interface conventions | Topic naming, QoS policy, message versioning |
| Persistence | Map storage, audit logs, configuration |
| Security | Authentication, authorization, TLS, secure update, network segmentation |
| Logging, monitoring, diagnostics | Structured logs, telemetry, black-box recording |
| Configuration and parameterization | Parameter servers, per-site calibration |
| Testing and simulation | Hardware-in-the-loop, simulation environments |
| Update and deployment | Over-the-air update flow, rollback |
| Internationalization and user interface | Operator interface language and conventions |

Keep each concept short and link to detailed documents, code, or standards.

#### 9. Architecture Decisions

Records important, costly, large-scale, or risky architecture decisions, including their rationale. arc42 allows a simple table or a set of **Architecture Decision Records (ADRs)**.

A common ADR structure (for example Michael Nygard's format):

| Field | Purpose |
| --- | --- |
| Title | Short noun phrase describing the decision |
| Status | Proposed, accepted, deprecated, superseded |
| Context | Forces and constraints at the time |
| Decision | What was decided |
| Consequences | Resulting trade-offs, positive and negative |

**Example ADR (illustrative):**

| Field | Content |
| --- | --- |
| Title | ADR-004: Separate safety controller from motion controller |
| Status | Accepted |
| Context | Safety functions must remain verifiable independently of frequently changing motion software |
| Decision | Implement the Safety Supervisor on a dedicated safety PLC with a hardwired stop path to the MCU |
| Consequences | Higher hardware cost and integration effort; simpler safety-evidence scope; motion software can change without re-assessing safety logic *(assessment scope depends on the applicable certification process)* |

Recording *rejected alternatives* and the reasons is often the most valuable part.

#### 10. Quality Requirements

Consolidates quality requirements and makes them concrete.

- **Quality tree**: a hierarchical overview that refines top-level quality categories (for example those in ISO/IEC 25010) into specific attributes. Verify the current edition of the quality model you reference.
- **Quality scenarios**: concrete, testable statements, often in *stimulus, environment, response, response measure* form.

```mermaid
flowchart TD
    Q["Quality"]
    Q --> SAF["Safety"]
    Q --> AVA["Availability"]
    Q --> MNT["Maintainability"]
    Q --> PERF["Performance efficiency"]
    SAF --> SAF1["Hazard reaction time"]
    SAF --> SAF2["Independence of safety path"]
    AVA --> AVA1["Tolerance of connectivity loss"]
    MNT --> MNT1["Planner replaceability"]
    PERF --> PERF1["Control loop determinism"]
```

**Example quality scenarios (values illustrative, to be derived from requirements and analysis):**

| ID | Quality | Scenario | Response measure |
| --- | --- | --- | --- |
| Q1 | Safety | A person enters the protective field while the robot moves at nominal speed | Stop command asserted within the deadline defined by the hazard analysis |
| Q2 | Availability | Wi-Fi connection to the fleet server is lost mid-task | Robot completes or safely holds the current task and reports on reconnect |
| Q3 | Maintainability | A team replaces the local planner plugin | No change required in Motion Control or Safety Supervisor interfaces |

#### 11. Risks and Technical Debt

Lists identified technical risks and known technical debt, ideally prioritized, with mitigation or remediation ideas.

| Type | Item | Impact | Mitigation / plan |
| --- | --- | --- | --- |
| Risk | Unmeasured worst-case execution time on the edge computer | Timing assumptions may be invalid | Measure and feed values back into timing analysis |
| Risk | Dependence on a single vendor LiDAR SDK | Supply and update risk | Abstract behind an interface; evaluate alternatives |
| Debt | Manual deployment of MCU firmware | Error-prone releases | Automate flashing and release pipeline |

Keeping this section current gives management a transparent view of architectural health.

#### 12. Glossary

Defines domain-specific and technical terms so all stakeholders share vocabulary. A two-column table (term, definition) is sufficient. Include abbreviations and terms with project-specific meaning (for example "protective field", "safe state", "container" if C4 terminology is used).

---

### Using arc42 in Practice

#### Recommended Approach

1. **Start small.** Begin with sections 1 (goals), 3 (context), 5 (level 1 building blocks), and 9 (decisions). Add other sections when questions arise.
2. **Iterate.** Documentation grows with the architecture. It is not written once and finished.
3. **Focus on relevance.** Document what helps readers understand, decide, or maintain. Remove empty template guidance text.
4. **Prefer diagrams plus short explanation.** Every diagram should have a short text saying what to notice.
5. **Link instead of duplicating.** Reference requirements, code, ADRs, and standards rather than copying them.
6. **Review the documentation** with stakeholders and new team members as a usability test.

#### Documentation as Code

arc42 is commonly maintained in plain text formats stored beside the source code:

- AsciiDoc or Markdown files, one per section or one combined document
- Diagrams as code (PlantUML, Mermaid, Structurizr DSL) rendered during the build
- A build step (for example a documentation toolchain such as docToolchain, verify its current status) producing HTML or PDF
- Review through the same pull request process as code

```mermaid
flowchart LR
    SRC["Source repository<br/>arc42 sections + diagram sources"] --> CI["CI pipeline"]
    CI --> RENDER["Render diagrams<br/>and assemble document"]
    RENDER --> HTML["HTML site"]
    RENDER --> PDF["PDF export"]
    HTML --> READ["Readers"]
    PDF --> READ
    PR["Pull request review"] --> SRC
```

**Suggested repository layout (illustrative):**

```text
docs/architecture/
├── 01_introduction_and_goals.md
├── 02_architecture_constraints.md
├── 03_context_and_scope.md
├── 04_solution_strategy.md
├── 05_building_block_view.md
├── 06_runtime_view.md
├── 07_deployment_view.md
├── 08_concepts.md
├── 09_architecture_decisions/
│   ├── ADR-001-middleware-choice.md
│   └── ADR-004-separate-safety-controller.md
├── 10_quality_requirements.md
├── 11_risks_and_technical_debt.md
├── 12_glossary.md
└── diagrams/
    ├── context.puml
    └── containers.puml
```

---

### Combining arc42 with Other Approaches

| Approach | Role alongside arc42 |
| --- | --- |
| **C4 model** | Provides diagram structure for sections 3, 5, 6 (dynamic), and 7 (deployment) |
| **UML / SysML** | Detailed structure and behavior diagrams in sections 5, 6, and 7 |
| **AADL** | Timing, resource, and fault analysis results referenced from sections 7, 8, and 10 |
| **Arcadia / Capella** | System-level model as the source; export or reference views into arc42 sections |
| **ADRs** | Section 9 content, stored as individual records |
| **ATAM and quality scenarios** | Input to sections 10 and 11 |
| **Requirements tools** | Source of truth linked from section 1 |

arc42 is the **container**, and the other approaches supply **content and analysis**. It does not replace safety cases, certification documentation, or detailed interface specifications, which it should reference.

---

### Tailoring for Robotics and Automation

*[Inference: the following adaptations are common practice and are not part of the official template. Adapt to your organization and applicable standards.]*

- **Section 1:** state safety and real-time goals explicitly and rank them.
- **Section 2:** capture regulatory, certification, and hardware constraints early, since they are often non-negotiable.
- **Section 5:** distinguish software building blocks from hardware modules where relevant, and mark safety-related blocks.
- **Section 6:** include fault, degraded-mode, startup, and emergency-stop scenarios, not only the nominal path.
- **Section 7:** treat this as a first-class section. Include buses, safety wiring, and per-environment mappings (hardware, simulation).
- **Section 8:** include dedicated concepts for safety, timing, diagnostics, and update procedures.
- **Section 10:** attach measurable response measures to safety and timing scenarios, derived from hazard and timing analysis.
- **Section 11:** track unverified timing assumptions and hardware dependencies as risks.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Filling every section exhaustively | Unmaintainable, unread documentation | Document what is relevant; skip or keep sections minimal |
| Leaving template guidance text in place | Confusion and unprofessional output | Remove placeholder text once filled |
| Documentation written once and abandoned | Drift from the real system | Keep it in version control and update with architecture changes |
| Duplicating requirements or code documentation | Inconsistency and effort | Link to the single source of truth |
| Diagrams without explanation | Readers misinterpret the intent | Add a short text stating what to notice |
| Missing rationale in decisions | Repeated debates and lost context | Record context, alternatives, and consequences |
| Quality goals stated vaguely ("fast", "safe") | Untestable, unactionable | Use concrete, measurable quality scenarios |
| Mixing abstraction levels in the building block view | Unreadable structure | Use hierarchical zoom-in with one level per view |
| Ignoring runtime and deployment views | Static structure only, missing behavior and infrastructure | Document key scenarios and every relevant environment |
| Treating arc42 as a safety case | False assurance | Reference the safety documentation and certification artifacts separately |

---

### Conclusion

arc42 offers a proven, minimal-overhead skeleton for architecture documentation: 12 sections that separate goals and constraints, structure and behavior, infrastructure, cross-cutting concerns, decisions, quality, and risks. Its strength is that it standardizes *where information lives* while leaving *how to express it* open, so C4, UML, SysML, AADL, or Capella views drop in naturally. For robotics and automation, it gives safety, timing, and hardware allocation a defined home and makes design rationale traceable through decision records and quality scenarios. Used iteratively, kept in version control, and limited to relevant content, it turns architecture documentation into a maintained asset rather than a one-off deliverable.

**Related Topics**

- Architecture Decision Records (ADRs) and decision logging practices
- Quality scenarios and the Architecture Tradeoff Analysis Method (ATAM)
- ISO/IEC 25010 quality model and quality trees
- C4 model diagrams as arc42 building block and deployment views
- Docs-as-code toolchains (AsciiDoc, Markdown, PlantUML, Structurizr, docToolchain)
- ISO/IEC/IEEE 42010 architecture description concepts
- Kruchten 4+1 View Model
- Documenting safety architectures and referencing safety cases
- Architecture reviews and documentation usability testing
- Technical debt management and risk registers