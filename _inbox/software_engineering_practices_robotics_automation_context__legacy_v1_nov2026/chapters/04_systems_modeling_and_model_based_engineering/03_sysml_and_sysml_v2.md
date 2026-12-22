## SysML and SysML v2


### Overview

**SysML (Systems Modeling Language)** is a general-purpose modeling language for specifying, analyzing, designing, and verifying complex systems, including hardware, software, data, personnel, procedures, and facilities. It is the de facto standard language of **Model-Based Systems Engineering (MBSE)**, the practice of using formal models, rather than documents, as the primary artifact of system development.

Two generations exist:

| Aspect | SysML v1.x (e.g., v1.6) | SysML v2 |
| --- | --- | --- |
| Foundation | Profile (extension) of UML 2 | Standalone language built on **KerML** (Kernel Modeling Language) |
| Semantics | Informal/loosely defined, many ambiguities | Formal, precise semantics grounded in KerML |
| Notation | Graphical only (textual via tool-specific dialects) | Graphical **and** standardized textual notation |
| Interchange | XMI (frequently tool-incompatible in practice) | Standardized **API and Services** (REST/OSGi) plus textual serialization |
| Structure | Blocks, parts, ports | Definitions and usages (`part def` / `part`) |
| Requirements | Requirement stereotype, text with relationships | First-class `requirement def` with constraints and `require` |
| Analysis | Parametrics via constraint blocks | Calculations, constraints, analysis cases, first-class expressions |
| Variability | Weak (external profiles) | Native variation and variants |

**Key Points**

- SysML v1 is a UML profile: it inherits UML's software-centric metamodel, which caused persistent impedance mismatch for systems engineers.
- SysML v2 was redesigned from scratch with a new metamodel (KerML), a textual syntax, a graphical syntax, and a standard API. It is **not backward compatible**; migration requires transformation rather than a simple version upgrade.
- OMG adopted SysML v2 and the KerML/API specifications in 2025. Tool maturity and feature coverage vary by vendor and version [Unverified for any specific tool release].
- In robotics and automation, SysML is used to capture mission requirements, system decomposition (sensors, actuators, controllers, compute), interfaces (buses, protocols), behaviors (state machines, sequences), and verification plans, then to trace them to code, simulation, and test.

### Historical Context and Motivation

1. **UML for Systems Engineering** (early 2000s): INCOSE and OMG jointly requested a UML profile for systems engineering.
2. **SysML v1.0 (2007)**: Adopted as a UML 2 profile, reusing a subset of UML (blocks from UML classes, activities, state machines, sequences, use cases) and adding requirements and parametric diagrams.
3. **SysML v1.x revisions** (1.1 to 1.7): incremental corrections; the underlying UML constraints limited fundamental improvement.
4. **SysML v2 initiative (2017 onward)**: Requirements for a next-generation language included improved precision, expressiveness, extensibility, interoperability, usability, and a formal semantic foundation.
5. **SysML v2 adoption (2025)**: Formal specification released, comprising three parts: the SysML v2 Language, KerML, and the Systems Modeling API and Services.

### SysML v1 Fundamentals

#### The Nine Diagram Types

SysML v1 defines nine diagram types in three families:

- **Structure**: Block Definition Diagram (BDD), Internal Block Diagram (IBD), Package Diagram, Parametric Diagram
- **Behavior**: Activity Diagram, Sequence Diagram, State Machine Diagram, Use Case Diagram
- **Cross-cutting**: Requirement Diagram

#### Core Concepts

- **Block**: A modular unit of system structure (physical or logical). Blocks have properties (parts, references, values), operations, ports, and constraints.
- **Part property**: A composition-owned usage of a block inside another block (e.g., a `Gripper` part inside a `RobotArm` block).
- **Port**: An interaction point. *Flow ports* carry items or signals; *proxy ports* expose services/interfaces.
- **Connector**: Links parts or ports in an IBD.
- **Item flow**: The typed thing moving across a connector (signals, energy, material, data).
- **Constraint block**: Encapsulates equations for parametric analysis.
- **Requirement**: A stereotype with `id` and `text`, related through `satisfy`, `verify`, `refine`, `derive`, and `trace`.
- **Allocation**: Maps behavior to structure or logical to physical elements.

#### Example (v1 conceptual): Mobile Manipulator Block Definition

```plaintext
«block» MobileManipulator
  parts:
    base : MobileBase
    arm : RobotArm
    controller : MotionController
    lidar : LidarSensor
  values:
    maxPayload : Real {unit = kg}
    batteryCapacity : Real {unit = Wh}

«block» RobotArm
  parts:
    joints : Joint [6]
    gripper : Gripper
```

### SysML v2 Architecture

#### Layered Language Architecture

SysML v2 uses three language layers, each building on the previous:

1. **KerML (Kernel Modeling Language)**: The semantic foundation. Defines types, classifiers, features, connectors, behaviors, expressions, and functions with formal semantics based on first-order logic.
2. **Kernel Library**: Reusable base types (`Base::Anything`, `Occurrences`, `Objects`, `Performances`, scalar values, quantities, and time).
3. **SysML v2 Language**: Domain-specific systems modeling constructs (parts, ports, actions, states, requirements, views) defined in terms of KerML.

```mermaid
flowchart TB
    subgraph SPEC["SysML v2 Specification Family"]
        direction TB
        SYSML["SysML v2 Language<br/>(parts, actions, states, requirements, views)"]
        KERML["KerML - Kernel Modeling Language<br/>(classifiers, features, behaviors, expressions)"]
        KLIB["Kernel Semantic Library<br/>(Base, Occurrences, Objects, Performances)"]
        SYSML --> KERML
        KERML --> KLIB
    end
    subgraph SYNTAX["Notations"]
        TXT["Textual Notation"]
        GFX["Graphical Notation"]
    end
    subgraph API["Systems Modeling API and Services"]
        REST["REST/HTTP binding"]
        OSGI["OSGi binding"]
        PIM["Platform-Independent Model"]
        PIM --> REST
        PIM --> OSGI
    end
    SYSML --> TXT
    SYSML --> GFX
    SYSML --> PIM
```

#### The Definition and Usage Pattern

The single most important concept in SysML v2 is the **definition/usage** pattern:

- A **definition** (`part def`, `port def`, `action def`, `state def`, `requirement def`, `item def`, `attribute def`, and so on) describes a reusable *type*.
- A **usage** (`part`, `port`, `action`, `state`, `requirement`, `item`, `attribute`) is an *instance-like role* of a definition within a specific context.

This resolves a well-known v1 confusion between "block" (type) and "part property" (usage), and applies uniformly to every element kind.

**Key Points**

- Usages can be *subsetted* and *redefined* in specializations, enabling precise refinement of inherited structure.
- The same pattern applies to behavior (`action def` vs `action`), states, requirements, constraints, calculations, connections, and interfaces.
- Multiplicity is written in square brackets (e.g., `part wheels : Wheel[4];`).

### Textual Notation

SysML v2 standardizes a human-readable, text-first syntax that is diff-able, version-control friendly, and suitable for code review workflows. A tool may render textual models as graphical views and vice versa.

#### Packages, Imports, and Attributes

```sysml
package RobotArmPackage {
    // Import standard quantity libraries
    private import ScalarValues::*;
    private import ISQ::*;
    private import SI::*;

    // Attribute definition (a data type)
    attribute def JointLimits {
        attribute minAngle : AngularMeasureValue;
        attribute maxAngle : AngularMeasureValue;
    }

    // Part definition
    part def Joint {
        attribute limits : JointLimits;
        attribute maxTorque : TorqueValue;
        port cmdIn : ~JointCommandPort;      // conjugated port
        port stateOut : JointStatePort;
    }
}
```

#### Part Decomposition

```sysml
part def RobotArm {
    part joints : Joint[6];
    part gripper : Gripper;
    part controller : ArmController;

    attribute reach : LengthValue = 0.85 [m];
    attribute payload : MassValue = 5 [kg];
}

part def MobileManipulator {
    part base : MobileBase;
    part arm : RobotArm;
    part lidar : LidarSensor;
    part compute : OnboardComputer;
}
```

#### Ports, Interfaces, and Connections

```sysml
port def JointCommandPort {
    in item torqueCmd : TorqueCommand;
    in item positionCmd : PositionCommand;
}

port def JointStatePort {
    out item jointState : JointState;
}

interface def CanBusInterface {
    end controllerEnd : ArmControllerPort;
    end jointEnd : JointCommandPort;
    flow of TorqueCommand from controllerEnd.torqueCmd to jointEnd.torqueCmd;
}

part def ArmAssembly {
    part controller : ArmController;
    part joint1 : Joint;

    interface controller.cmdOut to joint1.cmdIn {
        // interface usage typed by CanBusInterface can be applied here
    }
}
```

#### Actions and Behavior

```sysml
action def PickAndPlace {
    in item target : Pose;
    in item destination : Pose;
    out item result : PlacementStatus;

    action plan : PlanTrajectory {
        in goal = target;
        out traj;
    }
    action approach : ExecuteTrajectory { in traj = plan.traj; }
    action grasp    : CloseGripper;
    action transport : ExecuteTrajectory;
    action release  : OpenGripper;

    first start;
    then plan;
    then approach;
    then grasp;
    then transport;
    then release;
    then done;
}
```

#### State Machines

```sysml
state def RobotOperatingMode {
    entry action initialize;

    state Idle;
    state Homing;
    state Ready;
    state Executing;
    state Fault;
    state EmergencyStop;

    transition idleToHoming
        first Idle accept StartHoming then Homing;
    transition homingToReady
        first Homing accept HomingComplete then Ready;
    transition readyToExec
        first Ready accept CycleStart then Executing;
    transition execToReady
        first Executing accept CycleDone then Ready;
    transition anyToEstop
        first Executing accept EStopPressed then EmergencyStop;
}
```

#### Requirements, Constraints, and Verification

```sysml
requirement def MaxStoppingTimeReq {
    doc /* The robot shall stop within the specified time after an emergency stop command. */
    attribute stopTimeLimit : TimeValue;
    subject robot : MobileManipulator;

    require constraint {
        robot.measuredStopTime <= stopTimeLimit
    }
}

part robotUnderDesign : MobileManipulator;

satisfy requirement stopReq : MaxStoppingTimeReq {
    attribute redefines stopTimeLimit = 0.5 [s];
    subject = robotUnderDesign;
}

verification def StoppingTimeTest {
    subject robot : MobileManipulator;
    objective { verify MaxStoppingTimeReq; }
    action measureStopTime;
    return verdict : VerdictKind;
}
```

#### Calculations and Analysis Cases

```sysml
calc def KineticEnergy {
    in mass : MassValue;
    in velocity : SpeedValue;
    return energy : EnergyValue = 0.5 * mass * velocity ^ 2;
}

analysis def PayloadBudgetAnalysis {
    subject arm : RobotArm;
    objective { doc /* Verify total moving mass is within actuator capability. */ }
    return totalMass : MassValue;
}
```

### Graphical Notation and Views

SysML v2 defines standard graphical views rendered from the underlying model; a diagram is a *view* of model content, not the model itself. The standard view families include:

- **General View** (tree/nested/interconnection-style)
- **Interconnection View** (parts, ports, and connections; analogous to v1 IBD)
- **Action Flow View** (analogous to activity diagrams)
- **State Transition View**
- **Sequence View**
- **Grid View / Browser View** (tabular and hierarchical)
- **Geometry View** (spatial rendering)

Views are themselves model elements built with `view def`, `viewpoint def`, and `render`, supporting stakeholder-specific filtering and presentation.

```sysml
view def RobotPartsTree {
    filter @SysML::PartUsage;
}
view robotStructureView : RobotPartsTree {
    expose MobileManipulator::**;
    render asTreeDiagram;
}
```

### Key SysML v2 Language Capabilities

**Variability and product lines**

```sysml
part def GripperFamily {
    variation part gripper : Gripper {
        variant part parallelJaw : ParallelJawGripper;
        variant part vacuum      : VacuumGripper;
        variant part softFinger  : SoftFingerGripper;
    }
}
```

**Individuals and snapshots (time-aware modeling)**

SysML v2 can express specific individuals (e.g., a particular robot serial number) and time slices/snapshots of them, which supports digital-twin style models and operational history.

**Expressions and units**

Expressions, quantities, and units are first-class through the standard quantities and units libraries (ISQ, SI). Unit-checked quantity arithmetic is available at the model level [tool support for full unit-consistency checking varies].

**Metadata and language extension**

`metadata def` supports user-defined annotations and domain extension without changing the metamodel, supporting domain-specific vocabularies (e.g., ROS 2 node, safety integrity level).

```sysml
metadata def SafetyIntegrityLevel {
    attribute level : String;
    attribute standard : String;
}

part safetyController : SafetyPLC {
    @SafetyIntegrityLevel { level = "SIL 3"; standard = "IEC 61508"; }
}
```

### Systems Modeling API and Services

A major SysML v2 innovation is a standard, tool-neutral API for model access.

**Characteristics**

- **Platform-Independent Model (PIM)** defining services for projects, commits, branches, elements, relationships, queries, and tags.
- **Platform-Specific Models (PSMs)**: a **REST/HTTP** binding (JSON) and an **OSGi** binding.
- A **git-like** versioning model: projects, commits, branches, tags, and diffs.
- Enables integration with CI/CD, requirements tools, PLM, simulation, and custom automation without proprietary plug-in APIs.

**Typical REST interactions (illustrative)**

```plaintext
GET  /projects                                  -> list projects
POST /projects                                  -> create project
GET  /projects/{projectId}/commits              -> list commits
POST /projects/{projectId}/commits              -> create commit (add/change/delete elements)
GET  /projects/{projectId}/commits/{commitId}/elements  -> fetch elements at a commit
GET  /projects/{projectId}/branches             -> list branches
```

Endpoint paths above follow the general shape of the specification; consult the current API specification and the specific server implementation for exact routes and payload schemas, as they may vary by version.

**Example: Python client sketch**

```python
import requests

BASE = "http://localhost:9000"   # SysML v2 API server (e.g., reference implementation)

def list_projects():
    r = requests.get(f"{BASE}/projects", timeout=10)
    r.raise_for_status()
    return r.json()

def get_elements(project_id: str, commit_id: str):
    url = f"{BASE}/projects/{project_id}/commits/{commit_id}/elements"
    r = requests.get(url, timeout=30)
    r.raise_for_status()
    return r.json()

def find_requirements(elements):
    # Filter by metaclass type name in the returned JSON
    return [e for e in elements if "RequirementUsage" in e.get("@type", "")]

if __name__ == "__main__":
    for p in list_projects():
        print(p.get("name"), p.get("@id"))
```

### Migration and Coexistence: v1 to v2

| Concern | Guidance |
| --- | --- |
| Concept mapping | Block → `part def`; part property → `part`; value property → `attribute`; flow port → `port` with `in`/`out` items; proxy port → `port` typed by `port def`; constraint block → `constraint def`/`calc def`; requirement → `requirement def`/`requirement` |
| Diagrams | v1 diagram types map onto v2 views; layout information is generally not carried across automatically |
| Behavior | Activity diagrams map to `action def`; state machines to `state def`; sequence diagrams to interaction/sequence views |
| Tools | Vendor transformation tools exist or are emerging; manual review is generally required [Unverified: fidelity varies by tool and model] |
| Strategy | Pilot on one subsystem, define a modeling style guide, migrate libraries first, retain v1 baselines for legacy programs |
| Interchange | Prefer the v2 textual notation and API over XMI for new work |

### Practical Modeling Workflow (Robotics and Automation)

```mermaid
flowchart LR
    A[Stakeholder Needs<br/>and Mission] --> B[Requirements Model<br/>requirement def]
    B --> C[Functional Architecture<br/>action def]
    C --> D[Logical/Physical Architecture<br/>part def, port def]
    D --> E[Behavior and States<br/>state def]
    E --> F[Analysis<br/>calc def, analysis def]
    F --> G[Verification Plan<br/>verification def]
    D --> H[Code and Config Generation<br/>ROS 2, PLC, firmware skeletons]
    D --> I[Simulation<br/>Gazebo, Simulink, FMI/FMU]
    G --> J[Traceability and Reports]
    H --> J
    I --> J
```

**Step-by-step approach**

1. **Capture requirements** as `requirement def` elements with measurable constraints and attributes.
2. **Define the functional architecture** with `action def` decomposition (perceive, plan, actuate, monitor).
3. **Define physical/logical structure** with `part def` hierarchies and typed `port def` interfaces (CAN, EtherCAT, DDS topics, power).
4. **Model behaviors**: operating modes as `state def`; sequences as actions and `succession`.
5. **Allocate** actions to parts (`allocate`), and allocate software components to compute nodes.
6. **Analyze**: mass, power, energy, latency, reliability budgets via `calc def` and `analysis def`.
7. **Trace and verify**: `satisfy`, `verify`, `derive`; link to test cases and results.
8. **Integrate** with downstream engineering through the API and transformations.
9. **Version control** the textual model in Git alongside code; review model changes as diffs.

### Example: End-to-End Autonomous Mobile Robot Fragment

```sysml
package AMR_Model {
    private import ScalarValues::*;
    private import ISQ::*;
    private import SI::*;

    // ---------- Interfaces ----------
    port def VelocityCmdPort {
        in item cmdVel : VelocityCommand;
    }
    port def ScanPort {
        out item scan : LidarScan;
    }

    // ---------- Structure ----------
    part def LidarSensor {
        port scanOut : ScanPort;
        attribute maxRange : LengthValue = 25 [m];
        attribute scanRate : FrequencyValue = 20 [Hz];
    }
    part def DriveBase {
        port velIn : ~VelocityCmdPort;
        attribute maxSpeed : SpeedValue = 1.5 [m/s];
    }
    part def NavigationStack {
        port scanIn : ~ScanPort;
        port velOut : VelocityCmdPort;
        perform action navigate : NavigateToGoal;
    }

    part def AutonomousMobileRobot {
        part lidar : LidarSensor;
        part nav   : NavigationStack;
        part drive : DriveBase;

        connect lidar.scanOut to nav.scanIn;
        connect nav.velOut    to drive.velIn;
    }

    // ---------- Behavior ----------
    action def NavigateToGoal {
        in item goal : Pose;
        action localize;
        action planPath;
        action followPath;
        first start;
        then localize;
        then planPath;
        then followPath;
        then done;
    }

    // ---------- Requirements ----------
    requirement def ObstacleStopReq {
        doc /* The AMR shall stop before contacting an obstacle detected within the stopping envelope. */
        subject amr : AutonomousMobileRobot;
        attribute reactionTime : TimeValue;
        require constraint { reactionTime <= 0.2 [s] }
    }

    part amr1 : AutonomousMobileRobot;
    satisfy requirement obstacleStop : ObstacleStopReq { subject = amr1; }
}
```

### Tooling Ecosystem

- **Reference implementation**: An open-source SysML v2 pilot implementation exists (Jupyter kernel, Eclipse-based textual editor, API server) that is widely used for learning and experimentation.
- **Commercial tools**: Multiple vendors have announced or released SysML v2 support of varying maturity [Unverified: verify current feature coverage and licensing with each vendor].
- **Jupyter-based workflow**: Textual notation can be executed and visualized in notebooks, useful for teaching, prototyping, and automated report generation.
- **Version control and CI**: Text models can be linted, diffed, and validated in CI pipelines using the API or language server tooling.
- **Interoperability targets**: Simulation (FMI/FMU, Modelica, Simulink), requirements management, PLM/ALM, and code generation for ROS 2 or PLC platforms.

### Best Practices

**Key Points**

- Model for a **purpose** (decision support, verification, generation), not for completeness.
- Establish a **modeling style guide**: naming conventions, package structure, layering (requirements, logical, physical), and unit conventions.
- Build **reusable definition libraries** (sensors, actuators, interface standards) and instantiate them via usages.
- Keep **requirements measurable** and machine-checkable with constraints where feasible.
- Use **views** to tailor content to stakeholders rather than duplicating models.
- Treat models as **code**: branch, review, test, and continuously integrate.
- Separate **logical** and **physical** architecture; use allocation for the mapping.
- Validate models with **simulation or analysis**, not only by inspection.

### Common Pitfalls

- Treating v2 as a "v1 with new syntax"; the definition/usage semantics require rethinking modeling habits.
- Over-modeling: high-detail models that no consumer uses.
- Diagram-centric thinking: drawing pictures without a coherent underlying model.
- Ignoring units and quantity types, losing analytical value.
- Skipping traceability, which undermines verification and change-impact analysis.
- Assuming tool feature parity: some language features may be partially supported in a given tool [behavior may vary by tool and version].

### Conclusion

SysML v1 established a common graphical vocabulary for MBSE but was constrained by its UML heritage. SysML v2 delivers a precise, extensible language grounded in KerML, with standardized textual and graphical notations and a first-class API for integration. For robotics and automation teams, it provides a rigorous path from stakeholder needs through architecture, behavior, analysis, and verification, and it fits modern software workflows (version control, CI, code generation). Successful adoption depends on purposeful modeling, reusable libraries, and careful migration from legacy v1 assets.

**Related Topics**

- Kernel Modeling Language (KerML) Semantics
- Definition and Usage Pattern in Depth
- Requirements Modeling and Traceability in SysML v2
- SysML v2 Behavior Modeling: Actions, States, and Interactions
- Systems Modeling API and Services Integration
- v1 to v2 Migration Strategies and Transformation Tooling
- SysML v2 and Simulation Integration (FMI, Modelica, Simulink)
- Digital Twin and Individuals/Snapshots Modeling
- Model-Based Safety Analysis (FMEA, FTA) with SysML
- Code and Configuration Generation from SysML for ROS 2 and PLC Platforms