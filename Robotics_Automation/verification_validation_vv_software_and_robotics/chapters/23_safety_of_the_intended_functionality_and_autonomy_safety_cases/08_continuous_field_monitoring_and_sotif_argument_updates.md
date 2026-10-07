## Continuous Field Monitoring and SOTIF Argument Updates


### Introduction and Purpose

**Safety of the Intended Functionality (SOTIF)**, defined in ISO 21448, is the absence of unreasonable risk due to hazardous behavior arising from functional insufficiencies of the intended functionality or from reasonably foreseeable misuse. A SOTIF argument concludes that residual risk is acceptably low. That conclusion rests on assumptions about the operating environment, the population of scenarios the system meets, the performance of its sensors and algorithms, the behavior of users, and the validity of the tools used to generate evidence.

Those assumptions are made before the system is deployed at scale. Real fleets meet scenarios that were not anticipated, environments change, software is updated, and users behave in unexpected ways. **Continuous field monitoring** is the operation-phase activity that checks whether the assumptions still hold, discovers previously unknown hazardous scenarios, and measures the residual risk actually being realized. **SOTIF argument updates** are the controlled revisions of the safety case, requirements, and evidence that follow from what the field reveals.

Two supporting concepts are used throughout this reference:

- **Four-area scenario model**: The space of scenarios is divided into known/unknown and hazardous/non-hazardous. Area 2 is known hazardous, Area 3 is unknown hazardous. SOTIF work aims to shrink Areas 2 and 3. Field monitoring is the main mechanism for discovering Area 3 scenarios and converting them into Area 2 scenarios that can be treated.
- **Triggering condition**: A specific condition in the scenario that activates a functional insufficiency and can lead to hazardous behavior.

**Key Points**

- A SOTIF argument is a living artifact. Without a monitoring and update loop, its claims degrade as the world and the product change.
- Field monitoring serves four purposes: verify assumptions, estimate realized risk, discover unknown scenarios, and detect regressions after updates.
- Monitoring output is only useful if it is connected to a defined process: triage, root cause analysis, risk treatment, and argument revision, with owners and time limits.
- Statistical rigor matters. Field data is observational, biased by what gets logged, and often sparse for rare hazardous events.
- Regulatory expectations for in-service monitoring differ by jurisdiction and vehicle type. Behavior of any given process may vary by product, organization, and version of the applicable standards.

---

### Why SOTIF Arguments Decay

A safety argument is valid for a defined system, a defined environment, and a defined body of evidence. Each of these can drift.

| Drift Source | Example | Effect on Argument |
| --- | --- | --- |
| Environment change | New road markings, LED lighting flicker, new sign designs, construction practices | Training and test data no longer representative; new triggering conditions |
| Population change | New vehicle types on roads, e-scooters, delivery robots, changed pedestrian clothing trends | Object class distribution shift |
| ODD creep | Users operate the function at the edge of or beyond the specified ODD | Exposure assumptions invalid |
| Sensor aging | Camera lens haze, radar radome damage, LiDAR window contamination, calibration drift | Performance below validated envelope |
| Software or model update | New perception model, new thresholds, new map data | Verification evidence obsolete for the changed behavior |
| User behavior | Over-reliance, hands-off driving, deliberate misuse | Controllability and misuse assumptions invalid |
| Geographic expansion | Deployment in a country with different traffic conventions | Scenario distribution shift |
| Tool and simulation findings | Sensor model found invalid for a rain regime | Simulation-based evidence loses credibility |
| Attack or manipulation | Adversarial stickers, spoofing | Insufficiency exploited deliberately |
| Regulatory change | New acceptance criteria or reporting duties | Targets and obligations change |

The practical consequence is that every claim in the argument should be linked to the assumptions that support it, and each assumption should have a means of being checked in the field.

---

### Standards and Regulatory Context

The following summarizes the main frameworks that motivate or shape field monitoring. Exact clause numbers, wording, and applicability depend on the edition and jurisdiction and should be verified against the current texts.

- **ISO 21448 (SOTIF)**: Includes operation-phase activities covering field monitoring, evaluation of field data, and feedback into the SOTIF process, so that the release argument remains valid after deployment [Unverified: the operation-phase clause number is commonly cited as Clause 13].
- **ISO 26262 (functional safety)**: Provides production, operation, and field-monitoring processes for malfunctions, including incident handling. A monitoring pipeline typically feeds both standards' processes and classifies each finding by cause.
- **UL 4600**: Expects a safety case that is maintained over the product lifetime, with **Safety Performance Indicators (SPIs)** that check whether safety case assumptions hold in operation, and defined responses when they do not.
- **ISO/PAS 8800**: For AI/ML elements, includes operation-phase measures such as field monitoring of confidence, out-of-distribution inputs, and triggered fallbacks, plus controlled updates [Unverified: consult the current text for clause detail].
- **UNECE regulations**: UN R157 (ALKS) and the UN framework for ADS include expectations on manufacturer safety management, data recording, and in-service monitoring and reporting. UN R156 addresses software update management systems, and UN R155 addresses cybersecurity management [Unverified: obligations differ by regulation edition and vehicle category].
- **EU ADS type-approval rules (Implementing Regulation 2022/1426)**: Include in-service monitoring and reporting duties for automated driving systems of fully automated vehicles [Unverified].
- **Crash and incident reporting regimes**: For example, NHTSA's Standing General Order on crash reporting for ADS and Level 2 ADAS in the United States, and state-level disengagement reporting [Unverified: scope and thresholds change over time].

**Key Points**

- The monitoring process should be designed to satisfy the strictest applicable obligation across the markets where the product is sold, including data retention, reporting deadlines, and privacy law.
- Field data that reveals a safety-relevant defect may trigger legal obligations (recall, notification) independent of the SOTIF process. Legal and regulatory affairs should be part of the escalation path.

---

### Field Monitoring Architecture

A complete monitoring system spans the vehicle or robot, the connectivity layer, and the backend.

```mermaid
flowchart TD
    A[On-Board Runtime Monitors: input, output, health, ODD envelope] --> B[Event Trigger Engine]
    C[Vehicle Signals and Perception Logs] --> B
    D[Random Baseline Sampler] --> E
    B --> E[Edge Buffer and Filter: ring buffer, privacy filter, compression]
    E --> F[Secure Telemetry Uplink]
    F --> G[Backend Ingestion and Data Lake]
    H[External Sources: incident reports, customer complaints, service data, regulator inquiries, infrastructure data] --> G
    G --> I[Automated Analytics: SPIs, drift, clustering, dedup]
    I --> J[Triage and Root Cause Analysis]
    J --> K{Finding Type}
    K --> L[New Triggering Condition or Insufficiency]
    K --> M[Assumption Violation]
    K --> N[Fault: route to functional safety process]
    K --> O[No Action / Statistics Only]
    L --> P[Risk Treatment and Development]
    M --> P
    P --> Q[Safety Argument Update and Release Decision]
    Q --> R[Controlled Rollout and Verification in Field]
    R --> A
```

#### Data Sources

- **On-board signals**: Perception outputs, object tracks, confidence scores, monitor states, fallbacks triggered, actuation commands, driver inputs, and vehicle dynamics.
- **Raw sensor snippets**: Camera frames, radar and LiDAR point clouds around events, subject to bandwidth and privacy constraints.
- **Driver and user feedback**: Take-overs, hands-off warnings, manual disable events, complaints, and app feedback.
- **Service and warranty data**: Sensor replacements, cleaning events, calibration resets, repair notes.
- **Shadow mode outputs**: A candidate perception or planning stack run in parallel without actuation authority, compared against the production stack and against driver behavior.
- **External data**: Publicly reported crashes, infrastructure changes, weather archives, map updates, and third-party fleet data where available.
- **Simulation replays**: Field events reconstructed in simulation for analysis and regression.

#### Design Principles

- **Minimal but sufficient data**: Log only what the safety questions require, with retention limits.
- **Version tagging**: Every record carries software, model, dataset, calibration, and map versions.
- **Time synchronization and integrity**: Consistent clocks and tamper-evident storage so that events can be reconstructed.
- **Offline capability**: Vehicles must buffer data when connectivity is unavailable.
- **Security**: Telemetry channels and backend systems must resist tampering, since manipulated data can hide or fabricate safety signals.

---

### Deriving Monitoring Requirements from the Safety Case

Monitoring should be derived from the argument, not chosen ad hoc. For each claim and its supporting evidence, list the assumptions and define how each will be checked in the field.

| Claim | Supporting Assumption | Field Indicator | Threshold / Trigger | Response |
| --- | --- | --- | --- | --- |
| Function is used within the ODD | Share of operation outside ODD is below a stated fraction | ODD-exit rate, out-of-ODD operation fraction | Above stated fraction over rolling window | ODD enforcement change, HMI changes |
| Pedestrian detection meets recall target | Field input distribution matches validated distribution | Feature-space drift score, confidence distribution shift | Drift score above limit | Data collection, revalidation |
| Phantom braking is rare | Confirmation logic suppresses ghost targets | Hazardous phantom braking rate per km | Upper confidence bound above target | Fix, restrict, escalate |
| Driver is attentive | Hands-on compliance stays high | Hands-off warning escalations per 1,000 km | Above limit | HMI redesign, stronger monitoring |
| Sensor performance is within validated bounds | Degradation is detected and handled | Sensor blockage detection rate, calibration drift statistics | Drift out of tolerance | Service action, algorithm compensation |
| Simulation evidence is credible | Simulated performance matches field performance | Sim-versus-field metric comparison on replayed events | Deviation beyond tolerance | Recalibrate sensor model, discount evidence |
| Triggering condition catalog is adequate | New scenario discovery rate is low | Rate of new triggering conditions per unit exposure | Above stated rate | Extend discovery activities |

**Key Points**

- Every monitored assumption should have an owner, a threshold, a review period, and a documented action if breached.
- Monitoring thresholds should be set with the acceptance criteria and statistical power in mind, so that alarms are neither constant nor absent.

---

### Safety Performance Indicators for SOTIF

**Safety Performance Indicators (SPIs)** are measurable quantities that show whether the safety case remains valid. It helps to separate them by role.

- **Leading indicators** signal rising risk before harm occurs (drift in input distribution, rising monitor trip rates, rising near-miss counts).
- **Lagging indicators** measure outcomes (crashes, injuries, hazardous events).

Because harmful events are rare, leading indicators provide the earlier signal. Lagging indicators provide the ultimate check against the risk target.

| Indicator Class | Examples | Typical Normalization |
| --- | --- | --- |
| Exposure and ODD | Distance in each ODD segment, fraction of time in adverse weather, out-of-ODD operation | Per operating hour or km |
| Perception proxies | Detection dropouts, track continuity loss, low-confidence rate, cross-channel disagreement | Per 1,000 km or per encounter |
| Monitor and mitigation performance | Rate of monitor trips, degradation activations, minimal risk maneuvers, false alarms | Per 1,000 km |
| Behavioral outcomes | Hard braking without lead object, unexpected lane departure, near-miss with minimum time-to-collision below a limit | Per 10,000 km |
| Human interaction | Take-over requests, take-over latency, hands-off warnings, disengagement causes | Per 1,000 km |
| Distribution drift | Population Stability Index of input features, embedding-space distance to training data | Rolling window |
| Update health | Regression rate on replayed field scenarios, canary group performance difference | Per release |
| Data and pipeline health | Log completeness, trigger recall, telemetry latency | Per fleet per day |
| Outcome | Injury and property-damage crashes, regulator-reportable events | Per 10^6 or 10^8 km |

---

### Statistical Methods for Field Data

#### Rate Estimation with Confidence Bounds

Assuming hazardous events follow a Poisson process with constant rate $\lambda$ per unit of exposure, and $k$ events are observed in exposure $T$ (km or hours), the maximum-likelihood estimate is:

$$\hat{\lambda} = \frac{k}{T}$$

A one-sided upper confidence bound at confidence $C$ is:

$$\lambda_U = \frac{\chi^2_{C}(2(k+1))}{2T}$$

and a one-sided lower confidence bound is:

$$\lambda_L = \frac{\chi^2_{1-C}(2k)}{2T} \quad (k \geq 1)$$

where $\chi^2_{p}(\nu)$ is the $p$-quantile of the chi-square distribution with $\nu$ degrees of freedom. For zero observed events, the upper bound simplifies to:

$$\lambda_U = \frac{-\ln(1 - C)}{T}$$

To demonstrate a rate below target $\lambda_{target}$ with confidence $C$ using zero events, the exposure required is:

$$T \geq \frac{-\ln(1 - C)}{\lambda_{target}}$$

**Assumptions and caveats**: The Poisson model assumes constant rate and independent events. Field events cluster in time and space (a construction zone, a specific software version, a weather system), so aggregate rates can mislead. Estimate rates per stratum (software version, region, weather, road type) and treat the aggregate as a summary [Inference: overdispersion is common in field data, and negative binomial models are often more appropriate than a plain Poisson model].

#### Bayesian Updating

A Gamma prior on the rate is conjugate to the Poisson likelihood. With a prior $\text{Gamma}(\alpha, \beta)$ (shape and rate) and $k$ events in exposure $T$, the posterior is:

$$\lambda \mid k, T \sim \text{Gamma}(\alpha + k,\ \beta + T)$$

The posterior mean is $\frac{\alpha + k}{\beta + T}$. This supports combining validation evidence (as the prior) with field evidence, and updating as data accumulates. Priors must be justified. A prior derived from pre-release testing may be optimistic if the field distribution differs from the test distribution.

#### Sequential Detection of Elevated Rates

The **Sequential Probability Ratio Test (SPRT)** for a Poisson rate compares $H_0: \lambda = \lambda_0$ (rate at or below target) against $H_1: \lambda = \lambda_1$ with $\lambda_1 > \lambda_0$ (elevated rate). The log-likelihood ratio after $k$ events in exposure $T$ is:

$$\Lambda = k \ln\!\left(\frac{\lambda_1}{\lambda_0}\right) - (\lambda_1 - \lambda_0)\, T$$

With false-alarm probability $\alpha$ and miss probability $\beta$, decide $H_1$ when $\Lambda \geq \ln\frac{1-\beta}{\alpha}$ and $H_0$ when $\Lambda \leq \ln\frac{\beta}{1-\alpha}$. Otherwise continue collecting data.

For continuous indicators (for example a monthly mean of a proxy metric), a **CUSUM** chart accumulates deviations:

$$S_t = \max\bigl(0,\ S_{t-1} + x_t - \mu_0 - \kappa\bigr)$$

with an alarm when $S_t > h$, where $\mu_0$ is the in-control mean, $\kappa$ is a slack (often half the shift to detect), and $h$ is the decision threshold.

#### Distribution Drift Measures

For a binned feature with reference proportions $q_i$ (validation data) and field proportions $p_i$, the **Population Stability Index** is:

$$PSI = \sum_i (p_i - q_i) \ln\!\left(\frac{p_i}{q_i}\right)$$

Common heuristic bands (for example, below 0.1 stable, above 0.25 significant shift) are conventions from other domains and should be calibrated for the specific application [Inference]. For high-dimensional inputs, use embedding-space distances (Mahalanobis distance, maximum mean discrepancy), reconstruction error, or the outputs of a trained OOD detector, and validate that these measures correlate with perception errors.

#### Estimating Unseen Scenario Mass (Area 3)

Field discovery of scenario types resembles a species-discovery problem. The **Good–Turing estimator** estimates the probability that the next observed event is of a type not seen before:

$$P_{new} \approx \frac{N_1}{N}$$

where $N$ is the total number of classified events and $N_1$ is the number of scenario types observed exactly once. A declining $P_{new}$ over time suggests the catalog is approaching saturation for the exposure being sampled.

**Example**

After a year, 150 triaged field events are classified into scenario types, 6 of which have been seen exactly once:

$$P_{new} \approx \frac{6}{150} = 0.04$$

Roughly 4% of new events are expected to be of previously unseen types.

**Caveats**: The estimator assumes events are sampled from a stable distribution and that classification into types is consistent. Fleet growth into new regions or conditions breaks that assumption. It estimates the discovery rate for event types that appear in field data at all, and provides no guarantee about types that are never triggered [Inference].

#### Code: Rate Bounds, SPRT, and Bayesian Update

```python
import math
from scipy.stats import chi2, gamma

def poisson_upper(k, T, conf=0.95):
    return chi2.ppf(conf, 2 * (k + 1)) / (2 * T)

def poisson_lower(k, T, conf=0.95):
    return 0.0 if k == 0 else chi2.ppf(1 - conf, 2 * k) / (2 * T)

def sprt_poisson(k, T, lam0, lam1, alpha=0.05, beta=0.10):
    llr = k * math.log(lam1 / lam0) - (lam1 - lam0) * T
    upper = math.log((1 - beta) / alpha)
    lower = math.log(beta / (1 - alpha))
    if llr >= upper:
        return "ELEVATED_RATE", llr
    if llr <= lower:
        return "WITHIN_TARGET", llr
    return "CONTINUE", llr

def gamma_poisson_posterior(alpha0, beta0, k, T, cred=0.95):
    a, b = alpha0 + k, beta0 + T
    mean = a / b
    upper = gamma.ppf(cred, a, scale=1.0 / b)
    return mean, upper

k, T = 12, 1.8e7           # events, km
target = 2e-7              # per km
print(poisson_lower(k, T), poisson_upper(k, T))
print(sprt_poisson(k, T, lam0=target, lam1=3 * target))
```

**Output**

```text
3.85e-07  1.08e-06
('ELEVATED_RATE', 5.98)
```

*(Values follow from the formulas above and are approximate.)* Both confidence bounds exceed the target of $2 \times 10^{-7}$ per km, and the sequential test signals an elevated rate.

---

### Event Triggering and Data Collection

Logging everything is usually infeasible. A trigger engine decides what to record and upload.

#### Trigger Categories

| Trigger | Description | Purpose |
| --- | --- | --- |
| Safety-relevant behavior | Hard braking, evasive steering, high lateral jerk, collision indication | Capture outcomes and near-misses |
| Monitor activation | Input, output, uncertainty, or health monitor trip | Verify monitor behavior and discover insufficiencies |
| Channel disagreement | Camera and radar or two models disagree beyond limit | Discover perception insufficiencies |
| Human intervention | Driver take-over, disengagement, manual override | Reveal unacceptable behavior |
| ODD exit or boundary | Speed, weather, road-type limits crossed | Check exposure assumptions |
| Low confidence or high uncertainty | Confidence below threshold for relevant objects | Find edge cases before harm occurs |
| Novelty | OOD score above threshold | Find distribution shift |
| Near-miss metrics | Time-to-collision or post-encroachment time below limit | Estimate risk without collisions |
| User feedback | Complaint, button press, app report | Capture perceived issues |
| Campaign trigger | Backend requests data for a hypothesis (for example, all overpasses in a region) | Targeted investigation |
| Random baseline | Randomly sampled normal operation | Unbiased reference for calibration |

#### Data Handling

- **Ring buffers** hold seconds of pre-event data so the lead-up to an event is captured.
- **Pre-filtering and anonymization** at the edge (blurring faces and license plates, removing identifiers) support privacy obligations such as data protection regulations [Unverified: legal requirements vary by jurisdiction].
- **Sampling rules and budgets** prevent one noisy trigger from consuming the whole uplink.
- **Trigger versioning**: Trigger definitions change over time, so counts across versions are not directly comparable unless normalized against the random baseline.

```python
from dataclasses import dataclass

@dataclass
class Frame:
    decel_mps2: float
    min_ttc_s: float
    ood_score: float
    monitor_trip: bool
    channel_disagreement: float
    driver_takeover: bool
    speed_mps: float

def evaluate_triggers(frame: Frame, cfg: dict):
    fired = []
    if frame.decel_mps2 >= cfg["hard_brake_mps2"]:
        fired.append("HARD_BRAKE")
    if frame.min_ttc_s <= cfg["ttc_limit_s"]:
        fired.append("LOW_TTC")
    if frame.ood_score >= cfg["ood_limit"]:
        fired.append("OOD")
    if frame.monitor_trip:
        fired.append("MONITOR_TRIP")
    if frame.channel_disagreement >= cfg["disagree_limit"]:
        fired.append("CHANNEL_DISAGREEMENT")
    if frame.driver_takeover:
        fired.append("TAKEOVER")
    return fired

cfg = {"hard_brake_mps2": 5.0, "ttc_limit_s": 1.2, "ood_limit": 0.9, "disagree_limit": 0.6}
```

**Key Points**

- Triggered data over-represents difficult cases. That is desirable for discovery but biases any rate estimated from triggered data alone. Rates must be computed against exposure measured independently (distance and time counters that are always logged), and trigger recall should be measured using the random baseline and manually reviewed samples.
- Trigger thresholds involve a trade-off between recall (catching relevant events) and volume (cost and review capacity). Review the trade-off regularly using labeled samples.

---

### Triage and Root Cause Analysis

Each candidate event passes through a structured triage process.

```mermaid
flowchart TD
    A[Candidate Event] --> B[Deduplicate and Cluster]
    B --> C[Data Integrity Check: version, sync, completeness]
    C --> D{Real Safety-Relevant Behavior?}
    D -- No --> E[Classify as Non-Safety or Pipeline Artifact, Tune Trigger]
    D -- Yes --> F[Replay in Simulation or Offline Analysis]
    F --> G{Root Cause Category}
    G --> H[E/E Fault or Systematic Defect]
    G --> I[Known Triggering Condition, Mitigation Insufficient]
    G --> J[New Triggering Condition or Insufficiency]
    G --> K[Out-of-ODD or Assumption Violation]
    G --> L[Misuse or Human Factors]
    G --> M[Environment or Infrastructure Change]
    H --> N[Functional Safety Incident Process]
    I --> O[Reassess Residual Risk and Mitigation]
    J --> P[Add to Catalog, Generalize to Logical Scenario]
    K --> Q[ODD Enforcement or Specification Change]
    L --> R[HMI, Driver Monitoring, Communication]
    M --> S[Data and Model Update, Map or Infrastructure Coordination]
    O --> T[Severity Rating and Response Decision]
    P --> T
    Q --> T
    R --> T
    S --> T
```

#### Root Cause Chain

For SOTIF findings, trace the chain:

**triggering condition → activated functional insufficiency → perception, prediction, or planning error → hazardous behavior → (with exposure and limited controllability) harm**

Then ask at each link:

1. What was the condition, and what parameters define it (illumination, geometry, object properties, weather, sensor state)?
2. Which insufficiency did it activate (sensor limitation, model generalization, specification gap, threshold choice, fusion logic)?
3. Which mitigation should have stopped the error from becoming hazardous, and why did it not (monitor missed it, redundancy shared the insufficiency, driver could not react)?
4. Is this a single occurrence or a member of a scenario family?

#### Generalization to Scenario Families

A single field event is a concrete scenario. To treat it systematically, abstract it into a **logical scenario** (parameter ranges) and then explore the neighborhood in simulation or on a test track to find the boundary of the failing region. The resulting parameter region becomes a triggering condition catalog entry with the following attributes:

| Attribute | Content |
| --- | --- |
| ID | TC-FLD-0142 |
| Description | Large overhead sign gantry at 60 to 120 m producing radar ghost return with camera detecting a vehicle-like structure |
| Parameters | Gantry height, distance, ego speed, radar elevation, lighting |
| Insufficiency activated | Elevation ambiguity in radar tracker; camera classifier confusion |
| Hazardous behavior | Unintended emergency braking |
| Discovery source | Field event cluster, replayed and generalized |
| Mitigation | Elevation filter, camera confirmation, map prior |
| Verification | Simulation sweep, proving ground with gantry mockup, field validation |

#### Severity and Response Time

| Class | Description | Example Response Target |
| --- | --- | --- |
| Critical | Credible ongoing risk of serious harm, or regulator-reportable | Immediate containment (for example, feature restriction by OTA), escalation to executive safety authority, regulatory notification assessment |
| High | Rate above target or new hazardous triggering condition without adequate mitigation | Mitigation plan within days, argument impact assessment started |
| Medium | Indicator drifting toward limits, low-severity insufficiency | Scheduled fix and validation, tracking |
| Low | Non-hazardous insufficiency, nuisance | Backlog, catalog update |

Target durations are organizational decisions and should be defined in the safety plan.

---

### Re-Estimating Residual Risk

Residual risk is the risk remaining after mitigations. Field data provides direct estimates that should be compared with the assumptions in the release argument.

#### Steps

1. **Normalize by exposure**: Use always-logged distance and time counters in the relevant ODD segment. Do not normalize by the number of triggered logs.
2. **Stratify**: Compute event rates per software version, region, road type, weather, and light condition. Watch for **Simpson's paradox**, where an aggregate trend is reversed or hidden by changing mix of conditions.
3. **Classify hazardous events**: Use a consistent definition (for example, unintended deceleration above a stated level without a valid obstacle) and apply it identically to all data.
4. **Compute bounds**: Poisson or negative binomial confidence bounds, or Bayesian credible intervals.
5. **Compare to targets**: The validation target and the risk acceptance criterion set in the release argument.
6. **Combine with discovery estimates**: Include a Good–Turing style estimate for unseen scenario mass and the outstanding, not-yet-mitigated known scenarios.
7. **Document uncertainty**: Data gaps, classification uncertainty, trigger bias, and unverified assumptions.

**Example**

Field data for the first three months of a fleet:

- Exposure in ODD: $T = 1.8 \times 10^{7}$ km
- Hazardous phantom-braking events: $k = 12$
- Target: $\lambda_{target} = 2 \times 10^{-7}$ per km (one event per $5 \times 10^{6}$ km)

Point estimate: $\hat{\lambda} = 12 / (1.8 \times 10^{7}) = 6.7 \times 10^{-7}$ per km, about 3.3 times the target. The lower 95% confidence bound ($3.9 \times 10^{-7}$) already exceeds the target, so the exceedance is statistically significant under the Poisson assumption. This finding invalidates the release-argument claim on phantom braking and starts the update process.

**Key Points**

- A negative result (no events) is only evidence in proportion to exposure. With zero events, the upper bound on the rate remains $-\ln(1-C)/T$.
- Field exposure rarely replicates the scenario mix of validation. Rates should be interpreted per stratum before being compared with targets defined for the whole ODD.

---

### Updating the SOTIF Argument

#### The Argument as a Maintained Structure

A SOTIF argument links claims, arguments, and evidence, and it makes assumptions explicit. Each claim should carry a status and an evidence date so that staleness is visible. A monitoring-aware argument adds:

- **Assumption nodes** with linked SPIs and thresholds.
- **Monitoring claims**: statements that the field monitoring process is capable of detecting assumption violations in time.
- **Defeaters** (reasons the argument may be wrong) tracked explicitly, with resolution status.
- **Evidence validity periods**: Some evidence expires (simulation credibility after a sensor model change, dataset representativeness after fleet expansion).

```mermaid
flowchart TD
    G0[G0: Residual SOTIF risk acceptable within ODD] --> S0[Strategy: argue over risk, discovery, and maintenance]
    S0 --> G1[G1: Known hazardous scenarios mitigated and verified]
    S0 --> G2[G2: Unknown scenario risk acceptably low]
    S0 --> G3[G3: Argument assumptions hold in operation]
    S0 --> G4[G4: Changes and updates preserve the argument]
    G1 --> E1[Evidence: catalog, verification reports, mitigation tests]
    G2 --> E2[Evidence: validation exposure, discovery rate, Good-Turing estimate, field statistics]
    G3 --> A1[Assumption: field input distribution matches validated envelope]
    G3 --> A2[Assumption: driver behavior within assumed bounds]
    G3 --> A3[Assumption: ODD compliance above stated fraction]
    A1 --> M1[SPI: drift score with threshold and owner]
    A2 --> M2[SPI: hands-off and takeover statistics]
    A3 --> M3[SPI: ODD exit and out-of-ODD operation rates]
    G4 --> E4[Evidence: change impact process, regression on field scenario library, staged rollout records]
    D1[Defeater: rain regime above sim validity range] -.-> G2
    D2[Defeater: gantry radar ghost target] -.-> G1
```

#### Update Triggers

An argument review should be triggered by any of these:

- An SPI crosses its threshold or a statistical test signals elevated risk.
- A new triggering condition or functional insufficiency is discovered.
- A serious incident or a regulator inquiry occurs.
- A software, model, sensor, map, or calibration change is planned or has occurred.
- The ODD is extended or the fleet expands geographically.
- A tool or simulation credibility finding affects existing evidence.
- Regulatory or standards change alters acceptance criteria.
- A periodic review date arrives (for example, quarterly), even without other triggers.

#### Update Workflow

```mermaid
flowchart TD
    A[Trigger: SPI breach, new finding, change request, periodic review] --> B[Impact Analysis on Claims, Assumptions, Evidence]
    B --> C{Argument Still Supported?}
    C -- Yes, with no change --> D[Record Review and Refresh Evidence Dates]
    C -- Partially --> E[Identify Affected Claims and Evidence]
    C -- No --> F[Raise Defeater, Consider Containment]
    E --> G[Design Treatment: mitigation, restriction, data, analysis]
    F --> G
    G --> H[Implement and Regenerate Evidence: tests, simulation, field pilot]
    H --> I[Update Argument, Catalog, Residual Risk Estimate, Defeater Status]
    I --> J[Independent Review and Release Decision]
    J --> K[Controlled Rollout with Monitoring Gates]
    K --> L[Baseline Argument Version and Communicate Changes]
    L --> A
```

#### Impact Analysis Matrix

| Change or Finding | Claims Likely Affected | Evidence to Regenerate |
| --- | --- | --- |
| New triggering condition discovered | Known-scenario mitigation, unknown-scenario residual risk | Catalog entry, scenario sweep, mitigation verification, discovery-rate statistics |
| Model retraining with new data | Perception performance, robustness, calibration | Full slice evaluation, robustness suite, regression on field scenario library, monitor re-validation |
| Threshold or parameter change | Trade-off between false positives and negatives | Targeted regression, false-alarm and miss statistics |
| Sensor hardware revision | Sensor performance envelope, fusion independence | Sensor characterization, calibration, dependence analysis, simulation sensor model check |
| ODD extension | Exposure, input-space coverage, all validation claims for new region | Coverage analysis, new validation exposure, new triggering condition search |
| Driver monitoring change | Controllability and misuse assumptions | Human factors evidence, field takeover metrics |
| Simulation tool or model change | Credibility of simulation-based evidence | Sim-to-real comparison, validity domain update |
| Map or infrastructure data change | Assumptions about static environment | Map-based function tests, field checks |

#### Argument Versioning and Automation

- Keep the safety case in a version-controlled, machine-readable form (for example, a structured text or model-based format) so that each release has a baseline and differences can be reviewed.
- Store the mapping from claim to evidence to assumption to SPI as data. Automated checks can flag **stale evidence** (past validity date), **unlinked assumptions** (no SPI), **breached SPIs** with no recorded response, and **open defeaters** older than a limit.
- Record the rationale for each decision, including "no change required" decisions, since these are part of the evidence that monitoring is functioning.

**Key Points**

- The update process must be able to reduce confidence, not only add evidence. A discovered defeater may weaken or invalidate a claim until treated.
- An argument that has only ever been extended and never weakened deserves scrutiny.

---

### Risk Treatment and Response Actions

Responses can be sorted by speed and scope.

| Horizon | Actions | Examples |
| --- | --- | --- |
| Immediate containment | Reduce exposure or consequence quickly | OTA restriction of the function in the affected region or condition, speed limit, disable feature, stronger driver warnings, stop-sale, fleet notification |
| Short term | Targeted functional modification | Threshold change, additional confirmation rule, new monitor, map-based suppression, calibration update |
| Medium term | Data and model improvement | Targeted data collection, retraining, augmentation, redundancy additions, sensor cleaning or shielding |
| Long term | Structural change | Sensor suite change, architecture redesign, ODD redefinition, specification change |
| Communication | Inform stakeholders | Owner communication, service bulletins, regulator notification, supplier feedback |

#### Decision Considerations

- **Severity and rate**: Compare the estimated risk with the acceptance criterion, with attention to severity potential.
- **Controllability**: Whether drivers or supervising staff can realistically intervene.
- **Effectiveness and side effects of the treatment**: Each mitigation can introduce new insufficiencies, so treat every fix as a change subject to impact analysis.
- **Time to deploy**: The time to reach the fleet (OTA cadence, service visits) determines whether containment is needed first.
- **Legal obligations**: Some findings may require notification or recall procedures independent of the SOTIF process [Unverified: thresholds and deadlines vary by jurisdiction].

---

### Managing Software and Model Updates

Updates are the main mechanism for closing findings, and also the main source of new regressions.

#### Field Regression Library

Every confirmed field scenario, once generalized and reproducible, should be added to a **regression library** that is run automatically for every candidate release. This turns each incident into a permanent test and protects against reintroducing old failures.

#### Non-Inferiority Testing

When a new model or parameter set replaces an old one, the claim is often that it is no worse than the old one on previously validated slices, and better on the target issue. For a proportion metric such as recall in a slice, with observed difference $\hat{\Delta} = \hat{p}_{new} - \hat{p}_{old}$, a margin $\delta > 0$, and standard error $SE$, test $H_0: \Delta \leq -\delta$ against $H_1: \Delta > -\delta$:

$$z = \frac{\hat{\Delta} + \delta}{SE}$$

Reject $H_0$ (claim non-inferiority) when $z$ exceeds the critical value for the chosen confidence level. Paired evaluation on the same samples reduces variance. The margin $\delta$ must be justified by the safety argument, and slices with few samples need particular attention because power is low.

#### Staged Rollout

```mermaid
flowchart LR
    A[Release Candidate] --> B[Offline Regression: field library, slices, robustness]
    B --> C[Shadow Mode on Fleet]
    C --> D[Canary Group: small fleet share]
    D --> E{Gates Met: SPIs, monitors, no new hazard}
    E -- No --> F[Rollback and Analysis]
    E -- Yes --> G[Wider Rollout Stage]
    G --> H{Gates Met}
    H -- No --> F
    H -- Yes --> I[Full Fleet]
    I --> J[Continued Monitoring and Argument Baseline]
```

```python
def rollout_gate(canary, control, cfg):
    """
    canary/control: dicts with 'k' (events), 'T' (exposure), 'monitor_trip_rate'.
    Returns a decision on promoting the release to the next stage.
    """
    lam_c = canary["k"] / max(canary["T"], 1e-9)
    lam_ref = control["k"] / max(control["T"], 1e-9)
    reasons = []
    if canary["T"] < cfg["min_exposure_km"]:
        return "CONTINUE_COLLECTING", ["insufficient exposure"]
    if poisson_upper(canary["k"], canary["T"], 0.95) > cfg["abs_rate_limit"]:
        reasons.append("upper bound above absolute limit")
    if lam_c > cfg["max_ratio_to_control"] * lam_ref:
        reasons.append("rate ratio above control limit")
    if canary["monitor_trip_rate"] > cfg["monitor_trip_limit"]:
        reasons.append("monitor trip rate above limit")
    return ("HOLD_OR_ROLLBACK", reasons) if reasons else ("PROMOTE", [])
```

*(The behavior of any real gating logic depends on the rate model, exposure definitions, and the organization's decision policy.)*

#### Update Governance

- Software update management processes should record versions, approvals, compatibility, rollback capability, and evidence of successful installation, consistent with software update management requirements such as those in UN R156 [Unverified: consult the current regulation].
- Data-driven components require joint versioning of dataset, training code, configuration, and toolchain.

---

### Monitoring the Monitors and the Data Pipeline

A monitoring system is itself a safety-relevant mechanism with its own failure modes.

| Failure Mode | Consequence | Countermeasure |
| --- | --- | --- |
| Trigger misses relevant events | Underestimated risk, undiscovered scenarios | Random baseline sampling, manual review of untriggered samples, periodic trigger recall estimates |
| Trigger over-fires | Review overload, data cost | Threshold tuning, rate limiting, deduplication |
| Survivorship and selection bias | Rates estimated from logged data only | Exposure counters independent of triggers, stratified sampling |
| Incomplete telemetry | Missing evidence for events | Log completeness SPI, redundancy, offline upload |
| Version mislabeling | Wrong attribution of events to software | Cryptographic version tags, consistency checks |
| Classification drift | Inconsistent event labeling | Labeling guidelines, inter-reviewer agreement checks, audits |
| Runtime monitor blind spots | Insufficiencies invisible in the field | Evaluate monitors against ground truth on sampled data, add complementary monitors |
| Data tampering or spoofing | False safety signals | Secure telemetry, authentication, anomaly detection on the pipeline |
| Privacy violations | Legal exposure, data restrictions | Edge anonymization, retention limits, access controls |

**Key Points**

- Measure the monitoring system with its own SPIs: trigger recall on a labeled sample, time from event to triage, log completeness, reviewer agreement.
- Field ground truth is expensive. Use targeted human review of samples to calibrate automated classification.

---

### Organization and Process

#### Roles

- **Safety case owner**: Maintains the argument, decides when an update is needed, and coordinates reviews.
- **Field safety manager**: Runs the monitoring process and the escalation path.
- **Incident review board**: Cross-functional group (safety, perception, planning, data, legal, quality, product) that classifies findings and decides treatment.
- **Data and analytics team**: Operates the pipeline, SPIs, and statistical analysis.
- **Verification and simulation team**: Reproduces field events and executes regression.
- **Independent assessor**: Reviews significant argument changes and release decisions.
- **Regulatory and legal affairs**: Handles reporting obligations and communication with authorities.
- **Suppliers**: Participate under development interface agreements that define data sharing, incident notification, and update responsibilities.

#### Cadence

| Activity | Typical Frequency |
| --- | --- |
| Automated SPI evaluation and alerts | Continuous or daily |
| Triage of new events | Daily to weekly |
| Incident review board | Weekly, with ad hoc sessions for critical cases |
| Safety case review | Quarterly, and on every trigger |
| Independent audit of the monitoring process | Annually or per regulatory schedule |
| Trigger and threshold tuning | After each analysis cycle |

These frequencies are examples. Actual cadence should reflect fleet size, risk level, and regulatory requirements.

#### Process Health Metrics

Time to detect an issue, time to triage, time to containment, time to verified fix, backlog age, fraction of findings classified, and fraction of arguments with stale evidence.

---

### Worked Example: Highway Driver Assistance Fleet

**Context**

A fleet of 50,000 vehicles has a Level 2 highway function (camera plus radar). The release argument claims hazardous phantom braking (deceleration above 5 m/s² without a valid obstacle) stays below $2 \times 10^{-7}$ per km in the ODD. The fleet accumulates about $6 \times 10^{6}$ km per month in the ODD. All numbers are illustrative.

**Step 1: Monitoring requirement from the argument**

- Claim G2.3: Phantom braking rate is below target.
- Assumptions: radar elevation ambiguity is handled by camera confirmation; infrastructure geometry in the field resembles validation geometry.
- SPIs: hazardous phantom braking rate per km (lagging), hard-brake-without-lead-object triggers per 1,000 km (leading), radar-camera disagreement rate near elevated structures (leading), OOD score distribution for front camera (drift).

**Step 2: Detection**

After three months: $k = 12$ hazardous events in $T = 1.8 \times 10^{7}$ km. The SPRT with $\lambda_0 = 2 \times 10^{-7}$ and $\lambda_1 = 6 \times 10^{-7}$ gives $\Lambda \approx 5.98$, above the decision boundary $\ln 18 \approx 2.89$. The system declares an elevated rate. The lower 95% bound ($3.9 \times 10^{-7}$) exceeds the target, so the exceedance is significant.

**Step 3: Triage**

- Replay of the 12 events: 9 share a pattern, a large overhead sign gantry at 60 to 120 m with high radar return, combined with a camera misclassification in low-angle sun.
- The other 3 events have distinct causes (2 from a rare construction barrier, 1 attributable to a software timing anomaly, routed to the functional safety incident process).
- The gantry pattern is classified as a **new triggering condition** (Area 3 scenario converted to a known one): TC-FLD-0142.
- Severity rating: High. No injuries reported, but the rate exceeds the target, and the mechanism is understood.

**Step 4: Containment and treatment**

- Immediate: OTA change raising the confirmation requirement above 80 km/h near mapped overhead structures, with a driver alert.
- Short term: radar elevation filter update; camera classifier retraining with 20,000 targeted gantry samples plus augmentation; map prior for gantry locations.
- Regression: all 12 events added to the field regression library, and the gantry parameter space swept in simulation and on a proving-ground mockup.

**Step 5: Argument update**

- Defeater D-017 raised ("gantry geometry not covered by validation scenarios"), with the affected claim G2.3 downgraded to "under treatment."
- New evidence attached: catalog entry TC-FLD-0142, sweep results, retrained model regression report, non-inferiority tests on all previously validated slices.
- Residual risk recomputed with stratified rates. Good–Turing estimate for the year: 150 events, 6 singletons, $P_{new} \approx 0.04$.
- Assumption A1 (field distribution matches validation) updated with a new drift SPI on structure-related features.
- Independent review approves conditional release.

**Step 6: Controlled rollout**

- Shadow mode, then a 1% canary, then 10%, then full fleet, each gated on the rollout decision rule and monitor trip rates.

**Step 7: Demonstrating recovery**

After mitigation, the residual field rate must be shown to be within target. With zero events in new exposure, the exposure needed to show $\lambda \leq 2 \times 10^{-7}$ per km at 95% confidence is:

$$T \geq \frac{-\ln(0.05)}{2 \times 10^{-7}} \approx 1.5 \times 10^{7} \text{ km}$$

At $6 \times 10^{6}$ km per month, that is about 2.5 months of failure-free operation, or correspondingly longer if events occur. Until this evidence accumulates, the claim stays flagged as "under treatment," and the containment measures remain in place.

**Conclusion**

The example shows the complete loop: monitored assumption, statistical detection, triage and generalization, containment, treatment, argument update with defeater management, staged rollout, and evidence accumulation to close the claim. The result is a permanently improved argument and regression library.

---

### Application to Robotics and Non-Automotive Systems

The same loop applies to mobile robots, agricultural machines, drones, and industrial automation:

- **Monitoring**: Use runtime monitors, health indicators, and event triggers on the robot. Fleet sizes are often smaller, so per-stratum statistics have less power, and incident review and manual analysis carry more weight.
- **Exposure normalization**: Operating hours, distance, or task cycles, plus site-level conditions (lighting, floor surface, crowd density).
- **Site variation**: Each deployment site is effectively a distinct ODD instance. Monitor per site and re-check assumptions at commissioning and after layout changes.
- **Standards**: Functional safety standards for the domain (for example IEC 61508, ISO 13849, ISO 10218, ISO 13482, ISO 25119, ISO 3691-4) govern fault-related aspects, and UL 4600-style arguments with SPIs cover insufficiency-related aspects.
- **Updates**: Robots with remote update capability need the same staged rollout, regression, and rollback discipline. Where updates require on-site service, schedule verification with the visit.

**Example**: A warehouse autonomous mobile robot fleet logs near-miss encounters with people (minimum distance and time-to-contact), safety-scanner protective-field activations, and detector confidence around pallets with reflective wrap. A cluster of low-confidence detections at one site is traced to a new type of shrink wrap. The finding leads to a catalog entry, a dataset extension, a speed restriction near that material until the model is updated, and an argument update with a site-specific assumption.

---

### Common Pitfalls

- Defining monitoring independently of the safety case, so indicators do not correspond to any claim or assumption.
- Estimating risk from triggered logs without independent exposure counters, producing biased rates.
- Treating the absence of reported incidents as evidence of safety, without considering exposure and detection capability.
- Aggregating across software versions or regions so that improvements or regressions are masked.
- Ignoring event clustering and applying a plain Poisson model where overdispersion is present.
- Setting alarm thresholds without considering statistical power, leading to either constant alarms or delayed detection.
- Fixing individual events without generalizing to scenario families, leaving the same insufficiency in neighboring conditions.
- Deploying updates without a regression library built from field findings.
- Letting the argument only accumulate positive evidence, with no mechanism for downgrading claims or recording defeaters.
- Allowing evidence to expire silently (simulation credibility, dataset representativeness, old test results after a change).
- Failing to monitor the monitors, so silent trigger or pipeline failures create false confidence.
- Neglecting privacy, security, and legal aspects of telemetry, which can limit or halt data collection.
- Missing regulatory reporting or recall obligations because escalation does not include legal and regulatory functions.
- Treating a fix as risk-free, when each mitigation can add new insufficiencies and needs its own impact analysis.

---

### Practical Checklist

1. Link every claim in the SOTIF argument to explicit assumptions, and every assumption to at least one field indicator with an owner and a threshold.
2. Maintain always-on exposure counters by ODD segment and software version, independent of event triggers.
3. Define triggers for safety-relevant behavior, monitor activations, channel disagreement, takeovers, ODD exits, novelty, and near-misses, plus a random baseline sample.
4. Build a backend pipeline with integrity, version tagging, privacy filtering, and secure telemetry.
5. Implement statistical monitoring: stratified rate bounds, Bayesian updating, sequential tests, drift measures, and a discovery-rate estimate.
6. Define a triage process with root-cause categories, severity classes, response targets, and routing to ISO 26262 incident handling where appropriate.
7. Generalize field events into logical scenarios, update the triggering condition catalog, and extend the regression library.
8. Predefine argument update triggers, an impact analysis matrix, and an independent review step for significant changes.
9. Track defeaters and evidence validity dates, and version the safety case with baselines.
10. Use staged rollout with shadow mode, canary groups, gates, and rollback for every update.
11. Measure the monitoring system's own performance (trigger recall, log completeness, triage latency).
12. Assign roles, cadence, and escalation paths including legal and regulatory functions and suppliers.
13. Periodically review the whole loop, including whether monitoring would have detected past issues in time.

---

### Related Topics

- ISO 21448 operation-phase activities and residual risk evaluation
- Safety Performance Indicators and leading versus lagging metrics in UL 4600
- Triggering condition catalog management and scenario generalization
- Assurance 2.0, defeaters, and confidence arguments
- Statistical methods for rare-event estimation and sequential testing
- Distribution shift detection and out-of-distribution monitoring
- Shadow mode testing and staged rollout strategies
- Software update management and change impact analysis (UN R156, ISO 26262 change management)
- ISO/PAS 8800 operation-phase measures for AI elements
- Incident investigation, root cause analysis, and reporting obligations
- Privacy-preserving data collection for fleet learning
- Simulation credibility reassessment using field data