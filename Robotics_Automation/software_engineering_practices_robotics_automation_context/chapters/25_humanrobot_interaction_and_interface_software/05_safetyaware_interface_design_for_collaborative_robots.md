## Safety-Aware Interface Design for Collaborative Robots


### Overview

Safety-aware interface design encompasses the software architecture, interaction patterns, and information display strategies that allow human operators to work alongside collaborative robots (cobots) without ambiguity about robot intent, state, or risk. Unlike traditional industrial robots that operate in caged, human-excluded workspaces, cobots share physical space and task sequences with humans, making the interface itself a safety-critical component rather than a convenience layer.

The discipline draws from three overlapping fields: functional safety engineering (IEC 61508, ISO 10218, ISO/TS 15066), human factors/human-computer interaction (HCI), and real-time software architecture. A safety-aware interface must not only present information clearly but must also do so with guaranteed latency, fail-safe defaults, and resistance to misinterpretation under stress.

### Core Design Principles

**Key Points**

- **Legibility of intent**: The robot must communicate what it is about to do before it does it, not just what it is currently doing.
- **Unambiguous state representation**: Every safety-relevant state (e.g., protective stop, reduced speed, collaborative mode) must map to a visually and/or audibly distinct signal with no overlap in meaning.
- **Fail-safe degradation**: If the interface itself fails (display crash, sensor dropout, network delay), the robot must default to the most conservative safety state, not silently continue.
- **Redundant modality**: Safety-critical signals should never rely on a single channel (e.g., color alone); combine visual, auditory, and where possible haptic cues to accommodate sensory constraints and environmental noise.
- **Low cognitive load under stress**: Interfaces must be interpretable in under 1 second by an operator who is not staring directly at the screen, since attention is often divided between the robot's physical motion and the workpiece.

### Regulatory and Standards Context

Collaborative robot interface design is shaped directly by a small set of standards. These are not optional style guides — they define the boundary conditions the software must respect.

- **ISO 10218-1/-2**: Defines safety requirements for industrial robots and robot systems, including the four collaborative operation types: Safety-rated Monitored Stop, Hand Guiding, Speed and Separation Monitoring (SSM), and Power and Force Limiting (PFL).
- **ISO/TS 15066**: Technical specification extending ISO 10218 specifically for collaborative applications; it defines biomechanical limits (force/pressure thresholds per body region) that PFL-mode interfaces must respect and often visualize.
- **IEC 61508 / IEC 62061**: Functional safety standards governing the electrical/electronic/programmable safety-related systems, including Safety Integrity Levels (SIL) that constrain how safety logic can be implemented in software (e.g., a SIL-rated stop function cannot depend on a non-deterministic UI thread).

[Inference] Exact SIL/PL (Performance Level, per ISO 13849) requirements vary by jurisdiction, application risk assessment, and integrator interpretation, so interface architecture decisions should be validated against a project-specific risk assessment rather than assumed from general guidance.

### Interaction Modalities

#### 1. Status Indication (Ambient Awareness)

Physical or on-screen indicators that convey robot state without requiring the operator's full attention — typically colored light rings, LED strips, or status bars.

| Signal | Common Convention | Meaning |
| --- | --- | --- |
| Solid Green | Normal collaborative operation | Robot operating within PFL/SSM limits |
| Solid Blue | Autonomous/non-collaborative motion | Human should maintain separation distance |
| Flashing Yellow | Reduced speed / caution zone entry | Human proximity detected, speed being scaled |
| Solid Red | Protective stop / fault | Robot halted; requires acknowledgment to resume |
| Flashing Red | Emergency stop active | Hard stop; requires manual reset at E-stop device |

This convention loosely follows common industrial signaling practice (e.g., collaborative robot vendors such as Universal Robots and KUKA use similar light-ring semantics), though exact mappings are vendor- and site-specific. [Unverified: exact color semantics for a given deployment must be confirmed against the specific robot vendor's documentation and the site's risk assessment.]

#### 2. Intent Signaling (Predictive Cues)

Before executing a motion, especially a fast or large-amplitude one, the interface should signal the *upcoming* trajectory or action.

- **Projected trajectory overlays**: Augmented reality (AR) or projector-based systems that draw the robot's next path directly onto the work surface.
- **Directional light bars**: Sequential LED activation indicating the direction of imminent motion.
- **Audible pre-motion tones**: A short chime or tone 300–500 ms before large moves, distinct from alarm tones.

#### 3. Interactive Control Interfaces (Teach Pendants, HMIs, Dashboards)

Software front-ends used to program, monitor, and intervene in robot operation.

**Key Points**

- Emergency stop and pause controls must be reachable within a single interaction (one tap/click), never nested in menus.
- Confirmation dialogs for safety-relevant parameter changes (e.g., speed limits, force limits) should require deliberate action (e.g., press-and-hold, two-step confirm) to prevent accidental changes.
- Speed/force override controls should display the *currently active* effective limit, not just the configured maximum, since collaborative mode often dynamically scales below the configured ceiling.

### Software Architecture Pattern

A safety-aware interface is architecturally split into two planes that must remain independent: the **safety plane** (hard real-time, deterministic, typically running on a certified safety controller or safety-rated PLC) and the **presentation plane** (the UI/UX layer, typically non-real-time, running on a general-purpose OS).

```mermaid
flowchart TB
    subgraph SafetyPlane["Safety Plane (Deterministic, SIL/PL-rated)"]
        SC[Safety Controller]
        SR[Safety-Rated Sensors
 force/torque, LIDAR, vision]
        ES[Hardware E-Stop Circuit]
        SC --> ES
        SR --> SC
    end

    subgraph PresentationPlane["Presentation Plane (Non-deterministic)"]
        UI[Operator Interface / HMI]
        LOG[Event Logging Service]
        VIZ[Status Visualization]
    end

    SC -- "one-way safety state broadcast" --> UI
    SC -- "one-way safety state broadcast" --> VIZ
    UI -.->|"non-safety commands only
(e.g., resume request)"| SC
    SC --> LOG

    style SafetyPlane fill:#2b2b2b,stroke:#ff5555,stroke-width:2px
    style PresentationPlane fill:#2b2b2b,stroke:#5599ff,stroke-width:2px
```

The critical architectural rule illustrated above: the presentation plane may *observe* and *request* (e.g., "operator requests resume"), but it must never be the sole path through which a *stop* command travels, and it must never be able to *override* a safety controller's decision. This separation ensures that a UI crash, freeze, or software bug cannot mask or delay a safety-critical stop condition.

### Example: Minimal Safety State Broadcast (ROS 2)

A common implementation pattern publishes safety state on a dedicated, high-priority topic that UI nodes subscribe to but never author.

```python
# safety_state_publisher.py
# Runs on the safety-plane-adjacent node; publishes state derived
# from certified safety controller I/O, not computed in this node.

import rclpy
from rclpy.node import Node
from rclpy.qos import QoSProfile, ReliabilityPolicy, DurabilityPolicy
from std_msgs.msg import UInt8

# Enum-style state codes matching a documented safety state machine
STATE_NORMAL = 0
STATE_REDUCED_SPEED = 1
STATE_PROTECTIVE_STOP = 2
STATE_EMERGENCY_STOP = 3

class SafetyStateBroadcaster(Node):
    def __init__(self):
        super().__init__('safety_state_broadcaster')
        qos = QoSProfile(
            depth=1,
            reliability=ReliabilityPolicy.RELIABLE,
            durability=DurabilityPolicy.TRANSIENT_LOCAL  # late-joining UIs get last known state
        )
        self.publisher_ = self.create_publisher(UInt8, 'safety/state', qos)
        self.timer = self.create_timer(0.05, self.publish_state)  # 20 Hz heartbeat

    def publish_state(self):
        msg = UInt8()
        msg.data = self.read_safety_io()  # reads from certified safety I/O, not inferred
        self.publisher_.publish(msg)

    def read_safety_io(self):
        # Placeholder: actual implementation reads from a safety-rated
        # fieldbus (e.g., PROFIsafe, CIP Safety) — never software-only logic.
        return STATE_NORMAL

def main():
    rclpy.init()
    node = SafetyStateBroadcaster()
    rclpy.spin(node)

if __name__ == '__main__':
    main()
```

**Output**

A UI subscriber receiving this topic renders state changes but has no publishing path back into `safety/state` — resume/acknowledge actions are sent on a separate `safety/resume_request` topic that the certified controller independently validates before acting on.

[Inference] The specific message transport (ROS 2 topics shown here) is illustrative; many certified deployments instead broadcast safety state over a hardware fieldbus (PROFIsafe, CIP Safety, openSAFETY) precisely because general-purpose middleware like ROS 2 is not itself safety-certified end-to-end. ROS 2 is commonly used for the presentation/monitoring layer, not as the certified safety transport itself.

### Human Factors Considerations

- **Alarm fatigue**: Overuse of audible or visual alerts for non-critical events desensitizes operators to genuinely critical alerts. Reserve the most salient signals (loud tones, red flashing) exclusively for stop-class events.
- **Mode confusion**: A frequent root cause in human-robot incidents is the operator believing the robot is in a slower/safer mode than it actually is. Interfaces should make the *current* operating mode persistently visible, not just at mode-switch time.
- **Trust calibration**: Overly conservative interfaces (constant unnecessary stops) erode operator trust and lead to workarounds (e.g., disabling sensors); overly permissive interfaces erode safety margins. Calibrating perceived risk to actual risk is an ongoing design/tuning process, not a one-time setting.
- **Accessibility**: Colorblind-safe palettes (avoid red/green as the only differentiator; pair with shape, position, or text) and multilingual/icon-based labeling are standard practice in multi-operator facilities.

### SVG Diagram: Safety Zone Layout (Speed and Separation Monitoring)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" font-family="sans-serif">
<title>Speed and Separation Monitoring Zones (svg_diagram)</title>
<rect x="0" y="0" width="640" height="340" fill="#1e1e1e" />
<text x="20" y="28" fill="#ffffff" font-size="16" font-weight="bold">SSM Zone Layout (svg_diagram)</text>

<circle cx="320" cy="200" r="8" fill="#ffffff" />
<text x="330" y="205" fill="#ffffff" font-size="12">Robot Base</text>

<circle cx="320" cy="200" r="60" fill="none" stroke="#ff4444" stroke-width="3" />
<text x="290" y="245" fill="#ff8888" font-size="12">Danger Zone (Stop)</text>

<circle cx="320" cy="200" r="120" fill="none" stroke="#ffcc00" stroke-width="3" stroke-dasharray="6,4" />
<text x="255" y="305" fill="#ffdd66" font-size="12">Reduced-Speed Zone</text>

<circle cx="320" cy="200" r="180" fill="none" stroke="#44cc44" stroke-width="2" stroke-dasharray="2,4" />
<text x="235" y="335" fill="#88dd88" font-size="12">Monitored / Full-Speed Boundary</text>

<circle cx="150" cy="120" r="10" fill="#66aaff" />
<rect x="142" y="130" width="16" height="30" fill="#66aaff" />
<text x="110" y="105" fill="#aad4ff" font-size="12">Operator</text>

<line x1="160" y1="140" x2="230" y2="180" stroke="#ffffff" stroke-width="1.5" marker-end="url(#arrow)" />
</svg>

### Testing and Validation Practices

- **Fault injection testing**: Deliberately disconnect sensors, delay network packets, or crash the UI process during operation to confirm the robot defaults to a safe state rather than an undefined one.
- **Latency budgeting**: Measure end-to-end latency from a safety-triggering event (e.g., proximity breach) to visible/audible operator notification; this budget must be documented and tested, not assumed.
- **Usability testing under load**: Validate interface comprehension with operators performing a concurrent task (not staring at the screen), since this mirrors real shop-floor attention patterns.
- **Behavior may vary**: [Inference] Actual latency and failure-mode behavior depend heavily on the specific safety controller, fieldbus, and middleware stack chosen; figures and architectures described here are general patterns and must be verified against the specific hardware/software bill of materials in a given deployment.

### Common Anti-Patterns

- Using color alone (no text/icon/shape redundancy) for critical state.
- Routing E-stop or protective-stop logic through the same software process as the visualization dashboard.
- Displaying configured maximum speed instead of the currently active, dynamically-scaled speed.
- Silent UI failure (blank screen) instead of an explicit "connection lost — robot state unknown" fallback state.
- Nesting safety-relevant controls (like resume-after-stop) behind multiple menu layers.

### Related Topics

- ISO/TS 15066 biomechanical force-limit tables and their software enforcement
- Speed and Separation Monitoring (SSM) sensor fusion architectures
- Augmented reality trajectory projection for cobot workspaces
- Safety-rated fieldbus protocols (PROFIsafe, CIP Safety, openSAFETY)
- Human-robot trust calibration and alarm fatigue mitigation
- ROS 2 real-time executor configuration for safety-adjacent nodes
- Risk assessment methodologies for collaborative workspace design (ISO 12100)