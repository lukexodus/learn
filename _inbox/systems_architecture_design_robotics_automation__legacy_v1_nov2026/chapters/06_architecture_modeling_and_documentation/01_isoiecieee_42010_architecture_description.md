## ISO/IEC/IEEE 42010 Architecture Description


### Overview

**ISO/IEC/IEEE 42010** is the international standard that specifies how the architecture of a system is described. Its current edition, *Software, systems and enterprise, Architecture description* (2022), replaced the 2011 edition (*Systems and software engineering, Architecture description*), which itself superseded IEEE 1471:2000. [Unverified: exact edition titles and dates should be confirmed against the official ISO/IEC/IEEE catalog.]

The standard does **not** prescribe an architecture, a notation, a process, or a tool. It defines the **conceptual foundation** and the **minimum content and structure** an architecture description (AD) must have so that architectures can be communicated, compared, reviewed, and governed consistently. In robotics and automation, where mechanical, electrical, software, safety, and operational concerns intersect, its concern-driven, multi-view approach is a natural fit for cyber-physical systems.

**Key Points**

- The standard governs the *description* of architecture, not the architecture itself.
- It is built on a small set of concepts: stakeholders, concerns, viewpoints, views, models, and correspondences.
- It is notation-neutral: SysML, UML, AADL, ArchiMate, block diagrams, spreadsheets, and prose can all be valid model kinds.
- Conformance is defined by the presence of required content and the satisfaction of stated requirements, not by any particular tool or format.

---

### Core Terminology

| Term | Definition (paraphrased) | Robotics Example |
| --- | --- | --- |
| **System** | Set of interacting elements organized to achieve one or more purposes | A robotic palletizing cell |
| **Entity of interest** | The thing whose architecture is being described (the 2022 edition generalizes beyond "system") | The cell, a fleet, or an enterprise capability |
| **Environment** | Context in which the entity exists, including influences from it | Factory floor, human workers, plant network |
| **Architecture** | Fundamental concepts or properties of an entity in its environment, embodied in its elements, relationships, and the principles of its design and evolution | Partitioning into control, safety, planning, and hardware layers |
| **Architecture description (AD)** | Work product used to express an architecture | The document set or model repository describing the cell |
| **Stakeholder** | Individual, team, organization, or class thereof with an interest in the entity | Operator, safety officer, maintenance technician, integrator |
| **Concern** | Matter of interest to one or more stakeholders regarding the entity | Stopping time, uptime, cybersecurity, changeover time |
| **Architecture viewpoint** | Conventions for creating, interpreting, and using a view to address concerns | "Safety viewpoint" defining how hazards are mapped to mechanisms |
| **Architecture view** | Work product expressing the architecture from a perspective of specific concerns | The safety view of one specific cell |
| **Model kind** | Conventions for one type of modeling | State machine, block definition diagram, timing diagram |
| **Architecture model** | Instance of a model kind used within a view | A specific SysML state machine of the e-stop logic |
| **Correspondence** | Relation between AD elements | A trace from a safety requirement to a component |
| **Correspondence rule** | Constraint on correspondences | "Every hazard must map to at least one safety function" |
| **Architecture rationale** | Explanation, justification, or reasoning about decisions | Why an independent safety controller was chosen |

[Inference: the 2022 revision adjusted some terminology (for example, "entity of interest" and the notion of *aspects*); consult the current text for exact wording.]

---

### Conceptual Model

The standard's conceptual model links the entity, its architecture, and the description artifacts.

```mermaid
classDiagram
    class EntityOfInterest
    class Environment
    class Architecture
    class ArchitectureDescription
    class Stakeholder
    class Concern
    class ArchitectureViewpoint
    class ArchitectureView
    class ModelKind
    class ArchitectureModel
    class Correspondence
    class CorrespondenceRule
    class ArchitectureRationale

    EntityOfInterest "1" --> "1" Architecture : has
    EntityOfInterest --> Environment : exists in
    ArchitectureDescription --> Architecture : expresses
    ArchitectureDescription --> Stakeholder : identifies
    Stakeholder --> Concern : has
    ArchitectureDescription --> ArchitectureViewpoint : includes
    ArchitectureDescription --> ArchitectureView : includes
    ArchitectureViewpoint --> Concern : frames
    ArchitectureViewpoint --> ModelKind : governs
    ArchitectureView --> ArchitectureViewpoint : governed by
    ArchitectureView --> ArchitectureModel : composed of
    ArchitectureModel --> ModelKind : instance of
    ArchitectureDescription --> Correspondence : records
    Correspondence --> CorrespondenceRule : constrained by
    ArchitectureDescription --> ArchitectureRationale : records
```

The essential relationships:

1. An **AD** identifies **stakeholders** and their **concerns**.
2. Each concern is **framed by** at least one **viewpoint**.
3. Each viewpoint is **realized as** one or more **views** for the specific entity.
4. Each view is composed of one or more **models**, each governed by a **model kind** defined in the viewpoint.
5. **Correspondences** (and rules) keep views mutually consistent.
6. **Rationale** records why decisions were made.

---

### Required Content of an Architecture Description

The standard lists the content an AD must contain to conform. Paraphrased:

| Content Item | Description |
| --- | --- |
| **Identification and overview** | Date, version, issuing organization, authors, scope, and context of the AD |
| **Stakeholders** | Stakeholders considered relevant to the architecture |
| **Concerns** | Concerns identified, with the link between stakeholders and concerns |
| **Viewpoints** | Each viewpoint used, including its concerns, model kinds, and conventions |
| **Views** | At least one view per viewpoint, covering the whole entity in that perspective |
| **Models** | Architecture models included in the views |
| **Correspondences and rules** | Relationships across AD elements, and rules governing them; known inconsistencies recorded |
| **Rationale** | Architecture decisions and their justification |

**Key Points**

- Every identified **concern** must be addressed by at least one viewpoint, and therefore at least one view.
- Every **view** must be governed by exactly one viewpoint.
- A view must cover the **whole entity of interest** from that viewpoint's perspective, not just a portion of it.
- Known **inconsistencies** between views must be recorded rather than hidden.

[Unverified: the exact numbering of clauses and the precise wording of conformance requirements vary by edition; verify against the official text before citing clause numbers.]

---

### Viewpoint Specification

A viewpoint is the reusable "template" of a perspective. When defining one, the standard expects it to record, at minimum:

- **Name** of the viewpoint.
- **Concerns** framed by the viewpoint.
- **Typical stakeholders** for those concerns.
- **Model kinds** the viewpoint uses (with conventions, languages, notations, and techniques).
- **Correspondence rules** relevant to the viewpoint.
- **Operations on views** (optional), such as construction, interpretation, analysis, and implementation methods.
- **Sources** (optional), such as the origin of the viewpoint.

**Example: A Safety Viewpoint for a Collaborative Robot Cell**

| Element | Content |
| --- | --- |
| Name | Functional Safety Viewpoint |
| Concerns | Hazard control, safe stopping, safety-function independence, verification evidence |
| Stakeholders | Safety engineer, certifier, system integrator, operator |
| Model kinds | Hazard-to-safety-function traceability matrix; safety block diagram; timing budget table |
| Correspondence rules | Every identified hazard maps to at least one safety function; every safety function maps to at least one hardware/software component |
| Analysis methods | FMEA, fault tree analysis, response-time analysis |
| Sources | Organization's safety engineering procedure |

---

### Views and Models in Practice

A view is created by applying the viewpoint to the specific system. Continuing the example, a **Safety View** of one palletizing cell might contain:

1. A **safety block diagram** showing the safety controller, e-stop chain, light curtains, and safe-torque-off paths.
2. A **traceability matrix** linking hazards to safety functions to components.
3. A **timing budget** showing sensing, signaling, and actuation contributions to stop time.

A commonly used illustrative set of viewpoints for robotic systems (these are **examples**, not mandated by the standard):

| Viewpoint | Concerns Addressed |
| --- | --- |
| Functional / Logical | Decomposition, responsibilities |
| Physical / Deployment | Compute nodes, sensors, wiring, network |
| Runtime / Process | Concurrency, scheduling, data flow |
| Safety | Hazard mitigation, safe states |
| Security | Trust boundaries, authentication, segmentation |
| Data / Information | Ownership and flow of data |
| Development / Build | Repository structure, CI, release |

---

### Correspondences and Consistency

Correspondences make multi-view descriptions coherent. They are explicit relations among AD elements such as views, models, model elements, and rationale entries.

**Example correspondence rules**

- Each software component in the **Functional View** is allocated to exactly one compute node in the **Deployment View**.
- Each real-time task in the **Runtime View** has an associated timing budget entry in the **Timing Model**.
- Each safety function in the **Safety View** traces to at least one requirement and one verification test.

```mermaid
flowchart LR
    H[Hazard H-03: Arm collision with operator] --> SF[Safety Function SF-01: Protective stop]
    SF --> C1[Component: Safety PLC]
    SF --> C2[Component: Safe Torque Off drive input]
    SF --> R[Requirement REQ-SAF-12: Stop within budget]
    R --> T[Verification Test T-27: Stopping-time measurement]
    C1 --> N1[Deployment: Control Cabinet A]
```

A simple consistency check can be automated when model elements are exported to a structured format. The following Python sketch illustrates a rule check (schematic example; adapt to your own model export format):

```python
# Illustrative correspondence rule check:
# "Every hazard maps to at least one safety function."

hazards = {"H-01", "H-02", "H-03"}
hazard_to_sf = {
    "H-01": ["SF-01"],
    "H-03": ["SF-01", "SF-02"],
}

def unmapped_hazards(hazards, mapping):
    """Return hazards with no associated safety function."""
    return sorted(h for h in hazards if not mapping.get(h))

violations = unmapped_hazards(hazards, hazard_to_sf)
if violations:
    print("Correspondence rule violated for:", violations)
else:
    print("All hazards mapped.")
```

**Output**

```plaintext
Correspondence rule violated for: ['H-02']
```

Under the standard, such a finding is either resolved or recorded as a **known inconsistency** in the AD.

---

### Architecture Rationale

Rationale captures *why*, not just *what*. The standard expects the AD to record decisions and justification, including significant alternatives, assumptions, and consequences where relevant. A lightweight practice is the **Architecture Decision Record (ADR)**:

```markdown
# ADR-012: Separate safety controller from motion controller

## Status
Accepted

## Context
Concern: independence of safety functions from application software faults
(raised by safety engineer and certifier).

## Decision
Use a dedicated safety controller for e-stop and guard interlocks.

## Alternatives
1. Shared controller with safety partition
2. Software-only safety monitoring

## Consequences
+ Reduced coupling of failure modes
- Added hardware and interface definition effort

## Linked AD Elements
- Viewpoint: Functional Safety Viewpoint
- View: Safety View, Section 3
- Correspondence: SF-01 -> Safety PLC
```

Linking the ADR to viewpoints, views, and correspondences integrates rationale into the AD as the standard intends.

---

### Architecture Frameworks and Languages

ISO/IEC/IEEE 42010 also standardizes two higher-level constructs so that existing methods can declare how they align with it.

| Construct | Purpose | Examples of Use |
| --- | --- | --- |
| **Architecture framework** | Conventions, principles, and practices for describing architectures within a domain or stakeholder community; defines concerns, stakeholders, viewpoints, and correspondence rules | Enterprise or defense-style frameworks, organizational in-house frameworks |
| **Architecture description language (ADL)** | Notation providing constructs for expressing architectures, defined with reference to viewpoints and model kinds | AADL, SysML-based profiles [Inference: whether a given language is formally declared conformant depends on the maintainers' documentation] |

An architecture framework or ADL conforms when it specifies the required elements (for example, its stakeholder classes, concerns, viewpoints, and correspondence rules). Organizations can therefore define an in-house framework for their robotics product line and make it 42010-aligned.

---

### Applying the Standard: A Step-by-Step Approach

```mermaid
flowchart TD
    A[1. Define entity of interest, scope, and environment] --> B[2. Identify stakeholders]
    B --> C[3. Elicit and record concerns]
    C --> D[4. Select or define viewpoints covering all concerns]
    D --> E[5. Define model kinds and correspondence rules]
    E --> F[6. Construct views with models]
    F --> G[7. Record correspondences and known inconsistencies]
    G --> H[8. Capture rationale for key decisions]
    H --> I[9. Review with stakeholders]
    I -->|Changes| C
    I -->|Accepted| J[10. Baseline and maintain the AD]
```

**Worked example: Autonomous mobile robot (AMR) fleet**

1. **Entity**: AMR fleet operating in a shared warehouse.
2. **Stakeholders**: floor operators, safety officer, IT/security, maintenance, fleet manager.
3. **Concerns**: obstacle stopping distance, fleet throughput, network security, battery availability, ease of diagnosing faults.
4. **Viewpoints**: Functional, Deployment, Safety, Security, Operations.
5. **Model kinds**: block diagrams, sequence diagrams, threat model diagram, state machine for mission lifecycle.
6. **Views**: one per viewpoint, covering the whole fleet system.
7. **Correspondences**: mission-state-machine states mapped to fleet-manager services; safety functions mapped to on-vehicle controllers.
8. **Rationale**: ADRs for centralized versus decentralized planning and for the onboard compute partitioning.
9. **Review**: walkthroughs with the safety officer and IT security.
10. **Baseline**: version-controlled AD repository with change history.

---

### Mapping Common Practices to 42010 Concepts

| Common Practice | 42010 Concept |
| --- | --- |
| "4+1" or similar view sets | A set of viewpoints (framework-style choice) |
| SysML diagrams | Model kinds within viewpoints |
| Requirements traceability matrix | Correspondences and rules |
| ADRs | Architecture rationale |
| Stakeholder register | Stakeholders and concerns |
| Design review checklist | Verification of AD against concerns and rules |
| Product line reference architecture | Possible architecture framework |

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Views without stated concerns | Diagrams that no stakeholder can use | Start from stakeholders and concerns |
| Viewpoints defined implicitly | Inconsistent notation and interpretation | Document each viewpoint's conventions |
| Missing correspondences | Views drift apart | Define rules and check them automatically where possible |
| Partial views | Hidden gaps | Ensure each view covers the whole entity for that viewpoint |
| No rationale | Decisions re-litigated or lost | Maintain ADRs linked to AD elements |
| Treating the standard as a template or notation | Misapplied compliance effort | Remember it defines content requirements, not a format |
| Stale AD | Misleading documentation | Version control and change triggers tied to design updates |

---

### Tooling Considerations

The standard is tool-neutral. Common approaches include:

- **Model-based tools** (for example, SysML-capable tools) with viewpoint definitions as profiles or diagram templates.
- **Docs-as-code** repositories using Markdown, diagram-as-text, and ADRs stored with source.
- **Hybrid** approaches that export structured data for consistency checks.

Behavior and feature support differ across tools and versions; verify capabilities against current vendor documentation.

---

### Caveats

- Edition differences (2011 versus 2022) affect terminology and some structural requirements. Confirm which edition an organization or contract references.
- Formal conformance claims require checking against the normative text; this summary is educational and paraphrased.
- The standard does not guarantee architecture quality; it improves the *communicability and completeness* of the description.
- Safety and regulatory documentation obligations are governed by their own standards and authorities and are not replaced by an architecture description.

---

### Conclusion

ISO/IEC/IEEE 42010 provides a disciplined vocabulary and a minimal content model for architecture descriptions: identify stakeholders and their concerns, frame those concerns with explicit viewpoints, realize them as views composed of models, keep the views consistent through correspondences and rules, and record rationale. For robotics and automation systems that span multiple engineering disciplines, applying this structure keeps documentation traceable, reviewable, and aligned with the people who depend on it.

### Related Topics

- Architecture Viewpoints and View Catalogs
- SysML and Model-Based Systems Engineering
- Architecture Description Languages (AADL and related)
- Architecture Decision Records and Rationale Capture
- Traceability and Correspondence Management
- Architecture Frameworks and Reference Architectures
- Architecture Evaluation Methods (ATAM)
- Docs-as-Code for Architecture Documentation
- ISO/IEC/IEEE 15288 System Life Cycle Processes