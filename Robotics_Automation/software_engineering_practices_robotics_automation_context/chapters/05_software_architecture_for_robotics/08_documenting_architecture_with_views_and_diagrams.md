## Documenting Architecture with Views and Diagrams

### Overview

Robotic and cyber-physical system architectures are too complex to capture in a single diagram—the concerns relevant to a safety reviewer (hazard mitigation placement, fail-safe boundaries), a hardware engineer (physical component placement, power/thermal budgets), and a software developer (module interfaces, deployment topology) differ enough that a single "architecture diagram" attempting to serve all audiences typically serves none of them well. Architecture documentation practice addresses this through **multiple views**—each a distinct, purpose-built representation of the same underlying system, following an established viewpoint framework rather than ad hoc diagramming.

### Why Single-Diagram Documentation Fails for Robotics

**Key Points**

- A diagram that tries to simultaneously show module decomposition, deployment topology, physical layout, timing behavior, and safety architecture becomes visually overloaded and serves no single audience's actual question well.
- Different stakeholders need different questions answered: "what talks to what" (module/component view), "what runs where" (deployment view), "what happens over time" (behavioral/sequence view), "what could go wrong and how is it prevented" (safety/hazard view)—conflating these into one diagram obscures rather than clarifies.

### Standard Viewpoint Frameworks

Robotics architecture documentation commonly draws on established software architecture viewpoint frameworks, adapted for cyber-physical concerns:

- **4+1 architectural view model** (Kruchten): Logical view (functional decomposition), Process view (concurrency/runtime behavior), Development view (module/code organization), Physical view (deployment to hardware), Scenarios (use cases tying the views together).
- **ISO/IEC/IEEE 42010**: a general standard for architecture description defining the concepts of stakeholders, concerns, viewpoints, and views—used as the underlying framework many organizations adapt into a robotics-specific set of views rather than adopted verbatim.

**Key Points**

- Rather than rigidly adopting a generic framework's exact view names, most robotics organizations adapt the underlying principle—identify the actual stakeholders and their concerns, then define the minimal set of views that address those concerns—into a robotics-specific view set (see below), since generic frameworks weren't originally designed with hardware/physical/safety concerns as primary considerations.

### Recommended View Set for Robotic Systems

**1. Functional/Logical View**

Shows the decomposition of the system into functional modules/components and their interactions—the perception/planning/control decomposition, typically expressed via the layered architecture diagram style.

**2. Deployment View**

Shows where each software component physically runs—which compute board, which process, onboard vs. edge vs. cloud tier—directly relevant to the edge/onboard/cloud partitioning decisions made during architecture design.

```mermaid
graph TD
    subgraph Compute Board 1 - Real-Time
    A[Control Loop Process]
    B[Safety Monitor Process]
    end
    subgraph Compute Board 2 - Perception SoC
    C[Camera Driver]
    D[Object Detection]
    end
    subgraph Edge Server
    E[Fleet Coordination]
    end
    A <-->|CAN bus| Actuators[Motor Controllers]
    C -->|Ethernet| D
    D -->|Ethernet| A
    B -.independent safety-rated link.-> Actuators
    A <-->|WiFi| E
```

**3. Communication/Interface View**

Shows the pub-sub topics, services, and actions connecting components, typically the same style used to document message-passing architecture, but here presented as a documentation artifact rather than a design-time diagram—kept current as topics/interfaces evolve.

**4. Process/Concurrency View**

Shows runtime concurrency structure: which components run as separate threads/processes, their scheduling priorities, and their timing relationships—directly relevant to real-time behavior verification and worst-case execution time analysis.

**5. Physical/Mechanical Integration View**

Shows how software components map to physical hardware placement on the robot—sensor mounting locations, compute enclosure placement, cabling routes—bridging the software architecture to the mechanical/electrical engineering domains, often maintained collaboratively with hardware teams rather than solely by software architects.

**6. Safety/Hazard Architecture View**

Shows the safety-relevant architectural elements specifically: independent safety monitor placement and authority, redundant/diverse sensing paths, fail-safe state transitions—directly traceable to the hazard-derived requirements and their allocated integrity levels.

```mermaid
graph TD
    SM[Independent Safety Monitor<br/>PL d per ISO 13849-1] -->|direct cutoff authority| ACT[Actuator Power Stage]
    S1[Primary Safety Scanner] --> SM
    S2[Redundant Safety Scanner<br/>diverse technology] --> SM
    NC[Normal Control Path] -.-> ACT
    SM -.overrides.-> NC
```

**7. Scenario/Behavioral View**

Sequence diagrams or state machines showing how the views above interact for specific operational scenarios—directly reusing the scenarios developed during use case and operational scenario modeling as the basis for behavioral documentation, rather than inventing separate documentation-only scenarios.

### Traceability Between Views

**Key Points**

- Views are not independent documents—the same components, interfaces, and requirements should be identifiable consistently across views (a component named `object_detection` in the functional view should map to an identifiable process in the deployment view, an identifiable set of topics in the communication view, and, where relevant, an identifiable entry in the safety/hazard view).
- Maintaining this cross-view consistency is where documentation tooling matters: informal diagramming tools (generic diagram editors) require manual discipline to keep component names and identifiers consistent across separately-maintained diagrams, while model-based tools (SysML environments, or diagram-as-code approaches) can enforce consistency by generating multiple views from a single underlying model rather than maintaining each view as an independently-drawn artifact.

### Diagram-as-Code Practices

**Key Points**

- Representing architecture diagrams as version-controlled text (Mermaid, PlantUML, or similar) rather than binary diagramming-tool files integrates architecture documentation into the same version control and review workflow as source code—diagram changes appear as reviewable diffs, and diagrams can be validated for consistency (e.g., checking that component names referenced in diagrams match actual code/config identifiers) via CI tooling.
- This approach also directly supports the same versioning/traceability discipline recommended for code and requirements—an architecture diagram tagged to a specific software release can be retrieved unambiguously rather than relying on a separately-maintained, easily-outdated documentation wiki.

**Example: functional view fragment as diagram-as-code**

```mermaid
graph LR
    Camera[camera_driver v2.1] --> Detect[object_detection v1.4]
    Lidar[lidar_driver v1.0] --> Fusion[sensor_fusion v3.0]
    Detect --> Fusion
    Fusion --> Plan[path_planning v2.2]
    Plan --> Ctrl[motion_control v1.8]
```

### Keeping Documentation Current

**Key Points**

- Architecture documentation that isn't actively maintained decays quickly, especially in iteratively-developed robotics systems where component interfaces and deployment topology change frequently—the same "update traceability in the same iteration as the change" discipline recommended for requirements traceability applies equally to architecture views.
- A practical technique is tying specific view updates to specific change types: any change adding/removing a topic or service updates the communication view; any change to process/deployment configuration updates the deployment view; any change affecting a hazard mitigation updates the safety/hazard view—rather than relying on a periodic, disconnected "documentation review" pass that inevitably falls behind actual system state.

### Choosing the Right Level of Formality

**Key Points**

- Full ISO/IEC/IEEE 42010-style formal architecture description, with fully specified viewpoints and stakeholder-concern mappings, is generally justified for larger teams, safety-certified systems, or long-lived platforms with many contributors over time.
- Smaller teams or early-stage prototypes often benefit more from a lighter-weight, consistently-maintained subset of views (functional, deployment, and safety views are typically the highest-value minimum) rather than investing early effort into a comprehensive formal framework that the team may not have bandwidth to keep current.
- [Inference] The appropriate formality level is generally proportional to team size, system safety criticality, and expected system lifespan rather than a fixed standard applicable to every robotics project regardless of scale.

### Common Anti-Patterns

- **A single overloaded "architecture diagram"** attempting to show functional decomposition, deployment, and safety architecture simultaneously, resulting in a diagram too dense to actually answer any single stakeholder's question clearly.
- **Diagrams maintained as disconnected, separately-drawn artifacts** with no enforced naming consistency, allowing the functional view and deployment view to silently drift apart in their representation of the same components.
- **Documentation-only diagrams never validated against the actual running system**, becoming aspirational rather than descriptive over time.
- **No safety/hazard-specific view**, leaving safety architecture (independent monitor authority, redundancy paths) implicit or scattered across other views rather than presented as a first-class, reviewable artifact for safety audits.
- **Treating architecture documentation as a one-time deliverable** rather than a living artifact updated in lockstep with the changes—particularly damaging given how quickly iteratively-developed robotics architectures evolve.

**Conclusion**

Effective architecture documentation for robotic systems uses multiple, purpose-built views—functional, deployment, communication, process/concurrency, physical/mechanical, safety/hazard, and scenario views—rather than a single overloaded diagram, following the underlying principle of established viewpoint frameworks (4+1, ISO/IEC/IEEE 42010) adapted to cyber-physical concerns that generic software frameworks don't natively address. Maintaining consistency across views, ideally through diagram-as-code and model-based tooling rather than independently-drawn artifacts, and updating documentation within the same iteration as the underlying architectural change, are what keep architecture documentation an accurate, useful engineering tool rather than a stale reference that teams learn to distrust.

**Related Topics**

- Layered and Modular Architectures for Robotic Systems
- Architecture Trade-off Analysis for Cyber-Physical Systems
- Requirements Traceability Across Hardware and Software
- Use Case and Operational Scenario Modeling
- Safety and Hazard-Derived Requirements
- Edge, Onboard, and Cloud Architecture Partitioning