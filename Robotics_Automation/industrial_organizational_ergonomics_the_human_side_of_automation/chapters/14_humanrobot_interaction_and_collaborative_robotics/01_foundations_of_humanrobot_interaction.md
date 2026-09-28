## Foundations of Human-Robot Interaction


### Overview

Human-Robot Interaction (HRI) is the interdisciplinary field concerned with understanding, designing, and evaluating robotic systems for use by or with humans, drawing on robotics, cognitive science, ergonomics, psychology, and human factors engineering. Unlike traditional industrial automation, which historically isolated robots from humans behind physical guarding for safety, contemporary HRI addresses robots that share workspace, communicate, and actively collaborate with human operators, requiring a distinct set of design principles, interaction models, and evaluation methods beyond those developed for conventional human-machine interfaces.

### Defining Human-Robot Interaction

HRI is commonly defined as the study of interactions between humans and robots, encompassing the design of robot behavior, morphology, and communication modalities that make such interactions safe, efficient, natural, and trustworthy. It is distinguished from general human-computer interaction (HCI) by several factors:

- **Physical embodiment**: Robots occupy physical space, can exert force, and can cause physical harm, introducing safety considerations largely absent from screen-based HCI
- **Autonomy and agency**: Robots often act with some degree of independent decision-making, requiring humans to form and maintain a mental model of the robot's intentions and capabilities, distinct from a passive tool
- **Spatial and temporal dynamics**: Interactions frequently involve shared physical space and real-time coordination of movement, introducing considerations such as proxemics (the use of physical space) not typically central to screen-based interfaces

```mermaid
graph TD
    A[Human-Robot Interaction] --> B[Physical Embodiment]
    A --> C[Autonomy and Agency]
    A --> D[Spatial-Temporal Dynamics]
    B --> E[Safety: contact forces,<br/>physical hazards]
    C --> F[Mental models of<br/>robot intention/capability]
    D --> G[Proxemics, shared<br/>workspace coordination]
```

### Taxonomy of Robot Interaction Types

HRI research commonly classifies interactions along several dimensions, most centrally the degree of physical and temporal coupling between human and robot:

- **Coexistence**: Human and robot share the same space but do not interact directly or simultaneously on a shared task (e.g., a robot operating in a caged cell adjacent to a human workstation)
- **Cooperation**: Human and robot work on related tasks in shared space, potentially sequentially, without direct physical contact or tight synchronization
- **Collaboration**: Human and robot work jointly and simultaneously on a shared task, often with direct physical interaction or tightly coordinated timing (this is the domain most associated with "collaborative robots" or cobots)

This taxonomy generally aligns with the classification used in the ISO/TS 15066 technical specification for collaborative robot safety (covered further in this chapter's discussion of collaborative robot safety standards), which defines specific collaborative operation modes.

```mermaid
graph LR
    A[Coexistence<br/>shared space, no interaction] --> B[Cooperation<br/>shared space, related tasks]
    B --> C[Collaboration<br/>shared task, tight coupling]
    style A fill:#e8f0fe
    style B fill:#fff4d6
    style C fill:#fde8e8
```

### Levels of Robot Autonomy

A foundational concept in HRI, adapted from broader human-automation interaction literature (e.g., Sheridan and Verplank's levels of automation), describes a spectrum of robot autonomy relative to human control:

| Level | Description |
| --- | --- |
| Manual/Teleoperation | Human directly controls all robot actions in real time |
| Shared control | Human and robot jointly control the task, with the robot assisting or constraining human input |
| Supervisory control | Robot executes tasks autonomously; human monitors and intervenes as needed |
| Full autonomy | Robot operates without real-time human oversight for the task in question |

**Key Points**:

- Most industrial collaborative robot deployments today operate primarily at the shared control or supervisory control levels rather than full autonomy, given current technical and regulatory constraints
- The appropriate level of autonomy for a given task is not simply "more is better"; excessive autonomy without adequate transparency can produce the same automation surprises and out-of-the-loop performance problems documented in broader human-automation interaction research

### Core HRI Design Dimensions

**Communication Modalities**

Robots communicate intent and state to humans through multiple channels, often combined:

- **Explicit communication**: Deliberate signals such as status lights, screen displays, auditory alerts, or synthesized speech
- **Implicit communication**: Signals conveyed through the robot's motion itself, such as legible, predictable trajectories that allow a human to anticipate the robot's next action without explicit signaling (sometimes termed "motion legibility")

**Trust and Mental Models**

Human trust in a robot, and the accuracy of the human's mental model of the robot's capabilities and intentions, are central determinants of both safety and interaction efficiency. Miscalibrated trust can manifest as:

- **Overtrust/complacency**: The human assumes the robot will behave correctly or safely beyond its actual demonstrated or specified capability, potentially leading to reduced vigilance and delayed intervention when the robot behaves unexpectedly
- **Undertrust/disuse**: The human unnecessarily limits or avoids using robot capabilities due to excessive caution, reducing the efficiency gains the robot was intended to provide

**Key Points**:

- These trust failure modes directly parallel automation complacency and automation disuse documented in the broader human-automation interaction literature, reinforcing that HRI is best understood as a specialized subset of the human-automation interaction problem space, distinguished primarily by physical embodiment
- Calibrated trust, where the human's confidence in the robot matches its actual reliability and capability boundaries, is a central design goal, often supported by transparent communication of the robot's confidence or intent

### Proxemics in HRI

Proxemics, originally developed by anthropologist Edward Hall to describe human use of interpersonal space, has been adapted extensively in HRI to describe appropriate robot approach distances, orientation, and movement patterns relative to humans. Robots that violate expected proxemic norms (approaching too closely, too quickly, or from unexpected angles) can produce discomfort, distrust, or startle responses, independent of whether any actual physical safety threshold has been violated.

**Key Points**:

- Proxemic comfort zones vary by culture, task context, and individual differences, and industrial HRI design must account for this variability rather than assuming a single universal comfort distance
- Perceived safety (how safe a human feels) and objective safety (measured contact forces, compliance with safety standards) are related but distinct design targets; both matter for adoption and sustained use of collaborative robots in practice

### The Uncanny Valley and Robot Morphology

For robots with any degree of anthropomorphic or zoomorphic design, the uncanny valley hypothesis (originally proposed by Masahiro Mori) describes a non-monotonic relationship between a robot's human-likeness and human comfort: as human-likeness increases, comfort/affinity generally increases, but at a certain point of near-but-imperfect human resemblance, comfort drops sharply into a discomfort "valley" before rising again at full human indistinguishability.

```mermaid
graph LR
    A[Low Human-Likeness<br/>Industrial arm] -->|increasing affinity| B[Moderate Human-Likeness<br/>Simple humanoid features]
    B -->|sharp drop: Uncanny Valley| C[High but Imperfect<br/>Human-Likeness]
    C -->|recovery| D[Indistinguishable<br/>from Human]
```

**Key Points**:

- Most industrial collaborative robots deliberately avoid highly anthropomorphic design specifically to avoid uncanny valley effects and to set appropriate (lower) expectations about the robot's social and cognitive capabilities
- The uncanny valley remains a debated and only partially empirically validated hypothesis in HRI research; its practical design implication (avoid ambiguous, near-human appearance) is more consistently supported than the precise shape of the underlying psychological curve [Inference: this reflects an ongoing academic discussion regarding the empirical robustness of Mori's original hypothesis].

### Evaluation Methods in HRI

HRI research and industrial deployment evaluation draw on a combination of methods:

- **Objective performance metrics**: Task completion time, error rates, physical contact force measurements, robot downtime due to safety stops
- **Subjective measures**: Standardized questionnaires assessing trust (e.g., trust-in-automation scales adapted for robots), perceived safety, workload (e.g., NASA-TLX), and usability
- **Physiological measures**: Heart rate variability, galvanic skin response, and eye-tracking, used in research settings to assess stress or attentional allocation during human-robot interaction, though less common in routine industrial evaluation
- **Behavioral observation**: Direct observation of human avoidance behaviors, hesitation, or compensatory movements around the robot, which can reveal discomfort or miscalibrated trust not captured by task performance metrics alone

### Comparative Table: HRI vs. Traditional Human-Automation Interaction

| Dimension | Traditional Human-Automation Interaction | Human-Robot Interaction |
| --- | --- | --- |
| Embodiment | Often abstract (software, displays) | Physical, occupies real space |
| Primary hazard | Cognitive (mode confusion, complacency) | Cognitive AND physical (contact, force) |
| Spatial factors | Generally not applicable | Proxemics, shared workspace |
| Communication | Primarily via displays/alarms | Displays, motion legibility, sound, sometimes speech |
| Trust calibration | Based on system reliability/transparency | Based on reliability, transparency, AND perceived physical safety |
| Design reference standards | IEC 61508 and domain-specific automation standards | ISO 10218, ISO/TS 15066 (collaborative robotics), plus automation standards |

### Application to Automation and the Human Side of Automation

HRI foundations connect directly to the broader human-automation interaction themes in this course, while introducing physical embodiment as a distinguishing complication:

- Trust miscalibration mechanisms (overtrust, undertrust) documented in general automation research apply directly to collaborative robots, but the consequences of overtrust are amplified by the physical presence of the robot: a complacent operator near a moving robot faces a direct physical hazard, not merely a degraded task outcome
- Motion legibility (a robot moving in ways a human can anticipate) is the HRI-specific analog of automation transparency in supervisory control systems; both aim to keep the human's mental model synchronized with the actual system state, reducing the risk of automation/robot surprises
- The levels-of-autonomy framework in HRI directly parallels the Sheridan-Verplank levels of automation used in general automation ergonomics, situating collaborative robotics as a specialized, physically embodied case within the broader discipline of human-automation interaction covered throughout this course
- Out-of-the-loop performance risk, well documented in supervisory control of automated systems, applies to robot supervision as well: operators monitoring largely autonomous collaborative robots over extended periods may experience reduced vigilance, directly relevant to the safety case for collaborative robot deployments discussed later in this chapter

### Worked Example: HRI Design for a Collaborative Assembly Station

A collaborative robot arm assists a human worker in assembling small electronic components at a shared table.

- **Communication design**: The robot signals its next intended action via a projected light indicator on the table surface before moving (explicit communication) combined with a slow, smooth approach trajectory toward the handoff zone (implicit communication via motion legibility)
- **Proxemic design**: The robot's approach speed automatically decreases as the human's hand enters a defined proximity zone, addressing both objective safety (reduced kinetic energy) and perceived safety (avoiding an abrupt, startling approach)
- **Trust calibration design**: A simple status indicator distinguishes "autonomous operation" from "paused, awaiting human handoff" states, preventing the operator from either ignoring the robot during genuinely autonomous operation (risking missed handoff timing) or hovering unnecessarily during safe autonomous phases (reducing efficiency)
- **Morphology choice**: The robot arm uses a simple, clearly mechanical (non-anthropomorphic) end effector design, deliberately avoiding uncanny valley risk and setting appropriately modest expectations about the robot's social/cognitive sophistication

### Related Topics

- Collaborative robot safety standards including ISO 10218 and ISO/TS 15066
- Levels of automation and supervisory control (Sheridan-Verplank framework)
- Out-of-the-loop performance and automation complacency
- Trust in automation and calibration of human reliance on automated systems
- Proxemics and spatial design in shared human-robot workspaces
- Motion legibility and predictable robot trajectory design
- NASA-TLX and other workload assessment instruments for HRI evaluation