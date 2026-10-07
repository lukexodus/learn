## Core Terminology: Cobot, HRC, HRI, and Shared Workspace

### Overview

Precise terminology is foundational to reading standards, technical literature, and vendor documentation in collaborative robotics correctly. Several terms are frequently used loosely or interchangeably in informal contexts despite having distinct formal meanings. This item defines the core vocabulary and clarifies common points of confusion.

### Cobot (Collaborative Robot)

**Definition**: A robot designed and constructed for direct interaction with a human within a defined collaborative workspace, typically incorporating inherent or controlled safety features (compliance, force/torque sensing, limited speed/force output) that permit operation without complete physical separation from humans.

Key clarifications:

- "Cobot" is fundamentally a **hardware/capability descriptor** — it describes a robot's design intent and safety features, not a guarantee of how it is actually deployed. A cobot can still be installed in a fully caged, non-collaborative configuration if the application demands full speed and payload with no safety mode engaged.
- Conversely, deployment of a cobot in "collaborative mode" specifically requires that the applicable collaborative operation method (Power and Force Limiting, Speed and Separation Monitoring, Hand Guiding, or Safety-Rated Monitored Stop) be active and validated for that application — simply owning a cobot does not automatically satisfy collaborative safety requirements.
- The term's origin, as covered under the evolution of cobotics, predates current usage: it was coined in the mid-1990s for a distinct class of passive, human-powered assistive devices, and its meaning shifted substantially with the emergence of powered, force-limited commercial arms from the late 2000s onward.

### HRC (Human-Robot Collaboration)

**Definition**: The operational condition or field of practice in which humans and robots work together, sharing a task and often a workspace, with the robot's behavior actively constrained or coordinated to support safe, effective joint activity.

Key clarifications:

- HRC refers to the **activity or discipline**, not a piece of hardware. A facility "practices HRC" or "has an HRC cell"; a robot is a "cobot," not "an HRC."
- HRC is the narrowest term on the coexistence–cooperation–collaboration spectrum — strictly, only interactions meeting the "collaboration" definition (shared task, simultaneous occupancy, potential direct contact) constitute HRC in the precise sense, though the term is sometimes used loosely in industry to describe the entire field including cooperative and coexistent deployments.
- As a field, HRC draws on robotics, control theory, human factors, cognitive science, and safety engineering — it is inherently interdisciplinary rather than a purely mechanical or purely software discipline.

### HRI (Human-Robot Interaction)

**Definition**: The broader academic and engineering discipline studying how humans and robots communicate, coordinate, and influence one another's behavior, encompassing collaboration but also extending to non-collaborative interactions such as teleoperation, social robotics, and human-supervised autonomous systems.

Key clarifications:

- HRI is the **superset discipline**; HRC is a specific application domain within HRI focused on physical, task-based collaboration, typically in industrial or professional settings.
- HRI research also covers domains outside industrial cobotics entirely — social robots, service robots, assistive robots for eldercare, and human-swarm interaction all fall under HRI but are not necessarily HRC.
- In academic literature, "HRI" often refers specifically to the research community and conference (the ACM/IEEE International Conference on Human-Robot Interaction), which studies interaction broadly rather than industrial collaboration specifically.

### Shared Workspace

**Definition**: The physical volume in which both a human and a robot may be simultaneously or sequentially present during normal operation, as distinct from the robot's full reachable workspace (which may extend beyond any area a human is expected to enter).

Key clarifications:

- A shared workspace is not identical to the robot's entire kinematic reach — many collaborative cells define a shared workspace as a **subset** of the robot's reach, with the remainder restricted from human entry by other means (barriers, zone monitoring).
- The term is central to risk assessment: ISO 12100-based hazard identification is scoped specifically to the shared workspace boundary, since hazards outside it (in the robot's exclusive zone) may be addressed by conventional guarding rather than collaborative safety methods.
- Shared workspace definition interacts directly with Speed and Separation Monitoring: SSM systems often define **dynamic** shared-workspace boundaries that expand or contract based on relative human-robot distance and speed, rather than a single fixed zone.

### Terminology Relationship Map

```mermaid
flowchart TD
    HRI["HRI (Human-Robot Interaction)<br/>Broad discipline: all human-robot interaction"] --> HRC["HRC (Human-Robot Collaboration)<br/>Subfield: shared task, shared workspace"]
    HRI --> Social["Social/Assistive Robotics<br/>(outside HRC scope)"]
    HRI --> Teleop["Pure Teleoperation<br/>(outside HRC scope)"]
    HRC --> Cobot["Cobot<br/>Hardware enabling collaborative operation"]
    HRC --> SW["Shared Workspace<br/>Physical zone of human-robot co-presence"]
    Cobot --> SW
```

### Common Misconceptions

- **"A cobot is automatically safe to work next to."** Incorrect — safety depends on correct application of a validated collaborative operation method for the specific task, payload, speed, and environment; the hardware alone does not guarantee safety without a completed risk assessment.
- **"HRC and HRI mean the same thing."** Incorrect — HRI is the broader field; HRC is a specific application area within it focused on task-sharing collaboration.
- **"Shared workspace equals the robot's full reach."** Incorrect — shared workspace is typically a deliberately scoped subset of the robot's kinematic envelope, and may be dynamically defined rather than static.
- **"Any robot marketed as collaborative satisfies collaborative safety requirements out of the box."** Incorrect — the applicable standard (ISO 10218-1/-2) requires application-specific validation; a cobot is a component of a compliant system, not a compliant system by itself.

### Key Points

- Cobot = hardware; HRC = the activity/practice; HRI = the overarching research and engineering discipline; Shared Workspace = the specific physical zone where human-robot co-presence occurs.
- These four terms sit in a strict containment relationship: HRI ⊃ HRC, and Cobot + Shared Workspace are the components that, together with an active collaborative operation method, enable HRC to occur safely.
- Precise use of this terminology is a prerequisite for correctly interpreting ISO 10218-1/-2, ISO 12100, and related standards, which assign specific technical requirements to specific terms.

### Related Topics

- Defining Human-Robot Collaboration versus Coexistence and Cooperation
- Taxonomy of Human-Robot Interaction Levels
- Caged Industrial Robots versus Collaborative Robots
- ISO 12100 Risk Assessment Methodology
- Speed and Separation Monitoring (SSM)