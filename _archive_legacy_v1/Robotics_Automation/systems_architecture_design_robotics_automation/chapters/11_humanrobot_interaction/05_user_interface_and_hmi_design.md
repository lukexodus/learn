## User Interface and HMI Design


### Definition and Scope

Human-Machine Interface (HMI) design in robotics encompasses the full range of visual, auditory, and interactive elements through which a human perceives robot state and issues commands or configuration — spanning fixed control panels, touchscreen dashboards, mobile/tablet supervisory applications, and the visual/interactive elements embedded within teleoperation interfaces and collaborative robotics systems discussed earlier in this chapter. Where those items addressed the control-theoretic and safety architecture of direct operator control and physical human-robot proximity respectively, this item addresses the broader discipline of designing the information displays, control layouts, and interaction patterns through which humans understand and direct robotic systems across the full spectrum of interaction — from a factory-floor operator glancing at a status panel to a supervisory operator managing a fleet of autonomous robots from a dashboard.

### The HMI's Role in the Human-Robot System

#### HMI as the Visible Layer of Underlying System Architecture

An HMI is architecturally a presentation layer over the same underlying system state and control interfaces discussed throughout this curriculum — the power state exposed by the BMS (battery technologies and management systems), the operating mode governed by the finite state machine or behavior tree (state machines and behavior trees), the safety mode currently active (collaborative robotics (cobots)), and the sensor and command topics flowing through the middleware layer (middleware and distributed computing). A well-architected HMI does not duplicate or reimplement this state; it subscribes to and displays it, meaning HMI design is inseparable from the underlying system's data architecture — an HMI that must poll or infer state the underlying system already publishes as structured data represents an avoidable architectural redundancy and a source of display-to-reality drift.

```mermaid
graph TB
    subgraph Backend["Underlying Robotic System (svg_diagram)"]
        Power["Power/Battery State (svg_diagram)"]
        Mode["Operating Mode - FSM/BT state (svg_diagram)"]
        Safety["Safety Mode - collaborative/SSM/PFL (svg_diagram)"]
        Sensors["Sensor Data (svg_diagram)"]
    end
    Backend -->|Middleware topics/services| HMI["HMI Presentation Layer (svg_diagram)"]
    HMI --> Display["Status Display (svg_diagram)"]
    HMI --> Controls["Interactive Controls (svg_diagram)"]
    Controls -->|Commands| Backend
```

#### Situational Awareness as the Core Design Goal

The central design objective of a robotic HMI is establishing and maintaining accurate operator **situational awareness** — a correct, current mental model of the robot's state, its environment, and the consequences of available actions. This connects directly to the safety obligation established under teleoperation interfaces (the interface must not present a misleadingly optimistic picture of robot state or link health) and to the mode-ambiguity risk discussed under collaborative robotics (cobots) and teleoperation interfaces (control-authority transitions must be unambiguous to the operator). HMI design failures that degrade situational awareness — an overloaded display burying critical information among low-priority data, a status indicator that lags actual system state, an ambiguous icon whose meaning operators misinterpret under time pressure — are not merely usability shortcomings but can directly cause unsafe operator decisions, making HMI design a safety-relevant discipline rather than a purely aesthetic one.

### Information Hierarchy and Display Design

#### Prioritization and Progressive Disclosure

Effective HMI design applies a deliberate information hierarchy: safety-critical and time-sensitive information (an active fault, a safety-mode transition, a low-battery condition approaching a critical threshold) must be immediately, unambiguously visible, while lower-priority or diagnostic-level information (detailed sensor calibration values, verbose logs) is available on demand (progressive disclosure) rather than competing for the operator's primary visual attention at all times. This hierarchy should be determined by the actual consequence and urgency of each piece of information to the operator's task, not by what is technically easiest to expose from the underlying system — a design principle directly opposed to simply surfacing every available middleware topic on a single dashboard, which produces exactly the overloaded-display failure mode described above.

```mermaid
graph TD
    A["All Available System State (svg_diagram)"] --> B{Consequence and Urgency?}
    B -->|Safety-critical, time-sensitive| C["Primary Display - always visible (svg_diagram)"]
    B -->|Task-relevant, moderate priority| D["Secondary Display - readily accessible (svg_diagram)"]
    B -->|Diagnostic, low-frequency need| E["On-Demand / Drill-Down View (svg_diagram)"]
```

#### Visual Encoding and Consistency

Status information should use visual encoding (color, icon shape, position) consistently across the entire interface and, ideally, across related systems within an organization — a color or icon meaning "fault" in one screen should not visually resemble the encoding for "normal operation" elsewhere in the same interface, and color choices should account for color-vision-deficient operators (red/green alone as the sole differentiator between "safe" and "fault" states is a well-documented accessibility failure mode, generally mitigated by pairing color with a redundant cue such as icon shape or explicit text label). Consistency of interaction patterns (where a stop control is located, how a confirmation dialog behaves) across different screens and modes within the same HMI reduces the cognitive load of context-switching and reduces the risk of an operator applying a learned interaction pattern incorrectly in an unfamiliar screen.

### Control Layout and Interaction Design

#### Direct Manipulation vs. Indirect Command Entry

HMI controls span a spectrum from direct manipulation (a touchscreen jog control that moves a robot axis in real time as the operator drags it, closely analogous to the rate-control input mapping discussed under teleoperation interfaces) to indirect command entry (typing a target position value, selecting a pre-defined program from a menu). Direct manipulation controls generally provide more immediate, intuitive feedback for continuous or exploratory tasks, while indirect entry is often more appropriate for precise, repeatable, or safety-reviewed commands where an operator benefits from an explicit confirmation step before a command executes — the choice between these interaction styles should be driven by the task's actual precision, repeatability, and risk profile rather than a single interaction paradigm applied uniformly across an entire HMI.

#### Confirmation and Error Prevention

Commands with significant physical consequence (initiating motion, disabling a safety function, clearing a fault to resume operation after an incident) warrant deliberate friction in their interaction design — a confirmation step, a two-stage activation (press-and-hold, or a separate arm/execute sequence), or physical/visual distinction from routine, low-consequence controls — specifically to prevent accidental activation, while routine, frequently-used, low-risk controls should minimize friction to avoid unnecessary operator burden. This graduated-friction principle mirrors, in the interaction-design domain, the same risk-proportionate design logic that governs the collaborative operation mode selection discussed under collaborative robotics (cobots) — the appropriate level of safeguard should be proportionate to the actual risk and consequence of the action being safeguarded, not applied uniformly regardless of risk.

#### Emergency Stop and Override Accessibility

Consistent with the safety architecture obligations introduced under teleoperation interfaces and formalized under safety-rated monitored stop and speed limiting, an HMI must provide an accessible, unambiguous, and reliably reachable emergency-stop or override control, positioned and styled to be immediately locatable without requiring the operator to navigate through menus or secondary screens — this is an interaction-design requirement with direct safety-standard backing (EN ISO 13850, referenced under safety-rated monitored stop and speed limiting), and it should be understood as a hard requirement on HMI layout rather than a design preference subject to the same trade-offs as other, non-safety controls.

### HMI Architecture Patterns Across Deployment Contexts

#### Fixed Panel and Embedded HMI

Physically mounted control panels or embedded touchscreens attached directly to a robot or workcell provide a stable, always-available interface point, commonly used for local operator interaction with an individual machine — status indication, local jog controls, fault acknowledgment — and typically running on dedicated, often ruggedized hardware directly wired or networked into the robot's control system, prioritizing reliability and simplicity over the flexibility of a general-purpose computing platform.

#### Mobile and Tablet-Based HMI

Portable tablet or handheld HMI devices allow an operator to interact with a robot while physically moving around it — relevant for hand-guiding-adjacent tasks, mobile robot supervision, or maintenance access — and introduce their own architectural considerations distinct from a fixed panel: wireless connectivity reliability (inheriting the same link-quality and graceful-degradation concerns discussed under teleoperation interfaces), device battery life as an operational constraint in its own right, and physical robustness appropriate to an industrial or field environment.

#### Supervisory Dashboards and Fleet-Level HMI

For multi-robot deployments, HMI design extends beyond single-robot status and control into fleet-level supervisory dashboards — aggregating status across many robots, surfacing anomalies or robots requiring attention (connecting to the fleet-level anomaly detection and charging-scheduling concerns discussed under digital twin development and power budgeting and energy storage), and providing drill-down navigation from a fleet overview into individual-robot detail. This is architecturally a distinct HMI design problem from single-robot HMI — the information hierarchy and prioritization challenge scales from "what does this operator need to know about this one robot" to "which of these N robots most urgently needs this operator's attention right now," a filtering and prioritization problem that itself often benefits from the same rule-based or learned prioritization logic discussed elsewhere in this curriculum, applied here to directing human attention rather than robot behavior.

```mermaid
graph TB
    Fleet["Fleet Overview Dashboard (svg_diagram)"] --> Filter["Anomaly/Priority Filtering (svg_diagram)"]
    Filter --> Alert1["Robot 3: Low Battery (svg_diagram)"]
    Filter --> Alert2["Robot 7: Fault State (svg_diagram)"]
    Alert1 --> Detail1["Drill-Down: Robot 3 Detail View (svg_diagram)"]
    Alert2 --> Detail2["Drill-Down: Robot 7 Detail View (svg_diagram)"]
```

### Usability Evaluation and Iterative Design

#### Task-Based Usability Testing

HMI design benefits from empirical validation against representative operator tasks rather than design-by-intuition alone — observing actual or representative operators completing realistic tasks with the interface, identifying where situational awareness breaks down, where interaction errors occur, or where information the operator needed was not readily accessible. [Inference] This is analogous, in the human-factors domain, to the empirical validation principle established for real-time software behavior under real-time software design (measured rather than assumed) and for safety functions under safety-rated monitored stop and speed limiting (validated and periodically re-tested) — an HMI's usability and safety-relevant clarity should similarly be verified through direct observation rather than assumed correct because it appears reasonable to its designers, who are rarely representative of the eventual operator population in task familiarity or time pressure.

#### Operator Training and Mental Model Alignment

An HMI's design should account for the training and expertise level of its actual operator population — an interface designed assuming extensive robotics domain expertise may be poorly suited to a broader industrial workforce, while an interface over-simplified for a novice population may frustrate or under-serve expert operators who need faster access to detailed control. This connects to the teleoperation interfaces item's observation that operator training and situational awareness are linked system properties, not purely a property of the interface in isolation — an HMI's effectiveness depends jointly on its own design quality and on the adequacy of operator training and the accuracy of the operator's resulting mental model of how the system behaves.

**Key Points**

- An HMI is a presentation layer over the same underlying system state used elsewhere in the robot's architecture (power, mode, safety state, sensor data); it should subscribe to and display that state rather than duplicate or independently infer it.
- Maintaining accurate operator situational awareness is the central HMI design goal, directly connecting to safety obligations established under teleoperation interfaces and collaborative robotics — HMI design failures can directly cause unsafe operator decisions.
- Information hierarchy (safety-critical information always visible, lower-priority information available via progressive disclosure) should be driven by actual consequence and urgency, not by what is technically easiest to display.
- Consistent visual encoding (color, icon, position) across the full interface, with redundant (non-color-only) cues for accessibility, reduces misinterpretation risk, particularly under time pressure.
- Interaction friction (confirmation steps, two-stage activation) should be proportionate to a command's actual risk and consequence — high for significant physical-consequence actions, minimized for routine, low-risk controls.
- Emergency-stop and override accessibility is a hard safety requirement on HMI layout, not a design trade-off subject to the same flexibility as non-safety controls.
- Fixed panel, mobile/tablet, and fleet-level supervisory dashboard HMI each introduce distinct architectural considerations (reliability/simplicity, connectivity/battery, attention-prioritization at scale respectively), and HMI usability should be empirically validated through task-based testing with representative operators rather than assumed correct by design.

**Related Topics**

- Situational awareness measurement and evaluation methodologies (e.g., SAGAT-style techniques)
- Accessibility standards for industrial and safety-relevant interface design
- Alarm management and information overload mitigation in supervisory control interfaces
- Fleet management dashboard architecture and anomaly prioritization algorithms
- Operator training program design and mental model calibration
- Touchscreen and direct-manipulation control design for industrial environments