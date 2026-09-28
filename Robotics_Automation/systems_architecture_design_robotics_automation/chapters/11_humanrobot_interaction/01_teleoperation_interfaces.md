## Teleoperation Interfaces


### Definition and Position Within Human-Robot Interaction

Teleoperation is the direct, real-time human control of a robot's actions from a remote location, mediated by an interface that translates operator input into robot commands and robot state/sensor data back into operator-perceivable feedback. Within the broader discipline of human-robot interaction, teleoperation occupies the "human in the loop, continuously" end of the autonomy spectrum — distinct from supervisory control (where a human sets goals and monitors, but the robot executes autonomously between interventions) and from fully autonomous operation. Teleoperation interface architecture is therefore fundamentally a bidirectional real-time system: a command path from operator to robot, and a feedback path from robot to operator, both subject to the same distributed-systems and real-time constraints discussed under middleware and distributed computing and real-time software design, but now with a human perceptual and cognitive system as one endpoint rather than another software component.

### The Command and Feedback Loop

```mermaid
graph LR
    Operator["Human Operator"] -->|Input device commands| InputProc["Input Processing / Mapping (svg_diagram)"]
    InputProc -->|Transport, e.g. network link| RobotCmd["Robot Command Interface (svg_diagram)"]
    RobotCmd --> Robot["Robot Actuation (svg_diagram)"]
    Robot -->|Sensor data| RobotSense["Robot Sensing (svg_diagram)"]
    RobotSense -->|Transport| FeedbackProc["Feedback Rendering (svg_diagram)"]
    FeedbackProc -->|Visual, haptic, audio| Operator
```

Both legs of this loop introduce latency — input processing and transport on the command side, sensing, transport, and rendering on the feedback side — and the round-trip latency (the time from an operator's action to their perception of its effect) is the single most consequential architectural parameter in teleoperation system design, since it directly determines what control strategies and task types are viable, as detailed below.

### Input Devices and Command Mapping

#### Device Categories

- **Joysticks and gamepads**: low degrees-of-freedom (typically 2–6 axes plus buttons), well-understood by a broad operator population, standard for mobile robot driving (velocity/steering commands) and coarse manipulator jogging.
- **Haptic input devices**: force-feedback-capable devices (e.g., admittance/impedance-controlled handheld controllers) that both accept operator motion input and can render force feedback to the operator, relevant to the bilateral teleoperation discussion below.
- **Motion capture and exoskeleton interfaces**: track an operator's own limb or body motion (via camera-based capture, wearable IMU suits, or mechanical exoskeletons) for direct, intuitive mapping onto a robot's corresponding degrees of freedom — particularly relevant for humanoid or anthropomorphic manipulator teleoperation where the operator's natural motion maps closely onto the robot's kinematic structure.
- **VR headsets and hand controllers**: combine immersive visual feedback (discussed below) with 6-DOF hand tracking input, increasingly common for manipulation-focused teleoperation where spatial, first-person perspective control improves task performance over a fixed external camera view.
- **Custom/domain-specific controllers**: purpose-built input hardware matched to a specific robot's kinematic structure or task domain (e.g., a surgical teleoperation console's input handles, matched to the specific manipulator being controlled).

#### Command Mapping Architectures

The translation from raw input device signal to robot command is rarely a direct pass-through; it typically involves:

- **Rate control**: input displacement maps to a commanded velocity (e.g., joystick deflection commands wheel or joint velocity), requiring the operator to continuously hold input to sustain motion and naturally returning to zero commanded motion at input center — well suited to mobile robot driving and coarse positioning.
- **Position control**: input displacement maps directly to a commanded position or position offset, giving the operator more direct spatial correspondence at the cost of being bounded by the input device's own range of motion (often requiring "clutching" — a mechanism to disengage and re-center the input mapping, analogous to lifting and repositioning a computer mouse) for workspaces larger than the input device's native range.
- **Shared/blended control**: operator input is combined with autonomous assistance (obstacle avoidance overrides, grasp-point suggestion, or velocity scaling near obstacles) rather than passed through unmodified — an architectural pattern connecting directly to the state machines and behavior trees and autonomy-related items elsewhere in this curriculum, where a supervisory autonomous layer can intervene on or constrain raw teleoperation commands rather than operating in a purely manual, unmediated mode.

### Feedback Modalities

#### Visual Feedback

Video feedback (from one or more onboard cameras) is the dominant feedback modality in most teleoperation systems, but its architecture involves nontrivial trade-offs: higher resolution and frame rate improve situational awareness but increase bandwidth requirements and, often, encoding/decoding latency; camera placement and field of view determine what situational information is available to the operator without requiring active camera control; and stereoscopic or multi-camera setups can provide depth perception at the cost of additional bandwidth and operator cognitive load in fusing multiple views. VR-headset-based immersive visual feedback, paired with head-tracked camera control (the robot's camera orientation follows the operator's head motion), can substantially improve spatial awareness and reduce the cognitive overhead of manually panning a fixed camera, at the cost of requiring low-latency head-tracking-to-camera-motion response to avoid inducing operator discomfort (a well-documented issue in VR systems generally, with particular relevance where any added latency in this specific loop directly causes perceptual mismatch).

#### Haptic Feedback and Bilateral Teleoperation

**Bilateral teleoperation** closes a force feedback loop in addition to the position/velocity command loop: forces encountered by the robot's end-effector (contact with an object, resistance during a manipulation task) are measured and rendered back to the operator through a force-feedback-capable input device, giving the operator direct physical sensation of the remote environment rather than relying solely on visual feedback to infer contact state. This architecture is particularly valuable for contact-rich manipulation tasks (assembly, delicate object handling) where visual feedback alone provides poor cues about contact force and risk of excessive force application, but it introduces a materially harder control-systems problem than unilateral (command-only) teleoperation: a bilateral control loop closing force feedback over a communication link with any significant latency is prone to instability (the classic teleoperation stability problem, addressed by control architectures such as passivity-based control and wave variable transformations that maintain closed-loop stability despite communication delay), making bilateral teleoperation architecturally far more sensitive to the latency budget than command-only teleoperation.

```mermaid
graph LR
    Op["Operator moves haptic device"] -->|Position/velocity command| Comm1["Communication Link (svg_diagram)"]
    Comm1 --> RobotEE["Robot End-Effector (svg_diagram)"]
    RobotEE -->|Force/torque sensing| Comm2["Communication Link (svg_diagram)"]
    Comm2 -->|Force feedback| Op
    RobotEE -.Contact with environment.-> Env["Remote Environment (svg_diagram)"]
```

#### Audio and Other Feedback Channels

Audio feedback (ambient sound from the robot's environment, or synthesized alert/status audio) supplements visual and haptic channels, particularly valuable for situational cues that are not easily conveyed visually (motor strain sounds, ambient warnings, verbal communication in human-populated remote environments). Supplementary status displays (battery state per power budgeting and energy storage, connectivity quality, current operating mode per the state machines and behavior trees discussion) are commonly rendered as heads-up overlay elements or separate dashboard displays, giving the operator system-health awareness alongside task-relevant sensor feedback.

### Latency, Bandwidth, and Network Architecture

#### Latency's Determining Role in Control Strategy Viability

Round-trip latency directly determines which teleoperation control strategies remain viable: low-latency links (tens of milliseconds, typical of local wireless or wired connections) support direct, continuous rate or position control and even bilateral force feedback with appropriate stability compensation; moderate latency (hundreds of milliseconds, common over satellite or congested networks) degrades direct control usability and increasingly favors supervisory or move-and-wait strategies, where the operator issues a discrete command, waits for confirmation of its effect before issuing the next, rather than attempting continuous closed-loop control through the delay; and high latency (seconds, characteristic of deep-space or certain satellite links) makes direct teleoperation essentially infeasible for dynamic tasks, necessitating a shift toward higher-level supervisory autonomy where the operator specifies goals and the robot executes with local autonomy rather than continuous remote control. [Inference] The specific latency thresholds separating these regimes are task-dependent — a coarse mobile robot driving task tolerates substantially higher latency before becoming unusable than a precision manipulation task, so the appropriate control strategy for a given system should be validated against its actual task requirements rather than assumed from a general latency guideline alone.

#### Bandwidth Management and Degradation

Teleoperation systems operating over constrained links (cellular, satellite, congested WiFi) must architect for graceful degradation under variable and limited bandwidth — adaptive video bitrate/resolution scaling in response to measured link quality, prioritizing command-path traffic (typically low-bandwidth but latency-critical) over feedback-path traffic (typically high-bandwidth but somewhat more latency-tolerant) when bandwidth is contested, and providing the operator explicit indication of degraded link quality rather than silently degrading feedback in a way that could be mistaken for an accurate, current representation of robot state. This connects directly to the distributed computing failure-mode discussion under middleware and distributed computing: a teleoperation link crossing a WiFi-to-cloud or cellular boundary inherits the same partition, backpressure, and variable-latency concerns discussed there, now with a human operator's real-time perceptual expectations as the ultimate consumer of that data.

### Autonomy-Assisted Teleoperation Architectures

#### Shared and Traded Control

Modern teleoperation systems increasingly blend direct operator control with autonomous assistance rather than operating in a purely manual mode throughout a task:

- **Shared control**: operator and autonomous system simultaneously influence the robot's motion — for example, an operator provides coarse directional intent while an autonomous obstacle-avoidance layer modulates or overrides that intent near collision risk, or an autonomous grasp-planning system refines an operator's coarse approach toward a graspable pose.
- **Traded control**: control authority passes explicitly between operator and autonomous system at defined points — an operator might teleoperate a mobile robot to a work site, then hand off to an autonomous manipulation routine for a repetitive sub-task, resuming direct control afterward.

Both patterns connect architecturally to the behavior tree and state machine formalisms discussed earlier in this curriculum: a well-architected shared/traded control system typically implements the arbitration logic (when and how autonomous assistance engages, and how control authority transitions) using the same state machine or behavior tree patterns used for purely autonomous task orchestration, treating "operator has direct control" as one identifiable state or behavior branch among others rather than as an entirely separate, disconnected code path.

```mermaid
graph TD
    Root["Fallback / Mode Arbiter (svg_diagram)"] --> Manual["State: Direct Teleoperation (svg_diagram)"]
    Root --> Shared["State: Shared Control - obstacle avoidance assist (svg_diagram)"]
    Root --> Auto["State: Autonomous Sub-Task (svg_diagram)"]
    Manual -->|operator engages autonomy assist| Shared
    Shared -->|operator hands off| Auto
    Auto -->|task complete or operator resumes| Manual
```

### Safety Architecture in Teleoperation Systems

Teleoperation interfaces carry distinct safety obligations relative to purely autonomous systems: an operator must be able to reliably and rapidly halt or override robot motion (an accessible, unambiguous emergency-stop input, architecturally connected to the watchdog timer and fail-safe concepts discussed under real-time software design), the interface must not present a misleadingly optimistic picture of robot state or link health that could lead an operator to command an action unsafe given the robot's actual (possibly degraded or delayed) situation, and — particularly for shared/traded control architectures — the transition of control authority between operator and autonomy must be unambiguous to the operator at all times, since an operator who believes they have direct control when an autonomous layer is actually overriding or modulating their input (or vice versa) represents a dangerous mismatch between the operator's mental model and the system's actual behavior.

**Key Points**

- Teleoperation interface architecture is a bidirectional real-time system — a command path and a feedback path — where round-trip latency is the single most consequential parameter determining which control strategies remain viable.
- Input devices range from simple joysticks (rate control) to motion-capture/exoskeleton and VR-controller interfaces (direct spatial mapping), with rate, position, and shared/blended control representing distinct command-mapping architectures suited to different tasks.
- Bilateral teleoperation (closing a force-feedback loop in addition to a position/command loop) is materially more sensitive to communication latency than unilateral teleoperation, requiring specific control-theoretic techniques (passivity-based control, wave variables) to remain stable under delay.
- Latency regime (tens of ms, hundreds of ms, seconds) determines whether direct continuous control, move-and-wait supervisory control, or high-level goal-based autonomy is the appropriate control strategy for a given link and task.
- Bandwidth-constrained links require explicit degradation architecture — adaptive feedback quality, command-path prioritization, and honest indication of degraded link state to the operator rather than silent, potentially misleading degradation.
- Shared and traded control architectures blend operator input with autonomous assistance, typically implemented using the same state machine/behavior tree formalisms used for purely autonomous task orchestration.
- Safety architecture requires an accessible, reliable override/e-stop path, honest representation of robot and link state, and unambiguous communication of which entity (operator or autonomy) currently holds control authority.

**Next Steps**

- Passivity-based control and wave variable transformations for stable bilateral teleoperation under delay
- VR/AR-based immersive teleoperation interface design and head-tracked camera control
- Adaptive video streaming and bandwidth management for degraded-link teleoperation
- Shared autonomy and control arbitration architecture design patterns
- Emergency stop and safety interlock design for remote-operated systems
- Operator training and situational awareness metrics in teleoperation system evaluation