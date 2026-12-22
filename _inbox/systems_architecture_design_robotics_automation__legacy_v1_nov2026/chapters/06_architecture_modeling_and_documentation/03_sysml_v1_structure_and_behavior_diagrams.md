## SysML v1 Structure and Behavior Diagrams


### Overview

**SysML v1** (the OMG Systems Modeling Language, versions 1.x) is a graphical modeling language for specifying, analyzing, and documenting systems that combine hardware, software, data, procedures, and people. It is defined as a **UML 2 profile**: it reuses a subset of UML and adds systems-engineering constructs such as blocks, flow properties, constraint blocks, allocations, and requirements. [Unverified: the exact UML version and subset differ between SysML 1.x releases. Confirm against the release you use.]

SysML v1 defines **nine diagram types**, grouped into structure, behavior, and requirements. This material covers the four structure diagrams and four behavior diagrams in detail, and gives the requirement diagram brief treatment because it relates the other eight to needs.

**Key Points**

- Diagrams are **views of one underlying model**. An element drawn on several diagrams is the same model element.
- Structure diagrams answer "what is the system made of and how is it connected." Behavior diagrams answer "what does it do, when, and in what order."
- SysML v1 is graphical. Its normative interchange format is XMI, and unlike its successor it has no standard textual notation.
- Tool behavior, rendering, and supported constructs vary between vendors and versions.

```mermaid
flowchart TB
    SYSML[SysML v1 Diagrams]
    SYSML --> STRUCT[Structure]
    SYSML --> BEHAV[Behavior]
    SYSML --> REQ[Requirement]
    STRUCT --> BDD[Block Definition Diagram bdd]
    STRUCT --> IBD[Internal Block Diagram ibd]
    STRUCT --> PAR[Parametric Diagram par]
    STRUCT --> PKG[Package Diagram pkg]
    BEHAV --> ACT[Activity Diagram act]
    BEHAV --> SD[Sequence Diagram sd]
    BEHAV --> STM[State Machine Diagram stm]
    BEHAV --> UC[Use Case Diagram uc]
    REQ --> RD[Requirement Diagram req]
```

---

### Diagram Frames and Headers

Every SysML diagram is drawn inside a **frame** with a header:

$$\texttt{diagram kind [model element type] model element name [diagram name]}$$

**Example**

```plaintext
bdd [package] RobotCellStructure [Cell Block Hierarchy]
ibd [block] PalletizingCell [Cell Internal Connections]
act [activity] PickAndPlace [Pick and Place Flow]
stm [state machine] CellMode [Operating Modes]
```

The kind abbreviations are `bdd`, `ibd`, `par`, `pkg`, `act`, `sd`, `stm`, `uc`, and `req`. The header tells the reader which model element the diagram describes and which diagram kind it is.

---

### Structure Diagrams

#### 1. Block Definition Diagram (bdd)

The **block definition diagram** shows **blocks** (reusable type definitions) and the relationships between them. A block can represent hardware, software, a person, a facility, or any system element.

**Block compartments** (each optional, shown as needed):

| Compartment | Contents |
| --- | --- |
| `parts` | Properties owned by composition (the block's structural decomposition) |
| `references` | Properties that refer to blocks owned elsewhere |
| `values` | Value properties typed by value types, usually with units |
| `operations` | Behaviors the block can perform |
| `constraints` | Constraints owned by the block |
| `ports` | Interaction points |
| `flow properties` | Things that may flow in or out (in flow-port usage) |

**Relationships on a bdd:**

| Relationship | Notation | Meaning |
| --- | --- | --- |
| Composition | Filled diamond at the whole | Part-whole with exclusive ownership |
| Shared aggregation | Hollow diamond | Part-whole, part may be shared |
| Reference association | Plain association line | A block refers to another without owning it |
| Generalization | Hollow triangle arrow to the general block | Specialization and inheritance |
| Dependency | Dashed arrow | One element depends on another |
| Multiplicity | `1`, `0..*`, `2..4` | Number of instances allowed |

Other bdd elements include **value types** (with units and dimensions), **enumerations**, **signals**, **interface blocks**, **actors**, and **constraint blocks**.

Below is a graphical bdd of the cell hierarchy.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 360" font-family="sans-serif" font-size="12">
<title>bdd PalletizingCell Block Hierarchy (svg_diagram)</title>
<text x="330" y="20" text-anchor="middle" font-weight="bold">bdd [package] RobotCellStructure (svg_diagram)</text>
<rect x="230" y="40" width="200" height="72" fill="#e8f0fe" stroke="#3b5bdb" />
<text x="330" y="58" text-anchor="middle" font-style="italic">«block»</text>
<text x="330" y="74" text-anchor="middle" font-weight="bold">PalletizingCell</text>
<line x1="230" y1="82" x2="430" y2="82" stroke="#3b5bdb" />
<text x="240" y="100">cycleTime : Time</text>
<rect x="20" y="230" width="160" height="80" fill="#fff4e6" stroke="#f08c00" />
<text x="100" y="248" text-anchor="middle" font-style="italic">«block»</text>
<text x="100" y="264" text-anchor="middle" font-weight="bold">TaskPlanner</text>
<line x1="20" y1="272" x2="180" y2="272" stroke="#f08c00" />
<text x="30" y="290">planRate : Frequency</text>
<rect x="200" y="230" width="170" height="80" fill="#fff4e6" stroke="#f08c00" />
<text x="285" y="248" text-anchor="middle" font-style="italic">«block»</text>
<text x="285" y="264" text-anchor="middle" font-weight="bold">MotionController</text>
<line x1="200" y1="272" x2="370" y2="272" stroke="#f08c00" />
<text x="210" y="290">loopPeriod : Time</text>
<rect x="390" y="230" width="120" height="80" fill="#ffe3e3" stroke="#e03131" />
<text x="450" y="248" text-anchor="middle" font-style="italic">«block»</text>
<text x="450" y="264" text-anchor="middle" font-weight="bold">SafetyPLC</text>
<line x1="390" y1="272" x2="510" y2="272" stroke="#e03131" />
<text x="400" y="290">reaction : Time</text>
<rect x="530" y="230" width="110" height="80" fill="#f3f0ff" stroke="#7048e8" />
<text x="585" y="248" text-anchor="middle" font-style="italic">«block»</text>
<text x="585" y="264" text-anchor="middle" font-weight="bold">RobotArm</text>
<line x1="530" y1="272" x2="640" y2="272" stroke="#7048e8" />
<text x="540" y="290">payload : Mass</text>
<polygon points="330,112 322,124 330,136 338,124" fill="#000" />
<line x1="322" y1="124" x2="100" y2="230" stroke="#000" />
<line x1="326" y1="136" x2="285" y2="230" stroke="#000" />
<line x1="334" y1="136" x2="450" y2="230" stroke="#000" />
<line x1="338" y1="124" x2="585" y2="230" stroke="#000" />
<text x="120" y="200" font-size="11">1</text>
<text x="290" y="205" font-size="11">1</text>
<text x="440" y="205" font-size="11">1</text>
<text x="560" y="205" font-size="11">1..2</text>
<text x="330" y="345" text-anchor="middle" font-style="italic" font-size="11">Filled diamond = composition. Numbers = multiplicities.</text>
</svg>

#### 2. Internal Block Diagram (ibd)

The **internal block diagram** shows the **internal structure of one block**: its parts, ports, and connectors, plus what flows across them. Where the bdd defines types, the ibd shows how instances of those types (as **part properties**) are wired in the context of an enclosing block.

| Element | Meaning |
| --- | --- |
| Part property | A usage of a block inside the enclosing block |
| Reference property | A link to an element owned elsewhere |
| Port | An interaction point on a block or part |
| Connector | Links parts or ports |
| Item flow | What flows along a connector (data, energy, material, commands) |
| Binding connector | States that two properties are equal (commonly links value properties to constraint parameters) |
| Nested parts | Parts of parts, showing hierarchical internal structure |

**Port kinds in SysML v1:**

| Port Kind | Description |
| --- | --- |
| Standard port | UML-derived port with required and provided interfaces |
| Flow port (atomic and non-atomic) | Earlier flow-oriented port constructs. Flow ports were deprecated in later 1.x releases in favor of newer constructs. [Unverified: confirm exact release] |
| Proxy port | Exposes features of the owning block's parts through interface blocks |
| Full port | Behaves as a part-like port with its own behavior and structure |

**Behavior Notes:** Port and flow modeling is one of the most version- and tool-dependent areas of SysML v1. Confirm what your tool supports.

```mermaid
flowchart LR
    subgraph CELL[ibd PalletizingCell]
        PLAN[planner : TaskPlanner] -- JointCommand --> CTRL[controller : MotionController]
        CTRL -- DriveCurrent --> ARM[arm : RobotArm]
        SAFE[safety : SafetyPLC] -- STO signal --> CTRL
        ARM -- JointFeedback --> CTRL
        EST[eStop : EStopButton] -- EStopSignal --> SAFE
    end
```

The mermaid rendering above is a plain-text approximation. A SysML tool would draw parts as rectangles with port squares on their borders and labeled item flows on connectors.

#### 3. Parametric Diagram (par)

The **parametric diagram** expresses **mathematical relationships** among system properties. It is built from **constraint blocks** (reusable equations with parameters) and **binding connectors** that tie constraint parameters to value properties of blocks.

Typical uses include performance, mass, power, cost, and timing analyses that can be evaluated by an analysis tool or solver.

**Example:** A stopping-distance constraint for a mobile robot. A constraint block `StopDistanceConstraint` has parameters $d$, $v$, $t_r$, and $a$ and the constraint:

$$d = v\,t_r + \frac{v^2}{2a}$$

where $d$ is stopping distance, $v$ is initial speed, $t_r$ is the reaction time, and $a$ is the constant braking deceleration.

**Output (illustrative numbers)**

With $v = 1.5\,\text{m/s}$, $t_r = 0.2\,\text{s}$, and $a = 3\,\text{m/s}^2$:

$$d = 1.5(0.2) + \frac{1.5^2}{2(3)} = 0.30 + 0.375 = 0.675\,\text{m}$$

A parametric diagram binds $v$, $t_r$, and $a$ to value properties of the vehicle blocks. It binds $d$ to a property that a requirement (for example, "stop within 1 m") can constrain. These numbers are illustrative only and are not safety data.

| Parametric Element | Role |
| --- | --- |
| Constraint block | Reusable equation with typed parameters |
| Constraint property | Usage of a constraint block within a context block |
| Constraint parameter | An input or output of the equation |
| Binding connector | Connects parameters to value properties (equality) |

#### 4. Package Diagram (pkg)

The **package diagram** organizes the model into **packages** (namespaces) and shows their dependencies. It also organizes views and viewpoints.

| Element | Meaning |
| --- | --- |
| Package | A container for model elements |
| Containment | Nesting of packages and elements |
| Import | Makes elements of another package available in this package's namespace |
| Access | Like import but with private visibility |
| Dependency | Package-level dependency |
| Profile and model library | Reusable definitions applied or referenced by the model |

**Recommended top-level organization for a robotics model:**

```plaintext
RobotCellModel
├── 01_Requirements
├── 02_Context
├── 03_Structure
│   ├── Blocks
│   ├── ValueTypes
│   └── Interfaces
├── 04_Behavior
│   ├── Activities
│   ├── StateMachines
│   └── Interactions
├── 05_Analysis
├── 06_Allocations
└── 07_Views
```

---

### Behavior Diagrams

#### 1. Activity Diagram (act)

The **activity diagram** models **flow of control and flow of objects** among actions. It is the main diagram for functional decomposition and workflows.

| Element | Meaning |
| --- | --- |
| Action | A unit of behavior (`call behavior action` invokes another activity) |
| Control flow | Ordering between actions |
| Object flow | Movement of typed items between actions through pins |
| Initial node / Activity final / Flow final | Start of the activity, end of all flow, end of one flow |
| Decision / Merge | Conditional branching and rejoining (with guards) |
| Fork / Join | Start and synchronize concurrent flows |
| Partition (swimlane) | Groups actions by responsible block or actor, and can express allocation |
| Accept event action / Send signal action | Wait for and emit events or signals |
| Interruptible region | Region whose flow can be cut short by an event (for example, an emergency stop) |
| Pins | Typed inputs and outputs of actions |

SysML extends activities with **continuous and streaming flows**, **rates**, **probabilities** on outgoing edges, and **control operators**. [Unverified: extent of tool support for these extensions varies by vendor.]

```mermaid
flowchart TD
    S([Start]) --> A[Receive pick and place order]
    A --> B[Move to approach pose]
    B --> C[Close gripper]
    C --> D{Grip confirmed?}
    D -->|yes| E[Move to place pose]
    D -->|no| R[Retry grasp]
    R --> C
    E --> F[Open gripper]
    F --> G[Report completion]
    G --> H([Activity final])
    X((E-stop event)) -.interrupts region.-> Z[Enter safe stop]
```

The dashed E-stop edge shows the intent of an interruptible region. Standard activity notation would draw a dashed region boundary with an interrupting edge.

#### 2. Sequence Diagram (sd)

The **sequence diagram** shows **interactions over time** between **lifelines** (instances of blocks or actors).

| Element | Meaning |
| --- | --- |
| Lifeline | A participant, drawn as a dashed vertical line under a header |
| Message | Synchronous call, asynchronous call, reply, or signal |
| Execution specification | The period during which a participant is active |
| Combined fragment | `alt` (choices), `opt` (optional), `loop`, `par` (parallel), `ref` (reference to another interaction) |
| State invariant | Condition on a lifeline at a point in time |
| Time and duration constraint | Timing requirement on messages |

```mermaid
sequenceDiagram
    participant Op as Operator
    participant ES as EStopButton
    participant SP as SafetyPLC
    participant MC as MotionController
    participant AR as RobotArm
    Op->>ES: press
    ES->>SP: EStopSignal
    SP->>MC: safeTorqueOff
    MC->>AR: cutDrivePower
    AR-->>MC: motionStopped
    MC-->>SP: stopConfirmed
    Note over ES,AR: Total time must satisfy the stopping-time budget
```

Sequence diagrams are useful for interface design because each message must correspond to an operation, signal, or item flow that exists on a block or connector.

#### 3. State Machine Diagram (stm)

The **state machine diagram** models the **life cycle or operating modes** of one block in response to events.

| Element | Meaning |
| --- | --- |
| State | A condition during which the block behaves in a defined way |
| Initial pseudostate / Final state | Entry and termination points |
| Transition | Change of state, labeled `event [guard] / effect` |
| Event kinds | Signal event, call event, change event (`when(...)`), time event (`after(...)`) |
| Entry, do, exit behaviors | Behaviors run on entering, during, and leaving a state |
| Composite state | State containing sub-states |
| Orthogonal regions | Concurrent regions within a composite state |
| History pseudostate | Resume the last active sub-state |
| Choice / Junction / Fork / Join | Dynamic and static branching, and region synchronization |
| Submachine | Reusable state machine referenced from another |

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Running : StartCommand [interlocks OK]
    Running --> Faulted : FaultSignal
    Running --> SafeStop : EStop
    Faulted --> Idle : ResetCommand
    SafeStop --> Idle : ResetCommand [E-stop released]
    Running --> Idle : CycleComplete
```

**Example transition label:** `EStop / cutDrivePower()` reads as "on the EStop event, execute cutDrivePower."

#### 4. Use Case Diagram (uc)

The **use case diagram** shows **services a system provides to actors** at a high level. It defines the boundary of the **subject** and the interactions that matter to its users.

| Element | Meaning |
| --- | --- |
| Actor | External role (human or system) interacting with the subject |
| Use case | A goal-oriented service provided by the subject |
| Subject boundary | Rectangle around the use cases the subject provides |
| Association | Actor participates in a use case |
| Include | A use case always incorporates another |
| Extend | A use case is optionally extended by another under a condition |
| Generalization | Specialized actors or use cases |

**Example (robot cell):** Actors are Operator, Maintenance Technician, and Warehouse Management System. Use cases are "Run Palletizing Cycle," "Change Pallet Pattern," "Perform Emergency Stop," and "Diagnose Fault." "Perform Emergency Stop" can be modeled as an extension of "Run Palletizing Cycle."

---

### The Requirement Diagram (req)

The **requirement diagram** is a separate category. It captures textual requirements with identifiers and relates them to design, analysis, and verification elements.

| Relationship | Meaning |
| --- | --- |
| Containment | Requirement hierarchy |
| Derive | A requirement derived from another |
| Satisfy | A design element satisfies a requirement |
| Verify | A test case verifies a requirement |
| Refine | A model element clarifies a requirement |
| Trace | A general traceability link |

---

### How the Diagrams Fit Together

| Question | Best Diagram |
| --- | --- |
| What are the system's components and types? | bdd |
| How are the parts wired and what flows between them? | ibd |
| Which equations relate properties? | par |
| How is the model organized? | pkg |
| What order do functions execute in? | act |
| Who talks to whom, and when? | sd |
| What modes and events govern one block? | stm |
| Who uses the system and for what? | uc |
| What must be satisfied and verified? | req |

**Typical relationships among diagrams**

- Actions in an activity are **allocated** to blocks defined in the bdd, often through partitions.
- Messages in a sequence diagram correspond to operations, signals, or item flows on blocks and connectors.
- State machine events correspond to signals or operations of the owning block.
- Value properties in blocks are bound to constraint parameters in parametric diagrams.
- Requirements are satisfied by blocks and verified by test cases.

---

### Practical Modeling Workflow

1. **Define the context** with a bdd or ibd of the system and its external actors.
2. **Capture use cases** to bound the services.
3. **Capture requirements** with identifiers and measurable targets.
4. **Model behavior** with activities for functions, state machines for modes, and sequences for key interactions.
5. **Model structure** with a bdd for types and an ibd for wiring, including ports and flows.
6. **Allocate** functions to blocks.
7. **Quantify** with value properties, constraint blocks, and parametric diagrams.
8. **Link** requirements with satisfy and verify relationships.
9. **Review** consistency across diagrams and packages.

---

### Naming and Style Conventions

- Name blocks with singular nouns in PascalCase (`MotionController`) and properties in camelCase (`loopPeriod`).
- Give value properties **types with units** rather than plain numbers.
- Keep each diagram focused on one concern, and use `ref` and call behavior actions to avoid oversized diagrams.
- Show only the compartments relevant to the diagram's purpose.
- Use stereotypes and short requirement identifiers consistently.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Drawing diagrams as pictures rather than model elements | No consistency or traceability | Model in a tool that stores elements once |
| Confusing bdd and ibd | Types and usages get mixed | bdd for definitions, ibd for internal context |
| Overusing composition | Rigid, wrong ownership | Use references for shared or external elements |
| Unconnected ports and untyped item flows | Ambiguous interfaces | Type every port and flow |
| Activities with no allocation | Functions with no owner | Use partitions or allocations |
| Sequence diagrams inconsistent with blocks | Messages with no operation or signal | Derive messages from block features |
| State machines lacking a defined start or fault path | Unhandled modes | Define initial states and error transitions |
| Requirements only as text | No coverage measurement | Link satisfy and verify relationships |

---

### Caveats

- SysML v1 has several releases (1.x). Diagram details, port semantics, and notation options differ between them.
- Tools differ in rendering, supported constructs, and simulation or execution capabilities.
- Examples and numbers here are teaching sketches, not production models or safety data.
- Safety-critical design still requires hazard analysis and formal safety processes. Diagrams support but do not replace them.
- Verify normative statements against the OMG specification documents for your release.

---

### Conclusion

SysML v1's structure diagrams (bdd, ibd, par, pkg) define what a system is made of, how the pieces connect, which equations govern their properties, and how the model is organized. Its behavior diagrams (act, sd, stm, uc) define what the system does, how parts interact over time, which modes it operates in, and whom it serves. Used together as views of a single model, and linked to requirements, they give robotics and automation teams a traceable description of both design and behavior.

**Next Steps**

- Build a bdd and an ibd for a small robot cell and check that every connector has typed ports and flows.
- Model a state machine for operating modes and a sequence diagram for the emergency-stop path.
- Add a parametric diagram for a timing or stopping-distance budget and link it to a requirement.

### Related Topics

- Block Definition and Internal Block Diagram Semantics
- Ports, Interfaces, and Item Flows
- Parametric Modeling and Constraint Blocks
- Activity Modeling and Allocation
- State Machine Design for Modes and Faults
- Requirements Modeling and Traceability
- Model-Based Systems Engineering Methodologies
- SysML v1 to SysML v2 Migration