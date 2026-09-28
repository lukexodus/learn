## Shared Autonomy and Supervisory Control Software


### Overview

Shared autonomy and supervisory control software addresses architectures in which control authority over a robot is dynamically distributed between a human operator and an autonomous system, rather than residing entirely with one or the other. This differs from teleoperation, which centers on direct human control with autonomy in a supporting role, and from fully autonomous operation, where a human is absent from the control loop entirely. Shared autonomy and supervisory control occupy the space between these extremes, requiring software architecture that explicitly manages authority allocation, arbitration between human and autonomous inputs, and clear communication of who — or what — is currently in control.

### The Authority Allocation Spectrum

**Key Points**

- **Shared autonomy** refers to architectures where human and autonomous systems continuously and jointly influence robot behavior at a fine granularity — for example, blending an operator's imprecise joystick input with an autonomous system's obstacle-avoidance or grasp-stabilization corrections, as introduced in teleoperation shared-control patterns.
- **Supervisory control** refers to architectures where the human operator issues higher-level goals or approves/rejects autonomous proposals, while the autonomous system executes the detailed low-level behavior independently between supervisory checkpoints — the human supervises rather than continuously controls.
- **The spectrum is not binary**: Most practical systems implement a continuum with multiple discrete authority levels rather than a strict shared-autonomy-versus-supervisory dichotomy, and a single system may operate at different points on this spectrum depending on task phase, operator preference, or detected operating conditions.
- **Dynamic authority transfer** — shifting between points on this spectrum during operation, either operator-initiated or system-initiated based on detected conditions (e.g., escalating to more autonomous control when communication degrades, as in teleoperation fallback patterns) — is a defining architectural capability distinguishing mature shared-autonomy systems from a fixed-mode design.

### Levels of Autonomy Framework

A widely referenced conceptual framework (adapted from human-automation interaction research and standardized to varying degrees across domains such as aviation and automotive) decomposes autonomy into discrete levels, useful for both software architecture design and stakeholder communication:

| Level | Description | Human Role | Software Architecture Implication |
| --- | --- | --- | --- |
| Manual | Human directly controls all actions | Full control | Direct teleoperation architecture |
| Assisted | Autonomy corrects or stabilizes human input | Primary control, autonomy assists | Blended command arbitration layer |
| Supervised autonomy | Autonomy executes; human approves key decisions | Approval/veto at checkpoints | Explicit checkpoint/approval architecture |
| Conditional autonomy | Autonomy operates independently within defined conditions; human on standby | Monitoring, ready to intervene | Autonomy operates with human override always available |
| High autonomy | Autonomy operates independently; human notified but not required to act | Notification only | Autonomy with exception-based human alerting |

**Key Points**

- Defining and communicating which level is active at any given time is a safety-relevant software responsibility, since operator confusion about the current authority level is a well-documented source of human-automation interaction failures across multiple safety-critical domains.
- Software architecture should treat authority-level transitions as explicit, loggable state changes — not implicit or inferred states — since accountability and incident investigation depend on being able to reconstruct exactly which entity held control authority at any given moment.

### Command Arbitration Architecture

```mermaid
flowchart TD
    A[Human Operator Input] --> C[Command Arbitration Layer]
    B[Autonomous Policy Output] --> C
    C --> D{Current Authority Level}
    D -->|Manual| E[Human Input Dominant, Autonomy Advisory Only]
    D -->|Assisted| F[Blend Human Input with Autonomy Correction]
    D -->|Supervised| G[Autonomy Proposes, Human Approves/Vetoes]
    D -->|Conditional/High| H[Autonomy Executes, Human Monitors]
    E --> I[Final Command]
    F --> I
    G --> I
    H --> I
    I --> J[Independent Safety Layer]
    J --> K[Actuators]
```

The **independent safety layer** positioned after arbitration, rather than embedded within any single authority level's logic, mirrors the architectural pattern established for learning-based perception and teleoperation: regardless of which entity currently holds control authority, a non-learned, non-negotiable safety check should have final veto power over any command reaching the actuators.

### Blended Control Implementation Patterns

For shared-autonomy architectures blending continuous human and autonomous input (the "Assisted" level above), several implementation patterns are common:

- **Weighted blending**: Combining human and autonomous command signals through a weighted sum, with weights that may be fixed, manually adjustable by the operator, or dynamically adjusted based on detected task context (e.g., increasing autonomous weight during fine manipulation, decreasing it during coarse positioning where operator intent is clearer).
- **Constraint-based arbitration**: Rather than blending signals numerically, autonomy defines a constraint region (e.g., a safe velocity envelope, a collision-free trajectory corridor) within which the human's command is passed through unmodified, only intervening when the human command would violate the constraint.
- **Predictive intent inference**: More sophisticated architectures attempt to infer the human operator's likely intent from their input pattern and blend autonomous assistance toward completing that inferred intent, a pattern particularly relevant in assistive manipulation contexts but requiring careful validation since an incorrect intent inference can actively work against the operator's actual goal.

**Example** — a constraint-based arbitration pattern for velocity commands:

```plaintext
def arbitrate_velocity_command(operator_cmd, safety_envelope):
    """
    Pass through operator command unless it would violate
    the current safety envelope (e.g., proximity to obstacle),
    in which case clamp to the envelope boundary.
    """
    if safety_envelope.contains(operator_cmd):
        return operator_cmd, "manual"
    else:
        clamped_cmd = safety_envelope.clamp(operator_cmd)
        log_intervention_event(operator_cmd, clamped_cmd)
        return clamped_cmd, "assisted_override"
```

Logging every intervention event — recording both the operator's original command and the arbitrated result — is important both for post-hoc analysis of how often and under what conditions autonomy is overriding operator intent, and for the traceability expectations covering safety-relevant behavior generally.

### Supervisory Control Checkpoint Design

For higher-autonomy-level operation with human supervisory checkpoints, software architecture must explicitly define:

- **Checkpoint triggering conditions**: What conditions require human approval before the autonomous system proceeds — task-boundary checkpoints (e.g., before executing an irreversible action), confidence-based checkpoints (e.g., when the autonomous system's own confidence falls below a threshold), or fixed-interval checkpoints.
- **Approval interface and timeout behavior**: What information is presented to the operator at a checkpoint to support an informed approval/veto decision, and what the system does if the operator does not respond within a defined timeout — typically defaulting to a conservative fail-safe rather than either indefinite waiting or default approval.
- **Partial autonomy execution boundaries**: Precisely which actions the autonomous system may execute independently between checkpoints, and which require checkpoint approval, documented explicitly (connecting to the traceability and ICD practices covering fail-safe and permitted-action boundaries) rather than left as an emergent property of the implementation.

**Example** — a supervisory checkpoint configuration:

```plaintext
checkpoint_policy:
  task: object_retrieval_and_delivery
  autonomous_execution_permitted:
    - navigation_to_object_location
    - object_detection_and_localization
  requires_approval:
    - action: grasp_execution
      trigger: always
      timeout_behavior: hold_position_and_alert
    - action: delivery_to_person
      trigger: confidence_below_threshold(0.85)
      timeout_behavior: hold_position_and_alert
```

### Authority Transition Management

**Key Points**

- **Operator-initiated transitions**: The operator interface must provide clear, deliberate (not easily accidental) controls for changing authority level, since an inadvertent authority-level change carries the same risk profile as an inadvertent mode change in any safety-relevant control system.
- **System-initiated transitions**: Autonomous escalation to a lower-autonomy level (e.g., autonomy relinquishing control back to the operator upon detecting a condition outside its validated operating envelope) must be clearly and immediately communicated to the operator, since a silent authority handback could leave a system in an undercontrolled state if the operator is not aware control has shifted back to them.
- **Transition state validation**: The moment of authority transition itself is a common source of control discontinuity (e.g., a velocity discontinuity if the newly-authoritative entity's intended command differs significantly from the immediately preceding command), requiring smoothing or validation logic at the transition boundary rather than an abrupt handoff.
- **Transition logging for accountability**: Every authority-level transition, whether operator- or system-initiated, should be logged with sufficient context (trigger reason, timestamp, prior and new authority level) to support incident reconstruction, directly connecting to the safety-event logging practices covered in fleet telemetry design.

### Human Factors Considerations Specific to Shared Autonomy

- **Mode awareness and trust calibration**: Operators need an accurate mental model of both the current authority level and the autonomous system's actual reliability, since both overtrust (leading to inadequate monitoring during supervisory checkpoints) and undertrust (leading to unnecessary manual takeover that negates autonomy's benefits) are documented failure patterns in human-automation interaction research.
- **Out-of-the-loop performance degradation**: Human operators supervising highly autonomous systems for extended periods without active control involvement can experience degraded readiness to intervene effectively when a checkpoint or exception does arise, a well-documented phenomenon in supervisory control research that software design should account for (e.g., through periodic engagement prompts or deliberately structured checkpoint cadence) rather than assuming constant supervisory vigilance.
- **Explainability at checkpoints**: Presenting sufficient context at a supervisory checkpoint for the operator to make an informed approval decision — not merely a binary approve/reject prompt with no supporting rationale — improves the quality and speed of checkpoint decisions, particularly under time pressure.

### Testing and Validation Considerations

Shared autonomy and supervisory control software validation extends the general AI-driven behavior validation practices with authority-transition-specific testing:

- **Arbitration boundary testing**: Systematically testing command arbitration behavior at and near constraint boundaries (e.g., an operator command right at the edge of a safety envelope) to verify clamping and override behavior activates correctly and predictably.
- **Transition discontinuity testing**: Deliberately triggering authority transitions during active operation to verify smooth, safe behavior at the transition boundary rather than abrupt or unsafe discontinuities.
- **Checkpoint timeout and fail-safe testing**: Verifying that checkpoint timeout behavior activates correctly and within specified timing bounds when an operator does not respond, mirroring the fail-safe activation testing applied to teleoperation communication loss.
- **Human-in-the-loop scenario testing**: Given the centrality of human factors to shared autonomy performance, testing with representative operators under realistic task and cognitive load conditions is necessary to validate that authority-level design and checkpoint cadence actually support effective human oversight in practice, not only that the underlying software logic is technically correct.

### Common Anti-Patterns

- **Ambiguous or silent authority state**: Failing to clearly and continuously communicate current authority level to the operator, risking the mode confusion documented as a common human-automation interaction failure mode.
- **No independent safety layer across authority levels**: Implementing safety checks only within specific authority levels' logic rather than as an architecturally independent layer with veto power regardless of current authority state.
- **Default-approval checkpoint timeouts**: Defaulting to autonomous proceeding (rather than a conservative fail-safe) when an operator does not respond to a supervisory checkpoint within the timeout window, prioritizing task progress over safety margin.
- **Abrupt authority transitions**: Implementing authority handoffs without transition smoothing or validation logic, risking control discontinuities at exactly the moments (autonomy relinquishing control due to a detected problem) when smooth behavior matters most.
- **Assuming constant operator vigilance**: Designing supervisory control cadence that assumes sustained operator attentiveness during long autonomous operation periods, without accounting for well-documented out-of-the-loop performance degradation.

**Related Topics**

- Software design for teleoperation interfaces
- Software architecture for learning-based perception (independent safety layer pattern)
- Testing and validating AI-driven robotic behavior
- Fleet monitoring and telemetry systems (safety event and transition logging)
- Traceability between requirements, code, and tests
- Technical documentation standards for robotic systems (fail-safe and permitted-action boundaries)