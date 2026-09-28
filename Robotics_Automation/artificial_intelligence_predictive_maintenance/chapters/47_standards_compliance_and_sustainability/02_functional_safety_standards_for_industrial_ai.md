## Functional Safety Standards for Industrial AI


### Overview

Functional safety standards define the requirements a system must meet to reliably detect hazardous conditions and bring equipment to a safe state, using a structured framework of safety functions, safety integrity levels, and validated development processes. As AI and machine learning components — including vibration-based anomaly detectors, vision-based inspection systems, and predictive maintenance models — are increasingly deployed in or alongside industrial control systems, they intersect with this pre-existing functional safety regulatory framework, which was originally developed for deterministic electrical, electromechanical, and programmable electronic systems rather than for probabilistic, data-driven models. This creates a distinctive compliance challenge: AI's probabilistic and non-deterministic behavior does not map cleanly onto the traditional functional-safety assumption of predictable, fully specifiable system behavior, and several new standards and technical reports have emerged specifically to address this gap.

### The Foundational Standards Hierarchy

**Key Points**

- IEC 61508 is the foundational functional safety standard covering electrical, electromechanical, and electronically operated equipment, and it is the framework from which numerous sector-specific standards have been derived.
- IEC 61508 provides the core requirements for safe system design of hardware and software, and functions as the parent framework for sector-specific standards, including IEC 61511 (process industries), IEC 61513 (nuclear applications), and IEC 62061 (discrete manufacturing and machinery).
- Other industrial equipment-specific standards derived from or complementary to this framework include IEC 61131 for PLCs, IEC 61800-5 for variable speed drives, and ISO 13849, which has a broader scope covering safety functions that are not exclusively electrically operated.
- ISO 10218 is a newer functional safety standard specifically addressing collaborative robots ("cobots"), with cobot behavior also governed by the technical specification ISO/TS 15066 — directly relevant wherever an AI-driven inspection or manipulation system operates in shared workspace with human operators.

```mermaid
flowchart TD
    A[IEC 61508: Functional Safety - Foundational Standard] --> B[IEC 61511: Process Industries]
    A --> C[IEC 61513: Nuclear Applications]
    A --> D[IEC 62061: Discrete Manufacturing/Machinery]
    A --> E[ISO 26262: Automotive]
    A --> F[IEC 60601: Medical Equipment]
    D --> G[IEC 61131: PLCs]
    D --> H[IEC 61800-5: Variable Speed Drives]
    A --> I[ISO 13849: Broader Industrial, Non-Electrical Included]
    I --> J[ISO 10218 / ISO-TS 15066: Cobots]
```

### Core Concepts: Safety Functions and Safety Integrity

Functional safety rests on two fundamental concepts. A **safety function** is a specific feature designed to ensure machinery operates safely — for example, a photodiode detecting the presence of a lock-out device that stops an operator from accessing a moving belt, triggering an immediate stop if the safety condition is not met. **Safety integrity** describes the confidence level that the safety function will actually perform as required when called upon.

Safety integrity is quantified via standardized levels, though the exact scheme differs between standards:

- IEC 61508 and IEC 62061 specify four Safety Integrity Levels — SIL1 through SIL4 — defining how potential safety risks are reduced to an acceptable level, with SIL4 representing the highest integrity requirement.
- ISO 13849 uses a related but distinct scheme of five Performance Levels — PL a through PL e — covering safety functions across a broader range of technologies, not limited to electrical/electronic implementations.

IEC 61508 also proposes a structured software design architecture, validation, and testing methodology to incorporate functional safety features, along with a formal coding methodology recommendation (with MISRA C commonly cited as the analogous formal coding standard used in automotive software, though no equivalent formal coding standard specific to industrial AI software currently exists in the same way).

### The Core Tension: AI's Probabilistic Behavior vs. Deterministic Safety Assumptions

The traditional functional safety paradigm assumes a system's behavior can be fully specified, tested against that specification, and shown to fail in predictable, boundable ways. AI — which works on the basis of probability — introduces a qualitatively different failure mode: a trained model's behavior on inputs outside its training distribution is not fully specifiable in advance, and its statistical nature means correctness cannot generally be established via traditional exhaustive test-case coverage the way deterministic software can be. The relevant functional safety standards stress the need to identify all potential risks posed when an operator is using a piece of machinery, with these risks identifiable for each stage of equipment use — a requirement that becomes substantially harder to satisfy exhaustively when the "equipment" includes a learned statistical model rather than only deterministic logic.

This tension is the central open problem motivating recent standards development activity specifically targeting AI within functional safety contexts.

### Emerging AI-Specific Functional Safety Standards and Technical Reports

Recognizing this gap, several extension documents have been developed specifically to address AI-induced non-deterministic risk within the existing functional safety framework:

- **ISO/IEC TR 5469** ("Artificial intelligence — Functional safety and AI systems"), published as a technical report in January 2024, organizes the risks and considerations involved in introducing AI into the functional safety domain.
- **ISO/IEC TS 22440** ("Artificial intelligence — Functional safety and AI systems — Requirements and guidance") builds on the framework established in TR 5469, translating its considerations into requirements applicable within the existing IEC 61508 framework; as of recent tracking this document was at Committee Draft (CD) stage.
- **ISO/PAS 8800** ("Safety and artificial intelligence") is a further publicly-available-specification-track document specifically addressing safety and AI.

These documents position IEC 61508 not as an outdated "parent standard" to be superseded, but as the continuing foundational framework that these AI-specific extensions build upon and adapt for AI-driven and "physical AI" technology trends. [Inference: as technical reports and draft-stage specifications, the precise normative requirements imposed by TS 22440 and PAS 8800 were still being finalized as of these documents' most recently tracked status, so organizations should verify the current publication status and exact requirements text directly against ISO/IEC before treating them as settled compliance obligations.]

### Practical Implications for AI-Based Predictive Maintenance and Monitoring Systems

**1. Distinguishing Safety-Related from Non-Safety-Related AI Functions**

Not every AI-based condition monitoring function falls within functional safety scope. A vibration-based anomaly detector used purely to schedule preventive maintenance (a business/reliability decision) is generally not a safety function; an AI-based system used to trigger an emergency shutdown or interlock in response to a detected hazardous condition is a safety function, and falls within the scope of the applicable functional safety standard (e.g., IEC 61511 in a process industry context, IEC 62061 for discrete manufacturing).

**2. Allocating Safety Integrity Requirements to AI Components**

Where an AI model's output does feed a safety function (e.g., an ML-based vibration classifier triggering an automatic machine stop upon detecting an imminent bearing seizure), the applicable SIL or PL requirement for that safety function applies to the AI component as part of the overall safety loop — requiring the AI's contribution to failure probability, detection latency, and false-negative rate to be characterized and bounded to a degree consistent with the target integrity level.

**3. Validation and Testing Challenges Specific to AI**

Traditional functional safety validation relies on structured software design architecture and exhaustive testing against a specification. For AI components, this is complicated by the absence of a complete, human-authored specification of intended behavior across all possible inputs — validation instead typically relies on statistical characterization of model performance (false-negative/false-positive rates under representative test distributions), out-of-distribution detection and fallback behavior, and often a "safety envelope" architecture where a simpler, traditionally-validated deterministic safety function acts as an independent backstop rather than relying on the AI model's output directly as the sole safety trigger.

**4. Redundant/Independent Safety Architectures**

A common practical mitigation — used even outside AI-specific contexts — is architectural redundancy: for example, a dual lockstep processor architecture running two fail-silent redundant processors simultaneously executing the same code, accelerating development and validation while providing a hardware-level integrity guarantee independent of any single component's correctness. For AI-based safety functions specifically, an analogous pattern is pairing the AI model's output with an independently validated, deterministic monitor that can override or veto the AI's decision when it falls outside expected bounds, rather than trusting the AI output directly as the sole safety-critical signal.

### Example: Positioning an AI Vibration Monitor Relative to Functional Safety Scope

**Example**

Consider a gearbox vibration-based AI anomaly detector deployed on a production line, with two possible integration modes:

**Mode A — Advisory (non-safety-related)**: The AI model's fault probability score is sent to a maintenance dashboard and CMMS work-order system; no automatic machine action is taken based on its output. This usage remains outside functional safety scope — it is a reliability/business decision support tool, not a safety function, and IEC 61508/62061 requirements do not directly apply to the AI model itself in this configuration.

**Mode B — Safety-Triggering (safety-related)**: The AI model's anomaly score is used to automatically trigger an emergency stop when a specific threshold is crossed, replacing or supplementing a traditional vibration-switch interlock. This usage brings the AI model within functional safety scope under IEC 62061 (or IEC 61511 in a process context), requiring: an assigned target SIL for the stop function; characterization of the AI model's detection latency and false-negative rate under representative fault conditions; and, per current best practice, an independent deterministic backstop (e.g., a traditional vibration threshold switch) rather than relying solely on the AI model's judgment as the sole safety trigger.

**Output**



```
Deployment Mode: B (Safety-Triggering)
Applicable Standard: IEC 62061 (discrete manufacturing safety function)
Target Safety Integrity Level: SIL2 (per site risk assessment)
AI Component Role: Primary anomaly detector, feeding emergency-stop logic
Required Mitigations per Current Guidance:
  - Independent deterministic vibration threshold switch as backstop
  - Documented false-negative rate under representative fault test set
  - Out-of-distribution input detection with defined fail-safe behavior
  - Reference: ISO/IEC TR 5469 risk framework; ISO/IEC TS 22440
    requirements (verify current publication stage before citing
    as a compliance basis)
```

### Common Pitfalls

- **Treating any AI-based monitoring system as automatically exempt from functional safety scope**: the determining factor is whether the AI output feeds a safety function (triggers a protective action), not whether the underlying technique is AI-based — an AI system used purely for advisory/scheduling purposes is a different regulatory case than one triggering automatic shutdown.
- **Assuming existing SIL/PL certification of surrounding hardware automatically covers the AI software component**: functional safety certification of a PLC or drive (e.g., under IEC 61131 or IEC 61800-5) does not by itself certify the safety integrity of an AI model whose output that hardware acts upon.
- **Relying solely on statistical validation without an independent deterministic backstop**: given the current state of AI-specific functional safety standards (technical-report and draft stage as of recent tracking), relying purely on an AI model's own statistical performance characterization — without an independent, traditionally-validated safety mechanism — is not yet a broadly established or standardized-compliant approach for high-integrity safety functions.
- **Citing draft-stage documents (e.g., ISO/IEC TS 22440) as settled normative requirements**: given their draft/technical-report status as of recent tracking, compliance claims should be verified against the current official publication status rather than assumed finalized.

### Conclusion

Functional safety for industrial AI sits at the intersection of a mature, well-established regulatory framework (IEC 61508 and its sector-specific derivatives, including IEC 61511, IEC 62061, and ISO 13849) and the comparatively new challenge of characterizing and bounding the risk introduced by probabilistic, data-driven AI components. Emerging technical reports and specifications — ISO/IEC TR 5469, ISO/IEC TS 22440, and ISO/PAS 8800 — are actively being developed to extend the existing IEC 61508 framework to address AI-specific non-deterministic risk, but as of current tracking remain at technical-report or draft stage rather than settled, broadly enforced normative requirements. In the interim, industrial AI systems that feed safety functions are generally expected to be paired with independent, traditionally-validated deterministic safety mechanisms rather than relying on the AI model's output as the sole safety-critical signal.

**Next Steps**

- IEC 61508 Safety Integrity Levels (SIL) and Their Allocation to AI-Fed Safety Functions
- ISO/IEC TR 5469 Risk Framework for AI in Functional Safety Contexts
- Architectural Patterns for Independent Deterministic Backstops to AI Safety Triggers
- ISO 10218 and ISO/TS 15066 for AI-Driven Collaborative Robot Systems
- Statistical Validation Approaches for Non-Deterministic AI Safety Components
- Tracking Publication Status of ISO/IEC TS 22440 and ISO/PAS 8800