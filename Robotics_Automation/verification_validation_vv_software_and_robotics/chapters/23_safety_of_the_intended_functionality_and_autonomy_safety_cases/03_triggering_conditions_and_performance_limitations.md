## Triggering Conditions and Performance Limitations


### Overview

In the Safety of the Intended Functionality (SOTIF) framework of **ISO 21448**, hazards that occur without any system fault are explained by a causal pairing: a **performance limitation** (a weakness inherent in a sensor, algorithm, actuator, or specification) and a **triggering condition** (the specific scenario condition that exposes that weakness and initiates a hazardous reaction). Neither alone produces harm. A camera with limited dynamic range is harmless on an overcast day; a low sun is harmless to a system whose perception is robust to glare. The hazard exists only in the **conjunction**:

$$\text{Hazardous behavior} \;\Leftarrow\; \text{Performance limitation} \;\wedge\; \text{Triggering condition}$$

This pairing is the operational core of SOTIF analysis. It converts the abstract statement "the system might not be good enough somewhere" into concrete, searchable, testable objects: a **limitation catalog** (what the system cannot do well) and a **triggering-condition catalog** (when that inability matters). These catalogs drive hazard analysis, scenario generation, verification, validation, field monitoring, and the completeness argument in an autonomy safety case.

**Key Points**

- A **performance limitation** is a bounded capability: the region of the input/scenario space in which a component or function delivers adequate output is finite, and outside it the output degrades, becomes uncertain, or is wrong.
- A **triggering condition** is a specific condition of a scenario (environmental, geometric, behavioral, temporal, or contextual) that acts as the initiator for a system reaction leading to hazardous behavior, given a limitation.
- The relationship is **many-to-many**: one limitation can have many triggering conditions, one triggering condition can expose several limitations, and combinations of individually harmless conditions can jointly trigger a failure.
- Performance limitations are properties of the **system**; triggering conditions are properties of the **scenario and environment**. Mitigation acts on the first (improve, detect, restrict), and discovery acts on the second (find, characterize, monitor).
- Uncertainty is intrinsic: limitations can be **known but unquantified**, **quantified with error bars**, or **unknown**; triggering conditions can be **identified**, **partially characterized**, or **not yet discovered** (the unknown-unsafe region of the four-area model).
- Catalog structure, terminology, and numeric thresholds vary by organization and standard edition; examples here are illustrative and should be calibrated to the actual system and ODD.

---

### Foundational Definitions

#### Performance Limitation

A **performance limitation** is a characteristic of a technology or algorithm, or of the specification of a function, that bounds the conditions under which the intended performance can be delivered. It is *not* a malfunction: the element operates as designed and within its specification, yet the design or physics does not support correct output in some conditions.

| Aspect | Description |
| --- | --- |
| **Origin** | Physics of sensing, algorithmic assumptions, training-data coverage, computational budget, actuator dynamics, model simplifications, incomplete specification |
| **Nature** | Bounded competence; graceful or abrupt degradation outside the boundary |
| **Where it lives** | Sensors, perception, localization, prediction, planning, control, actuation, HMI, and the specification itself |
| **Knowability** | Some limitations are documented (datasheets, validation reports), some are discoverable through testing, some are only revealed in the field |
| **Distinction from fault** | The element meets its specification; a fault would be a deviation from it |
| **Distinction from misuse** | Limitations are properties of the system, not of user behavior |

#### Triggering Condition

A **triggering condition** is a specific condition of a scenario that serves as an initiator for a subsequent system reaction leading to hazardous behavior. In practice it is the *situational key* that unlocks a latent limitation.

| Aspect | Description |
| --- | --- |
| **Locus** | Environment, infrastructure, other actors, ego state, sensor state, map state, temporal context |
| **Granularity** | Can be a single attribute (sun elevation below a threshold) or a structured combination (wet road **and** low sun **and** reflective truck) |
| **Observability** | May or may not be detectable by the system itself; detectability is a key design lever |
| **Reproducibility** | Reproducible in simulation or on a test track once characterized; often rare or hard to encounter naturally |
| **Relationship to scenario** | A triggering condition is a *component* of a scenario; a scenario contains the condition plus the surrounding context, actors, and dynamics |

#### Related Terms

| Term | Meaning | Relationship |
| --- | --- | --- |
| **Functional insufficiency** | Umbrella term for specification insufficiencies and performance limitations that can lead to hazardous behavior | A performance limitation is the most common form |
| **Hazardous behavior** | System behavior that can lead to harm, produced by the limitation-trigger conjunction | Outcome of the pairing |
| **Hazardous event** | Hazardous behavior in a specific operational situation | Adds exposure and controllability context |
| **Operational Design Domain (ODD)** | Conditions under which the function is designed to operate | Triggering conditions inside the ODD must be handled; those outside must be detected and managed |
| **Corner case / edge case** | Rare or boundary combinations of parameters | Many triggering conditions are edge or corner cases |
| **Known-unsafe / unknown-unsafe scenarios** | Areas 2 and 3 of the four-area model | Identified vs. undiscovered triggering conditions |
| **Sensor degradation** | Reduction of sensing quality through contamination, misalignment, aging | Can be a random-fault effect, an environmental effect, or both; distinguishes from inherent limitation |

---

### The Causal Model

A useful conceptual model treats each function as having a **competence envelope** and each scenario as a point (or trajectory) in a high-dimensional condition space. Let $\mathbf{c} \in \mathcal{C}$ denote the vector of scenario conditions and $\mathcal{E}$ the competence envelope of a component (the subset of $\mathcal{C}$ where output quality meets requirements). A triggering condition is a region of $\mathcal{C} \setminus \mathcal{E}$ (or near its boundary) that the system can encounter within the ODD.

$$\mathcal{T} = \{\, \mathbf{c} \in \text{ODD} : \mathbf{c} \notin \mathcal{E} \,\}$$

The probability of hazardous behavior per unit exposure is then approximately

$$\lambda_{\text{haz}} \;\approx\; \sum_{k} \lambda_{c_k}\, P(\text{unsafe reaction} \mid c_k)\,\big(1 - P(\text{mitigated} \mid c_k)\big)$$

where $\lambda_{c_k}$ is the occurrence rate of triggering condition class $c_k$ (per hour or per kilometer), $P(\text{unsafe reaction} \mid c_k)$ is the conditional probability that the limitation manifests as hazardous behavior, and $P(\text{mitigated} \mid c_k)$ is the effectiveness of downstream mitigations (monitors, envelopes, driver intervention, fallback). This expression makes the two lever families explicit:

- **Reduce $\lambda_{c_k}$ exposure:** restrict the ODD, geofence, weather gating, route planning away from known problem areas.
- **Reduce $P(\text{unsafe reaction} \mid c_k)$:** improve the technology or algorithm within the condition.
- **Increase $P(\text{mitigated} \mid c_k)$:** detect the condition or the resulting uncertainty and respond conservatively.

```mermaid
flowchart LR
    TC[Triggering condition in scenario] --> PL[Performance limitation exposed]
    PL --> IB[Incorrect or absent output: missed detection, misclassification, wrong prediction, poor plan]
    IB --> HB[Hazardous behavior]
    HB --> HE[Hazardous event with exposure and controllability]
    HE --> HM[Harm]
    TC -.detected by.-> DET[Condition or uncertainty monitor]
    DET -.triggers.-> RSP[Degradation, speed reduction, warning, handover, MRM]
    RSP -.interrupts.-> HB
```

---

### Sources and Categories of Performance Limitations

#### Sensing Limitations

| Sensor | Physical / Algorithmic Limitations | Representative Triggering Conditions |
| --- | --- | --- |
| **Monocular / stereo camera** | Limited dynamic range; contrast dependence; motion blur; rolling-shutter distortion; lens contamination; range accuracy degrading with distance (monocular); calibration drift | Low sun ahead; tunnel entry/exit; night with oncoming headlights; heavy rain on windshield; snow; dirty lens; low-contrast clothing; flicker from LED signs |
| **Radar** | Coarse angular resolution; multipath; clutter from stationary metal; interference from other radars; weak returns from low-reflectivity or non-metallic targets; classification ambiguity | Manhole cover or sign gantry at high speed; guardrail curves; parked vehicles beside the lane; tunnels and bridges; pedestrians and cyclists (low RCS); dense radar traffic |
| **Lidar** | Attenuation and false returns in fog, rain, snow, dust; retroreflector blooming; low returns from dark or specular surfaces; limited vertical resolution; mutual interference | Dense fog; heavy snow; exhaust or steam plumes; black vehicles at range; wet asphalt reflections; highly reflective road signs |
| **Ultrasonic** | Very short range; soft or angled targets absorb or deflect; wind and acoustic noise | Low curbs; thin poles; foliage; heavy rain |
| **GNSS / IMU / wheel odometry** | Multipath and signal loss; drift; wheel slip biases odometry | Urban canyons; tunnels; dense tree cover; low-friction surfaces |
| **Map / localization data** | Outdated or erroneous map; feature scarcity for map matching | Construction zones; new road layouts; featureless highways; snow-covered lane markings |
| **V2X / connectivity** | Latency, packet loss, spoofed or erroneous messages | Dense radio environments; coverage gaps |

#### Perception, Machine Learning, and Algorithmic Limitations

| Limitation | Description | Example Triggering Conditions |
| --- | --- | --- |
| **Coverage gaps in training data** | Rare classes or appearances underrepresented | Overturned vehicle; unusual costumes; wheelchair users with unusual profiles; animals |
| **Distribution shift** | Deployment conditions differ from training conditions | New geography; new sensor hardware revision; seasonal change |
| **Poor confidence calibration** | Reported confidence not aligned with correctness | Confident wrong classification of an unfamiliar object |
| **Occlusion handling** | Partially visible objects harder to detect | Pedestrian emerging from behind a parked van |
| **Temporal inconsistency** | Detection flicker, ID switches, tracker loss | Dense crowds; crossing paths; fast relative motion |
| **Fusion assumptions** | Sensor error models assume independence or Gaussianity | Correlated failure of camera and lidar in fog |
| **Sensitivity to small perturbations** | Predictions flip under minor input changes | Patterned clothing; stickers; natural texture coincidences; adversarial patches |
| **Compute and latency limits** | Model too slow or too coarse under load | Dense scenes causing frame drops |

#### Prediction, Planning, and Decision Limitations

| Limitation | Description | Example Triggering Conditions |
| --- | --- | --- |
| **Behavior-model mismatch** | Predictor assumes typical behavior | Abrupt cut-in; wrong-way driver; jaywalker reversing direction |
| **Multimodal ambiguity** | Several plausible futures, planner commits to one | Unclear intent at intersection or roundabout |
| **Planner myopia or oscillation** | Cost function trades off poorly in ambiguous scenes | Mixed lane markings; blocked lane with double-parked car |
| **Rule-model incompleteness** | Traffic rules or task rules not fully encoded | Police hand signals; construction flaggers; unusual local customs |
| **Deadlock / livelock** | No progress in negotiation | Four-way stops with hesitant humans |
| **Over- or under-conservatism** | Threshold tuned for common cases | Phantom braking; failure to yield |

#### Actuation and Vehicle-Dynamics Limitations

| Limitation | Example Triggering Conditions |
| --- | --- |
| **Bounded deceleration and steering rate** | Low-friction surfaces (ice, wet leaves, oil); high mass or load; brake fade on long descents |
| **Delay and lag in actuators** | Cold temperature affecting hydraulics; degraded tires |
| **Nonlinearities and saturation** | Emergency maneuvers near the friction limit |

#### Specification and ODD Limitations

| Limitation | Example |
| --- | --- |
| **Incomplete requirements** | No specified reaction when perception confidence stays moderate while closing geometry is critical |
| **Ambiguous ODD boundary** | "Light rain" undefined quantitatively |
| **Unstated assumptions** | Assumes lane markings exist; assumes other drivers follow rules |
| **Conflicting requirements** | Comfort limit versus emergency braking requirement |

#### Human-Machine Interface Limitations

| Limitation | Example Triggering Conditions |
| --- | --- |
| **Warning too late or ambiguous** | Distracted driver; high cognitive load; loud cabin |
| **Mode confusion** | Similar displays for different automation states; recent software update |
| **Handover timing** | Driver drowsy or engaged in a secondary task |

---

### Taxonomy of Triggering Conditions

Triggering conditions can be organized along several axes; a structured taxonomy makes catalogs searchable and supports coverage arguments.

#### By Domain of Origin

| Domain | Attribute Examples |
| --- | --- |
| **Environmental** | Sun elevation and azimuth, rain rate, fog visibility, snow accumulation, wind, temperature, humidity, twilight, artificial lighting |
| **Road and infrastructure** | Lane marking quality, road curvature, slope, surface reflectivity, road works, tunnels, bridges, overhead structures, signs and signals, roundabouts |
| **Static objects** | Parked vehicles, debris, barriers, vegetation, reflective or transparent objects |
| **Dynamic actors** | Vulnerable road users, motorcycles, trucks, emergency vehicles, animals, unusual vehicles, group behaviors |
| **Actor behavior** | Sudden cut-in, hard braking, wrong-way, erratic steering, non-compliance with rules |
| **Ego-vehicle state** | Speed, load, tire condition, sensor contamination, temperature, battery state |
| **Sensor state** | Misalignment, partial blockage, degradation, interference |
| **Digital and map context** | Map errors, localization drift, V2X messages, time synchronization |
| **Temporal / sequential** | Rapid succession of events, event during system transition, timing at control-cycle boundaries |
| **Human / occupant** | Driver inattention, foreseeable misuse, unusual passenger behavior |

#### By Structure

| Structure | Description | Example |
| --- | --- | --- |
| **Atomic (single-attribute)** | One attribute beyond its safe threshold | Sun elevation below 5 degrees |
| **Conjunctive (multi-attribute)** | Several attributes jointly required | Low sun **and** wet road **and** oncoming truck |
| **Sequential** | Order and timing matter | Occlusion ends **then** pedestrian steps out within 1 s |
| **Contextual** | Same physical condition is benign or hazardous depending on context | Stationary object on a curve vs. straight road |
| **Cumulative / degradation-driven** | Gradual change crosses a threshold | Progressive lens contamination |
| **Rare-event / tail** | Low-probability high-consequence | Falling cargo from a preceding truck |

#### By Detectability by the System

| Class | Description | Design Implication |
| --- | --- | --- |
| **Directly detectable** | System has a sensor or algorithm indicating presence | Build dedicated detector and response (glare detector, rain sensor) |
| **Indirectly detectable** | Detectable via proxy signals | Use performance degradation indicators (detection range drop, confidence drop, sensor disagreement) |
| **Not detectable** | No practical means to detect | Must be mitigated by design margin, restriction, or redundancy independent of detection |

Detectability is a critical property: a triggering condition that the system can detect converts a silent limitation into a manageable, degradable situation.

---

### Identification Methods: Finding Limitations and Triggering Conditions

No single method reveals the full set; robust programs combine complementary methods so blind spots of one are covered by another.

| Method | Approach | Strength | Weakness |
| --- | --- | --- | --- |
| **Sensor and algorithm characterization** | Datasheets, lab tests, chamber tests, controlled measurements, published failure modes | Quantitative, physical grounding | Limited to known effects and lab conditions |
| **STPA (System-Theoretic Process Analysis)** | Identify unsafe control actions and contextual factors that make them unsafe | Systematic; finds contextual triggering factors | Depends on analyst skill and model detail |
| **Hazard and operability (guide-word) analysis** | Apply deviation words (no, more, less, early, late, reverse) to functions and signals | Structured and repeatable | Can be laborious; generic |
| **Fault-tree-style "limitation trees"** | Decompose "missed detection" into contributing limitation and condition combinations | Explicit logic; supports quantification | Completeness not guaranteed |
| **ODD-attribute cross analysis** | Cross weather × lighting × road × actor × behavior; assess each cell | Coverage-oriented | Combinatorial explosion; needs pruning |
| **Accident and incident database review** | Learn from reconstructed crashes and known automation incidents | Real-world grounding | Reporting bias; not specific to the system |
| **Fleet and field data mining** | Anomaly detection, sensor disagreement, disengagement analysis | Discovers unknown conditions in real exposure | Needs data infrastructure; delayed |
| **Expert and stakeholder workshops** | Domain experts, test drivers, operations, maintenance | Captures tacit knowledge | Subjective; limited by imagination |
| **Search-based and adaptive stress testing** | Optimization or reinforcement learning to find failing conditions | Discovers unanticipated combinations | Simulator credibility; realism filtering |
| **Adversarial and metamorphic testing** | Perturb inputs, apply label-preserving transformations, check output consistency | Finds robustness gaps in learned components | May generate unrealistic conditions |
| **Ontology-based enumeration** | Formal taxonomy with constraints generating feasible combinations | Systematic, explainable | Only as complete as the ontology |
| **Regulatory and standard scenario sets** | Euro NCAP, UN R157, ISO 34502 scenario classes | Aligned with expectations | Not tailored to the specific design |
| **Recall, warranty, and complaint analysis** | Post-market signals | Real customer-facing failures | Delayed; anecdotal |

```mermaid
flowchart TD
    A[Knowledge-driven: STPA, guide words, sensor catalogs, workshops] --> CAT[Limitation and triggering-condition catalog]
    B[Data-driven: accident data, fleet logs, disengagements, anomaly mining] --> CAT
    C[Generative and search-based: stress testing, adversarial and metamorphic testing] --> CAT
    D[Regulatory and standard scenario sets] --> CAT
    CAT --> E[Characterize: parameters, ranges, detectability, severity, exposure]
    E --> F[Mitigate: improve, detect, restrict, degrade]
    F --> G[Verify known conditions, validate residual unknowns]
    G --> H[Field monitoring and feedback]
    H --> B
    H --> CAT
```

#### Independent-Method Reconciliation

A useful completeness diagnostic is to run two or more identification methods independently and compare their outputs. If methods A and B find $n_A$ and $n_B$ distinct triggering-condition classes with $m$ found by both, a Lincoln-Petersen-style estimate of the total number of classes is

$$\hat{N} \approx \frac{n_A\, n_B}{m}$$

so the estimated number of undiscovered classes is $\hat{N} - (n_A + n_B - m)$. This relies on independence and homogeneity assumptions that rarely hold exactly; use it as a diagnostic for blind spots and to prioritize additional discovery effort, not as a guarantee of completeness [Inference].

---

### Structured Catalog Design

A useful catalog links each limitation to its triggering conditions, hazardous behaviors, mitigations, scenarios, and evidence.

**Schema fields**

| Field | Purpose |
| --- | --- |
| **ID and version** | Stable reference and change history |
| **Function / subsystem** | Where the limitation resides |
| **Limitation description** | Precise, testable statement of what the element cannot do well |
| **Limitation type** | Sensing, perception/ML, prediction, planning, actuation, specification, HMI |
| **Triggering conditions** | Structured attribute ranges and combinations |
| **Detectability** | Directly, indirectly, or not detectable; detector reference |
| **Hazardous behavior(s)** | Linked outputs of the limitation-trigger pairing |
| **Severity / controllability / exposure** | Inputs to risk evaluation |
| **ODD mapping** | Which ODD attribute values include the condition |
| **Mitigations** | Design measures with links to requirements |
| **Verification scenarios** | Logical and concrete scenario IDs |
| **Validation evidence** | Test, simulation, field references |
| **Status** | Open, mitigated, restricted, accepted-with-rationale |
| **Source and provenance** | How discovered (analysis, test, field, workshop) |
| **Owner and review date** | Governance |

**Example catalog entry (YAML).**

```yaml
id: PL-RAD-009
function: Adaptive Cruise Control and AEB
subsystem: forward radar object classification
limitation: >
  Radar cannot reliably distinguish a stationary overhead structure (sign gantry, bridge)
  from a stationary vehicle in-lane when elevation resolution is coarse and range > 100 m.
limitation_type: sensing_and_classification
triggering_conditions:
  - id: TC-RAD-009-A
    structure: conjunctive
    attributes:
      ego_speed_kmh: {min: 90, max: 150}
      road_curvature_radius_m: {min: 300, max: 1500}
      overhead_structure: [sign_gantry, low_bridge]
      stationary_target_range_m: {min: 100, max: 220}
  - id: TC-RAD-009-B
    structure: contextual
    attributes:
      guardrail_curve: true
      metal_debris_on_road: true
detectability: indirectly_detectable   # via camera cross-check and map data
hazardous_behaviors: [HB2_phantom_braking]
risk_inputs: {severity: S3, controllability: C2, exposure: E3}
mitigations:
  - "Fuse camera confirmation before hard braking on radar-only stationary targets"
  - "Use map-based overhead-structure prior (with map-validity monitor)"
  - "Limit deceleration authority when only single-modality evidence persists"
verification_scenarios: [SC-ACC-gantry-001..060, SC-ACC-guardrail-001..030]
validation_evidence: [EV-SHADOW-2026-Q1, EV-PROVGRND-gantry-07]
status: mitigated_pending_validation
provenance: [sensor_catalog, fleet_disengagement_mining]
```

---

### Characterizing Limitations Quantitatively

Qualitative statements are insufficient for V&V; the competence envelope must be measured. Typical characterization approaches:

#### Performance by Condition Bin

Report metrics (recall, precision, false-positive rate per hour, localization error, time-to-detect) **stratified by triggering-condition attributes** rather than as a single aggregate. For a detection requirement of recall $\ge r_0$ in bin $b$, judge against a confidence **lower bound**, not the point estimate, because small samples overstate performance.

For $k$ detections out of $n$ ground-truth instances, the Wilson score lower bound at confidence $1-\alpha$ (with $z = z_{1-\alpha/2}$) is

$$p_L = \frac{\hat{p} + \frac{z^2}{2n} - z\sqrt{\frac{\hat{p}(1-\hat{p})}{n} + \frac{z^2}{4n^2}}}{1 + \frac{z^2}{n}}, \qquad \hat{p} = \frac{k}{n}$$

```python
import numpy as np
import pandas as pd

def wilson_lower(k, n, z=1.96):
    if n == 0:
        return np.nan
    p = k / n
    d = 1 + z**2 / n
    c = p + z**2 / (2 * n)
    m = z * np.sqrt(p * (1 - p) / n + z**2 / (4 * n**2))
    return (c - m) / d

records = pd.DataFrame({
    "lighting":  ["day"]*4 + ["dusk"]*4 + ["low_sun"]*4,
    "road":      ["dry","dry","wet","wet"]*3,
    "detected":  [1,1,1,1,  1,1,0,1,  1,0,0,1],
    "gt_count":  [1,1,1,1,  1,1,1,1,  1,1,1,1],
})
# In practice: thousands of labeled instances per bin; toy data shown for structure only.
grp = records.groupby(["lighting", "road"]).agg(k=("detected", "sum"), n=("gt_count", "sum"))
grp["recall"] = grp["k"] / grp["n"]
grp["lower_95"] = [wilson_lower(k, n) for k, n in zip(grp["k"], grp["n"])]
print(grp)
```

The stratified view exposes bins (for example, low sun on wet road) whose lower bound falls below the requirement even if the overall average is high.

#### Boundary Identification

Estimate the **boundary of the competence envelope** along each triggering attribute: for a scalar attribute $x$ (for example, sun elevation), fit a monotone or logistic model for failure probability

$$P(\text{fail} \mid x) = \frac{1}{1 + e^{-(a + b\,x)}}$$

and identify the value $x^{*}$ at which the failure probability crosses an acceptable level. For multi-attribute conditions, use **active learning** or Gaussian-process classification to map the failure boundary efficiently, sampling where the classifier is most uncertain. Boundaries are then used to set **ODD limits**, **detector thresholds**, and **degradation triggers**.

#### Sensitivity Analysis

Vary each triggering attribute (and pairs) and measure the effect on a safety margin metric (minimum time-to-collision, detection range, localization error). Global sensitivity indices (Sobol' indices, Morris screening) rank which attributes dominate the failure, focusing test and mitigation effort.

#### Margin and Uncertainty Representation

Express each limitation with **uncertainty bounds** on its parameters (for example, detection range reduction of 30 to 50 percent in heavy rain, with a stated confidence and data source), and propagate this uncertainty into downstream safety-envelope calculations (for example, inflating perceived distance by the error bound in a formal safe-distance check).

---

### Detection and Handling of Triggering Conditions at Runtime

Because many triggering conditions cannot be eliminated, a central design strategy is to make the system **aware of its own limits** and respond conservatively.

#### Condition and Limitation Awareness Architecture

| Mechanism | What It Detects | Typical Response |
| --- | --- | --- |
| **Environmental condition detectors** | Rain, fog, glare, snow, darkness, sun angle | Reduce speed authority, widen margins, warn driver, shrink ODD |
| **Sensor health and blockage monitors** | Contamination, misalignment, degraded range | Degrade function, request cleaning, switch modality reliance |
| **Cross-sensor consistency checks** | Disagreement between camera, radar, lidar | Lower confidence, precautionary slow-down, avoid hard actions on single-sensor evidence |
| **Uncertainty estimation** | Model epistemic and aleatoric uncertainty | Confidence-aware planning, conservative trajectory |
| **Out-of-distribution (OOD) detection** | Inputs unlike training distribution | Fallback to simpler behavior, request handover, minimal risk maneuver |
| **Performance-proxy monitors** | Detection range shrinkage, track instability, frame drops | Speed limit reduction, function restriction |
| **Map and localization validity monitors** | Map inconsistency, localization divergence | Reduce reliance on map priors; limit functions |
| **ODD monitor** | Approach to or crossing of ODD boundary | Transition demand or minimal risk maneuver |
| **Driver-state monitoring** (where a driver is in the loop) | Inattention, drowsiness | Escalating warnings, adapt interventions |

**Response design principle:** the response to a detected condition must itself be safe. An abrupt stop in a fast lane is a hazardous behavior; the graceful-degradation path (progressive speed reduction, lane change to a safe area, hazard lights, remote assistance request) should be validated as a first-class safety function.

**Example: a simple condition-aware speed-authority governor.**

```python
from dataclasses import dataclass

@dataclass
class ConditionEstimates:
    glare_score: float        # 0..1 from image statistics
    rain_rate_mm_h: float
    detection_range_ratio: float   # measured/nominal detection range (performance proxy)
    sensor_disagreement: float     # 0..1 cross-modal disagreement rate

def speed_authority_limit(est: ConditionEstimates, v_nominal_ms: float) -> float:
    """Reduce the permitted speed as limitation-relevant conditions worsen."""
    factor = 1.0
    if est.glare_score > 0.6:
        factor = min(factor, 0.7)
    if est.rain_rate_mm_h > 8.0:
        factor = min(factor, 0.75)
    # Performance-proxy: if effective range shrinks, speed must shrink so that stopping
    # distance stays within the reduced detection range.
    factor = min(factor, max(0.3, est.detection_range_ratio))
    if est.sensor_disagreement > 0.25:
        factor = min(factor, 0.6)
    return v_nominal_ms * factor

# Physically motivated coupling: the maximum safe speed v satisfies
#   v * t_react + v^2 / (2 * a_brake) <= detection_range
# so any performance limitation that shrinks detection range directly bounds speed.
```

The coupling in the comment expresses a general and powerful rule: a performance limitation that shortens the reliable perception horizon $d_{\text{det}}$ imposes a speed bound obtained by solving

$$v\,t_{\text{react}} + \frac{v^{2}}{2\,a_{\text{brake}}} \le d_{\text{det}} \;\;\Rightarrow\;\; v_{\max} = a_{\text{brake}}\left(-t_{\text{react}} + \sqrt{t_{\text{react}}^{2} + \frac{2\,d_{\text{det}}}{a_{\text{brake}}}}\right)$$

which is the analytic basis for "drive so you can stop within the distance you can see" behavior under degraded sensing.

---

### Verification and Validation Using the Catalogs

#### Verification of Known Triggering Conditions (Area 2)

- Convert each triggering condition into **logical scenarios** with parameter ranges from the characterization data.
- Generate concrete scenarios by **boundary-value analysis** (values at and just beyond the competence boundary), **pairwise/t-wise combinatorics** for conjunctive conditions, and **search-based sampling** near the failure boundary.
- Execute in simulation, then confirm a critical subset on HIL and proving ground; validate the simulator against physical data for the sensor effects involved (glare, rain, fog, contamination) because sensor-level simulation fidelity is often the weakest link.
- Define **pass criteria** on safety margins and on the behavior of the awareness mechanisms (for example, the glare detector must trigger within a stated time and the speed reduction must complete before the critical event).

#### Validation of Residual Unknown Triggering Conditions (Area 3)

- **Exposure-based evidence:** shadow-mode and monitored fleet operation across the ODD; count hazardous-behavior candidates and compute rate upper bounds per condition class.
- **Discovery-oriented evidence:** adaptive stress testing, generative scenario models, adversarial testing, and anomaly mining to find conditions not in the catalog.
- **Discovery-rate argument:** track the rate of newly discovered triggering-condition classes per unit exposure or effort; a sustained decline across diverse methods supports (does not prove) that the unknown-unsafe region is shrinking.

For a hazard with target rate $\lambda_0$, confidence $1-\alpha$, and exposure $T_c$ **accumulated under condition class $c$**, the zero-failure requirement is

$$T_c \ge \frac{-\ln \alpha}{\lambda_{0,c}}$$

where $\lambda_{0,c}$ is the allocated target within that condition. Because rare conditions accumulate exposure slowly, overall mileage is a poor proxy: **exposure must be tallied per triggering-condition class**, which is why targeted testing, simulation, and importance-sampling-style estimation are used to complement field exposure.

#### Coverage Metrics for Triggering Conditions

| Coverage Dimension | Definition |
| --- | --- |
| **Catalog coverage** | Fraction of cataloged triggering conditions with verification scenarios executed and passed |
| **Attribute-boundary coverage** | For each attribute, fraction of boundary and near-boundary values tested |
| **Interaction coverage** | t-wise coverage across attribute combinations relevant to conjunctive conditions |
| **ODD-cell coverage** | Fraction of ODD attribute combinations exercised, weighted by risk |
| **Detector coverage** | Fraction of detectable conditions for which detection and response were validated |
| **Method diversity** | Number of independent discovery methods that identified each condition |
| **Field confirmation** | Fraction of catalog conditions observed or exercised in field data with outcomes recorded |

---

### Worked Example: Camera-Based Pedestrian AEB

**Function:** pedestrian AEB using camera and radar, ODD urban and suburban roads, 20 to 70 km/h.

**Step 1: Limitation identification (excerpt)**

| ID | Limitation | Origin |
| --- | --- | --- |
| PL-01 | Camera contrast loss under direct low sun | Sensor physics (dynamic range) |
| PL-02 | Classifier recall drops for children partially occluded by parked vehicles | ML training coverage and occlusion handling |
| PL-03 | Radar low RCS for pedestrians and weak elevation resolution | Sensor physics |
| PL-04 | Predictor assumes constant walking speed | Prediction model assumption |
| PL-05 | Actuator deceleration capped at friction limit | Vehicle dynamics |
| PL-06 | Requirement silent on moderate-confidence persistent detection | Specification |

**Step 2: Triggering conditions (excerpt)**

| ID | Condition | Limitation(s) Exposed | Detectable? |
| --- | --- | --- | --- |
| TC-01 | Sun elevation < 10 degrees within 15 degrees of camera axis, wet road | PL-01 | Yes (image statistics, ephemeris and heading) |
| TC-02 | Child (height < 1.2 m) emerging from behind a parked van, emergence distance 8 to 20 m, ego speed > 30 km/h | PL-02, PL-03, PL-05 | Partially (occlusion geometry from map/perception) |
| TC-03 | Pedestrian accelerates from stationary to running within 1 s after occlusion clears | PL-04 | No (behavioral) |
| TC-04 | Low friction (< 0.4) with pedestrian at 25 m | PL-05 | Indirectly (friction estimator) |
| TC-05 | Persistent 0.5 to 0.8 detection confidence with closing geometry | PL-06 | Yes (confidence trace) |
| TC-06 | Conjunction: TC-01 and TC-02 simultaneously | PL-01, PL-02, PL-03 | Partially |

**Step 3: Characterization results (illustrative)**

| Condition Bin | Recall (point) | Recall (95% lower bound) | Requirement | Status |
| --- | --- | --- | --- | --- |
| Day, dry | 0.998 | 0.996 | ≥ 0.99 | Pass |
| Day, wet | 0.993 | 0.988 | ≥ 0.99 | Marginal |
| Dusk, dry | 0.990 | 0.982 | ≥ 0.99 | Insufficient evidence |
| Low sun, wet (TC-01) | 0.940 | 0.912 | ≥ 0.99 | Fail |
| Occluded child (TC-02) | 0.930 | 0.905 | ≥ 0.98 | Fail |

**Step 4: Mitigations**

- TC-01: glare detector plus radar-confirmed pedestrian cue; reduce speed authority and issue early warning; extend training and augmentation for glare; add a HDR camera mode.
- TC-02: occlusion-aware planning (slow down near parked vehicles with limited lateral visibility using the coupling rule $v_{\max}$ above); improve child-class data; use radar micro-Doppler cues.
- TC-03: broaden the behavior model to include acceleration bursts; conservative margins near occlusions.
- TC-04: friction estimation with adaptive braking thresholds and driver notification.
- TC-05: new requirement REQ-AEB-214: precautionary partial braking and warning for persistent moderate confidence under closing geometry.
- TC-06: conjunction handled by combining glare-triggered speed authority reduction with occlusion-triggered speed limits.

**Step 5: Verification and validation (illustrative results)**

| Item | Value |
| --- | --- |
| Logical scenarios derived | 46 |
| Concrete scenarios executed (SIL) | 220,000 |
| Subset confirmed on HIL | 1,800 |
| Subset confirmed on proving ground | 210 |
| Simulator credibility study (sun-glare and rain effects) | Validated against 64 physical replay cases; documented deviations |
| Shadow-mode exposure | $8\times10^{6}$ km; 1.1 million pedestrian encounters |
| New triggering conditions discovered in validation | 9 (7 mitigated by software, 2 by ODD restriction) |
| Discovery rate (last quarter) | 0.4 new classes per $10^{6}$ km, down from 3.1 |

**Step 6: Residual-risk position.** Conditions TC-01 and TC-02 meet post-mitigation targets with documented assumptions; the unknown-unsafe portion is bounded by exposure-based upper limits per condition class and the declining discovery rate; monitoring thresholds and OTA update procedures are defined.

The numbers are illustrative and are not measurements from a real system.

---

### Interaction with Formal Models, Scenario Catalogs, and Safety Cases

- **Scenario catalogs and edge/corner-case generation:** triggering conditions supply the parameters and boundaries around which edge and corner cases are generated; catalog conditions become logical scenarios, and discovery methods feed new conditions back.
- **Formal driving models (for example, Responsibility-Sensitive Safety):** a formal envelope acts on the *perceived* state, so perception limitations that produce error beyond the assumed bound violate the envelope's assumptions. Triggering conditions that inflate perception error must be reflected either as inflated inputs to the envelope or as conditions that cause conservative fallback.
- **Assurance cases (UL 4600, ISO/TR 4804):** the limitation and triggering-condition catalogs form the backbone of the argument that the residual risk from functional insufficiencies is acceptable; each catalog entry maps to claims, evidence, and assumptions, and the discovery-rate and independent-method arguments support the completeness claim.
- **Defense-in-depth strategies:** each triggering condition should be covered by more than one protection layer (improved primary function, condition detection and degradation, independent envelope, minimal-risk maneuver) with independence argued, since a shared limitation across "redundant" channels defeats replication.
- **ISO 26262 co-engineering:** a fault (for example, sensor contamination as a hardware degradation) can worsen an inherent limitation; joint analysis records both the fault-based and condition-based paths to the same hazardous behavior.

---

### Applying the Concepts Beyond Automotive Autonomy

| Domain | Example Performance Limitation | Example Triggering Condition |
| --- | --- | --- |
| **Collaborative robot / cobot** | Time-of-flight or lidar scanner misses dark, matte clothing | Person in black clothing approaching against a dark background at 1.5 m/s |
| **Warehouse AMR** | Lidar confuses reflective wrap or transparent film with free space | Shrink-wrapped pallet at aisle corner; glass panel at end of aisle |
| **UAV / drone** | Obstacle detection weak for thin wires; visual odometry fails on textureless surfaces | Power line at dusk; flight over calm water or snow fields |
| **Agricultural / mining machine** | Perception cannot separate dust or crop residue from obstacles | Dust cloud behind a truck; tall crops hiding a person |
| **Maritime autonomy** | Radar clutter from sea waves; small unlit vessels have low returns | High sea state at night with a small fishing boat |
| **Rail / tram** | Camera limitations with glare on wet rails; obstacle at curve exit | Low sun on curved track segment |

In each domain the analytical pattern is unchanged: enumerate the bounded competences of sensing, perception, and decision elements; identify scenario conditions that expose them; make the system aware of those conditions where possible; and validate residual risk with condition-specific exposure and discovery evidence.

---

### Common Pitfalls and Misconceptions

| Pitfall | Why It Is a Problem | Remedy |
| --- | --- | --- |
| **Cataloging only limitations found in datasheets** | Misses ML and integration-level limitations that only appear in operation | Combine physical characterization with data mining, stress testing, and field monitoring |
| **Treating triggering conditions as single attributes** | Misses conjunctive and sequential conditions that are individually benign | Use interaction coverage, combinatorial and search-based generation, sequence-aware scenarios |
| **Reporting aggregate performance** | Averages hide condition-specific failures | Stratify by triggering attributes and report lower confidence bounds |
| **Counting total mileage as exposure** | Rare conditions accumulate exposure slowly | Track exposure per condition class; use targeted testing and importance sampling |
| **Ignoring detectability** | Missed opportunity to convert silent limitations into managed degradation | Classify detectability; build detectors and validate responses |
| **Assuming detectors are perfect** | Detector false negatives and false positives are themselves limitations | Validate detectors as safety elements; monitor alarm rates |
| **Unsafe degradation responses** | A response such as abrupt stopping can be hazardous | Validate graceful-degradation and minimal-risk-maneuver behavior in context |
| **Redundancy with shared limitations** | Identical sensors or models fail together under the same condition | Diversify modality, algorithm, data, and design assumptions |
| **Static catalogs** | New conditions arise with ODD changes, software updates, and environment shifts | Version control, change impact analysis, field feedback loops |
| **Overfitting mitigations to catalog entries** | Fixes address listed conditions and shift failures to neighbors | Hold-out scenarios, independent discovery teams, neighborhood sampling around fixes |
| **Unrealistic generated conditions** | Search or generative tools may produce physically implausible cases | Validity, plausibility, and avoidability gates before counting failures |
| **Simulator over-trust for sensor effects** | Weather and optics are hard to simulate faithfully | Simulator credibility studies with physical data; hybrid physical tests |
| **Confusing sensor faults with limitations** | Different frameworks and mitigations apply | Classify by whether behavior deviates from specification; analyze interactions jointly |

Behavior of specific sensors, models, and vehicles varies by design and version; treat catalog values and thresholds as system-specific and revalidate after changes.

---

### Practical Checklist

1. **Define the function, ODD, and requirements** precisely enough to identify what "adequate performance" means per condition.
2. **Build a limitation inventory** across sensing, perception, prediction, planning, actuation, specification, and HMI using datasheets, characterization tests, and analysis.
3. **Derive triggering conditions** from each limitation with multiple independent methods (STPA, guide words, ODD cross-analysis, accident data, fleet mining, workshops, search-based testing).
4. **Structure the catalog** with attribute ranges, detectability, hazardous behaviors, risk inputs, mitigations, scenarios, evidence, and provenance.
5. **Characterize competence envelopes quantitatively** by condition bin with confidence lower bounds, boundary estimates, and sensitivity analysis.
6. **Design condition and limitation awareness** (environment detectors, sensor-health monitors, cross-sensor checks, uncertainty and OOD detection, ODD monitor) with validated, safe degradation responses.
7. **Mitigate by lever:** reduce exposure (ODD restriction), reduce failure probability (technology and algorithm improvement), increase mitigation effectiveness (detection, envelopes, fallback).
8. **Verify known conditions** with boundary, combinatorial, and search-based scenarios at appropriate fidelity, backed by simulator credibility evidence.
9. **Validate residual unknowns** with per-condition exposure, shadow mode, discovery-oriented testing, and discovery-rate trends.
10. **Assess coverage** across catalog, boundaries, interactions, ODD cells, detectors, and method diversity; document gaps and residual-risk rationale.
11. **Close the loop:** monitor field data, triage by root-cause class, update the catalog and scenarios, and re-verify after every relevant change.
12. **Integrate with adjacent frameworks:** align with ISO 26262 analyses, formal safety envelopes, defense-in-depth layers, and the safety-case argument.

---

**Conclusion**

Triggering conditions and performance limitations are the two halves of the SOTIF causal explanation for hazards that arise without faults: a bounded capability (the limitation) is exposed by a specific scenario condition (the trigger), and only their conjunction yields hazardous behavior. Treating the halves separately clarifies the work: limitations are characterized, improved, and, where possible, made self-aware; triggering conditions are discovered, structured, detected, and either avoided through ODD restriction or handled through conservative degradation. Because the set of triggering conditions cannot be enumerated a priori, credible V&V pairs a rigorously maintained limitation and trigger catalog with condition-stratified performance evidence, per-condition exposure, independent discovery methods, and a field feedback loop that keeps the catalog true as the system and its environment evolve. The resulting evidence gives a safety case its central claim about functional insufficiencies: known conditions are verified, residual unknown conditions are bounded by explicit exposure and discovery arguments, and detected limits produce safe, validated responses.

**Related Topics**

- ISO 21448 four-area model and the SOTIF process lifecycle
- Functional insufficiencies versus systematic failures
- STPA and guide-word analysis for triggering-condition discovery
- Sensor modeling and simulation credibility for weather, glare, and contamination effects
- Out-of-distribution detection, uncertainty estimation, and confidence calibration
- Condition-aware degradation strategies and minimal risk maneuvers
- Scenario catalogs, edge and corner case generation, and coverage metrics
- Exposure-based validation, importance sampling, and per-condition rate bounds
- Responsibility-Sensitive Safety and handling of perception error in formal envelopes
- Defense-in-depth validation strategies and common-cause analysis
- Fleet data mining, shadow mode, and field monitoring for unknown-unsafe discovery
- Assurance cases (UL 4600) and completeness arguments for functional insufficiencies
- Active learning and Gaussian-process methods for failure-boundary mapping