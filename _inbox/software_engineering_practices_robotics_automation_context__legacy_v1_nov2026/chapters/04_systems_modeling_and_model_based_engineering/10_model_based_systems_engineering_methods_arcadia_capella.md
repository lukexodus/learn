## Model Based Systems Engineering Methods (Arcadia, Capella)


### Overview

**Model-Based Systems Engineering (MBSE)** is the practice of using formal, machine-processable models as the primary artifact of systems engineering, in place of document-centric specifications. A **method** tells engineers what to model, in what order, at what level of abstraction, and how the models relate. A **tool** provides the notation, editors, and analysis support. A **language** provides the modeling constructs (for example, SysML).

**Arcadia** (ARchitecture Analysis & Design Integrated Approach) is a model-based engineering method for systems, hardware, and software architectures, developed by Thales. **Capella** is the open-source modeling workbench that implements Arcadia. It was released by Thales as open source and is hosted by the Eclipse Foundation. Together they form a method-plus-tool pair with a fixed set of engineering levels ("perspectives"), a dedicated semantic metamodel, and diagram types tailored to each level.

In robotics and automation, Arcadia/Capella is used to capture stakeholder needs, define the system boundary, allocate functions to logical and physical components, analyze interfaces and exchange data, and trace design choices back to needs.

**Key Points**

- Arcadia separates the **problem space** (what stakeholders need and what the system must do) from the **solution space** (how the system is organized and built).
- Arcadia defines successive engineering levels: **Operational Analysis (OA)**, **System Analysis (SA)**, **Logical Architecture (LA)**, **Physical Architecture (PA)**, and **End-Product Breakdown Structure (EPBS)**.
- Each level reuses a common set of concepts (actors, functions, exchanges, scenarios, modes and states, data), with level-specific meaning.
- **Functional analysis** and **component architecture** are modeled separately and linked by **allocation**.
- Capella is based on the Eclipse ecosystem (EMF and Sirius) and uses a dedicated metamodel rather than UML or SysML, though it can exchange with them through bridges and add-ons.
- Arcadia is **not** a process with fixed phases. It is iterative and supports top-down, bottom-up, and middle-out approaches.
- Behavioral claims about specific Capella versions, add-ons, and diagram names may vary, so consult the documentation of the installed version.

---

### MBSE Foundations

#### Document-Centric vs. Model-Centric Engineering

| Aspect | Document-centric | Model-centric (MBSE) |
| --- | --- | --- |
| Primary artifact | Word/Excel/PDF specifications | Shared, structured model |
| Consistency | Manual review | Automated checks on model elements |
| Traceability | Manually maintained matrices | Links between model elements |
| Views | Separately authored | Generated from one model |
| Change impact | Hard to assess | Queried through relations |
| Reuse | Copy and paste | Model libraries, patterns |

#### Method, Language, Tool

| Concept | Definition | Examples |
| --- | --- | --- |
| **Method** | Guidance on activities, sequence, and work products | Arcadia, OOSEM, Harmony-SE, MagicGrid |
| **Language** | Concepts and notation for building models | SysML v1, SysML v2, UML, Capella's own notation |
| **Tool** | Software implementing editors, validation, and generation | Capella, Cameo Systems Modeler, Enterprise Architect, Rhapsody |

A **metamodel** is a model that defines the concepts and relationships allowed in models of a language. Arcadia's concepts are defined by Capella's metamodel, which is why Capella models can be queried and transformed programmatically.

#### Common MBSE Method Families

| Method | Origin / Focus |
| --- | --- |
| **Arcadia** | Thales; need/solution separation, functional and component analysis, tool-supported by Capella |
| **OOSEM** | Object-Oriented Systems Engineering Method; SysML-oriented, use-case driven |
| **Harmony-SE** | IBM; SysML-based, strong on simulation and requirements traceability |
| **MagicGrid** | Framework organizing SysML models into a grid of domains and pillars |
| **JPL SE approach** | State-analysis-based approach for flight and robotic systems |

---

### Arcadia Method

#### Principles

1. **Need before solution.** Stakeholder needs and system-level functional analysis are modeled before architectural choices.
2. **Separation of functional and structural views.** Functions describe what is done; components describe who or what does it. The two are linked by allocation.
3. **Progressive refinement.** Each engineering level refines the previous one, with explicit traceability between levels.
4. **Multiple viewpoints.** Concerns such as safety, performance, interfaces, and cost are analyzed through dedicated viewpoints on the same model.
5. **Shared model as single source of truth.** Analyses, documents, and generated artifacts derive from the model.

#### Problem Space and Solution Space

| Space | Levels | Question answered |
| --- | --- | --- |
| **Problem space (need)** | Operational Analysis, System Analysis | What do users need to accomplish, and what must the system do for them? |
| **Solution space** | Logical Architecture, Physical Architecture, EPBS | How is the system organized and built to meet that need? |

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 340" width="720" height="340" font-family="sans-serif" font-size="13">
<title>Arcadia Engineering Levels (svg_diagram)</title>
<text x="360" y="22" text-anchor="middle" font-weight="bold">Arcadia Engineering Levels (svg_diagram)</text>
<rect x="30" y="45" width="400" height="120" fill="#f4f8ff" stroke="#3366aa" stroke-width="2" stroke-dasharray="6,4" />
<text x="230" y="63" text-anchor="middle" font-size="12" fill="#3366aa">Problem space (need)</text>
<rect x="30" y="180" width="400" height="145" fill="#f6fff4" stroke="#338833" stroke-width="2" stroke-dasharray="6,4" />
<text x="230" y="198" text-anchor="middle" font-size="12" fill="#338833">Solution space</text>
<rect x="60" y="72" width="340" height="34" fill="#eef" stroke="#333" stroke-width="2" />
<text x="230" y="94" text-anchor="middle">Operational Analysis (OA): stakeholders and their activities</text>
<rect x="60" y="120" width="340" height="34" fill="#eef" stroke="#333" stroke-width="2" />
<text x="230" y="142" text-anchor="middle">System Analysis (SA): system boundary and functions</text>
<rect x="60" y="208" width="340" height="34" fill="#efe" stroke="#333" stroke-width="2" />
<text x="230" y="230" text-anchor="middle">Logical Architecture (LA): logical components</text>
<rect x="60" y="254" width="340" height="30" fill="#efe" stroke="#333" stroke-width="2" />
<text x="230" y="274" text-anchor="middle">Physical Architecture (PA): implementation nodes</text>
<rect x="60" y="290" width="340" height="28" fill="#efe" stroke="#333" stroke-width="2" />
<text x="230" y="309" text-anchor="middle">EPBS: configuration items and requirements</text>
<line x1="230" y1="106" x2="230" y2="118" stroke="#333" stroke-width="2" marker-end="url(#arrA)" />
<line x1="230" y1="154" x2="230" y2="206" stroke="#333" stroke-width="2" marker-end="url(#arrA)" />
<line x1="230" y1="242" x2="230" y2="252" stroke="#333" stroke-width="2" marker-end="url(#arrA)" />
<line x1="230" y1="284" x2="230" y2="288" stroke="#333" stroke-width="2" marker-end="url(#arrA)" />
<rect x="470" y="72" width="230" height="60" fill="#ffe" stroke="#333" stroke-width="2" />
<text x="585" y="94" text-anchor="middle">Stakeholders and</text>
<text x="585" y="112" text-anchor="middle">operational needs</text>
<rect x="470" y="208" width="230" height="60" fill="#fee" stroke="#333" stroke-width="2" />
<text x="585" y="230" text-anchor="middle">Constraints: technology,</text>
<text x="585" y="248" text-anchor="middle">cost, safety, standards</text>
<line x1="470" y1="102" x2="402" y2="90" stroke="#333" stroke-width="2" marker-end="url(#arrA)" />
<line x1="470" y1="238" x2="402" y2="230" stroke="#333" stroke-width="2" marker-end="url(#arrA)" />
</svg>

**Explanation:** The upper block captures need, the lower block captures the solution. Stakeholder needs drive the upper levels, while technology, cost, safety, and standards constrain the solution levels. Arrows indicate refinement, and links between levels provide traceability in both directions.

---

### Arcadia Engineering Levels

#### Operational Analysis (OA)

Purpose: understand **what users and stakeholders need to accomplish**, independent of any system. The system under design is not yet a boundary in the model.

| Concept | Meaning |
| --- | --- |
| **Operational Entity / Actor** | A stakeholder, organization, or external party involved in operations |
| **Operational Activity** | Something entities do to achieve goals |
| **Operational Capability** | A goal or ability that stakeholders need |
| **Operational Process / Scenario** | Ordered sequence of activities and interactions |
| **Operational Interaction** | Exchange of information or material between activities or entities |
| **Concept** | Important domain notion that appears in interactions |

Typical questions: Who uses the robot? In what missions? What do operators, maintenance staff, and safety officers each do? What external constraints exist?

#### System Analysis (SA)

Purpose: define the **system boundary** and what the system must do to satisfy operational needs. The system is treated as a black box.

| Concept | Meaning |
| --- | --- |
| **System** | The single element of interest, a black box |
| **Actor** | External entity interacting with the system (human or another system) |
| **System Function** | Something the system does, described from the outside |
| **Functional Exchange** | Data or material flowing between functions |
| **Mission** | High-level objective involving the system and actors |
| **Capability** | Ability of the system to provide a service; relates functions, actors, and scenarios |
| **Functional Chain** | An ordered path through functions and exchanges used to analyze an end-to-end behavior |
| **Scenario** | Sequence of interactions between actors and the system |
| **Modes and States** | Behavioral states of the system |
| **Interface / Exchange Item** | Definition of what is exchanged at the boundary |

#### Logical Architecture (LA)

Purpose: define a **conceptual, technology-independent decomposition** of the system into logical components that jointly satisfy system functions.

| Concept | Meaning |
| --- | --- |
| **Logical Component** | Building block with responsibilities; can be decomposed hierarchically |
| **Logical Function** | Function refined from system functions and allocated to components |
| **Component Exchange** | Interaction between logical components |
| **Functional Allocation** | Assignment of functions to components |
| **Interface** | Contract of exchange items between components |
| **Logical Actor** | External actor as seen at this level |

Typical decisions at this level: which subsystems exist (perception, planning, motion control, safety supervisor), how responsibilities are split, and which non-functional constraints (safety, performance) drive the split.

#### Physical Architecture (PA)

Purpose: define the **final architecture** including implementation and deployment choices.

| Concept | Meaning |
| --- | --- |
| **Physical Component** | Either a **behavior** component (realizes functions, for example software) or a **node** component (hosts behavior components, for example hardware) |
| **Deployment** | Allocation of behavior components to node components |
| **Physical Link / Path** | Physical interconnections such as buses and their use by exchanges |
| **Physical Function** | Function refined for the chosen technology |
| **Component Exchange** | Interaction between physical components, realized over physical paths |

Typical decisions: which computing unit runs the planner, which CAN or Ethernet bus carries motor commands, and where redundancy is placed.

#### End-Product Breakdown Structure (EPBS)

Purpose: define **configuration items** and the requirements that each item must satisfy, forming the contract with suppliers or development teams. Each configuration item is linked to the physical components it groups, and each item receives allocated requirements and interface definitions.

#### Level Comparison

| Level | Main question | System viewed as | Main elements |
| --- | --- | --- | --- |
| OA | What do stakeholders need to do? | Not yet defined | Entities, activities, capabilities |
| SA | What must the system do? | Black box | Actors, system functions, missions |
| LA | How is it logically organized? | Decomposed into components | Logical components, functions, interfaces |
| PA | How is it implemented? | Decomposed into implementation | Behavior/node components, deployment, links |
| EPBS | What is procured or developed? | Configuration items | Items, allocated requirements |

#### Traceability Between Levels

Elements at each level are linked to those at the level above by **realization** relationships. Examples: a logical component realizes system-level responsibilities; a physical component implements one or more logical components; a system function realizes operational activities. These links support impact analysis: changing an operational need highlights the functions, components, and configuration items affected.

```mermaid
flowchart TD
    OA[OA: Operational Activity: Inspect asset] -->|realized by| SA[SA: System Function: Capture image]
    SA -->|realized by| LA[LA: Logical Function: Acquire and tag image]
    LA -->|allocated to| LC[LA: Logical Component: Perception subsystem]
    LC -->|implemented by| PC[PA: Behavior Component: Vision node]
    PC -->|deployed on| ND[PA: Node Component: Onboard compute unit]
    ND -->|grouped in| CI[EPBS: Configuration Item: Compute module]
```

**Explanation:** The chain shows one operational activity refined down to a hardware configuration item. Each arrow is a traceability link that supports impact analysis.

---

### Functional Analysis and Functional Chains

#### Functions and Exchanges

A **function** transforms inputs into outputs. Exchanges carry **exchange items** (data, energy, material). Functions form a directed graph that is allocated to components.

#### Functional Chains

A **functional chain** is a chosen path through the function graph that represents an end-to-end behavior, for example "detect obstacle then stop". Chains are used to:

- Analyze end-to-end **latency** and **throughput**.
- Perform **safety analysis** (for example, identify functions that a hazard depends on).
- Define **scenarios** and test cases.

For a chain of $n$ functions with allocated latencies $l_i$ (including communication latencies $c_i$ between them), an additive latency budget is:

$$L_{chain} = \sum_{i=1}^{n} l_i + \sum_{i=1}^{n-1} c_i \;\le\; L_{max}$$

This additive form assumes serial execution of the functions, and it ignores queueing and jitter. Real timing analysis must use measured or analyzed worst-case values from the target system.

#### Allocation Completeness

Allocation coverage can be tracked as a model metric:

$$C_{alloc} = \frac{|F_{allocated}|}{|F|}$$

where $F$ is the set of functions at a level and $F_{allocated}$ is the subset allocated to at least one component. A value below 1 indicates functions with no owner.

---

### Capella

#### Overview

**Capella** is a graphical modeling workbench that implements Arcadia. It is built on the Eclipse platform using the Eclipse Modeling Framework (EMF, which provides model persistence and reflective APIs) and Sirius (which provides graphical editors defined declaratively). Capella models are stored in files that combine semantic model data and diagram data; in typical projects there is a `.capella` semantic model file and an `.aird` diagram/representation file.

#### Main Features

| Feature | Description |
| --- | --- |
| **Level-specific diagrams** | Diagram kinds for each Arcadia level with palettes restricted to legitimate concepts |
| **Semantic browser and model explorer** | Tree-based exploration of all model elements |
| **Model validation** | Built-in rules that check consistency (for example, unallocated functions or missing links) |
| **Viewpoints** | Optional extensions that add concepts, diagrams, and rules |
| **Transition tools** | Guided creation of elements at one level from elements of the previous level |
| **Requirements and traceability** | Links from model elements to requirements, typically through an add-on |
| **Documentation generation** | Export of models to documents through add-ons or templates |
| **Model differencing and merging** | Comparison of model versions, typically with collaboration add-ons |
| **Scripting and automation** | Java APIs, and community Python libraries |

#### Typical Diagram Kinds

Names and availability depend on version and installed viewpoints.

| Level | Diagram | Purpose |
| --- | --- | --- |
| OA | Operational Entity Breakdown | Structure of stakeholders |
| OA | Operational Architecture Blank | Entities, activities, and interactions |
| OA | Operational Capabilities | Capabilities and involved entities |
| OA | Operational Process Description | Ordered activities of a process |
| SA | Mission Blank / Missions Capabilities | Missions, capabilities, actors |
| SA | System Architecture Blank | System, actors, functions, allocations |
| SA | System Data Flow | Functions and exchanges |
| SA | Functional Chain Description | End-to-end chain |
| SA | Exchange Scenario | Sequence of interactions |
| SA / LA / PA | Modes and States | State machines |
| LA | Logical Architecture Blank / Logical Data Flow | Components, functions, exchanges |
| PA | Physical Architecture Blank / Physical Data Flow | Nodes, behavior components, links, deployment |
| All | Class Diagram Blank | Data model: classes, exchange items, data types |

#### Capella Ecosystem and Add-ons

| Add-on / Component | Purpose |
| --- | --- |
| **Requirements viewpoint** | Import and link requirements to model elements |
| **Team collaboration tools** | Multi-user work on shared models via a server |
| **Publication tools** (for example, M2Doc) | Generate Word and other documents from models |
| **Property values management** | Attach custom properties (mass, power, cost) to elements |
| **Simulation / scenario execution tools** | Animate scenarios and behaviors |
| **Git integration** | Version control at model level |
| **Python API (py-capellambse)** | Read and analyze models programmatically |
| **Bridges** | Exchange with SysML, requirements tools, simulation platforms, PLM |

Availability, maintenance status, and licensing of add-ons vary, so verify each against the Capella project documentation.

#### Relationship to SysML

**SysML** is a general-purpose systems modeling language, standardized by the OMG, that extends UML with requirements, blocks, parametrics, and other constructs. Capella and SysML overlap in purpose but differ in design.

| Aspect | Arcadia/Capella | SysML |
| --- | --- | --- |
| Kind | Method plus dedicated workbench and metamodel | General-purpose language; method-agnostic |
| Method guidance | Built in (levels, viewpoints) | Supplied separately (OOSEM, MagicGrid, etc.) |
| Notation | Tool-specific diagrams with a constrained palette | Standardized diagrams (block definition, internal block, activity, and others) |
| Flexibility | Opinionated, quick to start | Highly flexible, needs profiles and conventions |
| Interchange | Via bridges and export | Standard exchange formats (XMI; SysML v2 API) |

Both approaches are used in industry, and mapping between them is possible but not always lossless.

---

### Worked Example: Inspection Robot

The following example applies Arcadia to an autonomous **pipe-and-tank inspection robot**. It is illustrative, and the element names are chosen for teaching purposes.

#### Operational Analysis

| Element | Content |
| --- | --- |
| Operational entities | Inspection Operator, Maintenance Technician, Safety Officer, Asset Owner |
| Operational capabilities | Inspect asset, Report anomalies, Maintain robot, Ensure site safety |
| Operational activities | Plan inspection route, Supervise robot, Review inspection report, Perform preventive maintenance |
| Concept | Inspection report, Anomaly, Route plan |

#### System Analysis

| Element | Content |
| --- | --- |
| System | Inspection Robot System |
| Actors | Operator, Maintenance Technician, Site Safety System, Asset (inspected object) |
| System functions | Navigate route, Detect obstacles, Capture inspection data, Detect anomalies, Transmit report, Execute emergency stop, Monitor battery |
| Missions | Perform routine inspection, Respond to hazard |
| Capabilities | Autonomous navigation, Inspection data capture, Safe stop on hazard |
| Functional chain | Detect obstacles, then Execute emergency stop |

#### Logical Architecture

| Logical component | Allocated logical functions |
| --- | --- |
| Perception subsystem | Acquire range data, Detect obstacles, Capture image |
| Navigation subsystem | Localize, Plan path, Follow path |
| Mission manager | Sequence inspection tasks, Manage modes |
| Safety supervisor | Monitor safety conditions, Trigger emergency stop |
| Motion controller | Generate wheel commands, Regulate speed |
| Communication manager | Transmit report, Receive operator commands |
| Power manager | Monitor battery, Manage power modes |

#### Physical Architecture

| Physical component | Kind | Realizes / hosts |
| --- | --- | --- |
| Onboard compute unit | Node | Hosts perception, navigation, and mission behavior components |
| Safety controller | Node | Hosts safety supervisor behavior component (independent hardware) |
| Motor drive unit | Node | Hosts motion controller behavior component |
| LiDAR and camera | Node | Provide sensor exchanges to perception |
| Field bus (for example, CAN) | Physical link | Carries motor commands and safety signals |
| Wireless module | Node | Hosts communication behavior component |

```mermaid
flowchart LR
    subgraph Sensors
        LID[LiDAR]
        CAM[Camera]
    end
    subgraph Compute[Onboard compute unit]
        PER[Perception behavior]
        NAV[Navigation behavior]
        MIS[Mission behavior]
    end
    subgraph Safety[Safety controller]
        SAF[Safety supervisor behavior]
    end
    subgraph Drive[Motor drive unit]
        MOT[Motion controller behavior]
    end
    LID --> PER
    CAM --> PER
    PER -->|obstacles| NAV
    MIS -->|goals| NAV
    NAV -->|velocity cmd| MOT
    PER -->|obstacle flag| SAF
    SAF -->|stop cmd via bus| MOT
```

**Explanation:** The safety supervisor is deployed on independent hardware so that emergency stop does not depend on the general-purpose compute unit. This is an architectural decision recorded at the physical level and traced back to a safety need in the operational and system levels.

#### Data Model

Exchange items defined at the system boundary and logical interfaces can be kept consistent through a shared data model:

| Exchange item | Elements | Used between |
| --- | --- | --- |
| `ObstacleList` | list of (range, bearing, confidence) | Perception and Navigation |
| `VelocityCommand` | linear velocity, angular velocity | Navigation and Motion controller |
| `StopCommand` | reason code, timestamp | Safety supervisor and Motion controller |
| `InspectionReport` | asset id, findings, images | Mission manager and Communication manager |

---

### Modes, States, and Scenarios

**Modes and states** describe how the system behaves over time. **Scenarios** describe sequences of interactions for a specific capability.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Inspecting: start mission
    Inspecting --> Avoiding: obstacle detected
    Avoiding --> Inspecting: path clear
    Inspecting --> Returning: battery low
    Returning --> Charging: docked
    Charging --> Idle: charged
    Inspecting --> SafeStop: hazard
    Avoiding --> SafeStop: hazard
    Returning --> SafeStop: hazard
    SafeStop --> Idle: operator reset
```

**Explanation:** A hazard event leads to `SafeStop` from any active mode. This state machine belongs to the system analysis level and is refined in the logical and physical levels, where each subsystem receives its own modes.

A scenario for the "Safe stop on hazard" capability, in sequence-diagram form:

```mermaid
sequenceDiagram
    participant Env as Asset / Environment
    participant Per as Perception subsystem
    participant Saf as Safety supervisor
    participant Mot as Motion controller
    participant Op as Operator
    Env->>Per: hazard detected
    Per->>Saf: obstacle flag
    Saf->>Mot: stop command
    Mot-->>Saf: stopped acknowledgement
    Saf->>Op: hazard notification
    Op->>Saf: reset request
```

**Explanation:** Scenarios provide a concrete check on the functional chain and on component interfaces. Timing constraints can be attached to specific messages for latency analysis.

---

### Viewpoints and Analyses

Arcadia supports **viewpoints**, which are perspectives that add concepts or analyses without changing the core method.

| Viewpoint / analysis | Purpose |
| --- | --- |
| **Requirements** | Link stakeholder and system requirements to model elements |
| **Interface** | Define and verify interfaces and exchange items |
| **Safety / dependability** | Support hazard analysis, FMEA-style analysis, and fault propagation using functional chains and allocations |
| **Performance** | Latency, throughput, and resource budgets |
| **Cost / mass / power budgets** | Aggregate property values over components |
| **Integration, verification, validation (IVV)** | Plan tests from scenarios and requirements |
| **Data flow / data model** | Exchange item definitions and consistency |

**Budget aggregation example.** For a property such as mass, the value at a composite component equals the sum over its children (plus its own contribution):

$$m_{parent} = m_{own} + \sum_{c \in children} m_c$$

The same aggregation applies to power. A budget check compares the aggregate with a limit:

$$m_{robot} \le m_{max}$$

The model only reflects the values engineers enter, so estimates should carry an explicit confidence or source annotation.

---

### Working with Capella Models Programmatically

Because Capella models are structured data conforming to a metamodel, they can be queried and checked by scripts. One community option is **py-capellambse**, a Python library for reading Capella models. Method and attribute names may vary across versions, so the example below is a sketch to be adapted.

```python
import capellambse

# Load a Capella project (the .aird entry file)
model = capellambse.MelodyModel("inspection_robot/inspection_robot.aird")

# List logical components and their allocated functions
for comp in model.la.all_components:
    funcs = [f.name for f in comp.allocated_functions]
    print(f"{comp.name}: {funcs}")

# Find system functions with no allocation at logical level
unrealized = [
    f.name for f in model.sa.all_functions
    if not f.realizing_functions
]
print("System functions without a logical realization:", unrealized)

# Compute allocation coverage at the logical level
la_functions = list(model.la.all_functions)
allocated = [f for f in la_functions if f.owner is not None]
coverage = len(allocated) / len(la_functions) if la_functions else 1.0
print(f"Allocation coverage: {coverage:.0%}")
```

**Output (illustrative)**

```plaintext
Perception subsystem: ['Acquire range data', 'Detect obstacles', 'Capture image']
Navigation subsystem: ['Localize', 'Plan path', 'Follow path']
Safety supervisor: ['Monitor safety conditions', 'Trigger emergency stop']
System functions without a logical realization: []
Allocation coverage: 100%
```

**Explanation:** The script implements consistency checks (each system function is realized, each logical function has an owner) that a team can run in continuous integration. Attribute names such as `allocated_functions`, `realizing_functions`, and `owner` are [Unverified] for any specific py-capellambse release, so consult the installed version's documentation.

#### A Simple Custom Consistency Rule

```python
def check_unique_names(elements, kind):
    seen, dups = set(), set()
    for e in elements:
        if e.name in seen:
            dups.add(e.name)
        seen.add(e.name)
    if dups:
        raise SystemExit(f"Duplicate {kind} names: {sorted(dups)}")

check_unique_names(model.la.all_components, "logical component")
check_unique_names(model.pa.all_components, "physical component")
```

**Explanation:** Naming rules like this one complement Capella's built-in validation and can enforce project conventions.

---

### Generation from Capella Models

Capella models can feed downstream generation and analysis:

| Target | Approach |
| --- | --- |
| **Documents** | Template-based publication (for example, M2Doc) producing specifications and interface control documents |
| **ROS 2 skeletons** | Custom model-to-text scripts that read logical or physical components and emit packages, nodes, and launch files |
| **Interface definitions** | Generate `.msg`, `.srv`, or IDL from exchange items |
| **Simulation setups** | Export architecture and interface data to simulation platforms |
| **Verification models** | Map state machines and scenarios to model checkers |
| **Requirements coverage reports** | Query links between requirements and model elements |

**Example: generating ROS 2 message stubs from exchange items (sketch)**

```python
from jinja2 import Template

MSG = Template('''\
# Generated from Capella exchange item: {{ name }}
{%- for field, ftype in fields %}
{{ ftype }} {{ field }}
{%- endfor %}
''')

# Fields would be read from the model's data package; hard-coded here for illustration
print(MSG.render(name="VelocityCommand",
                 fields=[("linear_mps", "float32"), ("angular_rps", "float32")]))
```

**Output**

```plaintext
# Generated from Capella exchange item: VelocityCommand
float32 linear_mps
float32 angular_rps
```

**Explanation:** The unit conventions are placed in field names because ROS 2 message definitions carry no unit type. Mapping model data types to message types requires a project-defined convention, since the Capella data model and ROS 2 types do not correspond one-to-one.

---

### Adopting Arcadia/Capella: Practical Workflow

1. **Frame the engineering effort.** Identify stakeholders, scope, and viewpoints of interest (safety, performance, cost).
2. **Model the operational need (OA).** Capture entities, activities, and capabilities, and validate with stakeholders.
3. **Define the system boundary (SA).** Derive actors, functions, missions, capabilities, modes, and scenarios; define interfaces and exchange items.
4. **Explore logical architectures (LA).** Group functions into components, compare alternatives against criteria, and record the rationale.
5. **Choose the physical architecture (PA).** Select technologies, deploy behavior components to nodes, and define links.
6. **Derive configuration items and requirements (EPBS).** Establish items for development or procurement with allocated requirements.
7. **Analyze continuously.** Run validation rules, budget checks, and viewpoint analyses at every iteration.
8. **Maintain traceability and baselines.** Version the model, review changes, and generate documents from it.

```mermaid
flowchart TD
    A[Frame scope and stakeholders] --> B[OA: model operational need]
    B --> C[SA: define system boundary and functions]
    C --> D[LA: explore logical architectures]
    D --> E[PA: select physical architecture]
    E --> F[EPBS: configuration items and requirements]
    D -->|constraints found| C
    E -->|constraints found| D
    F -->|feedback from development| E
    C --> G[Analyses: safety, performance, budgets]
    D --> G
    E --> G
    G -->|findings| C
```

**Explanation:** Arcadia is iterative. Findings from architecture exploration and analyses feed back into earlier levels, and levels are typically worked in overlapping cycles rather than as strictly sequential phases.

---

### Method Comparison: Arcadia and Other Approaches

| Criterion | Arcadia/Capella | SysML with OOSEM | SysML with MagicGrid |
| --- | --- | --- | --- |
| Guidance | Integrated method with defined levels | Method layered on a general language | Framework organizing diagrams and domains |
| Modeling language | Capella metamodel | SysML | SysML |
| Need/solution separation | Explicit (OA, SA vs. LA, PA) | Present through analysis phases | Present through grid pillars |
| Learning curve | Moderate; tool restricts choices | Steeper; many degrees of freedom | Moderate to steep |
| Open-source tooling | Yes (Capella) | Depends on tool selection | Depends on tool selection |
| Standard exchange | Bridges and add-ons | SysML standard formats | SysML standard formats |

Fit depends on organizational tooling, standards commitments, and team skills rather than on an inherent superiority of one option.

---

### Common Pitfalls

- **Modeling the solution too early.** Jumping to logical or physical components without system analysis produces architectures with unclear rationale.
- **Confusing levels.** Placing implementation details (specific buses, software modules) in the system analysis level defeats need/solution separation.
- **Mixing function and structure.** Naming a function after the component that performs it (for example, "Perception subsystem") hides allocation choices.
- **Unallocated functions and dangling exchanges.** Without validation and coverage checks, functions or exchanges lack an owner or a realization.
- **Model as drawing.** Treating diagrams as pictures rather than views on a consistent semantic model, so that inconsistencies accumulate.
- **Excessive detail.** Modeling every function and component at maximum depth increases maintenance cost. Model to the depth that supports decisions and analyses.
- **Ignoring data modeling.** Undefined exchange items lead to interface mismatches between teams.
- **Neglecting model governance.** Without naming conventions, ownership, review, and baselines, multi-team models degrade.
- **Assuming the model guarantees behavior.** A consistent architecture model does not prove that timing, safety, or performance goals are met on real hardware. Those need dedicated analysis and testing, and behavior of real systems may vary.
- **Tool and version drift.** Add-ons, diagram names, and APIs differ between Capella releases, so pin versions and test automation scripts after upgrades.

---

**Conclusion**

Arcadia gives systems and robotics teams a structured route from operational need to physical implementation. It separates problem space from solution space, keeps functions distinct from components, and preserves traceability across five engineering levels. Capella turns that method into a concrete workbench with level-specific diagrams, validation, viewpoints, and programmatic access, which enables consistency checks, budget analyses, document generation, and downstream code and interface generation. Its effectiveness depends on disciplined level separation, appropriate modeling depth, rigorous data and interface definition, and model governance. The model supports engineering decisions but does not replace verification on the real system. Diagram names, add-on availability, and API details vary by version, so confirm them against the documentation of the specific Capella release in use.

**Next Steps**

**Related Topics**

- Arcadia operational analysis and stakeholder needs elicitation techniques
- Functional chains, scenarios, and end-to-end latency analysis
- Capella viewpoints and custom viewpoint development with Sirius
- Capella-to-SysML and SysML v2 interchange
- Requirements modeling and traceability in MBSE
- Safety analysis with MBSE (FMEA, fault trees, hazard analysis from architecture models)
- Team collaboration, model versioning, and model merging in Capella
- Programmatic model access with py-capellambse and Java APIs
- Document generation with M2Doc and model publication
- Generating ROS 2 and interface artifacts from Capella models
- Trade-off analysis and architecture alternative evaluation
- Digital thread and PLM integration for MBSE