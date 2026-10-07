## SysML and System Modeling Notations


### Overview

A **system modeling notation** is a defined set of symbols, syntax, and semantics for expressing the structure, behavior, requirements, and constraints of a system in a form that people can read and tools can process. The **Systems Modeling Language (SysML)**, standardized by the Object Management Group (OMG), is the most widely used general-purpose notation for Model-Based Systems Engineering (MBSE). It lets multidisciplinary teams describe robots and other systems that combine mechanical, electrical, and software elements in one shared model.

Two generations of SysML coexist:

- **SysML v1.x** is a **UML profile**: it extends a subset of the Unified Modeling Language (UML 2) with systems-engineering concepts (blocks, requirements, parametrics, allocations). It defines nine diagram types.
- **SysML v2** is a redesigned language with its own metamodel, built on the **Kernel Modeling Language (KerML)**, with both **graphical and textual notations** and a standardized **API and services** layer for programmatic access to models.

SysML is not the only notation in use. Depending on domain and method, teams also use UML, AADL, Capella/Arcadia notations, Modelica, Simulink/Stateflow, BPMN, and enterprise-architecture frameworks. Each notation makes different things easy, so mature MBSE practice selects notations by the question being answered and connects them rather than forcing one to do everything.

**Key Points**

- SysML is a **language** (syntax + semantics). A **method** says what to model and in what order; a **tool** stores and renders the model. All three are needed.
- Diagrams are **views** of an underlying model. Editing a diagram edits shared model elements, which is what keeps multiple views consistent.
- SysML v1.x has the larger installed base of tools and practitioners today; SysML v2 is the newer standard with a textual notation and a standard API. Confirm current specification status and tool support in official OMG and vendor documentation, since adoption is evolving. [Unverified] Migration timelines and the completeness of v2 tool support vary by vendor and organization.

### Modeling Notation Landscape

| Notation | Primary focus | Strengths | Typical limitation |
| --- | --- | --- | --- |
| **SysML v1.x** | System-level structure, behavior, requirements, parametrics | Broad systems-engineering coverage; large tool ecosystem | UML heritage brings complexity; weaker formal semantics; limited native simulation |
| **SysML v2** | Same scope, redesigned | Textual notation, precise semantics, standard API, better reuse | Newer; tooling and training still maturing |
| **UML 2** | Software design | Mature, widely known | Not designed for physical systems, units, or requirements |
| **AADL** | Embedded/real-time architecture | Strong timing, flow, and safety analysis support | Narrower scope; smaller community |
| **Capella / Arcadia** | Layered system architecture (operational, system, logical, physical) | Opinionated method, open-source workbench | Own notation; export to SysML needs mapping |
| **Modelica** | Multi-domain physical dynamics (equation-based) | Acausal component modeling; simulation-ready | Not a requirements/architecture language |
| **Simulink / Stateflow** | Control and signal-processing design, state logic | Dominant in controls; code generation | Proprietary; block-diagram scope |
| **BPMN / IDEF0** | Process and functional flow | Communication with operations stakeholders | Limited physical-system semantics |
| **UAF / DoDAF-style frameworks** | Enterprise and mission architecture | Stakeholder viewpoints across large programs | Heavy; framework rather than a single diagram language |

```mermaid
flowchart TD
    subgraph SYSLEVEL["System-level architecture and requirements"]
        SYSML["SysML v1.x / v2"]
        CAP["Capella / Arcadia"]
    end
    subgraph EMBED["Embedded and software architecture"]
        AADL["AADL"]
        UML["UML"]
    end
    subgraph PHYS["Physical and control behavior"]
        MOD["Modelica"]
        SIM["Simulink / Stateflow"]
    end
    subgraph ENT["Enterprise and process"]
        UAF["UAF / DoDAF-style"]
        BPMN["BPMN / IDEF0"]
    end
    SYSML <--> MOD
    SYSML <--> SIM
    SYSML <--> UML
    SYSML <--> AADL
    CAP <--> SYSML
    UAF --> SYSML
    BPMN --> SYSML
```

### Foundations Shared by System Modeling Notations

#### Model, View, and Viewpoint

- A **model** abstracts a system, capturing what matters for a purpose and omitting the rest.
- A **view** is a rendering of part of the model (a diagram, table, or generated report).
- A **viewpoint** defines the conventions for a class of views, tied to stakeholder concerns, as formalized in ISO/IEC/IEEE 42010.

#### Abstract Syntax, Concrete Syntax, and Semantics

| Layer | Meaning | Example |
| --- | --- | --- |
| **Abstract syntax (metamodel)** | The concepts and relationships the language defines | "Block," "Port," "Requirement," "Satisfy" |
| **Concrete syntax (notation)** | How concepts are drawn or written | A rectangle labeled «block»; or a textual `part def` |
| **Semantics** | What the concepts mean and how they behave | A part property means composition with lifecycle coupling |

Understanding this split explains why SysML v2 can offer **graphical and textual** notations over one metamodel, and why model interchange focuses on the abstract syntax rather than pictures.

#### Profiles and Extension

UML-based languages extend through **profiles**: stereotypes, tagged values, and constraints layered onto UML. SysML v1.x is such a profile. Organizations often add **domain profiles** (for example, robot-specific stereotypes for «sensor» or «actuator») to capture domain vocabulary, at the cost of additional tool and training overhead. SysML v2 instead provides **metadata** and **user-defined libraries** as extension mechanisms over its own metamodel.

### SysML v1.x

#### Origins and Structure

SysML v1.x reuses part of UML 2 (for example, activities, state machines, sequences, and use cases) and adds systems-engineering constructs (requirements, blocks with flow properties, parametric constraints, allocations). It excludes UML concepts aimed at object-oriented software (such as classes with methods in the software sense), replacing "class" with **block**.

#### The Nine Diagram Types

```mermaid
flowchart TD
    SYS["SysML v1.x diagrams"] --> REQ["Requirement (req)"]
    SYS --> BEH["Behavior"]
    SYS --> STR["Structure"]
    SYS --> PAR["Parametric (par)"]
    BEH --> UC["Use case (uc)"]
    BEH --> ACT["Activity (act)"]
    BEH --> SEQ["Sequence (sd)"]
    BEH --> STM["State machine (stm)"]
    STR --> BDD["Block definition (bdd)"]
    STR --> IBD["Internal block (ibd)"]
    STR --> PKG["Package (pkg)"]
```

| Diagram | Answers the question | Robotics use |
| --- | --- | --- |
| **Requirement (req)** | What must the system do or be, and how are requirements related? | Derive "shall" statements from needs; trace to design and tests |
| **Use case (uc)** | Who uses the system and for what goals? | Operator, maintainer, and facility interactions |
| **Activity (act)** | What is the flow of actions and objects? | Pick-and-place workflow with decisions and object flows |
| **Sequence (sd)** | How do parts exchange messages over time? | Planner, controller, and driver interaction for a motion command |
| **State machine (stm)** | What modes and transitions does a block have? | Robot mode logic including fault and e-stop handling |
| **Block definition (bdd)** | What are the types of things and how do they compose or specialize? | Robot decomposed into subsystems and component types |
| **Internal block (ibd)** | How are parts connected inside one block? | Power, data, and mechanical connections among modules |
| **Parametric (par)** | What equations constrain properties? | Runtime, torque, or mass budgets |
| **Package (pkg)** | How is the model organized? | Namespaces per subsystem and shared libraries |

#### Core Structural Concepts

| Concept | Description |
| --- | --- |
| **Block** | Modular unit of structure (hardware, software, person, facility, or conceptual) |
| **Part property** | Usage of a block inside another block (composition) |
| **Reference property** | Association to a block that is not owned |
| **Value property** | Typed quantity with units (mass, voltage, rate) |
| **Port (standard / flow)** | Interaction point; flow ports carry things (signals, power, material) |
| **Interface block** | Contract describing what crosses a port |
| **Connector** | Link between parts or ports, optionally typed by an association |
| **Item flow** | What is conveyed across a connector |
| **Allocation** | Mapping between model elements (function to structure, software to hardware) |
| **Constraint block** | Reusable equation with parameters, used in parametric diagrams |

#### Requirements and Relationships

SysML v1.x defines requirement relationships that make traceability explicit.

| Relationship | Direction and meaning |
| --- | --- |
| **deriveReqt** | A derived requirement flows from a source requirement |
| **satisfy** | A design element satisfies a requirement |
| **verify** | A test case verifies a requirement |
| **refine** | A model element elaborates a requirement |
| **trace** | General-purpose traceability |
| **copy / containment** | Reuse and hierarchical composition |

```mermaid
flowchart LR
    NEED["NEED-01<br/>Deliver items unescorted"] -- "deriveReqt" --> R1["SYS-020<br/>Carry 10 kg payload"]
    NEED -- "deriveReqt" --> R2["SYS-022<br/>Reach goal within 0.20 m"]
    R1 -. "satisfy" .-> B1["Block: DriveSubsystem"]
    R2 -. "satisfy" .-> B2["Block: NavigationStack"]
    R1 -. "verify" .-> T1["TestCase: TC-101 Payload test"]
    R2 -. "verify" .-> T2["TestCase: TC-104 Goal accuracy"]
    UC1["UseCase: Deliver item"] -. "refine" .-> NEED
```

#### Block Definition and Internal Block Diagrams (Structure)

A **bdd** defines block types and their composition; an **ibd** shows how parts of a single block connect.

```mermaid
classDiagram
    class MobileManipulator {
        \<\<block\>\>
        mass : kg
        maxSpeed : m/s
    }
    class PowerSubsystem {
        \<\<block\>\>
        capacity : Wh
        nominalVoltage : V
    }
    class MobilitySubsystem {
        \<\<block\>\>
        wheelDiameter : m
    }
    class ManipulationSubsystem {
        \<\<block\>\>
        reach : m
        payload : kg
    }
    class PerceptionSubsystem {
        \<\<block\>\>
    }
    MobileManipulator *-- PowerSubsystem : power
    MobileManipulator *-- MobilitySubsystem : mobility
    MobileManipulator *-- ManipulationSubsystem : arm
    MobileManipulator *-- PerceptionSubsystem : perception
```

```mermaid
flowchart LR
    subgraph IBD["ibd: MobileManipulator"]
        BAT["power : PowerSubsystem"]
        MOB["mobility : MobilitySubsystem"]
        ARM["arm : ManipulationSubsystem"]
        CMP["compute : ComputeSubsystem"]
        PER["perception : PerceptionSubsystem"]
        BAT -- "24 V power (flow)" --> MOB
        BAT -- "24 V power (flow)" --> ARM
        BAT -- "5 V logic (flow)" --> CMP
        PER -- "point cloud / images" --> CMP
        CMP -- "velocity command" --> MOB
        CMP -- "joint command" --> ARM
    end
```

**Key Points**

- **Definition versus usage**: a block (definition) is reused as part properties (usages) in different contexts. Editing the definition updates all usages, which supports modular robotics where the same battery or gripper module appears in several designs.
- **Ports and interface blocks** turn interfaces into explicit contracts, so mechanical, electrical, and software owners agree on what crosses a boundary before implementation.

#### Behavior Diagrams

**Activity diagrams** model control flow and object flow; **state machine diagrams** model discrete modes; **sequence diagrams** model interaction over time; **use case diagrams** frame the system boundary and actors.

```mermaid
flowchart TD
    START(["Start"]) --> A["Receive delivery task"]
    A --> B["Plan route"]
    B --> C{"Route feasible?"}
    C -- "No" --> D["Request operator assistance"]
    D --> END1(["End: escalated"])
    C -- "Yes" --> E["Navigate to pickup"]
    E --> F["Load payload module"]
    F --> G["Navigate to destination"]
    G --> H["Confirm handoff"]
    H --> I["Return to dock"]
    I --> END2(["End: complete"])
```

```mermaid
sequenceDiagram
    participant OP as Operator UI
    participant PL as Planner
    participant NV as Navigation
    participant MC as MotorController
    OP->>PL: deliverTo(goal)
    PL->>NV: computePath(goal)
    NV-->>PL: path
    PL->>MC: followPath(path)
    loop every control cycle
        MC-->>PL: odometry
    end
    MC-->>OP: goalReached
```

#### Parametric Diagrams

Parametric diagrams bind **constraint blocks** (equations) to **value properties** so analyses are part of the model. A typical runtime constraint:

$$t_{runtime} = \frac{\eta\, E_{battery}}{P_{avg}}, \qquad P_{avg} = \sum_i P_i\,\delta_i$$

where $\eta$ is usable efficiency, $E_{battery}$ is stored energy, $P_i$ are subsystem powers, and $\delta_i$ are duty factors. SysML v1.x represents the equation and its bindings but does not itself solve it; **an external solver or simulation tool** must execute the parametric model, and tool support for this varies.

**Example**

With $E_{battery} = 480$ Wh, $\eta = 0.85$, and $P_{avg} = 55$ W:

$$t_{runtime} = \frac{0.85 \times 480}{55} \approx 7.4\ \text{h}$$

The value is a model-based estimate under stated assumptions; a mission profile or measured data is needed before treating it as a performance claim.

#### Allocation

**Allocations** map elements across viewpoints, for example function to structure, logical to physical, or software component to compute node. They provide the basis for traceability from what the system must do to what implements it.

```mermaid
flowchart LR
    F1["Function: Estimate pose"] -- "allocatedTo" --> B1["Block: LocalizationNode"]
    F2["Function: Plan path"] -- "allocatedTo" --> B2["Block: PlannerNode"]
    B1 -- "allocatedTo" --> H1["Hardware: Onboard computer"]
    B2 -- "allocatedTo" --> H1
    F3["Function: Drive wheels"] -- "allocatedTo" --> B3["Block: MotorController"]
    B3 -- "allocatedTo" --> H2["Hardware: Motor control MCU"]
```

### SysML v2

#### Motivation

SysML v1.x's UML foundation created friction: imprecise semantics in places, awkward reuse of definition versus usage, limited textual exchange, and a fragmented set of vendor-specific APIs. SysML v2 addresses these with a new metamodel, first-class definition/usage patterns, a textual notation, and a standard API.

#### Architecture of the Language Stack

```mermaid
flowchart TD
    KERML["KerML<br/>Kernel Modeling Language<br/>(core semantics + syntax)"] --> SYSML2["SysML v2<br/>(systems modeling constructs)"]
    KERML --> KLIB["Kernel libraries<br/>(base types, occurrences, behaviors)"]
    SYSML2 --> SLIB["Systems library<br/>(parts, ports, actions, states,<br/>requirements, constraints)"]
    SYSML2 --> DOM["Domain libraries<br/>(quantities/units ISQ + SI, geometry, analysis)"]
    SYSML2 --> NOTG["Graphical notation"]
    SYSML2 --> NOTT["Textual notation"]
    SYSML2 --> API["Standard API + services<br/>(REST / OSLC-style access)"]
```

Key features commonly cited for SysML v2 include:

- **Definition and usage** as a uniform pattern (for example `part def` and `part`, `action def` and `action`), which makes reuse and specialization consistent across structure, behavior, and requirements.
- **Textual notation** suited to version control, diffing, and code-review workflows, alongside graphical views.
- **Formal semantics** grounded in KerML, with clearer execution and reasoning foundations.
- **Standard API and services** so tools and scripts can query and modify models uniformly.
- **Quantities and units** libraries for dimensionally aware modeling.
- **Variability modeling** for product-line families, useful for modular robot configurations.
- **Improved requirements, constraint, and analysis-case modeling.**

Exact keywords, library names, and diagram sets are defined by the current OMG specification and differ between tool implementations, so the code below is illustrative and should be checked against the specification version your tool supports.

#### Textual Notation: Structure and Interfaces

```text
package MobileManipulatorModel {
    import ISQ::*;
    import SI::*;
    import ScalarValues::*;

    // ----- Interfaces as first-class definitions -----
    port def PowerPort {
        attribute voltage : ElectricPotentialValue;
        out item power : Power;
    }

    port def CanPort {
        in item command : VelocityCommand;
        out item status : DriveStatus;
    }

    item def VelocityCommand {
        attribute linear : SpeedValue;
        attribute angular : Real;
    }

    item def DriveStatus {
        attribute odometry : Real;
        attribute fault : Boolean;
    }

    // ----- Block-like definitions (part def) -----
    part def PowerSubsystem {
        attribute capacity : EnergyValue = 480 [W*h];
        attribute usableFraction : Real = 0.85;
        port powerOut : PowerPort;
    }

    part def MotorController {
        port powerIn : ~PowerPort;
        port bus : ~CanPort;
    }

    part def ComputeSubsystem {
        port bus : CanPort;
    }

    // ----- Composition using usages -----
    part def MobileManipulator {
        part power : PowerSubsystem;
        part drive : MotorController;
        part compute : ComputeSubsystem;

        connect power.powerOut to drive.powerIn;
        connect compute.bus to drive.bus;
    }
}
```

In this notation, `part def` plays the role of a v1.x block, and `part` inside it is a usage (part property). The tilde denotes a **conjugated** port (the complementary side of an interface), so provider and consumer share one definition.

#### Textual Notation: Requirements and Verification

```text
package Requirements {
    import ISQ::*;
    import SI::*;

    requirement def RuntimeRequirement {
        doc /* The robot shall operate for at least 8 hours per charge. */
        attribute requiredRuntime : DurationValue = 8 [h];
        require constraint { requiredRuntime >= 8 [h] }
    }

    requirement runtimeReq : RuntimeRequirement;
}

package Verification {
    import Requirements::*;
    import MobileManipulatorModel::*;

    // Link the requirement to the design element that satisfies it
    satisfy Requirements::runtimeReq by MobileManipulatorModel::MobileManipulator;

    // A verification case bound to the requirement
    verification def SoakTest {
        subject robot : MobileManipulator;
        objective {
            verify Requirements::runtimeReq;
        }
    }
}
```

#### Textual Notation: Behavior

```text
package Behavior {
    action def DeliverItem {
        in item goal : Position;
        out item result : DeliveryResult;

        action planRoute;
        action navigate;
        action handoff;

        first start;
        then planRoute;
        then decide;
            if routeFeasible then navigate;
            else escalate;
        then handoff;
        then done;
    }

    state def RobotModes {
        entry; then Idle;

        state Idle;
        state Navigating;
        state Manipulating;
        state Fault;
        state EStop;

        transition idleToNav  first Idle       accept goalReceived then Navigating;
        transition navToManip first Navigating accept atStation    then Manipulating;
        transition anyToEStop first Navigating accept estopPressed then EStop;
    }
}
```

The graphical view generated from such text is a rendering of the same model elements, so teams can review changes as text diffs and still present diagrams to stakeholders.

#### Programmatic Access via the Standard API

The SysML v2 services specification defines an API (REST-oriented, with JSON payloads) for creating, querying, and versioning models, projects, commits, and branches. A conceptual client interaction follows; endpoint names and response shapes depend on the API version and server implementation, so consult your tool's documentation.

```python
import requests

BASE = "https://modelserver.example.org/api"    # placeholder server URL
HEADERS = {"Authorization": "Bearer <token>", "Accept": "application/json"}

def list_projects():
    r = requests.get(f"{BASE}/projects", headers=HEADERS, timeout=30)
    r.raise_for_status()
    return r.json()

def query_elements(project_id, commit_id, metaclass="PartUsage"):
    """Fetch elements of a metaclass from a given commit (structure is illustrative)."""
    url = f"{BASE}/projects/{project_id}/commits/{commit_id}/elements"
    r = requests.get(url, headers=HEADERS, params={"@type": metaclass}, timeout=30)
    r.raise_for_status()
    return r.json()

def requirements_without_verification(elements, verifications):
    verified = {v["verifiedRequirement"]["@id"] for v in verifications}
    return [e for e in elements
            if e.get("@type") == "RequirementUsage" and e["@id"] not in verified]
```

**Key Points**

- A standard API lets CI jobs run **coverage checks, budget roll-ups, and consistency queries** against the model without tool-specific scripting.
- Model changes can be tracked as **commits and branches**, mirroring software workflows and supporting agile review.

### SysML v1.x Versus SysML v2

| Aspect | SysML v1.x | SysML v2 |
| --- | --- | --- |
| **Foundation** | UML 2 profile | Own metamodel on KerML |
| **Notations** | Graphical (with tool-specific text) | Graphical and standardized textual |
| **Reuse pattern** | Blocks, part properties (with UML-inherited quirks) | Uniform definition/usage across constructs |
| **Semantics** | Partly informal, UML-derived | More formal; precise execution/reasoning basis |
| **Model access** | Tool-specific APIs; XMI interchange | Standard API and services layer |
| **Units and quantities** | Via libraries and conventions | Integrated quantities/units libraries |
| **Variability / product lines** | Limited, often tool-specific | First-class variability constructs |
| **Diagram set** | Nine diagram types | Multiple views generated from the model (tree, interconnection, action flow, state transition, sequence, and more, depending on tool) |
| **Ecosystem maturity** | Large, established | Growing; verify tool coverage |
| **Migration** | n/a | Tooling for v1-to-v2 conversion exists in varying degrees; expect manual cleanup |

[Inference] Because the two versions differ structurally rather than only syntactically, a mechanical translation of a large v1.x model rarely produces an idiomatic v2 model without review, so plan migration as a modeling task with validation, not a file conversion.

### Modeling Patterns for Robotics

#### Pattern 1: Module Interface as a Contract

Define one interface block (or v2 `port def`) per physical/software boundary and reference it from both sides. Attach mechanical geometry references, connector pinouts, voltage/current limits, message definitions, and safety behavior to the interface element.

```mermaid
flowchart LR
    subgraph IF["Interface: PayloadModuleInterface"]
        M["Mechanical:<br/>latch geometry, tolerance"]
        E["Electrical:<br/>24 V, 10 A max, connector pinout"]
        D["Data:<br/>CAN IDs, module status message"]
        S["Safety:<br/>e-stop loop pass-through"]
    end
    BASE["Robot base"] -- "provides" --> IF
    MODULE["Payload module"] -- "requires" --> IF
```

#### Pattern 2: Logical-to-Physical Allocation

Model technology-independent **logical** architecture first (functions and logical components), then allocate to **physical** components. This keeps a change from one motor type to another from reshaping the entire model.

#### Pattern 3: Mode-Based Behavior with Safety Overrides

Model top-level operating modes as a state machine with a dominant **safety state** reachable from all operational states. Link each transition to the requirement it satisfies, and link the safety state to the hardware e-stop element so software modes cannot be mistaken for the protection mechanism.

#### Pattern 4: Budget Roll-Up with Margins

Store mass, power, cost, and data-rate properties on leaf blocks, roll them up through composition, and compare against allocations held on parents. Keep explicit margin properties so growth reserves are visible.

```python
from dataclasses import dataclass, field

@dataclass
class Part:
    name: str
    mass_kg: float = 0.0
    power_w: float = 0.0
    duty: float = 1.0
    children: list["Part"] = field(default_factory=list)

    def mass(self) -> float:
        return self.mass_kg + sum(c.mass() for c in self.children)

    def power(self) -> float:
        return self.power_w * self.duty + sum(c.power() for c in self.children)

def budget_check(root: Part, mass_alloc_kg: float, power_alloc_w: float, margin: float):
    """Flag violations against allocations after reserving a growth margin."""
    m, p = root.mass(), root.power()
    issues = []
    if m > mass_alloc_kg * (1 - margin):
        issues.append(f"Mass {m:.1f} kg exceeds allocation {mass_alloc_kg} kg minus {margin:.0%} margin")
    if p > power_alloc_w * (1 - margin):
        issues.append(f"Power {p:.1f} W exceeds allocation {power_alloc_w} W minus {margin:.0%} margin")
    return issues or ["OK"]

robot = Part("Robot", children=[
    Part("Chassis", mass_kg=12.0),
    Part("Battery", mass_kg=6.5),
    Part("Compute", mass_kg=0.9, power_w=25.0),
    Part("Drive", mass_kg=9.0, power_w=17.0, duty=0.8),
    Part("Arm", mass_kg=8.0, power_w=30.0, duty=0.3),
])
print(budget_check(robot, mass_alloc_kg=40.0, power_alloc_w=70.0, margin=0.10))
```

**Output**



```
['Mass 36.4 kg exceeds allocation 40.0 kg minus 10% margin']
```

The 10% margin makes the model warn even though the raw mass is below the allocation, which is the intended purpose of margin management.

#### Pattern 5: Verification Traceability

For every requirement, add a verification method (inspection, analysis, demonstration, test) and a linked case; record results against a specific hardware and software baseline.

### Notation Selection and Interoperability

#### Choosing a Notation by Question

| Question | Suitable notation(s) |
| --- | --- |
| What are the requirements and how do they trace to design and tests? | SysML (requirements, satisfy/verify), requirements tools with links |
| What is the system architecture and how are interfaces defined? | SysML bdd/ibd or v2 part/port; Capella; AADL for embedded architecture |
| What modes and behaviors does the robot have? | SysML state machines/activities; Stateflow for executable logic |
| Does the control loop meet performance? | Simulink, Modelica, control-design tools |
| How do physical subsystems (thermal, electrical, mechanical) interact dynamically? | Modelica; co-simulation via FMI |
| Will the real-time software meet timing? | AADL, scheduling analysis tools |
| How does the system fit into a larger mission or enterprise? | UAF, DoDAF-style views, BPMN |

#### Interoperability Mechanisms

| Mechanism | Role |
| --- | --- |
| **XMI** | XML interchange for UML/SysML v1.x models (tool compatibility varies) |
| **SysML v2 API and services** | Standard programmatic access and model storage/versioning |
| **OSLC** (Open Services for Lifecycle Collaboration) | Link lifecycle artifacts across requirements, test, and modeling tools |
| **FMI / FMU** | Package executable simulation models for co-simulation |
| **SSP** (System Structure and Parameterization) | Describe how FMUs are connected and parameterized |
| **ReqIF** | Requirements interchange between requirements tools |
| **Vendor plug-ins and scripts** | Tool-specific synchronization with CAD, EDA, ALM, and PLM systems |

```mermaid
flowchart TD
    SM["System model (SysML)"]
    SM -- "parameters, interfaces" --> MODEL["Modelica / Simulink models"]
    MODEL -- "FMU export" --> COSIM["Co-simulation master"]
    COSIM -- "results" --> SM
    SM -- "requirements, links (OSLC)" --> ALM["ALM / requirements tool"]
    SM -- "interface definitions" --> SW["Software repo (ROS 2 messages, configs)"]
    SM -- "mass, envelope" --> CAD["Mechanical CAD"]
    SM -- "pinouts, power" --> EDA["Electrical design"]
```

**Key Points**

- **Define an authoritative source per data item** (for example, mass properties live in CAD; the system model references or synchronizes them) to avoid divergent copies.
- **Use stable identifiers** across tools so links survive renaming and refactoring.
- **Test round trips**: interchange formats often lose fidelity, so verify that exported and re-imported models retain the semantics you rely on.

### Model Organization and Style

#### Package Structure

A predictable structure eases navigation and reuse.

```text
RobotModel/
├── 00_Context/            (actors, environment, operational scenarios)
├── 01_Needs/              (stakeholder needs)
├── 02_Requirements/       (system and subsystem requirements)
├── 03_Functional/         (functions, actions, flows)
├── 04_Logical/            (technology-independent architecture)
├── 05_Physical/           (hardware/software allocation)
├── 06_Interfaces/         (ports, interface definitions, item types)
├── 07_Analysis/           (parametrics, budgets, trade studies)
├── 08_Verification/       (cases, procedures, results)
├── 09_Libraries/          (reusable blocks: batteries, motors, sensors)
└── 10_Views/              (generated diagrams and reports)
```

#### Conventions Worth Enforcing

- **Naming**: blocks in PascalCase, properties in camelCase, requirement IDs in a fixed pattern.
- **One idea per requirement** and a stated verification method.
- **Units on all value properties**; avoid unitless quantities.
- **Definitions in libraries, usages in project models.**
- **Diagram discipline**: one purpose per diagram, limited elements per view, and consistent layout.
- **No modeling without a stated question**: annotate packages with their purpose.

#### Automated Model Checks

```yaml
model_lint:
  rules:
    - id: R1
      description: "Every 'shall' requirement has at least one verify link"
      severity: error
    - id: R2
      description: "No non-library block is unallocated from requirements"
      severity: warning
    - id: R3
      description: "Connected ports have compatible interface types and directions"
      severity: error
    - id: R4
      description: "All value properties carry units"
      severity: error
    - id: R5
      description: "Mass and power roll-ups do not exceed parent allocations minus margin"
      severity: error
    - id: R6
      description: "Element names match naming conventions"
      severity: warning
    - id: R7
      description: "Every state machine has an initial state and no dead-end transitions"
      severity: error
```

### Executable and Simulation-Linked Modeling

SysML models can be made **executable** in several ways, with tool-dependent support:

| Approach | Description | Considerations |
| --- | --- | --- |
| **Parametric solving** | Evaluate constraint blocks with a solver | Good for budgets and sizing; limited dynamics |
| **State machine / activity execution** | Simulate behavior directly in the modeling tool | Useful for logic validation; fidelity tied to tool semantics |
| **Co-simulation via FMI** | Export SysML-derived parameters to physics/control models and run together | Requires interface mapping and timing coordination |
| **Code generation** | Generate skeletons (interfaces, configuration, state logic) for software | Keep generated code separate from hand-written code |
| **Scenario export** | Generate simulator scenarios and parameters from model data | Ensures test cases trace to requirements |

```python
# Sketch: emit a simulator configuration from model-derived parameters (conceptual).
import json

model_export = {
    "robot": {"mass_kg": 36.4, "wheel_radius_m": 0.075, "max_speed_mps": 1.2},
    "requirements": {"SYS-024": {"max_stop_distance_m": 0.5, "test_speed_mps": 1.0}},
    "scenarios": [
        {"id": "TC-102", "verifies": "SYS-024", "world": "corridor_empty",
         "start_speed_mps": 1.0, "trigger": "estop", "repeats": 30}
    ],
}

def to_sim_config(m):
    return {
        "robot_description_params": m["robot"],
        "scenarios": [
            {**s, "pass_criteria": {"stop_distance_m_max":
             m["requirements"][s["verifies"]]["max_stop_distance_m"]}}
            for s in m["scenarios"]
        ],
    }

print(json.dumps(to_sim_config(model_export), indent=2))
```

Generating simulator inputs from the model preserves traceability from requirement to scenario to result, and prevents test parameters from drifting away from the stated requirements.

### Worked Example: Modeling a Modular Robot Across Notations

**Goal**: Define, analyze, and verify the stopping-distance requirement for a modular delivery robot using several notations, each for its strength.

**Step 1: Requirement (SysML)**

```markdown
| ID      | Statement                                                              | Verify |
|---------|------------------------------------------------------------------------|--------|
| SYS-024 | The robot shall stop within 0.5 m from 1.0 m/s after e-stop actuation. | Test + Analysis |
```

**Step 2: Structure and interfaces (SysML bdd/ibd or v2 parts)**

The safety chain is modeled as: E-Stop Button → Safety Relay → Motor Driver Enable, independent of the compute subsystem. The interface between the relay and the drivers is an explicit port with a defined electrical behavior and response time.

**Step 3: Behavior (SysML state machine)**

The mode machine defines `EStop` as reachable from every operating mode, entered on the e-stop event, with exit only after release and reset.

**Step 4: Analysis (parametric plus a physics model)**

A first-order stopping-distance estimate for a robot of mass $m$ decelerating at limit $a_{max}$ after a reaction delay $t_d$ from initial speed $v_0$:

$$d_{stop} = v_0\, t_d + \frac{v_0^{2}}{2\,a_{max}}$$

**Example**

With $v_0 = 1.0$ m/s, $t_d = 0.08$ s, and $a_{max} = 2.5$ m/s²:

$$d_{stop} = 1.0 \times 0.08 + \frac{1.0^2}{2 \times 2.5} = 0.08 + 0.20 = 0.28\ \text{m}$$

This nominal estimate meets the 0.5 m requirement with margin, but the result depends on friction, payload mass, floor condition, and actual brake or drive-torque limits. The model links $a_{max}$ to a traction-limited bound $a_{max} \le \mu g$ and to motor torque, so changing payload or surface updates the estimate.

```python
import numpy as np

def stopping_distance(v0, t_delay, a_max):
    return v0 * t_delay + v0**2 / (2.0 * a_max)

rng = np.random.default_rng(21)
N = 10000
v0 = 1.0
t_delay = rng.normal(0.08, 0.015, N).clip(0.03, 0.20)          # relay + driver response
mu = rng.normal(0.55, 0.10, N).clip(0.25, 0.9)                   # floor traction
motor_decel = rng.normal(2.5, 0.3, N).clip(1.0, 4.0)             # torque-limited decel
a_max = np.minimum(mu * 9.81, motor_decel)

d = stopping_distance(v0, t_delay, a_max)
print(f"mean = {d.mean():.3f} m, p99 = {np.percentile(d, 99):.3f} m, "
      f"P(d > 0.5 m) = {(d > 0.5).mean():.4f}")
```

**Output**

The distributions are assumptions to be replaced with measured data; the output format illustrates how tail risk is reported:



```
mean = 0.291 m, p99 = 0.402 m, P(d > 0.5 m) = 0.0000
```

**Step 5: Verification (SysML links + test)**

Link SYS-024 to `TC-102` (physical stopping test at defined speed, payload, and surface, with sample size and confidence stated) and to `AN-210` (the analysis above). Record results against the hardware and software baseline.

**Step 6: Simulation and control detail (Modelica/Simulink)**

Detailed drive dynamics, current limits, and wheel slip are modeled in a physics or control tool and exposed to the system model as validated parameters or via co-simulation.

**Conclusion of the example**: SysML holds the requirement, structure, interfaces, behavior, and traceability; specialized notations hold dynamics and control detail; links and generated data keep them consistent.

### Common Pitfalls and How to Avoid Them

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Drawing diagrams instead of building a model | Inconsistent pictures, no analysis | Model elements first; diagrams as views; run automated checks |
| Using every diagram type "for completeness" | Effort without decisions improved | Select diagrams by stakeholder question |
| Confusing definition and usage | Unintended shared or duplicated properties | Establish definition/usage conventions; review with model checks |
| Untyped or unitless properties | Silent dimensional errors | Require units and typed values |
| Interfaces described only in prose | Mismatch discovered at integration | Model interfaces as ports/interface definitions linked to artifacts |
| Over-detailed early models | Slow progress and brittle structure | Start abstract; refine where risk demands |
| Ignoring notation limits | Forcing dynamics into a structural language | Use Modelica/Simulink for dynamics; link via co-simulation |
| Tool lock-in | Costly migration | Prefer standard interchange (XMI, API), keep authoritative data exportable |
| Mixing v1.x and v2 idioms | Confusing hybrid models | Decide per project; document conversion strategy |
| Stale model | Loss of trust | Tie model baselines to hardware/software releases; include in CI and reviews |
| Modeling to satisfy process rather than decisions | Documentation theater | State the purpose of each model region |

Tool behavior, supported constructs, and exact syntax differ across vendors and versions, so validate examples and workflows against the documentation of the specific tool and specification version you use.

### Adoption Guidance

```mermaid
flowchart TD
    A["Define modeling purpose<br/>(decisions to improve)"] --> B["Select notation set<br/>(SysML + specialist notations)"]
    B --> C["Decide v1.x vs v2<br/>based on tooling, timeline, team"]
    C --> D["Create conventions + library<br/>(naming, packages, interface patterns)"]
    D --> E["Pilot on one subsystem<br/>with real decisions"]
    E --> F["Automate checks + generate views"]
    F --> G["Integrate with CI, version control,<br/>discipline tools"]
    G --> H["Review outcomes, expand scope"]
    H --> E
```

**Key Points**

- **Pilot on real decisions** (an interface, a budget, a safety mode) rather than modeling the whole system speculatively.
- **Train for method and semantics**, not only tool buttons; most modeling defects come from misunderstood language concepts.
- **Provide patterns and templates** (interface definitions, module libraries, verification cases) so new modelers start from vetted examples.
- **Decide the exchange strategy early**: which tool owns which data, and how links and identifiers are maintained.

### Best Practices Checklist

- [ ] State the **question each model or diagram answers** before creating it
- [ ] Choose notations by purpose; use **SysML for system-level structure, requirements, and traceability** and specialist notations for dynamics and detailed design
- [ ] Model **elements once** and present them through multiple views
- [ ] Use **definition/usage** consistently and keep reusable definitions in libraries
- [ ] Define **interfaces as explicit contracts** with typed ports and item flows, linked to physical and software artifacts
- [ ] Require **units and types** on value properties
- [ ] Capture **requirements with typed relationships** (derive, satisfy, verify, refine)
- [ ] Separate **problem space (needs, functions)** from **solution space (physical allocation)**
- [ ] Keep models **under version control**, with baselines tied to hardware and software revisions
- [ ] **Automate lint checks** for coverage, interface compatibility, units, and budgets
- [ ] Prefer **standard interchange and APIs** and verify round-trip fidelity
- [ ] **Generate documents and matrices** from the model rather than editing them by hand
- [ ] Plan **v1.x to v2 migration** as a modeling activity with validation
- [ ] Review models like code, with named owners for each package

### Conclusion

SysML gives multidisciplinary teams a shared, standardized notation for expressing requirements, structure, interfaces, behavior, parametric constraints, and verification links in a single model. SysML v1.x offers a mature UML-profile ecosystem with nine diagram types, while SysML v2 introduces a new metamodel, uniform definition/usage semantics, graphical and textual notations, and a standard API that suit version-controlled, automation-friendly workflows. Effective practice treats SysML as one member of a notation portfolio: it holds the system-level backbone and traceability, while Modelica, Simulink, AADL, CAD, and electrical tools carry detailed dynamics and design, linked through standard interchange, stable identifiers, and generated data. Success depends less on drawing more diagrams than on modeling with a clear purpose, disciplined conventions, explicit interfaces, automated checks, and continuous alignment between the model and the hardware and software it describes.

### Related Topics

- SysML v2 language reference: KerML semantics, part/port/action/state definitions, and libraries
- SysML v1.x profile mechanics and stereotype extension
- Capella and the Arcadia method for layered architecture modeling
- AADL for embedded and real-time architecture analysis
- Modelica and Simulink for dynamic system modeling and co-simulation
- FMI/FMU and SSP for model exchange and system assembly
- OSLC and ReqIF for lifecycle and requirements interoperability
- Requirements engineering: quality attributes, decomposition, and verification planning
- Interface management for modular robotic systems
- Model versioning, diffing, merging, and review workflows
- Variability and product-line modeling for modular robot families
- Safety analysis linked to models: FMEA, FTA, and STPA