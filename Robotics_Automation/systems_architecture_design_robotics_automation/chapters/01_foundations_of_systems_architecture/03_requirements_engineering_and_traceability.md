## Requirements Engineering and Traceability


### Definition and Scope

Requirements engineering is the disciplined process of eliciting, analyzing, specifying, verifying, and managing the needs and constraints that a system must satisfy. Traceability is the complementary discipline of maintaining explicit, auditable links between requirements and the artifacts that originate, implement, and verify them (stakeholder needs, design elements, test cases, and code/hardware). In robotics and automation systems architecture, requirements engineering provides the left-leg inputs to the Systems Engineering V-model, and traceability is the mechanism that enforces the horizontal pairing between each decomposition stage and its corresponding verification stage.

**Key Points**

- Requirements engineering is not a single activity but a set of interrelated processes: **elicitation**, **analysis**, **specification**, **verification (of the requirement itself)**, and **management**.
- A **requirement** is a documented statement of a capability, characteristic, or constraint that a system must satisfy, typically expressed as a single, unambiguous, verifiable "shall" statement.
- **Traceability** is bidirectional: forward traceability links a requirement to the design/implementation/test artifacts that satisfy it; backward traceability links any artifact back to the originating requirement or stakeholder need.
- Requirements exist at every level of the hierarchy of systems, with each level's requirements derived from (and traceable to) the level above.

### Types of Requirements

- **Stakeholder requirements (needs)** — high-level operational statements captured from users, customers, or regulators (e.g., "the robotic cell shall integrate with the existing plant MES (Manufacturing Execution System)").
- **Functional requirements** — define what the system must do (e.g., "the gripper subsystem shall achieve a grip force of 50–200 N").
- **Non-functional requirements (NFRs)** — define quality attributes and constraints: performance, reliability, safety, environmental, and interface constraints (e.g., "the controller enclosure shall meet IP65 ingress protection").
- **Derived requirements** — requirements generated during architecture/design activities that were not explicitly stated by stakeholders but are necessary to satisfy higher-level requirements (e.g., a specific communication bus bandwidth requirement derived from a system-level latency requirement).
- **Interface requirements** — constraints on how a system or subsystem interacts across a boundary (closely tied to Interface Control Documents, as introduced in systems thinking and hierarchy of systems).
- **Safety and regulatory requirements** — often sourced from standards such as ISO 10218 (industrial robots) or ISO 13849 (safety-related control systems), frequently allocated as special-case non-functional requirements with independent verification rigor.

### Requirements Elicitation and Analysis

Elicitation techniques commonly used in robotics/automation programs include stakeholder interviews, Concept of Operations (ConOps) workshops, use-case and scenario analysis, and benchmarking against existing systems. Analysis activities transform raw elicited needs into structured requirements by checking for:

- **Completeness** — all necessary conditions and edge cases are addressed.
- **Consistency** — no two requirements conflict.
- **Feasibility** — the requirement is technically achievable within known constraints.
- **Verifiability** — a concrete method exists (inspection, analysis, demonstration, or test) to confirm the requirement is met.
- **Unambiguity** — the requirement has exactly one interpretation.

### Well-Formed Requirement Structure

A well-formed requirement typically follows the EARS (Easy Approach to Requirements Syntax) pattern or an equivalent structured "shall" statement format:

```mermaid
flowchart LR
    A["Condition/Trigger<br/>(WHEN / IF / WHILE)"] --> B["System Name<br/>(THE SYSTEM)"]
    B --> C["Obligation<br/>(SHALL)"]
    C --> D["Response/Capability"]
    D --> E["Measurable Criterion<br/>(quantified value, tolerance, units)"]
```

**Example**

Poorly formed: "The robot should be fast and safe around people."

Well-formed (EARS-style): "WHEN a person is detected within 1.5 m of the robot's operating envelope, THE SAFETY SUBSYSTEM SHALL reduce the robot's maximum velocity to 0.25 m/s within 200 ms."

The well-formed version specifies a trigger condition, a clearly named responsible subsystem, a single obligation, and quantified, verifiable criteria — directly enabling a corresponding right-leg verification test in the V-model.

### Requirements Decomposition and Allocation

Requirements decomposition follows the hierarchy of systems: system-level requirements are allocated downward into subsystem requirements, which are further allocated into component requirements. This allocation must preserve traceability at every step, and the sum of allocated lower-level requirements must be sufficient to satisfy the parent requirement — a check often called an "allocation closure" or "budget closure" analysis (common for budgets such as mass, power, latency, and cost).

$$R_{parent} \Rightarrow \{ r_1, r_2, \dots, r_n \} \quad \text{such that} \quad f(r_1, r_2, \dots, r_n) \models R_{parent}$$

Where $f$ is the composition function representing how the allocated child requirements $r_i$ combine (e.g., summed, worst-cased, or statistically combined) to satisfy the parent requirement $R_{parent}$.

**Example**

A system-level requirement of "total robot mass shall not exceed 45 kg" is decomposed into a mass budget allocated across subsystems: locomotion (18 kg), manipulation (12 kg), perception (5 kg), power (8 kg), and structure/enclosure (2 kg), with each subsystem requirement independently traceable back to the parent mass requirement, and a margin management process tracking actual versus allocated mass throughout development.

### Traceability Structure

```mermaid
flowchart TD
    N["Stakeholder Need"] --> SR["System Requirement"]
    SR --> SubR["Subsystem Requirement"]
    SubR --> CR["Component Requirement"]
    CR --> DES["Design Element<br/>(drawing, schematic, code module)"]
    DES --> TC["Test Case"]
    TC --> TR["Test Result<br/>(Pass/Fail)"]

    TR -.backward trace.-> N
```

Forward traceability (top-to-bottom in the diagram) answers "how is this need realized?" Backward traceability (bottom-to-top) answers "why does this design element or test case exist?" Both directions must be maintained for full lifecycle traceability, particularly important in regulated domains (aerospace/defense, medical, automotive functional safety) where an auditor may need to verify either direction.

### Requirements Traceability Matrix (RTM)

The RTM is the standard artifact for managing traceability, typically structured as a table linking each requirement ID to its source, allocated level, design artifact, verification method, and verification status.

| Requirement ID | Description | Source | Allocated To | Verification Method | Status |
| --- | --- | --- | --- | --- | --- |
| SYS-REQ-014 | Max velocity reduction near personnel | ConOps §4.2 | Safety Subsystem | Test | Verified |
| SYS-REQ-014.1 | Person-detection latency ≤ 100 ms | SYS-REQ-014 | Perception Subsystem | Test | In Progress |
| SYS-REQ-014.2 | Velocity command update ≤ 100 ms | SYS-REQ-014 | Control Subsystem | Analysis + Test | Verified |

In practice, RTMs are maintained in dedicated requirements management tools (e.g., IBM DOORS, Jama Connect, Polarion) or, in MBSE-driven programs, as native relationships within a SysML model rather than a standalone spreadsheet, since spreadsheet-based RTMs tend to desynchronize from the design as it evolves. [Inference: this desynchronization risk is a commonly cited limitation of spreadsheet-based RTMs in the systems engineering literature; actual desynchronization rates depend on program discipline and tooling.]

### Requirements Management Throughout the Lifecycle

- **Baselining** — formally freezing a set of requirements at a milestone (e.g., following a Systems Requirements Review) to establish a stable reference point against which changes are controlled.
- **Change control** — any modification to a baselined requirement is processed through a formal change request, with impact analysis performed across the traceability chain to identify all downstream design and test artifacts affected.
- **Volatility tracking** — monitoring the rate of requirements change over time as a program health indicator; high late-stage volatility often correlates with elicitation or analysis deficiencies earlier in the lifecycle.

### Common Pitfalls

- **Ambiguous language**: use of untestable qualifiers such as "fast," "user-friendly," or "robust" without quantified criteria, producing requirements that cannot be objectively verified.
- **Implementation bias**: writing requirements that prescribe a specific design solution rather than a needed capability (e.g., "the system shall use a Kalman filter" instead of "the system shall estimate position with accuracy ≤ 5 cm"), which unnecessarily constrains the design space.
- **Orphaned requirements**: requirements with no traced verification activity, typically discovered late during system-level test planning when it is most costly to address.
- **Gold-plating**: derived requirements that exceed what is actually necessary to satisfy the parent requirement, consuming budget/margin without traceable justification.
- **Traceability decay**: traceability links that are established once but not maintained as designs evolve, resulting in an RTM that no longer reflects the actual system.

**Next Steps**

- Model-Based Systems Engineering (MBSE) and SysML requirements diagrams
- Interface Control Documents (ICDs) and interface requirement management
- Verification and Validation (V&V) planning
- Requirements management tooling (DOORS, Jama, Polarion)
- Functional safety standards (ISO 13849, ISO 10218) and safety requirements allocation
- Change control and configuration management processes
- Design reviews and requirements baselining milestones