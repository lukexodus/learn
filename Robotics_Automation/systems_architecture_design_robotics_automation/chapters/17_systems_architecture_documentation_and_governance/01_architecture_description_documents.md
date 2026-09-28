## Architecture Description Documents


### Overview

An Architecture Description Document (ADD) is the primary artifact through which a system's structure, behavior, and design rationale are formally recorded, communicated, and governed. In robotics and automation systems, the ADD serves as the bridge between requirements and implementation, and is a mandatory input to safety certification, integration planning, and long-term maintainability. The governing conceptual model for architecture description is **ISO/IEC/IEEE 42010**, which defines architecture description not as a single document but as a set of coherent viewpoints, each addressing the concerns of a specific stakeholder group.

### ISO/IEC/IEEE 42010 Conceptual Model

```mermaid
flowchart TD
    A[Stakeholders] -->|have| B[Concerns]
    B -->|framed by| C[Viewpoints]
    C -->|govern| D[Views]
    D -->|composed of| E[Architecture Models]
    E -->|describe| F[System of Interest]
    G[Architecture Rationale] --> F
    C --> H[Model Kinds e.g. UML, SysML]
    H --> E
```

**Key Points:**

- A **stakeholder** is any individual or group with an interest in the system (safety assessor, integrator, maintenance engineer, regulator).
- A **concern** is an interest relevant to one or more stakeholders (e.g., "how does the system fail safely on E-stop?").
- A **viewpoint** is a reusable specification of conventions for constructing a view that addresses a set of concerns (analogous to a template or lens).
- A **view** is the actual work product produced by applying a viewpoint to the specific system.

### Standard Viewpoints for Robotics/Automation Systems

A comprehensive ADD typically instantiates multiple views, since no single diagram can address structural, behavioral, and deployment concerns simultaneously. A widely used organizing scheme is Kruchten's **4+1 View Model**, adapted here for robotic systems:

| View | Concern Addressed | Typical Notation |
| --- | --- | --- |
| Logical View | Functional decomposition, control loops, data flow | UML class/component diagrams, SysML block definition diagrams |
| Process View | Concurrency, task scheduling, real-time behavior | Sequence diagrams, timing diagrams |
| Development View | Module organization, build dependencies, ownership | Package diagrams, dependency graphs |
| Physical/Deployment View | Hardware allocation, network topology, sensor/actuator placement | Deployment diagrams |
| Scenarios (+1) | Use cases validating the other four views | Use case diagrams, sequence walkthroughs |

**[Inference]** For safety-critical robotics, teams frequently add a **Safety View** as a sixth de facto viewpoint, tracing hazards to architectural mitigations (e.g., watchdogs, redundant channels); this is not part of the original 4+1 model but is common practice under IEC 61508-aligned processes.

### Document Structure (Typical ADD Outline)

1. **Introduction** — purpose, scope, intended audience
2. **Stakeholders and Concerns** — explicit table mapping stakeholder → concern → addressing viewpoint
3. **Architectural Viewpoints and Views** — one section per view, each containing: the model, a correspondence to concerns, and known limitations
4. **Architecture Rationale** — documented design decisions and rejected alternatives (often using an **Architecture Decision Record**, or ADR, format)
5. **Consistency and Correspondences** — cross-view traceability (e.g., a component in the logical view maps to a specific process in the process view and a specific node in the deployment view)
6. **Non-Functional Requirements Mapping** — how the architecture satisfies latency, throughput, safety, and reliability budgets
7. **Glossary and References**

### Architecture Decision Records (ADRs)

ADRs capture the rationale behind individual architectural choices — critical for auditability and onboarding. A minimal ADR format:

```markdown
# ADR-014: Use of ROS 2 DDS-based middleware for inter-node communication

## Status
Accepted

## Context
The perception, planning, and control subsystems require deterministic
message delivery with configurable QoS under variable network load.

## Decision
Adopt ROS 2 with a DDS implementation supporting RELIABLE and
BEST_EFFORT QoS profiles per topic.

## Consequences
- Enables per-topic QoS tuning for safety-critical vs. best-effort data.
- Introduces DDS discovery overhead that must be bounded via
  discovery server configuration in large node graphs.
- [Inference] Long-term maintainability depends on continued
  upstream support for the chosen DDS vendor.
```

### Example: Logical View Fragment (Robotic Arm Control System)

```mermaid
flowchart LR
    subgraph Perception
        P1[Vision Node]
        P2[Force/Torque Node]
    end
    subgraph Planning
        PL1[Trajectory Planner]
        PL2[Collision Checker]
    end
    subgraph Control
        C1[Joint Controller]
        C2[Safety Monitor]
    end
    P1 --> PL2
    P2 --> C2
    PL2 --> PL1
    PL1 --> C1
    C2 -->|E-stop signal| C1
```

### Correspondence Rules

Correspondence rules formally state how elements across views must remain consistent — e.g., "every component in the Logical View must be allocated to exactly one node in the Deployment View." Violations of correspondence rules are a common source of architecture drift, where documentation and implementation diverge over the system's lifetime. Automated architecture conformance checking (e.g., via dependency analysis tools) is increasingly used to detect this drift in continuous integration pipelines.

### Governance Considerations

**Key Points:**

- **Baseline control**: ADDs should be version-controlled artifacts with the same rigor as source code, ideally stored alongside the codebase (e.g., as Markdown/AsciiDoc in the repository) rather than in disconnected office documents.
- **Review cadence**: architecture reviews are typically triggered at major milestones (design freeze, pre-certification) and upon significant change requests.
- **Change impact linkage**: any modification to a view should trigger a review of correspondence rules and, where safety-relevant, a change-impact analysis feeding back into the certification safety case.
- **Traceability to requirements**: each view element should be traceable to the requirement(s) it satisfies, supporting both certification audits and impact analysis for change requests.

### SVG: Viewpoint-to-Concern Mapping (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 260">
\<style\>
.box { fill: #eef2f7; stroke: #33475b; stroke-width: 1.5; }
.lbl { font-family: monospace; font-size: 11px; fill: #1a1a1a; }
.arrow { stroke: #33475b; stroke-width: 1.2; marker-end: url(#arrow2); }
.title { font-family: monospace; font-size: 13px; fill: #1a1a1a; font-weight: bold; }
\</style\>
<text x="10" y="20" class="title">Viewpoint-to-Concern Mapping (svg_diagram)</text>
<rect x="10" y="50" width="150" height="40" class="box" />
<text x="20" y="75" class="lbl">Safety Assessor</text>
<rect x="10" y="110" width="150" height="40" class="box" />
<text x="20" y="135" class="lbl">Systems Integrator</text>
<rect x="10" y="170" width="150" height="40" class="box" />
<text x="20" y="195" class="lbl">Maintenance Engineer</text>
<rect x="290" y="50" width="150" height="40" class="box" />
<text x="300" y="75" class="lbl">Safety View</text>
<rect x="290" y="110" width="150" height="40" class="box" />
<text x="300" y="135" class="lbl">Deployment View</text>
<rect x="290" y="170" width="150" height="40" class="box" />
<text x="300" y="195" class="lbl">Development View</text>
<rect x="560" y="110" width="150" height="40" class="box" />
<text x="575" y="135" class="lbl">System Architecture</text>
<line x1="160" y1="70" x2="285" y2="70" class="arrow" />
<line x1="160" y1="130" x2="285" y2="130" class="arrow" />
<line x1="160" y1="190" x2="285" y2="190" class="arrow" />
<line x1="440" y1="70" x2="640" y2="105" class="arrow" />
<line x1="440" y1="130" x2="555" y2="130" class="arrow" />
<line x1="440" y1="190" x2="640" y2="150" class="arrow" />
</svg>

**Next Steps:**

- Architecture Decision Records (ADR) processes and tooling
- Architecture conformance checking and drift detection
- SysML modeling for robotic system architectures
- Traceability matrices linking requirements, architecture, and test evidence
- Integrating architecture views into safety case arguments (GSN correspondence)