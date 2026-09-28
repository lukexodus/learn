## Risk assessment methodologies


### Overview

Risk assessment methodologies provide structured processes for identifying hazards, estimating their associated risk, and determining appropriate risk reduction measures for machinery, robotic systems, and automated processes. Risk assessment forms the foundational activity underlying functional safety standards (ISO 10218, ISO 13849, IEC 61508) and is generally the first formal step in the machinery safety lifecycle, since the specific safety measures a system requires cannot be rationally determined without first understanding what hazards exist and how severe their potential consequences are.

### Risk Assessment in the Machinery Safety Lifecycle

**Key Points**

- [Confirmed] ISO 12100 provides the general framework for machinery risk assessment and risk reduction, defining risk as a function of the severity of potential harm and the probability of that harm occurring, and establishing an iterative process of hazard identification, risk estimation, risk evaluation, and risk reduction.
- Risk assessment is generally treated as an iterative process rather than a single pass: after implementing risk reduction measures, the residual risk is re-evaluated, and further measures are applied if the residual risk remains unacceptable.

#### ISO 12100 Risk Assessment and Reduction Iterative Process

```mermaid
flowchart TD
    A[Determine limits of machinery<br/>intended use, foreseeable misuse] --> B[Identify hazards]
    B --> C[Estimate risk for each hazard<br/>severity x probability]
    C --> D[Evaluate risk<br/>is it acceptable?]
    D --> E{Risk acceptable?}
    E -->|No| F[Implement risk reduction measure]
    F --> G{Which type of measure?}
    G --> H[Inherently safe design]
    G --> I[Safeguarding/protective measures]
    G --> J[Information for use<br/>warnings, training, PPE]
    H --> C
    I --> C
    J --> C
    E -->|Yes| K[Document and finalize<br/>risk assessment]
```

[Confirmed] The hierarchy of risk reduction measures shown above—prioritizing inherently safe design first, then safeguarding/protective measures, and information for use (warnings, training, PPE) as the last resort—is a foundational principle of ISO 12100, reflecting that eliminating a hazard through design is generally considered more reliable than relying on a person to follow a warning or wear protective equipment correctly and consistently.

### Risk Estimation Parameters

| Parameter | Description |
| --- | --- |
| Severity of harm | The extent of injury or damage that could result if the hazard is realized (e.g., minor injury, serious injury, fatality) |
| Probability of occurrence | Combines the frequency/duration of exposure to the hazard, the probability of a hazardous event occurring, and the possibility of avoiding or limiting the harm |
| Frequency and duration of exposure | How often and how long a person is exposed to the hazard zone |
| Possibility of avoiding harm | Whether a person could reasonably avoid or limit harm once a hazardous event begins (e.g., through reaction speed, escape routes) |

[Inference] Risk is generally conceptualized as a combination of these factors rather than severity alone, since a hazard with severe potential consequences but extremely low probability of occurrence and exposure may represent lower overall risk than a hazard with moderate consequences but frequent exposure and high probability of occurrence—this multiplicative or combinatorial view of risk (rather than treating severity in isolation) underlies most standardized risk assessment methodologies, including risk graphs and risk matrices, though the exact mathematical or graphical combination method varies between specific methodologies.

### Common Risk Assessment Methodologies

| Methodology | Approach | Output |
| --- | --- | --- |
| Risk matrix | Qualitative grid plotting severity against probability/likelihood categories | Risk level classification (e.g., low/medium/high) |
| Risk graph (per ISO 13849-1) | Structured decision tree using severity, exposure frequency, and avoidance possibility to determine required Performance Level | Required Performance Level (PLr) for safety functions |
| Risk graph (per IEC 62061 / IEC 61508) | Similar structured decision approach, outputting required Safety Integrity Level | Required SIL for safety functions |
| Hazard and Operability Study (HAZOP) | Systematic examination of process deviations from design intent using guide words | Identified hazards and operability issues, typically for process/chemical systems |
| Failure Mode and Effects Analysis (FMEA) | Bottom-up analysis of component/system failure modes and their effects | Prioritized list of failure modes requiring mitigation |

#### Risk Matrix Structure (Example)

| Severity ↓ / Probability → | Rare | Unlikely | Possible | Likely |
| --- | --- | --- | --- | --- |
| Catastrophic | Medium | High | High | Extreme |
| Major | Low | Medium | High | High |
| Moderate | Low | Low | Medium | High |
| Minor | Low | Low | Low | Medium |

[Confirmed] A risk matrix provides a relatively simple, visually intuitive qualitative risk categorization tool, but [Inference] its simplicity is also a commonly cited limitation, since the boundaries between qualitative categories (e.g., what precisely distinguishes "possible" from "likely" probability) can be somewhat subjective and inconsistently applied between different assessors unless the organization establishes clear, specific definitions for each category—this subjectivity concern is a documented critique of purely qualitative risk matrix approaches relative to more structured methodologies like risk graphs, which use more explicit decision criteria.

### ISO 13849-1 Risk Graph for Performance Level Determination

**Key Points**

- [Confirmed] ISO 13849-1's risk graph methodology determines the required Performance Level (PLr) for a safety function based on three parameters: severity of injury (S), frequency and/or duration of exposure to the hazard (F), and possibility of avoiding the hazard or limiting harm (P).

#### ISO 13849-1 Risk Graph Parameters

| Parameter | Categories |
| --- | --- |
| Severity (S) | S1 = slight (normally reversible) injury; S2 = serious (normally irreversible) injury or death |
| Frequency/Exposure (F) | F1 = rare to less frequent exposure and/or short exposure duration; F2 = frequent to continuous exposure and/or long exposure duration |
| Possibility of Avoidance (P) | P1 = possible under specific conditions; P2 = scarcely possible |

#### ISO 13849-1 Risk Graph (Conceptual Structure)

```mermaid
flowchart LR
    Start["Start"] --> S{Severity}
    S -->|S1| F1{Frequency/Exposure}
    S -->|S2| F2{Frequency/Exposure}
    F1 -->|F1| P1a{Avoidance}
    F1 -->|F2| P1b{Avoidance}
    F2 -->|F1| P2a{Avoidance}
    F2 -->|F2| P2b{Avoidance}
    P1a -->|P1| PLa["PLr = a"]
    P1a -->|P2| PLb["PLr = b"]
    P1b -->|P1| PLb2["PLr = b"]
    P1b -->|P2| PLc["PLr = c"]
    P2a -->|P1| PLc2["PLr = c"]
    P2a -->|P2| PLd["PLr = d"]
    P2b -->|P1| PLd2["PLr = d"]
    P2b -->|P2| PLe["PLr = e"]
```

**Example**

A safety-rated laser scanner protecting against a hazard capable of causing serious/irreversible injury (S2), with frequent operator exposure to the hazard zone (F2), and where avoidance is scarcely possible due to the speed of the hazardous motion (P2), would trace through the risk graph to a required Performance Level of PLr = e, the highest performance level category, reflecting the combination of severe consequence, frequent exposure, and low avoidance possibility—[Confirmed] this progressively higher PLr requirement for combinations trending toward greater severity, exposure, and lower avoidance possibility is the intended behavior of the risk graph methodology, designed so that more severe/likely/unavoidable hazard scenarios require more robust (higher-integrity) safety functions.

### IEC 62061 / IEC 61508 Risk Assessment for Safety Integrity Level (SIL)

- [Confirmed] IEC 62061 (the machinery-sector-specific application of IEC 61508) uses a broadly analogous but distinctly structured risk assessment approach to determine required Safety Integrity Level (SIL), incorporating similar underlying factors (severity, frequency/exposure, probability of avoidance, and additionally probability of the hazardous event occurring) but through a different scoring/graph structure than ISO 13849-1's risk graph.
- [Inference] Organizations select between the ISO 13849-1 (Performance Level) and IEC 62061/61508 (SIL) frameworks based on factors such as the industry sector's prevailing convention, the complexity of the safety function's architecture, and sometimes customer or regulatory preference, since both frameworks are generally considered valid approaches to functional safety for machinery and neither is universally mandated over the other in most jurisdictions—though the specific applicability and any regulatory preference should be confirmed for the specific industry and region of application.

### Task-Based Risk Assessment

**Key Points**

- [Confirmed] Task-based risk assessment structures the analysis around the specific tasks personnel perform in relation to the machine or system (e.g., normal operation, changeover, cleaning, maintenance, fault clearance) rather than only considering the machine's normal automatic operating state, since many serious machinery injuries occur during non-standard tasks such as maintenance or troubleshooting rather than during routine automatic operation.
- This approach requires enumerating the full range of foreseeable tasks—including those requiring temporary bypass of safeguards (e.g., maintenance requiring guard removal)—and separately assessing risk for each identified task.

#### Task-Based Risk Assessment Task Categories

| Task Category | Example |
| --- | --- |
| Normal automatic operation | Routine production cycle with all guards in place |
| Setup/changeover | Adjusting fixtures or programs for a new product variant |
| Cleaning | Removing debris, washdown procedures |
| Maintenance | Scheduled or corrective maintenance, potentially requiring guard removal |
| Fault clearance/troubleshooting | Diagnosing and clearing a jam or fault condition |
| Training | New personnel learning to operate the equipment |

[Inference] Task-based risk assessment is generally considered a more thorough approach than assessing only normal automatic operation, since it explicitly surfaces higher-risk scenarios (such as maintenance requiring temporary guard defeat) that a normal-operation-only assessment might overlook—this reflects a broader recognized principle in machinery safety that a significant proportion of serious injuries occur during non-routine tasks, though the specific proportion of injuries attributable to non-routine tasks versus normal operation varies by industry and equipment type and should be referenced from relevant injury statistics for a specific sector rather than assumed universally.

### Collaborative Robot Application Risk Assessment Considerations

[Confirmed] Risk assessment for collaborative robot applications, as addressed under the consolidated ISO 10218-2:2025, requires additional considerations beyond traditional guarded-robot risk assessment, since physical contact between the robot and an operator may occur as a normal, anticipated part of operation rather than only as an abnormal event; this requires evaluating the specific contact scenarios (quasi-static versus transient contact per the power and force limiting framework), verifying compliance with body-region-specific force/pressure limits, and re-assessing whenever tasks, tooling, or the collaborative workspace configuration change, since these changes could alter the contact scenarios or their associated risk.

### Documentation of Risk Assessment

| Document Element | Purpose |
| --- | --- |
| Machine/system description and intended use | Establishes scope and boundary conditions for the assessment |
| Hazard identification list | Enumerates all identified hazards, typically by hazard type (mechanical, electrical, thermal, etc.) |
| Risk estimation for each hazard | Documents severity, exposure, and avoidance/probability factors leading to a risk level or required PL/SIL |
| Risk reduction measures applied | Documents the specific measures (design, safeguarding, information) implemented for each hazard |
| Residual risk evaluation | Documents remaining risk after mitigation and the basis for judging it acceptable |

[Confirmed] Maintaining formal, traceable risk assessment documentation is generally considered essential not only for demonstrating regulatory/standards compliance but also for supporting later re-assessment when the system, its tasks, or its operating environment change, since a documented record of why specific risk reduction measures were selected (and what hazards/risk levels drove those decisions) provides the necessary baseline against which the impact of any subsequent change can be evaluated.

### Common Pitfalls in Risk Assessment Practice

- **Assessing only normal operation**: Overlooking maintenance, changeover, and fault-clearance tasks where guards may be bypassed or unusual exposure occurs, as discussed under task-based risk assessment above.
- **Treating risk assessment as a one-time activity**: [Inference] Failing to re-assess risk when the system, task, tooling, or operating environment changes can leave outdated risk assessments in place that no longer accurately reflect actual operating conditions, a concern the ISO 10218:2025 transition guidance explicitly addresses by recommending periodic reviews especially when tasks or environments change, reflecting a broader principle applicable to risk assessment generally rather than being unique to that specific standard transition.
- **Inconsistent application of qualitative categories**: As noted under risk matrix limitations, applying subjective judgment inconsistently across different hazards or different assessors without clearly documented category definitions can undermine the reliability and repeatability of the assessment's conclusions.
- **Underestimating foreseeable misuse**: ISO 12100's framework explicitly requires considering foreseeable misuse (reasonably predictable human behavior that deviates from intended use) in addition to intended use, and omitting this consideration can result in an incomplete hazard identification that misses realistic operational scenarios.

**Related Topics**

- ISO 10218 and ISO/TS 15066 standards (application-specific risk assessment requirements for industrial and collaborative robots)
- Reliability engineering and FMEA (FMEA as both a standalone reliability tool and a risk assessment input methodology)
- Functional safety performance levels and Safety Integrity Levels (ISO 13849, IEC 61508/62061) as outputs of risk assessment
- Robotic work cell design (safety architecture decisions driven by risk assessment outcomes)
- Environmental and stress testing (verification that implemented risk reduction measures perform reliably under specified conditions)