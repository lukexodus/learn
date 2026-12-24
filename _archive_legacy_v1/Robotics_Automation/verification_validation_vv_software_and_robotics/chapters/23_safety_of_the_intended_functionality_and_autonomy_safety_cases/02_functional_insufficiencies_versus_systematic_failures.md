## Functional Insufficiencies versus Systematic Failures


### Overview

Two of the most consequential distinctions in autonomy Verification & Validation (V&V) are often blurred in practice: a **systematic failure** and a **functional insufficiency**. Both are "design-level" problems in the sense that they are not caused by random wear-out or chance events, and both can be reproduced when the same conditions recur. Yet they differ fundamentally in *where the deficiency lives*, *what the system did relative to its specification*, and *which standard, method, and evidence type is appropriate to address them*.

- A **systematic failure** is a failure related in a deterministic way to a certain cause (a development error, a flawed process, a wrong tool, an incorrect requirement transcription) that can only be eliminated by changing the design, the manufacturing process, the operational procedures, or the documentation. The system **deviates from its specification**: something was built, coded, configured, or integrated *wrongly*. It is the domain of **ISO 26262** (functional safety) and, for general electrical/electronic/programmable systems, **IEC 61508**.
- A **functional insufficiency** is a limitation of the intended functionality, or of its implementation, that can lead to hazardous behavior even though **the system performs exactly as specified and implemented**. The system **meets its specification**, but the specification or the technology is inadequate for some situation. It is the domain of **ISO 21448 (SOTIF)**.

The shortest way to remember the difference: a systematic failure means *"we built it wrong"* (implementation deviates from a correct specification, or the process that produced it was deficient), whereas a functional insufficiency means *"we built it as intended, but what we intended is not good enough for every situation it will meet."*

**Key Points**

- Systematic failures are **deviations from specified behavior** with a deterministic trigger; functional insufficiencies are **adequate-to-specification but inadequate-to-reality** behaviors.
- Both differ from **random hardware failures**, which are probabilistic, occur during the lifetime of a hardware element, and follow failure-rate statistics (FIT rates).
- The distinction determines the **standard** (ISO 26262 vs ISO 21448), the **primary evidence** (process rigor, verification coverage vs. scenario-based validation and exposure), the **risk classification** (ASIL vs. validation target), and the **mitigation strategy** (fault avoidance and control vs. discovery, restriction, and performance improvement).
- The boundary is genuinely **gray** in several cases: specification errors, machine-learning behavior, sensor limitations documented in the datasheet but ignored in design, and requirement omissions can be classified either way depending on definitions. A rigorous safety case documents the classification rule it used and applies it consistently.
- For machine-learned components, the "specification" is often implicit (defined by data), making the systematic-failure/insufficiency boundary difficult; many practitioners treat ML performance limitations as insufficiencies while treating defects in the ML *development process* (data pipeline bugs, wrong labels from a tooling error) as systematic failures.
- Definitions, terminology, and edge-case classifications vary by standard edition and organization; verify against the current published texts.

---

### Three Classes of Hazard Cause: Positioning the Pair

To understand the pair, place it within the complete taxonomy of causes of hazardous behavior in a road vehicle or autonomous product.

| Cause Class | Nature | Specification Relationship | Governing Framework |
| --- | --- | --- | --- |
| **Random hardware failure** | Probabilistic, occurs during lifetime, follows failure-rate distributions | System deviates from spec due to component breakdown | ISO 26262 (hardware metrics: SPFM, LFM, PMHF), IEC 61508 |
| **Systematic failure** | Deterministic given cause; reproducible; eliminated by design/process change | System deviates from a correct spec due to a development or process error | ISO 26262, IEC 61508 |
| **Functional insufficiency** | Deterministic given triggering condition; reproducible; arises from inadequate intended function or technology limits | System meets spec, but spec or technology is inadequate | ISO 21448 (SOTIF) |
| **Reasonably foreseeable misuse** | Human behavior outside intended use | System meets spec; use is unintended | ISO 21448, human factors |
| **Malicious interference** | Intentional, adaptive | System is manipulated to deviate | ISO/SAE 21434, UN R155 |

```mermaid
flowchart TD
    H[Hazardous behavior of an autonomous function] --> Q1{Does system behavior deviate from its specification?}
    Q1 -->|Yes| Q2{Is the cause chance hardware degradation during lifetime?}
    Q2 -->|Yes| RF[Random hardware failure: ISO 26262 hardware metrics]
    Q2 -->|No| SF[Systematic failure: ISO 26262 process and verification]
    Q1 -->|No, behaves as specified| Q3{Is the specification or technology inadequate for the situation?}
    Q3 -->|Yes| FI[Functional insufficiency: ISO 21448 SOTIF]
    Q3 -->|No, user acts outside intent| MU[Foreseeable misuse: human factors and SOTIF]
    Q1 -->|Caused by malicious actor| SEC[Security threat: ISO/SAE 21434]
```

The decision tree above is a **first-pass classification aid**, not a rule of nature. Real hazardous events often involve combinations (for example, a latent systematic software defect that only manifests under a functional-insufficiency triggering condition).

---

### Systematic Failures in Detail

#### Definition and Characteristics

ISO 26262 defines a **systematic failure** as a *failure related in a deterministic way to a certain cause, that can only be eliminated by a change of the design or of the manufacturing process, operational procedures, documentation or other relevant factors*. Key characteristics:

| Characteristic | Explanation |
| --- | --- |
| **Deterministic causation** | Given the same inputs, state, and environment, the failure recurs; it is not a chance event |
| **Origin in development** | Requirements, design, implementation, integration, tooling, configuration, or process errors |
| **Present from the start** | Dormant defects exist from delivery (or introduction of an update) and are triggered later |
| **Not reducible by redundancy of identical elements** | Two identical copies of the same flawed design fail identically (common-cause) |
| **Eliminated by change** | Fixing requires modifying design, code, process, or documentation, not replacing a worn part |
| **Not characterized by failure rate** | The concept of a "FIT rate" does not apply to a deterministic bug in the same way as to random hardware; instead, integrity is argued through process rigor and verification coverage |

#### Sources of Systematic Failures

| Source | Example |
| --- | --- |
| **Requirements defects** | Missing, ambiguous, contradictory, or wrongly derived safety requirement (for example, unit mismatch between requirement and design) |
| **Architectural / design defects** | Missing independence between primary and monitor, incorrect interface specification, timing assumptions violated |
| **Implementation defects** | Coding errors, integer overflow, race conditions, uninitialized variables, off-by-one errors, incorrect state-machine transitions |
| **Integration and configuration defects** | Wrong calibration values, mismatched software versions, incorrect parameter set, build-system errors |
| **Tool-induced defects** | Compiler bug, code generator error, incorrect model-to-code translation, flawed test tool |
| **Process defects** | Skipped review, inadequate change control, missing traceability, insufficient competence |
| **Documentation and operational defects** | Wrong maintenance instructions, incorrect service procedures |
| **Data-pipeline defects (ML context)** | Labeling tool bug, train/test leakage from a pipeline error, wrong preprocessing at deployment versus training |

#### Handling Systematic Failures (ISO 26262 Approach)

Because systematic failures cannot be characterized statistically, ISO 26262 controls them through **rigor commensurate with risk** (the ASIL) across the lifecycle:

| Mitigation Layer | Techniques |
| --- | --- |
| **Fault avoidance (prevention)** | Structured requirements engineering, safety analyses, design principles (modularity, simplicity, encapsulation), coding standards (MISRA C/C++), static analysis, formal methods at high ASILs, rigorous reviews |
| **Fault detection (verification)** | Requirement-based testing, structural coverage (statement, branch, MC/DC per ASIL), back-to-back testing, fault-injection, regression testing, independent verification |
| **Fault control (runtime)** | Diagnostics, plausibility checks, watchdogs, memory protection, safe-state transitions, diverse redundancy to reduce common-cause exposure |
| **Process assurance** | Tool qualification, confirmation measures (reviews, audits, assessments), configuration and change management, competence management |

Integrity level is expressed through the **ASIL (A to D)**, determined from severity (S), exposure (E), and controllability (C) in a hazard analysis and risk assessment (HARA). Higher ASIL demands stronger methods and higher coverage.

**Example: a systematic failure (unit mismatch).**

```c
/* Requirement (correct): AEB shall trigger when time-to-collision < 1.5 s.
   Sensor interface delivers relative speed in km/h and distance in metres. */

float compute_ttc(float distance_m, float rel_speed_kmh) {
    /* DEFECT: missing conversion from km/h to m/s (divide by 3.6). */
    return distance_m / rel_speed_kmh;          /* systematic failure */
}

/* The function "works" in the sense of executing without error, but it deviates from the
   specified behavior in a deterministic, reproducible way for every input.
   Detection: requirement-based unit test with a reference value,
   static analysis with unit/dimension checking, code review.
   Elimination: fix the code (divide by 3.6), not add redundancy of the same code. */
```

The failure is reproducible for every input, arises purely from a development error, and is eliminated only by changing the code; two identical copies (redundancy) would compute the same wrong value.

---

### Functional Insufficiencies in Detail

#### Definition and Characteristics

ISO 21448 defines a **functional insufficiency** as an *insufficiency of specification or performance limitation of the intended functionality or of its implementation, that can lead to a hazardous behavior or inability to prevent/detect and mitigate a reasonably foreseeable misuse*. Key characteristics:

| Characteristic | Explanation |
| --- | --- |
| **No deviation from specification** | The system behaves as specified and as implemented; there is no bug in the classic sense |
| **Inadequate for a situation** | The specification, algorithm, sensor, or actuator is not sufficient in some scenario |
| **Requires a triggering condition** | Harm arises when a specific scenario condition exposes the insufficiency |
| **Reproducible but hard to enumerate** | Given the triggering condition, behavior repeats; but the full set of conditions is unknown (Area 3 of the four-area model) |
| **Not fixed by redundancy of identical elements** | Identical sensors or models share the same limitation |
| **Reduced by discovery and design improvement** | Found through analysis, testing, and field data; mitigated by better performance, restrictions, or detection-and-response |
| **Statistical validation** | Residual risk is argued through exposure-based and scenario-based validation against a validation target |

#### Categories of Functional Insufficiency

| Category | Description | Examples |
| --- | --- | --- |
| **Specification insufficiency** | The specified behavior is incomplete, ambiguous, or wrong for some situations, even though implemented faithfully | No requirement for behavior at sun-glare; ambiguous ODD boundary; no rule for contradictory lane markings |
| **Sensor performance limitation** | Physical or algorithmic limits of sensing | Camera dynamic range; radar clutter from stationary metal; lidar in fog |
| **Perception algorithm limitation** | Detection, classification, tracking limits, including ML uncertainty | Misclassifying overturned truck; poor recall for partially occluded pedestrians |
| **Prediction and decision limitation** | Models of other agents or planning logic inadequate | Unmodeled abrupt cut-in; oscillation at ambiguous scenes; overly optimistic gap acceptance |
| **Actuation limitation** | Actuators cannot execute the command adequately | Brake deceleration limit on low friction; steering-rate limit |
| **HMI and human-interaction insufficiency** | Interface fails to convey state or expectation | Mode confusion; warning too late |
| **Insufficient detection of own limitation** | System cannot recognize that it is operating outside competence | Missing glare detector; no OOD detection |

#### Handling Functional Insufficiencies (ISO 21448 Approach)

Rather than process rigor scaled by ASIL, SOTIF applies an **iterative discovery-and-reduction process** aimed at shrinking the known-unsafe and unknown-unsafe scenario areas:

| Activity | Techniques |
| --- | --- |
| **Identify** | STPA, sensor-limitation catalogs, guide-word analysis, accident/incident data, fleet data mining, expert workshops |
| **Specify triggering conditions** | Convert each insufficiency into scenario attributes (weather, lighting, geometry, actor behavior) |
| **Mitigate** | Improve sensors or algorithms, add diverse modalities, restrict the ODD, detect and respond to limitations (OOD detection, degradation), conservative planning, driver monitoring |
| **Verify (known hazardous scenarios)** | Scenario-based testing of identified triggering conditions with performance metrics and confidence bounds |
| **Validate (unknown hazardous scenarios)** | Exposure-based operation, shadow mode, search-based and generative discovery, discovery-rate arguments |
| **Monitor in operation** | Field data, near-miss analysis, OTA update loop |

Acceptance is expressed through a **validation target** (an acceptable rate of hazardous behavior, justified by a risk argument) rather than an ASIL.

**Example: a functional insufficiency (sun-glare).**

```python
# Specification (correct and faithfully implemented):
#   "Trigger AEB when the camera detects a pedestrian in the ego path
#    with confidence >= 0.8 and time-to-collision < 1.5 s."

def aeb_decision(pedestrian_confidence: float, ttc_s: float) -> bool:
    return pedestrian_confidence >= 0.8 and ttc_s < 1.5     # correct per specification

# Situation: low sun directly ahead reduces contrast. The camera network outputs
# confidence 0.55 for a real pedestrian. The function returns False.
# There is no bug and no fault: the function behaved exactly as specified.
# The insufficiency lies in the sensor/perception performance limit (and in the absence
# of a specified reaction to degraded confidence), triggered by the low-sun condition.
# Mitigation is not "fix the comparison" but: add radar confirmation, add a glare detector
# that reduces speed authority and warns the driver, extend training data,
# and validate against the triggering condition.
```

---

### Side-by-Side Comparison

| Dimension | Systematic Failure | Functional Insufficiency |
| --- | --- | --- |
| **Core question** | Did the system deviate from what was specified? | Was what was specified adequate for the situation? |
| **System vs. specification** | Deviates | Conforms |
| **Origin** | Development or process error | Limits of specification, technology, or algorithms |
| **Typical cause examples** | Coding bug, wrong parameter, missing requirement transcription, tool error | Sensor limitation, ML misclassification, incomplete spec, unmodeled behavior of others |
| **Trigger** | Often any input that exercises the defect (or a specific state/timing) | A specific triggering condition in the operating scenario |
| **Dependence on environment** | Often low (may occur in benign conditions) | High (arises in particular scenarios) |
| **Determinism** | Deterministic, reproducible | Deterministic given the triggering condition, but the set of conditions is unknown |
| **Statistical characterization** | Not via failure rate; via process rigor and coverage | Via exposure-based validation and scenario coverage |
| **Governing standard** | ISO 26262 (and IEC 61508) | ISO 21448 (SOTIF) |
| **Risk classification** | ASIL A to D | Severity, controllability, validation target (no ASIL) |
| **Primary prevention** | Fault avoidance through rigorous process and design | Discovery of insufficiencies and triggering conditions; performance improvement; restriction |
| **Primary detection** | Reviews, static analysis, requirement-based and structural-coverage testing, fault injection | Scenario-based testing, stress and adversarial testing, shadow mode, field monitoring |
| **Effect of identical redundancy** | Ineffective (common-cause) | Ineffective (shared limitation) |
| **Effective redundancy** | Diverse implementation, independent teams and tools | Diverse sensing modalities, diverse algorithms and data |
| **Completeness argument** | Compliance with process and verification coverage per ASIL | Four-area model, discovery-rate trend, residual-risk validation |
| **Post-release handling** | Field problem reporting, corrective actions | Field monitoring for new triggering conditions, OTA improvements, ODD restriction |
| **Fixing** | Change design, code, process, or documentation | Improve capability, add detection-and-response, restrict function, update spec |

---

### Why the Distinction Matters for V&V

#### 1. Different Evidence Is Persuasive

- Evidence for controlling **systematic failures** emphasizes **process compliance and verification completeness**: traceability from requirements to tests, structural coverage metrics, review records, tool qualification, static-analysis results, independent confirmation.
- Evidence for controlling **functional insufficiencies** emphasizes **scenario coverage, performance statistics by condition, exposure, discovery-rate trends, and residual-risk estimates**.

A safety case that offers only process evidence for an insufficiency-type hazard (for example, "the perception code was developed to ASIL D") is **irrelevant to the hazard**: correctly developed software can still be insufficient. Conversely, offering only scenario-test results for a systematic defect (for example, "we drove 10 million km") does **not** show absence of a deterministic bug that might trigger only under a rare state.

#### 2. Different Testing Strategies

| Testing Goal | Systematic Failure Focus | Functional Insufficiency Focus |
| --- | --- | --- |
| **Test design basis** | Requirements, design specification, code structure | Hazard analysis, triggering conditions, ODD attributes, accident and field data |
| **Coverage measure** | Requirement coverage, statement/branch/MC/DC coverage, interface coverage | Scenario and ODD coverage, parameter-space coverage, boundary and interaction coverage |
| **Oracle** | Specified behavior (expected outputs) | Safety criteria, performance thresholds, hazard-avoidance metrics |
| **Test environment** | Unit, integration, SIL/HIL | Scenario simulation, proving ground, public road, shadow mode |
| **Discovery method** | Static analysis, model checking, fault injection | Search-based falsification, adaptive stress testing, anomaly mining |

#### 3. Different Metrics and Acceptance

Systematic capability is asserted at the level of **ASIL-appropriate methods**; residual risk from insufficiencies is asserted through a **validation target**. Conflating them leads to unfalsifiable claims such as "ASIL D perception, therefore no missed pedestrians."

#### 4. Different Organizational Ownership

Systematic-failure work typically sits with software and systems engineering quality functions, while insufficiency work involves perception, data, scenario, and operations teams. A gap between these groups is a common source of hazards that fall between the standards.

#### 5. Different Change-Management Impact

- A **bug fix** (systematic) usually has localized impact and is verified by targeted regression and impact analysis.
- An **insufficiency mitigation** (for example, retrained ML model, modified ODD, new sensor) can shift behavior across many scenarios and requires broad revalidation.

---

### The Gray Zone: Ambiguous and Boundary Cases

The distinction is clear in canonical examples but blurred in several categories. A rigorous program identifies these cases and decides classification explicitly.

| Boundary Case | Argument for Systematic Failure | Argument for Functional Insufficiency | Common Practice |
| --- | --- | --- | --- |
| **Specification error (wrong or missing requirement)** | Development error in requirements engineering deviates from the *true* intent | System meets the *written* specification; the specification is inadequate | Often treated as insufficiency of specification (SOTIF) if system conforms to the written spec; as systematic failure if the requirement was mis-transcribed from a correct higher-level requirement |
| **Known sensor limitation ignored in design** | Design process failed to apply datasheet limits (process error) | Limitation is physical performance limit | Insufficiency, but the *failure to analyze it* is a process gap worth recording |
| **ML misclassification on rare object** | Training-data gap can be viewed as a development deficiency | Model behaves as trained; performance limit of learned function | Usually insufficiency (performance limitation); defects in the training *tooling or pipeline* are systematic |
| **Race condition triggered only by specific timing** | Deterministic implementation defect | Occurs only in rare conditions (like a triggering condition) | Systematic failure (implementation defect), despite rarity |
| **Algorithm correct but numerically unstable at extreme inputs** | Implementation defect (missing guard) | Limit of the algorithm's valid operating region | Depends on whether the operating region was specified; if the requirement covers the region, systematic; if not, insufficiency of specification |
| **Timing assumption violated under load** | Design/integration defect (insufficient timing analysis) | Platform performance limitation | Typically systematic (integration/timing analysis error) unless the limit was unknowable |
| **Wrong calibration for a vehicle variant** | Configuration error | Function inadequate for variant | Systematic (configuration/process error) |
| **Prediction model lacks a behavior class** | Missing requirement | Model limitation vs. real behavior | Usually insufficiency of specification/performance limit |
| **Map data error causing wrong behavior** | Data-quality defect in production | Function relies on imperfect data | Data-integrity defect (systematic in the supply/production process) when erroneous; insufficiency when accurate-but-incomplete maps are inadequate for the function |
| **Fault in a monitor that fails to detect a limitation** | Monitor malfunction | Monitor design inadequate for the limitation | Depends on whether the monitor deviated from its spec |

**Practical decision heuristic** (a tool, not a rule):

1. Identify the **reference specification** at the appropriate level (stakeholder intent, system requirement, software requirement).
2. Ask **"Did the implementation deviate from that reference?"** If yes, it is a systematic failure (or random hardware failure if due to degradation) relative to that reference.
3. If the implementation conforms, ask **"Is the reference itself adequate for the ODD scenarios?"** If no, it is a functional insufficiency (specification or performance).
4. Where the answer depends on *which* level of specification is the reference, **record the chosen reference level** and ensure analyses under both standards address the hazard, so nothing falls into the gap.

**Principle of non-omission:** when classification is uncertain, address the hazard under *both* frameworks (process rigor **and** scenario-based validation). The cost of duplicated analysis is small compared to a hazard assigned to neither.

---

### Interaction and Compounding: When Both Occur Together

Real hazardous events frequently combine classes.

| Combination | Mechanism | Example |
| --- | --- | --- |
| **Insufficiency exposes a latent systematic defect** | A rare triggering condition drives the system into a code path that was never exercised | Extreme glare causes a perception fallback branch to execute; the branch has an uninitialized variable |
| **Systematic defect masks an insufficiency mitigation** | A monitor designed to detect limitations has an implementation bug | OOD detector threshold mis-scaled by a unit error, so it never triggers |
| **Mitigation introduces new systematic failures** | Added complexity for SOTIF measures adds defects | New sensor fusion module for redundancy has integration bugs |
| **Mitigation for one class creates the other** | A fail-safe reaction to random faults causes phantom stops | Diagnostic-triggered emergency stop is itself a hazardous behavior in a fast lane |
| **Common cause across redundant channels** | Identical flawed design or shared training-data gap in "redundant" ML models | Two classifiers trained on the same dataset both miss the same rare object |
| **Random fault worsens a marginal insufficiency** | Sensor degradation reduces already-limited performance | Contaminated camera lens plus low sun |

```mermaid
flowchart LR
    TC[Triggering condition: rare scenario] --> FI[Functional insufficiency: performance limit]
    FI --> HB[Hazardous behavior]
    TC --> LD[Latent systematic defect on rarely executed path]
    LD --> HB
    RF[Random hardware degradation: sensor contamination] --> FI
    SD[Systematic defect in monitor or mitigation] -.disables.-> MIT[Mitigation of insufficiency]
    MIT -.would prevent.-> HB
    HB --> HE[Hazardous event with harm]
```

**Verification implication:** independent analyses under each standard are necessary but not sufficient; teams also need **joint analyses** that examine interactions (for example, fault-tree analysis that includes insufficiency-type basic events with probabilities derived from validation data, and fault-injection tests executed under triggering-condition scenarios).

---

### Worked Example: One Function, Three Cause Classes

**Function:** automatic emergency braking (AEB) for pedestrians using camera and radar fusion.

**Hazardous behavior HB1:** no braking for a crossing pedestrian, leading to a collision.

| Cause | Class | Description | Primary Framework | Primary Mitigation and Evidence |
| --- | --- | --- | --- | --- |
| **C1** | **Random hardware failure** | Camera imager pixel-row failure during operation | ISO 26262 | Diagnostics (image integrity check), redundant radar path; FMEDA-derived hardware metrics |
| **C2** | **Systematic failure** | Software defect: fusion module discards radar tracks with speed exactly zero due to an incorrect comparison (`==` instead of `>=` with tolerance), so a pedestrian pausing mid-crossing is removed from tracking | ISO 26262 | Requirement-based unit tests with boundary values, code review, MC/DC coverage, static analysis; fix code |
| **C3** | **Functional insufficiency** | Camera contrast loss under low sun with wet road glare; classifier confidence drops below the activation threshold although the software behaves as specified | ISO 21448 | Triggering-condition analysis; glare detector and speed restriction; radar confirmation; scenario-based verification; exposure-based validation; field monitoring |
| **C4** | **Specification insufficiency** | Requirement says "brake only when confidence ≥ 0.8" with no defined response to persistent moderate confidence and closing geometry | ISO 21448 (or systematic if mis-transcribed from a higher-level requirement) | Add requirement for degraded-confidence reaction (precautionary braking or warning); verify in scenarios |
| **C5** | **Interaction** | Glare (C3) drives the system into a degraded-confidence fallback path containing an uninitialized variable (latent systematic defect) | Both | Fault-injection under glare scenario; coverage of fallback paths; joint review |

**Analysis of what evidence addresses what.**

| Evidence Item | Addresses C1 | C2 | C3 | C4 | C5 |
| --- | --- | --- | --- | --- | --- |
| FMEDA / diagnostic coverage report | Yes |  |  |  |  |
| MC/DC structural coverage of fusion code |  | Yes |  |  | Partial |
| Static analysis with dimension/logic checks |  | Yes |  |  | Partial |
| Perception recall by condition bin (with confidence lower bound) |  |  | Yes | Partial |  |
| Scenario-based tests of low-sun crossing |  |  | Yes | Yes | Yes |
| Requirement review and hazard-to-requirement traceability |  | Partial |  | Yes |  |
| Fault injection under triggering-condition scenarios | Partial |  |  |  | Yes |
| Shadow-mode exposure and field monitoring |  |  | Yes | Yes | Partial |

The matrix shows why **no single evidence type suffices**: each cause class is visible to a different combination of methods.

**Illustrative tracing artifact.**

```yaml
hazardous_behavior: HB1 "No AEB for crossing pedestrian"
causes:
  - id: C1
    class: random_hardware_failure
    standard: ISO 26262
    evidence: [FMEDA-cam-2025, diag-coverage-report, HIL-fault-injection-batch-3]
  - id: C2
    class: systematic_failure
    standard: ISO 26262
    root_cause: "comparison defect in track-retention logic"
    evidence: [UT-fusion-boundary-set, MCDC-report-v7, static-analysis-run-112, code-review-CR-4471]
    status: fixed_and_regression_tested
  - id: C3
    class: functional_insufficiency
    standard: ISO 21448
    triggering_condition: "low sun < 10 deg within +/-15 deg of camera axis, wet road"
    evidence: [scenario-suite-lowsun-001..120, recall-bins-report, shadow-mode-Q3-analysis]
    mitigation: [glare_detector, radar_confirmation, speed_authority_reduction]
  - id: C4
    class: specification_insufficiency
    standard: ISO 21448
    action: "Add requirement REQ-AEB-214 degraded-confidence precautionary braking"
  - id: C5
    class: interaction
    standard: both
    evidence: [fault-injection-under-glare-suite, fallback-path-coverage-report]
```

---

### Quantitative Perspectives

#### Random versus Systematic versus Insufficiency: Different Mathematics

- **Random hardware failures** are modeled with rates. For a constant failure rate $\lambda$, reliability is

$$R(t) = e^{-\lambda t}$$

and ISO 26262 uses metrics such as the single-point fault metric (SPFM), latent fault metric (LFM), and probabilistic metric for random hardware failures (PMHF).

- **Systematic failures** are not amenable to a meaningful constant $\lambda$; a defect is either present or absent. Integrity is argued qualitatively through process and verification coverage. Where quantitative reasoning is attempted (for example, software reliability growth models), assumptions are strong and contested [Inference].
- **Functional insufficiencies** produce hazardous behavior at a rate determined by **exposure to the triggering condition** and the **conditional probability of failure** given that condition:

$$\lambda_{\text{FI}} = \sum_{c \in \mathcal{C}} \lambda_c \cdot P(\text{hazardous behavior} \mid c)$$

where $\mathcal{C}$ is the set of triggering conditions (scenario classes), $\lambda_c$ is the occurrence rate of condition $c$ per unit exposure, and $P(\cdot \mid c)$ is the conditional failure probability under that condition (estimated from scenario testing and field data). The unknown portion of $\mathcal{C}$ (Area 3) cannot be enumerated, so validation adds an exposure-based bound.

#### Validation-Rate Bound for Insufficiency-Type Hazards

With $k$ hazardous events observed in exposure $T$ and confidence $1-\alpha$, the one-sided upper bound on the rate is obtained from the chi-square relation:

$$\lambda_{\text{up}} = \frac{\chi^2_{1-\alpha}(2(k+1))}{2T}$$

For $k = 0$ and $\alpha = 0.05$ this reduces to approximately $3/T$. The bound assumes stationarity, independence, and exposure representative of the ODD.

```python
from scipy.stats import chi2

def rate_upper_bound(k: int, exposure: float, confidence: float = 0.95) -> float:
    return chi2.ppf(confidence, 2 * (k + 1)) / (2.0 * exposure)

# Insufficiency-type hazard, low-sun scenario class:
#   exposure to the triggering condition is far smaller than total driving exposure,
#   so exposure must be counted PER CONDITION CLASS, not just total hours.
total_hours = 5.0e6
low_sun_hours = 4.0e4            # hours actually spent in the low-sun condition
print(f"Zero events, total exposure: {rate_upper_bound(0, total_hours):.2e} /h")
print(f"Zero events, low-sun exposure only: {rate_upper_bound(0, low_sun_hours):.2e} /h in that condition")
```

**Output** (approximate):



```
Zero events, total exposure: 6.00e-07 /h
Zero events, low-sun exposure only: 7.50e-05 /h in that condition
```

The comparison illustrates a central difference: total mileage can look reassuring while the **conditional exposure** to the triggering condition (which is what the insufficiency depends on) supports a much weaker bound. By contrast, a deterministic systematic defect on a common code path is exercised in every mile, so extensive exposure does reveal it quickly, while a defect on a rarely executed path behaves like an insufficiency for testing purposes, needing targeted coverage rather than mileage.

#### Independence and Redundancy Under Each Class

For redundant channels with individual failure probabilities $q_1, q_2$, the combined failure probability is the product only under independence. Common-cause modeling via a beta factor gives

$$P_{\text{fail}} \approx \beta\, \bar{q} + (1-\beta)\, q_1 q_2$$

Systematic failures and shared insufficiencies raise $\beta$ substantially (identical design, shared data, common assumptions), which is why **diversity** (different algorithms, modalities, data, teams) is the effective remedy in both cases, whereas **replication** protects only against random hardware failures.

---

### Processes and Techniques Mapped to Each Class

| Technique | Random HW | Systematic | Functional Insufficiency |
| --- | --- | --- | --- |
| FMEA / FMEDA | Primary | Supportive | Supportive (limitation-oriented adaptation) |
| Fault tree analysis | Primary | Qualitative use | Used with triggering-condition events |
| STPA | Supportive | Yes (requirement flaws) | Primary (unsafe control actions, contextual factors) |
| Coding standards, static analysis |  | Primary | Supportive |
| Requirement-based testing, MC/DC |  | Primary | Supportive |
| Formal verification (model checking, proofs) |  | Primary for critical logic | Applicable to envelopes and monitors |
| Fault injection | Primary | Yes (robustness paths) | Yes (under triggering conditions) |
| Diagnostics and safe states | Primary | Yes | Yes (limitation detection) |
| Scenario-based testing |  | Supportive | Primary |
| Search-based/adaptive stress testing |  | Yes (finds deep defects) | Primary |
| Sensor and perception performance characterization |  |  | Primary |
| Shadow mode and field monitoring |  | Supportive | Primary |
| OOD detection and uncertainty monitoring |  |  | Primary |
| Independent safety envelope (formal driving model) | Yes | Yes | Primary |
| Tool qualification |  | Primary | Supportive |
| Data governance for ML |  | Yes (pipeline defects) | Yes (data coverage) |

Techniques that appear in multiple columns illustrate that the classes are not walled off; for example, **search-based testing** finds systematic defects triggered by unusual states and insufficiencies triggered by unusual scenarios, and **independent safety envelopes** protect against both.

---

### Applying the Distinction to Machine-Learning Components

Machine learning complicates the classification because the "specification" is a data-defined function.

| ML Situation | Classification Guidance | Rationale |
| --- | --- | --- |
| Model trained correctly, misclassifies a rare object absent from training data | Functional insufficiency | Behavior is consistent with training; performance limit |
| Training-data labeling tool bug systematically mislabels a class | Systematic failure (process/tool) | Development-process defect with deterministic effect |
| Train/test leakage from a pipeline bug inflates measured performance | Systematic failure (V&V process) | Verification process defect causing invalid evidence |
| Preprocessing differs between training and deployment (normalization mismatch) | Systematic failure | Implementation/configuration deviation from the intended pipeline |
| Model confidence poorly calibrated, causing thresholds to fail | Functional insufficiency (performance) | Limitation of the learned function; mitigations: calibration, OOD detection |
| Quantization or compiler optimization changes model outputs beyond tolerance | Systematic failure (tool/implementation) | Deviation of deployed model from validated model |
| Adversarial perturbation flips prediction | Insufficiency (robustness) and/or security threat | Depends on whether perturbation is natural or malicious |
| Distribution shift due to new geography or sensor hardware revision | Functional insufficiency (and change-management gap) | ODD or hardware changed relative to validated conditions |
| Bug in runtime OOD monitor implementation | Systematic failure of the mitigation | Monitor deviates from its specification |

**Safety pattern for ML:** treat the **learned function** under the insufficiency framework (data coverage, performance by condition, monitors, envelopes, exposure-based validation) and treat the **surrounding software, data pipeline, tooling, and deployment chain** under the systematic-failure framework (process rigor, verification, tool qualification, reproducible builds, dataset and model versioning). A **deployment-equivalence check** (that the deployed model and preprocessing match the validated artifacts bit-for-bit or within a documented tolerance) closes an easily missed systematic-failure gap.

```python
import numpy as np

def deployment_equivalence_check(reference_outputs, deployed_outputs, atol=1e-4, rtol=1e-3):
    """Systematic-failure guard: deployed (quantized/compiled) model must match validated model."""
    ref = np.asarray(reference_outputs)
    dep = np.asarray(deployed_outputs)
    max_abs = float(np.max(np.abs(ref - dep)))
    ok = np.allclose(ref, dep, atol=atol, rtol=rtol)
    return {"equivalent": bool(ok), "max_abs_diff": max_abs}

# Run over a fixed, versioned golden input set at every release; a failure indicates a
# tool-chain or deployment defect (systematic), not a performance limitation.
```

---

### Implications for Safety Cases and Assurance Arguments

A well-structured safety argument (for example, in UL 4600, ISO/TR 4804, or an ISO 26262/21448 combined case) separates and then integrates the two classes.



```
G1  Residual risk of hazardous behavior HB is acceptable
|-- S1  Argue over cause classes of HB
|-- G2  Random hardware failures are controlled (ISO 26262 hardware metrics, diagnostics)
|-- G3  Systematic failures are avoided or controlled (process rigor, verification, tool qualification)
|-- G4  Functional insufficiencies are identified, mitigated, and validated (ISO 21448 activities)
|-- G5  Foreseeable misuse is addressed (HMI, driver monitoring, ODD enforcement)
|-- G6  Interactions between classes are analyzed (joint FTA, fault injection under triggering conditions)
|-- G7  Classification decisions and boundary cases are documented and consistently applied
|-- G8  Evidence is diverse and trustworthy (independent review, simulator credibility, tool qualification)
```

**Key argument obligations**

1. **Classification rule stated:** the case defines the reference specification level and the rule used to place each hazard cause in a class, including gray-zone decisions.
2. **Coverage of both classes for each hazardous behavior:** every hazardous behavior traces to causes under all applicable classes.
3. **Independence and diversity claims justified:** redundancy claims specify which class of failure they defend against.
4. **Interaction analysis present:** combined-cause scenarios are analyzed, not assumed away.
5. **Field feedback assigned to classes:** incident triage records whether the root cause was systematic (fix and process improvement), insufficiency (new triggering condition, scenario catalog update), random hardware (reliability data), or misuse.
6. **Change management by class:** updates trigger the appropriate re-verification (regression and coverage for code changes; scenario revalidation and exposure for performance or ODD changes).

**Root-cause classification in incident triage** (supports feedback into the correct process):

| Root-Cause Finding | Class | Feedback Target |
| --- | --- | --- |
| Defect in code or configuration deviating from spec | Systematic | Development process, verification gaps, tool qualification |
| Requirement missing or wrong relative to true intent | Specification insufficiency or systematic (requirements) | Hazard analysis, requirement review practices |
| Sensor/algorithm limit under identified condition | Functional insufficiency | Insufficiency catalog, scenario catalog, ODD, mitigations |
| Component wear-out or degradation | Random hardware failure | Reliability data, diagnostics, maintenance |
| User acted outside intent | Misuse | HMI, driver monitoring, communication, ODD enforcement |
| Malicious manipulation | Security | Threat analysis, security controls |

---

### Extension Beyond Automotive: Robotics and Other Autonomous Products

The distinction applies wherever autonomy is engineered.

| Domain | Systematic Failure Example | Functional Insufficiency Example |
| --- | --- | --- |
| **Collaborative robot** | Safety PLC logic error in speed-and-separation monitoring zones | Lidar misses a person in dark clothing on a reflective floor while behaving per specification |
| **Warehouse AMR** | Wrong unit conversion in stopping-distance computation | Planner lacks a rule for negotiating a narrow aisle with an oncoming forklift |
| **UAV / drone** | Integer overflow in altitude-hold controller | Obstacle detection fails on thin wires; GPS-denied urban canyon behavior not specified |
| **Agricultural/mining machine** | Incorrect geofence parameter loaded for a site | Perception cannot distinguish dust cloud from obstacle |
| **Maritime autonomy** | COLREG rule implemented with inverted give-way logic | Radar/AIS fusion cannot handle small unlit vessels in clutter |

Domain standards (ISO 10218, ISO/TS 15066, ISO 3691-4, IEC 61508 derivatives, JARUS SORA) may not use SOTIF vocabulary, yet the analytical split, *implementation deviated from specification* versus *specification inadequate for reality*, remains a productive way to organize hazard causes and choose evidence.

---

### Common Pitfalls and Misconceptions

| Pitfall | Why It Is Wrong | Remedy |
| --- | --- | --- |
| **"ASIL D development eliminates perception risk"** | Process rigor addresses systematic failures, not performance limits | Add SOTIF activities and validation targets |
| **"Extensive mileage proves absence of software defects"** | Rarely executed paths and specific states hide deterministic bugs | Targeted coverage, static analysis, formal methods, fault injection |
| **"Redundancy of identical channels solves both classes"** | Identical channels share systematic defects and insufficiencies | Diversity of design, sensing, data, and teams |
| **"If it meets the spec, it is safe"** | The spec may be insufficient | Validate the spec against hazards and real conditions (SOTIF) |
| **"Every failure must be classified into exactly one class"** | Interactions and gray zones are common | Document classification rule; analyze under both frameworks when uncertain |
| **"Insufficiencies are just bugs in disguise"** | Different causes, evidence, and remedies | Keep the distinct process while allowing joint analysis |
| **"Random failure rates apply to software"** | Deterministic defects are not chance events | Use process rigor and coverage, not FIT rates, for software integrity |
| **"ML is entirely an insufficiency issue"** | Pipeline, tooling, and deployment defects are systematic | Apply both frameworks to different parts of the ML lifecycle |
| **"Fixing the bug closes the hazard class"** | A mitigation can create new systematic or insufficiency issues | Re-run hazard analysis and regression after each change |
| **Confusing exposure across classes** | Insufficiency risk depends on conditional exposure to triggering conditions | Count exposure per condition class; weight by ODD |
| **Documenting only one standard's evidence** | Hazards fall between frameworks | Maintain a hazard-to-cause-class traceability matrix |

Behavior of specific systems and classification of individual edge cases vary by implementation and organizational definitions; treat the examples as illustrative.

---

### Practical Checklist

1. **Fix the reference specification levels** (stakeholder intent, system requirements, software requirements) so "deviation" is well defined.
2. **For each hazardous behavior, enumerate causes** and classify them: random hardware, systematic, functional insufficiency, misuse, security.
3. **Record classification rationale,** especially for gray-zone cases, and apply it consistently across the program.
4. **Address systematic failures** with fault avoidance (requirements rigor, design principles, coding standards, static analysis), verification (requirement-based tests, structural coverage, formal methods where warranted), and control (diagnostics, safe states), scaled to ASIL.
5. **Address functional insufficiencies** with insufficiency and triggering-condition catalogs, functional modifications, scenario-based verification, exposure-based validation against a justified target, and field monitoring.
6. **Ensure redundancy claims state the class they defend against** and use diversity where common-cause classes dominate.
7. **Perform joint analyses** for interactions: fault injection under triggering-condition scenarios, combined fault trees, review of fallback and degraded paths for latent defects.
8. **Treat ML as two-layered:** learned function under the insufficiency framework; pipeline, tools, and deployment under the systematic-failure framework, with deployment-equivalence checks.
9. **Verify mitigation elements themselves** (monitors, envelopes, fallbacks) as safety elements subject to both frameworks.
10. **Route incident findings by root-cause class** to the appropriate corrective process and update catalogs and evidence accordingly.
11. **Maintain traceability** from hazardous behavior to causes, classes, mitigations, and evidence, and review for orphaned hazards between frameworks.
12. **Re-verify by class after changes:** regression and coverage for code changes; scenario, performance, and exposure revalidation for capability or ODD changes.

---

**Conclusion**

Systematic failures and functional insufficiencies are two distinct routes by which a correctly powered, non-degraded autonomous system can behave hazardously. In a systematic failure, the system deviates from what was specified because of a deterministic development or process error, and it is controlled by rigor in requirements, design, implementation, verification, and tooling, scaled by ASIL under ISO 26262. In a functional insufficiency, the system does exactly what was specified, yet the specification, sensing, algorithm, or actuation is inadequate for some triggering condition, and it is controlled by discovery of insufficiencies, mitigation through performance improvement, restriction, or detection-and-response, and validation of residual risk against an explicit target under ISO 21448. The classes call for different evidence, different metrics, and different remedies; identical redundancy defeats neither; and process credentials cannot substitute for scenario validation, nor mileage for verification coverage. Because real hazards often combine classes and because boundary cases such as specification errors and machine-learning behavior sit in a gray zone, a credible safety case states its classification rule, addresses each hazardous behavior under both frameworks, analyzes interactions explicitly, and feeds field findings back to the correct process, so that no cause falls between the standards.

**Related Topics**

- ISO 26262 ASIL determination, systematic capability, and hardware architectural metrics (SPFM, LFM, PMHF)
- ISO 21448 four-area model, triggering-condition analysis, and validation targets
- Random hardware failures, FMEDA, and diagnostic coverage
- Common-cause failure analysis, beta-factor modeling, and diversity strategies
- Requirements engineering defects and specification validation
- Tool qualification and tool confidence levels for systematic-failure control
- STPA for identifying unsafe control actions and contextual causal factors
- Machine learning assurance: AMLAS, ISO/PAS 8800, data-pipeline integrity, OOD detection
- Scenario-based testing, edge and corner case generation, and exposure-based validation
- Fault injection under triggering-condition scenarios and joint safety analyses
- Root-cause analysis and incident triage by cause class
- Assurance cases (UL 4600, GSN) and confidence arguments for multi-class hazard coverage
- Independent safety envelopes and runtime assurance (Simplex architectures)