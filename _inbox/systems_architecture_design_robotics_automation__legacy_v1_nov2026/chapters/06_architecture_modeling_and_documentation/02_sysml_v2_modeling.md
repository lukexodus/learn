## SysML v2 Modeling


### Overview

**SysML v2** (the OMG Systems Modeling Language, version 2.0) is a systems-engineering modeling language for specifying, analyzing, and documenting systems that mix hardware, software, and physical processes. It is built on the **Kernel Modeling Language (KerML) 1.0** and is accompanied by the **Systems Modeling API and Services 1.0**. OMG announced final adoption of all three specifications in July 2025. The release repository states that beta versions were adopted in June 2023 and that formal adoption stood as of 30 June 2025. Dates differ slightly between sources, so confirm against the OMG specification pages for contractual or citation use. [Object Management Group](https://www.omg.org/news/releases/pr2025/07-21-25.htm)[github](https://github.com/Systems-Modeling/SysML-v2-Release)

In robotics and automation, SysML v2 is used to model cell and fleet structure, interfaces, behavior, safety requirements, and verification. The result is a machine-readable model rather than a set of loose diagrams.

**Key Points**

- SysML v2 provides complementary textual and graphical representations of the same underlying model. [Object Management Group](https://www.omg.org/news/releases/pr2025/07-21-25.htm)
- SysML v2 is defined on its own KerML foundation with a formal semantic basis. It is **not** a UML profile the way SysML v1 was. [Unverified: confirm against the KerML and SysML specification introductions.]
- The Systems Modeling API lets SysML v2 models interoperate with other models and tools. [Yahoo Finance](https://finance.yahoo.com/news/object-management-group-approves-final-160200028.html)
- The textual notation can be stored directly in git-based version control and integrated with DevOps pipelines. [Object Management Group](https://www.omg.org/news/releases/pr2025/07-21-25.htm)

---

### Language Architecture

SysML v2 is layered. Each layer reuses the one beneath it.

```mermaid
flowchart TB
    K[KerML: kernel semantics, syntax, and base libraries] --> S[SysML v2: systems modeling language and systems library]
    S --> D[Domain libraries and profiles: quantities, units, ISQ, SI, custom robotics library]
    D --> M[User models: cell, robot, fleet, safety, requirements]
    M --> T[Textual notation]
    M --> G[Graphical notation and views]
    M --> A[Systems Modeling API and Services]
```

| Layer | Role |
| --- | --- |
| KerML | Foundational constructs (classifiers, features, types, relationships, behaviors) and formal semantics |
| SysML v2 | Systems-engineering vocabulary (parts, ports, actions, states, requirements, views) built from KerML |
| Standard libraries | Scalar values, quantities and units (ISQ and SI), and base definitions that users specialize |
| User models | Project-specific packages that import and specialize library elements |

---

### Core Concept: Definition and Usage

The central modeling pattern is the separation of **definitions** (reusable types) from **usages** (uses of those types in a particular context).

| Concept | Definition Keyword | Usage Keyword | Meaning |
| --- | --- | --- | --- |
| Structure | `part def` | `part` | A physical or logical component |
| Data | `attribute def` | `attribute` | A value or property |
| Items | `item def` | `item` | Things that flow or are stored |
| Interaction point | `port def` | `port` | A typed interaction point |
| Interface | `interface def` | `interface` | A typed connection between ports |
| Behavior | `action def` | `action` | Activities and functions |
| States | `state def` | `state` | Modes and transitions |
| Requirements | `requirement def` | `requirement` | Stated needs |
| Constraints | `constraint def` | `constraint` | Boolean conditions |
| Calculations | `calc def` | `calc` | Value-returning computations |

**Example:** `part def RobotArm` is the reusable type. `part arm : RobotArm` inside a work cell is one use of it in that cell's context. A second cell can use the same definition with different values.

Key relationship operators in the textual notation:

| Symbol | Meaning |
| --- | --- |
| `:` | Typing (a usage is typed by a definition) |
| `:>` | Specialization (definitions) or subsetting (usages) |
| `:>>` | Redefinition (override an inherited feature) |
| `::` | Qualified name separator |
| `~` | Conjugate (reverses port directions) |

---

### Structure Modeling

The following excerpt defines a small palletizing cell. It is a teaching sketch. Library element names (`ISQ`, `SI`, `DurationValue`, `MassValue`) should be checked against the library version of your tool. [Unverified: exact library names vary by release.]

```sysml
package PalletizingCellModel {
    private import ScalarValues::*;
    private import ISQ::*;
    private import SI::*;

    metadata def SafetyRelated;

    // ---- Data ----
    attribute def JointCommand {
        attribute positions : Real[6];   // radians
    }
    attribute def EStopSignal;

    // ---- Ports ----
    port def JointCommandPort {
        out attribute cmd : JointCommand;
    }
    port def EStopPort {
        in attribute signal : EStopSignal;
    }
    port def StoPort {
        out attribute stoActive : Boolean;
    }

    // ---- Interface ----
    interface def JointCommandLink {
        end plannerEnd : JointCommandPort;
        end controllerEnd : ~JointCommandPort;
    }

    // ---- Parts ----
    part def TaskPlanner {
        port cmdOut : JointCommandPort;
    }
    part def MotionController {
        port cmdIn : ~JointCommandPort;
        port stoIn : ~StoPort;
    }
    part def SafetyController {
        attribute reactionTime : DurationValue;
        port estopIn : EStopPort;
        port stoOut : StoPort;
    }
    part def RobotArm {
        attribute payloadCapacity : MassValue;
    }

    part def PalletizingCell {
        part planner : TaskPlanner;
        part controller : MotionController;
        #SafetyRelated part safety : SafetyController;
        part arm : RobotArm;

        interface : JointCommandLink
            connect planner.cmdOut to controller.cmdIn;
        connect safety.stoOut to controller.stoIn;
    }
}
```

**Key Points**

- Conjugation (`~JointCommandPort`) lets one port definition serve both ends of an interface. Directions are reversed automatically.
- `#SafetyRelated` applies user-defined metadata as a prefix. Views can later filter on it.
- Attributes on definitions are inherited by every usage and can be redefined per usage with `:>>`.

The diagram below shows the same structure graphically.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" font-family="sans-serif" font-size="13">
<title>PalletizingCell Interconnection View (svg_diagram)</title>
<text x="320" y="22" text-anchor="middle" font-weight="bold">PalletizingCell Interconnection View (svg_diagram)</text>
<rect x="20" y="40" width="600" height="240" fill="none" stroke="#495057" stroke-width="2" />
<text x="34" y="60" font-style="italic">part cell : PalletizingCell</text>
<rect x="50" y="90" width="140" height="60" fill="#e8f0fe" stroke="#3b5bdb" />
<text x="120" y="115" text-anchor="middle" font-weight="bold">planner</text>
<text x="120" y="133" text-anchor="middle">TaskPlanner</text>
<rect x="250" y="90" width="150" height="60" fill="#fff4e6" stroke="#f08c00" />
<text x="325" y="115" text-anchor="middle" font-weight="bold">controller</text>
<text x="325" y="133" text-anchor="middle">MotionController</text>
<rect x="450" y="90" width="140" height="60" fill="#f3f0ff" stroke="#7048e8" />
<text x="520" y="115" text-anchor="middle" font-weight="bold">arm</text>
<text x="520" y="133" text-anchor="middle">RobotArm</text>
<rect x="250" y="200" width="150" height="60" fill="#ffe3e3" stroke="#e03131" />
<text x="325" y="225" text-anchor="middle" font-weight="bold">safety</text>
<text x="325" y="243" text-anchor="middle">SafetyController</text>
<line x1="190" y1="120" x2="250" y2="120" stroke="#000" stroke-width="2" />
<text x="220" y="112" text-anchor="middle" font-size="11">cmd</text>
<line x1="325" y1="150" x2="325" y2="200" stroke="#000" stroke-width="2" />
<text x="365" y="180" text-anchor="middle" font-size="11">stoActive</text>
<line x1="400" y1="120" x2="450" y2="120" stroke="#000" stroke-width="2" stroke-dasharray="5,3" />
<text x="425" y="112" text-anchor="middle" font-size="11">drive</text>
<text x="320" y="292" text-anchor="middle" font-style="italic" font-size="11">Dashed line: illustrative physical connection, not modeled in the excerpt</text>
</svg>

---

### Behavior Modeling

#### Actions

Actions describe functions and sequencing. Successions (`first ... then ...`) define order, and `start` and `done` are built-in control nodes.

```sysml
package CellBehavior {
    private import ScalarValues::*;

    attribute def Pose { attribute values : Real[6]; }

    action def MoveTo { in target : Pose; }
    action def Grasp;
    action def Release;

    action def PickAndPlace {
        in pickPose : Pose;
        in placePose : Pose;

        action approach : MoveTo { in target = pickPose; }
        action grasp    : Grasp;
        action transfer : MoveTo { in target = placePose; }
        action release  : Release;

        first start;
        then approach;
        then grasp;
        then transfer;
        then release;
        then done;
    }
}
```

Control constructs include `fork`, `join`, `decide`, and `merge` for parallel and conditional flow.

#### States

State models capture operating modes and transitions.

```sysml
package CellModes {
    attribute def StartCommand;
    attribute def FaultSignal;
    attribute def ResetCommand;

    state def CellMode {
        entry; then idle;

        state idle;
        state running;
        state faulted;

        transition idleToRunning
            first idle accept StartCommand then running;
        transition runningToFaulted
            first running accept FaultSignal then faulted;
        transition faultedToIdle
            first faulted accept ResetCommand then idle;
    }
}
```

**Behavior Notes:** Exact transition-syntax details (for example, guards and effects) can differ between tool releases. Validate models in the tool you use.

---

### Requirements, Constraints, and Verification

Requirements are first-class model elements. They can be typed, parameterized, related to design elements, and checked against calculated values.

```sysml
package CellRequirements {
    private import ISQ::*;
    private import SI::*;
    private import PalletizingCellModel::*;

    calc def StopTimeBudget {
        in tSense   : DurationValue;
        in tLogic   : DurationValue;
        in tActuate : DurationValue;
        in tBrake   : DurationValue;
        return total : DurationValue = tSense + tLogic + tActuate + tBrake;
    }

    requirement def <'REQ-SAF-01'> StopTimeRequirement {
        doc /* The cell shall reach a safe stop within the allowed stopping time
               after an emergency-stop event. */
        subject cell : PalletizingCell;
        attribute maxStopTime    : DurationValue;
        attribute actualStopTime : DurationValue;
        require constraint { actualStopTime <= maxStopTime }
    }

    requirement stopReq : StopTimeRequirement {
        attribute :>> maxStopTime = 0.25 [s];   // illustrative value
    }

    part palletizingCell : PalletizingCell;
    satisfy stopReq by palletizingCell;
}
```

The underlying constraint is the timing budget:

$$t_{stop} = t_{sense} + t_{logic} + t_{actuate} + t_{brake} \le t_{max}$$

**Example (numeric illustration):** With $t_{sense} = 0.02\,\text{s}$, $t_{logic} = 0.02\,\text{s}$, $t_{actuate} = 0.03\,\text{s}$, and $t_{brake} = 0.12\,\text{s}$, the total is $t_{stop} = 0.19\,\text{s}$. That satisfies an illustrative $t_{max} = 0.25\,\text{s}$ with $0.06\,\text{s}$ margin. These numbers are invented for teaching. Real limits come from the risk assessment and applicable safety standards.

Verification is modeled with verification cases that name the requirements they verify:

```sysml
verification def StopTimeTest {
    subject cell : PalletizingCell;
    objective {
        verify CellRequirements::stopReq;
    }
}
```

[Unverified: the exact `verification` and `objective` syntax should be checked against the specification's verification-case examples for your release.]

---

### Views, Viewpoints, and Metadata

SysML v2 supports selecting and rendering subsets of a model as **views**, governed by **viewpoints** that record stakeholder concerns.

| Element | Purpose |
| --- | --- |
| `view def` / `view` | Selects model content (`expose`, `filter`) and specifies rendering |
| `viewpoint def` / `viewpoint` | Records the stakeholder concerns a view addresses |
| `metadata def` | User-defined annotations for filtering, tagging, and tool semantics |
| `rendering` | Chooses how the selected elements are drawn (tree, interconnection, and others) |

```sysml
view safetyView {
    expose PalletizingCellModel::**;
    filter @SafetyRelated;
}
```

This view selects only elements tagged `SafetyRelated`.

---

### Graphical Notation

The graphical notation renders the same model as diagrams. Common view types include:

| View | Shows |
| --- | --- |
| General view | Definitions and relationships (similar to a class or block diagram) |
| Interconnection view | Parts, ports, and connections in context |
| Action flow view | Action sequencing and control flow |
| State transition view | States and transitions |
| Sequence view | Message exchange over time |
| Tabular and tree views | Requirement tables, part hierarchies, and browsing |

Because the textual and graphical forms describe one model, editing either form changes the same underlying elements. Diagram layout information is tool-dependent. [Inference: whether layout is portable between tools depends on whether both implement the same diagram-interchange conventions.]

---

### Model Libraries and Units

The standard release includes normative libraries for KerML and SysML. The release ships them as textual notation, as KerML Project Archive (KPAR) files, and as Eclipse XMI files. The Eclipse XMI files are noted as not being a fully normative OMG XMI representation. [github](https://github.com/Systems-Modeling/SysML-v2-Release)[GitHub](https://github.com/systems-modeling/sysml-v2-release)

Quantity modeling uses the quantities and units libraries (ISQ and SI), so values carry units:

```sysml
attribute :>> payloadCapacity = 20 [kg];
attribute :>> maxStopTime = 0.25 [s];
```

---

### The Systems Modeling API and Services

Models can be stored, queried, and exchanged programmatically through the standard API.

| Aspect | Description |
| --- | --- |
| Style | REST-style service with OpenAPI documentation for the reference implementation |
| Concepts | Projects, branches, commits, and model elements, similar to version control |
| Use | Tool integration, traceability to other lifecycle tools, automation, and reporting |

Community resources include a pilot implementation of the API services, Java and Python API clients, and a Jupyter-based API cookbook. [github](https://github.com/daltskin/SysML-v2-Resources)

A generic Python sketch of the idea (schematic only; endpoint paths and payload shapes must be verified against the OpenAPI documentation of your server):

```python
import requests

BASE = "https://sysml-server.example.com"   # placeholder server

def list_projects():
    r = requests.get(f"{BASE}/projects", timeout=10)
    r.raise_for_status()
    return r.json()

for p in list_projects():
    print(p.get("name"), p.get("@id"))
```

[Unverified: the `/projects` path reflects common usage of the pilot implementation. Verify against your server's OpenAPI description.]

---

### Tooling Landscape

Community-curated lists mention a free VS Code extension for SysML v2 textual editing, a Python API for model processing and code generation, an official OMG tools directory, and commercial modelers that support both SysML v1 and v2. Support levels and feature completeness vary by vendor and version, so check current tool documentation before committing to a toolchain. [github](https://github.com/daltskin/SysML-v2-Resources)

| Capability | Typical Options |
| --- | --- |
| Textual editing and validation | VS Code-based editors, Eclipse-based pilot tooling |
| Graphical modeling | Commercial MBSE tools |
| Notebook exploration | Jupyter-based pilot kernel |
| Automation | Python and Java clients, tool-specific automation APIs |
| Parsing | ANTLR-based grammars for the textual notation |

---

### Model Management with Git

OMG highlights that the textual notation enables git-based version control and agile, DevOps-style integration. A typical repository layout: [Object Management Group](https://www.omg.org/news/releases/pr2025/07-21-25.htm)

```plaintext
robot-cell-model/
├── README.md
├── model/
│   ├── structure/
│   │   └── PalletizingCellModel.sysml
│   ├── behavior/
│   │   ├── CellBehavior.sysml
│   │   └── CellModes.sysml
│   └── requirements/
│       └── CellRequirements.sysml
├── libraries/
│   └── RoboticsLibrary.sysml
└── ci/
    └── validate-model.yml
```

```mermaid
flowchart LR
    A[Edit .sysml files] --> B[Commit and pull request]
    B --> C[CI: parse and validate model]
    C --> D[CI: run rule checks and requirement coverage]
    D --> E[Review and merge]
    E --> F[Publish reports, views, and API-hosted model]
```

**Practices**

- Use one package per file or per cohesive concern.
- Run parse and validation checks in continuous integration.
- Automate consistency rules, for example "every requirement is satisfied by at least one part and verified by at least one case."
- Use pull-request review for model changes as for code.

---

### Modeling Workflow for a Robotics System

1. **Frame the context.** Model the system, environment, and external actors.
2. **Capture requirements.** Create requirement definitions with measurable constraints and short identifiers.
3. **Define structure.** Create part, port, and interface definitions for the main components.
4. **Define behavior.** Model function sequences with actions and operating modes with states.
5. **Allocate.** Relate functions and requirements to structural elements (`perform`, `satisfy`, and allocation constructs).
6. **Quantify.** Attach units and calculations for budgets such as timing, mass, and power.
7. **Create views.** Define viewpoints and views per stakeholder group.
8. **Verify.** Model verification cases and link them to requirements.
9. **Automate.** Check the model in CI and export reports through the API.

---

### Migrating and Coexisting with SysML v1

| Topic | Guidance |
| --- | --- |
| Conceptual mapping | Blocks map broadly to part definitions, and ports and connectors map to ports and connections or interfaces |
| Migration | Tool-assisted transformation is available in some tools. Manual review is still needed |
| Coexistence | Organizations commonly run v1 and v2 side by side during transition [Inference: based on the fact that commercial tools advertise support for both] |

Do not assume one-to-one fidelity. Semantics and structure differ, so migrated models need review.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Modeling everything as definitions | No context-specific values or structure | Create usages in a top-level context part |
| Overusing redefinition (`:>>`) | Confusing inheritance chains | Prefer clear specialization hierarchies |
| Unitless attributes | Ambiguous budgets | Use quantity and unit libraries |
| Requirements as text only | No automated coverage checks | Add constraints and `satisfy` and `verify` relationships |
| Diagram-only editing habits | Diffs and reviews are difficult | Keep the textual model as the reviewed source |
| Assuming tool parity | Portability surprises | Test models across the target toolchain |
| Copying v1 patterns directly | Missed v2 capabilities | Learn the definition-and-usage pattern first |

---

### Caveats

- SysML v2 tooling and libraries continue to evolve. Syntax details in this material reflect common usage and may differ in specific releases or tools.
- Examples are teaching sketches, not production models, and numeric values are illustrative.
- Safety-related modeling supports, but does not replace, hazard analysis, safety standards, and formal certification processes.
- Verify normative statements against the OMG specification documents before citing them.

---

### Conclusion

SysML v2 offers a single semantic model with textual and graphical notations, a definition-and-usage pattern for reuse, first-class requirements and constraints with units, and a standard API for integration. For robotics and automation, this allows structure, behavior, safety timing budgets, and verification evidence to be expressed in one model that can be version-controlled, checked in CI, and exchanged between tools.

**Next Steps**

- Model a small cell in a textual editor and validate it.
- Add a requirement with a quantified constraint and satisfy it from a part.
- Connect a CI job that parses the model on every commit.

### Related Topics

- Kernel Modeling Language (KerML)
- SysML v2 Textual Notation Grammar
- SysML v2 Standard Libraries (ISQ, SI, Quantities)
- Systems Modeling API and Services
- Requirements Modeling and Verification Cases
- Views, Viewpoints, and Metadata in SysML v2
- SysML v1 to v2 Migration
- Model-Based Systems Engineering Toolchains
- Digital Thread and Model Version Control