## Systems Analysis and Stakeholder Requirements Gathering


### Overview and Purpose

Systems analysis and stakeholder requirements gathering is the structured process of defining what an automated or semi-automated system must do, for whom, and under what constraints, before design and implementation proceed. Within a capstone project in human-centered automation design, this activity forms the foundation on which all subsequent design decisions rest: task allocation between human and automation, interface design, training requirements, and evaluation criteria all trace back to requirements established at this stage, making errors or omissions here disproportionately costly to correct later.

**Key Points**

- Requirements gathering precedes design; skipping or rushing it is a leading cause of automation systems that are technically functional but operationally rejected or misused.
- Stakeholders in automation projects are plural and often have conflicting priorities (operators, supervisors, management, maintenance staff, regulators, end customers).
- Systems analysis in human-centered automation design must capture not only functional requirements (what the system must do) but human factors requirements (how humans must interact with, understand, and recover from the system).
- Requirements gathering is iterative and should connect directly to the task analysis, observational, and participatory methods used earlier in the human factors research process.

---

### Systems Analysis Foundations

#### Systems Thinking Applied to Automation Projects

A system in this context includes not only the technical automation itself but the surrounding sociotechnical system: operators, procedures, organizational structure, physical environment, and the broader workflow the automation is embedded within. Human-centered automation design treats the human operator as a system component whose capabilities, limitations, and information needs must be explicitly modeled, rather than treating the human as an external user who will simply adapt to whatever the automation provides.

#### Levels of Analysis

| Level | Focus | Typical Output |
| --- | --- | --- |
| Organizational/strategic | Why the automation project exists; business or safety drivers | Project charter, goals and success metrics |
| Operational/workflow | How work currently flows through the system that will be automated | Current-state process maps, task analyses |
| Functional | What the automated system must be capable of doing | Functional requirements specification |
| Human factors/interaction | How operators will perceive, understand, and act on system outputs | Human factors requirements, interface requirements |
| Technical/implementation | Hardware, software, and integration constraints | Technical specification, interface control documents |

---

### Stakeholder Identification

#### Stakeholder Mapping Procedure

1. **Brainstorm an initial stakeholder list** across categories: direct users/operators, indirect users (those affected but not operating the system), decision-makers/sponsors, technical implementers, regulators/compliance bodies, and maintenance/support staff.
2. **Classify stakeholders by influence and interest** to prioritize engagement effort.
3. **Identify representative individuals within each stakeholder group** rather than treating a category as monolithic (e.g., "operators" may include novice and expert sub-groups with different needs).
4. **Confirm access and engagement channels** for each stakeholder group early, since access negotiation is often a project bottleneck.

#### Stakeholder Influence-Interest Grid

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" font-family="Arial, sans-serif">
<text x="320" y="20" text-anchor="middle" font-size="14" font-weight="bold">Stakeholder Influence-Interest Grid (svg_diagram)</text>
<line x1="90" y1="290" x2="90" y2="50" stroke="#333" stroke-width="1.5" />
<line x1="90" y1="290" x2="590" y2="290" stroke="#333" stroke-width="1.5" />
<text x="340" y="315" text-anchor="middle" font-size="11">Interest (low to high)</text>
<text x="40" y="170" text-anchor="middle" font-size="11" transform="rotate(-90 40,170)">Influence (low to high)</text>
<line x1="340" y1="50" x2="340" y2="290" stroke="#ccc" stroke-dasharray="3,3" />
<line x1="90" y1="170" x2="590" y2="170" stroke="#ccc" stroke-dasharray="3,3" />
<rect x="100" y="60" width="220" height="100" fill="#fdedec" stroke="#c0392b" opacity="0.6" />
<text x="210" y="115" text-anchor="middle" font-size="10">Manage closely:</text>
<text x="210" y="130" text-anchor="middle" font-size="10">Project sponsor,</text>
<text x="210" y="145" text-anchor="middle" font-size="10">plant manager</text>
<rect x="350" y="60" width="230" height="100" fill="#eafaf1" stroke="#1e8449" opacity="0.6" />
<text x="465" y="115" text-anchor="middle" font-size="10">Manage closely + engage:</text>
<text x="465" y="130" text-anchor="middle" font-size="10">Frontline operators,</text>
<text x="465" y="145" text-anchor="middle" font-size="10">safety/regulatory officer</text>
<rect x="100" y="180" width="220" height="100" fill="#fef9e7" stroke="#b7950b" opacity="0.6" />
<text x="210" y="235" text-anchor="middle" font-size="10">Monitor:</text>
<text x="210" y="250" text-anchor="middle" font-size="10">Adjacent departments,</text>
<text x="210" y="265" text-anchor="middle" font-size="10">IT support</text>
<rect x="350" y="180" width="230" height="100" fill="#e8f0fe" stroke="#1a56db" opacity="0.6" />
<text x="465" y="235" text-anchor="middle" font-size="10">Keep informed:</text>
<text x="465" y="250" text-anchor="middle" font-size="10">Maintenance staff,</text>
<text x="465" y="265" text-anchor="middle" font-size="10">union representatives</text>
</svg>

---

### Requirements Elicitation Techniques

| Technique | Description | Best Suited For |
| --- | --- | --- |
| Stakeholder interviews | Semi-structured one-on-one discussions probing needs, constraints, and pain points | Deep individual perspectives, sensitive concerns |
| Facilitated workshops | Group sessions using structured brainstorming (e.g., nominal group technique) to converge on shared requirements | Building cross-stakeholder consensus |
| Document and archival review | Analysis of existing procedures, incident reports, regulatory standards, and prior system specifications | Establishing current-state baseline and compliance constraints |
| Direct observation / field study | Watching current work performed to surface tacit requirements stakeholders may not articulate | Identifying workarounds and unstated task demands |
| Hierarchical Task Analysis | Structured decomposition of current or envisioned task goals | Translating high-level goals into concrete functional requirements |
| Surveys/questionnaires | Structured data collection from larger stakeholder populations | Quantifying prevalence of needs or concerns across many operators |
| Prototyping and requirements-by-example | Low-fidelity mockups used to elicit reactions and refine ambiguous requirements | Cases where stakeholders struggle to articulate needs abstractly |

#### Requirements Elicitation Workflow

```mermaid
flowchart TD
    A[Identify and map stakeholders] --> B[Review existing documentation
    and archival data]
    B --> C[Conduct field observation
    of current-state work]
    C --> D[Conduct stakeholder interviews]
    D --> E[Facilitate cross-stakeholder
    requirements workshop]
    E --> F[Draft requirements specification]
    F --> G[Validate draft with
    stakeholders]
    G --> H{Consensus and
    completeness achieved?}
    H -->|No| D
    H -->|Yes| I[Baseline requirements
    for design phase]
```

---

### Categories of Requirements in Human-Centered Automation Design

#### Functional Requirements

Specify what the automated system must do, typically expressed as discrete, testable statements (e.g., "The system shall detect a deviation from setpoint within 2 seconds and issue an alert").

#### Non-Functional Requirements

Specify quality attributes such as reliability, availability, response time, and maintainability constraints the system must satisfy regardless of specific function.

#### Human Factors Requirements

Specify how the system must support human perception, cognition, and action, often derived directly from task analysis and situation awareness considerations:

- **Perceptual requirements**: What information must be perceivable, and under what environmental conditions (e.g., glare, noise)?
- **Cognitive/comprehension requirements**: What must the operator understand about system state, and within what time constraint?
- **Mode awareness requirements**: How will the system ensure operators can correctly identify the current automation mode and anticipate its behavior?
- **Trust and transparency requirements**: What information about automation confidence or reasoning must be surfaced to support appropriate reliance?
- **Error recovery requirements**: What must the system provide to allow the operator to detect, diagnose, and recover from automation errors or its own errors?
- **Workload requirements**: What are acceptable bounds on operator workload across operating conditions, including degraded/failure modes?

#### Organizational and Regulatory Requirements

Specify compliance obligations (safety standards, certification requirements), training and staffing implications, and change-management constraints imposed by union agreements or organizational policy.

---

### Requirements Documentation Structure

| Section | Content |
| --- | --- |
| Requirement ID | Unique identifier for traceability |
| Requirement statement | Precise, testable statement of what is required |
| Source | Stakeholder or document from which the requirement was derived |
| Rationale | Why the requirement exists |
| Priority | Mandatory, important, or desirable (e.g., MoSCoW: Must/Should/Could/Won't) |
| Verification method | How the requirement will be tested or validated (e.g., usability test, inspection, demonstration) |
| Category | Functional, non-functional, human factors, organizational/regulatory |

**Example**

| ID | Requirement | Source | Priority | Verification |
| --- | --- | --- | --- | --- |
| HF-014 | Operators shall be able to correctly identify the active automation mode within 2 seconds of a mode change, verified via usability testing | Operator interviews; mode-confusion incident review | Must | Usability test with mode-identification probe task |

---

### Conflict Resolution Among Stakeholder Requirements

Stakeholder requirements frequently conflict — for example, management may prioritize throughput while operators prioritize workload reduction, and regulators may impose constraints that limit design flexibility desired by engineering. A structured conflict resolution procedure typically involves: (1) explicitly documenting the conflicting requirements side by side rather than silently prioritizing one, (2) tracing each requirement back to its underlying goal or concern to identify whether the apparent conflict is genuine or merely a difference in proposed solution, (3) facilitating a joint discussion (drawing on participatory methods) to seek an integrative solution satisfying the underlying concerns of both parties, and (4) escalating irreducible conflicts to the project sponsor or steering committee for an explicit prioritization decision, documented with rationale.

---

### Requirements Validation

Before proceeding to design, requirements should be validated against several criteria:

- **Completeness**: Do the requirements cover all identified stakeholder needs and known operating/failure conditions?
- **Consistency**: Are there unresolved contradictions between requirements?
- **Testability**: Can each requirement be objectively verified during evaluation?
- **Traceability**: Can each requirement be traced back to a specific stakeholder need or source document?
- **Stakeholder sign-off**: Have representative stakeholders formally reviewed and confirmed the requirements reflect their needs?

---

### Application to the Capstone Project

In a human-centered automation design capstone, this phase typically produces a requirements specification that becomes the reference document against which the subsequent design, prototyping, and evaluation phases of the project are measured. Because automation projects specifically carry risks around trust, mode confusion, and de-skilling that purely functional requirements can overlook, the capstone requirements document should explicitly separate and give equal weight to functional/technical requirements and human factors requirements, rather than treating human factors considerations as a downstream usability check applied only after the technical design is largely fixed.

---

**Next Steps**

- Function Allocation Frameworks (Fitts' List and Beyond)
- Participatory Action Research Methods
- Hierarchical and Cognitive Task Analysis
- Usability Testing and Heuristic Evaluation
- Prototyping and Iterative Design for Automated Systems
- Human Factors Verification and Validation Planning