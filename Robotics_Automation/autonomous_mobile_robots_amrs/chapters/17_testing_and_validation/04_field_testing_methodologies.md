## Field Testing Methodologies


### Overview

**Field testing** evaluates a complete Autonomous Mobile Robot (AMR), running its production hardware and software, in a real operating environment or a faithful physical replica of one. It is the final and most realistic tier of the validation funnel: unit tests, simulation, and hardware-in-the-loop (HIL) testing narrow the risk, and field testing confirms that the integrated system behaves acceptably against real floors, real lighting, real wireless networks, real infrastructure, and real people.

Field testing answers questions that models cannot answer with full credibility:

- Does the robot perform its intended tasks reliably under actual site conditions?
- Are safety functions effective on the real platform (measured stopping distances, protective-field behavior)?
- Do the assumptions embedded in simulation models hold in reality (**model correlation**)?
- How do operators, maintenance staff, and pedestrians interact with the robot?
- What failure modes emerge only over long durations or through interaction with the environment?

Limits of field testing:

- **Poor repeatability:** environmental conditions and human behavior vary between runs.
- **Cost and time:** robots, facilities, safety staff, and operators are consumed.
- **Safety exposure:** hazardous scenarios cannot be freely provoked around people.
- **Limited coverage:** rare events may not occur within any practical test duration.

Because of these limits, field testing is planned as part of a layered strategy rather than used as the primary source of coverage.

### Position in the Validation Strategy

| Level | Real Elements | Role |
| --- | --- | --- |
| Unit / component tests | None | Logic correctness |
| Simulation (SIL) | Production software | Breadth, scale, regression |
| Hardware-in-the-loop | Target hardware | Timing, drivers, fault reactions |
| **Controlled field tests** | Whole robot, staged environment | Safety function measurement, repeatable physical scenarios |
| **Site field tests** | Whole robot, real site | Site acceptance, environmental robustness |
| **Pilot / operational trials** | Whole robot and operations | Reliability, human factors, business KPIs |

```mermaid
flowchart TD
    A[Simulation and HIL evidence] --> B[Test plan and risk assessment]
    B --> C[Controlled test area: repeatable physical scenarios]
    C --> D[Site acceptance testing]
    D --> E[Supervised pilot]
    E --> F[Limited unsupervised operation]
    F --> G[Full production operation]
    C --> H[Model correlation data]
    D --> H
    E --> H
    H --> I[Update simulation models and scenarios]
    I --> A
    E --> J[Field findings become regression scenarios]
    J --> A
```

### Field Testing Stages

#### Stage 1: Controlled-Area Testing (Test Track)

A dedicated area (a test hall, closed zone, or marked warehouse section) with controlled access.

- **Purpose:** measure safety functions and performance under repeatable physical conditions.
- **Typical tests:** stopping distance, protective-field response, obstacle detection with standard test pieces, docking repeatability, slope and threshold traversal, payload effects, localization accuracy against a reference.
- **Characteristics:** instrumented, no untrained personnel, freely repeatable, faults may be provoked deliberately.

#### Stage 2: Site Acceptance Testing (SAT)

The robot operates at the customer or deployment site, checked against agreed acceptance criteria.

- **Purpose:** confirm that the installed system meets the contract and requirements in the real environment.
- **Typical tests:** map validation, route completion across all zones, Wi-Fi/5G coverage and roaming, integration with doors, elevators, conveyors, chargers, and the warehouse or enterprise systems, and functional checks of every task type.
- **Characteristics:** structured checklists, witnessed by the customer, pass/fail per criterion.

#### Stage 3: Supervised Pilot

Operation with real workloads but with staff observing and ready to intervene.

- **Purpose:** collect reliability, throughput, and intervention data under realistic conditions, and identify environmental and workflow problems.
- **Characteristics:** limited fleet size or restricted zones, human safety observers, intervention logging, defined stop and rollback criteria.

#### Stage 4: Graduated Release

Expand scope in steps (more robots, more zones, longer hours, fewer supervisors) only after exit criteria are met at each step.

- **Gates:** intervention rate below threshold, no unresolved safety findings, stable KPIs across a defined observation window.
- **Rollback:** predefined conditions and procedures for reducing scope if metrics degrade.

### Test Planning

#### Test Plan Contents

| Section | Content |
| --- | --- |
| Objectives | What is being verified or validated, linked to requirements and hazards |
| Scope and exclusions | Robot variants, software and hardware versions, areas, conditions |
| Entry criteria | Preconditions such as passed simulation and HIL gates, calibrated equipment, trained staff |
| Test cases | Procedures, setup, expected results, tolerances |
| Instrumentation | Reference measurement systems and data logging |
| Roles | Test lead, safety officer, robot operators, observers, data analyst |
| Safety plan | Hazard analysis for the test itself, controls, emergency procedures |
| Schedule and resources | Duration, site access, personnel, spare robots and parts |
| Exit criteria | Pass/fail thresholds, coverage targets, sign-off authority |
| Data management | Logging, storage, retention, privacy handling |
| Change control | Rules for software or configuration changes during testing |

#### Requirements Traceability

Every field test case links to a requirement or hazard, and results link back. A traceability matrix shows which requirements have field evidence and which rely only on simulation or analysis.

| Requirement | Test Case | Method | Result | Evidence Link |
| --- | --- | --- | --- | --- |
| Stop within specified distance from rated speed | FT-SAF-004 | Controlled test track, reference sensor | Pass/Fail | Data file ID |
| Localization error below limit in zone B | FT-NAV-012 | Survey-grade reference | Pass/Fail | Data file ID |

#### Test Case Template

A test case defines: identifier, objective, linked requirements, preconditions (software version, battery level, payload, map version), setup, procedure steps, measurements, pass/fail criteria with tolerances, number of repetitions, and postconditions.

### Safety of Field Testing

Field tests put a real machine in motion. The test process itself needs a hazard assessment.

- **Test-specific risk assessment:** identify hazards introduced by the test (untested software, deliberately provoked faults, bystanders) and define controls.
- **Access control:** physical barriers, signage, and exclusion zones for early stages. Staff briefings for shared spaces.
- **Emergency stops:** verify that wireless and onboard e-stops work before each session. Assign a person whose sole job is to hold the e-stop during risky trials.
- **Speed and force limiting:** reduced speed and reduced payload for early trials of new software.
- **Dummy targets:** use test dummies and standardized test pieces instead of people when validating detection and stopping.
- **Human-subject trials:** any test involving people crossing the robot's path needs informed participation, controlled speeds, trained participants, and review under the organization's safety and ethics procedures.
- **Stop criteria:** predefined conditions (any collision, any safety-function failure, injury, abnormal behavior) that halt testing until reviewed.
- **Incident reporting:** every near miss and anomaly is recorded and reviewed.
- **Applicable standards:** requirements for driverless industrial trucks and safety-related control systems (for example ISO 3691-4, ISO 13849) define verification expectations, including tests of safety functions. Applicability and required test procedures depend on the product, market, and assessment body, so confirm with the applicable standard and a competent authority.

Field testing complements, but does not replace, the hazard analysis and formal safety assessment of the product.

### Core Test Methodologies

#### 1. Functional Testing

Verify that each task type and behavior works: point-to-point transport, docking and charging, elevator and door use, load handling, task handoffs, and recovery behaviors. Run each with nominal and boundary conditions (maximum payload, narrowest aisle, steepest slope).

#### 2. Safety Function Testing

Measured on the real platform with reference instrumentation.

**Stopping distance:** measured from the moment a stop is triggered to standstill, at the maximum speed and payload, on the worst-case floor condition intended for use. The total stopping distance decomposes as

$$d_{stop} = v\,t_{react} + \frac{v^2}{2a_{dec}}$$

where $v$ is speed at the trigger, $t_{react}$ is the system reaction time (sensing, processing, and actuation delay), and $a_{dec}$ is the achieved deceleration. Measure $d_{stop}$ directly over many trials and evaluate the worst case, and use the formula as a consistency check. Protective-field sizes are derived from the measured values, plus margins per the applicable standard.

**Protective-field and detection tests:** present standardized test pieces or targets at specified positions, angles, and speeds and confirm the robot slows or stops as specified. Include reflective, dark, and thin objects, as well as objects at the edge of the field of view and at different heights.

**Emergency stop and safe-state tests:** trigger onboard and remote stops during motion, under load, and on slopes, and verify the reaction and any restart interlocks.

**Fault reaction tests:** provoke sensor covering, communication loss, and power events where safe, and verify the reaction.

#### 3. Navigation and Localization Testing

- **Accuracy against a reference:** compare robot-estimated pose with an independent reference (total station, motion-capture system, survey-grade GNSS outdoors, or surveyed markers). Position error is

$$e_k = \lVert \mathbf{p}_k^{est} - \mathbf{p}_k^{ref} \rVert$$

Report median, 95th, and 99th percentile and the maximum.

- **Repeatability:** repeated visits to the same waypoint, with spread measured. Absolute accuracy and repeatability are different quantities.
- **Robustness:** layout changes, moved pallets, reflective floors, glass, featureless corridors, and crowded periods.
- **Kidnapped robot and relocalization:** move or reset the robot and measure recovery success and time.

#### 4. Docking and Charging Testing

Run many docking attempts from a distribution of start poses spanning the expected error envelope, and record success rate, time, retry counts, and contact quality. Repeat across the shift cycle, since dust, temperature, and lighting vary. Use success counts with confidence intervals (see the statistics section).

#### 5. Endurance and Reliability Testing

Run the robot continuously or on realistic duty cycles for extended periods to reveal wear, thermal issues, memory growth, battery aging behavior, and rare intermittent faults.

Reliability metrics:

$$MTBF = \frac{T_{operating}}{N_{failures}}, \qquad MTTR = \frac{T_{repair}}{N_{repairs}}, \qquad A = \frac{MTBF}{MTBF + MTTR}$$

**Mean distance between interventions (MDBI)** and **interventions per operating hour** are common AMR-specific indicators. Define "failure" and "intervention" precisely before the test begins.

#### 6. Environmental Testing

Exercise the operating envelope: floor conditions (dry, wet, dusty, debris), temperature extremes (cold storage, hot zones), lighting variations (sunlight through windows, dark aisles), electromagnetic interference near heavy equipment, and Wi-Fi dead zones and roaming transitions.

#### 7. Network and Infrastructure Testing

- **Coverage mapping:** walk or drive the route measuring signal strength, latency, and packet loss.
- **Roaming:** confirm handover behavior between access points without task interruption.
- **Degraded mode:** disconnect the fleet manager deliberately and confirm the robots reach a safe, defined state and recover on reconnect.
- **Infrastructure integration:** doors, elevators, conveyors, chargers, and pick stations, including their failure modes.

#### 8. Human Factors and Mixed-Traffic Testing

- **Pedestrian and forklift interaction:** observe passing behavior, yielding, and reactions, using controlled scenarios first and then observed operation.
- **Legibility:** confirm lights, sounds, and displays convey the robot's intent clearly to people, including in noisy areas.
- **Operator workflows:** interventions, restarts, manual driving, and maintenance procedures should be tested with actual staff, and their errors and confusion recorded as findings.
- **Acceptance and comfort:** gather structured feedback (interviews, surveys) alongside objective metrics.

#### 9. Regression and Release Testing in the Field

A compact, repeatable field suite runs before each release: core safety functions, a representative set of routes, docking, and integration checks. It confirms that a software update did not break real-world behavior that simulation could not cover.

#### 10. Multi-Robot and Fleet Testing

Stage traffic conflicts (head-on in an aisle, intersection contention), charging-station queues, and peak-load conditions with increasing robot counts. Confirm deadlock avoidance and recovery, and measure throughput against sizing predictions.

### Instrumentation and Ground Truth

Measurement quality limits result quality. A reference system should be substantially more accurate than the quantity being validated. A common rule of thumb is a factor of about 3 to 10 [Inference], and the appropriate ratio depends on the tolerance being verified.

| Quantity | Reference Options |
| --- | --- |
| Position and heading | Total station, laser tracker, motion capture (indoor), RTK-GNSS (outdoor), surveyed floor markers |
| Speed and stopping | Radar or laser speed gun, high-rate reference tracking, wheel-independent sensors |
| Timing and latency | Hardware-timestamped loggers, synchronized clocks, high-speed cameras |
| Force and pressure | Force gauges, pressure-sensitive test equipment (for contact-force validation, where relevant) |
| Wireless quality | Site survey tools, packet captures |
| Electrical and thermal | Power analyzers, thermal cameras, temperature loggers |
| Behavior and events | Video from fixed and onboard cameras with synchronized timestamps |

Practices:

- **Time synchronization:** align robot logs, reference systems, and video using NTP, PTP, or a shared trigger. Record known offsets.
- **Calibration:** check reference equipment before each campaign and record calibration records.
- **Redundant evidence:** pair quantitative measurements with video for interpreting anomalies.
- **Onboard data logging:** record sensor data, state, decisions, and errors at rates sufficient for post-analysis (for example rosbag or MCAP), with event-triggered high-rate capture to manage storage.
- **Metadata:** record software and firmware versions, configuration, map version, payload, battery state, weather or environmental conditions, and personnel for every run.

### Statistics and Sample Size

Field data are limited, so the interpretation of small samples matters.

#### Confidence for Success Rates

For $k$ successes in $n$ independent trials, use an exact (Clopper-Pearson) or Wilson confidence interval rather than a normal approximation, especially near 0% or 100%.

If zero failures occur in $n$ independent trials, an approximate 95% upper bound on the failure probability (the "rule of three") is

$$p_{upper} \approx \frac{3}{n}$$

Example: demonstrating a failure probability below 1% per attempt with about 95% confidence requires roughly 300 consecutive failure-free attempts. Demonstrating below 0.1% requires around 3000. This assumes independence and a representative trial distribution, so the result does not extend to conditions that were not sampled.

#### Reliability Demonstration

For a constant failure-rate model with $r$ failures over total operating time $T$, a point estimate of the failure rate is $\hat{\lambda} = r/T$. With zero failures, a one-sided bound at confidence $C$ is

$$\lambda_{upper} = \frac{-\ln(1-C)}{T}$$

The exponential assumption is often too simple for real robots, whose failure rates change with wear and software versions, so state the assumption used.

#### Worst-Case Versus Average

For safety functions, evaluate worst-case and high-percentile values across all trials. An average stopping distance meeting the requirement is not evidence that every stop meets it.

#### Design of Trials

- **Randomize** start conditions, order, and timing where possible to avoid systematic bias.
- **Vary** conditions across the required envelope rather than repeating one nominal case.
- **Blocking:** when comparing two software versions, interleave runs (A, B, A, B) so time-varying conditions affect both equally.
- **Predefine** pass/fail rules and the analysis method before collecting data, to avoid selective interpretation.
- **Record all runs,** including aborted and invalid ones, with reasons.

### Model Correlation and Feedback to Simulation

Field data close the validation loop.

1. **Choose comparable scenarios:** identical maps, initial conditions, and disturbances in simulation and field.
2. **Compare metrics:** trajectories, stopping distance, localization error distributions, timing, and sensor statistics.
3. **Quantify differences,** for example with root-mean-square error:

$$\text{RMSE} = \sqrt{\frac{1}{N}\sum_{k=1}^{N}\lVert \mathbf{p}_k^{real} - \mathbf{p}_k^{sim} \rVert^2}$$

4. **Update models** (friction, latency, sensor noise) using system identification.
5. **Document the validated envelope** in which simulation results are considered credible.
6. **Convert field failures into simulation scenarios** and regression tests.

Acceptable discrepancy depends on the decision the model supports, so justify it explicitly.

### Data Analysis and Reporting

#### Intervention and Failure Taxonomy

Classify every event consistently.

| Class | Examples |
| --- | --- |
| Safety event | Collision, contact, protective stop caused by a genuine hazard, near miss |
| Robot fault | Hardware failure, software crash, sensor fault |
| Navigation failure | Stuck, lost localization, unreachable goal, oscillation |
| Environment-caused | Blocked aisle, moved rack, spilled liquid |
| Infrastructure | Door, elevator, network, or charger failure |
| Task-logic / integration | Wrong task assignment, missing confirmation |
| Human-caused | Operator error, misuse, unexpected human behavior |
| Nuisance stop | Protective stop with no real hazard (false positive) |

**Root-cause analysis:** for each significant event, determine cause, contributing factors, and corrective action (for example with fault trees or the "5 whys" technique). Track events to closure.

#### Key Metrics

| Metric | Definition |
| --- | --- |
| Task success rate | Completed tasks divided by attempted tasks |
| Interventions per operating hour | Manual interventions divided by hours |
| Mean distance between interventions | Distance traveled divided by interventions |
| Availability | Operational time divided by scheduled time |
| Throughput and cycle time | Completed tasks per hour, mean and percentile cycle time |
| Nuisance stop rate | False-positive stops per hour or per kilometer |
| Localization error percentiles | From reference-measured runs |
| Docking success rate | Successful docks divided by attempts |
| Safety-event count | Incidents and near misses by severity |
| Battery and energy | Energy per task, runtime per charge |

#### Report Contents

Test objectives, configuration and versions, environment description, procedures actually followed (including deviations), raw and summarized results with uncertainty, anomalies and their analysis, comparison with acceptance criteria, open issues, and sign-off. Preserve raw data and metadata for auditability.

### Acceptance Criteria and Exit Gates

Define quantitative thresholds before testing. Examples of gate structure (thresholds are illustrative and must come from requirements):

| Gate | Example Criteria |
| --- | --- |
| Entry to controlled field tests | Simulation and HIL gates passed, safety functions verified on the bench |
| Exit from controlled tests | All safety-function measurements within requirements, worst-case included |
| Site acceptance | All defined tasks completed, integrations verified, coverage checks passed |
| Entry to unsupervised operation | Intervention rate below the threshold over a defined observation window, no open high-severity issues |
| Fleet scale-up | Throughput and deadlock metrics within limits at each fleet-size step |

Gates should specify observation duration, minimum sample sizes, and what happens when the criteria are missed (fix, retest, or rollback).

### Operational Practices

- **Configuration management:** freeze the software, firmware, map, and parameters for a test campaign. Changes during testing require a documented decision on how prior results are affected.
- **Session structure:** pre-test checklist (battery, sensors clean, e-stop functional, logging active), briefing, execution, debriefing, and data upload.
- **Sensor and platform checks:** clean and inspect sensors, verify calibration (for example LiDAR mounting and camera extrinsics), and check tire and drive condition, since drift in these affects results.
- **Weather and conditions log:** especially for outdoor or semi-outdoor operation.
- **Spare capacity:** spare robots, batteries, and parts to avoid schedule slippage and untracked substitution.
- **Communication:** a single channel for test control, with clear go/stop authority.
- **Data pipeline:** automatic upload, integrity checks, and indexing so results stay findable.
- **Privacy and compliance:** camera footage and location traces of people may fall under privacy regulations, so verify requirements for the site and jurisdiction.

### Field Test Session Workflow

```mermaid
flowchart TD
    A[Review test plan and risk assessment] --> B[Pre-test checks: e-stop, sensors, calibration, logging]
    B --> C[Safety briefing and area control]
    C --> D[Execute test case with instrumentation]
    D --> E{Stop criteria triggered?}
    E -- Yes --> F[Halt, secure robot, log incident]
    F --> G[Review before resuming]
    E -- No --> H[Record results and metadata]
    G --> H
    H --> I{More test cases?}
    I -- Yes --> D
    I -- No --> J[Debrief and data upload]
    J --> K[Analysis, root-cause, and report]
    K --> L[Findings to simulation scenarios and backlog]
```

### Example: Analysis of Stopping-Distance Trials (Python)

The sketch shows worst-case evaluation and a consistency check against the physical model. Data structures are illustrative.

```python
import numpy as np


def analyze_stopping_trials(trials, limit_m, margin_m=0.0):
    """
    trials: list of dicts with keys
        v0_mps (speed at trigger), d_stop_m (measured), t_react_s (measured)
    Returns worst-case, percentile statistics, and a consistency check
    against d = v*t_react + v^2 / (2*a).
    """
    d = np.array([t["d_stop_m"] for t in trials])
    v0 = np.array([t["v0_mps"] for t in trials])
    tr = np.array([t["t_react_s"] for t in trials])

    # Implied deceleration from measurements; guard against division by zero.
    braking_d = np.clip(d - v0 * tr, 1e-6, None)
    a_implied = v0**2 / (2.0 * braking_d)

    return {
        "n": int(len(d)),
        "worst_case_m": float(d.max()),
        "p95_m": float(np.percentile(d, 95)),
        "p99_m": float(np.percentile(d, 99)),
        "mean_m": float(d.mean()),
        "min_implied_decel_mps2": float(a_implied.min()),
        "pass": bool(d.max() + margin_m <= limit_m),   # worst case, not the mean
    }


def rule_of_three_upper(n_trials, failures=0):
    """Approximate 95% upper bound on failure probability with zero failures."""
    if failures != 0:
        raise ValueError("Use an exact binomial (Clopper-Pearson) interval instead.")
    return 3.0 / n_trials
```

The pass decision uses the maximum observed value. Limits and margins must come from the safety analysis and applicable standards, and never from an example.

### Common Pitfalls

| Pitfall | Consequence | Prevention |
| --- | --- | --- |
| No predefined pass/fail criteria | Selective interpretation, disputes | Fix criteria and analysis method before testing |
| Averages used for safety claims | Tail failures hidden | Evaluate worst case and high percentiles |
| Inadequate ground truth | Results dominated by measurement error | Use a reference substantially more accurate than the tolerance |
| Software changes mid-campaign | Results not attributable to one version | Configuration freeze and change control |
| Unrecorded conditions | Failures cannot be explained or reproduced | Log environment and configuration metadata |
| Only fair-weather testing | Hidden environmental failures | Cover the full operating envelope and shift cycle |
| Too few trials | Wide uncertainty, false confidence | Plan sample sizes and report confidence intervals |
| Test staff over-assisting | Interventions not counted, inflated results | Define and log every intervention strictly |
| Skipping simulation and HIL gates | Field time wasted on preventable defects and greater risk | Enforce entry criteria |
| Ignoring nuisance stops | Unusable robot despite being safe | Track false-positive stops as a first-class metric |
| Insufficient safety controls for test | Injury or damage | Test-specific risk assessment, e-stop holder, access control |
| Findings not fed back | Repeated failures | Convert to regression scenarios, update models |
| Human factors overlooked | Poor acceptance, misuse | Include operators and pedestrians early |
| Data loss or poor indexing | Weak audit trail | Automated upload, integrity checks, retention policy |

### Diagram: Field Testing Progression

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" width="700" height="380" font-family="sans-serif" font-size="12">
<title>Field testing progression (svg_diagram)</title>
<rect x="0" y="0" width="700" height="380" fill="#ffffff" stroke="#cccccc" />
<text x="350" y="24" text-anchor="middle" font-weight="bold">Field Testing Progression (svg_diagram)</text>
<rect x="30" y="280" width="140" height="70" fill="#e8f1fa" stroke="#1f77b4" />
<text x="100" y="305" text-anchor="middle" font-weight="bold">Controlled Area</text>
<text x="100" y="323" text-anchor="middle">Safety functions</text>
<text x="100" y="339" text-anchor="middle">Repeatable trials</text>
<rect x="160" y="220" width="140" height="70" fill="#eaf6ea" stroke="#2ca02c" />
<text x="230" y="245" text-anchor="middle" font-weight="bold">Site Acceptance</text>
<text x="230" y="263" text-anchor="middle">Integration checks</text>
<text x="230" y="279" text-anchor="middle">Acceptance criteria</text>
<rect x="290" y="160" width="140" height="70" fill="#fff4e5" stroke="#ff7f0e" />
<text x="360" y="185" text-anchor="middle" font-weight="bold">Supervised Pilot</text>
<text x="360" y="203" text-anchor="middle">Real workloads</text>
<text x="360" y="219" text-anchor="middle">Intervention logging</text>
<rect x="420" y="100" width="140" height="70" fill="#f3e8fa" stroke="#9467bd" />
<text x="490" y="125" text-anchor="middle" font-weight="bold">Graduated Release</text>
<text x="490" y="143" text-anchor="middle">Scale in gated steps</text>
<text x="490" y="159" text-anchor="middle">Rollback criteria</text>
<rect x="550" y="40" width="130" height="70" fill="#fdeaea" stroke="#d62728" />
<text x="615" y="65" text-anchor="middle" font-weight="bold">Production</text>
<text x="615" y="83" text-anchor="middle">Monitoring and</text>
<text x="615" y="99" text-anchor="middle">continuous validation</text>
<text x="350" y="372" text-anchor="middle">Realism and exposure increase left to right; each step is gated by exit criteria</text>
</svg>

### Key Points

- Field testing is the final, most realistic validation tier, and it is planned as part of a layered strategy after simulation and HIL, since it is costly, hard to repeat, and limited in coverage.
- Progress through gated stages: controlled area, site acceptance, supervised pilot, graduated release, with predefined exit criteria and rollback conditions.
- Perform a test-specific risk assessment, control access, hold an e-stop at all times during risky trials, and use standardized targets rather than people for detection and stopping tests.
- Measure safety functions on the real platform with reference instrumentation, and judge them by worst-case values rather than averages.
- Use ground-truth systems substantially more accurate than the tolerance under test, with synchronized time bases and complete metadata.
- Predefine pass/fail criteria, randomize and vary conditions, and report results with confidence intervals. Zero observed failures is not zero risk.
- Classify events consistently, perform root-cause analysis, and track findings to closure.
- Feed field data back into simulation: correlate models, document the validated envelope, and convert field failures into regression scenarios.
- Standards, required test procedures, and acceptance of evidence vary by product, market, and assessing body, so verify against the applicable documents.

### Conclusion

Field testing confirms that an AMR performs safely and reliably in the conditions it will actually face. Its value comes from method: staged progression with explicit gates, requirements-linked test cases, test-specific safety controls, accurate instrumentation, statistically honest analysis, and disciplined feedback into models and regression suites. Because field time is expensive and coverage is inherently limited, it works best when simulation and hardware-in-the-loop testing have already removed most defects, leaving field trials to measure safety functions, correlate models with reality, expose environmental and human-factor issues, and demonstrate readiness for operation. Specific procedures, thresholds, and evidence requirements depend on the product, site, and applicable standards, and should be confirmed against current documentation and with the responsible safety and compliance authorities.

### Related Topics

- Safety-function verification and stopping-distance measurement per ISO 3691-4
- Localization ground truth with total stations, motion capture, and RTK-GNSS
- Reliability demonstration and MTBF estimation for mobile robots
- Statistical confidence methods (Clopper-Pearson, Wilson, sequential testing)
- Human-robot interaction studies and pedestrian interaction testing
- Wi-Fi and 5G site surveys for AMR deployments
- Root-cause analysis methods (fault tree analysis, 5 whys)
- Model correlation and system identification from field data
- Pilot program design and graduated-release governance
- Rosbag and MCAP data pipelines for field logging and replay