## Model Based Systems Engineering Overview


Model-Based Systems Engineering (MBSE) is the formalized application of modeling to support system requirements, design, analysis, verification, and validation activities, beginning in the conceptual design phase and continuing throughout development and later lifecycle phases. The INCOSE Systems Engineering Vision 2020 defined it in these terms. Instead of treating documents as the primary artifacts, MBSE treats an integrated, queryable **system model** as the authoritative source of truth, and generates views, documents, and analyses from it. In robotics and automation, MBSE addresses the coupling between mechanical, electrical, software, control, and AI/ML elements, along with safety, human interaction, and operating-environment constraints. Principal references include ISO/IEC/IEEE 15288 (system life cycle processes), ISO/IEC/IEEE 42010 (architecture description), the OMG SysML v1.x and SysML v2 specifications, the OMG UML specification, the INCOSE Systems Engineering Handbook, and the INCOSE SE Vision 2035.

### Motivation and Objectives

**Key Points**

- **Consistency**: A single model reduces contradictions among independently edited documents, because views are projections of shared model elements.
- **Traceability**: Requirements, functions, logical and physical components, interfaces, and verification cases are linked as first-class relationships.
- **Early analysis**: Executable or analyzable models allow trade studies, performance estimates, and behavioral checks before hardware exists.
- **Communication**: Standardized notation gives multidisciplinary teams and stakeholders a shared vocabulary.
- **Change impact analysis**: Relationships in the model can be queried to find what a change affects.
- **Reuse**: Parameterized blocks, libraries, and product-line modeling support variants and reuse of proven architecture patterns.
- **Complexity management**: Abstraction, decomposition, and multiple viewpoints help teams reason about systems too large to hold in mind.

Reported benefits (fewer integration defects, faster change analysis, reduced rework) vary considerably by organization and are dependent on modeling discipline, tooling, and the maturity of adoption. [Unverified] Quantified productivity gains in published case studies are not consistently reproducible across domains.

### Document-Based versus Model-Based Practice

| Aspect | Document-Based SE | Model-Based SE |
| --- | --- | --- |
| Primary artifact | Text documents, spreadsheets, drawings | Integrated system model |
| Information storage | Prose, distributed across files | Structured elements and relationships in a repository |
| Consistency | Manual review | Enforced by model structure and automated checks |
| Traceability | Matrices maintained by hand | Native relationships, queryable |
| Views | Written separately | Generated from the model |
| Analysis | Separate tools with manual data transfer | Linked or integrated analysis and simulation |
| Change impact | Manual search | Model queries and dependency navigation |
| Review | Document walk-throughs | Model reviews, automated rule checks, generated reports |

MBSE does not eliminate documents. It changes them from authored sources into **generated outputs** of the model, produced for reviews, contracts, and regulators.

### The Three Pillars: Language, Method, Tool

MBSE practice rests on three interdependent elements.

```mermaid
flowchart TD
    MBSE[MBSE Practice] --> LANG[Modeling Language<br/>SysML, UML, AADL, Modelica]
    MBSE --> METH[Method and Process<br/>Modeling approach, viewpoints, conventions]
    MBSE --> TOOL[Tools and Infrastructure<br/>Modeling tools, repositories, integrations]
    LANG --> OUT[Consistent, analyzable system model]
    METH --> OUT
    TOOL --> OUT
    OUT --> PRODUCTS[Generated views, documents, analyses, code and configuration artifacts]
```

- **Language**: Defines syntax and semantics for expressing the model (SysML, UML, AADL, Modelica, and others).
- **Method**: Defines what to model, in what order, at what level of abstraction, and with what conventions. Examples include INCOSE-recognized methods such as OOSEM (Object-Oriented Systems Engineering Method), Harmony-SE, MagicGrid, ARCADIA/Capella, and JPL's State Analysis.
- **Tool**: Provides authoring, repositories, validation, simulation, and integration with other engineering tools. A modeling language alone, without a method, tends to produce inconsistent and hard-to-use models.

### Modeling Languages

| Language | Primary Use | Notes |
| --- | --- | --- |
| SysML v1.x | General systems modeling | UML profile with requirements, parametric, and block diagrams; widely deployed |
| SysML v2 | Next-generation systems modeling | Defined by its own metamodel (KerML foundation), with textual and graphical notations and a standardized API; adoption is still growing |
| UML | Software-centric design | Basis for SysML v1; used for detailed software design |
| AADL | Embedded, real-time architectures | Analysis of latency, scheduling, and safety properties |
| Modelica | Multi-physics, acausal simulation | Equation-based modeling of mechanical, electrical, thermal, and control dynamics |
| Simulink/Stateflow | Control and signal-processing design | Widely used for controller design and code generation |
| BPMN | Business and operational processes | Used for workflow and process automation contexts |
| IEC 61131-3 / IEC 61499 | PLC and distributed automation programming | Implementation-level automation languages |

#### SysML v1.x Diagram Taxonomy

SysML v1.x defines nine diagram types organized into structure, behavior, requirements, and parametrics.

| Category | Diagram | Purpose |
| --- | --- | --- |
| Structure | Block Definition Diagram (BDD) | System hierarchy, block types, relationships |
| Structure | Internal Block Diagram (IBD) | Parts, ports, and connectors inside a block |
| Structure | Package Diagram | Model organization |
| Behavior | Activity Diagram | Flow of actions, inputs, and outputs |
| Behavior | Sequence Diagram | Time-ordered interactions between parts |
| Behavior | State Machine Diagram | Modes and state transitions |
| Behavior | Use Case Diagram | Actors and system-level goals |
| Cross-cutting | Requirement Diagram | Requirements and their relationships |
| Cross-cutting | Parametric Diagram | Constraint equations linking properties |

SysML v2 restructures the language around a formal semantic foundation, supports textual notation alongside graphical views, and defines a standard API for tool interoperability. Model definitions in v2 use concepts such as `part def`, `port def`, `action def`, and `requirement def`. Because SysML v2 is comparatively recent, tool support and organizational practices continue to evolve. [Inference] Migration effort from v1.x models depends on tool-provided transformation capability and model complexity.

### The MBSE Model Structure: Four Pillars of SysML Modeling

A common organizing principle, often called the **four pillars** of SysML, structures the model into complementary aspects.

| Pillar | Content | Robotics Example |
| --- | --- | --- |
| Requirements | Stakeholder needs, system and derived requirements | "Cell shall palletize 12 cases per minute" |
| Structure | Blocks, parts, ports, interfaces | Robot arm, gripper, vision module, safety controller, and their interfaces |
| Behavior | Activities, states, interactions | Pick sequence, mode logic (auto, manual, e-stop), fault handling |
| Parametrics | Constraint equations and analysis links | Cycle-time model, payload-torque relationship, reliability calculation |

### Layered Model Architecture and Abstraction Levels

MBSE methods typically organize the model by abstraction level, with traceability between layers.

```mermaid
flowchart TD
    A[Operational Analysis<br/>Stakeholders, missions, scenarios] --> B[System Analysis<br/>System boundary, functions, black-box requirements]
    B --> C[Logical Architecture<br/>Logical components, functional allocation]
    C --> D[Physical Architecture<br/>Implementation components, interfaces, deployment]
    D --> E[Detailed Design and Implementation<br/>Mechanical, electrical, software, ML artifacts]
    E -.->|Verification evidence| D
    D -.->|Trace and feedback| C
    C -.->|Trace and feedback| B
    B -.->|Trace and feedback| A
```

This layering is used explicitly in ARCADIA/Capella (Operational, System, Logical, and Physical architectures) and in comparable form in OOSEM and other methods. Layer names and boundaries differ between methods.

### Illustration

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" width="700" height="380" font-family="sans-serif" font-size="12">
<title>MBSE Central Model and Connected Views (svg_diagram)</title>
<text x="350" y="22" text-anchor="middle" font-size="15" font-weight="bold">MBSE Central Model and Connected Views (svg_diagram)</text>
<rect x="250" y="150" width="200" height="80" rx="10" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="350" y="185" text-anchor="middle" font-weight="bold">Integrated System Model</text>
<text x="350" y="205" text-anchor="middle">(single source of truth)</text>
<rect x="40" y="50" width="150" height="50" rx="6" fill="#f0fdf4" stroke="#166534" />
<text x="115" y="80" text-anchor="middle">Requirements</text>
<rect x="510" y="50" width="150" height="50" rx="6" fill="#f0fdf4" stroke="#166534" />
<text x="585" y="80" text-anchor="middle">Architecture Views</text>
<rect x="40" y="280" width="150" height="50" rx="6" fill="#fefce8" stroke="#854d0e" />
<text x="115" y="310" text-anchor="middle">Simulation and Analysis</text>
<rect x="510" y="280" width="150" height="50" rx="6" fill="#fefce8" stroke="#854d0e" />
<text x="585" y="310" text-anchor="middle">Verification and Test</text>
<rect x="270" y="48" width="160" height="50" rx="6" fill="#fdf2f8" stroke="#9d174d" />
<text x="350" y="78" text-anchor="middle">Generated Documents</text>
<rect x="270" y="290" width="160" height="50" rx="6" fill="#fdf2f8" stroke="#9d174d" />
<text x="350" y="320" text-anchor="middle">Code and Config Artifacts</text>
<line x1="190" y1="90" x2="250" y2="165" stroke="#374151" stroke-width="1.5" />
<line x1="510" y1="90" x2="450" y2="165" stroke="#374151" stroke-width="1.5" />
<line x1="190" y1="290" x2="250" y2="215" stroke="#374151" stroke-width="1.5" />
<line x1="510" y1="290" x2="450" y2="215" stroke="#374151" stroke-width="1.5" />
<line x1="350" y1="98" x2="350" y2="150" stroke="#374151" stroke-width="1.5" />
<line x1="350" y1="230" x2="350" y2="290" stroke="#374151" stroke-width="1.5" />
</svg>

### Core Modeling Elements and Relationships

**Key Points**

- **Block** (v1) / **part definition** (v2): A modular unit of system structure representing hardware, software, data, people, or facilities.
- **Part / usage**: An occurrence of a block within a context (e.g., "left gripper" as a usage of `Gripper`).
- **Port and interface**: Interaction points with defined item flows, protocols, and physical exchange (signals, energy, material, data).
- **Connector**: Links between ports or parts within a composite structure.
- **Value property and units**: Typed, unit-aware attributes (mass, payload, latency), enabling analysis and unit checking.
- **Requirement**: A uniquely identified statement with text, rationale, and relationships (derive, satisfy, verify, refine, trace).
- **Allocation**: A mapping of functions to structure, or logical components to physical components.
- **Constraint block / constraint**: A mathematical relation among value properties, used in parametric analysis.
- **Test case / verification**: An element linked to requirements it verifies, and optionally to result data.

| Relationship | Meaning |
| --- | --- |
| Satisfy | A design element meets a requirement |
| Verify | A test case or analysis confirms a requirement |
| Derive | A requirement is derived from another |
| Refine | A model element elaborates a requirement |
| Allocate | A behavior or logical element is assigned to a structural element |
| Trace | A general dependency link |

### Example: Textual Model of a Robotic Palletizing Cell

**Example**

The snippet below expresses a simplified subset of a palletizing cell in SysML v2 textual notation. It illustrates structure, requirements, and satisfaction relationships. Syntax details depend on the SysML v2 release and tooling, so the snippet should be validated in the target environment. [Unverified] Exact keyword and library usage may differ between pilot implementation releases and the final tool support.

```sysml
package PalletizingCell {
    import ISQ::*;
    import SI::*;

    requirement def ThroughputReq {
        doc /* The cell shall palletize at least 12 cases per minute. */
        attribute minRate : Real;
    }

    requirement def SafetyStopReq {
        doc /* The cell shall reach a safe stop within 500 ms of a protective stop command. */
        attribute maxStopTime : TimeValue;
    }

    part def RobotArm {
        attribute payload : MassValue;
        attribute cycleTime : TimeValue;
        port powerIn;
        port controlIn;
    }

    part def SafetyController {
        attribute reactionTime : TimeValue;
        port safetyOut;
    }

    part def PalletizingCell {
        part arm : RobotArm;
        part safety : SafetyController;

        connect safety.safetyOut to arm.controlIn;
    }

    part cell : PalletizingCell;

    requirement throughput : ThroughputReq {
        attribute redefines minRate = 12.0;
    }

    satisfy throughput by cell;
}
```

**Output**

This is a model definition rather than an executable program, so it produces no console output. A compliant tool would parse and validate the model, render structure views (for example, a part tree with `arm` and `safety` inside `cell`), and list the `satisfy` relationship between `throughput` and `cell` in a traceability report.

### Example: Parametric Analysis Linked to a Requirement

**Example**

Parametric models tie a requirement to calculable properties. The Python sketch below mimics the kind of check a parametric constraint performs: a simple stopping-time budget for a safety function compared against a requirement threshold.

```python
from dataclasses import dataclass

@dataclass
class StopChain:
    sensor_response_ms: float
    controller_reaction_ms: float
    drive_brake_ms: float
    margin_ms: float

    def total_ms(self) -> float:
        return (self.sensor_response_ms
                + self.controller_reaction_ms
                + self.drive_brake_ms)

def verify(chain: StopChain, requirement_ms: float):
    total = chain.total_ms()
    ok = (total + chain.margin_ms) <= requirement_ms
    return total, ok

chain = StopChain(sensor_response_ms=80.0,
                  controller_reaction_ms=40.0,
                  drive_brake_ms=250.0,
                  margin_ms=50.0)

total, ok = verify(chain, requirement_ms=500.0)
print(f"Stop chain total: {total:.0f} ms")
print(f"Requirement met with margin: {ok}")
```

**Output**



```
Stop chain total: 370 ms
Requirement met with margin: True
```

In an MBSE tool, the same relationship would be expressed as a constraint block bound to model properties, so changing `drive_brake_ms` on the brake component would automatically re-evaluate the requirement. The values above are illustrative and do not represent any specific product.

### MBSE Methods and Frameworks

| Method / Framework | Characteristics |
| --- | --- |
| OOSEM | INCOSE-recognized, object-oriented, SysML-based; emphasizes requirements-to-design flow |
| ARCADIA / Capella | Layered architecture method with open-source Capella tool; strong support for functional and physical allocation |
| MagicGrid | Grid-structured framework organizing viewpoints by problem, solution, and implementation domains |
| Harmony-SE | Model-driven process with emphasis on requirements analysis and executable verification |
| State Analysis (JPL) | State-centered approach for control and mission systems |
| DoDAF / UAF | Enterprise architecture frameworks for system-of-systems; UAF is OMG's Unified Architecture Framework |
| MBSE Grid and similar | Matrix-based aids that structure what to model at each stage |

Method choice depends on domain, contractual environment, team experience, and tool availability.

### Tooling Landscape

| Category | Examples of Tool Types |
| --- | --- |
| SysML/UML modeling environments | Commercial and open-source modeling tools, including Capella for ARCADIA |
| Model repositories and collaboration | Server-based repositories with versioning, branching, and access control |
| Simulation and analysis | Modelica environments, Simulink, discrete-event simulators, co-simulation platforms |
| Requirements management | Tools integrated or linked with the system model |
| Product lifecycle management (PLM) | Tools linking the model to BOM and mechanical/electrical CAD data |
| Robotics simulators | Physics-based simulators (Gazebo, Isaac Sim, Webots) used for validation and digital twin work |
| Interoperability standards | FMI/FMU (Functional Mock-up Interface), OSLC (Open Services for Lifecycle Collaboration), SysML v2 API, XMI, STEP AP233/AP242, ReqIF |

Specific product availability and licensing terms change over time and should be verified with vendors.

### Integration with Simulation and the Digital Thread

MBSE gains its greatest value when the system model connects to analysis and engineering tools.

- **Co-simulation via FMI**: Subsystem models (mechanical dynamics, motor drives, controllers, perception) are exported as Functional Mock-up Units and coupled in a co-simulation master to evaluate system-level behavior.
- **Model-in-the-loop (MIL), software-in-the-loop (SIL), processor-in-the-loop (PIL), hardware-in-the-loop (HIL)**: Progressive substitution of models with real code and hardware to validate behavior, aligned with the verification strategy in the model.
- **Digital twin**: A synchronized virtual representation of a physical asset used for monitoring, prediction, and what-if analysis; MBSE provides the architectural context and interface definitions that keep the twin consistent with the system design.
- **Digital thread**: A connected data flow linking requirements, design, manufacturing, test, and operation so changes and evidence can be traced across the lifecycle. [Unverified] Real-world digital thread completeness depends on tool interoperability and organizational data governance.
- **Code and configuration generation**: Some workflows generate interface definitions (for example, message schemas or ROS interface files) or controller code from model elements; the degree of automation and the need for generated-code verification depend on the toolchain.

```mermaid
flowchart LR
    REQ[Requirements] --> SM[System Model]
    SM --> ARCH[Architecture and Interfaces]
    ARCH --> SIM[Co-simulation<br/>FMI, Modelica, Simulink]
    SIM --> VERIF[Verification Evidence<br/>MIL, SIL, HIL]
    VERIF --> SM
    ARCH --> CAD[MCAD and ECAD Integration]
    ARCH --> SW[Software and Interface Generation]
    SM --> DOCS[Generated Reviews and Reports]
    OPS[Operational Data and Digital Twin] --> SM
```

### MBSE in Robotics and Automation

- **Mechatronic integration**: The system model coordinates mechanical, electrical, and software design, allocating functions and defining interfaces early to reduce late integration surprises.
- **Modes and behavior**: State machine and activity models capture operating modes (initialization, teach, automatic, collaborative, degraded, e-stop) and transitions, which are common sources of defects.
- **Safety integration**: Hazards, safety functions, and required performance levels can be modeled and linked to safety requirements, design elements, and verification evidence, supporting a safety case. Model-based hazard analysis approaches such as STPA can be captured within the model.
- **Software architecture**: Component and interface models can map to middleware such as ROS 2 nodes, topics, services, and actions, and to DDS quality-of-service policies.
- **Fleet and variant management**: Product-line and variant modeling captures options such as payloads, grippers, and regional safety configurations.
- **AI/ML components**: Models can represent ML components as blocks with defined inputs, outputs, operating domain, performance requirements, and training data provenance, though standard practice for representing learned behavior is still developing. [Inference] Expressing uncertainty and operational design domain limits of ML components in SysML often requires project-specific conventions.
- **Human-robot interaction**: Actor and interaction models describe operator tasks, collaboration zones, and interface behaviors.
- **Systems of systems**: Warehouse or factory contexts with multiple robots, conveyors, and enterprise software use UAF-style viewpoints or SysML context models to define interfaces and dependencies.

### Adoption Process and Model Governance

**Key Points**

- **Define modeling objectives first**: State the questions the model must answer (trace requirements, evaluate trade-offs, generate interface documents), and model only what supports them.
- **Write a modeling plan**: Specify method, viewpoints, naming conventions, abstraction levels, profiles, libraries, and quality rules.
- **Establish model architecture**: Partition the model into packages or subsystem-owned modules, with clear ownership and dependencies.
- **Manage the model as a configuration item**: Baseline model states, control changes through the change control process, and version the repository.
- **Automate quality checks**: Use validation rules (naming, completeness, orphan requirements, unallocated functions, unit consistency) in continuous integration.
- **Train and support**: Ensure practitioners understand both the language and the method; provide modeling guides and reviews.
- **Pilot before scaling**: Apply MBSE to a bounded subsystem or program, learn, and refine practice before broad rollout.
- **Define model-based reviews**: Use model views and queries in design reviews rather than static slide reproductions.

### Model Quality and Verification

Models require their own verification and validation.

- **Syntactic correctness**: Tool-level checking against the language rules.
- **Semantic and methodological compliance**: Conformance to modeling conventions and layer rules.
- **Completeness and consistency**: Checks such as every requirement having a satisfy and a verify relationship, every function allocated, every interface fully typed.
- **Fitness for purpose (validation)**: Confirmation that the model represents the intended system and supports the decisions it is used for.
- **Simulation model credibility**: Verification, validation, and accreditation of simulation models against test data, with documented limits of validity. Simulation results are only as reliable as the fidelity and validation of the underlying models.

### Common Pitfalls and Best Practices

**Common pitfalls**

- **Modeling without purpose**: Producing large, detailed models that do not answer any decision question.
- **Tool-first adoption**: Buying tooling before defining method, goals, and skills.
- **Diagrams as drawings**: Using modeling tools as drawing packages, without maintaining the underlying element relationships.
- **Uncontrolled model growth**: Excessive detail and inconsistent abstraction, making models slow and hard to navigate.
- **Isolated model**: A system model not connected to requirements tools, CAD, simulation, or configuration management loses currency and credibility.
- **No ownership or governance**: Multiple authors editing without conventions, resulting in inconsistent structure.
- **Ignoring stakeholders**: Models unreadable to non-modelers; failing to produce accessible views and reports.
- **Over-trusting the model**: Treating simulation or parametric outputs as validated truth without confirming fidelity and assumptions.
- **Underestimating cultural change**: MBSE changes roles, review practices, and contractual deliverables, and resistance can limit benefit.
- **Interoperability lock-in**: Proprietary formats and weak exchange capabilities hindering supplier collaboration.

**Best practices**

- Start with a clear scope and the specific engineering questions the model must answer.
- Choose language, method, and tools together, and document them in a modeling plan.
- Keep abstraction levels disciplined and traceable between layers.
- Model interfaces and requirements early, since they deliver much of the earliest value.
- Integrate the model with requirements management, simulation, PLM, and configuration management.
- Automate consistency checks and generate documents and reports from the model.
- Include safety and verification content in the model to maintain evidence traceability.
- Use open exchange standards (FMI, OSLC, ReqIF, SysML v2 API) to reduce lock-in.
- Invest in training, coaching, and reusable libraries and templates.
- Measure outcomes (change-impact analysis time, defect escape rates, review effort) to guide adoption.

**Conclusion**

Model-Based Systems Engineering replaces document-centric information with an integrated, queryable system model that connects requirements, architecture, behavior, analysis, and verification. Its effectiveness comes from combining a suitable modeling language, an explicit method, and well-integrated tools, all governed as configuration-controlled artifacts. For robotics and automation, MBSE helps coordinate mechatronic design, mode and safety logic, software architecture, and increasingly AI-enabled components, while supporting simulation, digital twins, and traceable evidence for certification. Realizing the benefits requires clear modeling purpose, disciplined abstraction, automated quality checks, interoperability with surrounding tools, and organizational support for the change in practice.

**Related Topics**

- SysML v1.x and SysML v2 language details, including the KerML foundation and the standard API
- ARCADIA and Capella methodology in depth
- OOSEM and other MBSE methods compared
- Requirements modeling and traceability in MBSE
- Interface modeling and Interface Control Documents in the model
- Functional Mock-up Interface (FMI) and co-simulation architectures
- Digital twin architecture and the digital thread
- Model-based safety analysis (STPA, model-based FTA and FMEA)
- Modeling ROS 2 architectures and DDS quality-of-service in SysML
- Product-line engineering and variant management in MBSE
- Unified Architecture Framework (UAF) and system-of-systems modeling
- Model governance, configuration management of models, and model quality metrics
- Model-based verification and validation, including MIL, SIL, and HIL testing
- Representing AI/ML components and operational design domains in system models