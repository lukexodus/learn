## Safety and Hazard-Derived Requirements

### Overview

Safety and hazard-derived requirements are requirements whose origin is not a stakeholder's functional wish but a formal hazard or risk analysis process. Rather than asking "what should the system do," this requirements category asks "what must the system do or avoid doing to prevent identified hazards from causing harm." This inverts the typical elicitation flow: instead of requirements driving hazard analysis, hazard analysis drives requirements. Getting this traceability direction right is central to demonstrating regulatory/certification compliance and to avoiding a common failure mode where safety measures are bolted on after the fact rather than derived systematically from identified hazards.

### The Hazard-to-Requirement Pipeline

```mermaid
flowchart TD
    A[System/Task Definition] --> B[Hazard Identification]
    B --> C[Risk Assessment: severity x probability x exposure]
    C --> D{Risk acceptable?}
    D -- No --> E[Determine Risk Reduction Measure]
    E --> F[Derive Safety Requirement]
    F --> G[Allocate to Safety Function / Architecture]
    G --> H[Verify Requirement Satisfied]
    H --> I[Residual Risk Assessment]
    I --> D
    D -- Yes --> J[Requirement Baseline Accepted]
```

**Key Points**

- Hazard analysis is iterative: a derived requirement changes the system, which can introduce new hazards or reduce existing ones, requiring re-assessment (the loop back from residual risk to acceptability check).
- A safety requirement without a traceable hazard justification is a red flag during audit—every safety requirement should answer "which hazard does this mitigate, and how do we know the mitigation is sufficient."

### Hazard Identification Techniques

- **FMEA (Failure Mode and Effects Analysis)**: bottom-up, component-by-component analysis of how each component can fail and what effect results. Well-suited to identifying hazards from hardware/component failure.
- **FTA (Fault Tree Analysis)**: top-down analysis starting from an undesired top event (e.g., "unintended robot motion") and working backward to identify combinations of failures that could cause it.
- **STPA (System-Theoretic Process Analysis)**: treats hazards as emerging from inadequate control of a process, not just component failure—well-suited to complex human-robot interaction and software-driven control logic where the hazard isn't a single component failing but an unsafe control action being issued under specific conditions.
- **HAZOP (Hazard and Operability Study)**: guideword-based technique ("more," "less," "no," "reverse," applied to process parameters) commonly used in process/industrial automation contexts.

[Inference] STPA has seen increasing adoption specifically for robotics and autonomous systems because software/control-logic-driven hazards (not just component failures) are often the dominant hazard source in these systems, though the appropriate technique or combination depends on system architecture and applicable standards.

### From Hazard to Risk Assessment to Requirement

A hazard alone doesn't generate a requirement—it must first be assessed for risk (typically severity × probability × exposure/avoidability), and only hazards with unacceptable risk drive requirements (via risk reduction measures).

**Example progression**



```
Hazard: Robot arm unintended motion while operator's hand is in the workspace.

Risk Assessment (per ISO 12100 methodology):
  Severity: S2 (serious injury possible)
  Exposure: F2 (frequent/regular exposure — operator works near robot each cycle)
  Avoidance: A2 (difficult to avoid due to speed of motion)
  → Risk Category: Unacceptable without mitigation

Risk Reduction Measure Selected: Safety-rated speed and separation monitoring
  (per ISO/TS 15066, Speed and Separation Monitoring method)

Derived Requirement:
REQ-SAF-041: The system shall reduce arm velocity to ≤250mm/s whenever
             the safety-rated zone monitoring detects an operator within
             1.5m of the arm's reachable workspace, and shall execute a
             Category 0 or 1 stop (per IEC 60204-1) if the operator
             enters within 0.5m.
Traces to: Hazard H-014 (unintended motion, operator proximity)
Verification: Timed intrusion-to-response test at rated max approach speed,
              per test procedure TP-SAF-014.
```

**Key Points**

- The requirement specifies a measurable threshold (velocity, distance, stop category) and a verification method, not a vague goal like "the robot shall be safe around operators."
- The requirement explicitly names the risk reduction *method* selected (speed and separation monitoring) because different methods (e.g., power and force limiting vs. speed and separation monitoring) carry different verification approaches and applicable standard clauses.

### Categories of Hazard-Derived Requirements in Robotics

**1. Motion and Force Limiting**

- Maximum velocity/force/torque limits under specific proximity or contact conditions (ISO/TS 15066 biomechanical limits by body region).
- Safe stopping category requirements (IEC 60204-1 Category 0/1/2 stops) tied to specific hazard scenarios.

**2. Zone Monitoring and Access Control**

- Safety-rated sensing zone definitions (reduced-speed zones, protective stop zones) and required response latency.
- Interlocking requirements for guards, light curtains, or safety-rated laser scanners.

**3. Fail-Safe and Fault-Tolerant Behavior**

- Required behavior on loss of power, loss of communication, or detected sensor fault (must default to a defined safe state, not an undefined or last-known state).
- Redundancy/diversity requirements for safety-critical sensing (e.g., dual encoders with cross-checking for position feedback).

**4. Human Factors and Operator Interface Safety**

- Required visibility/audibility of warning indicators before motion resumes.
- Emergency stop reachability and response requirements (per ISO 13850).

**5. Software/Control Logic Safety Requirements**

- Watchdog timeout requirements for control loop health monitoring.
- Prohibited unsafe control actions identified via STPA (e.g., "the control system shall never command simultaneous forward motion on axis 1 and reverse motion on axis 2 while the end effector is below the 200mm safety plane").

### Safety Integrity Level Allocation

Once a risk reduction measure is selected, the required rigor of its implementation is typically expressed via an integrity level (SIL under IEC 61508, PL under ISO 13849-1, ASIL under ISO 26262), which in turn drives architectural and verification requirements—not just behavioral ones.

| Integrity Level Concept | Standard | What It Drives |
| --- | --- | --- |
| SIL 1–4 | IEC 61508 | Required failure rate, architectural redundancy (HFT), verification rigor |
| PL a–e | ISO 13849-1 | Required category (B, 1–4), MTTFd, diagnostic coverage |
| ASIL A–D | ISO 26262 | Required decomposition, independence, verification methods (automotive) |

**Key Points**

- A hazard-derived requirement at a higher integrity level typically also generates *architectural* requirements (e.g., "the safety function shall be implemented with a dual-channel architecture with cross-monitoring, achieving PL d per ISO 13849-1 Category 3"), not just a behavioral threshold.
- These architectural requirements should also be traced back to the originating hazard, since the architecture is a means of achieving the required risk reduction—an auditor should be able to follow the chain: hazard → risk assessment → required integrity level → architecture requirement → verification evidence.

### Documentation and Traceability Structures

A **safety requirements traceability matrix** typically links, at minimum:

| Hazard ID | Risk Assessment Result | Requirement ID(s) | Integrity Level | Verification Method | Verification Status |
| --- | --- | --- | --- | --- | --- |
| H-014 | Unacceptable (S2/F2/A2) | REQ-SAF-041 | PL d | Timed intrusion test TP-SAF-014 | Passed 2024-05-02 |
| H-022 | Unacceptable (S1/F1/A1) | REQ-SAF-058 | PL c | Fault injection test TP-SAF-058 | Passed 2024-05-10 |

**Key Points**

- This matrix is typically the central artifact reviewed during certification audits or internal safety case reviews—it demonstrates that every unacceptable-risk hazard has a corresponding requirement, architecture, and verified evidence, with no gaps.
- Bidirectional traceability matters: not only should every hazard trace forward to a requirement, but every safety requirement should trace backward to a justifying hazard—an unexplained safety requirement with no hazard linkage is often a sign of either undocumented rationale or scope creep.

### Common Anti-Patterns

- **Deriving safety measures without documenting the hazard that justifies them**, making it impossible to later verify the measure is sufficient (or to recognize when it's excessive/unnecessary).
- **Treating hazard analysis as a one-time, project-start activity** rather than revisiting it when the system design changes—a design change can introduce new hazards or invalidate previous risk assessments.
- **Stopping at "identify the hazard" without completing the risk assessment step**, leading to a mitigation being applied without justification for why that specific mitigation (and its associated integrity level) is sufficient for the actual assessed risk.
- **Allocating an integrity level without deriving the corresponding architectural requirements**, resulting in a behavioral requirement that's correctly stated but implemented in an architecture insufficient to actually achieve the claimed integrity level (e.g., claiming PL d behavior from a single-channel, non-diagnosed implementation).
- **Losing bidirectional traceability during iterative design changes**, so that by later project stages it's unclear which hazards a given requirement was originally meant to address.

**Conclusion**

Safety and hazard-derived requirements originate from a structured pipeline—hazard identification, risk assessment, risk reduction measure selection, and only then requirement derivation—rather than from typical stakeholder-driven elicitation. Each resulting requirement should be quantified, tied to a specific verification method, and bidirectionally traceable to the hazard and risk assessment that justified it, with the integrity level allocation (SIL/PL/ASIL) driving not just the behavioral threshold but the required architecture and verification rigor. [Inference] The specific hazard analysis technique(s) selected—FMEA, FTA, STPA, HAZOP, or a combination—generally depend on the dominant hazard sources for the given system architecture and the standards applicable to its deployment domain.

**Related Topics**

- Code Review Practices for Safety-Relevant Code
- ISO/TS 15066 collaborative robot risk assessment methods
- STPA (System-Theoretic Process Analysis) for software-driven control hazards
- Functional Versus Non-Functional Requirements in Automation
- Safety case construction and certification audit preparation
- Fault tree analysis and redundant/diverse architecture design