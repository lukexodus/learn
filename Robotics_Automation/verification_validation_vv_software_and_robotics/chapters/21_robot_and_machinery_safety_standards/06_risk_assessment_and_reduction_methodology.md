## Risk Assessment and Reduction Methodology


### Definition and Purpose

Risk assessment and reduction methodology encompasses the broader family of systematic techniques — beyond the ISO 12100 process specifically — used to identify hazards, estimate and evaluate risk, and select and verify risk reduction measures across the design, integration, and operational life of machinery and robotic systems. While ISO 12100 defines the mandated process structure for machinery safety, the practical execution of that process draws on a toolkit of complementary analytical techniques — Failure Mode and Effects Analysis (FMEA), Hazard and Operability Study (HAZOP), Fault Tree Analysis (FTA), System-Theoretic Process Analysis (STPA), and risk matrix/ALARP frameworks — each suited to different system characteristics, failure modes, and levels of analytical rigor. Understanding when and how to apply each technique, and how their outputs interrelate, is a distinct competency from knowing the ISO 12100 process structure alone.

### Position Relative to ISO 12100 and the Standards Family

$$\text{ISO 12100 (process structure)} \rightarrow \text{Risk Assessment Techniques (this topic)} \rightarrow \text{ISO 10218/ISO 13482/ISO/TS 15066 (domain-specific requirements)}$$

ISO 12100 specifies *that* hazard identification, risk estimation, and risk evaluation must occur; the techniques covered here specify *how* each step can be systematically executed with rigor and traceability, feeding directly into the domain-specific requirements of the robot and machinery safety standards, and ultimately into the acceptance criteria verified through Hardware-in-the-Loop (HIL) fault injection and Robot-in-the-Loop (RIL) testing described elsewhere in this curriculum.

### Overview of Core Techniques

```mermaid
flowchart TD
    START["System Definition & Boundaries"] --> APPROACH{"Analysis<br/>Direction"}
    APPROACH -->|"Bottom-up:<br/>component failure to system effect"| FMEA["FMEA / FMEDA"]
    APPROACH -->|"Top-down:<br/>undesired event to contributing causes"| FTA["Fault Tree Analysis"]
    APPROACH -->|"Structured deviation<br/>from design intent"| HAZOP["HAZOP"]
    APPROACH -->|"Control-structure &<br/>interaction focused"| STPA["STPA"]
    FMEA --> EVAL["Risk Evaluation<br/>(matrix, ALARP, quantitative)"]
    FTA --> EVAL
    HAZOP --> EVAL
    STPA --> EVAL
    EVAL --> REDUCE["Risk Reduction<br/>(ISO 12100 three-step method)"]
```

#### Failure Mode and Effects Analysis (FMEA)

A bottom-up, inductive technique that systematically examines each component or function of a system, identifies its potential failure modes, and traces the local and system-level effects of each failure. **FMEDA** (Failure Mode, Effects, and Diagnostic Coverage Analysis) extends this to explicitly quantify what fraction of failures are detected by diagnostic mechanisms, directly supporting the safe failure fraction and diagnostic coverage metrics required by IEC 61508 and referenced in HIL fault injection campaign design.

$$RPN = S \times O \times D$$

A commonly used (though not universally mandated) FMEA scoring approach computes a Risk Priority Number as the product of severity ($S$), occurrence/probability ($O$), and detection difficulty ($D$) ratings, providing a relative prioritization metric for corrective action, though [Inference] the multiplicative RPN approach is generally understood among practitioners to have known limitations — for instance, it can produce equal scores for meaningfully different risk profiles — which is why many rigorous programs supplement or replace pure RPN ranking with severity-based action thresholds that do not permit a low-severity, high-occurrence item to be treated as equivalent to a high-severity, low-occurrence item regardless of matching RPN scores.

#### Hazard and Operability Study (HAZOP)

A structured, team-based technique originating in process industries, applying guide words (e.g., "no," "more," "less," "reverse," "other than") systematically to each element of a system's design intent to identify deviations that could constitute hazards — particularly effective for identifying hazards arising from unexpected interactions or parameter deviations rather than single-component failures alone.

#### Fault Tree Analysis (FTA)

A top-down, deductive technique starting from a defined undesired top event and working backward to identify the combinations of contributing basic events (component failures, human errors, environmental conditions) that could cause it, connected via logical AND/OR gates — well suited to quantifying the probability of a specific undesired outcome when the probabilities of contributing basic events are known or can be estimated.

$$P(\text{top event}) = P(A) \times P(B) \quad \text{(AND gate)} \qquad P(\text{top event}) = P(A) + P(B) - P(A)P(B) \quad \text{(OR gate)}$$

FTA's quantitative structure makes it particularly valuable for demonstrating that a specific hazardous event's probability has been reduced to an acceptable level through the combination of independent risk reduction measures, since each measure's contribution can be explicitly represented as a branch in the tree.

#### System-Theoretic Process Analysis (STPA)

A more recent technique framing safety as a control problem rather than solely a component-reliability problem: hazards arise not only from component failure but from inadequate control actions within a system's control structure (a control action applied too early/late, applied when unsafe, not applied when required, or applied for too long/short a duration). STPA is particularly well suited to complex software-driven robotic systems where many safety-relevant incidents arise from correct-functioning components interacting in unintended ways, a failure mode that traditional component-failure-focused techniques like FMEA can systematically underweight.

[Inference] STPA's growing adoption in software-intensive robotics and autonomous systems is generally attributed to this specific strength — addressing emergent, interaction-driven hazards — rather than STPA being considered a wholesale replacement for FMEA/FTA, since the latter remain well suited to genuine component-failure-driven hazard analysis that STPA does not specifically emphasize.

### Comparative Technique Selection Guidance

| Technique | Best Suited For | Limitation |
| --- | --- | --- |
| FMEA/FMEDA | Component-level failure identification, diagnostic coverage quantification | Can miss hazards from correct-component interaction rather than failure |
| HAZOP | Identifying hazards from parameter/process deviations, complex interacting systems | Resource-intensive, requires structured team facilitation |
| FTA | Quantifying probability of a specific, well-defined undesired event | Requires the top event to be well-defined in advance; less suited to open-ended hazard discovery |
| STPA | Software-driven and complex control-interaction hazards, emergent behavior | Less mature/standardized tooling; can be less familiar to traditional reliability engineering teams |

[Inference] Because each technique has complementary strengths and blind spots, mature safety programs generally apply more than one technique to the same system rather than relying on a single method exclusively, using, for example, FMEA for component-level diagnostic coverage claims alongside STPA for software/control-interaction hazard discovery.

### Risk Evaluation Frameworks

#### Risk Matrix Approaches

A semi-quantitative technique plotting estimated severity against estimated likelihood/probability on a grid, with predefined risk-level zones (e.g., low, medium, high, intolerable) determining whether further risk reduction is required — valued for its accessibility and ease of consistent application across an organization, though it depends on well-defined, consistently applied severity and likelihood category definitions to avoid subjective drift between assessors.

#### ALARP (As Low As Reasonably Practicable)

A risk evaluation principle holding that risk should be reduced to a level as low as reasonably practicable, weighing the further risk reduction achievable against the cost, time, and effort required to achieve it — risk reduction continues until the cost of further reduction becomes grossly disproportionate to the additional safety benefit gained.

$$\text{ALARP: reduce risk until further reduction cost} \gg \text{marginal safety benefit}$$

ALARP is distinct from a simple fixed risk-acceptance threshold in that it embeds a continuous, proportionality-based judgment rather than a binary pass/fail test against a single numerical criterion, though [Unverified] the specific proportionality judgment applied — how much cost is considered "grossly disproportionate" to a given safety benefit — varies by organization, regulatory context, and jurisdiction, and is not governed by a single universal formula.

#### Quantitative Risk Assessment (QRA)

Where sufficient reliability and failure-rate data exist, fully quantitative approaches (often building directly on FTA structures) express risk as a numerical probability of harm per unit time or exposure, enabling direct comparison against numerical risk acceptance criteria — most feasible for well-characterized component-level failure modes with established reliability data, and least feasible for genuinely novel software-driven or emergent hazards where reliable failure-rate data does not yet exist.

### Integrating Techniques into the ISO 12100 Process

```mermaid
flowchart LR
    LIMITS["Determine Limits<br/>of Machinery (ISO 12100)"] --> HAZID["Hazard Identification"]
    HAZID -->|"apply"| FMEATOOL["FMEA/FMEDA"]
    HAZID -->|"apply"| HAZOPTOOL["HAZOP"]
    HAZID -->|"apply"| STPATOOL["STPA"]
    FMEATOOL --> RISKEST["Risk Estimation<br/>(ISO 12100)"]
    HAZOPTOOL --> RISKEST
    STPATOOL --> RISKEST
    RISKEST -->|"apply"| FTATOOL["FTA (quantify specific events)"]
    RISKEST -->|"apply"| MATRIX["Risk Matrix / ALARP"]
    FTATOOL --> EVAL["Risk Evaluation (ISO 12100)"]
    MATRIX --> EVAL
    EVAL --> REDUCE["Three-Step Risk Reduction (ISO 12100)"]
```

These techniques are not alternatives to the ISO 12100 process; they are the analytical instruments applied within its hazard identification and risk estimation steps, with FTA and risk matrix/ALARP frameworks typically supporting the subsequent risk evaluation step's determination of whether further reduction is required.

### Traceability to Downstream Verification

Each identified hazard and its associated risk reduction measure, however it was derived, must be traceable forward into a specific, verifiable requirement — a safety function's required performance level (feeding ISO 13849 verification), a specific fault scenario for HIL fault injection, or a specific separation distance or force limit for SSM/PFL verification per ISO/TS 15066. A risk assessment technique that produces findings without this forward traceability provides limited practical value, since the ultimate purpose of the analysis is to drive verifiable design and testing requirements rather than to stand as a documentation exercise in isolation.

### Example: Multi-Technique Analysis Record (Conceptual)

| Technique Applied | Finding | Downstream Requirement Generated |
| --- | --- | --- |
| FMEDA | Force sensor failure mode undetected by existing diagnostics | Added redundant sensing; increased diagnostic coverage requirement |
| STPA | Control action "resume motion" issued before human confirmed clear of workspace under specific timing overlap | Added interlock logic; new HIL fault injection test case |
| FTA | Combined probability of undetected sensor fault AND simultaneous human intrusion | Quantified residual risk; confirmed ALARP judgment |
| HAZOP | Deviation: "more" force applied than intended during payload change | Added payload-change-specific force verification test |

### Advantages

- Provides a diverse toolkit matched to different hazard types (component failure, process deviation, control-interaction, quantifiable event probability), reducing the risk of a single technique's blind spots leaving genuine hazards unidentified.
- FMEDA's diagnostic coverage quantification directly supports the safe failure fraction metrics required by functional safety standards and the fault injection verification campaigns designed to confirm them.
- STPA's control-structure framing addresses a documented gap in traditional component-failure-focused techniques, particularly relevant to increasingly software-driven and autonomous robotic systems.
- ALARP and risk matrix frameworks provide structured, defensible bases for risk acceptance decisions, supporting both internal governance and external regulatory/certification review.

### Limitations

- No single technique, nor even the full combination, guarantees complete hazard identification; genuinely novel or unanticipated hazards can still escape even a rigorous multi-technique analysis, directly paralleling the long-tail edge-case identification challenge discussed elsewhere in this curriculum.
- Quantitative techniques (FTA, QRA) depend on the availability and accuracy of underlying failure-rate data, which may be poorly characterized for novel components, software-driven functions, or emergent system-level behaviors.
- Risk matrix approaches, while accessible, are vulnerable to inconsistent application across assessors if severity/likelihood category definitions are not rigorously and consistently defined and applied.
- ALARP's proportionality judgment inherently involves subjective cost-benefit weighing that can vary across organizations and regulatory contexts; [Unverified] the specific threshold at which further risk reduction is considered "grossly disproportionate" is not standardized across industries or jurisdictions.
- Applying multiple techniques increases analytical thoroughness but also increases the resource and schedule cost of the risk assessment process, requiring judgment about which combination of techniques is proportionate to a given system's risk profile and complexity.

### Related Standards and Practices

- **ISO 12100:** Defines the overarching process structure within which these techniques are applied for machinery risk assessment.
- **IEC 61508 / ISO 26262:** Reference FMEDA-derived diagnostic coverage and safe failure fraction metrics as core functional safety verification evidence.
- **ISO 10218 / ISO/TS 15066 / ISO 13482:** Domain-specific standards whose specific requirements (safety function performance levels, force/pressure limits, separation distances) are typically derived using the techniques described here.
- **STPA Handbook and related MIT/Leveson-originated methodology literature:** The primary methodological source for STPA, increasingly referenced in software-intensive and autonomous systems safety engineering practice.
- **Fault Injection in HIL Environments:** Provides the direct verification mechanism for confirming that risk reduction measures derived from these analytical techniques function correctly as designed.

**Next Steps**

- ISO 12100 Risk Assessment for Machinery
- Failure Mode, Effects, and Diagnostic Coverage Analysis (FMEDA)
- System-Theoretic Process Analysis (STPA) and Hazard Analysis Techniques
- ISO 13849 Safety-Related Parts of Control Systems (Performance Level)
- Fault Injection in HIL Environments
- Edge Case and Long-Tail Scenario Identification
- Safety Case Development for Automated Systems