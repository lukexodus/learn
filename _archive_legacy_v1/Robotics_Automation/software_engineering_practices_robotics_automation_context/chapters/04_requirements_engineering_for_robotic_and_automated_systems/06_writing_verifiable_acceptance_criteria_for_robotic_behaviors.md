## Writing Verifiable Acceptance Criteria for Robotic Behaviors

### Overview

Acceptance criteria define the observable, measurable conditions under which a requirement is considered satisfied. For robotic behaviors, writing criteria that are genuinely *verifiable*—rather than plausible-sounding but untestable statements—is a distinct skill from writing the requirement itself. A requirement can be well-formed and still have acceptance criteria that are vague, unmeasurable, or untestable given available instrumentation. This topic covers the structural and linguistic patterns that make acceptance criteria for physical, real-time robotic behavior objectively verifiable, and the common failure modes that produce criteria which look rigorous but aren't.

### What Makes Acceptance Criteria "Verifiable"

**Key Points**

- A verifiable criterion specifies: a **measurable quantity**, a **threshold or acceptable range**, a **measurement method/instrument**, and **the conditions under which the measurement is taken** (environmental state, load condition, sample size).
- Missing any one of these four elements makes a criterion effectively unverifiable, even if it reads as precise. "The gripper shall grasp reliably" fails on all four; "The gripper shall achieve grasp success in ≥95% of 200 trials on parts within the specified tolerance range, measured by force-sensor confirmation ≥2N sustained for 500ms" satisfies all four.

### The Four-Element Test Applied

| Element | Weak Example | Strong Example |
| --- | --- | --- |
| Measurable quantity | "grasp reliably" | "grasp success rate" |
| Threshold/range | (none stated) | "≥95%" |
| Measurement method | (none stated) | "force-sensor confirmation ≥2N sustained for 500ms" |
| Conditions | (none stated) | "200 trials, parts within specified tolerance range, ambient temp 20-25°C" |

### Common Structural Patterns for Robotic Acceptance Criteria

**1. Given-When-Then (Behavior-Driven) Format Adapted for Physical Systems**



```
Given: The robot is in READY state with no active faults, ambient
       temperature 20-25°C, and a target object of mass 0.5-2.0kg
       placed within the calibrated pick zone
When:  The pick-and-place command is issued
Then:  The robot shall complete the full cycle (grasp, transport,
       release) within 4.2 seconds, with grasp force sustained
       between 2N and 15N throughout transport, verified across
       ≥500 cycles with a success rate ≥98%
```

**Key Points**

- The "Given" clause must specify physical/environmental preconditions explicitly, not just system-state preconditions—this is the aspect most often under-specified when engineers adapt BDD formats from pure software contexts.
- The "Then" clause should include both the primary success measure (cycle time) and any coupled constraint that must hold *throughout* the behavior, not just at completion (grasp force sustained, not just "grasp succeeded").

**2. Statistical Acceptance Criteria for Probabilistic Behaviors**

Many robotic behaviors (vision-based detection, grasp planning, path planning under uncertainty) are inherently probabilistic—a single pass/fail trial doesn't characterize them adequately. Acceptance criteria for these behaviors should specify a statistical basis.



```
REQ-VIS-019 Acceptance Criteria:
  - True positive detection rate ≥99.0% (95% confidence interval,
    minimum 1000-image validation set spanning documented lighting
    and occlusion conditions per test dataset TD-019)
  - False positive rate ≤0.5% under the same validation set
  - Detection latency: 95th percentile ≤80ms, measured on target
    compute hardware (not development workstation)
```

**Key Points**

- A stated confidence interval and minimum sample size prevents a criterion from being satisfied by a lucky small sample (e.g., 5/5 passes on an easy validation set doesn't demonstrate a 99% true positive rate).
- Latency and performance criteria for perception/planning components should specify measurement on **target deployment hardware**, since development-workstation performance is frequently unrepresentative of embedded/edge compute constraints.

**3. Boundary and Worst-Case Criteria**

Acceptance criteria should explicitly test boundary conditions, not only nominal-case behavior, mirroring the worst-case elicitation principle from physical constraint gathering.



```
REQ-STRUCT-008 Acceptance Criteria (boundary cases):
  - Nominal case: rated payload (10kg) at full reach (900mm),
    structural deflection ≤2mm, verified via strain gauge measurement
  - Boundary case 1: maximum rated payload (12kg, 20% overload margin)
    at full reach, deflection ≤3mm, no permanent deformation on
    post-test inspection
  - Boundary case 2: rated payload at minimum reach (150mm) with
    maximum angular acceleration, verified against structural
    resonance frequency specification (no resonance within
    operational frequency band ±10%)
```

**4. Negative/Exclusionary Criteria**

Some of the most important acceptance criteria for safety-relevant behaviors specify what must **not** happen, which requires careful specification of the test conditions under which the absence is verified (since "nothing happened" is only meaningful if you can confirm the test actually exercised the failure-inducing condition).



```
REQ-SAF-041 Acceptance Criteria (negative):
  - The system shall NOT resume motion after a protective stop until
    explicit operator reset action is received, verified by
    attempting 20 consecutive protective-stop-trigger events and
    confirming zero unintended motion resumptions
  - The system shall NOT exceed 150N momentary contact force during
    any transient (including control-loop overshoot), verified via
    force-torque sensor logging across the full acceleration profile
    range, sampled at ≥1kHz
```

### Acceptance Criteria for Timing/Real-Time Behaviors

```mermaid
flowchart TD
    A[Define timing acceptance criterion] --> B{Deterministic hard real-time requirement?}
    B -- Yes --> C[Specify worst-case execution time WCET bound]
    C --> D[Verify via static WCET analysis + measured stress test]
    B -- No, soft real-time / statistical --> E[Specify percentile latency target]
    E --> F[Verify via measured latency distribution under load,<br/>report p50/p95/p99]
```

**Key Points**

- Hard real-time behaviors (safety-rated stop response, control loop deadlines) require worst-case, not average-case or percentile, acceptance criteria—a 99th-percentile latency criterion is inappropriate where a single deadline miss constitutes a safety violation.
- Soft real-time or best-effort behaviors (perception latency, path replanning time) are more appropriately specified with percentile-based criteria, since occasional outliers may be acceptable if within a documented, bounded frequency.

### Writing Criteria That Match Available Verification Infrastructure

A criterion is only practically verifiable if the organization has (or can build) the instrumentation to measure it. Acceptance criteria authoring should be coupled with a check against verification feasibility.

**Key Points**

- Before finalizing a criterion like "force sustained between 2N and 15N throughout transport," confirm a force sensor with adequate sampling rate and accuracy is actually integrated into the test rig or production hardware—otherwise the criterion is aspirational rather than verifiable as written.
- Where instrumentation is a genuine constraint, either invest in the needed instrumentation or explicitly scope the criterion to what can currently be measured (e.g., "verified via post-hoc inspection for gross deformation" rather than a continuous strain measurement, if continuous strain gauges aren't fitted).

### Common Anti-Patterns

- **Vague qualifiers standing in for measurable thresholds**: "responsive," "robust," "reliable," "as needed," "appropriately"—these read as criteria but provide no basis for an objective pass/fail determination.
- **Single-trial verification of probabilistic behavior**: accepting "it worked in the demo" as satisfying a criterion that implicitly requires a statistical success rate.
- **Percentile-based criteria applied to hard real-time safety functions**: masking rare but safety-relevant deadline misses behind an aggregate statistic that "mostly passes."
- **Omitting environmental/load conditions from the criterion**, so a passing test result doesn't actually confirm the behavior holds under the conditions the system will actually encounter in deployment (e.g., testing grasp force only at room temperature when deployment includes cold-storage environments).
- **Criteria written aspirationally without confirming verification infrastructure exists**, leading to a criterion that can never actually be confirmed as passed or failed due to missing instrumentation.
- **Testing only the nominal case**, omitting boundary/worst-case criteria that are often where real design margins are actually exercised.

**Conclusion**

Verifiable acceptance criteria for robotic behaviors require explicit specification of a measurable quantity, a threshold, a measurement method, and the environmental/load conditions under which measurement occurs—omitting any of these produces a criterion that looks rigorous but cannot be objectively confirmed as passed or failed. Probabilistic behaviors need statistically-grounded criteria (sample size, confidence interval) rather than single-trial pass/fail, hard real-time safety functions need worst-case rather than percentile criteria, and all criteria should be checked against actual verification instrumentation capability before being finalized as requirements. [Inference] The appropriate statistical rigor (sample sizes, confidence levels) for a given criterion generally scales with the severity of failure consequences rather than following one fixed standard across all behaviors.

**Related Topics**

- Use Case and Operational Scenario Modeling
- Safety and Hazard-Derived Requirements
- Functional Versus Non-Functional Requirements in Automation
- Statistical test design and confidence interval determination for validation
- Hardware-in-the-loop (HIL) test infrastructure design
- Requirements Traceability Across Hardware and Software