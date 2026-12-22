## Acceptance Criteria for Physical Tasks


### Overview

An **acceptance criterion** is a measurable, unambiguous condition that a delivered capability must satisfy before a stakeholder accepts it as done. For software-only features, criteria are usually evaluated on deterministic inputs and outputs. For **physical tasks** (picking, placing, welding, transporting, inspecting, screwing, palletizing, docking), the outcome is a change in the physical world, produced through noisy sensing, imperfect actuation, and an environment that varies from run to run. Acceptance criteria therefore must be **statistical**, **conditioned on an operating envelope**, and **tied to a defined measurement method**.

A physical-task criterion answers five questions:

1. **What outcome** is required (a state of the world, not an internal software state)?
2. **How well** (tolerance, accuracy, quality threshold)?
3. **How often** (success rate, with a confidence level and sample size)?
4. **How fast and how efficiently** (cycle time, throughput, energy)?
5. **Under which conditions** (payload, object variety, lighting, floor, temperature, human presence), and measured **by what method**?

**Key Points**

- Accept on observable physical outcomes, measured by an independent method, not on the controller reporting success.
- Every numeric threshold needs a measurement method, a sample size, and a statistical interpretation.
- Criteria are valid only inside a stated Operational Design Domain (ODD), the set of conditions the system is specified to work in.
- Safety criteria are pass/fail gates that are evaluated separately from performance criteria and are never traded off against throughput.
- Acceptance is staged: simulation, Factory Acceptance Test (FAT), then Site Acceptance Test (SAT), each with a defined scope.

### Why Physical Tasks Need Different Criteria

| Aspect | Software-Only Feature | Physical Task |
| --- | --- | --- |
| Outcome | Return value or data state | Change in the physical world |
| Repeatability | Deterministic for identical input | Varies with noise, wear, and environment |
| Pass/fail | Usually single-run boolean | Distribution over many trials |
| Ground truth | Available in code | Requires external measurement (metrology, vision, scales) |
| Failure consequence | Data errors | Damage, injury, scrap, downtime |
| Reset cost | Near zero | Time, labor, consumables, possible hardware wear |
| Environment | Controlled by the test harness | Only partly controllable |

Consequences for specification:

- A single successful run proves very little. Criteria must state the number of trials.
- The system's own telemetry can be wrong (for example, a gripper reports "closed on object" while the object has slipped). Independent verification is needed.
- Test duration and cost are real constraints, so sample size planning is part of the requirement.

### Anatomy of a Well-Formed Acceptance Criterion

A robust criterion has the following fields:

| Field | Description | Example (values illustrative) |
| --- | --- | --- |
| Identifier | Unique, traceable ID | AC-PICK-012 |
| Task / capability | The behavior under acceptance | Bin picking of parts P1–P5 |
| Outcome measure | Observable quantity | Part seated in fixture within tolerance |
| Threshold | Numeric limit with units | Position error ≤ 0.5 mm, orientation error ≤ 1.0° |
| Statistical clause | Rate, confidence, sample size | ≥ 99.0% success, 95% lower confidence bound, over ≥ 300 trials |
| Conditions (ODD) | Environment and input variation | Parts in random pose, 300–1000 lux, 15–30 °C |
| Measurement method | Instrument and procedure | CMM measurement after each trial, or calibrated vision station with known uncertainty |
| Test protocol | Reference to procedure | Test procedure TP-PICK-03 |
| Exclusions | Explicitly out-of-scope conditions | Transparent parts, parts stacked more than 3 deep |
| Verification method | Test, Analysis, Inspection, Demonstration | Test |
| Traceability | Linked need and hazards | STK-07, HAZ-11 |

#### Template

```text
Given   <ODD conditions and initial world state>
When    <task is commanded with specified parameters>
Then    <observable physical outcome> within <tolerance>
        in at least <rate> of <N> trials, with <confidence> confidence,
        as measured by <instrument and procedure>.
```

#### Example: Applying the Template

```text
Given   a pallet of 24 mixed-size cartons (0.5–15 kg) in the pick zone,
        ambient lighting 300–1000 lux, floor level within 5 mm
When    the palletizing cell executes order O with a 24-carton mixed pattern
Then    every carton is placed within ±10 mm and ±2° of its target pose,
        the completed pallet shows no crushed or dropped cartons,
        in at least 98% of pallets, with 95% lower confidence bound,
        over at least 50 consecutive pallets,
        as measured by an overhead 3D scanner (measurement uncertainty ≤ 2 mm)
        plus visual inspection by a trained operator.
```

### Categories of Acceptance Criteria for Physical Tasks

```mermaid
flowchart TD
    A[Acceptance Criteria for a Physical Task] --> B[Functional Outcome]
    A --> C[Performance]
    A --> D[Reliability and Robustness]
    A --> E[Safety]
    A --> F[Quality and Product Integrity]
    A --> G[Operational and Human Factors]
    A --> H[Data and Traceability]
    B --> B1[Task completion, pose accuracy, state achieved]
    C --> C1[Cycle time, throughput, energy, latency]
    D --> D1[Success rate, MTBF, recovery, ODD variation]
    E --> E1[Speed and force limits, stop times, safeguarding]
    F --> F1[Defects, damage, contamination, process quality]
    G --> G1[Operator effort, changeover, maintainability]
    H --> H1[Logs, calibration records, audit trail]
```

#### 1. Functional Outcome Criteria

State the physical end-state of the world.

- **Pose accuracy:** final object or tool pose within tolerance (position and orientation).
- **Grasp success:** object held with no slip for a defined hold duration and acceleration profile.
- **Placement success:** object seated, aligned, or inserted with specified depth and force limits.
- **Coverage or completeness:** every required location visited, every fastener tightened, every weld seam completed.
- **State change:** door closed, valve turned, package labeled.

#### 2. Performance Criteria

- **Cycle time:** measured from a defined start event to a defined end event, reported as a percentile (for example, 95th percentile ≤ 8.0 s), not just an average.
- **Throughput:** units per hour over a sustained interval, including handling of recoverable faults.
- **Energy:** energy per cycle or per distance.
- **Latency:** detection-to-action time for reactive behaviors.
- **Path or motion quality:** smoothness, jerk limits, overshoot.

#### 3. Reliability and Robustness Criteria

- **Success rate** with a confidence bound.
- **Mean cycles between failures** or **mean time between interventions** (MTBI).
- **Recovery:** percentage of faults recovered automatically within a time bound.
- **Robustness to variation:** behavior across the ODD range (object variety, lighting, floor friction, payload).
- **Endurance:** performance maintained over a long soak test (for example, 8 continuous hours), with no drift beyond tolerance.

#### 4. Safety Criteria

Safety criteria are derived from hazard analysis and applicable standards, and they are **gates**: failing one blocks acceptance regardless of performance.

- Maximum speed, force, pressure, or power near people (collaborative operation limits per the applicable standard, such as ISO/TS 15066 or its current successor text).
- Stopping time and stopping distance at maximum speed and payload.
- Protective-stop and emergency-stop response times.
- Safeguarding behavior (light curtain or scanner trigger causes the specified reaction).
- Minimum separation distance and speed and separation monitoring parameters.
- Safe behavior on fault injection (sensor loss, communication loss, power dip).

Applicable standards depend on the product and jurisdiction (for example ISO 10218, ISO 13849-1, IEC 62061, ISO 3691-4, ANSI/RIA R15.06). Confirm current editions and applicability.

#### 5. Quality and Product Integrity Criteria

- Defect rate per unit (scratches, dents, misplacements).
- Damage rate to handled goods.
- Process quality metrics, such as weld penetration, torque within range, sealant bead width.
- Cleanliness or contamination limits where relevant.

#### 6. Operational and Human Factors Criteria

- Changeover time between product types.
- Time to teach or configure a new part.
- Operator interventions per shift.
- Maintenance access and tool-free service intervals.
- Usability: a trained operator can recover from named faults within a time bound.

#### 7. Data and Traceability Criteria

- Logs include timestamps, task IDs, outcome codes, and sensor snapshots at failures.
- Calibration status is recorded and verifiable.
- Test evidence is reproducible and archived.

### Tolerances and Measurement

#### Tolerance Specification

For a pose, specify tolerances explicitly with reference frames:

- Position: $\lVert \mathbf{p}_{actual} - \mathbf{p}_{target} \rVert \le \epsilon_p$ (in a named frame).
- Orientation: the geodesic angle between rotations $\theta = \arccos\!\left(\tfrac{\operatorname{tr}(R_{target}^{T}R_{actual}) - 1}{2}\right) \le \epsilon_\theta$.

Different tolerances per axis are common (for example, tight in the insertion direction and looser laterally). Say so explicitly.

#### Accuracy vs Repeatability

- **Accuracy:** closeness to the true target.
- **Repeatability:** closeness of repeated results to each other.

A robot can be highly repeatable yet inaccurate after a calibration error. Acceptance criteria should state which is required, since they are verified differently (repeatability against a mean position, accuracy against a reference). Industrial robot performance testing conventions are defined in standards such as ISO 9283 (verify the current edition).

#### Measurement System Adequacy

The measuring instrument must be substantially better than the tolerance it verifies. A widely used rule of thumb is a test uncertainty ratio (TUR) of about 4:1 or better:

$$\text{TUR} = \frac{\text{tolerance band}}{\text{measurement uncertainty}} \ge 4$$

[Inference] The 4:1 ratio is a common guideline rather than a universal requirement. Use the ratio your quality system or the applicable standard mandates. When the ratio cannot be met, the acceptance limit should be tightened by the measurement uncertainty (a guard band) so that a measured pass is a real pass.

Also define:

- Calibration status and traceability of the instrument.
- Measurement points, frames, and timing (for example, measure 2 s after release to allow settling).
- Who performs the measurement and whether the tester is independent of the developer.

### Statistical Acceptance

Because physical outcomes vary, "it worked in the demo" is not acceptance. Define success rates with confidence.

#### Binomial Success Rate with a Lower Confidence Bound

For $n$ independent trials with $s$ successes, the observed rate is $\hat p = s/n$. The one-sided exact (Clopper–Pearson) lower confidence bound $p_L$ at confidence $1-\alpha$ is the value satisfying:

$$\sum_{k=s}^{n} \binom{n}{k}\, p_L^{\,k} (1-p_L)^{n-k} = \alpha$$

Acceptance rule: accept if $p_L \ge p_{req}$.

#### Zero-Failure Demonstration (Rule of Three and Generalization)

If a test of $n$ independent trials shows **zero failures**, the one-sided lower bound at confidence $C$ on the success probability satisfies $p^n = 1 - C$, so the number of failure-free trials needed to demonstrate success probability $p$ at confidence $C$ is:

$$n = \frac{\ln(1-C)}{\ln(p)}$$

| Required success rate | Confidence 90% | Confidence 95% | Confidence 99% |
| --- | --- | --- | --- |
| 90% | 22 | 29 | 44 |
| 95% | 45 | 59 | 90 |
| 99% | 230 | 299 | 459 |
| 99.9% | 2302 | 2995 | 4603 |

(Values are rounded up from the formula and assume independent, identically distributed trials within the stated ODD.)

Each additional observed failure raises the required number of trials, so plan the test size with an allowance for failures, or use a sequential test plan.

#### Independence and Representativeness

The statistics are valid only if trials are representative and reasonably independent. Sources of hidden dependence: the same object presented repeatedly, warm-up effects, operator learning, and consecutive trials on a slowly drifting calibration. Randomize object pose, order, and conditions, and stratify samples across the ODD.

#### Continuous Metrics

For measurements such as cycle time or position error, specify percentiles or capability indices instead of only means:

- Percentile: "95th percentile cycle time ≤ 8.0 s over ≥ 200 cycles."
- Process capability: for a two-sided tolerance with limits $LSL$ and $USL$,

$$C_{pk} = \min\!\left(\frac{USL-\mu}{3\sigma},\ \frac{\mu-LSL}{3\sigma}\right)$$

A commonly used target is $C_{pk} \ge 1.33$ (or higher for critical characteristics), where $\mu$ and $\sigma$ are estimated from sufficient samples of a stable process. [Inference] The appropriate target depends on the customer, industry, and criticality of the characteristic.

### Defining the Operating Envelope

Acceptance holds only inside the ODD. Specify it as a table of variation dimensions with ranges:

| Dimension | Range Tested | Notes |
| --- | --- | --- |
| Object mass | 0.1–15 kg | Include boundary values |
| Object variety | 5 SKU families | Include worst-case (glossy, deformable) |
| Illumination | 200–1200 lux | Include glare or backlighting cases |
| Floor condition | Dry concrete, dusty | Wet excluded |
| Temperature | 10–35 °C | Include cold-start |
| Human presence | None / intermittent | Collaborative mode only when safety criteria are met |
| Network | Nominal / 5% packet loss | Fault injection |

Guidelines:

- **Test at the edges as well as the center.** Boundaries and corner combinations reveal most failures.
- **Use combinatorial or stratified sampling** if full factorial coverage is too costly.
- **State exclusions** so that out-of-ODD failures are not counted against the system (and so users know the limits).
- **Define ODD-exit behavior:** the system should detect out-of-envelope conditions and degrade safely.

### Independent Verification of Outcomes

The controller's "success" flag is not evidence of a physical result. Options for independent ground truth:

| Method | Suitable For | Considerations |
| --- | --- | --- |
| Coordinate measuring machine (CMM) | Part dimensions, final poses | Accurate but slow, offline |
| Laser tracker / motion capture | Robot pose accuracy, path following | Requires setup and line of sight |
| Calibrated vision station | In-line pose or presence checks | Must be independent of the system's own perception |
| Load cell / scale | Payload weight, pick verification | Accounts for dynamics and settling |
| Force-torque or pressure film | Contact force, clamping, safety force limits | Certified force-measurement device for collaborative tests |
| Torque wrench audit | Fastening | Sample-based |
| Manual inspection with checklist | Cosmetic quality, gross errors | Define pass/fail images and inspector training |
| Video recording | Post-hoc review, dispute resolution | Sync with logs |

Avoid circularity: if the same camera and algorithm both control the robot and judge success, an error in that pipeline is invisible.

### Failure Classification and Scoring

Define upfront what counts as a failure, since disputes over classification derail acceptance.

| Class | Definition | Counts Toward Success Rate? |
| --- | --- | --- |
| Task failure | Outcome not achieved or out of tolerance | Yes |
| Recovered fault | Fault occurred and system recovered automatically within limits | Reported separately; counts as success if outcome and time criteria are still met |
| Intervention | Human had to touch or reset the system | Yes, as a failure (and counted for MTBI) |
| Out-of-ODD event | Condition outside specified envelope | Excluded, but logged |
| Test-setup error | Fixture, instrument, or operator error | Excluded only with documented root cause |
| Safety event | Any breach of a safety criterion | Immediate fail of the acceptance gate |

Record every trial, including excluded ones, with reason codes. Pre-agree the rules to avoid selective exclusion.

### Staged Acceptance

```mermaid
flowchart LR
    A[Requirements and Criteria Baseline] --> B[Simulation Acceptance]
    B --> C[Component and Subsystem Verification]
    C --> D[Factory Acceptance Test - FAT]
    D --> E[Installation and Commissioning]
    E --> F[Site Acceptance Test - SAT]
    F --> G[Ramp-up / Production Trial]
    G --> H[Final Acceptance and Handover]
    D -->|Deficiencies| C
    F -->|Deficiencies| E
```

| Stage | Purpose | Typical Evidence |
| --- | --- | --- |
| Simulation acceptance | Broad ODD coverage, fault injection, regression at low cost | Scenario reports, coverage metrics; realism (sim-to-real gap) must be argued |
| Subsystem verification | Gripper force, sensor accuracy, calibration, safety functions | Instrument readings, safety function validation |
| FAT | Verify full system at the supplier under controlled conditions | Signed test protocol, logs, measurements |
| SAT | Verify on the customer site with real products, layout, and infrastructure | Signed protocol, site-specific ODD results |
| Ramp-up / production trial | Sustained real operation, discovering rare failures | Long-run metrics, MTBI, OEE |
| Final acceptance | Contractual completion | Punch list closed, documentation delivered |

[Inference] Simulation evidence is generally accepted as a supplement to physical testing for coverage, but not as a replacement for physical safety validation.

### Acceptance Test Protocol Design

A protocol makes the criteria executable and repeatable.

1. **Purpose and scope:** the criteria under test and the ODD.
2. **Configuration baseline:** software version, parameters, hardware serial numbers, calibration date.
3. **Setup and pre-conditions:** fixtures, objects, environment, warm-up.
4. **Procedure:** numbered steps, trial randomization plan, reset steps.
5. **Sample plan:** number of trials, stratification, stopping rules.
6. **Measurement plan:** instruments, points, timing, recorders.
7. **Pass/fail rules:** thresholds, failure classification, decision statistics.
8. **Fault-injection cases:** what is injected and the expected reaction.
9. **Roles:** operator, independent observer, customer witness.
10. **Records:** data format, storage, signatures.
11. **Deviation handling:** what to do if the test is interrupted or a setup problem occurs.

**Freeze the configuration** before the run. If software or parameters change, decide which tests must be repeated (regression impact analysis).

### Practical Example: Statistical Acceptance Evaluator

The following Python script computes the exact one-sided lower confidence bound for a success rate, the zero-failure sample size, and a simple acceptance decision. It uses only the standard library, computing the bound by bisection on the binomial tail.

```python
import math


def binom_tail_ge(n, s, p):
    """P(X >= s) for X ~ Binomial(n, p)."""
    if s <= 0:
        return 1.0
    total = 0.0
    for k in range(s, n + 1):
        total += math.comb(n, k) * (p ** k) * ((1 - p) ** (n - k))
    return total


def lower_bound(n, s, confidence=0.95):
    """Exact (Clopper-Pearson) one-sided lower bound on success probability."""
    alpha = 1.0 - confidence
    if s == 0:
        return 0.0
    lo, hi = 0.0, 1.0
    for _ in range(100):
        mid = (lo + hi) / 2
        if binom_tail_ge(n, s, mid) < alpha:
            lo = mid
        else:
            hi = mid
    return (lo + hi) / 2


def zero_failure_trials(p_required, confidence):
    return math.ceil(math.log(1 - confidence) / math.log(p_required))


def decide(n, s, p_required, confidence=0.95):
    p_hat = s / n
    p_low = lower_bound(n, s, confidence)
    verdict = "ACCEPT" if p_low >= p_required else "NOT DEMONSTRATED"
    return p_hat, p_low, verdict


print("Trials needed, zero failures, 99% at 95% conf:",
      zero_failure_trials(0.99, 0.95))

for n, s in [(300, 300), (300, 297), (500, 495)]:
    p_hat, p_low, verdict = decide(n, s, p_required=0.98, confidence=0.95)
    print(f"n={n:4d} s={s:4d} observed={p_hat:.4f} "
          f"lower95={p_low:.4f} -> {verdict}")
```

**Output**

```text
Trials needed, zero failures, 99% at 95% conf: 299
n= 300 s= 300 observed=1.0000 lower95=0.9900 -> ACCEPT
n= 300 s= 297 observed=0.9900 lower95=0.9764 -> NOT DEMONSTRATED
n= 500 s= 495 observed=0.9900 lower95=0.9788 -> NOT DEMONSTRATED
```

The output values are computed approximately and may differ slightly in the last digit depending on numerical precision. The example shows a key point: an observed rate of 99% does not demonstrate a 98% requirement at 95% confidence with 300 or 500 trials, because the lower bound is what counts. A requirement of "98% at 95% confidence" needs either more trials or fewer failures.

### Practical Example: Pose Tolerance Check

This script verifies logged final poses against position and orientation tolerances, using the rotation geodesic angle.

```python
import numpy as np


def rot_z(deg):
    a = np.radians(deg)
    return np.array([[np.cos(a), -np.sin(a), 0],
                     [np.sin(a),  np.cos(a), 0],
                     [0,          0,         1]])


def geodesic_deg(R_target, R_actual):
    cos_theta = (np.trace(R_target.T @ R_actual) - 1.0) / 2.0
    cos_theta = np.clip(cos_theta, -1.0, 1.0)
    return float(np.degrees(np.arccos(cos_theta)))


def check_trial(p_t, R_t, p_a, R_a, pos_tol_mm, ang_tol_deg):
    pos_err = float(np.linalg.norm(p_a - p_t))
    ang_err = geodesic_deg(R_t, R_a)
    ok = pos_err <= pos_tol_mm and ang_err <= ang_tol_deg
    return pos_err, ang_err, ok


target_p = np.array([500.0, 200.0, 50.0])   # mm, in the fixture frame
target_R = rot_z(0.0)

trials = [
    (np.array([500.2, 199.9, 50.1]), rot_z(0.4)),
    (np.array([500.4, 200.3, 49.8]), rot_z(0.9)),
    (np.array([501.1, 200.0, 50.0]), rot_z(0.3)),   # position out of tolerance
    (np.array([499.9, 200.1, 50.0]), rot_z(1.6)),   # orientation out of tolerance
]

passed = 0
for i, (p, R) in enumerate(trials, 1):
    pe, ae, ok = check_trial(target_p, target_R, p, R,
                             pos_tol_mm=0.5, ang_tol_deg=1.0)
    passed += ok
    print(f"trial {i}: pos_err={pe:.2f} mm, ang_err={ae:.2f} deg, "
          f"{'PASS' if ok else 'FAIL'}")

print(f"{passed}/{len(trials)} within tolerance")
```

**Output**

```text
trial 1: pos_err=0.24 mm, ang_err=0.40 deg, PASS
trial 2: pos_err=0.54 mm, ang_err=0.90 deg, FAIL
trial 3: pos_err=1.10 mm, ang_err=0.30 deg, FAIL
trial 4: pos_err=0.14 mm, ang_err=1.60 deg, FAIL
1/4 pass
```

Trial 2 fails on position by a small margin (0.54 mm against 0.5 mm), which illustrates why measurement uncertainty and guard bands matter near the limit.

### Machine-Readable Acceptance Criterion

Storing criteria in structured form supports automated evaluation and traceability. The schema is illustrative, not a standard.

```yaml
acceptance_criteria:
  - id: AC-PICK-012
    version: 1.1.0
    task: bin_picking
    outcome: part_seated_in_fixture
    tolerances:
      position_mm: 0.5
      orientation_deg: 1.0
      frame: fixture_base
    statistics:
      metric: success_rate
      required: 0.99
      confidence: 0.95
      bound: lower_one_sided
      min_trials: 300
    conditions:
      lighting_lux: [300, 1000]
      temperature_c: [15, 30]
      part_families: [P1, P2, P3, P4, P5]
      pose: random
    exclusions:
      - transparent_parts
      - stack_depth_gt_3
    measurement:
      instrument: CMM
      uncertainty_mm: 0.05
      procedure: TP-PICK-03
    failure_rules:
      intervention_counts_as_failure: true
      recovered_fault_counts_as_success: true
    verification_method: test
    traces_to:
      needs: [STK-07]
      hazards: [HAZ-11]
```

### Integrating with Requirements Practices

#### Behavior-Style Criteria for Physical Tasks

Given/When/Then phrasing works for physical tasks if the Given clause captures the physical initial conditions and the Then clause captures measurable world state:

```gherkin
Scenario: Pallet placement accuracy under nominal ODD
  Given the palletizing cell is calibrated within the last 8 hours
  And a mixed pallet order of 24 cartons is loaded
  When the cell completes the order
  Then each carton is within 10 mm and 2 degrees of its target pose
  And no carton shows crush damage
  And the statistical clause AC-PAL-004 is met over 50 pallets
```

#### Definition of Done for Robotics Increments

A robotics team's definition of done for a physical-task increment usually extends the software one with:

- Passing simulation regression.
- Hardware-in-the-loop or bench test evidence.
- Safety function check on the current build.
- Calibration procedure documented and executed.
- Logged evidence archived with the software and hardware configuration.

#### Traceability

Maintain links between stakeholder need, requirement, acceptance criterion, test procedure, test evidence, and (for safety criteria) hazard and safety function. This lets a reviewer see, for any criterion, why it exists and how it was demonstrated.

### Common Pitfalls and Anti-Patterns

- **Demo-based acceptance:** a handful of successful runs accepted as proof.
- **No statistical clause:** "shall pick reliably" or "shall achieve 99% success" without trial count or confidence.
- **Self-graded success:** using the robot's own success flag as the measurement.
- **Inadequate measurement:** instrument uncertainty comparable to the tolerance.
- **Averages only:** hiding tail behavior in cycle time, force, or error.
- **Uncontrolled ODD:** testing only easy objects and ideal lighting, then generalizing.
- **Selective exclusion:** discarding failed trials after the fact without pre-agreed rules.
- **Mixing safety and performance:** allowing high throughput to compensate for a safety miss.
- **Ignoring wear and drift:** no long-run or post-maintenance verification.
- **Untracked configuration:** unable to tell which software, parameters, or calibration produced the evidence.
- **Ambiguous start and end events:** cycle time or success measured from undefined points.
- **Ignoring human factors:** criteria omit operator interaction, recovery, and changeover.

### Review Checklist

1. Does each criterion define a physical, observable outcome with units and tolerance?
2. Are reference frames and measurement points stated?
3. Is there a statistical clause (rate, confidence, sample size) for every probabilistic requirement?
4. Is the ODD defined, with edge cases and exclusions?
5. Is the measurement method independent, calibrated, and adequate for the tolerance?
6. Are failure classes, exclusions, and intervention rules defined before testing?
7. Are safety criteria separated as pass/fail gates and traced to hazards?
8. Are FAT, SAT, and simulation scopes clearly delineated?
9. Is the configuration frozen and recorded for the test?
10. Are criteria versioned, traceable, and linked to test procedures?

**Conclusion**

Acceptance criteria for physical tasks turn a stakeholder's expectation ("the robot should reliably put the part in the fixture") into a decision procedure: a defined outcome, a tolerance, a measurement method, a statistical demonstration, and a stated operating envelope. Because real hardware and environments vary, evidence must come from adequately sized, representative trials measured independently, and safety criteria must act as separate gates. Actual results depend on the specific hardware, environment, and test conditions, so criteria should be validated in the target setting and revisited when the ODD, configuration, or risk profile changes.

**Related Topics**

- Operational Design Domain (ODD) specification
- Measurement system analysis and metrology for robotics (ISO 9283 performance testing)
- Statistical test planning, sequential probability ratio tests, and reliability demonstration
- Factory and Site Acceptance Test planning
- Safety requirements and validation (ISO 10218, ISO/TS 15066, ISO 13849)
- Hazard analysis and traceability to acceptance gates
- Fault injection and robustness testing
- Simulation-based verification and sim-to-real gap analysis
- Process capability analysis (Cp, Cpk) for robotic processes
- Overall Equipment Effectiveness (OEE) and production ramp-up metrics
- Requirements traceability and configuration management for test evidence