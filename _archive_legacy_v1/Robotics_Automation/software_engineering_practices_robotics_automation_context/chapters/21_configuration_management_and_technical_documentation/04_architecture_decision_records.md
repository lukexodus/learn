## Architecture Decision Records


### Overview

An Architecture Decision Record (ADR) is a short, immutable text document that captures a single significant architectural decision, the context that motivated it, and the consequences of making it. ADRs originated in general software engineering practice as a lightweight alternative to heavyweight architecture documents, but they apply with particular force to robotic systems, where architectural choices (e.g., middleware selection, control loop partitioning, real-time scheduling strategy) have long-lived, hard-to-reverse consequences on both software and physical hardware integration.

### Purpose and Motivation

**Key Points**

- ADRs exist to answer "why was this decision made?" months or years later, when the original context is no longer in anyone's working memory.
- They are especially valuable in robotics because many architectural decisions are entangled with hardware constraints (e.g., a specific microcontroller's real-time capabilities, a sensor vendor's SDK limitations) that are easy to forget once the team moves on.
- ADRs reduce the recurrence of already-settled debates (e.g., "why don't we just use TCP instead of a real-time middleware?") by preserving the original trade-off analysis.
- They support onboarding, since new team members can read the decision history rather than reverse-engineering intent from code or asking senior engineers.

### Standard ADR Structure

The most widely used ADR template, popularized by Michael Nygard, consists of four core sections. Robotics teams commonly extend it with a safety/hardware-impact section.

1. **Title**: A short noun phrase naming the decision (e.g., "Use ROS 2 DDS Middleware for Inter-Node Communication").
2. **Status**: Proposed, Accepted, Deprecated, or Superseded (with a reference to the superseding ADR).
3. **Context**: The forces at play — technical constraints, business drivers, prior incidents — that make a decision necessary.
4. **Decision**: The choice that was made, stated plainly and in the active voice.
5. **Consequences**: Both positive and negative outcomes, including trade-offs accepted and follow-on work created.

Robotics-specific extension:

6. **Hardware/Safety Impact** *(optional but recommended)*: Any effect on real-time guarantees, hardware compatibility, certification scope, or safety case validity.

### Example ADR

```plaintext
# ADR-007: Use ROS 2 with DDS Middleware for Inter-Node Communication

## Status
Accepted

## Context
The perception, planning, and control subsystems previously
communicated over a custom UDP-based protocol built for
ROS 1. This protocol lacked built-in quality-of-service
(QoS) guarantees, making it difficult to distinguish
best-effort sensor streams (e.g., camera frames) from
reliable control commands (e.g., emergency stop signals).
The team also anticipated a future requirement for
multi-robot fleet communication, which the existing
point-to-point protocol did not support.

## Decision
Adopt ROS 2 with a DDS (Data Distribution Service)
middleware implementation (Fast DDS) for all inter-node
communication. QoS profiles will be explicitly configured
per topic: "best-effort" for high-frequency sensor data,
"reliable" with keep-all history for safety-critical
commands.

## Consequences
Positive:
- Built-in QoS negotiation removes the need for a
  custom reliability layer.
- DDS discovery protocol supports future multi-robot
  deployment without a central broker.

Negative:
- DDS discovery traffic requires additional network
  configuration in multicast-restricted environments.
- Team requires additional training on QoS profile
  tuning, as misconfigured QoS has previously caused
  silent message drops in early prototypes.

## Hardware/Safety Impact
Emergency-stop topic must use "reliable" QoS with a
bounded deadline; verified via hardware-in-the-loop
test TR-118. No change to certified safety controller,
which remains on an independent hardwired E-stop circuit.
```

### Lifecycle and Numbering Conventions

- ADRs are typically stored as sequentially numbered Markdown files in a version-controlled directory (e.g., `docs/adr/0007-use-ros2-dds-middleware.md`), so their order reflects decision chronology.
- ADRs are **immutable once accepted** — a changed decision produces a new ADR that marks the old one as "Superseded by ADR-00XX," rather than editing the original in place. This preserves the historical record of what was believed true at the time.
- A lightweight review process (pull request with team sign-off) is common, mirroring code review, since the ADR itself is treated as a first-class artifact of the codebase.

```mermaid
stateDiagram-v2
    [*] --> Proposed
    Proposed --> Accepted
    Proposed --> Rejected
    Accepted --> Deprecated
    Accepted --> Superseded
    Superseded --> [*]
    Deprecated --> [*]
    Rejected --> [*]
```

### When to Write an ADR

Not every decision warrants an ADR; teams typically apply a significance threshold. Common triggers in a robotics context include:

- Selection or replacement of core middleware (e.g., ROS 1 vs. ROS 2, DDS vendor choice).
- Partitioning of functionality between real-time and non-real-time processing domains.
- Choice of communication protocol between embedded controllers (CAN vs. EtherCAT vs. custom serial).
- Adoption or rejection of a third-party perception/SLAM library with licensing or performance trade-offs.
- Any decision that affects the safety case or requires re-certification.

[Inference] Teams that lack a clear significance threshold for ADR creation tend to either under-document (missing decisions that matter) or over-document (burying important decisions among trivial ones), so establishing and periodically revisiting a lightweight decision-significance rubric is a common practical refinement.

### Integration with Configuration Management

ADRs complement — rather than replace — configuration management artifacts such as Interface Control Documents and parameter version logs. The relationship is typically:

| Artifact | Answers |
| --- | --- |
| ADR | Why was this architectural approach chosen? |
| Interface Control Document | What exactly is the contract between components? |
| Configuration/parameter log | What is the currently deployed value or version? |

Cross-referencing ADRs from other documentation (e.g., an ICD noting "QoS profile per ADR-0007") preserves traceability between the rationale and the resulting technical contract without duplicating content.

### Common Anti-Patterns

- **Retroactive-only ADRs**: Writing ADRs only after an incident forces a retrospective, rather than at decision time, which loses the original trade-off reasoning.
- **Editing historical ADRs**: Modifying an accepted ADR's content instead of superseding it, which destroys the historical record needed for later audits or incident investigations.
- **Decision without consequences**: Recording only the "Decision" section and omitting "Consequences," which strips the record of the trade-off analysis that gives it future value.
- **Over-granular ADRs**: Writing an ADR for every minor implementation detail, diluting the signal-to-noise ratio of the decision log.

**Related Topics**

- Interface Control Documents and their relationship to architectural decisions
- Lightweight Architecture Decision Record tooling (adr-tools, log4brains)
- Requirements traceability matrices in safety-critical systems
- Configuration management for firmware and parameter versioning
- Real-time middleware selection criteria (DDS, Zenoh, custom transports)
- Documentation-as-code practices for robotics teams