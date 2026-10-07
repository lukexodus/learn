## ISO 21448 Safety of the Intended Functionality (SOTIF)


### Overview

**ISO 21448:2022**, titled *"Road vehicles: Safety of the intended functionality"*, is an international standard published by ISO in June 2022. It was developed by ISO/TC 22/SC 32/WG 8 as the successor to the publicly available specification **ISO/PAS 21448:2019**. It defines a process, and a body of normative and informative guidance, for identifying and reducing risk from hazards that arise **without any system fault**: situations where the system operates exactly as designed and implemented, yet the design itself is inadequate for a specific condition.

The standard defines **SOTIF** as the *absence of unreasonable risk due to hazards resulting from functional insufficiencies of the intended functionality or from reasonably foreseeable misuse by persons*. It complements **ISO 26262** (functional safety), which addresses hazards caused by malfunctioning behavior of E/E systems (random hardware faults and systematic faults). Together they address the two classical categories of hazard: **faults** (ISO 26262) and **insufficiencies of correct behavior** (ISO 21448). Malicious interference is treated separately by **ISO/SAE 21434**.

**Key Points**

- SOTIF concerns hazards **in the absence of faults**: limitations of sensors, algorithms (including machine learning), actuators, and HMI, plus foreseeable misuse.
- The central technical concepts are **functional insufficiency**, **triggering condition**, and **hazardous event**, together with the **four-area model** (known/unknown × safe/unsafe scenarios).
- The process goal is to **reduce the known-unsafe area (Area 2) and the unknown-unsafe area (Area 3)** to an acceptable residual level, supported by a **validation target** and a defensible argument.
- The standard applies to **emergency intervention systems** (for example, AEB) and to **ADAS and automated driving systems up to SAE Level 2 in normative depth**; for Levels 3 to 5, it gives informative guidance, and higher-level automation typically relies on complementary frameworks (ISO/TR 4804, ISO/TS 5083, UL 4600).
- ISO 21448 is a **process and argument standard**: it prescribes activities and work products but does not set numeric acceptance thresholds; those are determined per project and justified.
- Clause numbering, annex content, and exact wording should be verified against the published edition; details cited here are a technical synthesis and may differ from the standard's precise phrasing.

---

### Motivation: Why SOTIF Exists

Modern driver assistance and automated driving functions depend on **perception, prediction, and decision-making under uncertainty**. Many real accidents involving such systems occur not because a component failed, but because the design did not handle a particular situation:

| Illustrative Situation | Why It Is Not a Fault |
| --- | --- |
| Camera-based AEB fails to detect a pedestrian against a low-sun glare | The camera works as specified; its dynamic range is limited |
| Radar-based ACC brakes for a metal manhole cover or overhead sign gantry | The radar works as specified; classification is ambiguous |
| A neural network misclassifies an unusual object (overturned vehicle) | The network performs as trained; the training data lacked such examples |
| Lane-keeping assist follows faded, ambiguous, or contradictory lane markings | The algorithm behaves per specification; the specification did not cover this |
| Driver over-relies on a Level 2 system and disengages attention | The system operates correctly; the misuse is reasonably foreseeable |
| A predicted trajectory of another vehicle is wrong due to unusual behavior | The predictor works as designed; the behavior was outside its model |

ISO 26262 does not cover these because there is no malfunctioning behavior of an E/E element (the item performs as intended and specified). Absent a dedicated framework, such hazards could be missed. ISO 21448 fills this gap and provides a vocabulary and lifecycle for handling them.

---

### Scope and Positioning

#### Applicability

| Aspect | Coverage |
| --- | --- |
| **Vehicle domain** | Road vehicles (passenger cars, light trucks; guidance often used for heavy vehicles) |
| **Functions** | Emergency intervention systems (for example, AEB, emergency steering), and ADAS/ADS functions |
| **Automation levels** | Normative focus on functions up to SAE J3016 Level 2; informative extension and considerations for Levels 3 to 5 [verify precise scope statement in the published edition] |
| **Hazard sources** | Functional insufficiencies (specification, perception, decision, actuation) and reasonably foreseeable misuse |
| **Excluded** | Faults in E/E systems (ISO 26262), cybersecurity threats (ISO/SAE 21434), hazards specific to the vehicle's own active or passive hazards unrelated to the intended function (for example, toxic material, fire) |

#### Relationship to Other Standards

| Standard | Relationship |
| --- | --- |
| **ISO 26262** | Complementary: faults vs. insufficiencies. Shares hazard analysis concepts (HARA) and lifecycle vocabulary. A function often needs both |
| **ISO/SAE 21434 / UN R155** | Cybersecurity; SOTIF explicitly excludes malicious attacks, but threat analysis feeds triggering conditions such as sensor spoofing when treated as part of safety analysis |
| **SAE J3016** | Provides automation-level taxonomy referenced for scope |
| **ISO/TR 4804 and ISO/TS 5083** | ADS-level guidance integrating safety and cybersecurity, applying SOTIF-style thinking to Level 3+ |
| **UL 4600** | Safety-case framework that consumes SOTIF-type evidence and requires completeness arguments |
| **ISO 34502 / 34503 / 34505** | Scenario-based evaluation framework, ODD taxonomy, scenario categorization; support SOTIF verification and validation |
| **ISO/PAS 8800** (AI safety in road vehicles) | Addresses machine learning specifics that SOTIF discusses at a higher level [verify publication status] |
| **IEEE 2846** | Assumptions about reasonably foreseeable behavior of other road users; supports scenario and validation assumptions |
| **UN R157 (ALKS)** | Regulatory requirements referencing safety management and validation concepts aligned with SOTIF |

```mermaid
flowchart TD
    A[Hazards in road vehicle automation] --> B[Caused by faults]
    A --> C[Caused by insufficiencies with no fault]
    A --> D[Caused by malicious interference]
    B --> B1[ISO 26262 Functional Safety]
    C --> C1[ISO 21448 SOTIF]
    C --> C2[Reasonably foreseeable misuse]
    D --> D1[ISO/SAE 21434 and UN R155]
    C1 --> E[Scenario-based V&V ISO 34502]
    C1 --> F[Safety case UL 4600]
    B1 --> G[ASIL and safety mechanisms]
```

---

### Core Concepts and Terminology

#### Functional Insufficiency

A **functional insufficiency** is a limitation or deficiency in the intended functionality (or its implementation) that can lead to a hazardous behavior or an inability to prevent or detect and mitigate a hazardous event. ISO 21448 distinguishes:

| Category | Description | Examples |
| --- | --- | --- |
| **Insufficiencies of specification** | The specified behavior is incomplete or wrong for some situations | Missing requirement for handling a sun-low-on-horizon scenario; ambiguous ODD boundary |
| **Performance limitations of sensors and perception** | Sensors or algorithms cannot deliver required accuracy, range, or robustness | Camera glare; radar multipath; lidar in fog; ML misclassification of rare objects |
| **Insufficiencies of decision algorithms** | Planning/decision logic chooses a poor action given correct inputs | Late braking due to prediction error; oscillation at ambiguous scenes; unsafe gap acceptance |
| **Insufficiencies of actuation** | Actuators cannot execute the command adequately | Limited braking deceleration on low friction; steering rate limits |
| **Insufficiencies of the HMI / user interaction** | Interface fails to convey state or expectations | Mode confusion; late or unclear warning |
| **Reasonably foreseeable misuse** | User behaves in ways not intended but plausibly expected | Hands-off driving with a hands-on system; using outside ODD |

A **sensor- or algorithm-level** insufficiency is often named a **performance limitation**; ISO 21448 emphasizes that machine learning components exhibit **uncertainty-driven** insufficiencies that are hard to eliminate and must be bounded and mitigated.

#### Triggering Condition

A **triggering condition** is a specific condition of a scenario that serves as an initiator for a subsequent system reaction that leads to a hazardous behavior (given a functional insufficiency). It is the **environmental or situational key that exposes the insufficiency**.

$$\text{Hazardous behavior} \;\Leftarrow\; \text{Functional insufficiency} \;\wedge\; \text{Triggering condition}$$

| Functional Insufficiency | Triggering Condition | Potential Hazardous Behavior |
| --- | --- | --- |
| Camera dynamic-range limitation | Low sun angle directly ahead | Missed detection; no braking for a stopped vehicle |
| Radar clutter handling | Stationary metallic object (manhole cover, sign gantry) at high speed | Phantom braking |
| ML classifier not trained on the class | Overturned truck across lane | Object not recognized as obstacle |
| Lane-marking algorithm limits | Faded or multiple overlapping markings in construction zone | Wrong lane following |
| Prediction model assumptions | Vehicle making an unusually abrupt cut-in | Late reaction and collision |

Identifying triggering conditions is the operational heart of SOTIF analysis: they convert an abstract insufficiency into **testable, searchable scenario conditions**.

#### Hazardous Event, Harm, and Risk

- **Hazardous behavior:** system behavior resulting from a functional insufficiency that can lead to harm (for example, unintended braking, missed braking).
- **Hazardous event:** combination of a hazardous behavior and an operational situation that can lead to harm.
- **Harm:** physical injury or damage to health of persons.
- **Unreasonable risk:** risk judged unacceptable per applicable societal moral concepts. SOTIF requires the developer to define and justify what is **acceptable residual risk** (a **validation target**), typically informed by data and a positive-risk-balance-style rationale.

SOTIF hazard analysis often reuses **ISO 26262 HARA** concepts (severity, exposure, controllability) but replaces fault-based causes with insufficiency-based causes. Note that **ASILs are not assigned in SOTIF**; instead, severity and controllability inform how strongly hazards must be mitigated and how demanding validation targets must be.

#### The Four-Area Model of Scenarios

The standard's signature conceptual model partitions the space of possible scenarios according to whether they are **known** and whether they are **hazardous**:

|  | **Known** | **Unknown** |
| --- | --- | --- |
| **Not hazardous (safe)** | **Area 1:** known safe scenarios | **Area 4:** unknown safe scenarios |
| **Hazardous (unsafe)** | **Area 2:** known unsafe scenarios | **Area 3:** unknown unsafe scenarios |

The SOTIF objective is to **maximize Area 1** by (a) moving scenarios out of **Area 2** (known unsafe) through design mitigation and re-verification, and (b) moving scenarios out of **Area 3** (unknown unsafe) into Area 2 (by discovery) and then Area 1 (by mitigation), until the residual risk from Areas 2 and 3 meets the acceptance criterion.

```mermaid
flowchart LR
    A3[Area 3: unknown unsafe] -->|discovery: analysis, testing, field data| A2[Area 2: known unsafe]
    A2 -->|functional modification, restrictions, warnings| A1[Area 1: known safe]
    A4[Area 4: unknown safe] -.->|not the focus of risk reduction| A1
    A1 -->|change or ODD extension can reintroduce| A2
```

Formally, if $\Omega$ is the set of relevant scenarios in the ODD and $H(\omega)$ indicates a hazardous outcome, the residual risk can be expressed (schematically) as

$$R_{\text{res}} = \sum_{\omega \in \Omega_2 \cup \Omega_3} P(\omega)\, P(H \mid \omega)\, \text{Severity}(\omega)$$

where $\Omega_2$ and $\Omega_3$ are the residual known-unsafe and unknown-unsafe scenario sets. The unknown-unsafe portion cannot be enumerated, so it is bounded through **exposure-based validation** (statistical evidence from adequately representative operation) together with **completeness arguments** about the discovery process. The four-area model is a conceptual tool; the standard does not require literal estimation of $\Omega_3$.

---

### The SOTIF Process

ISO 21448 organizes work into activities that run from concept through release and operation. A useful summary is a **two-phase, iterative** structure: a **development and analysis phase** that reduces Areas 2 and 3, and a **verification and validation phase** that demonstrates the residual risk meets the target, supported by **field monitoring**.

```mermaid
flowchart TD
    S1[Specification and design: function, ODD, architecture] --> S2[Hazard identification and risk evaluation]
    S2 --> S3[Identification and evaluation of potential functional insufficiencies and triggering conditions]
    S3 --> S4[Functional modifications to reduce SOTIF-related risks]
    S4 --> S5[Definition of verification and validation strategy and targets]
    S5 --> S6[Verification: Area 2, known hazardous scenarios]
    S6 --> S7[Validation: Area 3, unknown hazardous scenarios]
    S7 --> S8{Residual risk acceptable and validation target met?}
    S8 -->|no| S3
    S8 -->|yes| S9[SOTIF release decision]
    S9 --> S10[Operation phase: field monitoring and feedback]
    S10 --> S3
```

#### Activity 1: Specification and Design

- Define the **intended functionality**, its **ODD**, operational concept, and system architecture (sensors, algorithms, actuators, HMI).
- Specify the expected **performance** and **limitations** and how limitations are to be handled (warning, degradation, handover, fallback).
- Document **assumptions** about the environment, other road users, and the driver.

#### Activity 2: Hazard Identification and Risk Evaluation

- Identify **hazardous behaviors** of the function (for example, unintended braking, absent braking, unintended steering, wrong lane, late warning).
- Evaluate **hazardous events** using severity and controllability (and exposure of the operational situation), reusing HARA-style methods.
- Define the **acceptance criterion** (validation target) for each hazardous behavior, linked to risk.

#### Activity 3: Identification and Evaluation of Functional Insufficiencies and Triggering Conditions

Systematically analyze each subsystem for insufficiencies and, for each, identify triggering conditions. Typical analysis techniques:

| Technique | Use in SOTIF |
| --- | --- |
| **STPA** | Unsafe control actions; contextual causal factors |
| **FTA / FMEA-style analysis adapted for insufficiencies** | Cause-effect chains without component faults |
| **Sensor-limitation catalogs** | Known limitations of camera, radar, lidar, ultrasonic (weather, materials, geometry) |
| **Guide-word (HAZOP-style) analysis** | Deviations: too early, too late, wrong, missing, more, less |
| **ODD-attribute cross analysis** | Weather × lighting × road × actors combinations |
| **Accident and incident data review** | Real-world triggering conditions |
| **Field and fleet data mining** | Rare disagreements, disengagements, near-misses |
| **Expert workshops and experience databases** | Lessons learned, recalls, known issues |
| **Fault-tree-style "performance limitation trees"** | Decompose perception performance shortfalls |

The **output** is a catalog of insufficiencies with associated triggering conditions, hazardous behaviors, and links to scenarios.

**Example catalog entry (YAML).**

```yaml
id: FI-CAM-017
function: Automatic Emergency Braking (pedestrian)
subsystem: forward camera perception
functional_insufficiency: "Reduced pedestrian detection contrast under direct low sun"
triggering_conditions:
  - "Sun elevation < 10 deg within +/- 15 deg of camera axis"
  - "Wet road with specular reflection"
hazardous_behavior: "No AEB activation for crossing pedestrian"
severity: S3
controllability_assumption: "C3 (driver unlikely to react in time)"
odd_attributes: {lighting: low_sun, road: wet, speed_kmh: [30, 60]}
mitigations:
  - "Radar-based pedestrian cue fusion"
  - "Glare detector -> reduce ACC/AEB speed limit and warn driver"
verification_scenarios: [SC-ped-crossing-lowsun-001..040]
validation_evidence: [EV-FIELD-2025-Q3]
status: mitigated_pending_validation
```

#### Activity 4: Functional Modifications

For each unacceptable risk, choose measures. ISO 21448 lists categories of measures such as:

| Measure Type | Examples |
| --- | --- |
| **Improve sensor/algorithm performance** | Better sensor hardware, additional sensing modality, improved algorithms, larger and more diverse training data |
| **Redundancy and diversity** | Sensor fusion across modalities; diverse ML models; independent monitors |
| **Restrict the function** | Narrow the ODD, limit speed or activation conditions, disable in known problematic conditions |
| **Detect and respond to limitations** | Weather/glare detection, confidence-based degradation, OOD detection, uncertainty-aware planning |
| **Driver monitoring and HMI measures** | Attention monitoring, clear mode indication, warnings, takeover cues |
| **Conservative decision strategies** | Larger safety margins, reduced speed under uncertainty, minimal-risk maneuver |
| **Vehicle-level and infrastructure measures** | Maps, V2X, infrastructure cooperation |
| **Operational measures** | Instructions, training, geofencing, fleet management |
| **Update and improvement processes** | OTA fixes triggered by field monitoring |

Each modification changes the scenario landscape and requires re-verification.

#### Activity 5: Definition of Verification and Validation Strategy

The standard requires a **V&V strategy** that specifies:

- Which **verification** (Area 2, known scenarios) and **validation** (Area 3, unknown scenarios) methods are used.
- **Acceptance criteria** for verification results (for example, pass/fail, coverage) and the **validation target** (for example, tolerable hazardous-behavior rate per hour of operation, as defended by a risk argument).
- Test environments (simulation, HIL, proving ground, public road) and their **credibility** justification.

#### Activity 6: Verification of SOTIF (Area 2: Known Hazardous Scenarios)

Goal: show that identified insufficiencies and triggering conditions have been **adequately mitigated**. Typical methods:

- **Requirement-based and scenario-based testing** of known hazardous scenarios.
- **Sensor and perception performance testing** in stressed conditions (environmental chambers, targeted data collection).
- **Fault-free robustness testing** (noise, occlusion, weather augmentation, sensor degradation models).
- **Injection of triggering conditions** in simulation or on the proving ground.
- **Analysis and review** of design changes and architectural measures.
- **Performance metrics** with confidence bounds rather than point estimates.

Pass criteria are defined ahead of testing; failures lead back to functional modification.

#### Activity 7: Validation of SOTIF (Area 3: Unknown Hazardous Scenarios)

Goal: demonstrate that the **residual risk** from unknown unsafe scenarios is acceptable. Because the unknown cannot be enumerated, validation uses **exposure-based** and **discovery-based** evidence:

- **Extended road and fleet testing** (with or without shadow mode) covering the ODD with representative exposure.
- **Large-scale simulation** with diverse scenario sources and generated edge and corner cases.
- **Randomized and adaptive stress testing** to discover previously unknown failures.
- **Shadow-mode / silent-mode operation:** the function runs on fleet vehicles without actuation; comparison of would-be actions with human behavior and outcomes identifies hazards.
- **Monitoring of disengagements, near-misses, and anomaly scores** to discover new triggering conditions.

**Statistical basis.** If the validation target is a hazardous-behavior rate below $\lambda_0$ per hour with confidence $1-\alpha$, and failure-free exposure $T$ is used with a Poisson model (assuming stationarity and representativeness),

$$T \ge \frac{-\ln \alpha}{\lambda_0}$$

For $\alpha = 0.05$, $T \approx 3/\lambda_0$. If failures are observed ($k$ events), the exact one-sided upper bound solves

$$\sum_{i=0}^{k} \frac{(\lambda_{\text{up}} T)^i e^{-\lambda_{\text{up}} T}}{i!} = \alpha$$

This illustrates why mileage-only validation is infeasible for very low targets (for example, $\lambda_0 = 10^{-8}$/h requires about $3\times 10^8$ failure-free hours) and why SOTIF validation combines exposure with scenario-based methods, analytical arguments, and field feedback. The Poisson-based bound rests on strong assumptions that must themselves be justified [Inference].

```python
from scipy.stats import chi2

def poisson_upper_rate(k_failures: int, exposure_hours: float, confidence: float = 0.95) -> float:
    """One-sided upper confidence bound on a Poisson event rate (per hour)."""
    return chi2.ppf(confidence, 2 * (k_failures + 1)) / (2.0 * exposure_hours)

# Zero observed hazardous behaviors in 2.0e6 hours of shadow-mode exposure:
print(f"{poisson_upper_rate(0, 2.0e6):.2e} per hour (95% upper bound)")
# Two observed events in the same exposure:
print(f"{poisson_upper_rate(2, 2.0e6):.2e} per hour (95% upper bound)")
```

**Output** (approximate):



```
1.50e-06 per hour (95% upper bound)
3.37e-06 per hour (95% upper bound)
```

The zero-failure case reproduces the "rule of three" ($\approx 3/T$). Real programs also weight exposure by ODD representativeness, since hours accumulated in benign conditions do not bound risk in rare critical conditions.

#### Activity 8: Release Decision and Rationale

The developer compiles the **SOTIF argument** (often as part of a safety case): the hazard analysis, identified and mitigated insufficiencies, verification results, validation evidence against the target, and residual-risk rationale. A **release criterion** states that the acceptance criteria are met and that residual risk from unknown scenarios is acceptable given the argument for completeness of the discovery process.

#### Activity 9: Operation Phase and Field Monitoring

After release, SOTIF continues:

- **Field monitoring** of safety-relevant events (interventions, near-misses, complaints, incidents, disengagements).
- **Triggering-condition discovery** from field data; triage and root-cause analysis.
- **Corrective actions:** OTA updates, ODD restrictions, recalls, driver information.
- **Update of the catalogs, scenarios, and validation evidence,** closing the loop to Activity 3.

---

### Sensor, Perception, and Machine Learning Considerations

#### Sensor Performance Limitations (Illustrative Catalog)

| Sensor | Typical Limitations Relevant to SOTIF |
| --- | --- |
| **Camera** | Glare and low sun, low light, tunnel entry/exit transitions, rain and lens contamination, low contrast, unusual appearance, motion blur, rolling-shutter effects |
| **Radar** | Low angular resolution, multipath, clutter from stationary metal objects, poor classification of stationary objects, interference from other radars, reduced detection of low-reflectivity targets |
| **Lidar** | Fog, heavy rain, snow, dust, retroreflectors, dark/absorptive targets, mutual interference, limited range on low reflectivity |
| **Ultrasonic** | Short range, soft targets, wind and acoustic interference |
| **GNSS / IMU / map-based localization** | Urban canyons, tunnels, drift, outdated or erroneous maps, multipath |
| **V2X / connectivity** | Latency, loss, incorrect data |

Each limitation and its triggering conditions feeds the insufficiency catalog and the ODD definition.

#### Machine Learning-Specific Insufficiencies

| ML Issue | SOTIF Relevance |
| --- | --- |
| **Distribution shift** | Real-world inputs differ from training data; performance degrades unpredictably |
| **Rare classes and long-tail objects** | Insufficient training examples; corner-case misclassification |
| **Overconfidence / poor calibration** | Confident wrong outputs defeat threshold-based mitigations |
| **Sensitivity to small perturbations** | Adversarial or naturally occurring perturbations flip predictions |
| **Non-interpretability** | Difficult to specify or verify expected behavior |
| **Data bias and labeling errors** | Systematically wrong behavior in underrepresented conditions |
| **Temporal inconsistency** | Object flicker, ID switches, tracking loss |
| **Dataset leakage in evaluation** | Overestimated performance |

**Mitigation and evidence approaches for ML** (aligned with SOTIF and follow-on work such as AMLAS and ISO/PAS 8800 [verify status]):

- **Data specification and coverage analysis** relative to ODD attributes; independence of training, validation, and test sets.
- **Performance metrics by condition bins** with confidence lower bounds instead of aggregate averages.
- **Robustness testing:** augmentation with weather, blur, noise, occlusion; physically based sensor simulation; metamorphic tests.
- **Uncertainty estimation and OOD detection** with validated detection rates and false-alarm rates.
- **Redundancy and diversity:** independent models, multiple modalities, rule-based cross-checks.
- **Runtime monitors and safety envelopes** that constrain behavior regardless of ML output.
- **Field feedback loops** (drift monitoring, shadow-mode mining) with controlled retraining and regression testing.

**Example: binned perception performance with Wilson lower bounds.**

```python
import numpy as np

def wilson_lower(k, n, z=1.96):
    if n == 0:
        return None
    p = k / n
    denom = 1 + z**2 / n
    centre = p + z**2 / (2 * n)
    margin = z * np.sqrt(p * (1 - p) / n + z**2 / (4 * n**2))
    return (centre - margin) / denom

# Detection results per condition bin: (detected, total)
bins = {
    ("day", "dry"):        (9985, 10000),
    ("day", "rain"):       (4890,  5000),
    ("dusk", "low_sun"):   ( 940,  1000),
    ("night", "wet"):      ( 1780, 2000),
}
requirement = 0.99  # required recall per bin (illustrative)

for cond, (k, n) in bins.items():
    lb = wilson_lower(k, n)
    status = "PASS" if lb >= requirement else "INSUFFICIENT EVIDENCE / FAIL"
    print(f"{cond}: recall={k/n:.4f}, 95% lower bound={lb:.4f} -> {status}")
```

The binned, lower-bound view surfaces the low-sun and wet-night conditions (typical triggering conditions) that an aggregate mean would hide.

---

### Scenario-Based Verification and Validation for SOTIF

SOTIF and scenario-based testing are tightly linked: **triggering conditions become scenario parameters or attributes**, and coverage arguments require systematic scenario sources.

| SOTIF Activity | Scenario-Based Method |
| --- | --- |
| Identify insufficiencies and triggering conditions | Knowledge-driven derivation (STPA, sensor catalogs, workshops); data-driven mining (fleet logs, accident data) |
| Verify known hazardous scenarios (Area 2) | Requirement-based and boundary-value scenarios; combinatorial coverage of triggering-condition parameters; proving-ground replication |
| Discover unknown hazardous scenarios (Area 3) | Search-based and adaptive stress testing; generative scenario models; importance sampling; shadow-mode mining; anomaly detection |
| Argue completeness | Multi-source scenario catalogs, ODD coverage matrices, discovery-rate trends |
| Estimate residual risk | Exposure-weighted evaluation with importance-sampling correction; field statistics |

**Discovery-rate argument.** A pragmatic indicator of Area 3 depletion is the **rate of newly discovered hazardous scenario classes per unit exposure or per unit test effort**. If discovery has declined to (near) zero over a substantial, diverse exposure while the ODD and function are unchanged, this supports (but does not prove) that Area 3 is small. A sudden rise signals ODD change, environment shift, or a weakness in earlier discovery methods. A capture-recapture style estimate can be used heuristically: with two independent discovery methods finding $n_1$ and $n_2$ hazardous scenario classes and $m$ in common, the Lincoln-Petersen estimate of total classes is

$$\hat{N} \approx \frac{n_1 n_2}{m}$$

so the estimated undiscovered count is $\hat{N} - |\text{union}|$. This depends on independence and homogeneity assumptions that rarely hold exactly; treat it as a diagnostic, not a guarantee [Inference].

---

### Worked Example: SOTIF Analysis of an Automatic Emergency Braking Function

**Function:** forward AEB with camera and radar fusion, ODD: highways and rural roads, speeds 30 to 130 km/h, day and night, dry and wet.

**Step 1: Hazardous behaviors**

| ID | Hazardous Behavior | Consequence |
| --- | --- | --- |
| HB1 | No braking for a stopped vehicle in lane | Rear-end collision |
| HB2 | Unintended (phantom) hard braking | Rear-end collision from following vehicle; loss of control |
| HB3 | Late braking due to underestimated closing speed | Collision or higher impact speed |
| HB4 | Braking for the wrong target in adjacent lane | Unnecessary intervention |

**Step 2: Risk evaluation.** HB1 and HB2 at high speed: severity S3; controllability limited (C2 to C3); validation targets set accordingly (illustrative: HB2 rate below one per $10^{7}$ km; HB1 miss rate below a stated fraction of relevant events).

**Step 3: Insufficiencies and triggering conditions (excerpt)**

| ID | Insufficiency | Triggering Condition | Hazardous Behavior |
| --- | --- | --- | --- |
| FI-01 | Radar cannot distinguish overhead structure from stationary vehicle at long range | Sign gantry or bridge on curve at 120 km/h | HB2 |
| FI-02 | Camera classifier weak on partially visible vehicles | Truck trailer crossing with underride geometry | HB1 |
| FI-03 | Camera contrast loss | Low sun, wet road glare | HB1 |
| FI-04 | Tracker association errors | Dense multi-target scene with occlusions | HB4, HB3 |
| FI-05 | Braking actuator limit | Low friction (ice patch) | HB3 (insufficient deceleration) |
| FI-06 | HMI warning too late or ambiguous | Distracted driver | Misuse-related HB1 |

**Step 4: Functional modifications**

- FI-01: add map-based overhead-structure knowledge and camera confirmation gating; suppress hard braking on radar-only stationary targets unless confirmed.
- FI-02: extend training data with underride-truck cases; add lidar-free geometric cross-check via radar micro-Doppler where available.
- FI-03: glare detector reduces speed authority and issues an early warning; fuse radar for confirmation.
- FI-04: improve tracker with multi-hypothesis association; conservative braking when tracks unstable.
- FI-05: friction estimation and adapted braking thresholds; warn driver of reduced capability.
- FI-06: staged warnings and driver-monitoring integration.

**Step 5: Verification (Area 2).** Scenario suites per triggering condition: 40 to 200 concrete scenarios each, with pairwise coverage across parameters (speed, lateral offset, sun angle, friction), executed in SIL, then subset in HIL and on the proving ground. Acceptance: no collision and no HB2 in the defined suite; perception recall lower bounds met per bin.

**Step 6: Validation (Area 3).** Shadow-mode operation on a fleet: $1.5\times 10^{7}$ km with logging of would-be AEB activations versus human braking; mining of disagreements (phantom-brake candidates, missed-brake candidates); search-based simulation campaign to discover unmodeled failures; independent review of discovery-rate trend.

**Step 7: Illustrative results**

| Item | Illustrative Value |
| --- | --- |
| Insufficiencies cataloged | 58 |
| Triggering conditions identified | 143 |
| Verification scenarios executed (SIL) | 310,000 |
| Newly discovered triggering conditions during validation | 11 (of which 9 mitigated by software changes, 2 by ODD restriction) |
| Shadow-mode exposure | $1.5\times10^{7}$ km |
| Observed phantom-brake candidates confirmed as true HB2 | 3 (upper bound on rate computed with confidence) |
| Residual risk decision | Meets validation target with documented assumptions; monitoring thresholds defined |

These figures are illustrative and not measurements from a real system.

**Step 8: Release and monitoring.** Release with an ODD restriction (no operation with sun elevation below a defined threshold when glare is detected), a field-monitoring plan (phantom-brake rate, interventions, near-miss reports), and OTA update procedures with regression suites.

---

### SOTIF and ISO 26262 Interplay in Practice

| Aspect | ISO 26262 | ISO 21448 (SOTIF) |
| --- | --- | --- |
| **Hazard source** | Malfunctioning behavior from E/E faults | Insufficiencies in intended functionality; foreseeable misuse |
| **Risk classification** | ASIL (A to D) from S, E, C | No ASIL; severity and controllability inform risk acceptance and validation targets |
| **Central approach** | Fault avoidance and control, safety mechanisms, diagnostic coverage | Discovery and mitigation of insufficiencies and triggering conditions; validation of residual risk |
| **Evidence style** | Process compliance, analyses, coverage metrics, fault-injection | Scenario-based testing, exposure-based validation, field monitoring |
| **Completion argument** | Compliance with requirements per ASIL | Validation target met, residual unknown-unsafe risk acceptable |
| **Lifecycle after release** | Production, operation, decommissioning; field monitoring for safety issues | Explicit operation-phase monitoring and feedback into insufficiency discovery |

**Practical coordination:** a single hazardous behavior (for example, unintended braking) can arise both from a **fault** (stuck brake command) and from an **insufficiency** (misclassified target). Teams typically share the hazard list, perform SOTIF and fault analyses against the same behaviors, and reconcile requirements so that mitigations do not conflict (for example, a fail-safe reaction to a monitor trigger must not itself become a source of phantom braking). Reuse of the **item definition, HARA-like tables, and safety goals** reduces duplication.

---

### Extending SOTIF Thinking to Higher Automation and Robotics

- **Level 3 to 5 automated driving:** the four-area model, triggering-condition analysis, and validation-target concept remain useful; because the driver is not the fallback, **ODD monitoring, minimal-risk maneuvers, fail-operational architectures, and safety-case-level completeness arguments** carry more weight (see ISO/TR 4804, ISO/TS 5083, UL 4600).
- **Non-automotive robotics and autonomy:** the concept transfers directly. For mobile robots, cobots, UAVs, and agricultural or mining machines, "functional insufficiency plus triggering condition" describes perception and decision limitations (for example, lidar on reflective floors, a person in unusual posture, GPS-denied flight). Domain standards (ISO 10218, ISO 3691-4, ISO 13482, JARUS SORA) may not use the SOTIF vocabulary, but the analysis pattern and the four-area discovery logic are applicable.
- **Learning-enabled components:** SOTIF's emphasis on performance limitations and validation targets aligns with ML assurance frameworks (AMLAS, ISO/PAS 8800) and runtime-assurance architectures.

---

### Tools, Artifacts, and Work Products

| Work Product | Content |
| --- | --- |
| **SOTIF plan / V&V strategy** | Scope, targets, methods, environments, acceptance criteria |
| **Item and function definition, ODD specification** | Intended functionality, boundaries, assumptions |
| **Hazard identification and risk evaluation record** | Hazardous behaviors, hazardous events, severity, controllability, validation targets |
| **Functional insufficiency and triggering-condition catalog** | Structured list with linkage to scenarios, mitigations, evidence |
| **Scenario catalog and coverage matrix** | Logical and concrete scenarios; ODD, parameter, and hazard coverage |
| **Sensor and perception performance reports** | Binned metrics with confidence bounds |
| **Verification reports (Area 2)** | Test results and traceability |
| **Validation reports (Area 3)** | Exposure data, discovery-rate analysis, residual-risk estimates |
| **Simulation credibility report** | Validation of simulators and models used as evidence |
| **SOTIF argument / safety case section** | Claims, arguments, evidence, assumptions, residual-risk rationale |
| **Field-monitoring plan and reports** | Metrics, thresholds, triage and corrective-action records |
| **Change and impact analysis records** | Mapping from updates to affected insufficiencies and evidence |

Typical tool categories: hazard-analysis tools (STPA/FMEA), requirements and traceability systems, scenario management and simulation platforms (supporting OpenSCENARIO/OpenDRIVE), data management and labeling tools, model-based safety analysis tools, and fleet data pipelines. Selection is project-specific.

---

### Limitations, Criticisms, and Pitfalls

- **Unknown-unsafe scenarios cannot be enumerated.** Validation for Area 3 relies on exposure and discovery-based arguments that are inherently probabilistic and assumption-dependent; there is no proof of completeness.
- **No numeric acceptance criterion in the standard.** The developer must define and defend the validation target; two organizations may set very different targets, and comparing claims is difficult.
- **Statistical infeasibility of very low targets by mileage alone.** Combining exposure with scenario-based methods helps, but leaves reliance on simulator credibility and representativeness assumptions.
- **Weak guidance on machine learning depth.** SOTIF acknowledges ML but is not a detailed ML assurance method; complementary standards and methods are needed.
- **Normative scope centered on Level 2 and below.** Extending to Levels 3 to 5 requires additional frameworks and interpretation; the boundary between "SOTIF-compliant" and "safe automated driving" should not be conflated.
- **Interpretation variability.** What counts as a "reasonably foreseeable" misuse or a "sufficient" triggering-condition search is a judgment; assessors may disagree.
- **Risk of checklist compliance.** Following the process without genuine discovery effort (for example, only rehearsing known sensor limitations) can leave Area 3 unexplored.
- **Data bias in field validation.** Exposure from a limited geography, season, or driver population may not represent the ODD, overstating confidence.
- **Interaction with fault-handling reactions.** Safety mechanisms that respond to detected limitations can themselves create hazards (nuisance stops, abrupt degradation); requires joint analysis with functional safety.
- **Regulatory and standards evolution.** Edition changes, related standards (ISO/PAS 8800, ISO/TS 5083, ISO 34502 series), and regional regulations evolve; verify against current documents.

**Common pitfalls and remedies**

| Pitfall | Remedy |
| --- | --- |
| Treating SOTIF as a testing phase only | Integrate from concept: specification, insufficiency analysis, design measures, then V&V |
| Insufficiency catalog based only on known sensor limits | Add multi-method discovery: STPA, data mining, accident data, adversarial and search-based testing |
| Averaged metrics hiding condition-specific failures | Bin performance by ODD attributes and report lower confidence bounds |
| Validation target without justification | Anchor in risk criteria (reference risk, severity, exposure) with documented rationale |
| Over-trusting simulation | Establish credibility with physical validation data and fitness-for-purpose arguments |
| No post-release loop | Define monitoring metrics, thresholds, and update processes before release |
| Mitigations that shift risk elsewhere | Re-run hazard analysis after each functional modification; coordinate with ISO 26262 analyses |

---

### Practical Checklist for Applying ISO 21448

1. **Define the function, ODD, and assumptions** precisely; make the ODD monitorable.
2. **Identify hazardous behaviors and hazardous events;** evaluate severity and controllability; define validation targets with justification.
3. **Catalog functional insufficiencies** across sensors, perception, prediction, decision, actuation, HMI, and foreseeable misuse.
4. **Identify triggering conditions** for each insufficiency using multiple independent methods.
5. **Select functional modifications** (performance improvement, redundancy, restriction, detection and response, HMI) and re-analyze residual risk.
6. **Plan V&V:** environments, methods, acceptance criteria, credibility arguments, and exposure requirements.
7. **Verify Area 2:** scenario-based tests of known triggering conditions with binned performance metrics and confidence bounds.
8. **Validate Area 3:** exposure-based operation (including shadow mode), search-based discovery, and discovery-rate analysis; compute residual-rate bounds with stated assumptions.
9. **Compile the SOTIF argument** with residual-risk rationale, assumptions, and independent review.
10. **Release with monitoring:** define field metrics, thresholds, triage, corrective-action, and OTA update processes.
11. **Close the loop:** feed field findings into the insufficiency and scenario catalogs and re-verify after every relevant change.
12. **Coordinate with ISO 26262, cybersecurity, and safety-case activities** to avoid conflicting mitigations and duplicated effort.

---

**Conclusion**

ISO 21448 gives autonomy V&V a structured way to handle a class of hazards that arise even when every component works as designed: functional insufficiencies of sensors, algorithms, machine-learned models, actuators, and interfaces, and reasonably foreseeable misuse. Its core ideas are the pairing of **functional insufficiency** with **triggering condition**, the **four-area model** that turns safety work into the systematic shrinking of known-unsafe and unknown-unsafe scenario sets, and the split between **verification of known hazardous scenarios** and **validation of the residual unknown risk** against an explicit target, all sustained by **field monitoring** after release. Its limits are equally clear: it provides a process rather than numeric thresholds, cannot prove completeness against the unknown, and needs complementary frameworks for machine learning depth and for higher automation levels. Used together with ISO 26262, cybersecurity engineering, scenario-based testing, formal safety envelopes, and a safety-case structure such as UL 4600, SOTIF becomes the backbone of the argument that an autonomous function's performance limitations have been found, mitigated, validated, and continuously monitored.

**Related Topics**

- Four-area (known/unknown × safe/unsafe) scenario model and discovery-rate arguments
- Triggering-condition analysis with STPA and sensor-limitation catalogs
- Validation targets and exposure-based statistical arguments (Poisson bounds, rule of three)
- Shadow-mode operation and fleet data mining for unknown hazard discovery
- Machine learning assurance: AMLAS, ISO/PAS 8800, OOD detection, uncertainty estimation
- Scenario catalogs, edge and corner case generation methods
- Responsibility-Sensitive Safety and independent safety envelopes as SOTIF mitigations
- ISO 26262 and SOTIF co-engineering: reconciling fault and insufficiency mitigations
- ISO/TR 4804 and ISO/TS 5083 for Level 3+ automated driving systems
- Assurance cases and UL 4600 completeness and confidence arguments
- Simulation credibility assessment and sim-to-real gap analysis
- Field monitoring, incident analysis, and OTA update governance
- SOTIF-style analysis for mobile robots, cobots, and UAVs