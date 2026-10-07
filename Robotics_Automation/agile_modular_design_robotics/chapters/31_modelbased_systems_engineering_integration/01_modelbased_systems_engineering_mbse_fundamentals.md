## Model-Based Systems Engineering (MBSE) Fundamentals


### Overview

**Model-Based Systems Engineering (MBSE)** is the formalized application of modeling to support system requirements, design, analysis, verification, and validation activities, beginning in the conceptual design phase and continuing throughout development and later lifecycle phases. This is the definition promoted by the International Council on Systems Engineering (INCOSE) in its *Systems Engineering Vision 2020* document. Instead of treating a specification as a collection of loosely related documents (Word files, spreadsheets, slide decks, drawings), MBSE treats a **structured, queryable model** as the primary artifact, and produces documents, diagrams, and reports as **views** generated from that model.

For an agile, modular robotics program, MBSE addresses a specific problem: robots are tightly coupled mechanical, electrical, and software systems, and changes propagate across disciplines. A wheel-diameter change affects odometry calibration, motor torque sizing, battery runtime, and navigation parameters. Without a shared model, these dependencies live in engineers' heads and diverge across documents. With one, they can be traced, analyzed, and checked.

**Key Points**

- MBSE changes the **primary artifact** from documents to a model; documents become generated views.
- Its core promises are **consistency** (one source of truth), **traceability** (requirement to design to verification), **analyzability** (executable and queryable models), and **communication** (a shared vocabulary across disciplines).
- MBSE is a **methodology plus language plus tool** combination. A tool alone (drawing diagrams in a modeling tool) does not constitute MBSE; the value comes from a disciplined method and a coherent model.
- MBSE and agile are complementary when the model is built **incrementally** and scoped to the decisions it must support, not modeled exhaustively up front.

### The Problem MBSE Addresses

#### Document-Centric Systems Engineering

In a document-centric approach, system knowledge is scattered:

| Artifact | Typical problem |
| --- | --- |
| Requirements documents | Ambiguous prose; hard to check completeness or trace to design |
| Interface control documents (ICDs) | Drift out of sync with implementation |
| Architecture slide decks | Static; no consistency checking |
| Spreadsheets (mass, power, cost budgets) | Manually updated; version confusion |
| Test procedures | Weak or manual traceability to requirements |
| Discipline-specific tools (CAD, schematics, code) | Not linked to system-level intent |

The result is **inconsistency**, **stale information**, **costly change impact analysis**, and **late discovery of integration errors**.

#### The MBSE Response

```mermaid
flowchart LR
    subgraph DOC["Document-centric"]
        D1["Requirements doc"]
        D2["Architecture slides"]
        D3["ICD document"]
        D4["Budget spreadsheets"]
        D5["Test procedures"]
    end
    subgraph MODEL["Model-centric (MBSE)"]
        M["System model<br/>(single source of truth)"]
        V1["Requirements view"]
        V2["Architecture view"]
        V3["Interface view"]
        V4["Budget analysis"]
        V5["Verification view"]
        M --> V1
        M --> V2
        M --> V3
        M --> V4
        M --> V5
    end
    DOC -. "transition" .-> MODEL
```

### Core Concepts

#### Model, View, and Viewpoint

- A **model** is an abstraction of a system that captures selected characteristics relevant to a purpose, omitting others.
- A **view** is a representation of a model (or part of it) from a particular perspective, for example a block diagram, a table, or a behavior diagram.
- A **viewpoint** defines the conventions for constructing and interpreting a view, tied to a **stakeholder concern**. The ISO/IEC/IEEE 42010 standard for architecture description formalizes these ideas.

A key principle: **diagrams are views of the model, not the model itself.** Editing a diagram edits the underlying model elements; multiple diagrams may show the same element, and consistency is maintained because the element is stored once.

#### The Three Pillars: Language, Method, Tool

| Pillar | Role | Examples |
| --- | --- | --- |
| **Modeling language** | Defines the vocabulary, syntax, and semantics for expressing the model | SysML v1.x, SysML v2, UML, AADL, Capella/Arcadia notation |
| **Method / process** | Prescribes what to model, in what order, and how models are used | INCOSE-aligned practices, Arcadia, OOSEM, MBSE Grid, Harmony-SE |
| **Tool** | Provides an environment for creating, storing, analyzing, and publishing the model | Commercial and open-source modeling environments |

**Key Points**

- A modeling **language** without a **method** produces inconsistent, hard-to-use models: everyone models differently.
- Tool selection matters less than method discipline, but tool interoperability (model exchange, APIs) has large practical consequences.

#### Abstraction, Decomposition, and Levels

MBSE models are built at multiple levels of abstraction and refined through decomposition.

- **Abstraction**: hide detail not relevant to the current question.
- **Decomposition**: break a system into subsystems and components, each with defined interfaces.
- **Allocation**: assign functions or requirements to structural elements (for example, allocating "estimate pose" to the localization module).

```mermaid
flowchart TD
    A["System of interest: Mobile manipulator"] --> B["Mobility subsystem"]
    A --> C["Manipulation subsystem"]
    A --> D["Perception subsystem"]
    A --> E["Power subsystem"]
    A --> F["Compute + software subsystem"]
    B --> B1["Drive base"]
    B --> B2["Motor controllers"]
    C --> C1["Arm"]
    C --> C2["Gripper"]
    D --> D1["LiDAR"]
    D --> D2["RGB-D camera"]
    F --> F1["Navigation stack"]
    F --> F2["Grasp planner"]
```

#### Systems Thinking: System of Interest and Context

Every model needs a clearly defined **system of interest (SOI)**, its **context** (external actors and systems), and its **boundary**. Elements outside the boundary are the **environment**. Poorly defined boundaries are a leading source of ambiguous requirements and interface gaps.

### The Systems Engineering Lifecycle and Where MBSE Fits

MBSE supports the entire lifecycle, commonly visualized with the **V-model**, though the model itself is not restricted to a waterfall interpretation.

```mermaid
flowchart TD
    A["Stakeholder needs"] --> B["System requirements"]
    B --> C["System architecture / design"]
    C --> D["Subsystem / component design"]
    D --> E["Implementation<br/>(mechanical, electrical, software)"]
    E --> F["Component verification"]
    F --> G["Subsystem integration + verification"]
    G --> H["System verification"]
    H --> I["System validation<br/>(against stakeholder needs)"]
    A -. "validated by" .-> I
    B -. "verified by" .-> H
    C -. "verified by" .-> G
    D -. "verified by" .-> F
```

| Phase | MBSE contribution |
| --- | --- |
| **Stakeholder needs and operational analysis** | Capture actors, scenarios, and operational concepts as model elements |
| **Requirements analysis** | Structured requirements linked to needs and to model elements |
| **Functional and logical design** | Functional decomposition, behavior, and flows |
| **Physical/architectural design** | Structure, allocation, interfaces, budgets |
| **Implementation** | Generate interfaces, configurations, or code skeletons; link to discipline models |
| **Integration and verification** | Verification cases traced to requirements; results linked back |
| **Validation and operations** | Compare behavior against needs; maintain the model through the lifecycle |

**Verification** asks "Did we build the system right?" (conformance to requirements). **Validation** asks "Did we build the right system?" (fitness for stakeholder needs). MBSE keeps these linked to the same requirement and need elements.

### The Modeling Language Landscape

#### SysML

The **Systems Modeling Language (SysML)** is the most widely used general-purpose language for MBSE, standardized by the Object Management Group (OMG). Two generations coexist:

- **SysML v1.x**: a UML profile (a UML extension), defined with nine diagram types. It has a large installed base of tools and practitioners.
- **SysML v2**: a redesigned language with its own metamodel (built on the Kernel Modeling Language, KerML), a **textual notation** in addition to graphical notation, and a standardized **API and services** layer for model access. Adoption and tool support are maturing; confirm current specification status and tool support in official OMG and vendor documentation.

[Unverified] The pace of migration from SysML v1.x to v2 varies by organization and tool vendor, so plan for coexistence and model-conversion effort in long-lived programs.

#### SysML v1.x Diagram Taxonomy

```mermaid
flowchart TD
    SYS["SysML diagrams"] --> REQ["Requirement diagram"]
    SYS --> BEH["Behavior diagrams"]
    SYS --> STR["Structure diagrams"]
    SYS --> PAR["Parametric diagram"]
    BEH --> ACT["Activity diagram"]
    BEH --> SEQ["Sequence diagram"]
    BEH --> STM["State machine diagram"]
    BEH --> UC["Use case diagram"]
    STR --> BDD["Block definition diagram (BDD)"]
    STR --> IBD["Internal block diagram (IBD)"]
    STR --> PKG["Package diagram"]
```

| Diagram | Purpose | Robotics example |
| --- | --- | --- |
| **Requirement (req)** | Express requirements and relationships (derive, satisfy, verify, refine) | "Robot shall navigate at 1.0 m/s" derived from mission need |
| **Use case (uc)** | Actors and goals at the system boundary | Operator requests delivery; maintainer swaps battery |
| **Activity (act)** | Flow of actions, control and object flow | Pick-and-place task flow |
| **Sequence (sd)** | Message exchange over time between parts | Planner-to-controller command sequence |
| **State machine (stm)** | States and transitions of a block | Robot modes: Idle, Navigating, Manipulating, Fault, E-Stop |
| **Block definition (bdd)** | Block types, composition, and generalization | Robot decomposed into subsystems |
| **Internal block (ibd)** | Parts, ports, and connectors inside a block | Wiring and data flow among modules |
| **Parametric (par)** | Constraint equations linking properties | Battery runtime from capacity and power |
| **Package (pkg)** | Model organization | Namespaces for subsystems and libraries |

#### Other Notable Languages and Frameworks

| Language / framework | Notes |
| --- | --- |
| **UML** | General software modeling; SysML v1 reuses a subset |
| **AADL** (Architecture Analysis and Design Language) | Embedded and real-time system architecture with strong timing/flow analysis support |
| **Capella / Arcadia** | Open-source modeling workbench and method using layered perspectives (operational, system, logical, physical analysis) |
| **Modelica** | Equation-based, multi-domain physical modeling (mechanical, electrical, thermal); often coupled to SysML for simulation |
| **Simulink/Stateflow** | Block-diagram dynamic modeling and control design |
| **UAF / UPDM / DoDAF-style frameworks** | Enterprise and mission-level architecture frameworks |
| **BPMN, IDEF0** | Process and functional modeling in specific contexts |

### Building Blocks of a System Model

#### Requirements

MBSE models requirements as **first-class elements** with attributes, hierarchies, and typed relationships.

| Relationship | Meaning |
| --- | --- |
| **derive** | A lower-level requirement is derived from a higher-level one |
| **satisfy** | A design element satisfies a requirement |
| **verify** | A test case or analysis verifies a requirement |
| **refine** | A model element or use case elaborates a requirement |
| **trace** | General traceability link |
| **copy / contain** | Reuse and hierarchical composition of requirements |

Good requirements are **necessary, unambiguous, verifiable, feasible, and singular** (one requirement per statement). A commonly used form is "The [system] shall [action] [measurable criterion] [under conditions]."

```markdown
| ID      | Statement                                                                 | Rationale                         | Verification |
|---------|---------------------------------------------------------------------------|-----------------------------------|--------------|
| SYS-010 | The robot shall traverse a 5% slope while carrying a 5 kg payload.         | Facility ramps are up to 5%.      | Test         |
| SYS-011 | The robot shall stop within 0.5 m when speed is 1.0 m/s and e-stop is hit. | Safety margin around personnel.   | Test         |
| SYS-012 | The robot shall operate continuously for at least 8 h between charges.     | One shift without recharging.     | Analysis + Test |
| SYS-013 | The robot shall expose diagnostics over a documented ROS 2 interface.      | Fleet monitoring integration.     | Inspection   |
```

#### Structure: Blocks, Parts, Ports, and Interfaces

- A **block** is a modular unit of structure (hardware, software, person, facility, or conceptual).
- **Part properties** express composition (a robot *has* a drive base).
- **Ports** are interaction points; **flow properties** or **item flows** specify what passes through (signals, power, data, force).
- **Interfaces** (interface blocks) define contracts so that provider and consumer can evolve independently.

Modular robotics benefits directly: a well-defined interface block corresponds to a physical connector pinout or a software message type, and both can be linked to the model element.

```mermaid
flowchart LR
    subgraph ROBOT["block: MobileManipulator"]
        subgraph PWR["part: PowerSubsystem"]
            BAT["Battery pack"]
            PDB["Power distribution"]
        end
        subgraph COMP["part: ComputeSubsystem"]
            SBC["Onboard computer"]
            MCU["Motor control MCU"]
        end
        subgraph MOB["part: MobilitySubsystem"]
            DRV["Motor drivers"]
            MOT["Wheel motors"]
        end
        BAT -- "24 V power" --> PDB
        PDB -- "24 V motor rail" --> DRV
        PDB -- "5 V logic" --> SBC
        SBC -- "CAN: velocity cmd" --> MCU
        MCU -- "PWM / dir" --> DRV
        DRV --> MOT
        MOT -- "encoder feedback" --> MCU
    end
```

#### Behavior: Functions, Activities, and States

- **Functional analysis** decomposes what the system must *do*, independent of *how*.
- **Activities** model flows of actions and inputs/outputs.
- **State machines** model modes and transitions, which is crucial for safety-related robot behavior.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Navigating : goal received
    Navigating --> Manipulating : at pick station
    Manipulating --> Navigating : item secured
    Navigating --> Idle : goal reached
    Idle --> Charging : battery low
    Charging --> Idle : battery full
    Navigating --> Fault : sensor loss
    Manipulating --> Fault : overcurrent
    Fault --> Idle : reset acknowledged
    Idle --> EStop : e-stop pressed
    Navigating --> EStop : e-stop pressed
    Manipulating --> EStop : e-stop pressed
    Charging --> EStop : e-stop pressed
    EStop --> Idle : e-stop released + reset
```

#### Parametrics and Analysis

**Parametric models** capture constraint equations among system properties, enabling trade studies and consistency checks. A typical robot budget relationship:

$$t_{runtime} = \frac{\eta\,E_{battery}}{\bar{P}_{total}}, \qquad \bar{P}_{total} = P_{compute} + P_{sensors} + P_{drive}$$

and a drive-power estimate for level travel at speed $v$ with rolling-resistance coefficient $C_{rr}$ and mass $m$:

$$P_{drive} \approx \frac{C_{rr}\,m\,g\,v}{\eta_{drivetrain}}$$

**Example**

With $E_{battery} = 480$ Wh (24 V, 20 Ah), usable efficiency $\eta = 0.85$, $m = 40$ kg, $v = 1.0$ m/s, $C_{rr} = 0.03$, $\eta_{drivetrain} = 0.7$, compute 25 W, sensors 12 W:

$$P_{drive} \approx \frac{0.03 \times 40 \times 9.81 \times 1.0}{0.7} \approx 16.8\ \text{W}, \qquad \bar{P}_{total} \approx 25 + 12 + 16.8 = 53.8\ \text{W}$$



$$t_{runtime} = \frac{0.85 \times 480}{53.8} \approx 7.6\ \text{h}$$

This falls slightly short of the 8 h target in requirement SYS-012, and the parametric model surfaces the conflict immediately. Steady-state level-travel power ignores acceleration, slopes, and manipulation loads, so a real duty-cycle analysis would use a mission power profile rather than a single average.

### Traceability and the Model as a Graph

The power of MBSE emerges from **typed relationships** among elements. The model is effectively a **directed graph** of needs, requirements, functions, structure, verification cases, and results.

```mermaid
flowchart LR
    N["Stakeholder need:<br/>Work a full shift unattended"] --> R["SYS-012: 8 h runtime"]
    R --> F["Function:<br/>Supply and manage energy"]
    F --> S["Block: PowerSubsystem"]
    S --> P["Parametric: runtime budget"]
    R -. "verified by" .-> T["Test case: full-shift soak run"]
    T --> RES["Result: 7.4 h measured"]
    RES -. "fails" .-> R
    S -. "satisfies" .-> R
```

Queries over this graph provide **impact analysis** and **coverage metrics**:

- Which requirements have **no verification** case?
- Which blocks **satisfy no requirement** (potential gold plating)?
- If requirement SYS-011 changes, which blocks, interfaces, and test cases are affected?
- What fraction of requirements have **passed** verification at the current revision?

```python
from collections import defaultdict

# Minimal illustration: a traceability graph and coverage queries.
# In practice these queries run against the modeling tool's repository or API.
links = [
    # (source, relation, target)
    ("SYS-010", "satisfiedBy", "DriveSubsystem"),
    ("SYS-011", "satisfiedBy", "SafetyController"),
    ("SYS-012", "satisfiedBy", "PowerSubsystem"),
    ("SYS-013", "satisfiedBy", "DiagnosticsNode"),
    ("SYS-010", "verifiedBy", "TC-101_slope_test"),
    ("SYS-011", "verifiedBy", "TC-102_stopping_test"),
    ("SYS-012", "verifiedBy", "TC-103_soak_test"),
]
requirements = {"SYS-010", "SYS-011", "SYS-012", "SYS-013"}
blocks = {"DriveSubsystem", "SafetyController", "PowerSubsystem",
          "DiagnosticsNode", "GripperAssembly"}

rel = defaultdict(lambda: defaultdict(set))
for s, r, t in links:
    rel[r][s].add(t)

unverified = sorted(q for q in requirements if q not in rel["verifiedBy"])
satisfied_blocks = {t for ts in rel["satisfiedBy"].values() for t in ts}
orphan_blocks = sorted(blocks - satisfied_blocks)

print("Requirements without verification:", unverified)
print("Blocks satisfying no requirement:", orphan_blocks)
print(f"Verification coverage: {len(rel['verifiedBy'])}/{len(requirements)}")
```

**Output**



```
Requirements without verification: ['SYS-013']
Blocks satisfying no requirement: ['GripperAssembly']
Verification coverage: 3/4
```

The two flagged items direct attention to a missing test (or an inspection-based verification that was not recorded) and to a block whose purpose is not captured by any requirement, which either exposes a missing requirement or an unneeded component.

### MBSE Methods and Processes

A method answers "what do we model, in what order, and why?" Representative approaches:

| Method | Character |
| --- | --- |
| **Arcadia (with Capella)** | Layered analysis: Operational, System, Logical, Physical; emphasizes functional and structural separation and allocation |
| **OOSEM** (Object-Oriented Systems Engineering Method) | Integrates top-down, model-based SE with object-oriented techniques; uses SysML |
| **Harmony-SE** | Model-based method tightly coupled to UML/SysML tooling and executable models |
| **MBSE Grid (Lifecycle-oriented frameworks)** | Matrix of modeling concerns across lifecycle phases and system levels |
| **Vitech MBSE (STRATA-style)** | Emphasizes a common repository and linked domain views |
| **Custom organizational methods** | Tailored subsets appropriate to program size and risk |

#### A Generic Robot-Oriented MBSE Workflow

```mermaid
flowchart TD
    A["1. Operational analysis<br/>actors, scenarios, environment"] --> B["2. Stakeholder needs + system requirements"]
    B --> C["3. Functional analysis<br/>what the system must do"]
    C --> D["4. Logical architecture<br/>technology-independent structure"]
    D --> E["5. Physical architecture<br/>hardware + software allocation"]
    E --> F["6. Interfaces + budgets<br/>mass, power, data, timing"]
    F --> G["7. Verification planning<br/>trace tests to requirements"]
    G --> H["8. Analysis + simulation<br/>trade studies, parametrics"]
    H --> I["9. Integrate discipline models<br/>CAD, EDA, software, sim"]
    I --> J["10. Maintain + evolve<br/>baselines, change control"]
    J --> A
```

**Key Points**

- **Separate problem space from solution space.** Requirements and functions (problem) come before physical allocation (solution); premature technology choices lock in architectures before trade studies.
- **Use logical architecture** to keep technology-independent structure so that a change from a servo to a stepper motor does not reshape the whole model.
- Build the model **incrementally**, starting with the elements needed for the next decision.

### MBSE and Multi-Domain Integration

Robots span mechanical, electrical, and software domains. MBSE integrates them at the **system level** while discipline tools retain detailed design.

| Domain | Discipline tool examples | System-model linkage |
| --- | --- | --- |
| **Mechanical** | CAD (parametric solid modeling), FEA | Mass properties, envelope, interface geometry referenced from block properties |
| **Electrical** | EDA/schematic capture, PCB layout | Pinouts, connectors, power budgets linked to interface blocks |
| **Software** | IDEs, ROS 2 packages, model-driven code generation | Message/interface definitions, component allocation, configuration |
| **Controls** | Simulink, Modelica, control design tools | Parametric constraints, co-simulation via FMI |
| **Simulation** | Physics simulators, digital twins | Scenario definitions and parameters from the model; results fed back |
| **Test** | Test automation, HIL benches | Verification cases linked to requirements; results recorded |
| **Product data / PLM** | Bill of materials and change management systems | Baselines aligned with configuration items |

```mermaid
flowchart TD
    SM["System model (SysML)"]
    SM <--> CAD["Mechanical CAD<br/>mass, geometry"]
    SM <--> EDA["Electrical design<br/>pinouts, power"]
    SM <--> SW["Software repo<br/>interfaces, config"]
    SM <--> SIM["Simulation / digital twin<br/>scenarios, parameters"]
    SM <--> CTRL["Control models<br/>gains, constraints"]
    SM <--> TEST["Test + results<br/>verification evidence"]
    SM <--> PLM["PLM / BOM<br/>baselines"]
```

#### Integration Mechanisms

- **Model exchange standards**: XMI for UML/SysML v1 model interchange; the SysML v2 API and services specification for standardized programmatic access; **OSLC** (Open Services for Lifecycle Collaboration) for linking lifecycle artifacts across tools; **FMI** for exchanging executable simulation models.
- **Tool APIs and scripting**: most modeling tools expose APIs (for example Java, Python, or REST) for automated queries, checks, and generation.
- **Shared identifiers**: consistent IDs and naming conventions across tools make links durable.

```python
# Sketch: derive a ROS 2 interface listing from model data (conceptual).
# In practice the input would be exported from the modeling tool (JSON/XMI/API).
model_interfaces = [
    {"name": "cmd_vel", "direction": "in",  "type": "geometry_msgs/msg/Twist",
     "rate_hz": 20, "allocated_to": "MobilityController"},
    {"name": "odom",    "direction": "out", "type": "nav_msgs/msg/Odometry",
     "rate_hz": 50, "allocated_to": "MobilityController"},
    {"name": "scan",    "direction": "out", "type": "sensor_msgs/msg/LaserScan",
     "rate_hz": 10, "allocated_to": "LidarDriver"},
]

def render_interface_doc(items):
    lines = ["| Topic | Dir | Type | Rate (Hz) | Owner |",
             "|---|---|---|---|---|"]
    for i in items:
        lines.append(f"| /{i['name']} | {i['direction']} | {i['type']} | "
                     f"{i['rate_hz']} | {i['allocated_to']} |")
    return "\n".join(lines)

print(render_interface_doc(model_interfaces))
```

**Output**



```
| Topic | Dir | Type | Rate (Hz) | Owner |
|---|---|---|---|---|
| /cmd_vel | in | geometry_msgs/msg/Twist | 20 | MobilityController |
| /odom | out | nav_msgs/msg/Odometry | 50 | MobilityController |
| /scan | out | sensor_msgs/msg/LaserScan | 10 | LidarDriver |
```

Generating the interface document from the model means the document cannot silently drift from the model, and the same data can drive interface-consistency checks against the real software configuration.

### SysML v2 Textual Notation (Illustrative)

SysML v2 introduces a textual syntax that is friendly to version control, diffing, and code review, which complements agile practice. The following is a conceptual illustration; exact syntax, keywords, and library elements depend on the specification version and tool, so verify against the current OMG specification and your tool's documentation.

```text
package RobotModel {
    import ISQ::*;
    import SI::*;

    part def PowerSubsystem {
        attribute batteryCapacity : EnergyValue = 480 [W*h];
        attribute usableFraction : Real = 0.85;
        port powerOut : PowerPort;
    }

    part def MobilitySubsystem {
        attribute vehicleMass : MassValue = 40 [kg];
        port powerIn : ~PowerPort;
    }

    part def MobileManipulator {
        part power : PowerSubsystem;
        part mobility : MobilitySubsystem;
        connect power.powerOut to mobility.powerIn;
    }

    requirement def RuntimeRequirement {
        doc /* The robot shall operate for at least 8 hours per charge. */
        attribute requiredRuntime : TimeValue = 8 [h];
    }

    satisfy requirement runtimeReq : RuntimeRequirement by MobileManipulator;
}
```

**Key Points**

- **Textual models diff cleanly** in version control, enabling pull-request review of model changes, a strong fit for agile workflows.
- Graphical and textual notations are **two views of the same model** in SysML v2, so teams can use whichever suits the task.

### Agile MBSE

MBSE is sometimes perceived as heavy and waterfall-oriented. In practice, a lean approach aligns well with agile robotics development.

| Agile principle | MBSE practice |
| --- | --- |
| Working increments over exhaustive documentation | Model only what informs the next decision; generate documents from the model |
| Respond to change | Traceability and impact analysis reduce the cost of change |
| Continuous integration | Model checks (consistency, coverage) run automatically on each change |
| Cross-functional collaboration | Shared model provides a common language across disciplines |
| Iterative refinement | Refine architecture and requirements each sprint alongside implementation |

#### Practices for Lightweight, Agile-Compatible MBSE

- **Purpose-driven modeling**: begin each modeling effort with a stated question ("Will the power system meet runtime?") and stop when the model answers it.
- **Minimum viable model**: include only the elements needed for current decisions and interfaces, expanding as risks demand.
- **Model in the backlog**: treat modeling tasks as backlog items with acceptance criteria (for example, "interfaces for the perception subsystem defined and reviewed").
- **Sprint-level model baselines**: tag model versions at sprint boundaries, aligned to hardware and software revisions.
- **Automate model quality checks**: run scripts that flag unlinked requirements, missing verification, naming-convention violations, or dangling interface connections.
- **Version control for models**: use repositories that support branching and merging of models (or textual models), with review of changes.
- **Reuse libraries**: maintain library blocks for standard modules (battery packs, motor drivers, sensors) so each project starts from vetted definitions.

```yaml
# Example CI checks for a model repository (conceptual)
model_ci:
  triggers: [pull_request, main]
  checks:
    - name: requirement_verification_coverage
      rule: "every 'shall' requirement has >=1 verify relationship"
      severity: error
    - name: orphan_blocks
      rule: "every non-library block satisfies >=1 requirement"
      severity: warning
    - name: interface_consistency
      rule: "every connector joins ports with compatible interface types"
      severity: error
    - name: budget_rollup
      rule: "sum(child mass) <= parent mass allocation; sum(power) <= supply"
      severity: error
    - name: naming_convention
      rule: "block names PascalCase; requirement IDs match ^[A-Z]{3}-\\d{3}$"
      severity: warning
  publish:
    generate_views: [interface_table, traceability_matrix, budget_report]
```

### Budgets and Roll-Ups

Budgets (mass, power, data rate, cost, reliability) are natural MBSE analyses because the model stores properties on blocks and hierarchical composition allows automatic roll-up.

$$m_{system} = \sum_{i \in \text{parts}} m_i, \qquad P_{peak} = \sum_{i \in \text{parts}} P_{i,peak}\, \delta_i$$

where $\delta_i \in [0,1]$ can represent a coincidence or duty factor when not all loads peak simultaneously. Setting $\delta_i = 1$ yields a conservative worst case; justified reductions must be documented.

```python
from dataclasses import dataclass, field

@dataclass
class Block:
    name: str
    mass_kg: float = 0.0
    power_w: float = 0.0
    duty: float = 1.0            # fraction of time the load is active (or coincidence factor)
    children: list["Block"] = field(default_factory=list)

    def total_mass(self) -> float:
        return self.mass_kg + sum(c.total_mass() for c in self.children)

    def total_power(self) -> float:
        return self.power_w * self.duty + sum(c.total_power() for c in self.children)

robot = Block("Robot", children=[
    Block("Chassis", mass_kg=12.0),
    Block("Battery", mass_kg=6.5),
    Block("Compute", mass_kg=0.9, power_w=25.0),
    Block("Sensors", children=[
        Block("Lidar", mass_kg=0.6, power_w=8.0),
        Block("Camera", mass_kg=0.3, power_w=4.0),
    ]),
    Block("Drive", mass_kg=9.0, power_w=17.0, duty=0.8),
    Block("Arm", mass_kg=8.0, power_w=30.0, duty=0.3),
])

MASS_ALLOCATION_KG = 40.0
print(f"Total mass:  {robot.total_mass():.1f} kg (allocation {MASS_ALLOCATION_KG} kg)")
print(f"Avg power:   {robot.total_power():.1f} W")
print("Mass budget:", "OK" if robot.total_mass() <= MASS_ALLOCATION_KG else "EXCEEDED")
```

**Output**



```
Total mass:  37.3 kg (allocation 40.0 kg)
Avg power:   59.6 W
Mass budget: OK
```

Duty factors are assumptions that need substantiation from measured or simulated mission profiles. Maintaining **margin** (for example holding back a percentage of each allocation for growth) is standard practice, with the appropriate margin depending on design maturity and risk tolerance.

### Verification and Validation in the Model

The model plans and records verification.

| Method | Description | Robotics example |
| --- | --- | --- |
| **Inspection** | Examine documents or hardware | Verify connector types and labeling |
| **Analysis** | Mathematical or simulation-based demonstration | Runtime from a validated power model |
| **Demonstration** | Operate the system and observe qualitative behavior | Robot avoids an obstacle in a demo |
| **Test** | Measure under controlled conditions | Stopping distance measurement at defined speed |

A **verification matrix** (generated from the model) ties each requirement to a method, a test case, and a result:

```markdown
| Req ID  | Method   | Test case          | Result   | Evidence                | Revision |
|---------|----------|--------------------|----------|-------------------------|----------|
| SYS-010 | Test     | TC-101 slope test  | Pass     | run-2026-09-14 log      | HW-B2    |
| SYS-011 | Test     | TC-102 stopping    | Pass     | run-2026-09-15 log      | HW-B2    |
| SYS-012 | Analysis | AN-201 power model | Fail 7.6h| power_model_v3          | HW-B2    |
| SYS-012 | Test     | TC-103 soak        | Pending  |                         | HW-B2    |
| SYS-013 | Inspect  | IN-301 ICD review  | Pass     | review-notes-0921       | HW-B2    |
```

Statistical or uncertain requirements should specify **confidence and sample size** in the verification criterion, since single measurements do not establish performance claims for a variable system.

### Model Quality, Governance, and Configuration Management

**Key Points**

- **Baselines**: freeze and tag model states at reviews and releases, linked to hardware and software baselines so any result can be traced to the exact design state.
- **Change control**: route significant changes through impact analysis (queries over the traceability graph) and review before merging.
- **Ownership**: assign owners for model regions (subsystems, interface packages) to avoid conflicting edits and orphaned content.
- **Style guide and conventions**: naming, package structure, diagram standards, and modeling patterns keep the model consistent and readable.
- **Model reviews**: review the model like code, checking correctness, completeness, and adherence to conventions rather than only reviewing generated diagrams.
- **Access control and IP protection**: models may capture proprietary design, so apply role-based access and audit trails.

#### Model Metrics

| Metric | Insight |
| --- | --- |
| Requirement verification coverage | Fraction of requirements with verification cases |
| Requirement satisfaction coverage | Fraction allocated to design elements |
| Orphan element count | Elements with no purpose linkage |
| Interface completeness | Ports without connectors; connectors with type mismatches |
| Change volatility | Rate of change by region, indicating unstable requirements or design |
| Defect escape | Issues found late that the model could have prevented |

### Benefits, Costs, and Limitations

| Benefits | Costs / risks |
| --- | --- |
| Single source of truth reduces inconsistency | Upfront investment in tools, training, and method definition |
| Traceability supports impact analysis and audits | Model construction and upkeep effort; risk of an abandoned or stale model |
| Early detection of interface and budget conflicts | Steep learning curve for languages such as SysML |
| Shared vocabulary improves cross-discipline communication | Tool lock-in and interoperability limits |
| Automation of documents and checks | Over-modeling: modeling for its own sake rather than for decisions |
| Reuse through libraries and patterns | Model fidelity can be mistaken for system fidelity |
| Better support for simulation and digital twins | Cultural resistance from document-centric workflows |

Published claims of quantitative MBSE benefits (for example percentage reductions in rework or schedule) vary widely by study, domain, and adoption maturity, and evidence is mixed. [Unverified] Treat specific numeric benefit figures with caution and evaluate them against your own baseline measurements.

#### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Modeling without a purpose | Large model, few decisions improved | State the question each model answers before building |
| Tool-first adoption | Diagrams without methodology | Define method and conventions first |
| Model treated as documentation only | Diagrams drift from reality | Integrate into workflows and CI; generate outputs from the model |
| Excessive detail early | Slow progress, brittle model | Start abstract, refine where risk demands |
| Ignoring discipline tools | Duplicated, conflicting data | Define authoritative source per data item and link, not copy |
| No owner or governance | Inconsistent, decaying model | Assign ownership and reviews |
| Diagram-centric thinking | Broken semantics, inconsistent elements | Model elements first; diagrams as views |
| Confusing verification with validation | Building to spec that misses needs | Trace both to stakeholder needs |
| Lack of training | Misuse of language constructs | Invest in training and provide patterns and templates |

### Worked Example: Applying MBSE to a Modular Delivery Robot

**Context**: A team is developing a modular indoor delivery robot with swappable payload modules. They adopt lightweight MBSE to manage interfaces and requirements across mechanical, electrical, and software teams.

**Step 1: Operational context and needs**

- Actors: Recipient, Operator, Facility Elevator System, Maintenance Technician.
- Key scenarios: deliver an item between floors, recover from a blocked corridor, swap a payload module.
- Stakeholder need: "Deliver items within the building without staff escort during a shift."

**Step 2: Derive requirements**

```markdown
| ID      | Statement                                                            | Derived from | Verify   |
|---------|----------------------------------------------------------------------|--------------|----------|
| SYS-020 | The robot shall carry payload modules up to 10 kg.                   | NEED-01      | Test     |
| SYS-021 | The robot shall swap payload modules in under 60 s without tools.    | NEED-03      | Demo     |
| SYS-022 | The robot shall navigate to a commanded goal within 0.20 m.          | NEED-01      | Test     |
| SYS-023 | The robot shall call and board elevators via the building interface. | NEED-01      | Demo     |
| SYS-024 | The robot shall stop within 0.5 m from 1.0 m/s on e-stop.            | NEED-04      | Test     |
```

**Step 3: Logical architecture and interface definition**

The team defines a **Payload Module Interface** as a block with mechanical, electrical, and data aspects so mechanical, electrical, and software engineers share one contract:

```mermaid
flowchart LR
    subgraph BASE["Robot base"]
        DOCK["Payload dock<br/>(mechanical latch, connector)"]
        PWR["Power out: 24 V, 10 A max"]
        DATA["CAN bus: module ID + status"]
        ESTOP["E-stop loop pass-through"]
    end
    subgraph MODULE["Payload module"]
        LATCH["Latch interface"]
        CONN["Connector"]
        CTRL["Module controller"]
    end
    DOCK --- LATCH
    PWR --- CONN
    DATA --- CTRL
    ESTOP --- CTRL
    CONN --- CTRL
```

The **interface block** records: latch geometry tolerance, connector part number and pinout, voltage/current limits, CAN message definitions, and the safety loop behavior. Each is linked to the discipline-specific artifact (CAD interface drawing, connector datasheet, message definition file).

**Step 4: Budgets and analysis**

Mass, power, and runtime roll-ups run automatically from block properties; the runtime analysis flags a shortfall against SYS-012-style endurance requirements when a heavier payload module option is selected. The team runs a trade study comparing a larger battery (more mass, more runtime) against a more efficient drivetrain (higher cost), using the parametric model.

**Step 5: Verification planning and closure**

Each requirement links to a verification case. A CI job produces a traceability matrix and highlights uncovered requirements at each sprint boundary.

**Step 6: Change impact**

Later, the safety team tightens stopping distance to 0.35 m. A graph query lists affected elements: SYS-024, the braking function, the motor controller block, two interface messages, three test cases, and the parametric stopping model. The team plans the change with a clear scope instead of discovering dependencies during integration.

**Conclusion of the example**: the model did not remove engineering judgment; it made dependencies visible, kept interfaces consistent across disciplines, and let the team analyze and verify before committing hardware.

### Adoption Roadmap

```mermaid
flowchart TD
    A["1. Assess needs<br/>pain points, decisions to improve"] --> B["2. Pilot on one subsystem<br/>bounded scope, clear questions"]
    B --> C["3. Define method + conventions<br/>viewpoints, naming, patterns"]
    C --> D["4. Select language + tools<br/>consider APIs, interoperability"]
    D --> E["5. Train team + provide templates"]
    E --> F["6. Integrate with workflows<br/>CI checks, version control, reviews"]
    F --> G["7. Expand scope<br/>more subsystems, discipline links"]
    G --> H["8. Measure outcomes + refine"]
    H --> B
```

| Maturity stage | Characteristics |
| --- | --- |
| **Ad hoc** | Diagrams for communication; no consistent semantics |
| **Managed** | Consistent conventions; requirements and architecture modeled |
| **Integrated** | Traceability links; budgets and interfaces analyzed; CI checks |
| **Quantitatively managed** | Model metrics used; simulation and digital twin linkage |
| **Optimizing** | Model-driven generation, fleet-level feedback, continuous improvement |

### Best Practices Checklist

- [ ] Define the **purpose and questions** the model must answer before modeling
- [ ] Establish the **system of interest, context, and boundary** explicitly
- [ ] Choose a **method and conventions** alongside the language and tool
- [ ] Model **requirements as elements** with typed relationships (derive, satisfy, verify)
- [ ] Separate **problem space** (needs, functions) from **solution space** (physical design)
- [ ] Define **interfaces as contracts** (blocks/ports/item flows) linked to physical and software artifacts
- [ ] Use **parametric models and roll-ups** for budgets; maintain and document margins
- [ ] Link the model to **discipline tools** rather than duplicating their data
- [ ] Keep the model **under version control** with baselines aligned to hardware and software
- [ ] **Automate quality checks** (coverage, consistency, naming) in CI
- [ ] Generate **documents and matrices from the model**, not by hand
- [ ] Assign **ownership** and perform **model reviews**
- [ ] Scale modeling effort to **risk and decisions**; avoid over-modeling
- [ ] Maintain the model **through the lifecycle**, feeding back test results and field data

### Conclusion

MBSE replaces a web of loosely coupled documents with a **coherent, queryable model** that captures needs, requirements, functions, structure, interfaces, budgets, and verification evidence, and links them through explicit relationships. Its value comes from the combination of a modeling **language** (such as SysML), a disciplined **method**, and supporting **tools** integrated with mechanical, electrical, software, and simulation workflows. For agile, modular robotics, the most effective posture is **purpose-driven and incremental**: model what informs the next decision, define interfaces as contracts, automate consistency and coverage checks, tie model baselines to hardware and software revisions, and continuously feed measurements back into the model. Applied this way, MBSE makes dependencies visible early, reduces integration surprises, and preserves a durable, auditable record of why the system is the way it is.

### Related Topics

- SysML v1.x and SysML v2: language constructs, KerML, and the standard API
- Capella and the Arcadia method: layered architecture modeling
- Requirements engineering: writing, decomposing, and validating requirements
- Interface management and interface control documents in modular systems
- Trade studies and multi-criteria decision analysis
- Co-simulation and executable models: FMI, Modelica, and SysML-to-simulation links
- Digital thread and lifecycle traceability across PLM, ALM, and test systems
- Model versioning, diffing, merging, and review workflows
- Safety analysis integrated with models: FMEA, FTA, and STPA
- Verification and validation planning and coverage metrics
- ISO/IEC/IEEE 15288 and 42010: lifecycle processes and architecture description standards
- Agile systems engineering and scaled agile approaches for hardware programs