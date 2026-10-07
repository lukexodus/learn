## Building a V&V Plan for a Robotic System from Scratch


### Purpose and Scope

A Verification & Validation (V&V) plan is the controlling document that defines what will be verified and validated, by which methods, in which environments, against which acceptance criteria, by whom, and with what evidence. Verification confirms that work products conform to specified requirements ("built right"); validation confirms that the system satisfies stakeholder needs in its intended operating environment ("right thing built"). This reference walks through building a V&V plan for a robotic system starting from a blank page, using a running example: an autonomous mobile manipulator (AMM) that moves totes in a warehouse shared with people.

The material covers:

- Prerequisites and inputs to planning
- Plan structure and a reusable template
- System definition, Operational Design Domain (ODD), and stakeholder needs
- Hazard analysis and risk-driven scoping
- Requirements engineering for verifiability
- Verification and validation strategy across the test pyramid (unit, integration, simulation, HIL, physical)
- Test environments, tooling, and infrastructure
- Safety-function verification and assurance case construction
- Roles, independence, schedule, and resourcing
- Metrics, defect management, change control, and maintenance of the plan
- A complete worked example with requirement-to-test artifacts
- Common pitfalls and a readiness checklist

**Note:** Standards editions, integrity-level schemes, and regulatory expectations vary by jurisdiction and change over time; verify against current documents. Numeric values in examples are illustrative. Effort and effectiveness statements are [Inference] based on common practice, not measured benchmarks.

---

### Foundational Concepts

#### Key Terminology

| Term | Definition |
| --- | --- |
| **V&V Plan** | Document defining scope, strategy, methods, environments, criteria, responsibilities, and schedule for verification and validation |
| **Requirement** | A verifiable statement of a needed capability, constraint, or property |
| **Acceptance criterion** | A measurable pass/fail condition for a requirement or test |
| **Test oracle** | The mechanism that decides whether observed behavior is correct |
| **Operational Design Domain (ODD)** | The specified conditions (environment, speed, actors, infrastructure) under which the system is designed to operate |
| **Safety function** | A function whose failure increases risk (e.g., protective stop, speed and separation monitoring) |
| **Traceability** | Linked relationships from needs to requirements, design, code, tests, and results |
| **Verification method** | One of test, analysis, inspection, demonstration (often abbreviated T/A/I/D) |
| **Assurance case** | A structured argument, supported by evidence, that claims about the system hold |
| **Sim-to-real gap** | Difference between simulated and physical behavior that limits the validity of simulation evidence |

#### Verification Methods (T/A/I/D)

| Method | Description | Typical Robotics Use |
| --- | --- | --- |
| **Test** | Execute the system or component with defined inputs and observe outputs | Unit tests, HIL, stopping-distance measurement |
| **Analysis** | Use models, calculations, or simulation to show compliance | Stopping distance calculation, timing analysis, fault tree analysis |
| **Inspection** | Examine artifacts against criteria | Code review, wiring inspection, guard placement |
| **Demonstration** | Operate the system to show a capability qualitatively | Site acceptance demonstration of a workflow |

---

### The Planning Workflow

```mermaid
flowchart TD
    A[Define System, Mission, and Stakeholders] --> B[Specify ODD and Operating Modes]
    B --> C[Hazard Analysis and Risk Assessment]
    C --> D[Derive Safety and Performance Requirements]
    D --> E[Allocate Requirements to Subsystems and Levels]
    E --> F[Select Verification Methods per Requirement]
    F --> G[Design Test Strategy and Environments]
    G --> H[Define Acceptance Criteria and Exit Gates]
    H --> I[Plan Roles, Independence, Schedule, Resources]
    I --> J[Plan Data, Tooling, and Configuration Management]
    J --> K[Draft Assurance Case Skeleton]
    K --> L[Review, Baseline, and Maintain the Plan]
    L --> C
```

**Key Points**

- Planning is iterative: hazard analysis findings create requirements, requirements drive tests, and test results feed back into hazard and risk understanding.
- Start planning at concept stage. The earliest decisions (architecture, sensing, safety architecture) determine what is verifiable later.

---

### Step 1: Define the System, Mission, and Stakeholders

#### System Context

Capture at the level a new team member would need:

- **Mission**: what the robot is for (e.g., transport totes between pick stations and a packing area).
- **Physical configuration**: mobile base, manipulator, end-effector, payload range, sensors, compute, safety controller.
- **Software architecture**: perception, localization, planning, control, safety monitor, fleet interface.
- **Interfaces**: human-robot (HMI, indicators), robot-infrastructure (doors, elevators, conveyors), robot-cloud (fleet manager, updates).
- **Lifecycle phases in scope**: development, integration, commissioning, operation, maintenance, decommissioning.

#### Stakeholders and Needs

| Stakeholder | Example Need | Impact on V&V |
| --- | --- | --- |
| Operator | Robot does not block aisles unnecessarily | Performance validation, usability testing |
| Safety officer | No injury from robot motion | Safety function validation, evidence for assessment |
| Maintenance technician | Safe procedures for servicing | Lockout/tagout verification, maintenance mode analysis |
| Customer management | Throughput and uptime targets | Performance and reliability validation |
| Regulator / assessor | Conformity to applicable standards | Traceable evidence, technical file |
| IT/security | Secure updates and network access | Security testing |

**Key Point:** Validation criteria come from stakeholder needs and the intended environment, not from the developer's requirement list. Record needs separately from requirements so validation can test against needs.

---

### Step 2: Specify the ODD and Operating Modes

#### ODD Specification

An ODD should be specific enough that "inside" versus "outside" is decidable.

| ODD Dimension | Example Specification (Illustrative) |
| --- | --- |
| Environment | Indoor, flat concrete floor, slope up to a stated limit |
| Lighting | Range in lux, no direct sunlight through windows |
| Actors | Trained staff, visitors, forklifts, other robots |
| Speed | Maximum base speed and manipulator tip speed limits |
| Payload | Mass range and geometry classes |
| Infrastructure | Marked zones, wireless coverage, doors |
| Excluded | Outdoor, wet floors, explosive atmospheres |

#### Operating Modes to Analyze

Robot incidents historically cluster in non-routine modes, so the plan must name and cover every mode:

| Mode | Concern |
| --- | --- |
| Autonomous operation | Normal hazards: collision, pinch, payload drop |
| Manual/teleoperation | Operator error, latency |
| Teach/commissioning | Reduced-speed motion near the person teaching |
| Maintenance/service | Energy isolation, unexpected motion |
| Fault recovery | Restart behavior, manual intervention |
| Charging/docking | Electrical hazards, collision with dock |
| Degraded modes | Sensor loss, reduced localization quality |
| Software update | Behavior during and after update |

---

### Step 3: Hazard Analysis and Risk-Driven Scoping

#### Techniques

| Technique | Purpose | When |
| --- | --- | --- |
| Preliminary Hazard Analysis (PHA) | Early hazard list from concept | Concept |
| ISO 12100 risk assessment | Task-based hazard identification for machinery | Design |
| FMEA | Component failure effects | Design, implementation |
| Fault Tree Analysis (FTA) | Combinations leading to a top event | Design |
| STPA | Unsafe control actions and flawed feedback in the control structure | Concept and design |
| HAZOP | Guided deviation analysis of functions or data flows | Design |
| SOTIF-style analysis | Hazards from performance limitations of sensing/ML | Design, validation |

#### Risk Estimation

A common structure estimates risk from severity $S$ and probability of occurrence $P$, where probability itself is often decomposed into exposure, occurrence of the hazardous event, and possibility of avoidance:

$$R = S \times P$$

**Caveat:** Numeric products are only meaningful when scales are calibrated. Many standards use qualitative or categorical graphs (for example, risk graphs leading to a required Performance Level) rather than raw multiplication. Use the scheme mandated by the applicable standard.

#### Risk-Based Scoping of V&V Effort

Each function or component is assigned a rigor level based on the consequence of failure and the likelihood of defect (complexity, novelty, reuse maturity, requirement volatility).

| Component | Consequence | Defect Likelihood | Rigor |
| --- | --- | --- | --- |
| Safety monitor and safety controller | Very high | Medium | Deep: requirements-based tests, structural coverage, fault injection, independent review |
| Manipulator motion controller | High | Medium | Deep: HIL, timing analysis, physical tests |
| Perception (ML) | High | High | Deep: scenario and data validation, runtime monitor |
| Local planner | High | High | Deep: simulation campaigns, property-based tests |
| Fleet interface | Medium | Medium | Moderate |
| Logging and telemetry | Low | Low | Light |

**Key Point:** The V&V plan should state the scoping rationale so that reviewers can challenge it. Scoping is a documented risk decision, not an implicit habit.

---

### Step 4: Requirements Engineering for Verifiability

#### Qualities of a Verifiable Requirement

A requirement should be unambiguous, measurable, feasible, atomic, traceable, and allocated. Each requirement needs a verification method and an acceptance criterion.

**Weak versus strong requirements**

| Weak | Problem | Strong |
| --- | --- | --- |
| "The robot shall stop quickly." | No measure | "The base shall come to a complete stop within $d_{\max}$ meters from a commanded protective stop at maximum speed and maximum payload." |
| "The robot shall be safe around people." | Not testable | "When a person is detected within the protective separation distance, the base speed shall be reduced to zero before contact." |
| "The system shall handle sensor failure." | Vague | "On loss of the primary lidar for longer than $t_{\text{det}}$ ms, the system shall enter the SAFE_STOP state." |

#### Negative Requirements

Also specify prohibitions, derived from hazard analysis:

- "Manipulator motion shall not be enabled while the maintenance lockout input is asserted."
- "Restart after a protective stop shall not occur without a deliberate reset action."

#### Requirement Categories to Cover

1. Functional (navigation, manipulation, task completion)
2. Safety (protective stops, speed limits, safe states, restart logic)
3. Performance (throughput, latency, localization accuracy)
4. Reliability and availability
5. Environmental (temperature, vibration, ingress protection)
6. Interfaces (protocols, timing, message contracts)
7. Security (authentication, update integrity, network isolation)
8. Usability and human factors
9. Maintainability and diagnosability

#### Requirements Register Example

| ID | Requirement | Source | Level | Method | Acceptance Criterion |
| --- | --- | --- | --- | --- | --- |
| SAF-001 | On protective stop command at max speed and payload, the base shall stop within $d_{\max}$ | HAZ-004 | System | Test + Analysis | Measured stop distance $\le d_{\max}$ in all trials with margin |
| SAF-002 | Safety controller shall detect discrepancy between redundant e-stop channels within $t_d$ | HAZ-007 | Subsystem | Test (fault injection) | Discrepancy detected within $t_d$; safe state entered |
| SAF-003 | Manipulator motion shall be disabled while lockout input is asserted | HAZ-011 | System | Test + Inspection | No motion under any command source |
| PRF-010 | Localization error shall not exceed a stated bound in the ODD | NEED-005 | Subsystem | Test | Error distribution within bound at required percentile |
| PER-020 | Perception shall detect a person at required distance under ODD lighting | HAZ-004 | Subsystem | Test + Scenario | Detection rate and latency meet stated thresholds |

Values in angle of the symbols above are placeholders to be set from the risk assessment and standards, not defaults.

#### Stopping Distance Analysis Example

Analysis is a valid verification method when supported by measurement. A simplified stopping distance model:

$$d_{\text{stop}} = v\,(t_{\text{react}} + t_{\text{sys}}) + \frac{v^2}{2a_{\text{dec}}}$$

where $v$ is initial speed, $t_{\text{react}}$ is detection and decision latency, $t_{\text{sys}}$ is actuation and communication delay, and $a_{\text{dec}}$ is the guaranteed deceleration under worst-case payload and floor conditions. The plan should require **measured** values of $t_{\text{react}}$, $t_{\text{sys}}$, and $a_{\text{dec}}$ on the real platform and should include a margin. [Inference] Analysis alone is rarely accepted for the final stopping-distance claim; physical measurement typically corroborates it.

---

### Step 5: Verification and Validation Strategy

#### Test Levels

```mermaid
flowchart TD
    subgraph Verification
        U[Unit Tests and Static Analysis] --> I[Component Integration Tests]
        I --> S[Software-in-the-Loop Simulation]
        S --> H[Hardware-in-the-Loop]
        H --> P[Physical Subsystem Tests]
        P --> SY[System Integration Tests]
    end
    subgraph Validation
        SY --> V1[Scenario Campaigns in Simulation]
        V1 --> V2[Controlled Site Trials]
        V2 --> V3[Site Acceptance Testing]
        V3 --> V4[Operational Monitoring]
    end
```

| Level | Goal | Environment | Example Evidence |
| --- | --- | --- | --- |
| Unit | Correctness of functions and modules | CI server | Unit test results, coverage reports |
| Static analysis | Defect and standard-compliance detection | CI server | Analyzer reports, coding standard compliance |
| Component integration | Interface contracts, message timing | Integration bench | Contract test logs |
| Software-in-the-loop (SIL) | Behavior in simulated world | Simulator | Scenario results, logs |
| Hardware-in-the-loop (HIL) | Real controllers, simulated plant | HIL rig | Timing and fault-response traces |
| Physical subsystem | Sensors, drives, brakes, safety controller | Lab | Measurement records |
| System integration | End-to-end behavior on the robot | Test area | Integrated test reports |
| Validation scenarios | Fitness in the ODD | Simulation + field | Coverage and result summaries |
| Site acceptance | Verified in the installed environment | Customer site | Signed acceptance records |

#### Technique Selection by Component Type

| Component Type | Recommended Techniques |
| --- | --- |
| Deterministic control logic | Requirements-based tests, structural coverage, model checking of state machines, timing analysis |
| Safety controller logic | Fault injection, independent review, formal verification where feasible, physical validation |
| Motion planning | Property-based testing, scenario simulation, boundary and stress tests |
| ML perception | Dataset assessment, scenario coverage, robustness and out-of-distribution testing, runtime monitors, field validation |
| Communication/middleware | Latency and loss injection, contract testing |
| Mechanical/electrical | Environmental testing, endurance testing, brake and drive verification |
| Human-robot interaction | Usability evaluation, human factors trials |

#### Negative and Fault-Oriented Testing

Nominal-path tests are insufficient. The plan must require:

- **Fault injection**: stuck-at inputs, channel discrepancy, message drop and delay, sensor dropout, power dips.
- **Sequence abuse**: unusual command orders, repeated resets, commands from multiple sources.
- **Boundary and stress**: maximum payload, maximum speed, saturated buffers, long runtime.
- **Misuse cases**: foreseeable human misuse, not only intended use.

**Example: Fault-injection matrix**

| Injected Fault | Expected Safe Response | Requirement |
| --- | --- | --- |
| Lidar dropout for longer than $t_{\text{det}}$ | Enter SAFE_STOP | SAF-004 |
| E-stop channel A opens, B stays closed | Stop and latch discrepancy fault | SAF-002 |
| Reset requested from fleet interface while guard-equivalent input open | Reject reset | SAF-005 |
| Loss of safety fieldbus telegrams | Safe state within reaction time | SAF-006 |
| Localization covariance exceeds threshold | Reduce speed or stop | SAF-007 |

#### Scenario-Based Validation

For an ODD with parameters (lighting, actor type, actor speed, occlusion, floor condition), the full factorial scenario count is:

$$N_{\text{full}} = \prod_{j=1}^{k} n_j$$

where $n_j$ is the number of levels for parameter $j$. This grows quickly, so the plan should specify a reduction strategy such as pairwise (2-way) or $t$-way combinatorial coverage plus risk-weighted sampling of critical and rare scenarios.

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
print("Full factorial scenarios:", len(full))  # 2*3*2*3*2 = 72
```

**Output:**



```
Full factorial scenarios: 72
```

The plan should record how scenarios were chosen, what coverage measure is used, and what residual gaps are accepted and why.

#### Simulation Credibility

Simulation evidence is only as strong as the simulation model. The plan should include:

1. **Model validation**: compare simulated and measured behavior for a defined set of reference experiments (e.g., braking, sensor response).
2. **Credibility criteria**: state which requirements may be closed by simulation, which need physical evidence, and which need both.
3. **Sim-to-real gap analysis**: quantify discrepancy and apply conservative margins.
4. **Configuration control**: version simulator, models, assets, and random seeds.

---

### Step 6: Test Environments and Infrastructure

#### Environment Inventory

| Environment | Purpose | Key Plan Items |
| --- | --- | --- |
| Developer workstation | Fast feedback | Reproducible containers |
| CI pipeline | Automated regression | Gating rules, artifact retention |
| Simulator farm | Scenario campaigns at scale | Determinism, seeding, compute budget |
| HIL rig | Real-time controller testing | Fidelity, fault-injection interfaces |
| Lab test cell | Physical safety function tests | Barriers, e-stops, measurement equipment |
| Test track / mock warehouse | System trials | Layout controls, safety procedures for testers |
| Customer site | Acceptance | Site-specific conditions, access rules |

#### Safety of the Test Activities Themselves

Testing robots creates hazards. The plan must include:

- Test-specific risk assessments and procedures
- Emergency stop and safe-observer requirements for each physical test
- Rules that no person is in the hazard zone for hypothesis-testing of unverified behavior
- Test-mode configuration control so that disabled protections are never left disabled

#### Measurement and Calibration

| Measurement | Instrument Class | Plan Requirement |
| --- | --- | --- |
| Stopping distance | Position tracking (laser tracker, motion capture, high-accuracy odometry cross-check) | Calibrated, uncertainty stated |
| Timing / latency | Logic analyzer, timestamped traces | Clock synchronization method |
| Force / pressure (collaborative modes) | Calibrated force/pressure measurement device | Per body region setup per current standard |
| Electrical safety | Certified test equipment | Calibration records |

**Key Point:** Measurement uncertainty must be smaller than the margin used in acceptance criteria; otherwise pass/fail decisions are not defensible.

#### Continuous Integration for V&V

```yaml
# Example CI pipeline stages for a robotics V&V plan (illustrative)
stages:
  - static_analysis
  - unit_tests
  - build_artifacts
  - sil_regression
  - scenario_campaign
  - report

static_analysis:
  script:
    - run_static_analyzer --ruleset safety_profile
    - run_format_and_style_checks

unit_tests:
  script:
    - ctest --output-on-failure
    - coverage_report --fail-under-critical 100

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

**Caveat:** Coverage thresholds such as "100 percent for critical modules" are program decisions and depend on the applicable standard and rigor level. CI results support evidence but do not replace physical validation of safety functions.

---

### Step 7: Safety Function Verification

Safety functions require a dedicated verification approach beyond general testing.

#### Safety Function Specification Table

| Safety Function | Trigger | Safe State | Reaction Time Requirement | Verification |
| --- | --- | --- | --- | --- |
| Emergency stop | E-stop press | Power removed from drives, brakes applied | Stated in requirements | Physical test, wiring inspection, discrepancy fault injection |
| Protective stop | Person in protective zone | Controlled stop | Stated in requirements | Physical test, HIL, fault injection |
| Speed and separation monitoring | Person distance vs stopping distance | Reduced speed or stop | Stated in requirements | Analysis + physical + scenario |
| Restart interlock | Attempt to restart after stop | Motion remains disabled until valid reset | N/A | Sequence-abuse tests |
| Safe torque off / brake test | Command or fault | Torque removed / brake engaged | Stated in requirements | Physical measurement |

#### Performance Level or SIL Validation

Where the applicable standard requires demonstrating a Performance Level (for example under ISO 13849) or Safety Integrity Level, the plan should cover:

1. Architecture category and structural constraints
2. Diagnostic coverage assumptions and evidence that diagnostics work (fault injection)
3. Component reliability data and source
4. Systematic failure controls (development process rigor)
5. Validation of the safety function against its specification, including fault behavior

**Key Point:** Diagnostic coverage assumed in safety calculations must be backed by tests; an assumed value with no evidence is a verification gap.

---

### Step 8: Assurance Case Skeleton

An assurance case organizes claims, arguments, and evidence and exposes where evidence is weak. The V&V plan should map each test activity to the claim it supports.

```mermaid
flowchart TD
    C0[Top Claim: AMM is acceptably safe in its ODD]
    C0 --> C1[Claim: Motion stops before contact with detected people]
    C0 --> C2[Claim: Single faults do not produce unsafe motion]
    C0 --> C3[Claim: Non-routine modes are controlled]
    C0 --> C4[Claim: Changes are assessed before deployment]

    C1 --> E1[Stopping distance measurements]
    C1 --> E2[Perception scenario campaign]
    C1 --> E3[Runtime monitor verification]
    C2 --> E4[Fault-injection campaign]
    C2 --> E5[FMEA and diagnostic coverage evidence]
    C3 --> E6[Lockout and maintenance mode tests]
    C4 --> E7[Change impact procedure and regression records]
```

**Key Point:** Draft the assurance case skeleton during planning, not after testing. It reveals evidence the plan must produce.

---

### Step 9: Roles, Independence, Schedule, and Resources

#### Roles

| Role | Responsibility |
| --- | --- |
| V&V lead | Owns plan, coverage, and reporting |
| Safety engineer | Hazard analysis, safety requirements, safety function validation |
| Test engineers | Test design, execution, automation |
| Simulation engineers | Simulator models, scenario library, credibility |
| Developers | Unit and integration verification of their own work |
| Independent assessor | Independent review and witness of critical evidence |
| Configuration manager | Baselines, versions, traceability integrity |
| Operations/site representative | Acceptance and operational validation input |

#### Independence

Set independence by risk. The plan should state:

- Which verification objectives require independence (technical, managerial, financial)
- Who provides it (internal separate team or external assessor)
- What the independent party can access and challenge

#### Schedule and Gates

| Gate | Entry | Exit Criteria (Examples) |
| --- | --- | --- |
| Requirements baseline | Hazard analysis complete | Requirements reviewed, each has method and criterion |
| Design review | Architecture defined | Safety architecture reviewed, testability confirmed |
| Integration readiness | Components unit verified | Interface tests passed, coverage targets met |
| Physical test readiness | HIL passed | Test risk assessments approved |
| Validation readiness | Verification complete | All critical requirements closed or formally waived |
| Release / acceptance | Validation evidence compiled | Assurance case reviewed, open issues risk-accepted |

#### Effort Estimation

Effort is commonly estimated as a proportion of development effort scaled by rigor. [Speculation] No universal ratio applies; calibrate with historical data from your organization and adjust for integrity level, novelty, and independence requirements. Include contingency for retest after defects.

---

### Step 10: Metrics, Defect Management, and Change Control

#### Metrics

| Metric | Purpose | Caution |
| --- | --- | --- |
| Requirements with verification method and criterion | Plan completeness | Presence is not adequacy |
| Critical requirements covered by passing tests | Verification progress | Verify tests actually assert the requirement |
| Structural coverage for critical code | Completeness indicator | Coverage is not proof of correctness |
| Scenario coverage of ODD | Validation breadth | Depends on parameterization quality |
| Defects by phase found | Early-detection effectiveness | Depends on lifecycle timing |
| Open defects by severity | Release readiness | Severity assignment is partly subjective |
| Escape defects (post-release) | Effectiveness check | Requires field data |
| Regression stability (flaky test rate) | Test reliability | Flakiness undermines confidence |

#### Defect Lifecycle

```mermaid
flowchart LR
    A[Detected] --> B[Logged with Evidence]
    B --> C[Severity and Safety Impact Assigned]
    C --> D[Triage]
    D --> E[Fix or Formal Waiver]
    E --> F[Regression and Re-verification]
    F --> G{Verified?}
    G -- Yes --> H[Closed]
    G -- No --> E
```

Waivers for safety-relevant requirements should require documented risk acceptance by an authorized role, not only project management.

#### Change Control and Revalidation Triggers

The plan should define what triggers re-verification:

| Change | Minimum Response |
| --- | --- |
| Software change in a safety function | Full regression of that function, impact analysis on dependents |
| Tooling or payload change | Re-assess stopping distance, collaborative limits, risk assessment |
| Sensor model or firmware change | Perception and safety regression, sim model check |
| ODD expansion | Extended hazard analysis, new scenarios, new validation |
| Layout change at site | Site risk reassessment, safety function re-validation |
| Update to third-party component | SOUP analysis and targeted regression |

---

### Plan Template

Use the following outline as a starting structure.

```markdown
# V&V Plan: <System Name>

1. Introduction
   1.1 Purpose and scope
   1.2 System description and ODD
   1.3 Definitions, references, applicable standards
2. Organization and Responsibilities
   2.1 Roles and independence
   2.2 Competence and training
3. Risk and Scoping
   3.1 Hazard analysis summary and links
   3.2 Rigor allocation by component
4. Requirements and Traceability
   4.1 Requirements sources and categories
   4.2 Verification method and acceptance criteria rules
   4.3 Traceability approach and tooling
5. Verification Strategy
   5.1 Test levels and techniques
   5.2 Fault injection and negative testing
   5.3 Safety function verification
   5.4 Static analysis and reviews
6. Validation Strategy
   6.1 Scenario-based validation
   6.2 Field trials and site acceptance
   6.3 Human factors evaluation
7. Environments and Tools
   7.1 Simulation, HIL, physical test areas
   7.2 Simulation credibility plan
   7.3 Measurement and calibration
8. Test Safety
9. Configuration and Data Management
10. Defect, Waiver, and Change Management
11. Metrics and Reporting
12. Schedule, Gates, and Resources
13. Assurance Case Mapping
14. Risks to the V&V Plan Itself
15. Appendices (test matrices, scenario library, templates)
```

---

### Worked Example: Excerpt for the Mobile Manipulator

#### Scoping Decision

The AMM operates in a shared warehouse. Hazard analysis identifies the top hazards: collision with people, manipulator pinch/crush, payload drop, and unexpected restart during recovery.

#### Traceability Excerpt

| Hazard | Requirement | Design Element | Verification | Evidence |
| --- | --- | --- | --- | --- |
| HAZ-004 Collision with person | SAF-001, PER-020 | Safety monitor, safety lidar | Physical stop tests, scenario campaign | Stop test report, scenario summary |
| HAZ-007 E-stop failure | SAF-002 | Dual-channel safety controller | Fault injection, wiring inspection | Fault-injection log, inspection record |
| HAZ-011 Unexpected motion in maintenance | SAF-003 | Lockout input in safety logic | Test, inspection | Test report, logic review |

#### Automated Traceability Check

```python
import pandas as pd

reqs  = pd.read_csv("requirements.csv")   # req_id, text, criticality, method
tests = pd.read_csv("test_cases.csv")     # test_id, req_id, last_status, asserts_requirement

# Aggregate test evidence per requirement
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

The `asserts_requirement` column is populated by test review, since a linked test that does not assert the requirement does not constitute evidence.

#### Test Case Example

| Field | Content |
| --- | --- |
| ID | TC-SAF-001-03 |
| Requirement | SAF-001 |
| Objective | Verify stopping distance at maximum speed with maximum payload |
| Preconditions | Test area cleared, safe observer present, e-stop tested, floor condition recorded |
| Procedure | Command protective stop at instrumented marker; measure stop position; repeat N times |
| Acceptance | All measured distances plus measurement uncertainty $\le d_{\max}$ |
| Evidence | Raw position data, calibration certificate, environmental record |
| Independence | Witnessed by independent assessor |

#### Statistical Consideration for Repeated Trials

If a pass/fail claim about a low-probability failure is to be supported by repeated trials with zero failures, the number of trials $n$ needed to claim failure probability below $p$ with confidence $1-\alpha$ is approximately:

$$n \gtrsim \frac{\ln(\alpha)}{\ln(1-p)} \approx \frac{-\ln(\alpha)}{p}$$

For $\alpha = 0.05$ and $p = 10^{-3}$, roughly 3000 failure-free trials are needed. This shows why very rare-event claims cannot rest on physical trials alone and must combine analysis, simulation, design margins, and runtime safety monitors.

---

### Risks to the V&V Plan Itself

| Risk | Consequence | Mitigation |
| --- | --- | --- |
| Requirements change late | Invalidated tests | Change control, requirement baselines, automated regression |
| Simulator fidelity insufficient | False confidence | Model validation, physical corroboration |
| Test hardware unavailable | Schedule slip | Early procurement, HIL investment, prioritized schedule |
| Schedule compression | Deferred verification | Protected gates, escalation path |
| Test flakiness | Loss of trust in CI | Determinism, seed control, flaky-test quarantine with tracking |
| Under-scoped non-routine modes | Late discovery of hazards | Explicit mode coverage in hazard analysis |
| Independent party lacks access | Superficial assurance | Charter with access rights |

---

### Common Pitfalls

1. **Writing the plan after development**: verification becomes retrofitted and evidence is thin.
2. **Requirements without criteria**: "shall be robust" cannot be verified.
3. **Nominal-path-only tests**: misses fault, misuse, and sequence-abuse behavior.
4. **Coverage worship**: high coverage numbers with weak assertions.
5. **Simulation over-trust**: no model validation or sim-to-real analysis.
6. **Ignoring non-routine modes**: maintenance and recovery left unanalyzed.
7. **No change triggers**: modifications deployed without re-verification.
8. **Component certification treated as system evidence**: integration hazards remain unverified.
9. **Unstated assumptions**: diagnostic coverage, ODD limits, and failure rates not recorded or tested.
10. **No plan maintenance**: the plan diverges from reality and stops guiding work.

---

### Readiness Checklist

**Inputs**

- [ ] System description, mission, and stakeholder needs recorded
- [ ] ODD and operating modes specified
- [ ] Applicable standards and authorities identified
- [ ] Hazard analysis performed and linked to requirements

**Requirements and Traceability**

- [ ] Every requirement has a method and acceptance criterion
- [ ] Negative requirements derived from hazards
- [ ] Traceability from needs to tests defined and tooled
- [ ] Test assertion quality review planned

**Strategy**

- [ ] Rigor allocated by risk with documented rationale
- [ ] Fault injection, sequence abuse, and boundary testing included
- [ ] Scenario coverage strategy and reduction method documented
- [ ] Simulation credibility criteria and physical corroboration defined
- [ ] Safety functions each have a validation method

**Infrastructure and Governance**

- [ ] Environments, tools, and measurement uncertainty addressed
- [ ] Test activity safety procedures defined
- [ ] Roles, independence, and gates defined
- [ ] Defect, waiver, and change control processes defined
- [ ] Assurance case skeleton drafted

---

### Conclusion

Building a V&V plan from scratch means turning an understanding of the system, its ODD, and its hazards into a set of verifiable requirements and a strategy that matches each requirement to a method, environment, acceptance criterion, and evidence artifact. The strongest plans are risk-driven, scope rigor explicitly, cover non-routine operating modes, include fault and misuse testing, validate safety functions on the physical system, treat simulation as evidence only after its credibility is established, and define change triggers that keep evidence valid as the system evolves. An assurance case drafted early makes gaps visible and keeps the plan tied to the claims that ultimately matter.

---

**Related Topics**

- Hazard Analysis Techniques (STPA, FMEA, FTA, HAZOP) for Robotic Systems
- Requirements Engineering and Traceability Tooling
- Operational Design Domain Specification and Scenario Libraries
- Safety Function Verification and PL/SIL Validation
- Simulation Credibility and Sim-to-Real Gap Assessment
- Fault Injection and Hardware-in-the-Loop Test Design
- Assurance Case Development (GSN, CAE)
- Independent V&V Program Design
- Change Impact Analysis and Revalidation Strategy
- Test Automation and CI/CD Pipelines for Robotics
- Runtime Monitoring and Safety Architectures for Learning-Enabled Systems