## Collaborative Robotics (Cobots)


### Definition and Distinction from Traditional Industrial Robotics

A collaborative robot (cobot) is a robot architecturally and functionally designed to operate in a shared workspace with humans without the fixed physical guarding (fences, light curtains as the sole safety mechanism) that traditional industrial robots require. This is a fundamental architectural departure, not merely a marketing distinction: where traditional industrial robot safety architecture achieves safety primarily through physical separation (excluding humans from the robot's operating envelope entirely), collaborative robot architecture must achieve safety through the robot's own behavior — sensing, speed/force limiting, and responsive stopping — while a human is present within reach of the robot. This shifts substantial safety-architecture responsibility from the facility layout (fencing, interlocked gates) onto the robot's own control system, sensing, and mechanical design.

### Regulatory Framework: A Significant Recent Change

The governing standards landscape for collaborative robotics changed materially in 2025 and is directly relevant to any current architectural discussion. ISO 10218-1:2025 and ISO 10218-2:2025 came into force on April 1, 2025, the first update to the core robot-safety standard since 2011. The change most consequential for this item: ISO/TS 15066:2016 no longer exists as a standalone technical specification, its power-and-force-limiting and collaborative-application requirements folded directly into the revised ISO 10218 series, alongside newly added cybersecurity and functional-safety requirements. Prior to this revision, ISO/TS 15066:2016 was a technical specification supplementing ISO 10218-1 and ISO 10218-2 without replacing them, and the two documents were understood as doing different jobs — ISO 10218 setting safety requirements for the robot and integrated cell generally, ISO/TS 15066 adding collaborative-specific detail including the collaboration modes and biomechanical contact force/pressure limits. [Collaborative Robot Safety Standards 2026: ISO 10218:2025 +3](https://www.evsint.com/collaborative-robot-safety-standards-2026-iso-10218-2025-ts-15066/)

For any architecture being specified or reviewed today, ISO 10218-2:2025 is the governing document for new installations commissioned after the 2025 update, while existing ISO/TS 15066 documentation remains valid for legacy assessments but should be reviewed against the updated standard at the next scheduled risk-assessment cycle. In the United States specifically, ANSI/A3 R15.06-2025 is the current path for US facilities, already carrying the ISO 10218-2:2025 content that absorbed ISO/TS 15066, replacing the prior practice of complying with R15.06-2012 and separately bolting on ISO/TS 15066 for collaborative requirements. [EVS Robot](https://www.evsint.com/industrial-robot-safety-standards-iso-10218-ce-marking-2026/)[Inmotion](https://www.inmotion.global/resources/cobot-safety/collaborative-robot-safety-standards/)

```mermaid
graph TD
    A["Pre-2025: ISO 10218-1/2:2011 (svg_diagram)"] --> B["+ ISO/TS 15066:2016 - separate collaborative supplement (svg_diagram)"]
    C["2025 Revision"] --> D["ISO 10218-1:2025 + ISO 10218-2:2025 (svg_diagram)"]
    D --> E["Absorbs PFL and collaborative requirements directly (svg_diagram)"]
    D --> F["Adds cybersecurity requirements (svg_diagram)"]
    D --> G["Adds functional-safety requirements (svg_diagram)"]
    B -.superseded by.-> D
```

[Inference] Given how recently this transition occurred, architecture documentation, training materials, and even some manufacturer literature still in circulation may reference ISO/TS 15066 as a standalone document; any current cobot architecture work should confirm which edition of the standard framework a given robot's certification and a given facility's risk assessment are actually built against, since the two frameworks — while substantially overlapping in content — are not interchangeable citations going forward.

### Responsibility Split: Manufacturer vs. Integrator

The standards framework maintains a clear architectural division of responsibility that shapes how a collaborative cell is actually designed and validated: the robot supplier certifies the arm to ISO 10218-1, while the integrator or end user is responsible for the risk assessment of the complete application. A cobot certified to ISO 10218-1 has safety-rated functions — monitored stop, speed and force limiting, safety zones — built and validated at the factory, but this certification covers the robot arm and controller in isolation; it does not, by itself, certify safety of the complete cell. Part 1 addresses the robot itself, Part 2 addresses the integrated system — meaning cell-level safety architecture (end-effector selection, workpiece characteristics, layout, and the specific task being performed) remains a distinct engineering responsibility that a compliant robot alone does not discharge. [Cobot Safety Standards 2026: ISO 10218 vs 15066 +2](https://www.evsrobot.com/cobot-safety-standards-iso-10218-vs-iso-ts-15066-buyers-guide.html)

This distinction has a direct and frequently underappreciated architectural consequence, echoed in field experience: a collaborative robot is not inherently safe — it is designed to enable safe collaboration, but a sharp gripper, a heavy part, or high speed can still injure a person, and safety is a property of the whole application: the robot, the end-effector, the workpiece, the speed, and the layout together. A collaborative cell is assessed as one machine under ISO 10218-2, with the process identifying hazards across the whole swept volume, including tooling and part, and applying the collaborative method and any additional measures needed to bring risk to an acceptable level. Consistent with this, practical field experience reported in current industry guidance notes that after commissioning many cells, the hazards that surface are rarely the robot body itself, but rather gripper edges, pinch points between the part and fixtures, and other energy sources introduced by the specific application. [Collaborative Robot Safety: ISO/TS 15066 Guide (2026) +2](https://www.evsint.com/collaborative-robot-safety-iso-ts-15066-risk-assessment-2026/)

### The Four Collaborative Operation Modes

The standards framework defines four distinct architectural approaches to enabling human-robot workspace sharing, and ISO 10218 and its supporting collaborative-safety content set out four collaborative methods: safety-rated monitored stop, hand guiding, speed and separation monitoring, and power and force limiting, with the right method depending on how closely people and the robot share space, and on the tooling and part the robot carries. [EVS Robot](https://www.evsint.com/collaborative-robot-safety-iso-ts-15066-risk-assessment-2026/)[EVS Robot](https://www.evsint.com/collaborative-robot-safety-iso-ts-15066-risk-assessment-2026/)

```mermaid
graph TB
    Modes["Four Collaborative Modes (svg_diagram)"] --> SRMS["Safety-Rated Monitored Stop (svg_diagram)"]
    Modes --> HG["Hand Guiding (svg_diagram)"]
    Modes --> SSM["Speed and Separation Monitoring (svg_diagram)"]
    Modes --> PFL["Power and Force Limiting (svg_diagram)"]
    SRMS --> SRMSNote["Robot halts fully when human enters zone (svg_diagram)"]
    HG --> HGNote["Robot moves only via direct operator manual guidance (svg_diagram)"]
    SSM --> SSMNote["Speed scales inversely with measured separation distance (svg_diagram)"]
    PFL --> PFLNote["Contact force/pressure bounded below injury thresholds (svg_diagram)"]
```

#### Safety-Rated Monitored Stop

The robot halts completely and holds position whenever a human is detected within a defined collaborative workspace, resuming motion only once the workspace is clear — architecturally the simplest of the four modes since it requires no continuous force or distance modulation during actual human presence, only reliable detection and a safety-rated stop function, but at the cost of zero productive robot motion whenever a human is present in the shared zone.

#### Hand Guiding

The robot moves only in direct response to an operator physically manipulating it (typically via a dedicated hand-guiding device or direct manual force applied to the end-effector), used for tasks requiring precise human-directed positioning — programming by demonstration, fine manual adjustment — where the robot's own autonomous motion is deliberately suppressed in favor of direct, continuous human kinesthetic control, architecturally distinct from the teleoperation interfaces discussed elsewhere in this chapter in that the human is in direct physical contact with the robot rather than operating through a remote input device.

#### Speed and Separation Monitoring (SSM)

The robot's speed is continuously modulated as an inverse function of the measured distance between the robot and the nearest detected human, slowing as separation decreases and stopping entirely if separation falls below a minimum safe threshold, then resuming speed as separation increases — this requires reliable, low-latency distance/presence sensing (commonly safety-rated vision systems, laser scanners, or radar-based sensing) integrated as a safety-rated function into the robot's control architecture, and is architecturally more complex than a simple monitored stop since it requires continuous, real-time distance measurement and speed recalculation rather than a binary presence/absence decision.

#### Power and Force Limiting (PFL)

The robot's inherent mechanical and control-system design bounds the force and pressure it can exert on contact with a human body below injury-causing thresholds, enabling genuinely fenceless, continuous operation in shared proximity without requiring the robot to stop or slow in response to human presence — the mode most associated with the popular conception of a "cobot." Power and force limiting relies on biomechanical limits — the maximum force and pressure for each part of the body — which the robot must not exceed on contact, and this is what allows fenceless operation, though it constrains speed and force, which is why high-throughput tasks often cannot stay within PFL limits and instead move to speed-and-separation or full guarding. This constraint is a direct architectural trade-off: PFL's fenceless operability comes at the cost of throughput and payload capacity relative to a traditionally guarded, full-speed industrial robot, meaning the choice of collaborative mode is frequently as much a productivity-versus-safety-architecture decision as a pure safety decision. [EVS Robot](https://www.evsint.com/collaborative-robot-safety-iso-ts-15066-risk-assessment-2026/)

### Sensing Architecture for Collaborative Operation

Both SSM and PFL modes depend on real-time sensing infrastructure that extends the middleware and real-time control principles discussed earlier in this curriculum into a safety-rated context — sensor data feeding safety functions must meet functional-safety requirements (deterministic, bounded-latency processing, redundancy or diagnostic coverage appropriate to the required safety integrity level) beyond what a purely functional (non-safety) sensor pipeline requires. Recent technical literature on this topic references vision-based protective devices and dynamic speed and separation monitoring concepts as active areas of both standards development and control-systems research, including approaches such as embedding safety compliance directly into robot motion control via control barrier functions — an architectural pattern that integrates the safety constraint directly into the robot's real-time motion-generation algorithm rather than treating safety monitoring as an entirely separate, bolted-on supervisory layer, conceptually related to the real-time software design watchdog and fail-safe patterns discussed earlier in this curriculum but implemented at the level of continuous trajectory constraint rather than a binary stop/no-stop decision. [arxiv](https://arxiv.org/pdf/2606.13203)[arxiv](https://arxiv.org/pdf/2606.13203)

```mermaid
graph LR
    Sensors["Safety-Rated Sensing - vision, LiDAR, radar (svg_diagram)"] --> SafetyFn["Safety Function - SIL/PL-rated (svg_diagram)"]
    SafetyFn --> SpeedMod["Speed Modulation (SSM) (svg_diagram)"]
    SafetyFn --> ForceCheck["Force/Pressure Limiting (PFL) (svg_diagram)"]
    SafetyFn --> EStop["Safety-Rated Stop (svg_diagram)"]
    SpeedMod --> MotionCtrl["Robot Motion Controller (svg_diagram)"]
    ForceCheck --> MotionCtrl
    EStop --> MotionCtrl
```

### Cybersecurity as a New Safety-Architecture Requirement

A notable architectural addition in the 2025 standards revision is the explicit inclusion of cybersecurity within the safety framework: cybersecurity requirements enter the standard for the first time, scoped to how cybersecurity affects robot safety rather than as a general IT-security framework. This is architecturally significant for collaborative robotics specifically because PFL and SSM modes depend on the integrity of real-time sensor data and control-system behavior to maintain their safety guarantees — a compromised sensor feed or a maliciously altered force-limiting parameter could silently defeat the very mechanism that makes fenceless operation safe, connecting this new requirement directly to the SROS2-style security architecture discussed under Robot Operating System architecture and the general security posture any networked, safety-critical robotic system requires. [EVS Robot](https://www.evsint.com/collaborative-robot-safety-standards-2026-iso-10218-2025-ts-15066/)

### Testing and Ongoing Validation

Collaborative safety functions require both initial commissioning validation and periodic re-verification: ISO 10218-2 requires functional testing of all safety functions at initial commissioning, with periodic testing frequency determined by the risk assessment, though annual testing of emergency stops, interlocks, and safety-rated speed monitors is standard practice. For facilities with frequently changing tasks or tooling, high-mix cobot users should build re-assessment into their changeover procedure — recognizing architecturally that a safety validation performed for one end-effector, payload, and task configuration does not automatically carry over to a different configuration on the same robot, since the PFL force/pressure limits and SSM sensing coverage are validated against the specific application, not the robot in isolation. [Grabarobot](https://www.grabarobot.com/blog/robot-safety-iso-standards-guide-2026/)[EVS TECH CO., LTD](https://www.evsrobot.com/cobot-safety-standards-iso-10218-vs-iso-ts-15066-buyers-guide.html)

### Architectural Implications for System Design

Collaborative robot architecture connects to several themes established earlier in this curriculum: the real-time software design constraints on safety-function latency are considerably stricter than typical task-control loops, given the direct human-injury consequences of a late safety response; the state machines and behavior trees governing task execution must treat collaborative-mode transitions (entering/exiting a shared workspace, switching between PFL and full-speed operation as a human enters or leaves) as explicit, auditable states given the safety-critical nature of mode arbitration discussed in that item; and the teleoperation interfaces item's safety-architecture principles (unambiguous indication of current operating mode, reliable override capability) apply with equal or greater force to collaborative robots operating autonomously near humans, where the "operator" whose safety depends on clear system state may be any nearby worker rather than a dedicated remote operator.

**Key Points**

- Cobots achieve safety primarily through robot behavior (sensing, speed/force limiting, responsive stopping) rather than physical exclusion, shifting safety-architecture responsibility onto the robot's control system and sensing rather than facility guarding alone.
- The regulatory framework changed materially in 2025: ISO 10218-1:2025 and ISO 10218-2:2025 absorbed ISO/TS 15066's collaborative and power-and-force-limiting content directly, and current work should be validated against this revised framework rather than treating ISO/TS 15066 as a standalone current document.
- Safety responsibility splits structurally between robot manufacturer (ISO 10218-1 certification of the arm) and system integrator (ISO 10218-2 risk assessment of the complete application, including end-effector and workpiece) — a certified robot does not by itself certify a safe cell.
- The four collaborative modes — safety-rated monitored stop, hand guiding, speed and separation monitoring, and power and force limiting — represent different architectural trade-offs between fenceless operability, throughput, and sensing/control complexity.
- Power and Force Limiting enables genuinely fenceless operation by bounding contact force/pressure below biomechanical injury thresholds, at the cost of reduced speed and payload relative to guarded operation.
- The 2025 revision newly incorporates cybersecurity requirements scoped to safety impact, directly relevant to collaborative modes whose safety guarantees depend on sensor and control-system data integrity.
- Safety functions require both initial commissioning validation and ongoing periodic re-verification, with re-assessment needed whenever end-effector, payload, or task configuration changes materially from what was originally validated.

**Related Topics**

- Functional safety architecture and Safety Integrity Level (SIL) / Performance Level (PL) determination
- Control barrier functions for embedding safety constraints into real-time motion control
- Safety-rated vision and distance-sensing system design for SSM implementations
- Cell-level risk assessment methodology under ISO 10218-2
- Cybersecurity requirements for safety-relevant robotic control systems
- Machinery Regulation 2023/1230 and CE marking transition for European market compliance