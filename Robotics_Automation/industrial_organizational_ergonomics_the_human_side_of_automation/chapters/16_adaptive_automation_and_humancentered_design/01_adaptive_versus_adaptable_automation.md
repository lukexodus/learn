## Adaptive Versus Adaptable Automation


### Overview

Adaptive automation and adaptable automation represent two distinct architectural philosophies for varying the level or allocation of automated task support during system operation, distinguished primarily by which party, the system or the human, holds authority to initiate a change in automation level. This distinction, foundational to the design of dynamic function allocation systems, extends the static levels-of-automation frameworks discussed earlier in this course (Sheridan-Verplank) into systems where the human-automation task division is not fixed at design time but changes during operation in response to task demands, operator state, or contextual conditions.

### Defining Adaptive Automation

Adaptive automation refers to systems in which the automation itself, based on sensed or inferred conditions, autonomously initiates changes to the level or allocation of automated task support, without requiring an explicit request or command from the human operator to trigger the change.

- **Triggering mechanisms**: Adaptive automation systems commonly base their autonomous adaptation decisions on one or more of the following inputs:
  - **Operator state measures**: Physiological or behavioral indicators of operator workload, fatigue, or attentional state (e.g., eye-tracking-derived gaze patterns, heart rate variability, EEG-based workload indices, or behavioral proxies such as response latency)
  - **Task/environmental triggers**: Predefined task events or environmental conditions known to correlate with high workload or elevated risk (e.g., a critical phase of flight, a detected system fault, an approaching deadline)
  - **Performance-based triggers**: Degradation in the operator's own task performance (e.g., increased error rate, missed detections) used as an indirect signal that additional automated support is warranted

```mermaid
graph TD
    A[Adaptive Automation Triggers] --> B[Operator State<br/>Measures]
    A --> C[Task/Environmental<br/>Triggers]
    A --> D[Performance-Based<br/>Triggers]
    B --> E[Physiological/behavioral<br/>workload indicators]
    C --> F[Predefined high-workload<br/>task phases/events]
    D --> G[Detected degradation in<br/>operator task performance]
    E --> H[System Autonomously<br/>Adjusts Automation Level]
    F --> H
    G --> H
```

- **Example**: A cockpit automation system detects, via eye-tracking and control-input pattern analysis, that the pilot is exhibiting signs of high workload during a complex approach sequence, and automatically increases the level of automated support (e.g., engaging additional flight management automation) without the pilot explicitly requesting the change

**Key Points**:

- The defining characteristic of adaptive automation is that the locus of control over when and how automation level changes occur rests with the system, based on its interpretation of sensed conditions, rather than with the human operator's explicit request
- This system-initiated control shift introduces the same fundamental human factors question raised throughout this course regarding automation transparency: the operator must accurately understand when and why an autonomous adaptation is occurring to avoid the automation surprise and mode confusion risks documented in earlier chapters

### Defining Adaptable Automation

Adaptable automation refers to systems in which the human operator retains explicit authority to request or command a change in the level or allocation of automated task support, with the automation adjusting in response to the operator's deliberate action rather than acting autonomously on sensed conditions.

- **Example**: An operator supervising a semi-automated process control system manually toggles a control mode from "full manual" to "supervisory automated" via an explicit interface command when workload increases during a shift-change transition, rather than the system detecting and initiating this change independently

```mermaid
graph LR
    A[Human Operator] -->|Explicit Request/<br/>Command| B[Automation System]
    B -->|Adjusts Level Per<br/>Operator Request| C[New Automation<br/>Level Active]
```

**Key Points**:

- Adaptable automation preserves human agency and control authority over the automation-level decision itself, addressing some of the mode-awareness and transparency concerns inherent to adaptive automation, since the operator is, by definition, aware of and the direct cause of any level change
- The trade-off is that adaptable automation depends on the operator's own accurate self-assessment of when additional automated support is needed, which may be compromised precisely under the high-workload conditions where support would be most valuable, a limitation adaptive automation's autonomous triggering is specifically designed to address

### Comparative Table: Adaptive vs. Adaptable Automation

| Dimension | Adaptive Automation | Adaptable Automation |
| --- | --- | --- |
| Locus of control | System-initiated | Human-initiated |
| Triggering basis | Sensed operator state, task context, or performance | Explicit operator request/command |
| Key strength | Can intervene during high-workload periods when operator self-assessment may be compromised | Preserves human agency; operator always aware of the change and its cause |
| Key risk | Automation surprise, mode confusion, reduced predictability | Depends on accurate operator self-assessment, which may fail exactly when needed most |
| Human factors demand | Requires strong transparency/communication design to avoid surprise | Requires clear, low-friction interface for requesting change |
| Design analogy from this course | System-initiated shift, similar to shared autonomy's blended control | Human-in-the-loop request, similar to supervisory teleoperation's discrete goal handoff |

### The Central Trade-off: Timeliness vs. Predictability

The fundamental design tension between adaptive and adaptable automation mirrors a recurring theme across this course's treatment of human-automation interaction: systems that act more autonomously can respond more quickly to conditions the human may not yet have consciously recognized, but at the cost of predictability and the risk of acting against the operator's actual, un-communicated intent or preference at that moment.

```mermaid
graph LR
    A[Fully Adaptable<br/>Human-initiated only] -->|increasing system<br/>initiative| B[Fully Adaptive<br/>System-initiated only]
    A --> C[High predictability,<br/>lower timeliness<br/>during workload spikes]
    B --> D[Potentially faster response<br/>to sensed need,<br/>lower predictability]
```

**Key Points**:

- This trade-off directly echoes the automation transparency and trust-calibration themes traced throughout this course: adaptive automation's potential timeliness advantage is only realized in practice if the operator's trust in and understanding of the system's autonomous triggering logic is well calibrated, since an operator who does not trust or understand why the automation adapted may override or ignore the adaptation, negating its intended benefit
- Neither approach is universally superior; the appropriate choice depends on the specific task's tolerance for unpredictability, the reliability and validity of available operator-state sensing (for adaptive systems), and the criticality of preserving human agency in the specific operational context (a consideration with particular weight in safety-critical or high-consequence domains)

### Hybrid and Mixed-Initiative Approaches

Given the distinct strengths and limitations of each pure approach, many contemporary systems adopt **mixed-initiative** designs that combine elements of both, allowing either the system or the human to initiate an automation-level change depending on context.

- **Key Points**:
  - A common hybrid pattern uses adaptable automation as the default mechanism (preserving operator agency and predictability during normal operation) while retaining a constrained adaptive override capability reserved for clearly defined, high-criticality conditions (e.g., a detected safety-critical fault triggers automatic support increase regardless of operator request, while routine workload management remains operator-initiated)
  - This hybrid pattern reflects the same risk-proportionate design principle observed elsewhere in this course (e.g., in HITL/HOTL task allocation for AI systems and in risk-tiered oversight requirements): reserving system-initiated (adaptive) intervention for the highest-stakes or most time-critical conditions, while defaulting to human-initiated (adaptable) control for routine operation, balances the timeliness benefit of adaptive automation against the predictability and agency benefits of adaptable automation

### Measurement Challenges for Adaptive Automation Triggering

Because adaptive automation's autonomous triggering depends on accurately inferring operator state or workload, the reliability and validity of the underlying sensing and inference mechanism is a critical, and often underappreciated, technical constraint.

- **Key Points**:
  - Physiological and behavioral workload indicators (eye-tracking, heart rate variability, EEG) are subject to individual variability, measurement noise, and confounding factors (e.g., non-task-related stress or physical activity affecting heart rate), meaning a triggering mechanism calibrated on average population data may misclassify a specific individual's actual state, echoing the uneven, input-dependent reliability concerns raised regarding AI systems earlier in this course
  - False triggering (the system adapting when the operator was not, in fact, in a state warranting increased support) risks precisely the automation surprise and trust-erosion outcomes that adaptive automation, if working correctly, is meant to avoid; this creates a direct design tension in which the sensing technology's own reliability limitations can undermine the very transparency and trust benefits the adaptive approach depends on for effective operation

### Application to Automation and the Human Side of Automation

Adaptive versus adaptable automation represents a direct architectural extension of the levels-of-automation and human-AI teaming concepts developed throughout this course:

- The adaptive automation triggering mechanism, particularly performance-based and physiological-state-based triggers, directly parallels the human reliability analysis and performance-shaping-factor concepts from earlier in this course: both are concerned with detecting degraded human performance capacity, though adaptive automation applies this detection in real time to trigger an immediate system response rather than using it retrospectively for risk quantification
- The adaptive automation transparency risk is a direct structural analog to the shared autonomy transparency challenge discussed under human-robot interaction: in both cases, a system autonomously blends or adjusts its contribution based on an internal inference (of operator intent, in shared autonomy; of operator state, in adaptive automation) that is not directly visible to the human, creating a comparable risk of misattribution and reduced predictability
- The mixed-initiative hybrid design pattern directly extends the risk-tiered HITL/HOTL framework from human-AI team taxonomies into the automation-level-adjustment domain specifically, reinforcing this course's recurring architectural principle that oversight and initiative authority should be allocated proportionately to task criticality rather than uniformly applied across an entire system
- The measurement reliability challenge for adaptive automation triggers echoes the uneven, input-dependent reliability concern raised for AI-augmented work systems generally, demonstrating that this challenge, an automated system's confidence or trigger accuracy varying unpredictably across the operating envelope, recurs whenever a system's autonomous behavior depends on inferring an underlying human or environmental state rather than directly measuring an unambiguous physical quantity

### Worked Example: Adaptive vs. Adaptable Design for a Process Control Console

A chemical process control console is being redesigned to provide dynamic automation support during abnormal operating conditions.

- **Adaptable automation option**: Operators are given an explicit "request assist" control that, when activated, engages additional automated diagnostic support and suggested response procedures; the operator retains full discretion over when to invoke this support, and the system takes no autonomous initiative
- **Adaptive automation option**: The system continuously monitors operator response latency and control-input error patterns as performance-based triggers, and autonomously engages the same diagnostic support and suggested procedures when these indicators cross a predefined threshold suggesting operator overload, without requiring an explicit operator request
- **Design decision and rationale**: Given the safety-critical nature of the process and the well-documented risk that operators experiencing genuine overload may fail to recognize their own degraded state (undermining the adaptable-only approach's reliance on accurate self-assessment), a mixed-initiative design is selected: the explicit "request assist" control remains available as the default mechanism for routine operation, while a constrained adaptive trigger, based specifically on a validated, conservative performance-degradation threshold, is reserved for confirmed abnormal-condition scenarios where the consequence of delayed support is judged to outweigh the risk of an unwanted autonomous adaptation
- **Transparency mitigation**: When the adaptive trigger activates, the interface displays a clear, explicit notification explaining specifically why the system engaged additional support ("Elevated response time detected during abnormal condition; diagnostic support engaged"), directly addressing the automation surprise risk associated with system-initiated adaptation
- **Validation planning**: Before deployment, the performance-based triggering threshold is validated against representative operator performance data across the specific plant's operator population, addressing the measurement reliability concern that a threshold calibrated on a different population or task context might misclassify this specific console's operators

### Related Topics

- Foundations of AI-augmented work systems (task allocation spectrum extended to dynamic automation-level adjustment)
- Human-AI team taxonomies and interaction models (HITL/HOTL risk-tiered initiative allocation, mirrored in mixed-initiative design)
- Shared autonomy and teleoperation (transparency challenges of system-initiated control blending)
- Human reliability analysis methods (performance-shaping factors as a conceptual basis for adaptive triggering)
- Automation surprises and mode confusion in human-automation interaction
- Levels of automation and the Sheridan-Verplank framework
- Physiological and behavioral workload measurement (eye-tracking, heart rate variability, EEG-based indices)