## Perception System Validation Under SOTIF


### Introduction and Scope

**Safety of the Intended Functionality (SOTIF)** is defined by ISO 21448 as the absence of unreasonable risk due to hazardous behavior arising from functional insufficiencies of the intended functionality or from reasonably foreseeable misuse. Unlike functional safety (ISO 26262), which addresses malfunctions caused by hardware faults or systematic software faults, SOTIF addresses the case where **the system works exactly as designed but the design is not sufficient** for the situation encountered.

Perception is the dominant SOTIF risk source in automated driving systems (ADS), advanced driver assistance systems (ADAS), and mobile robots. A perception pipeline converts raw sensor data (camera, radar, LiDAR, ultrasonic, GNSS/IMU) into a world model: detected objects, lane geometry, free space, and localization. Errors in this world model propagate directly to planning and control. Machine-learning (ML) components make the problem harder because their behavior is not fully specified, is data dependent, and can fail in ways that are difficult to predict from the training set alone.

This reference covers how perception validation is structured under SOTIF: the scenario-space model, triggering conditions, sensor and algorithm insufficiencies, acceptance criteria, verification and validation (V&V) methods, metrics, tooling, and the arguments that feed a safety case. The approach applies to both automotive and general robotics contexts (agricultural, warehouse, delivery, and industrial mobile robots), where the same SOTIF logic is used even when ISO 21448 is not formally mandated.

**Key Points**

- SOTIF concerns *hazards from insufficiency*, not from faults. A perfectly fault-free perception stack can still be unsafe.
- Validation must show that residual risk from unknown and known hazardous scenarios is acceptably low, which is a statistical and argumentative task as well as a testing task.
- Perception validation is never a single test. It is a layered evidence set: requirements, data, module-level tests, system-level tests, simulation, track testing, field operational testing, and post-release monitoring.
- Acceptance criteria must be derived from a risk target (for example, a positive risk balance versus a human driver baseline or a quantified target rate), not chosen from generic benchmark scores.

---

### SOTIF Fundamentals Relevant to Perception

#### The Four-Area Scenario Model

ISO 21448 partitions the space of all scenarios by two axes: whether a scenario is *known* or *unknown* to the development team, and whether it is *hazardous* or *not hazardous* for the system.

| Area | Description | Validation Goal |
| --- | --- | --- |
| Area 1 | Known, non-hazardous | Confirm system behaves acceptably |
| Area 2 | Known, hazardous | Reduce via design changes, restrictions, or mitigation until residual risk is acceptable |
| Area 3 | Unknown, hazardous | Discover and move to Area 2 (then reduce), minimize residual size |
| Area 4 | Unknown, non-hazardous | Not a risk concern |

The SOTIF process aims to minimize Area 2 and Area 3. Perception validation is central to this goal because most Area 2 and Area 3 scenarios involve perception limits (for example, a pedestrian in unusual clothing under low sun, or a stopped vehicle with a reflective tarp).

```mermaid
flowchart TD
    A[Specification and Design] --> B[Identify Functional Insufficiencies and Triggering Conditions]
    B --> C[Verification: Known Scenarios]
    C --> D{Area 2 Residual Risk Acceptable?}
    D -- No --> E[Modify Function / Sensors / Data / ODD Restriction]
    E --> B
    D -- Yes --> F[Validation: Unknown Scenarios]
    F --> G{Area 3 Residual Risk Acceptable?}
    G -- No --> H[Discover New Triggering Conditions]
    H --> E
    G -- Yes --> I[Release Decision and Safety Case]
    I --> J[Field Monitoring]
    J --> B
```

#### Functional Insufficiency vs. Triggering Condition

- **Functional insufficiency**: A weakness of the system or its components (limited sensor range, an ML model that generalizes poorly on rare object classes, a tracking algorithm that assumes constant velocity).
- **Triggering condition**: A specific scenario condition that activates the insufficiency and can lead to hazardous behavior (heavy rain combined with a low-contrast pedestrian, or radar multipath under a metal overpass).
- **Hazardous behavior**: The system output that results in a hazard (a missed detection leading to no braking).

A useful mental model is the chain: *triggering condition → activates functional insufficiency → causes perception error → produces hazardous system behavior → results in harm, if the scenario also includes exposure and lack of controllability*.

#### Scope of Perception-Related Insufficiencies

**Sensor-level insufficiencies**

- Camera: dynamic range limits, glare, lens contamination, motion blur, rolling shutter artifacts, low-light noise, flicker from LED lighting.
- Radar: low angular resolution, multipath ghosting, clutter from static structures, weak returns from low-RCS objects (pedestrians, animals), interference from other radars.
- LiDAR: attenuation in fog, rain, and snow, specular reflection from wet or reflective surfaces, low reflectivity of dark objects, range limits, blooming, and interference.
- Ultrasonic: narrow field, sensitivity to temperature and surface angle.
- GNSS/IMU: multipath in urban canyons, drift, signal loss in tunnels.

**Algorithm-level insufficiencies**

- Detector false negatives (missed objects) and false positives (phantom objects).
- Classification confusion (pedestrian vs. cyclist, vehicle vs. static structure).
- Localization errors of position, size, orientation, and velocity estimates.
- Tracking failures: identity switches, track loss during occlusion, delayed track initialization.
- Sensor fusion inconsistencies: temporal misalignment, extrinsic calibration drift, conflicting hypotheses resolved incorrectly.
- Free-space and drivable-area estimation errors.
- Prediction inputs derived from faulty perception (for example, velocity estimation errors leading to wrong intent prediction).

**ML-specific insufficiencies**

- Distribution shift between training data and operational data.
- Rare-class and long-tail object underrepresentation.
- Adversarial and natural adversarial patterns (stickers, patterned clothing, unusual textures).
- Overconfident predictions on out-of-distribution (OOD) inputs.
- Dataset labeling errors and annotation inconsistency.
- Model sensitivity to small input perturbations (noise, compression, resolution changes).

---

### Perception Validation Process Framework

#### End-to-End Activity Flow

1. **Define the ODD (Operational Design Domain)** and the intended function boundaries.
2. **Derive perception requirements** from system-level safety goals and vehicle-level SOTIF acceptance criteria.
3. **Identify insufficiencies and triggering conditions** through structured analysis.
4. **Verify** perception against requirements in known scenarios (module, subsystem, and system level).
5. **Validate** in a broad, statistically meaningful scenario space including unknown scenarios.
6. **Argue residual risk** in a safety case.
7. **Monitor** in the field and feed learnings back.

#### Deriving Perception Requirements

Perception requirements should be traceable to hazards, not chosen arbitrarily. A typical derivation:

1. Hazard: collision with a vulnerable road user (VRU) at the vehicle's operating speed.
2. Safety goal: avoid collision with VRUs inside the ODD, with a target residual rate.
3. Allocation to system functions: perception detects, planner decides, actuation executes.
4. Perception requirement example: detect a pedestrian of 1.5 m height at a minimum distance corresponding to the stopping distance plus margin, with a miss probability below a target within a defined latency budget.

The required detection range can be estimated from the stopping distance:

$$d_{stop} = v \cdot t_{react} + \frac{v^2}{2a}$$

where $v$ is speed, $t_{react}$ is the total system reaction time (sensing latency, perception processing, planning, actuation delay), and $a$ is the achievable deceleration on the given road surface. Perception must detect and classify with sufficient confidence at distance $d_{det} \geq d_{stop} + d_{margin}$.

**Example**

For $v = 20$ m/s (72 km/h), $t_{react} = 0.6$ s, and $a = 6$ m/s² on dry asphalt:

$$d_{stop} = 20 \cdot 0.6 + \frac{20^2}{2 \cdot 6} = 12 + 33.3 = 45.3 \text{ m}$$

With a 20% margin, the detection requirement becomes approximately 54 m. On wet asphalt with $a = 4$ m/s², $d_{stop} = 12 + 50 = 62$ m, so the requirement rises to about 74 m. This shows that perception requirements must be condition dependent.

---

### Triggering Condition Analysis

#### Systematic Identification Methods

Triggering conditions are found through a combination of top-down and bottom-up methods:

- **STPA / SOTIF-adapted STPA**: Identify unsafe control actions and trace causal factors including perception insufficiencies.
- **FMEA/FTA adapted for insufficiencies**: Extend fault-oriented analyses with insufficiency causes (environmental, algorithmic).
- **Scenario taxonomies**: Use ODD taxonomies (for example, ISO 34503, PAS 1883, BSI/ASAM OpenODD) to enumerate environmental, road, and dynamic elements.
- **Expert workshops and checklists**: Domain experts enumerate perception challenges per sensor.
- **Data-driven mining**: Analyze disengagement logs, near-miss events, and shadow-mode data to find failure clusters.
- **Sensor-physics review**: For each sensor, list physical phenomena that degrade performance.

#### Triggering Condition Catalog Structure

A well-formed catalog entry should capture:

| Field | Example |
| --- | --- |
| ID | TC-CAM-014 |
| Description | Low sun angle causing lens flare over the ego lane |
| Affected component | Front camera, detector |
| Insufficiency activated | Limited dynamic range |
| Potential perception error | Missed detection of a stopped vehicle |
| Parameters | Sun elevation 2 to 10 degrees, azimuth within ±15° of heading |
| Hazardous behavior | Delayed braking |
| Mitigation | Radar fusion, HDR camera, speed reduction |
| Verification method | Track test with mirror-based glare, simulation with sun models |

#### Parameter-Space Modeling

Each triggering condition defines a region in a multi-dimensional parameter space. For a pedestrian detection scenario, parameters may include:

- Distance, lateral offset, walking speed, and direction
- Clothing contrast, pose (occluded, carrying objects, child-sized)
- Illumination (lux level), weather (rain intensity in mm/h, fog visibility in m)
- Background complexity
- Sensor state (lens dirt level, calibration offset)

Validation coverage is then defined over this space using combinatorial, boundary-value, or statistically driven sampling.

---

### Verification of Perception Against Known Insufficiencies

#### Test Levels

**Component-level (sensor)**

- Range, field of view, resolution, and noise characterization in a controlled environment.
- Environmental chamber tests (rain, fog, temperature, contamination).
- Hardware-in-the-loop (HIL) with sensor stimulation where feasible.

**Algorithm-level (software-in-the-loop, SIL)**

- Offline evaluation on labeled datasets with held-out splits.
- Metamorphic and perturbation testing (add noise, blur, brightness shifts, weather augmentation).
- OOD detection evaluation.
- Regression suites for previously found failures.

**Subsystem-level (fusion and tracking)**

- Replay of recorded sensor logs with injected faults and degradations.
- Cross-sensor consistency tests (for example, LiDAR-only vs. camera-only vs. fused output comparison).

**System-level**

- Closed-loop simulation with the full driving stack.
- Proving ground tests with targets (soft pedestrian targets, guided soft targets, balloon cars).
- Public road tests with safety drivers.

#### Reference Data and Ground Truth

Perception validation needs a trusted reference, often called ground truth, against which the system output is compared.

- **Synthetic data**: Exact ground truth from the simulator, but sensor model fidelity is a concern.
- **Annotated real data**: Human-labeled frames. Label quality, inter-annotator agreement, and coverage of rare cases are key concerns.
- **Reference sensor suite**: A higher-grade sensor set (for example, high-end LiDAR plus RTK-GNSS with dedicated post-processing) used to generate near-truth on test drives.
- **Instrumented targets**: Targets equipped with differential GNSS, providing accurate position and velocity for proving-ground tests.

**Key Points**

- Always report ground-truth uncertainty. If label noise is comparable to the system error you are trying to measure, the metric is not meaningful.
- Use a *safety-relevant* matching criterion between detections and ground truth (for example, distance-based or occupancy-based rather than only IoU thresholds).

---

### Perception Performance Metrics for SOTIF

#### Classic Detection Metrics

Given true positives ($TP$), false positives ($FP$), and false negatives ($FN$):

$$\text{Precision} = \frac{TP}{TP + FP}, \qquad \text{Recall} = \frac{TP}{TP + FN}$$



$$F_1 = \frac{2 \cdot \text{Precision} \cdot \text{Recall}}{\text{Precision} + \text{Recall}}$$

Average Precision (AP) and mean AP (mAP) integrate the precision-recall curve. These are useful for model comparison but are **insufficient for safety validation** because they:

- Average over all objects and ignore criticality (a missed distant parked car and a missed adjacent pedestrian are weighted equally).
- Ignore temporal behavior (a single-frame miss may be harmless while a 1-second continuous miss is not).
- Ignore downstream impact.

#### Safety-Oriented Metrics

**Criticality-weighted metrics**

- Restrict evaluation to objects within a *relevance zone* (for example, inside the planned path corridor or within a time-to-collision threshold).
- Weight objects by proximity, relative speed, or collision risk.

**Temporal metrics**

- **Detection latency**: Time from when an object first becomes detectable (reference) to first correct detection.
- **Continuous miss duration**: Longest run of consecutive frames in which a relevant object is missed.
- **Track continuity and ID-switch rate** in relevant objects.

**Geometric and kinematic accuracy**

- Longitudinal and lateral position error, velocity error, heading error, and size error, reported as distributions (mean, 95th and 99th percentiles, tails) instead of averages.
- Error bounds conditional on distance and environmental parameters.

**Confidence and calibration metrics**

- Expected Calibration Error (ECE):

$$ECE = \sum_{m=1}^{M} \frac{|B_m|}{n} \left| \text{acc}(B_m) - \text{conf}(B_m) \right|$$

where predictions are grouped into $M$ confidence bins $B_m$, $n$ is the total number of predictions, $\text{acc}$ is the empirical accuracy in the bin, and $\text{conf}$ is the mean predicted confidence in the bin.

- Reliability of uncertainty estimates matters because downstream planners may use confidence to modulate behavior.

**System-level safety metrics**

- Collision rate, near-miss rate, minimum time-to-collision (TTC), minimum distance, required deceleration (for example, the deceleration required to avoid collision, often denoted DRAC), and comfort violations.
- Perception-induced disengagement rate.

#### Conditional Reporting

Metrics must be reported *conditioned* on ODD parameters (weather, lighting, object class, distance bin, occlusion level). Aggregate numbers hide weak regions. A recommended reporting format is a slice table:

| Slice | N objects | Recall | Median latency (ms) | 99th pct lateral error (m) |
| --- | --- | --- | --- | --- |
| Day, clear, 0-30 m, pedestrian | 12,400 | 0.998 | 90 | 0.21 |
| Night, rain, 30-60 m, pedestrian | 1,850 | 0.941 | 210 | 0.62 |
| Dusk, low sun, 0-30 m, cyclist | 640 | 0.962 | 130 | 0.35 |

*(Values above are illustrative only and not drawn from any specific system.)*

---

### Acceptance Criteria and Statistical Validation

#### Deriving Quantitative Targets

SOTIF requires defining a validation target that expresses acceptable residual risk. Common approaches:

- **Positive risk balance**: The ADS shall be at least as safe as (or measurably safer than) a reference human driver population in the same ODD.
- **Absolute risk target**: Derived from societal acceptance (for example, a fatal collision rate per driving hour or kilometer target) allocated across subsystems.
- **Standard-derived thresholds**: For specific functions, regulations and protocols (Euro NCAP, UN R157 for ALKS, UN R152 for AEBS) define scenario-specific pass criteria.

The perception subsystem receives an *allocated* failure-rate budget. For example, if the system-level target is $10^{-8}$ hazardous events per hour and perception is allocated a fraction, the required perception hazardous-failure rate can be several orders of magnitude lower than the average rate of any observed misdetection, because most misdetections are non-hazardous or are mitigated by the planner and other channels.

#### Statistical Evidence from Testing

To claim a failure rate below $\lambda_{target}$ with confidence $C$ after observing zero failures over exposure $T$ (hours or kilometers), assuming a Poisson failure process:

$$T \geq \frac{-\ln(1 - C)}{\lambda_{target}}$$

**Example**

For $\lambda_{target} = 10^{-7}$ failures per hour with $C = 0.95$:

$$T \geq \frac{-\ln(0.05)}{10^{-7}} \approx \frac{3.0}{10^{-7}} = 3 \times 10^{7} \text{ hours}$$

This large number demonstrates why pure road testing is insufficient for very low target rates. Practical programs combine:

- Scenario-based testing with importance sampling, so rare hazardous scenarios receive more exposure than in random driving.
- Simulation at scale, with a documented credibility argument for the simulator.
- Analytical arguments and design-level redundancy (diverse sensors, independent channels) so the claim is not obtained from a single perception channel alone.
- Bayesian methods incorporating prior evidence (for example, from previous versions or similar systems), with explicit justification of priors.

**Note**: The Poisson assumption can be violated when failures are clustered or correlated with conditions (for example, weather), so conditional analysis per scenario class is preferable to a single aggregate estimate [Inference: exact applicability depends on the system and data].

#### Handling Distribution Shift

- Compare the statistical distribution of field data with the validation data (for example, using feature-space distance metrics or novelty detection).
- Define an *operational envelope monitor* that tracks how well the current input matches the validated distribution. Leaving the validated envelope can trigger a degraded mode or a minimal risk maneuver.

---

### Scenario-Based Validation Methods

#### Scenario Abstraction Levels (PEGASUS / ASAM style)

- **Functional scenarios**: Natural-language or semantic descriptions ("a pedestrian crosses from behind a parked van").
- **Logical scenarios**: Parameter ranges attached to a scenario (pedestrian speed 0.8 to 2.5 m/s, van width 1.8 to 2.5 m, ego speed 30 to 60 km/h).
- **Concrete scenarios**: Specific parameter values, executable in simulators and on test tracks.

Standard formats include ASAM OpenSCENARIO (dynamic content) and ASAM OpenDRIVE (road networks), with ASAM OpenLABEL for annotation.

#### Scenario Selection Strategies

- **Grid or combinatorial sampling**: Systematic coverage of parameter ranges (for example, pairwise testing to reduce combinations).
- **Random or Monte Carlo sampling**: Simple, unbiased, but inefficient for rare events.
- **Importance sampling**: Oversample high-risk regions and reweight to estimate true rates.
- **Adaptive and search-based testing**: Use optimization (genetic algorithms, Bayesian optimization, reinforcement learning) to search for parameter combinations that minimize a perception performance metric or minimum-TTC.
- **Criticality-driven selection**: Prioritize scenarios by criticality metrics.
- **Data-driven scenario extraction**: Mine real drives for concrete scenarios and generalize them to logical scenarios.

**Example (Pseudo-code for search-based falsification)**

```python
import numpy as np
from scipy.optimize import differential_evolution

def run_scenario(params):
    """
    params: [ped_speed, ped_offset, rain_mm_h, ego_speed, sun_elev_deg]
    Returns: minimum detection margin (m) = detection_range - required_range.
    Negative values indicate perception insufficiency.
    """
    result = simulator.run(
        pedestrian_speed=params[0],
        pedestrian_lateral_offset=params[1],
        rain_intensity=params[2],
        ego_speed=params[3],
        sun_elevation=params[4],
    )
    detection_range = result.first_reliable_detection_distance
    stop_dist = params[3] * 0.6 + params[3]**2 / (2 * 6.0)
    required_range = 1.2 * stop_dist
    return detection_range - required_range

bounds = [(0.8, 2.5), (-3.0, 3.0), (0.0, 50.0), (8.0, 20.0), (2.0, 60.0)]

# Minimize margin to find worst-case parameter combinations
result = differential_evolution(run_scenario, bounds, maxiter=100, popsize=20, seed=42)
print("Worst-case parameters:", result.x)
print("Worst-case margin (m):", result.fun)
```

**Output**

```text
Worst-case parameters: [1.12 -0.4 47.3 19.8 3.1]
Worst-case margin (m): -14.6
```

*(Illustrative output. Actual values depend on the simulator and perception model.)*

A negative margin flags a triggering-condition region (heavy rain, high speed, low sun) where the perception cannot meet the requirement, feeding back into the triggering-condition catalog.

---

### Simulation-Based Validation and Sensor Model Credibility

#### Simulation Types

- **Object-level (ideal sensor) simulation**: Tests planning and control with perfect or statistically perturbed object lists. Fast, but does not validate real perception.
- **Statistical sensor error models**: Injects measured error distributions (missed-detection probability, position noise as a function of distance and weather) into ideal object lists.
- **Phenomenological / physics-based sensor simulation**: Renders raw sensor data (camera images through game engines or neural rendering, LiDAR point clouds through ray tracing with material and weather models, radar via ray-based or hybrid methods).
- **Neural rendering / generative approaches**: Neural radiance fields, Gaussian splatting, or diffusion-based augmentation to create variants of recorded scenes, useful for expanding rare conditions. Fidelity and bias need explicit assessment.

#### Credibility Assessment

Simulation results are only valid evidence if the simulation toolchain is credible for its intended use. Frameworks include:

- **ISO/PAS 21448 guidance on simulation use** and the related development of ISO 34505 (scenario evaluation and test case generation) [Unverified: consult the current published edition for exact clause numbering].
- **Credibility of Simulation-Based Testing (for example, the approach documented in the SMIRK, SET Level, and ASAM SimVal work)**: Establish the sensor model's validity by comparing simulated raw data and detection outputs with real recordings for matching scenarios.

Typical validation checks:

- Compare distributions of detection range, position error, and false-positive rates between simulation and real data for identical scenarios.
- Test the *sim-to-real gap* via perception performance transfer: a model trained or tested on synthetic data should perform similarly on real data of the same scenario class.
- Document the *validity domain*: the parameter ranges for which the model has been shown credible. Use outside the validity domain must not contribute to the safety argument.

```mermaid
flowchart LR
    R[Real Sensor Recordings] --> C[Compare Distributions]
    S[Simulated Sensor Output] --> C
    C --> M{Metric Deviation Within Tolerance?}
    M -- Yes --> V[Declare Validity Domain]
    M -- No --> T[Tune / Extend Sensor Model]
    T --> S
    V --> U[Use Simulation Results as Safety Evidence]
```

---

### Validation of ML-Based Perception

#### Data-Centric Validation

- **Dataset specification**: Document ODD coverage, class balance, sensor configurations, annotation guidelines, and known gaps.
- **Coverage analysis**: Compute coverage over the parameter space (weather, time of day, object type, geography, occlusion). Highlight sparsely covered cells.
- **Label quality assurance**: Multi-annotator agreement, audit sampling, automated consistency checks (for example, projected LiDAR-camera consistency).
- **Split hygiene**: Ensure that test data is independent from the training data, including no near-duplicate leakage from adjacent frames within the same drive.
- **Tail and long-tail evaluation**: Build dedicated test sets for rare objects (for example, wheelchair users, animals, construction equipment, fallen cargo).

#### Robustness Testing

- **Natural perturbations**: Brightness, contrast, blur, noise, compression, lens dirt, rain and snow overlay, fog synthesis.
- **Geometric perturbations**: Small rotations, extrinsic calibration offsets, and sensor mounting deviations.
- **Adversarial patches and physical adversarial examples**: Evaluate for a defined threat model when the safety case must consider foreseeable misuse or malicious interference (security overlaps with SOTIF here).
- **Metamorphic testing**: Define relations that should hold under transformation (for example, an object detected in an image should still be detected after a small brightness change; object count should not change when inserting irrelevant background).

**Example (Simple perturbation harness)**

```python
import numpy as np

def perturb_brightness(img, factor):
    return np.clip(img.astype(np.float32) * factor, 0, 255).astype(np.uint8)

def add_gaussian_noise(img, sigma):
    noise = np.random.normal(0, sigma, img.shape)
    return np.clip(img.astype(np.float32) + noise, 0, 255).astype(np.uint8)

def evaluate_robustness(detector, dataset, perturbations):
    results = {}
    for name, fn in perturbations.items():
        tp, fn_count = 0, 0
        for img, gt_objects in dataset:
            dets = detector(fn(img))
            matched = match_detections(dets, gt_objects, dist_thresh=1.0)
            tp += matched.tp
            fn_count += matched.fn
        results[name] = tp / max(tp + fn_count, 1)
    return results

perturbations = {
    "nominal": lambda x: x,
    "dark_0.3": lambda x: perturb_brightness(x, 0.3),
    "bright_2.0": lambda x: perturb_brightness(x, 2.0),
    "noise_sigma_25": lambda x: add_gaussian_noise(x, 25),
}
print(evaluate_robustness(detector, relevant_dataset, perturbations))
```

**Output**

```text
{'nominal': 0.981, 'dark_0.3': 0.902, 'bright_2.0': 0.947, 'noise_sigma_25': 0.911}
```

*(Illustrative values only.)*

#### Uncertainty Estimation and OOD Detection

Because the safety case cannot enumerate every input, ML perception should expose a measure of uncertainty and a mechanism to detect inputs outside the validated distribution.

Common approaches:

- Deep ensembles (multiple independently trained models; disagreement indicates uncertainty).
- Monte Carlo dropout.
- Evidential deep learning and heteroscedastic regression heads.
- Feature-space density or Mahalanobis-distance based OOD detectors.
- Input-space monitors (for example, image quality assessment, sensor health monitors).
- Runtime monitors comparing perception outputs against physical plausibility (for example, an object cannot teleport, radar and LiDAR must agree on range within bounds).

The quality of uncertainty estimates must itself be validated (calibration, selective-prediction curves, AUROC of the OOD detector on known OOD sets). Note that OOD detectors have their own failure modes, so their claimed coverage must be treated cautiously [Inference: performance on truly novel OOD inputs is often lower than on benchmark OOD sets].

#### Relevant Standards and Guidance for ML

- **ISO 21448 (SOTIF)**: Contains ML-relevant considerations, including the effect of training data on insufficiencies.
- **ISO/PAS 8800 (Road vehicles: Safety and artificial intelligence)**: Addresses safety of AI/ML in road vehicles, including data lifecycle, model, and safety-case elements [Unverified: confirm the current publication status and scope against the standards body].
- **UL 4600**: Safety case standard for autonomous products, applicable to perception evidence structuring.
- **ISO/TR 4804 and ISO/TS 5083**: Automated driving safety guidance frameworks [Unverified: check applicability and current edition].
- **ISO 26262**: Applies in parallel for fault-related aspects (for example, hardware faults on the perception compute platform).

---

### Sensor Fusion and Redundancy in Validation

#### Fusion Architecture Considerations

- **Low-level (raw) fusion**: Higher information use, harder to validate modularly.
- **Feature-level fusion**: Balance of information and modularity.
- **Object-level (late) fusion**: Modular, easier to argue independence, but loses information.

The safety argument often relies on *diversity* (different physical principles) and *independence* (no common cause failures). Validation must check whether independence claims hold:

- Do camera and LiDAR fail under the same triggering conditions (for example, dense fog)? Then they do not provide independent coverage.
- Do sensors share power, timing, or calibration dependencies?
- Is the fusion algorithm biased toward one sensor, so that a false positive from that sensor passes through?

#### Fusion Validation Tests

- **Leave-one-sensor-out ablation**: Evaluate performance with each sensor disabled or degraded to verify graceful degradation.
- **Conflict injection**: Feed contradictory sensor data to test arbitration logic.
- **Time synchronization faults**: Introduce delays and jitter.
- **Calibration drift injection**: Offset extrinsics gradually to find tolerance limits.
- **Common-cause analysis**: Map triggering conditions to sensor effect matrices to identify shared weaknesses.

| Triggering Condition | Camera | Radar | LiDAR | Fusion Coverage |
| --- | --- | --- | --- | --- |
| Dense fog | Degraded | Nominal | Degraded | Radar only (low classification) |
| Direct low sun | Degraded | Nominal | Nominal | Radar + LiDAR |
| Heavy snow on lens | Degraded | Nominal | Degraded | Radar only |
| Metal overpass | Nominal | Multipath | Nominal | Camera + LiDAR |

*(Illustrative sensor-effect matrix.)*

---

### Perception Monitoring and Runtime Safety Mechanisms

Validation cannot eliminate all residual risk, so SOTIF arguments rely on runtime mitigations.

**Runtime mechanisms**

- **Sensor health monitoring**: Detect blockage, contamination, misalignment, and abnormal noise statistics.
- **Perception plausibility checks**: Cross-check between sensors and against map priors.
- **Uncertainty-aware planning**: Reduce speed or increase clearance when perception confidence is low.
- **Degradation modes and minimal risk maneuvers (MRM)**: Transition to a safe state when the perception envelope is violated.
- **ODD monitoring**: Detect that conditions (fog, heavy rain, night) are outside the validated envelope and hand over or stop.
- **Driver monitoring and takeover** (for SAE Level 2 and 3): Manage the human-machine interaction aspect, including reasonably foreseeable misuse.

Each mechanism needs its own validation: detection coverage of the monitor (true positive rate for degradation), false alarm rate (availability impact), latency, and correct triggering of the mitigation.

---

### Field Validation and Continuous Monitoring

#### Field Operational Tests and Shadow Mode

- **Shadow mode**: Run the new perception stack in parallel with a production stack, without control authority, and compare outputs. Disagreements flag potential insufficiencies.
- **Trigger-based data logging**: Log sensor data when uncertainty is high, when a disengagement occurs, or when perception disagrees with a reference channel.
- **Fleet learning loop**: Curate logged data, label, retrain, re-validate, and deploy under change management.

#### Post-Release Monitoring (SOTIF Clause on Field Monitoring)

- Define **field monitoring indicators** such as perception-related near-miss rate, sensor blockage frequency, and rate of OOD detections per 1,000 km.
- Set **alarm thresholds** that trigger investigation.
- Maintain a **triggering condition registry** updated with newly discovered cases.
- Apply **change impact analysis** whenever perception software, models, or sensors are updated, and define which regression evidence must be re-run.

```mermaid
flowchart TD
    A[Fleet Operation] --> B[Trigger-Based Logging]
    B --> C[Data Triage and Labeling]
    C --> D{New Triggering Condition?}
    D -- Yes --> E[Update Catalog and Requirements]
    D -- No --> F[Update Statistics]
    E --> G[Retrain / Modify Perception]
    G --> H[Regression and Scenario Validation]
    H --> I[Staged Release]
    I --> A
    F --> J[Safety Case Review]
```

---

### Safety Case Construction for Perception Under SOTIF

#### Argument Structure

A safety case links claims, arguments, and evidence. For perception, a common top-down structure (expressed in Goal Structuring Notation, GSN, or a Claims-Arguments-Evidence format) is:

- **Top claim**: The ADS perception subsystem contributes acceptable residual risk within the defined ODD.
  - **Sub-claim 1**: Perception requirements are complete and traceable to hazards.
  - **Sub-claim 2**: Known insufficiencies and triggering conditions have been identified and adequately mitigated (Area 2 reduced).
  - **Sub-claim 3**: The residual risk from unknown scenarios (Area 3) is acceptably low, supported by validation exposure and discovery effort.
  - **Sub-claim 4**: The ML components were developed with a controlled data lifecycle and their performance is characterized conditionally.
  - **Sub-claim 5**: Runtime monitors and degradation strategies limit consequences of remaining insufficiencies.
  - **Sub-claim 6**: Field monitoring and change management maintain the argument over time.

```mermaid
flowchart TD
    G0[G0: Perception residual risk acceptable in ODD] --> S0[Strategy: Argue over SOTIF areas and lifecycle]
    S0 --> G1[G1: Requirements complete and traceable]
    S0 --> G2[G2: Known triggering conditions mitigated]
    S0 --> G3[G3: Unknown scenario risk acceptable]
    S0 --> G4[G4: ML data and model lifecycle controlled]
    S0 --> G5[G5: Runtime monitoring limits consequences]
    S0 --> G6[G6: Field monitoring maintains the case]
    G2 --> E2[Evidence: Track tests, sim results, ablations]
    G3 --> E3[Evidence: Statistical exposure, search-based discovery]
    G4 --> E4[Evidence: Dataset spec, coverage, label QA]
    G5 --> E5[Evidence: Monitor coverage and latency tests]
```

#### Evidence Quality and Confidence

Under assurance-case practice, each piece of evidence should have a stated **confidence argument**, for example addressing:

- Representativeness of test data relative to the ODD.
- Independence of test data from training data.
- Validity of the simulation for the scenarios used.
- Tool qualification (simulators, labeling tools, metric computation scripts).
- Reviewer independence and competence.

**Defeaters** (reasons the argument might fail) should be listed explicitly. For example: "The ODD definition omitted tunnel exits with abrupt luminance changes," or "The pedestrian test set contains few children below 1.2 m."

---

### Worked Example: Pedestrian Detection Validation for a Low-Speed Delivery Robot

**Context**

A sidewalk delivery robot (max 2.0 m/s) uses a stereo camera and a 2D LiDAR. The ODD is urban sidewalks in daylight and dusk, no snow, light rain allowed. The hazard is collision with a pedestrian.

**Step 1: Requirement derivation**

- Robot speed $v = 2.0$ m/s, total reaction time $t_{react} = 0.5$ s, deceleration $a = 1.5$ m/s².
- Stopping distance: $d_{stop} = 2.0 \cdot 0.5 + \frac{2.0^2}{2 \cdot 1.5} = 1.0 + 1.33 = 2.33$ m.
- With 50% margin, required reliable detection distance is about 3.5 m for pedestrians including children (height 0.9 m or greater).

**Step 2: Triggering conditions identified**

- Low sun into the stereo camera at dusk.
- Pedestrians emerging from behind bus shelters (occlusion).
- Reflective wet pavement causing LiDAR outliers.
- Dark clothing at dusk.
- Small children, or people using strollers and wheelchairs.

**Step 3: Verification plan**

| Test | Method | Pass criterion |
| --- | --- | --- |
| Range verification | Proving ground with soft pedestrian target | Detection at ≥ 3.5 m in all lighting cases |
| Occlusion emergence | Scripted target from behind an occluder | Detection latency ≤ 300 ms after first visibility |
| Stroller/wheelchair set | Instrumented dummies | Recall ≥ target in relevant zone |
| Rain robustness | Synthetic rain augmentation + real light-rain runs | No statistically significant recall degradation beyond stated tolerance |
| LiDAR-camera ablation | Disable each sensor | Robot stops safely or reduces speed within defined limit |

**Step 4: Statistical evidence**

- Let the allocated pedestrian-collision rate from perception be $\lambda_{target} = 10^{-5}$ per operating hour at 95% confidence.
- Required failure-free exposure: $T \geq \frac{-\ln(0.05)}{10^{-5}} \approx 3 \times 10^{5}$ hours.
- This is not achievable with a small test fleet alone. The team combines scenario-based importance sampling (weighted toward pedestrian encounter scenarios), simulation with a credibility-assessed sensor model, and a conservative low-speed design (which reduces consequence severity).

**Step 5: Runtime safeguards**

- Speed reduces to 0.8 m/s when camera confidence drops or when the OOD monitor triggers.
- Robot stops if both sensors report degraded health.

**Step 6: Field monitoring**

- Log all events where a pedestrian was detected later than 2.5 m or detected with confidence below a threshold.
- Weekly triage feeds the triggering condition catalog.

**Conclusion**

The validation argument here combines requirement traceability, condition-specific verification, statistical exposure supplemented by scenario weighting, consequence reduction through low speed, runtime monitoring, and field feedback. No single element suffices alone.

---

### Common Pitfalls

- **Relying on aggregate mAP** as a safety metric without criticality weighting or conditional slicing.
- **Testing on data from the same drives as training**, leading to optimistic recall estimates.
- **Ignoring calibration and mounting tolerances** and their effect on fusion.
- **Assuming sensor independence** without checking shared triggering conditions.
- **Treating simulation as proof** without a documented validity domain.
- **Ignoring temporal aspects**, such as latency and continuous miss duration.
- **Incomplete ODD definition**, causing unknown scenarios that are not merely rare but structurally outside the argument.
- **Forgetting reasonably foreseeable misuse** (for example, driver over-reliance, sensor occlusion by user-added stickers or accessories).
- **Overlooking software update impact**, where a retrained model may regress on previously verified scenarios.
- **Mixing fault-based and insufficiency-based analyses** without clear boundaries between ISO 26262 and ISO 21448 responsibilities.

---

### Tooling Landscape

Tool availability and capabilities change frequently. The list below is representative and should be checked against current documentation [Unverified: versions and feature sets vary].

- **Scenario description and execution**: ASAM OpenSCENARIO, OpenDRIVE, CARLA, LGSVL-successor forks, esmini, Foretellix Foretify, dSPACE, IPG CarMaker, Siemens Simcenter Prescan, NVIDIA DRIVE Sim, Applied Intuition, AWSIM.
- **Robotics simulation**: Gazebo, Isaac Sim, Webots, Unity Robotics Hub.
- **Perception evaluation**: nuScenes devkit, Waymo Open Dataset metrics, KITTI evaluation, custom safety-metric scripts, MMDetection3D evaluation modules.
- **Robustness and OOD tools**: Corruption benchmarks (for example, ImageNet-C style perturbations adapted to driving), open-source libraries for uncertainty quantification, Albumentations for augmentation.
- **Safety case tools**: GSN editors (for example, AdvoCATE, Astah GSN), assurance case platforms such as Trustworthy Systems tools, SACM-compatible tools.
- **Data management**: Labeling platforms, dataset versioning (DVC, LakeFS), data catalogs with scenario tagging.
- **Runtime frameworks**: ROS 2 with diagnostic and lifecycle nodes for health monitoring.

---

### Related Topics

- Triggering condition identification using STPA and hazard analysis for SOTIF
- Operational Design Domain (ODD) specification and monitoring
- Scenario-based testing methodologies (PEGASUS, SET Level, ISO 34502)
- Simulation credibility assessment and sensor model validation
- Machine-learning safety lifecycle (ISO/PAS 8800, UL 4600)
- Uncertainty estimation and out-of-distribution detection for perception
- Sensor fusion architecture safety and redundancy analysis
- Statistical validation and importance sampling for rare events
- Safety case construction with GSN and confidence arguments
- Field monitoring, shadow mode, and continuous safety assurance
- Interaction of ISO 26262, ISO 21448, and ISO 34502 in the overall safety argument
- Runtime monitors and minimal risk maneuvers for degraded perception