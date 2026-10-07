## Defining Human-Robot Collaboration versus Coexistence and Cooperation

### Overview

Human-Robot Collaboration (HRC) is one term in a cluster of related concepts — coexistence, cooperation, and collaboration — that describe progressively tighter forms of interaction between humans and robots sharing an industrial or service environment. These terms are not interchangeable synonyms; each denotes a distinct spatial, temporal, and functional relationship, and the distinctions carry direct consequences for safety architecture, risk assessment, and system design. Misapplying the terminology in a risk assessment or safety case is a common source of non-compliance with collaborative robotics standards.

### The Interaction Spectrum

Robotic work cells are commonly classified along a spectrum of increasing human-robot proximity and interdependence:

1. **Separation (Caged/Isolated)** — Human and robot never share workspace or time; physical barriers (fencing, light curtains) guarantee no contact is possible.
2. **Coexistence** — Human and robot share a workspace but not a task, and typically not simultaneous occupancy of the same physical zone; their activities are independent.
3. **Cooperation** — Human and robot share a workspace and a common workflow or goal, but perform distinct, sequential, or parallel sub-tasks without direct physical or continuous interaction.
4. **Collaboration** — Human and robot share a workspace, a task, and often simultaneous physical or close-proximity interaction, actively working together toward a shared objective in real time.

This progression is frequently visualized as a ladder of increasing integration.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" font-family="Helvetica, Arial, sans-serif">
<text x="380" y="28" text-anchor="middle" font-size="18" font-weight="bold" fill="#1a1a1a">Interaction Spectrum: Separation to Collaboration (svg_diagram)</text>

<rect x="80" y="60" width="600" height="70" rx="8" fill="#c0392b" opacity="0.15" stroke="#c0392b" stroke-width="2" />
<text x="100" y="85" font-size="15" font-weight="bold" fill="#c0392b">4. Collaboration</text>
<text x="100" y="105" font-size="12" fill="#333">Shared workspace + shared task + simultaneous interaction (e.g., joint part assembly)</text>
<text x="100" y="122" font-size="11" fill="#666">Requires: PFL, SSM, or hand-guiding per ISO 10218-2 / ISO/TS 15066 principles</text>

<rect x="80" y="150" width="600" height="70" rx="8" fill="#e67e22" opacity="0.15" stroke="#e67e22" stroke-width="2" />
<text x="100" y="175" font-size="15" font-weight="bold" fill="#e67e22">3. Cooperation</text>
<text x="100" y="195" font-size="12" fill="#333">Shared workspace + shared workflow, sequential/parallel distinct sub-tasks</text>
<text x="100" y="212" font-size="11" fill="#666">Requires: workflow synchronization, interlocks, zone monitoring</text>

<rect x="80" y="240" width="600" height="70" rx="8" fill="#f1c40f" opacity="0.2" stroke="#d4ac0d" stroke-width="2" />
<text x="100" y="265" font-size="15" font-weight="bold" fill="#9a7d0a">2. Coexistence</text>
<text x="100" y="285" font-size="12" fill="#333">Shared workspace, independent tasks, no direct interaction</text>
<text x="100" y="302" font-size="11" fill="#666">Requires: spatial/temporal separation of activity, basic presence sensing</text>

<rect x="80" y="330" width="600" height="60" rx="8" fill="#27ae60" opacity="0.15" stroke="#27ae60" stroke-width="2" />
<text x="100" y="355" font-size="15" font-weight="bold" fill="#1e8449">1. Separation</text>
<text x="100" y="375" font-size="12" fill="#333">No shared workspace; physical guarding (fences, cages, light curtains)</text>

<line x1="40" y1="380" x2="40" y2="70" stroke="#333" stroke-width="2" marker-end="url(#arrow)" />
<text x="25" y="225" font-size="12" fill="#333" transform="rotate(-90 25 225)">Increasing integration</text>
</svg>

### Formal Definitions

**Coexistence** describes a condition in which a human and a robot occupy the same general workspace or facility but do not share a task, timeline, or workflow dependency. A common example is an AGV (automated guided vehicle) or robotic arm operating in a bay adjacent to a human workstation, where the two never need to be physically proximate at the same moment for either party's task to succeed. Safety measures for coexistence typically rely on **spatial separation**, presence detection, and basic interlocking rather than continuous force or speed monitoring, since direct contact is not an anticipated part of normal operation.

**Cooperation** describes a condition in which the human and robot share a common workflow or goal — for example, a robot placing a part on a fixture that a human subsequently inspects or fastens — but their individual actions are typically **temporally or spatially decoupled**: the robot completes its sub-task and withdraws (or pauses) before the human enters the interaction zone, or vice versa. Cooperation often relies on handoff zones, signaling, and sequencing logic rather than simultaneous physical co-presence. Many "collaborative robot" deployments in industry are, strictly speaking, cooperative rather than truly collaborative under this taxonomy, because the robot and human rarely occupy the same physical space in the same instant.

**Collaboration**, in the strict technical sense used by ISO 10218 and the collaborative robotics standards, describes a condition in which the human and robot **share the same workspace and task simultaneously**, potentially including direct physical contact (as in hand-guiding) or immediate physical proximity with no separation barrier, and where the robot's motion and force behavior are actively constrained or monitored to keep any contact within safe biomechanical limits. Collaboration is the narrowest and most demanding category and is the specific regime that collaborative operation methods (Power and Force Limiting, Speed and Separation Monitoring, Hand Guiding, Safety-Rated Monitored Stop) were designed to enable.

### Why the Distinction Matters

The terminology is not academic — it determines the applicable risk assessment scope and safety architecture:

- A **coexistence** cell may only need presence sensing and basic access control, since contact is not a foreseeable event under normal use.
- A **cooperation** cell must address the transition moments between robot and human activity — handoffs, zone entry/exit — even if simultaneous contact is not intended.
- A **collaboration** cell must treat human-robot contact (or near-contact) as an anticipated, routine event and must apply one or more collaborative operation methods to keep forces, pressures, and speeds within limits validated as biomechanically tolerable.

Misclassifying a cooperative cell as merely "coexistent" can lead to inadequate hazard identification at handoff boundaries. Conversely, over-classifying a coexistent cell as "collaborative" can trigger unnecessary certification overhead and constrain robot performance (e.g., unnecessarily limiting speed or force) without safety benefit. [Inference] In practice, many organizations default to the term "collaborative robot" or "cobot" as a hardware descriptor (a robot *capable* of collaborative operation) regardless of how it is actually deployed, which is a separate usage from the operational classification described here — a cobot can be deployed in a coexistent, cooperative, or truly collaborative configuration depending on the cell design.

### Comparative Summary

| Dimension | Coexistence | Cooperation | Collaboration |
| --- | --- | --- | --- |
| Shared workspace | Yes | Yes | Yes |
| Shared task/goal | No | Yes | Yes |
| Simultaneous occupancy | No (typically) | Rare/transitional | Yes |
| Direct physical interaction | No | Minimal, at handoff | Possible/frequent |
| Primary safety approach | Presence sensing, access control | Sequencing, interlocks, zone logic | PFL, SSM, hand-guiding, SRMS |
| Typical standard focus | General machinery safety (ISO 12100) | ISO 12100 + interlocking guidance | ISO 10218-1/-2 collaborative requirements |

### Example

Consider a final-assembly cell for small electronics:

- **Coexistence configuration**: A robot arm feeds components onto a conveyor in one corner of the cell while a technician assembles unrelated sub-assemblies at a bench across the room. Neither activity depends on or interacts with the other.
- **Cooperation configuration**: The robot places a populated circuit board into a fixture and retracts; a human then approaches, inspects the board, and presses a button to release the fixture for the next cycle. The robot and human never occupy the fixture zone at the same time, but their tasks form one continuous workflow.
- **Collaboration configuration**: The human holds a sub-assembly in place with one hand while the robot, operating in a force-limited mode, drives a fastener into it — both parties occupying the same physical space and acting on the same object at the same instant.

### Related Topics

- History and Evolution from Fixed Automation to Cobotics
- Taxonomy of Human-Robot Interaction Levels
- Core Terminology: Cobot, HRC, HRI, and Shared Workspace
- Caged Industrial Robots versus Collaborative Robots
- Power and Force Limiting (PFL) Techniques
- Speed and Separation Monitoring (SSM)