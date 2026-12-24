## Taxonomy of Human-Robot Interaction Levels

### Overview

Human-Robot Interaction (HRI) taxonomies provide structured frameworks for classifying how humans and robots relate to one another across multiple independent dimensions — not merely proximity, but also autonomy allocation, communication modality, and role structure. While the coexistence/cooperation/collaboration spectrum classifies interaction by workspace and task sharing, a fuller taxonomy of HRI levels also incorporates the degree of robot autonomy, the human's role (operator, supervisor, teammate, bystander), and the temporal structure of the interaction. This item formalizes those additional dimensions.

### Dimension 1: Levels of Robot Autonomy

A widely used framework, adapted from human-automation interaction research (notably Sheridan's levels of automation, later applied to robotics), describes a spectrum from full human control to full robot autonomy:

1. **Manual/Teleoperated** — The robot performs no independent decision-making; every motion is directly commanded by a human operator in real time.
2. **Supervised Autonomy** — The robot executes pre-programmed or learned behaviors autonomously, but a human monitors execution and can intervene or approve key decisions.
3. **Shared Control** — Human and robot both contribute to a single control signal simultaneously (e.g., hand-guiding with force assistance, or blended teleoperation).
4. **Traded Control** — Control authority passes explicitly between human and robot at defined points, with only one party in control at any given instant (e.g., robot performs a sub-task autonomously, then hands back control for the next step).
5. **Full Autonomy** — The robot completes tasks independently within its operating envelope, with human involvement limited to goal-setting or exception handling.

[Inference] In practice, most industrial cobot deployments cluster around levels 2–4 (supervised autonomy, shared control, and traded control), since fully manual teleoperation is inefficient for repetitive tasks and full autonomy remains constrained by safety and perception limitations in unstructured environments.

### Dimension 2: Human Role in the Interaction

- **Operator** — Directly commands or teaches the robot (e.g., via hand-guiding, teach pendant, or teleoperation).
- **Supervisor** — Monitors robot execution, intervenes on exceptions, but does not continuously direct motion.
- **Teammate/Collaborator** — Actively works alongside the robot toward a shared physical task in real time, as in true collaboration.
- **Bystander** — Present in or near the robot's operating environment without functional involvement in its task (e.g., a passerby in a shared facility aisle); relevant primarily for safety zone design, not task interaction.
- **Maintainer** — Interacts with the robot outside normal production operation, typically in a reduced-speed or locked-out mode, for servicing or reconfiguration.

### Dimension 3: Interaction Proximity and Task Sharing (Cross-Reference)

This dimension corresponds to the coexistence/cooperation/collaboration spectrum: separation, coexistence, cooperation, and collaboration, ordered by increasing spatial and task interdependence. Refer to that classification for full detail; it is treated here as one axis of the broader taxonomy rather than restated in full.

### Dimension 4: Communication Modality

Interaction levels can also be classified by the channel through which human and robot exchange information:

- **Implicit/Physical** — Communication occurs only through physical contact or force (e.g., hand-guiding, collision response); no explicit signaling.
- **Indicator-Based** — Robot communicates state via simple visual/audible signals (status LEDs, tones) without rich semantic content.
- **Structured Command Interfaces** — Discrete command input via teach pendant, button, or touchscreen; not natural or continuous.
- **Natural Multimodal Interaction** — Speech, gesture, gaze, and/or haptic feedback used bidirectionally, approaching human-human communication richness.

### Combined Taxonomy Structure

These dimensions are independent and can be combined to describe any given interaction precisely. For example, "supervised autonomy, teammate role, collaborative proximity, indicator-based communication" fully characterizes a specific class of deployment distinct from "shared control, operator role, cooperative proximity, structured command interface."

```mermaid
flowchart TD
    A[HRI Taxonomy] --> B[Autonomy Level]
    A --> C[Human Role]
    A --> D[Proximity/Task Sharing]
    A --> E[Communication Modality]

    B --> B1[Manual/Teleoperated]
    B --> B2[Supervised Autonomy]
    B --> B3[Shared Control]
    B --> B4[Traded Control]
    B --> B5[Full Autonomy]

    C --> C1[Operator]
    C --> C2[Supervisor]
    C --> C3[Teammate]
    C --> C4[Bystander]
    C --> C5[Maintainer]

    D --> D1[Separation]
    D --> D2[Coexistence]
    D --> D3[Cooperation]
    D --> D4[Collaboration]

    E --> E1[Implicit/Physical]
    E --> E2[Indicator-Based]
    E --> E3[Structured Command]
    E --> E4[Natural Multimodal]
```

### Practical Application: Classifying a Deployment

**Example** — A collaborative assembly cell where an operator hand-guides a robot through a new weld path once per shift change, after which the robot executes autonomously while a technician nearby performs unrelated bench work, receiving only a status LED when the robot pauses for a fault:

- Autonomy level: **Shared Control** during teaching, **Supervised Autonomy** during production.
- Human role: **Operator** during teaching, **Bystander/Supervisor** during production.
- Proximity: **Collaboration** during teaching (hand-guiding requires simultaneous contact), **Coexistence** during production.
- Communication modality: **Implicit/Physical** during teaching, **Indicator-Based** during production.

This illustrates a key insight: a single physical cell can occupy multiple taxonomy positions depending on the operating phase, and safety/design requirements should be assessed per-phase rather than for the cell as a monolithic whole.

### Key Points

- HRI taxonomy is multi-dimensional; proximity/task-sharing (coexistence–cooperation–collaboration) is only one axis, not the complete classification.
- Autonomy level and human role are independent of proximity — a robot can be highly autonomous while still physically collaborating with a human, or manually teleoperated while spatially separated.
- Real-world deployments often shift between taxonomy positions across different operating phases (teaching, production, maintenance), and safety analysis should be scoped accordingly.
- Communication modality richness is a design lever independent of safety classification, though richer modalities (natural multimodal interaction) often support higher trust and situational awareness in collaborative contexts.

### Related Topics

- Defining Human-Robot Collaboration versus Coexistence and Cooperation
- Shared and Traded Control Frameworks
- Core Terminology: Cobot, HRC, HRI, and Shared Workspace
- Multimodal Interaction Design Principles
- Trust Calibration in Human-Robot Teams