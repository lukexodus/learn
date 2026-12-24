## ISO/IEC/IEEE 15288 Process Framework


### Overview

ISO/IEC/IEEE 15288, *Systems and software engineering — System life cycle processes*, is the international standard that defines a common process framework for describing the life cycle of man-made systems. It provides a shared vocabulary and a set of processes that organizations can apply across acquisition, supply, development, production, operation, support, and retirement of a system. For robotics and automation, a "system" may be a mobile manipulator, an automated guided vehicle fleet, a robotic work cell, a surgical robot, or a full factory automation line, including hardware, software, people, procedures, facilities, and data.

The standard is **process-oriented, not method-oriented**. It states *what* outcomes processes must achieve and *what* activities and tasks support them, but it does not prescribe *how* (waterfall, V-model, agile, spiral) or *which* tools, document formats, or organizational structures to use. It also does not define a mandatory life cycle model; organizations tailor the processes to their own model.

The standard has been revised several times; the widely used editions are 2002, 2008, 2015, and 2023. The 2023 edition aligns the process descriptions with a purpose, outcomes, and activities and tasks structure and is harmonized with ISO/IEC/IEEE 12207 (software life cycle processes). Details of clause numbering and wording differ between editions, so consult the edition adopted by your organization or contract.

**Key Points**

- The framework defines **four process groups**: Agreement, Organizational Project-Enabling, Technical Management, and Technical Processes.
- Each process is specified by a **purpose**, **outcomes**, and **activities and tasks**.
- The standard applies to the system of interest and to its constituent system elements, recursively through the system structure.
- Processes can be applied concurrently, iteratively, and recursively at any life cycle stage.
- **Tailoring** is expected: the standard is adapted to project size, risk, criticality, and domain regulations.
- The standard is a foundation for conformance claims, process assessment (ISO/IEC 33000 series), and organizational process improvement.
- It complements, rather than replaces, domain standards such as ISO 10218 (industrial robot safety), ISO 13849 and IEC 61508 (functional safety), and ISO 26262 (automotive).

---

### Scope and Purpose

| Aspect | Description |
| --- | --- |
| Subject | Man-made systems configured with hardware, software, humans, processes, procedures, facilities, materials, and naturally occurring entities |
| Applicability | Whole systems, subsystems, and system elements; new development, modification, and reuse |
| Stakeholders | Acquirers, suppliers, developers, integrators, operators, maintainers, regulators |
| Intent | Provide common process vocabulary and structure for communication and agreement between parties |
| Not covered | Specific methods, tools, document templates, or organizational designs |

**Conformance** can be claimed in two forms in the standard's framework: full conformance to a stated set of processes (all outcomes achieved), or tailored conformance (with documented tailoring decisions and rationale). Claims should identify the edition of the standard and the processes covered.

---

### Core Concepts

#### System, System of Interest, and Enabling Systems

- **System of interest (SOI):** the system whose life cycle is being considered, for example an autonomous mobile robot (AMR).
- **System element:** a member of the SOI's structure that can be developed or acquired separately, such as a lidar unit, a motion-control board, or a navigation software stack.
- **Enabling system:** a system that supports the SOI during its life cycle but is not necessarily part of its operational environment, for example a test rig, a simulation environment, a production line, or a fleet-management back end.
- **Context and environment:** everything interacting with the SOI, including humans, other machines, infrastructure, and regulations.

#### Process, Outcome, Activity, Task

- **Process:** a set of interrelated activities that transform inputs into outputs to achieve a purpose.
- **Purpose:** the goal of the process.
- **Outcome:** an observable result of successful process performance (an artifact, a significant change of state, or satisfaction of a constraint).
- **Activity:** a set of cohesive tasks within a process.
- **Task:** a requirement, recommendation, or permissible action intended to contribute to outcome achievement.

#### Life Cycle Stages

The standard does not mandate stages but presents an *example* set that many organizations adopt or adapt:

| Stage | Purpose (paraphrased) |
| --- | --- |
| Concept | Identify stakeholder needs, explore concepts, propose viable solutions |
| Development | Define requirements, create a solution description, build, integrate, verify, and validate the system |
| Production | Produce, inspect, and verify the system |
| Utilization | Operate the system to deliver services |
| Support | Provide sustained system capability (maintenance, logistics, updates) |
| Retirement | Remove the system from service and dispose of it responsibly |

Stages are typically separated by **decision gates** at which management decides to proceed, iterate, or terminate, based on evidence such as reviews, test results, and risk status.

---

### Process Groups and Processes

The standard organizes 30 processes (in the 2015/2023 editions) into four groups. Process names below follow common usage in the standard; minor naming and numbering differences may exist between editions.

#### Agreement Processes

| Process | Purpose (paraphrased) | Robotics Example |
| --- | --- | --- |
| Acquisition | Obtain a product or service in accordance with the acquirer's requirements | A logistics company procures a warehouse robot fleet |
| Supply | Provide a product or service to the acquirer that meets agreed requirements | An integrator delivers a palletizing cell |

#### Organizational Project-Enabling Processes

| Process | Purpose (paraphrased) | Robotics Example |
| --- | --- | --- |
| Life Cycle Model Management | Define, maintain, and assure availability of life cycle policies, processes, and models | Defining stage gates for hardware-plus-software products |
| Infrastructure Management | Provide the facilities and tools needed by projects | Simulation clusters, hardware-in-the-loop labs, test tracks |
| Portfolio Management | Initiate and sustain suitable projects to meet strategic objectives | Deciding which robot product lines to fund |
| Human Resource Management | Provide the organization with necessary human resources and maintain competencies | Training staff in functional safety and robot cell commissioning |
| Quality Management | Assure that products, services, and implementations of life cycle processes meet quality goals | Quality audits and non-conformance handling |
| Knowledge Management | Create capability and assets enabling reuse of knowledge | Component libraries, lessons-learned repositories, reusable perception modules |

#### Technical Management Processes

| Process | Purpose (paraphrased) | Robotics Example |
| --- | --- | --- |
| Project Planning | Produce and coordinate effective and workable plans | Work breakdown, schedule, resource plan for a new arm controller |
| Project Assessment and Control | Assess whether plans are aligned and feasible, and direct corrective actions | Tracking milestones, budget, and technical performance measures |
| Decision Management | Provide a structured, analytical framework for selecting among alternatives | Trade study: lidar vs. stereo camera for obstacle detection |
| Risk Management | Continually identify, analyze, treat, and monitor risks | Human-robot collision risk, supply-chain risk for actuators |
| Configuration Management | Manage and control system elements and configurations over the life cycle | Versioning firmware, CAD, calibration files, and ROS parameters |
| Information Management | Generate, obtain, confirm, transform, retain, and dispose of information | Controlled test data, logs, safety cases |
| Measurement | Collect, analyze, and report objective data to support decisions | Mean time between failures, defect density, task success rate |
| Quality Assurance | Provide confidence that quality assurance requirements are met | Process compliance reviews, audit of safety evidence |

#### Technical Processes

| Process | Purpose (paraphrased) | Robotics Example |
| --- | --- | --- |
| Business or Mission Analysis | Define the problem or opportunity space and characterize the solution space | Assessing the business case for autonomous picking |
| Stakeholder Needs and Requirements Definition | Define stakeholder needs and translate them into requirements | Capturing operator, safety officer, and maintenance needs |
| System Requirements Definition | Transform stakeholder requirements into system requirements | Payload, speed, accuracy, safety-rated stop time |
| System Architecture Definition | Generate alternative architectures and select one meeting stakeholder concerns | Decomposition into perception, planning, control, safety layers |
| Design Definition | Provide detailed data and information about the system and elements | Interface control documents, electrical schematics, software designs |
| System Analysis | Provide data and analysis for decisions across the life cycle | Dynamics simulation, reliability modeling, cost analysis |
| Implementation | Realize a specified system element | Fabricating a gripper, coding a motion planner |
| Integration | Synthesize a system from its implemented elements | Assembling arm, base, sensors, and compute; software integration |
| Verification | Provide objective evidence that the system meets specified requirements | Test against requirements: "does it stop within 300 ms?" |
| Transition | Establish the capability for the system to provide services in the operational environment | Site installation, commissioning, operator training |
| Validation | Provide objective evidence that the system fulfills its intended use in its operational environment | Field trials showing the robot achieves the intended task in a real warehouse |
| Operation | Use the system to deliver its services | Running the fleet, monitoring performance |
| Maintenance | Sustain the system's capability to provide services | Preventive maintenance, spare parts, software patches |
| Disposal | End the existence of a system element or system | Battery recycling, data sanitization, decommissioning |

**Verification vs. validation:** verification asks "did we build the system right?" (conformance to specified requirements); validation asks "did we build the right system?" (fitness for intended use in the real environment). Both are needed; passing one does not imply passing the other.

---

### Process Structure: Purpose, Outcomes, Activities, Tasks

Each process in the standard follows a consistent template.

```mermaid
flowchart TD
    P[Process] --> PU[Purpose]
    P --> OC[Outcomes]
    P --> AC[Activities]
    AC --> TK[Tasks]
    IN[Inputs<br/>information, artifacts] --> P
    P --> OUT[Outputs<br/>work products]
    EN[Enablers<br/>people, tools, methods] -.-> P
    CT[Controls<br/>policies, plans, standards] -.-> P
```

**Example: System Requirements Definition, illustrative structure**

| Element | Illustrative Content |
| --- | --- |
| Purpose | Transform stakeholder needs into a technical view of a system that meets operational needs |
| Outcomes | Requirements defined; constraints identified; traceability established; requirements baselined |
| Activities | Prepare for requirements definition; define system requirements; analyze and maintain requirements; manage system requirements |
| Tasks | Define functional boundary; specify performance requirements (e.g., positioning accuracy, cycle time); identify interfaces; resolve conflicts; establish traceability to stakeholder needs |
| Typical outputs | System requirements specification, verification criteria, trace matrix |

The standard's own wording is copyrighted, so the descriptions above are paraphrases. Refer to the licensed document for normative text.

---

### Relationships Among Processes

Processes interact rather than execute in a strict sequence. Common information flows:

```mermaid
flowchart LR
    SN[Stakeholder Needs<br/>and Requirements] --> SR[System<br/>Requirements]
    SR --> AR[Architecture<br/>Definition]
    AR --> DD[Design<br/>Definition]
    DD --> IM[Implementation]
    IM --> IN[Integration]
    IN --> VE[Verification]
    VE --> TR[Transition]
    TR --> VA[Validation]
    SR -. verification criteria .-> VE
    SN -. validation criteria .-> VA
    RM[Risk Mgmt] -.-> SR
    RM -.-> AR
    CM[Configuration Mgmt] -.-> DD
    CM -.-> IN
    DM[Decision Mgmt] -.-> AR
    SA[System Analysis] -.-> AR
    SA -.-> DD
```

The solid path resembles the left side and base of a V-model, but the standard does not require the V-model; iterative and incremental development are equally consistent with the framework so long as the process outcomes are achieved.

---

### Illustration: V-Model Mapping to 15288 Processes

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" role="img" aria-label="V-model mapped to 15288 technical processes (svg_diagram)">
<title>V-Model Mapped to 15288 Technical Processes (svg_diagram)</title>
<rect x="0" y="0" width="640" height="340" fill="#ffffff" stroke="#cccccc" />
<text x="320" y="24" font-family="sans-serif" font-size="14" text-anchor="middle" font-weight="bold">V-Model Mapped to 15288 Technical Processes (svg_diagram)</text>
<g font-family="sans-serif" font-size="11" text-anchor="middle">
<rect x="30" y="50" width="150" height="34" rx="5" fill="#dbe9f6" stroke="#1f77b4" />
<text x="105" y="71">Stakeholder Needs</text>
<rect x="70" y="100" width="150" height="34" rx="5" fill="#dbe9f6" stroke="#1f77b4" />
<text x="145" y="121">System Requirements</text>
<rect x="110" y="150" width="150" height="34" rx="5" fill="#dbe9f6" stroke="#1f77b4" />
<text x="185" y="171">Architecture Definition</text>
<rect x="150" y="200" width="150" height="34" rx="5" fill="#dbe9f6" stroke="#1f77b4" />
<text x="225" y="221">Design Definition</text>
<rect x="245" y="260" width="150" height="34" rx="5" fill="#eeeeee" stroke="#333" />
<text x="320" y="281">Implementation</text>
<rect x="340" y="200" width="150" height="34" rx="5" fill="#f9dcdc" stroke="#d62728" />
<text x="415" y="221">Integration</text>
<rect x="380" y="150" width="150" height="34" rx="5" fill="#f9dcdc" stroke="#d62728" />
<text x="455" y="171">Verification</text>
<rect x="420" y="100" width="150" height="34" rx="5" fill="#f9dcdc" stroke="#d62728" />
<text x="495" y="121">Transition</text>
<rect x="460" y="50" width="150" height="34" rx="5" fill="#f9dcdc" stroke="#d62728" />
<text x="535" y="71">Validation</text>
<line x1="105" y1="67" x2="460" y2="67" stroke="#999" stroke-width="1.5" stroke-dasharray="5,4" />
<line x1="145" y1="117" x2="380" y2="167" stroke="#999" stroke-width="1.5" stroke-dasharray="5,4" />
<text x="320" y="325" fill="#333">Dashed lines: requirements-side artifacts supply criteria to the corresponding test-side processes (schematic)</text>
</g>
</svg>

---

### Applying the Framework to a Robotics Program

#### Example: Autonomous Mobile Robot (AMR) for Warehouse Logistics

| Process | Concrete Activities and Work Products |
| --- | --- |
| Business or Mission Analysis | Analyze throughput targets, labor constraints; output: mission analysis report and concept of operations (ConOps) |
| Stakeholder Needs and Requirements Definition | Interviews with floor operators, safety managers, IT; output: stakeholder requirements list (e.g., operate alongside pedestrians, dock with charging stations) |
| System Requirements Definition | Quantified requirements: payload 500 kg, speed limit 1.5 m/s in shared zones, safety stop distance, localization accuracy; verification method per requirement |
| System Architecture Definition | Functional decomposition (perception, localization, planning, control, safety, fleet interface); allocation to hardware and software; interface definitions; architecture views |
| Design Definition | Safety controller design, sensor placement, software module designs, communication protocol definitions |
| Risk Management | Hazard analysis (HAZOP, FMEA), collision and entrapment risks, cybersecurity threat analysis; risk register with treatments |
| Configuration Management | Baselines for hardware BOM, firmware, maps, calibration data, ROS 2 launch configurations |
| Implementation | Fabricate chassis, program planners, train perception models under data and model version control |
| Integration | Incremental integration: drive base and motor control, add sensors, add localization, add planning, add safety controller, connect fleet manager |
| Verification | Requirement-based tests: unit, software-in-the-loop, hardware-in-the-loop, safety function tests, EMC and environmental tests |
| Transition | Site survey, map creation, installation, operator training, acceptance testing |
| Validation | Pilot deployment measuring intended outcomes (pick throughput, incident rate) in the real facility |
| Operation and Maintenance | Fleet monitoring, battery lifecycle management, over-the-air updates under change control |
| Disposal | Battery recycling, secure erasure of stored maps and video data |

#### Requirements Traceability Example

A traceability record links stakeholder need, system requirement, design element, and verification evidence.

```python
from dataclasses import dataclass, field
from typing import List

@dataclass
class Requirement:
    rid: str
    text: str
    parent: str | None = None            # stakeholder need or higher-level requirement
    allocated_to: List[str] = field(default_factory=list)
    verification_method: str = "test"     # test | analysis | inspection | demonstration
    status: str = "unverified"            # unverified | verified | failed
    evidence: List[str] = field(default_factory=list)

reqs = {
    "SN-001": Requirement("SN-001", "Robot shall operate safely near pedestrians"),
    "SR-010": Requirement(
        "SR-010",
        "The safety-rated stop shall bring the robot to rest within 0.5 m when traveling at 1.5 m/s",
        parent="SN-001",
        allocated_to=["safety_controller", "drive_base"],
        verification_method="test",
    ),
    "SR-011": Requirement(
        "SR-011",
        "Speed shall be limited to 1.5 m/s while a person is detected within the protective field",
        parent="SN-001",
        allocated_to=["safety_controller", "perception"],
        verification_method="test",
    ),
}

def untraced(requirements):
    return [r.rid for r in requirements.values()
            if r.parent is None and not r.rid.startswith("SN-")]

def unverified(requirements):
    return [r.rid for r in requirements.values()
            if not r.rid.startswith("SN-") and r.status != "verified"]

reqs["SR-010"].status = "verified"
reqs["SR-010"].evidence.append("TR-2024-031 stopping distance test report")

print("Untraced requirements:", untraced(reqs))
print("Not yet verified:", unverified(reqs))
```

**Output:**



```
Untraced requirements: []
Not yet verified: ['SR-011']
```

This small model illustrates a Verification process concern: every system requirement must have a verification method and eventually objective evidence. Real programs use requirements management tools, but the same completeness checks apply.

#### Example: Process Tailoring Record

```yaml
project: amr-warehouse-v2
standard_edition: "ISO/IEC/IEEE 15288 (edition per contract)"
tailoring:
  - process: Portfolio Management
    decision: excluded
    rationale: "Handled at corporate level; outside project scope"
  - process: Disposal
    decision: reduced
    rationale: "Battery take-back and data sanitization only; enclosure recycling by customer"
  - process: Verification
    decision: extended
    rationale: "Safety-related functions require independent verification per applicable functional safety standard"
    additions:
      - independent test authority review
      - hardware-in-the-loop regression on every release candidate
  - process: Risk Management
    decision: extended
    rationale: "Human-robot interaction hazards; integrate cybersecurity threat analysis"
life_cycle_model: "Incremental V-cycles with quarterly decision gates"
```

Tailoring should be documented with rationale so that a conformance claim is auditable.

---

### Decision Gates and Reviews

Decision gates evaluate whether a project is ready to proceed. Typical gate criteria draw on outputs of multiple processes:

| Gate | Typical Entry Evidence |
| --- | --- |
| Concept review | ConOps, stakeholder needs, feasibility and business case, initial risk assessment |
| Requirements review | Baselined system requirements, verification plan, traceability, interface definitions |
| Architecture / preliminary design review | Architecture views, trade study records, risk mitigation plan, allocation of functions and requirements |
| Critical design review | Detailed designs, safety analyses, test plans, manufacturability assessment |
| Test readiness review | Integrated system, test procedures, configuration baseline, calibrated test equipment |
| Acceptance / operational readiness review | Verification results, validation plan or results, training, support and maintenance readiness |
| Retirement review | Disposal plan, environmental and data-protection compliance |

Gate names vary by organization and domain; the standard does not mandate them.

---

### Relationship to Other Standards and Frameworks

| Standard / Framework | Relationship |
| --- | --- |
| ISO/IEC/IEEE 12207 | Software life cycle processes; harmonized with 15288 so system and software processes can be applied together |
| ISO/IEC/IEEE 29148 | Requirements engineering processes and products, supporting the requirements-related technical processes |
| ISO/IEC/IEEE 42010 | Architecture description (viewpoints, views, concerns); supports Architecture Definition |
| ISO/IEC/IEEE 24748 series | Life cycle management guidance, including application of 15288 |
| INCOSE Systems Engineering Handbook | Practitioner guidance elaborating each 15288 process |
| ISO/IEC 33000 series | Process assessment; 15288 can serve as a process reference model |
| ISO 9001 | Quality management system requirements |
| IEC 61508 / ISO 13849 | Functional safety of electrical and safety-related control systems |
| ISO 10218-1/-2, ISO/TS 15066, ISO 3691-4 | Robot safety, collaborative robots, and driverless industrial trucks respectively |
| ISO 26262 / ISO 21448 | Automotive functional safety and safety of the intended functionality |
| IEC 62304 / IEC 60601 | Medical device software and equipment (relevant to surgical or rehabilitation robots) |
| DO-178C / DO-254 / ARP4754A | Aerospace software, hardware, and system development (for aerial robots) |
| NIST / IEC 62443 | Cybersecurity for industrial automation and control systems |
| CMMI, Automotive SPICE | Process capability and maturity models that map to 15288 processes |
| MBSE (SysML v1/v2) | Modeling language and methodology supporting requirements, architecture, and analysis processes |

Domain standards impose additional or more prescriptive requirements. When both apply, the domain standard typically governs the safety-related lifecycle, while 15288 provides the overall process framework.

---

### Integration with Model-Based Systems Engineering

15288 does not prescribe MBSE, but the outputs of its technical processes are naturally represented as connected models.

| Process | Typical Model Content (SysML-style) |
| --- | --- |
| Stakeholder Needs / Requirements | Requirement diagrams, use cases, operational scenarios |
| System Requirements Definition | Requirement elements with satisfy/verify relations, parametric constraints |
| Architecture Definition | Block definition and internal block diagrams, allocation of functions to components |
| Design Definition | Detailed behavior (state machines, activities), interface definitions |
| System Analysis | Parametric analyses, simulation links (e.g., co-simulation of dynamics and control) |
| Verification | Test cases linked to requirements, verification status dashboards |

---

### Agile and Iterative Use

Iterative development is consistent with 15288 provided outcomes are achieved. Practical patterns in robotics:

- Use short development increments (sprints) for software, while hardware follows longer cycles with gated builds.
- Maintain a stable requirements and architecture baseline for safety-critical functions, evolving lower-risk functions rapidly.
- Use simulation and digital twins to pull verification earlier ("shift left") while still performing physical testing for final evidence.
- Treat continuous integration pipelines (build, static analysis, unit tests, simulation regression) as part of the Verification and Configuration Management processes.
- Preserve traceability and change control even when using lightweight artifacts.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating the standard as a mandatory waterfall | Rigid, documentation-heavy process | Tailor; apply processes iteratively and concurrently |
| Skipping Stakeholder Needs and jumping to technical requirements | Solving the wrong problem | Perform explicit needs analysis and ConOps |
| Confusing verification with validation | System meets specifications but fails in real use | Plan both, with independent validation criteria tied to stakeholder needs |
| Requirements without verification criteria | Untestable requirements | Define verification method and acceptance criteria when the requirement is written |
| Weak interface definition between hardware, software, and human elements | Integration surprises | Maintain interface control documents and early integration |
| Late risk and hazard analysis | Safety redesign and schedule slips | Begin at concept stage; update at every gate |
| Poor configuration management of software, models, data, and calibration | Non-reproducible results, field failures | Baseline everything that affects behavior, including ML models and datasets |
| Ignoring enabling systems (test rigs, simulators, production tooling) | Delays and unverifiable products | Plan and fund enabling systems as part of the life cycle |
| Neglecting operation, maintenance, and disposal in design | High life cycle cost and unsafe end-of-life | Include support and disposal needs in requirements and trade studies |
| Claiming conformance without records | Non-defensible audits | Keep tailoring decisions, outcome evidence, and process records |
| Process compliance without technical judgment | "Checkbox" engineering | Use outcomes as the test of adequacy, not document counts |

---

### Process Assessment Checklist

1. **Outcome achievement:** for each selected process, is there objective evidence for every outcome?
2. **Tailoring documented:** are exclusions and modifications recorded with rationale and approval?
3. **Traceability:** can each system requirement be traced upward to a stakeholder need and downward to design elements and verification evidence?
4. **Baselines and change control:** are requirements, architecture, and design baselined with controlled changes?
5. **Risk currency:** is the risk register reviewed at each gate, with mitigation status?
6. **Verification coverage:** is every requirement covered by an appropriate method and result?
7. **Validation in context:** has the system been evaluated in the operational environment or a representative one?
8. **Enabling systems ready:** are test, production, and support systems available when needed?
9. **Interfaces controlled:** are internal and external interfaces defined, versioned, and tested?
10. **Lifecycle coverage:** are operation, maintenance, and disposal addressed in plans and requirements?

---

**Conclusion**

ISO/IEC/IEEE 15288 supplies a common, method-neutral process framework for the entire system life cycle, organized into Agreement, Organizational Project-Enabling, Technical Management, and Technical Processes. For robotics and automation programs, it provides the vocabulary and structure to coordinate mechanical, electrical, software, safety, and human-factors disciplines, and to connect stakeholder needs through requirements, architecture, integration, verification, validation, operation, and disposal. Its value comes from disciplined tailoring: choosing the processes, depth, and evidence appropriate to system criticality, regulatory context, and organizational maturity, while retaining traceability, risk management, and configuration control. Process descriptions here are paraphrased and edition-specific details (process names, numbering, and outcomes) may vary, so the licensed edition adopted for a program remains the authoritative reference.

**Next Steps**

- Stakeholder needs analysis and concept of operations (ConOps) development
- Requirements engineering and ISO/IEC/IEEE 29148 practices
- System architecture frameworks and ISO/IEC/IEEE 42010 viewpoints
- Verification and validation planning, test strategies, and simulation-based evidence
- Risk, hazard analysis, and safety case development (FMEA, HAZOP, STPA)
- Configuration and change management for hardware, software, and ML artifacts
- Model-based systems engineering with SysML
- Life cycle models: V-model, incremental, spiral, and agile-hybrid approaches
- Process assessment and improvement (ISO/IEC 33000, CMMI, Automotive SPICE)
- Integration of ISO/IEC/IEEE 12207 software processes with system processes