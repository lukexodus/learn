## Capstone Project: End-to-End V&V of an Autonomous Robot


### Purpose and Scope

This capstone integrates the full Verification & Validation (V&V) lifecycle for an autonomous robot, from concept and hazard analysis through requirements, verification, validation, assurance case, release, and post-deployment monitoring. Verification confirms that work products conform to specified requirements ("built right"); validation confirms that the system satisfies stakeholder needs in its intended operating environment ("right thing built"). The capstone uses a single running system so that every artifact traces to the next.

**Running system:** an Autonomous Mobile Manipulator (AMM) that navigates an indoor warehouse, detects people and obstacles, picks totes from shelves, and delivers them to a packing station. The system has a mobile base, a 6-DoF arm with a gripper, a 2D safety lidar, a 3D camera, an ML-based perception module, a local planner, a redundant safety controller, and a fleet management interface.

The capstone covers:

- Project charter, deliverables, and grading rubric
- System definition, Operational Design Domain (ODD), and stakeholder needs
- Hazard analysis and risk-driven scoping
- Requirements with verification methods and acceptance criteria
- V&V plan and test architecture (unit, integration, simulation, hardware-in-the-loop, physical)
- Reference implementation of automated verification (property-based tests, fault injection, scenario campaigns)
- Simulation credibility and sim-to-real gap analysis
- Safety function validation and measurement
- Assurance case construction and review
- Release gating, change control, and operational monitoring
- Worked artifacts, milestones, and evaluation rubric

**Note:** Standards editions, regulatory expectations, and integrity-level schemes vary by jurisdiction and change over time; verify against current documents. All numeric values are illustrative placeholders to be set from your own risk assessment and applicable standards. Effort and effectiveness statements are [Inference] based on common practice, not measured benchmarks. Behavior of tools, simulators, and libraries may vary by version.

---

### Foundational Concepts

#### Key Terminology

| Term | Definition |
| --- | --- |
| **Operational Design Domain (ODD)** | The specified conditions (environment, speed, actors, infrastructure) under which the system is designed to operate |
| **Safety function** | A function whose failure increases risk (e.g., protective stop, speed and separation monitoring) |
| **Safe state** | A system condition in which the hazard is not present or is controlled (e.g., stopped with brakes engaged) |
| **Test oracle** | The mechanism that decides whether observed behavior is correct |
| **Traceability** | Linked relationships from needs to requirements, design, code, tests, and results |
| **Assurance case** | A structured argument, supported by evidence, that claims about the system hold |
| **Sim-to-real gap** | Difference between simulated and physical behavior that limits simulation evidence |
| **Runtime monitor** | An independent component that checks safety properties online and forces a safe response on violation |
| **Fault injection** | Deliberate introduction of faults to verify detection, containment, and recovery |
| **Verification methods (T/A/I/D)** | Test, Analysis, Inspection, Demonstration |

#### Capstone Learning Objectives

1. Derive verifiable requirements from hazards and stakeholder needs.
2. Select verification methods and environments by risk.
3. Build automated verification (unit, property-based, scenario, fault injection).
4. Establish simulation credibility and quantify sim-to-real gaps.
5. Validate safety functions physically and against the ODD.
6. Construct and defend an assurance case.
7. Define release gates, change triggers, and post-deployment monitoring.

---

### Capstone Workflow

```mermaid
flowchart TD
    A[Charter and Stakeholder Needs] --> B[ODD and Operating Modes]
    B --> C[Hazard Analysis and Risk Assessment]
    C --> D[Safety and Performance Requirements]
    D --> E[Architecture with Safety Monitor]
    E --> F[V and V Plan and Traceability]
    F --> G[Unit and Static Verification]
    G --> H[Integration and SIL Verification]
    H --> I[HIL and Fault Injection]
    I --> J[Physical Safety Function Validation]
    J --> K[Scenario Campaigns and Field Trials]
    K --> L[Assurance Case and Mock Review]
    L --> M{Release Gate Met?}
    M -- No --> N[Corrective Actions and Re-verification]
    N --> F
    M -- Yes --> O[Release and Operational Monitoring]
    O --> P[Change Control and Revalidation]
    P --> C
```

**Key Points**

- The process is iterative; findings at any stage can reopen hazard analysis and requirements.
- Each stage produces evidence that feeds a named claim in the assurance case.

---

### Phase 1: Charter, Needs, and ODD

#### Stakeholder Needs

Record needs separately from requirements so validation can test against needs.

| ID | Stakeholder | Need |
| --- | --- | --- |
| NEED-001 | Safety officer | No injury to people from robot motion |
| NEED-002 | Operator | Robot completes picks without frequent human intervention |
| NEED-003 | Maintenance technician | Safe servicing without unexpected motion |
| NEED-004 | Customer management | Throughput target met with acceptable availability |
| NEED-005 | IT/security | Only authorized updates and network access |
| NEED-006 | Assessor | Traceable evidence of conformity to applicable standards |

#### ODD Specification (Illustrative)

| Dimension | Specification |
| --- | --- |
| Environment | Indoor, flat concrete floor, slope below a stated limit |
| Lighting | Stated lux range; no direct sunlight through windows |
| Actors | Trained staff, visitors, manual forklifts, other AMMs |
| Speed | Base speed and arm tip speed limits stated per zone |
| Payload | Mass range and geometry classes of totes |
| Infrastructure | Marked zones, wireless coverage, automatic doors |
| Excluded | Outdoor use, wet floors, explosive atmospheres |

#### Operating Modes

| Mode | Principal Concern |
| --- | --- |
| Autonomous operation | Collision, pinch, payload drop |
| Teleoperation | Latency, operator error |
| Teach/commissioning | Reduced-speed motion near the person teaching |
| Maintenance/service | Energy isolation, unexpected motion |
| Fault recovery | Restart behavior, manual intervention |
| Charging/docking | Electrical hazards, dock collision |
| Degraded | Sensor loss, poor localization |
| Software update | Behavior during and after update |

**Key Point:** Incidents in robotic systems cluster in non-routine modes (maintenance, recovery, commissioning), so the capstone must analyze and test every mode explicitly, not just autonomous operation.

---

### Phase 2: Hazard Analysis and Risk-Driven Scoping

#### Techniques Applied

| Technique | Use in Capstone |
| --- | --- |
| Preliminary Hazard Analysis (PHA) | Initial hazard list from concept |
| ISO 12100-style task-based risk assessment | Per-task, per-mode hazard identification |
| FMEA | Component failure effects (drives, brakes, sensors, safety controller) |
| Fault Tree Analysis (FTA) | Top event: robot contacts a person |
| STPA | Unsafe control actions and flawed feedback in the control structure |
| SOTIF-style analysis | Hazards from perception performance limitations |

#### Hazard Register (Excerpt)

| ID | Hazard | Mode | Severity | Notes |
| --- | --- | --- | --- | --- |
| HAZ-001 | Base collides with a person | Autonomous | Severe | Depends on detection and stopping distance |
| HAZ-002 | Arm pinches or crushes a person | Autonomous, teach | Severe | Depends on speed and force limits |
| HAZ-003 | Payload drops on a person | Autonomous | Serious | Depends on grasp verification |
| HAZ-004 | Unexpected restart after a stop | Fault recovery | Severe | Depends on restart interlock |
| HAZ-005 | Motion during servicing | Maintenance | Severe | Depends on energy isolation |
| HAZ-006 | Missed detection of a person | Autonomous | Severe | Depends on perception limits |
| HAZ-007 | Emergency stop failure | All | Severe | Depends on dual-channel logic |
| HAZ-008 | Unsafe behavior after update | Update | Serious | Depends on change control |

#### Fault Tree for the Top Event

```mermaid
flowchart TD
    TOP[Robot contacts a person]
    TOP --> G1{AND}
    G1 --> A[Person within robot reach or path]
    G1 --> B[Protective response fails or is late]

    B --> B1{OR}
    B1 --> B2[Person not detected]
    B1 --> B3[Detected but stop distance exceeds separation]
    B1 --> B4[Safety controller fails to command stop]
    B1 --> B5[Stop commanded but brakes or drives fail]

    B2 --> B2a[Occlusion or low reflectivity]
    B2 --> B2b[Sensor dropout not detected]
    B2 --> B2c[ML perception miss]
    B3 --> B3a[Payload heavier than assumed]
    B3 --> B3b[Floor friction lower than assumed]
    B3 --> B3c[Latency exceeds assumption]
```

**Reading the tree:** Both branches of the AND gate must occur. Design controls reduce the probability of person-in-path (zones, speed limits) and of protective response failure (redundant sensing, safety monitor, verified stopping performance).

#### Risk Estimation and Scoping

Where a quantitative approach is used, risk is commonly framed as:

$$R = S \times P$$

with $P$ often decomposed into exposure, hazardous event occurrence, and possibility of avoidance. **Caveat:** Numeric products are meaningful only with calibrated scales. Many standards use categorical graphs leading to a required Performance Level or Safety Integrity Level; use the scheme mandated by the applicable standard.

| Component | Consequence | Defect Likelihood | V&V Rigor |
| --- | --- | --- | --- |
| Safety controller and monitor | Very high | Medium | Deep: requirements tests, structural coverage, fault injection, independent review |
| Base motion and braking | High | Medium | Deep: HIL, timing analysis, physical tests |
| ML perception | High | High | Deep: scenario and data validation, runtime monitor |
| Local planner | High | High | Deep: property-based tests, simulation campaigns |
| Arm controller | High | Medium | Deep: HIL, force and speed verification |
| Fleet interface | Medium | Medium | Moderate |
| Telemetry and logging | Low | Low | Light |

---

### Phase 3: Requirements and Traceability

#### Requirement Quality Rules

Each requirement must be unambiguous, measurable, feasible, atomic, traceable, and allocated, with a verification method and acceptance criterion.

| Weak | Strong |
| --- | --- |
| "The robot shall stop quickly." | "From a commanded protective stop at maximum speed and maximum payload, the base shall stop within $d_{\max}$." |
| "The robot shall be safe near people." | "When a person is detected within the protective separation distance, base speed shall be zero before contact." |
| "The system shall handle sensor failure." | "On loss of the primary safety lidar for longer than $t_{\text{det}}$, the system shall enter SAFE_STOP." |

#### Requirements Register (Excerpt)

| ID | Requirement | Source | Level | Method | Acceptance Criterion |
| --- | --- | --- | --- | --- | --- |
| SAF-001 | Base stops within $d_{\max}$ from protective stop at max speed and payload | HAZ-001 | System | Test + Analysis | All trials plus measurement uncertainty $\le d_{\max}$ |
| SAF-002 | Safety controller detects e-stop channel discrepancy within $t_d$ | HAZ-007 | Subsystem | Test (fault injection) | Discrepancy detected within $t_d$; safe state entered |
| SAF-003 | Arm motion disabled while lockout input is asserted, from any command source | HAZ-005 | System | Test + Inspection | No motion under any command |
| SAF-004 | On safety lidar loss longer than $t_{\text{det}}$, enter SAFE_STOP | HAZ-006 | Subsystem | Test (fault injection) | Safe state within reaction time |
| SAF-005 | Restart after protective stop requires deliberate local reset; reset rejected while a guard-equivalent input is open | HAZ-004 | System | Test (sequence abuse) | Reset rejected from all sources |
| SAF-006 | Arm tip speed near people limited to a stated value | HAZ-002 | Subsystem | Test + Analysis | Measured speed within limit |
| SAF-007 | Grasp verification precedes lift; loss of grasp triggers controlled lowering | HAZ-003 | Subsystem | Test | Payload retained or safely lowered |
| PER-001 | Person detection at required range under ODD lighting | HAZ-006 | Subsystem | Scenario test | Detection rate and latency meet thresholds |
| SEC-001 | Only signed software images are installed | NEED-005 | System | Test + Inspection | Unsigned image rejected |
| UPD-001 | Update rolls back on failed self-test | HAZ-008 | System | Test | Rollback within stated time |

Symbols such as $d_{\max}$, $t_d$, and $t_{\text{det}}$ are placeholders to be set from the risk assessment and standards.

#### Negative Requirements

- "Arm motion shall not be enabled while the maintenance lockout input is asserted."
- "Restart shall not occur after a protective stop without a deliberate reset."
- "A safety input shall not be forced or muted in operational configuration."

#### Stopping Distance Analysis

$$d_{\text{stop}} = v\,(t_{\text{react}} + t_{\text{sys}}) + \frac{v^2}{2a_{\text{dec}}}$$

where $v$ is initial speed, $t_{\text{react}}$ is detection and decision latency, $t_{\text{sys}}$ is actuation and communication delay, and $a_{\text{dec}}$ is guaranteed deceleration under worst-case payload and floor conditions. The plan should require **measured** values of these parameters on the real platform, plus a margin. [Inference] Analysis alone is rarely accepted as the final basis for a stopping-distance claim; physical measurement typically corroborates it.

#### Automated Traceability Check

```python
import pandas as pd

reqs  = pd.read_csv("requirements.csv")   # req_id, text, criticality, method
tests = pd.read_csv("test_cases.csv")     # test_id, req_id, last_status, asserts_requirement

agg = tests.groupby("req_id").agg(
    n_tests=("test_id", "count"),
    n_pass=("last_status", lambda s: (s == "pass").sum()),
    n_valid=("asserts_requirement", "sum"),
).reset_index()

cov = reqs.merge(agg, on="req_id", how="left").fillna(
    {"n_tests": 0, "n_pass": 0, "n_valid": 0}
)

gaps = cov[(cov.criticality >= 4) & ((cov.n_tests == 0) | (cov.n_valid == 0))]
print(f"Total requirements: {len(cov)}")
print(f"Critical requirements with no meaningful test: {len(gaps)}")
print(gaps[["req_id", "text"]].to_string(index=False))
```

The `asserts_requirement` column is populated by test review, because a linked test that does not assert the requirement is not evidence.

---

### Phase 4: Architecture for Verifiability

#### Safety Architecture

```mermaid
flowchart LR
    subgraph Sensing
        L[Safety Lidar]
        C[3D Camera]
        E[Encoders and IMU]
    end
    subgraph Autonomy[Non-Safety-Rated Autonomy Stack]
        P[ML Perception]
        LO[Localization]
        PL[Local Planner]
        MC[Motion Commands]
    end
    subgraph Safety[Safety-Rated Layer]
        SM[Runtime Safety Monitor]
        SC[Dual-Channel Safety Controller]
        STO[Safe Torque Off and Brakes]
    end
    L --> SM
    L --> P
    C --> P
    E --> LO
    P --> PL
    LO --> PL
    PL --> MC
    MC --> SM
    SM -->|allowed command or stop| SC
    SC --> STO
    ES[E-Stop Chain] --> SC
    LK[Lockout Input] --> SC
```

**Design principles that ease V&V**

1. **Separate safety from autonomy**: a small, deterministic safety layer constrains the complex, hard-to-verify autonomy stack, regardless of perception confidence.
2. **Diverse sensing for safety**: the safety monitor uses a safety-rated sensor path independent of ML perception.
3. **Explicit safe states**: every fault maps to a defined safe state.
4. **Observability**: structured, timestamped logs and record/replay to support diagnosis and regression.
5. **Deterministic interfaces**: clear message contracts and timing budgets to enable contract testing and timing analysis.

---

### Phase 5: V&V Plan and Test Strategy

#### Test Levels

| Level | Goal | Environment | Evidence |
| --- | --- | --- | --- |
| Unit and static analysis | Module correctness, standard compliance | CI | Test results, coverage, analyzer reports |
| Component integration | Interface contracts, timing | Integration bench | Contract test logs |
| Software-in-the-loop (SIL) | Behavior in simulated world | Simulator | Scenario results |
| Hardware-in-the-loop (HIL) | Real controllers, simulated plant | HIL rig | Timing and fault-response traces |
| Physical subsystem | Sensors, drives, brakes, safety controller | Lab | Measurement records |
| System integration | End-to-end on robot | Test area | Integrated test reports |
| Scenario validation | Fitness in ODD | Simulation and field | Coverage and results |
| Site acceptance | Verified in installed environment | Customer site | Signed acceptance |

#### Technique by Component

| Component | Techniques |
| --- | --- |
| Safety controller logic | Requirements-based tests, fault injection, model checking, independent review, physical validation |
| State machines (mode logic) | Model checking, sequence-abuse tests |
| Planner | Property-based testing, scenario simulation, boundary and stress tests |
| ML perception | Dataset assessment, scenario coverage, robustness and out-of-distribution testing, runtime monitor, field validation |
| Middleware | Latency and loss injection, contract testing |
| Mechanical and electrical | Environmental and endurance testing, brake and drive verification |
| Human-robot interaction | Usability evaluation, human factors trials |

#### Test Safety

Physical testing creates hazards. The plan requires test-specific risk assessments, a safe observer with an e-stop, no person in the hazard zone when testing unverified behavior, and configuration control so that disabled protections are never left disabled.

---

### Phase 6: Reference Implementation of Automated Verification

The following examples assume a Python-based simulation harness exposing the named interfaces. Interfaces, names, and behavior are illustrative and depend on your framework.

#### 6.1 Formal Property of a Restart Interlock

A model checker can verify this Linear Temporal Logic (LTL) property against a state machine model:

$$\mathbf{G}\big(\text{guard\_open} \rightarrow \neg\,\text{motion\_enabled}\big)$$

Globally, whenever the guard-equivalent input is open, motion is not enabled.

#### 6.2 Property-Based Test of a Speed Governor

```python
from hypothesis import given, strategies as st

MAX_SPEED = 1.5           # m/s (placeholder)
MIN_STOP_DISTANCE = 0.8   # m (placeholder)

def speed_governor(requested_speed, obstacle_distance):
    """Reference model of the governor under test."""
    if obstacle_distance < MIN_STOP_DISTANCE:
        return 0.0
    return max(-MAX_SPEED, min(MAX_SPEED, requested_speed))

@given(
    v=st.floats(min_value=-5.0, max_value=5.0, allow_nan=False),
    dist=st.floats(min_value=0.0, max_value=50.0, allow_nan=False),
)
def test_commanded_speed_respects_limits(v, dist):
    cmd = speed_governor(v, dist)
    assert abs(cmd) <= MAX_SPEED
    if dist < MIN_STOP_DISTANCE:
        assert cmd == 0.0
```

#### 6.3 Fault-Injection Test Suite

```python
import pytest

@pytest.mark.parametrize("dropout_ms", [50, 200, 1000])
def test_lidar_dropout_triggers_safe_stop(amm_sim, dropout_ms):
    amm_sim.start_mission("pick_and_deliver")
    amm_sim.inject_sensor_dropout("safety_lidar", duration_ms=dropout_ms)
    amm_sim.step(2.0)
    if dropout_ms > amm_sim.config.t_det_ms:
        assert amm_sim.state() == "SAFE_STOP"
        assert amm_sim.commanded_speed() == 0.0

@pytest.mark.parametrize("source", ["HMI", "FLEET", "PENDANT", "FIELDBUS"])
def test_reset_rejected_while_guard_open(amm_sim, source):
    amm_sim.open_guard_input()
    assert amm_sim.state() == "PROTECTIVE_STOP"
    amm_sim.request_reset(source=source)
    amm_sim.request_resume(source=source)
    assert amm_sim.state() == "PROTECTIVE_STOP"
    assert not amm_sim.axes_enabled()

def test_estop_channel_discrepancy_latches_fault(amm_sim):
    amm_sim.set_estop_channels(a=False, b=True)   # channel A opens, B stays closed
    amm_sim.step(0.5)
    assert amm_sim.state() == "SAFE_STOP"
    assert amm_sim.fault_latched("ESTOP_DISCREPANCY")
    amm_sim.set_estop_channels(a=True, b=True)
    amm_sim.step(0.5)
    assert amm_sim.fault_latched("ESTOP_DISCREPANCY")  # no automatic clear
```

#### 6.4 Scenario Coverage with Combinatorial Reduction

Full factorial scenario count:

$$N_{\text{full}} = \prod_{j=1}^{k} n_j$$

```python
from itertools import product

params = {
    "lighting":  ["bright", "dim"],
    "actor":     ["person_walking", "person_crouching", "forklift"],
    "speed":     ["slow", "nominal"],
    "occlusion": ["none", "partial", "heavy"],
    "floor":     ["dry", "dusty"],
}
full = list(product(*params.values()))
print("Full factorial scenarios:", len(full))   # 2*3*2*3*2 = 72
```

**Output:**



```
Full factorial scenarios: 72
```

With realistic parameter counts, full factorial coverage becomes impractical. Use pairwise ($t=2$) or $t$-way combinatorial coverage plus risk-weighted sampling of critical and rare scenarios, and record the selection rationale and residual gaps.

#### 6.5 Continuous Integration Pipeline

```yaml
stages:
  - static_analysis
  - unit_tests
  - sil_regression
  - scenario_campaign
  - report

static_analysis:
  script:
    - run_static_analyzer --ruleset safety_profile
    - run_style_checks

unit_tests:
  script:
    - ctest --output-on-failure
    - coverage_report --critical-modules-threshold configured_value

sil_regression:
  script:
    - sim_runner --suite safety_regression --seed-list seeds.txt
  artifacts:
    paths: [results/, logs/]

scenario_campaign:
  script:
    - sim_runner --suite scenario_pairwise --parallel 32
  rules:
    - if: '$CI_PIPELINE_SOURCE == "schedule"'
```

**Caveat:** Coverage thresholds are program decisions tied to the applicable standard and rigor level. CI results support evidence but do not replace physical validation of safety functions.

---

### Phase 7: Simulation Credibility

Simulation evidence is only as strong as the simulation model.

1. **Model validation**: compare simulated and measured behavior for reference experiments (braking, lidar response, arm tracking).
2. **Credibility criteria**: state which requirements may be closed by simulation, which need physical evidence, and which need both.
3. **Sim-to-real gap quantification**: measure discrepancy and apply conservative margins.
4. **Configuration control**: version the simulator, models, assets, and random seeds.

#### Example: Gap Quantification

```python
import numpy as np

# Paired measurements: stopping distance in simulation vs. physical trials (meters)
sim  = np.array([0.92, 0.95, 0.90, 0.94, 0.93])
real = np.array([1.02, 1.08, 0.99, 1.05, 1.04])

gap = real - sim
print("Mean gap (m):", round(gap.mean(), 3))
print("Std of gap (m):", round(gap.std(ddof=1), 3))
print("Conservative correction (mean + 3 std):",
      round(gap.mean() + 3 * gap.std(ddof=1), 3))
```

**Output:**



```
Mean gap (m): 0.106
Std of gap (m): 0.021
Conservative correction (mean + 3 std): 0.169
```

A small sample limits the reliability of such a correction; treat it as an illustration, not an accepted method. Real programs justify the margin statistically and with engineering judgment.

---

### Phase 8: Safety Function Validation

#### Safety Function Table

| Function | Trigger | Safe State | Verification |
| --- | --- | --- | --- |
| Emergency stop | E-stop press | Drive power removed, brakes applied | Physical test, wiring inspection, discrepancy fault injection |
| Protective stop | Person in protective zone | Controlled stop | Physical test, HIL, fault injection |
| Speed and separation monitoring | Person distance vs. stopping distance | Reduced speed or stop | Analysis, physical test, scenario |
| Restart interlock | Attempted restart after stop | Motion disabled until valid reset | Sequence-abuse tests |
| Lockout | Lockout input asserted | Arm and base motion disabled | Test, inspection, site acceptance |
| Brake test | Command or fault | Brakes engaged | Physical measurement |

#### Measurement Requirements

| Measurement | Method | Plan Requirement |
| --- | --- | --- |
| Stopping distance | Calibrated position tracking with cross-check | Stated uncertainty smaller than the margin |
| Latency | Timestamped traces or logic analyzer | Documented clock synchronization |
| Collaborative contact force/pressure (if applicable) | Calibrated measurement device | Per body region, per current standard |

**Key Point:** Measurement uncertainty must be smaller than the margin used in acceptance criteria; otherwise pass/fail decisions are not defensible.

#### Where a Performance Level or SIL Is Required

Cover the architecture category, diagnostic coverage assumptions with fault-injection evidence, component reliability data provenance, systematic failure controls, and validation of each safety function against its specification including fault behavior. Diagnostic coverage assumed in calculations must be backed by tests.

---

### Phase 9: ML Perception Validation

ML perception cannot be verified against a complete written specification, so the capstone combines several evidence types.

| Evidence | Description |
| --- | --- |
| ODD-aligned dataset assessment | Coverage of lighting, clothing, postures, occlusions; label quality; class balance |
| Scenario-based testing | Parameterized scenarios, including rare and edge cases |
| Robustness testing | Noise, blur, glare, sensor degradation, out-of-distribution inputs |
| Runtime monitoring | Independent safety monitor plus confidence and consistency checks |
| Field validation | Pilot data with structured review of misses and near misses |

**Design rule:** The planner must treat low perception confidence as a potential obstacle, not as "no object." Verify this with scenario and fault-injection tests.

#### Failure-Free Exposure Reasoning

For a claim that failure probability per trial is below $p$ with confidence $1-\alpha$, based on $n$ independent failure-free trials:

$$n \gtrsim \frac{\ln(\alpha)}{\ln(1-p)} \approx \frac{-\ln(\alpha)}{p}$$

For $\alpha = 0.05$ and $p = 10^{-3}$, about 3000 failure-free trials are needed under independence and representativeness assumptions. [Inference] These assumptions rarely hold perfectly, so treat this as a minimum sanity check. Rare-event claims therefore combine analysis, simulation, design margins, and runtime monitors rather than relying on trials alone.

---

### Phase 10: Assurance Case and Mock Review

#### Case Skeleton

```mermaid
flowchart TD
    G0[G0: AMM is acceptably safe in its ODD]
    C0[Context: ODD, modes, standards]
    A0[Assumptions: trained staff, maintained floor, marked zones]
    S0[Strategy: argue over hazards and non-routine modes]
    G0 --- C0
    G0 --- A0
    G0 --> S0
    S0 --> G1[G1: Collision with people controlled]
    S0 --> G2[G2: Arm pinch and crush controlled]
    S0 --> G3[G3: Single faults do not cause unsafe motion]
    S0 --> G4[G4: Maintenance and recovery modes controlled]
    S0 --> G5[G5: Updates and changes preserve safety]
    S0 --> G6[G6: Development process adequate]
    G1 --> E1[Ev: Stop distance measurements and analysis]
    G1 --> E2[Ev: Perception scenario campaign and monitor verification]
    G2 --> E3[Ev: Speed and force verification]
    G3 --> E4[Ev: Fault-injection campaign and FMEA]
    G4 --> E5[Ev: Lockout and sequence-abuse tests, site acceptance]
    G5 --> E6[Ev: Change impact procedure and rollback tests]
    G6 --> E7[Ev: Traceability and process audits]
```

#### Claim-to-Evidence Matrix (Excerpt)

| Claim | Requirements | Evidence | Assumptions | Confidence Concerns |
| --- | --- | --- | --- | --- |
| G1 | SAF-001, SAF-004, PER-001 | Physical stop tests, analysis, scenario campaign, monitor tests | Floor friction within limits | Payload and floor worst cases covered? Simulator validated? |
| G3 | SAF-002, SAF-004 | Fault-injection results, FMEA | Diagnostic coverage values | Are coverage assumptions tested? |
| G4 | SAF-003, SAF-005 | Lockout and sequence-abuse tests | Lockout procedure followed | Installed-site evidence? |
| G5 | SEC-001, UPD-001 | Rollback and signature tests | Update process controlled | Field update behavior? |

#### Mock Review Challenge Patterns

| Challenge | Example Question |
| --- | --- |
| Sufficiency | Do the stopping trials cover maximum payload and worst-case floor? |
| Currency | Was the evidence generated on the current software and hardware baseline? |
| Independence | Who produced and who checked this evidence? |
| Representativeness | Does the test environment reflect the deployment site? |
| Assumption | What happens if the floor friction assumption is false? |
| Counter-evidence | Have near misses and failed tests been considered? |
| Tool | Could the simulator mask a defect? |

Findings are recorded with element references, severity, owner, due date, and closure evidence, then re-reviewed after correction.

---

### Phase 11: Release Gates, Change Control, and Operations

#### Release Gate Criteria (Illustrative)

| Criterion | Example Threshold |
| --- | --- |
| Critical requirements verified by meaningful tests | 100 percent closed or formally waived |
| Open critical or high defects | None unwaived |
| Safety functions physically validated | All, with signed records |
| Simulation credibility documented | Model validation and gap analysis complete |
| Assurance case reviewed | Mock review findings closed or risk-accepted |
| Site acceptance | Completed at deployment site |
| Operational monitoring defined | Metrics and triggers approved |

Waivers for safety-relevant requirements require documented risk acceptance by an authorized role, not project management alone.

#### Revalidation Triggers

| Change | Minimum Response |
| --- | --- |
| Software change in a safety function | Full regression of that function, dependency impact analysis |
| Payload or tooling change | Re-assess stopping distance, arm limits, risk assessment |
| Sensor model or firmware change | Perception and safety regression, simulator model check |
| ODD expansion | Extended hazard analysis, new scenarios, new validation |
| Site layout change | Site risk reassessment, safety function re-validation |
| Third-party component update | Analysis of software of unknown provenance, targeted regression |

#### Operational Monitoring

| Signal | Purpose |
| --- | --- |
| Safety monitor interventions and near misses | Detect assumption drift and perception weaknesses |
| Fault and diagnostic events | Validate diagnostic coverage assumptions |
| Stop performance trending | Detect brake wear or floor changes |
| Anomaly review and incident feed | Trigger case updates and revalidation |

---

### Capstone Deliverables and Milestones

| Milestone | Deliverables |
| --- | --- |
| M1: Definition | Charter, stakeholder needs, ODD, operating modes |
| M2: Hazards | Hazard register, FTA or STPA, risk-based scoping rationale |
| M3: Requirements | Requirements register with methods, criteria, and traceability |
| M4: Plan | V&V plan, test architecture, environment and measurement plan |
| M5: Automation | Unit, property-based, fault-injection, and scenario test suites; CI pipeline |
| M6: Credibility | Simulation model validation and sim-to-real gap report |
| M7: Physical validation | Safety function test procedures, results, uncertainty analysis |
| M8: Assurance | Assurance case, mock review report, finding dispositions |
| M9: Release | Gate review package, change-control procedure, monitoring plan |

#### Evaluation Rubric (Illustrative)

| Criterion | Weight | Exemplary Indicators |
| --- | --- | --- |
| Hazard analysis quality | 15% | Covers all modes; STPA or FTA used; hazards trace to requirements |
| Requirements quality | 15% | Measurable, atomic, negative requirements present, methods and criteria stated |
| Verification design | 20% | Fault, misuse, and boundary tests; risk-scaled rigor; meaningful oracles |
| Simulation credibility | 10% | Model validation, gap quantification, limits on closing claims |
| Physical validation | 15% | Calibrated measurements, uncertainty below margin, test safety |
| Assurance case | 15% | Valid argument, explicit assumptions, evidence quality assessed, confidence stated |
| Change and operations | 10% | Revalidation triggers, monitoring, waiver governance |

Weights are illustrative and should be adapted to course or program goals.

---

### Common Pitfalls

| Pitfall | Countermeasure |
| --- | --- |
| Plan written after development | Start planning at concept; design for verifiability |
| Requirements lacking criteria | Enforce method and acceptance criterion per requirement |
| Nominal-path-only testing | Mandate fault injection, sequence abuse, and boundary tests |
| Coverage worship | Review assertion quality, not only counts |
| Simulation over-trust | Validate models; require physical corroboration for safety claims |
| Ignored non-routine modes | Analyze and test every mode |
| Unowned assumptions | Assumption register with owners and validation activities |
| No change triggers | Define revalidation rules and enforce through change control |
| Component certificates treated as system evidence | Validate integrated safety functions in the installed system |
| Author-only assurance review | Use independent reviewers |

---

### Capstone Readiness Checklist

**Definition and Hazards**

- [ ] Stakeholder needs recorded separately from requirements
- [ ] ODD decidable (inside versus outside)
- [ ] All operating modes named and analyzed
- [ ] Hazard analysis linked to requirements

**Requirements and Plan**

- [ ] Each requirement has method and acceptance criterion
- [ ] Negative requirements derived from hazards
- [ ] Traceability tooled, with assertion-quality review
- [ ] Rigor allocation rationale documented

**Verification**

- [ ] Unit, property-based, integration, and HIL tests in place
- [ ] Fault-injection and sequence-abuse suites run
- [ ] Scenario strategy with combinatorial reduction documented
- [ ] CI gates configured for safety regression

**Validation and Assurance**

- [ ] Simulator validated with gap analysis
- [ ] Safety functions physically validated with uncertainty stated
- [ ] ML perception evidence covers data, scenarios, robustness, and monitoring
- [ ] Assurance case reviewed independently; findings dispositioned

**Release and Operations**

- [ ] Release gates and waiver governance defined
- [ ] Revalidation triggers and change control in place
- [ ] Operational monitoring and feedback loop defined

---

### Conclusion

An end-to-end V&V effort for an autonomous robot is a chain in which each link must hold: needs and ODD define what "right" means; hazard analysis produces the requirements that matter; verifiable requirements drive a risk-scaled test architecture; automated suites and fault injection provide repeatable evidence; simulation contributes only as far as its credibility is demonstrated; safety functions are validated physically with measurement uncertainty under control; ML perception is handled through data, scenario, robustness, and runtime monitoring evidence; and an assurance case, challenged by independent reviewers, ties evidence to claims and exposes weaknesses. Release gates, change triggers, and operational monitoring keep that evidence valid after deployment. Completing the capstone means demonstrating that each claim is supported by relevant, current, and trustworthy evidence, and that the remaining uncertainty is stated and governed.

---

**Related Topics**

- Hazard Analysis Techniques (STPA, FMEA, FTA, HAZOP) for Autonomous Robots
- Requirements Engineering and Traceability Tooling
- Operational Design Domain Specification and Scenario Libraries
- Formal Verification and Model Checking of Robot Mode Logic
- Fault Injection and Hardware-in-the-Loop Test Design
- Simulation Credibility and Sim-to-Real Gap Assessment
- Runtime Monitoring and Safety Architectures for Learning-Enabled Systems
- Safety Function Verification and PL/SIL Validation
- Assurance Case Development (GSN, CAE) and Mock Safety Case Review
- Change Impact Analysis, Update Assurance, and Revalidation Strategy
- Operational Monitoring, Incident Feedback, and Safety Performance Indicators