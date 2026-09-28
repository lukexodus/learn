## Modes of Human-Cobot Interaction from Coexistence to Collaboration


### Overview

The modes of human-cobot interaction describe a formalized spectrum of increasing spatial and temporal coupling between a human worker and a collaborative robot (cobot), ranging from complete physical separation to direct simultaneous physical interaction on a shared task. This spectrum is not merely a conceptual taxonomy; it is codified in the international safety standard ISO/TS 15066, which defines specific collaborative operation types that determine the applicable safety functions, risk assessment requirements, and permissible robot behaviors for each mode. Understanding this spectrum is foundational to designing, deploying, and conducting risk assessments for any human-robot workspace.

### The Interaction Spectrum

Building on the general HRI taxonomy of coexistence, cooperation, and collaboration, the ISO/TS 15066-aligned industrial framework further subdivides interaction into four specific collaborative operation types, layered on top of a baseline of full separation:

```mermaid
graph LR
    A[Separation<br/>caged/fenced] --> B[Coexistence<br/>shared space,<br/>no shared task]
    B --> C[Sequential<br/>Cooperation<br/>shared task,<br/>turn-taking]
    C --> D[Simultaneous<br/>Collaboration<br/>shared task,<br/>concurrent action]
    D --> E[Physical<br/>Contact<br/>collaboration<br/>direct hand-guiding<br/>or shared load]
    style A fill:#d4e8d4
    style B fill:#e8f0fe
    style C fill:#fff4d6
    style D fill:#fde0d0
    style E fill:#fde8e8
```

**Key Points**:

- Increasing rightward movement along this spectrum generally corresponds to increasing safety-function complexity, increasing risk assessment rigor required, and typically decreasing permissible robot speed/force at the point of interaction
- A single workcell may legitimately employ different modes for different phases of a task cycle (e.g., full-speed autonomous operation during coexistence-only phases, transitioning to a slowed, monitored mode during a collaborative handoff phase)

### Separation (Baseline, Non-Collaborative Reference)

In traditional industrial robotics, the human and robot are physically separated by fixed guarding, light curtains, or safety-rated fencing, such that no shared workspace exists during robot operation. This is the baseline against which collaborative modes are defined, and it is explicitly excluded from ISO/TS 15066's collaborative operation definitions, since no human-robot interaction is intended during robot motion.

- **Key Points**:
  - Governed primarily by the general industrial robot safety standard ISO 10218 (both Part 1, robot manufacturer requirements, and Part 2, robot system integration requirements), without invoking the collaborative-specific provisions of ISO/TS 15066
  - Remains the appropriate and often preferable choice for high-speed, high-payload, or high-hazard robotic operations where no genuine task benefit exists from human proximity

### Coexistence

In coexistence, the human and robot share a common workspace or facility but do not interact on a shared task, and typically do not occupy the same physical space simultaneously in a task-relevant way (e.g., a human may walk past or briefly enter the robot's vicinity for unrelated reasons, such as passing through an aisle).

- **Example**: A mobile collaborative robot (AMR-cobot combination) navigates a warehouse floor alongside human pickers who are performing unrelated inventory tasks in the same general area, with the robot rerouting around detected humans
- **Key Points**:
  - Safety in coexistence typically relies on speed and separation monitoring: the robot's speed and/or separation distance from any detected human is continuously monitored and adjusted, potentially triggering a full stop if minimum separation is violated
  - No direct task interdependency exists between the human and robot's actions in this mode

### Sequential Cooperation

In sequential cooperation, the human and robot work on a shared task but take turns acting, such that only one party is actively performing a task-relevant action in the shared zone at any given moment (a form of temporal, rather than simultaneous, task sharing).

- **Example**: A robot places a partially assembled component into a fixture and then retracts to a safe distance; only once the robot has fully retracted does the human enter the shared zone to perform a manual finishing operation on the component, after which the human retreats and the robot resumes
- **Key Points**:
  - Often implemented using a **speed and separation monitoring (SSM)** safety function combined with clearly defined zone-entry logic, ensuring the robot is confirmed stationary or retracted before the human's presence in the shared zone is permitted to proceed with the next cycle
  - Reduces collision risk relative to true simultaneous collaboration, since temporal separation of action, even without full spatial separation, substantially reduces the probability of unplanned contact

### Simultaneous Collaboration (Hand Guiding and Speed and Separation Monitoring)

In simultaneous collaboration, the human and robot may be active concurrently within the same shared workspace, with the robot's motion actively constrained (via reduced speed, monitored separation distance, or both) throughout the shared operation, rather than only at defined turn-taking boundaries.

- **Example**: A cobot arm continuously adjusts its speed in real time based on the measured distance to the nearest tracked human body part, slowing progressively as the human's hand approaches the workpiece the robot is also manipulating, and resuming full speed once the human retreats
- **Key Points**:
  - This mode most directly corresponds to ISO/TS 15066's **Speed and Separation Monitoring (SSM)** collaborative operation type, which mathematically defines a protective separation distance based on relative human/robot velocities, reaction times, and stopping performance
  - Requires more sophisticated sensing (e.g., safety-rated 3D vision, laser scanners) capable of continuously tracking human position relative to the robot in real time, rather than simple binary zone-entry detection

### Physical Contact Collaboration (Hand Guiding and Power and Force Limiting)

The most tightly coupled mode involves intentional or foreseeable direct physical contact between the human and robot as part of normal task execution, most commonly implemented through two ISO/TS 15066-defined collaborative operation types:

- **Hand guiding**: The human physically guides the robot's end effector through a task-relevant motion, typically via a hand-operated device or direct manual force applied to the robot arm, with the robot providing motion assistance (e.g., gravity compensation, guided path constraints) rather than independent autonomous motion
- **Power and Force Limiting (PFL)**: The robot is designed and controlled such that any contact force or pressure it can exert, even in an unplanned collision, remains below biomechanically established injury thresholds for the relevant body region, allowing the robot to operate without speed/separation constraints during genuinely shared, contact-permissive tasks
- **Example (hand guiding)**: An operator manually guides a robot arm through a complex, non-repetitive inspection path along an irregular workpiece surface, with the robot providing compliant assistance rather than independently planning the trajectory
- **Example (power and force limiting)**: A lightweight cobot performs a pick-and-place task directly adjacent to a seated operator's workspace without any speed reduction upon human proximity, relying instead on inherently limited joint torque and force such that any incidental contact remains within ISO/TS 15066's specified biomechanical limits for that body region

**Key Points**:

- PFL is the collaborative operation type most associated in industry usage with the term "cobot," since it enables the cage-free, proximity-tolerant operation most visibly distinct from traditional industrial robotics
- PFL does not mean "collision is impossible"; it means that any collision that does occur is engineered to remain below injury-causing force/pressure thresholds for the applicable body region, a substantively different safety strategy than avoidance-based modes (SSM, sequential cooperation)

### Comparative Table

| Mode | Spatial Separation | Temporal Coupling | Primary Safety Mechanism | Typical Sensing Requirement |
| --- | --- | --- | --- | --- |
| Separation (baseline) | Full (fenced/caged) | None (no interaction) | Fixed guarding, interlocks | Perimeter guarding, light curtains |
| Coexistence | Shared space, no shared task | None | Speed/separation monitoring | Presence/zone detection |
| Sequential Cooperation | Shared space, shared task | Turn-taking (temporal separation) | Confirmed robot stop/retract before human entry | Zone-entry detection, robot position confirmation |
| Simultaneous Collaboration | Shared space, shared task | Concurrent, distance-modulated | Speed and Separation Monitoring (SSM) | Continuous real-time human position tracking |
| Physical Contact Collaboration | Shared space, shared task | Concurrent, contact-permissive | Power and Force Limiting (PFL) / Hand Guiding | Force/torque sensing, compliant joint design |

### Risk Assessment Implications Across Modes

Each mode along the spectrum requires a distinct risk assessment approach, generally following the collaborative robot risk assessment process (covered elsewhere in this chapter):

```mermaid
graph TD
    A[Select Interaction Mode] --> B{Contact<br/>Foreseeable?}
    B -- No --> C[SSM or<br/>Sequential Cooperation]
    B -- Yes --> D[Power and Force Limiting<br/>or Hand Guiding]
    C --> E[Verify separation distance<br/>calculation per ISO/TS 15066]
    D --> F[Verify contact force/pressure<br/>against biomechanical limit tables]
    E --> G[Validate via measurement<br/>and functional testing]
    F --> G
```

**Key Points**:

- The choice of interaction mode is not purely a safety decision; it is fundamentally a task-design decision, since the required task interdependency (does the task genuinely require simultaneous human-robot action, or can it be sequenced?) should drive mode selection, with simpler modes preferred wherever the task permits, consistent with the general safety-engineering principle of favoring inherent risk reduction over more complex mitigations
- Mixed-mode operation within a single cell (e.g., high-speed autonomous coexistence during most of a cycle, transitioning to PFL collaboration only during a specific handoff sub-task) is common in mature industrial deployments and requires the risk assessment to separately validate each mode's transition logic, not merely each mode in isolation

### Application to Automation and the Human Side of Automation

The interaction mode spectrum has direct implications for the broader human factors and automation themes of this course:

- Each increase in interaction coupling (moving rightward along the spectrum) increases the demand on the human's situational awareness and trust calibration, since simultaneous collaboration and physical contact modes require the operator to maintain an accurate real-time mental model of robot intent without the reassurance of physical guarding
- Motion legibility and communication design (discussed in the foundations of human-robot interaction) become progressively more safety-critical as interaction mode advances toward simultaneous collaboration and physical contact, since the human's ability to anticipate robot motion substitutes, in part, for the physical separation present in less-coupled modes
- The out-of-the-loop performance risk is particularly relevant to sequential cooperation and coexistence modes, where extended periods of robot-only operation between human interaction turns can reduce operator vigilance precisely when the transition back to human-active phases requires renewed attention

### Related Topics

- Foundations of human-robot interaction (general HRI taxonomy and trust/communication concepts)
- Collaborative robot safety standards including ISO 10218 and ISO/TS 15066
- Speed and Separation Monitoring (SSM) protective distance calculation methods
- Power and Force Limiting (PFL) biomechanical injury threshold tables
- Collaborative robot risk assessment methodology
- Motion legibility and predictable trajectory design for shared workspaces
- Safety-rated sensing technologies for human detection and tracking