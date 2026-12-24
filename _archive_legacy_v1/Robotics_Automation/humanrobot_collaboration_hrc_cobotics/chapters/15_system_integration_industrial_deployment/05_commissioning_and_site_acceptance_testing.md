## Commissioning and Site Acceptance Testing


Commissioning is the structured process of bringing a collaborative robot cell from "installed" to "verified, safe, and ready for production," and **Site Acceptance Testing (SAT)** is the formal set of tests performed at the end-user's site to demonstrate that the installed system meets its contractual, functional, performance, and safety requirements. In Human-Robot Collaboration (HRC), commissioning carries additional weight because the humans working beside the robot are exposed to the consequences of any defect. A cell that passed its **Factory Acceptance Test (FAT)** can still fail on site because of differences in power quality, networks, floor conditions, lighting, part variation, integration with plant systems, and operator behavior. This reference covers the lifecycle context, planning, phased procedures, safety validation, performance verification, documentation, handover, and post-commissioning management.

### Lifecycle Context

Commissioning sits between design/build and operation. The stages below use common industry terminology; naming and boundaries vary between organizations and contracts.

```mermaid
flowchart LR
    A[Requirements and Risk Assessment] --> B[Design and Build]
    B --> C[Factory Acceptance Test FAT]
    C --> D[Shipping and Installation]
    D --> E[Installation Checks]
    E --> F[Cold Commissioning]
    F --> G[Hot Commissioning]
    G --> H[Safety Validation]
    H --> I[Site Acceptance Test SAT]
    I --> J[Handover and Training]
    J --> K[Production Ramp-up]
    K --> L[Operation and Periodic Revalidation]
    L -->|changes| A
```

| Stage | Purpose | Typical Location |
| --- | --- | --- |
| **Design Qualification (DQ)** | Confirm design meets requirements | Integrator |
| **Factory Acceptance Test (FAT)** | Demonstrate the assembled system before shipping | Integrator's facility |
| **Installation Qualification (IQ)** | Confirm correct installation against drawings and specifications | End-user site |
| **Cold Commissioning** | Verify systems with hazardous energy/motion absent or restricted | End-user site |
| **Hot Commissioning** | Verify operation with power, motion, and (where relevant) real product | End-user site |
| **Operational Qualification (OQ)** | Confirm the system operates as specified across its operating range | End-user site |
| **Performance Qualification (PQ)** | Confirm consistent performance under production conditions | End-user site |
| **Site Acceptance Test (SAT)** | Formal customer acceptance of the integrated system | End-user site |

**Key Points**

- IQ/OQ/PQ terminology originates in regulated industries (pharmaceutical, medical device) and is increasingly used elsewhere. Whether a project uses it depends on customer and regulatory requirements.
- Cold and hot commissioning are widely used terms, but definitions vary. Some organizations define "cold" as no product and "hot" as with product, while others define them by energization state. The project documentation should state its own definitions.
- SAT is frequently a **contractual milestone** that triggers payment, warranty start, and transfer of responsibility, so its criteria must be agreed in writing before testing begins.

### Commissioning Planning

#### Roles and Responsibilities

| Role | Responsibility |
| --- | --- |
| **Commissioning lead / project manager** | Schedule, coordination, issue tracking, sign-off authority routing |
| **Robotics/controls engineer** | Robot programming, PLC integration, parameter tuning |
| **Safety engineer / competent person** | Safety configuration, validation, risk assessment update, sign-off of safety functions |
| **Electrical technician** | Power, grounding, wiring verification, lockout/tagout support |
| **Mechanical technician** | Mounting, fixtures, tooling, guarding |
| **Network / IT-OT specialist** | Addressing, segmentation, remote access, cybersecurity configuration |
| **Customer operations representative** | Process expertise, acceptance decisions, operator readiness |
| **Customer EHS (Environment, Health and Safety)** | Site rules, permit-to-work, safety approval |
| **Maintenance representative** | Maintainability, spare parts, procedures |
| **Operators (trainees)** | Familiarization, usability feedback |

#### Pre-Commissioning Readiness Checklist

1. Approved specification, risk assessment, safety requirements specification, and functional design specification are available and version-controlled.
2. FAT report closed out, with open punch-list items dispositioned.
3. Site prerequisites confirmed: power, compressed air, network drops, floor loading and anchoring, lighting, ambient temperature and humidity, and access routes.
4. Site safety induction, permit-to-work, and lockout/tagout (LOTO) arrangements in place.
5. Test plans, test scripts, and acceptance criteria agreed with the customer.
6. Calibrated instruments available (multimeter, insulation tester, force/pressure measurement device, stopwatch or data logger, network analyzer, laser distance meter, test pieces for sensor validation), with calibration certificates in date.
7. Software and configuration baselines identified (PLC program versions, robot program versions, safety configuration checksums, device firmware versions).
8. Backup and rollback procedures defined.
9. Spare parts and consumables on hand.
10. Communication plan: who may authorize changes, and how issues are logged and escalated.

#### Test Documentation Structure

Each test case should record: unique ID, requirement traceability reference, objective, preconditions, procedure, expected result, acceptance criterion, actual result, pass/fail, tester and witness names, date, instrument IDs, and software/parameter versions. A **requirements traceability matrix (RTM)** links each requirement to the test that verifies it.

| Requirement ID | Requirement | Test ID | Method | Status |
| --- | --- | --- | --- | --- |
| SF-02 | Protective stop when a person enters scanner field 1 | SAT-S-014 | Test piece, measured response time | Pass |
| PF-01 | Cycle time not exceeding target | SAT-P-003 | Timed production run | Pass |
| NW-04 | Network segmentation blocks unauthorized access | SAT-N-009 | Port scan, access attempt | Pass |

### Phase 1: Installation Verification (IQ)

Verify that the physical and electrical installation matches the design before energizing hazardous systems.

#### Mechanical Checks

- Robot base mounting: torque values on fasteners, flatness/levelness where specified, stiffness of pedestal or table, absence of movement under load.
- Fixture, tooling, and end-effector installation; verify tool center point (TCP) and payload data are entered correctly.
- Guarding, padding, and clearance gaps at trapping/clamping points; verify against the risk assessment.
- Floor markings, signage, and labeling installed and legible.
- Cable and hose routing: strain relief, bend radius, snag hazards, and clearance from moving parts.

#### Electrical Checks

- Supply voltage and phase sequence verified against nameplate ratings.
- Protective earth continuity and, where required, insulation resistance testing, following the applicable electrical standard (for example IEC 60204-1 or local installation rules).
- Verification of wiring against drawings: point-to-point checks (sometimes called "ringing out"), correct terminal assignments, shield terminations, and segregation of safety wiring.
- Correct fusing, circuit breaker ratings, and emergency-stop circuit topology.
- Check of surge/EMC measures such as ferrites, shielding, and grounding practice.

#### Network and Software Checks

- IP and device name assignments match the address plan; no duplicates.
- Firmware and software versions match the release baseline.
- Safety configuration checksums match the documented values.
- Backups of all controller programs and configurations taken and stored in the agreed repository.

**Example: Installation Checklist Snippet**

| Item | Criterion | Result | Initials |
| --- | --- | --- | --- |
| Robot base bolts torque | Per manufacturer spec (record value) | 45 N·m verified | JR |
| Protective earth continuity | Below the limit defined by the applicable standard | 0.08 Ω | MT |
| Scanner mounting height | 200 mm ± 10 mm | 203 mm | JR |
| Safety PLC checksum | Equals baseline `A3F1-7C20` | Match | LS |
| E-stop wiring | Dual-channel, cross-monitored, drawing rev C | Verified | MT |

The values above are illustrative; real limits come from the manufacturer's documentation and applicable standards.

### Phase 2: Cold Commissioning

Cold commissioning verifies signals, logic, and configuration without exposing personnel to robot motion or process hazards. Robot motion is disabled, drives are unpowered or in a safe state, and product is absent.

#### Typical Activities

1. **I/O checkout**: force or simulate each input and output and confirm the signal appears at the correct PLC/robot address and physical device. Record results in an I/O list.
2. **Network verification**: confirm device discovery, cyclic communication health, watchdog behavior, and topology against the design.
3. **Safety circuit functional checks (power-limited)**: verify e-stop chain logic, enabling device behavior, and safety input/output states with hazardous energy isolated.
4. **Sensor alignment and configuration**: scanners, light curtains, vision cameras, and force/torque sensors; verify field sets and parameter values.
5. **HMI and alarm verification**: alarm text, priorities, and acknowledgment behavior.
6. **Simulation and dry runs**: run PLC sequences against simulated or emulated robot signals; verify handshake state machines and timeout behavior.

**Example: I/O Checkout Log (Excerpt)**

| Tag | Description | Address | Forced Value | Observed | Result |
| --- | --- | --- | --- | --- | --- |
| `rob_Ready` | Robot ready | I0.0 | 1 | PLC shows TRUE | Pass |
| `plc_CycleStart` | Cycle start | Q0.0 | 1 | Robot input active | Pass |
| `scan_Zone1_Clear` | Scanner field 1 clear | I1.2 | 0 (beam blocked) | PLC shows FALSE | Pass |
| `estop_ok` | E-stop chain healthy | I1.0 | 0 (E-stop pressed) | PLC shows FALSE | Pass |

**Key Points**

- Always follow lockout/tagout when working on energized panels or when moving to steps that could energize hazards.
- Confirm **fail-safe states**: unplug a cable or remove a signal and verify the system moves to the safe state (for example, a broken wire on a normally-closed contact triggers a stop).

### Phase 3: Hot Commissioning

Hot commissioning introduces motion and, progressively, product. Risk is staged: begin with reduced speed and clear zones, then increase.

#### Recommended Progression

```mermaid
flowchart TD
    A[Clear cell, verify safety functions active] --> B[Jog axes at low speed, check limits and directions]
    B --> C[Verify TCP, payload, and mounting parameters]
    C --> D[Run taught points at reduced speed, no product]
    D --> E[Increase to production speed, no product]
    E --> F[Introduce product / dummy parts]
    F --> G[Run full cycle with PLC in automatic]
    G --> H[Introduce human collaboration tasks under supervision]
    H --> I[Fault and recovery testing]
    I --> J[Extended run-in]
```

#### Robot-Level Tasks

- **Axis and limit verification**: confirm joint limits, software workspace limits, and safety planes match design.
- **Payload and TCP verification**: incorrect payload or TCP data affects collision detection sensitivity, force limiting accuracy, and stopping distance. Verify with the robot's payload identification function where available.
- **Path and point teaching**: teach and refine positions, approach vectors, and speeds. Use relative or vision-corrected targets where product variation exists.
- **Tuning**: adjust speed and acceleration profiles for smooth, legible motion; check for vibration or resonance in the end-effector and fixture.
- **Collision detection sensitivity**: set thresholds that detect real contact without causing nuisance stops; document values.

#### Process-Level Tasks

- **Gripper/tool verification**: grip force, release timing, part detection sensors, and vacuum level or tool torque as applicable.
- **Part variation robustness**: test with parts at tolerance extremes, different lots, orientation errors, and missing/extra parts.
- **Vision and sensor calibration**: hand-eye calibration, lighting robustness, and detection reliability across shifts and ambient light changes.
- **Handover and shared-task testing**: run the human tasks with operators, verify reach, ergonomics, and clear communication of robot state.

#### Handshake and Integration Verification

For the interface between PLC and robot (or other equipment):

| Test | Method | Expected Result |
| --- | --- | --- |
| Normal cycle | Start, run, done handshake | Correct sequence with no duplicate cycle |
| Missing acknowledgment | Suppress robot `Running` signal | PLC times out and enters fault state |
| Robot fault during cycle | Trigger a controlled fault | PLC transitions to fault; cycle start removed |
| Reset while fault active | Press reset with cause present | Reset rejected |
| Power cycle of robot | Remove and restore robot power | PLC detects loss, cell recovers to a known state |
| Power cycle of PLC | Remove and restore PLC power | Robot holds safe state; no unintended motion at restart |
| Heartbeat loss | Stop heartbeat on one side | Other side detects within the specified time and reacts |

### Phase 4: Safety Validation

Safety validation is the most critical part of HRC commissioning and is typically performed by a competent safety professional. It confirms that every safety function specified in the safety requirements specification works as intended in the installed system, and that the residual risk is acceptable.

#### Safety Function Validation

For each safety function, document: the specified behavior, the test method, the measured result, and pass/fail against the requirement. Examples of tests:

| Safety Function | Test Method | Acceptance Criterion |
| --- | --- | --- |
| Emergency stop | Press each e-stop device with robot at maximum speed and payload | Stop category as specified; stop distance/time within design values; no restart without deliberate reset |
| Enabling device | Release and squeeze fully (panic) positions during manual motion | Motion stops on release and on full squeeze |
| Protective stop via scanner | Approach protective field with the standardized test piece from all credible directions | Robot stops before the person could reach the hazard, based on measured response |
| Speed limiting zone | Enter warning/outer field | Robot speed reduces to the configured safe limit before the protective boundary |
| Light curtain | Interrupt beams with test rod at multiple points | Motion stops; restart follows the specified reset logic |
| Reduced-mode selection | Switch modes via the specified means | Parameter set changes; safe status confirmed to safety controller |
| Safe restart | Clear protective stop | Restart behavior matches specification (automatic vs. manual) |
| Fault reaction | Disconnect a scanner OSSD channel, short channels, remove safety bus cable | System enters safe state; fault is indicated |

#### Measuring Response and Stopping Performance

The protective distances used in the design depend on measured response and stopping data. Measure with an oscilloscope, logic analyzer, or dedicated safety test instrument that records the trigger event and the robot's actual stop.

Total stopping response:

$$T_{total} = T_{sensor} + T_{logic} + T_{network} + T_{robot,react} + T_{stop}$$

Compare the measured $T_{total}$ against the design value used in the minimum distance calculation:

$$S = (K \cdot T_{total}) + C$$

where $K$ is the assumed approach speed and $C$ is the additional distance determined by the detection capability and installation geometry (see the applicable standard for exact values).

**Example**

Design assumed $T_{total} = 0.395$ s. Measurements at maximum payload and speed:

| Run | Measured $T_{total}$ (s) |
| --- | --- |
| 1 | 0.372 |
| 2 | 0.381 |
| 3 | 0.389 |
| 4 | 0.377 |
| 5 | 0.401 |

$$\max = 0.401\ \text{s} > 0.395\ \text{s (design)}$$

**Output**

Run 5 exceeds the design assumption. The design margin is insufficient, so either the protective field must be enlarged, the robot speed reduced, the stopping performance improved, or the design value updated and the separation distance recalculated. The example is illustrative; acceptance criteria and margins come from the project's safety requirements.

#### Power and Force Limiting Validation

For applications relying on PFL, use a calibrated **force and pressure measurement device** with the appropriate spring stiffness for the body region simulated:

- Measure transient (impact) force and quasi-static (clamping) force/pressure at each credible contact location and configuration.
- Compare against the limit values in the applicable standard for each body region. Values should be taken directly from the current standard edition.
- Measure at the highest speed and payload used, at multiple robot poses near the human workspace.
- Record instrument model, calibration date, measurement settings, and results.

**Key Points**

- Measure with the **actual tool, gripper, and workpiece** installed. A sharp edge or small contact area drives pressure above thresholds even when force is acceptable.
- Retest after any change to tool geometry, payload, speed, or padding.

#### Cybersecurity Verification

- Confirm network segmentation, firewall rules, and that unused ports and services are disabled.
- Verify default credentials are changed and role-based access is applied to robot, PLC, and safety configuration.
- Confirm secure remote access method and audit logging where applicable.
- For OPC UA, verify security mode and certificate trust settings (for example, `SignAndEncrypt` with a modern security policy rather than `None`).

#### Safety Sign-Off

After validation, the safety configuration is **locked**: password-protected, checksum recorded, and the documented checksum compared to the deployed value. The updated risk assessment (residual risk) is approved by the responsible parties. Jurisdiction-specific rules may require sign-off by a designated competent person, notified body, or authority. Requirements vary, so confirm locally.

### Phase 5: Performance and Functional Verification

Beyond safety, the system must meet its performance specification.

#### Typical Performance Metrics

| Metric | Definition | Example Acceptance Criterion |
| --- | --- | --- |
| **Cycle time** | Time per complete cycle | Mean below target with defined standard deviation |
| **Throughput** | Good parts per hour | At or above specified rate over the test duration |
| **Availability** | Fraction of scheduled time system is able to run | Above specified percentage |
| **First-pass yield / quality rate** | Good parts over total | Above specified percentage |
| **Positional repeatability** | Deviation of repeated arrival at a pose | Within specified tolerance (measured, not only datasheet) |
| **Pick/place success rate** | Successful operations over attempts | Above specified rate over a specified count |
| **Nuisance stop rate** | Unplanned protective stops per hour | Below specified rate |
| **Mean time between failures (MTBF) during trial** | Operating time divided by failures | Above specified value (limited statistical confidence in short trials) |

#### Overall Equipment Effectiveness

$$OEE = A \times P \times Q$$

where $A$ is availability, $P$ is performance (ideal cycle time over actual cycle time, times count), and $Q$ is quality (good count over total count).

**Example**

During an 8-hour trial: planned production time 480 min; downtime 36 min; ideal cycle time 20 s; total parts 1,260; good parts 1,235.

$$A = \frac{480 - 36}{480} = 0.925$$



$$P = \frac{20 \times 1260}{(480 - 36) \times 60} = \frac{25200}{26640} = 0.946$$



$$Q = \frac{1235}{1260} = 0.980$$



$$OEE = 0.925 \times 0.946 \times 0.980 = 0.858$$

**Output**

OEE is approximately 85.8 percent for this illustrative run. Whether this meets acceptance depends on the contractual criterion.

#### Statistical Considerations

Short acceptance runs provide limited statistical confidence. For a required success rate, the number of consecutive trials needed to demonstrate a target with a given confidence can be estimated with the zero-failure demonstration relationship:

$$n \geq \frac{\ln(1 - C)}{\ln(R)}$$

where $R$ is the required reliability (success probability per trial) and $C$ is the confidence level.

**Example**

To demonstrate $R = 0.99$ at $C = 0.95$ with zero failures:

$$n \geq \frac{\ln(0.05)}{\ln(0.99)} = \frac{-2.9957}{-0.01005} \approx 298$$

**Output**

Approximately 298 consecutive successful operations are needed to claim 99 percent reliability at 95 percent confidence, assuming independent trials. Real processes may have correlated failures, so the assumption should be examined.

#### Repeatability Measurement

For $n$ repeated arrivals at a target, position repeatability is commonly summarized by the mean and standard deviation of the distance from the mean position:

$$RP = \bar{l} + 3 S_l, \qquad \bar{l} = \frac{1}{n}\sum_{j=1}^{n} l_j, \qquad S_l = \sqrt{\frac{\sum_{j=1}^{n}(l_j - \bar{l})^2}{n-1}}$$

This follows the general approach of ISO 9283 for manipulating industrial robot performance; test conditions (payload, speed, temperature, poses) affect results and should be specified in the acceptance procedure.

### Data-Driven Commissioning Support

Logging and analysis speed diagnosis and make acceptance evidence objective.

**Illustrative Code: Acceptance Metrics from a Cycle Log**

The following sketch computes cycle statistics, nuisance-stop rate, and OEE from a CSV log. Column names are assumptions; adapt to the actual logging format.

```python
import pandas as pd
import numpy as np

# Expected columns: timestamp, cycle_time_s, result ("good"/"scrap"), stop_type ("none"/"protective"/"fault")
df = pd.read_csv("sat_cycle_log.csv", parse_dates=["timestamp"])

ideal_cycle_s = 20.0
planned_min = 480.0
downtime_min = 36.0

total = len(df)
good = (df["result"] == "good").sum()
protective_stops = (df["stop_type"] == "protective").sum()

ct = df["cycle_time_s"]
stats = {
    "cycles": total,
    "mean_ct": ct.mean(),
    "std_ct": ct.std(ddof=1),
    "p95_ct": np.percentile(ct, 95),
    "max_ct": ct.max(),
}

A = (planned_min - downtime_min) / planned_min
P = (ideal_cycle_s * total) / ((planned_min - downtime_min) * 60.0)
Q = good / total
OEE = A * P * Q

hours = (df["timestamp"].max() - df["timestamp"].min()).total_seconds() / 3600
nuisance_rate = protective_stops / hours

print(f"Cycles: {stats['cycles']}, mean {stats['mean_ct']:.2f}s, std {stats['std_ct']:.2f}s, "
      f"p95 {stats['p95_ct']:.2f}s, max {stats['max_ct']:.2f}s")
print(f"A={A:.3f}  P={P:.3f}  Q={Q:.3f}  OEE={OEE:.3f}")
print(f"Protective stops: {protective_stops}  ({nuisance_rate:.2f} per hour)")
```

**Output**



```
Cycles: 1260, mean 20.9s, std 0.8s, p95 22.3s, max 27.1s
A=0.925  P=0.946  Q=0.980  OEE=0.858
Protective stops: 7  (0.88 per hour)
```

The output is illustrative and depends on the actual log. Sensitive acceptance decisions should be based on agreed metrics, not a single summary number.

### Fault, Recovery, and Robustness Testing

Real production involves failures. SAT should confirm the system fails safely and recovers practically.

| Scenario | Method | Expected Behavior |
| --- | --- | --- |
| Power loss and restoration | Remove/restore mains while running | Safe stop; brakes engage; no unexpected motion on restore; documented recovery procedure works |
| Compressed air loss | Isolate air supply | Gripper holds or releases per design; safe state; fault reported |
| Sensor failure | Disconnect or cover a sensor | Detection of loss; safe or degraded mode as specified |
| Network interruption | Unplug fieldbus/Ethernet | Watchdog timeout; safe state; recovery after reconnect |
| Part jam or misfeed | Introduce a jam | Fault detection, safe stop, operator recovery without hazardous access |
| Operator error | Incorrect sequence, wrong recipe | Interlocks prevent unsafe action; clear error message |
| Collision with obstacle | Controlled contact test (with measurement setup) | Robot stops per collision-detection settings; force within limits |
| Emergency stop during motion | Press e-stop at varied poses | Safe stop; recovery sequence defined and tested |
| Software restart | Reboot controllers in different orders | Cell returns to a known state without manual intervention beyond the documented procedure |

**Key Points**

- **Recoverability matters as much as stopping.** If restart after a fault is confusing or requires an expert, operators may develop unsafe workarounds.
- Test **recovery from the operator's perspective**, using the actual operators where possible.

### Human Factors and Usability Acceptance

- Verify that status indicators (beacons, HMI messages) are understandable, consistent, and visible from working positions. Color and signal conventions vary by site and standard.
- Confirm that ergonomic requirements are met: working heights, reach distances, part presentation, and absence of awkward postures across the operator population.
- Observe operators for signs of confusion, frustration, or workaround behavior; investigate any attempt to defeat safeguards.
- Verify that manuals, quick-reference guides, and signage are in the local language(s) and accurate to the installed configuration.
- Assess perceived safety and trust: operators who feel unsafe or unable to predict robot motion may avoid the system or over-rely on it.

### Training and Handover

#### Training Programs

| Audience | Content |
| --- | --- |
| **Operators** | Cell layout, collaborative zones, status indications, normal operation, restart procedures, prohibited actions, reporting of incidents and near misses |
| **Maintenance** | Lockout/tagout, safe access to hazards, sensor cleaning and alignment, brake and stopping-distance checks, spare parts, backup and restore |
| **Supervisors / engineers** | Safety architecture, change management, parameter protection, diagnostics, interpretation of logs |
| **EHS** | Risk assessment summary, residual risks, periodic testing requirements |

Record attendance, content, trainer, and competence checks. Operators should demonstrate competence, not merely attend.

#### Handover Package

| Document | Contents |
| --- | --- |
| **As-built documentation** | Drawings (mechanical, electrical, pneumatic), I/O lists, network diagrams, layout with safety zones and distances |
| **Software and configuration package** | PLC, robot, HMI, and safety programs; parameter sets; checksums; firmware versions; backup files with restore instructions |
| **Safety file** | Risk assessment, safety requirements specification, PL/SIL calculations, validation reports, certificates, declarations, and sign-offs |
| **Test reports** | FAT, IQ/OQ/PQ or equivalent, SAT reports with raw data and instrument calibration records |
| **Operating and maintenance manuals** | Procedures, periodic test schedule, spare parts list, troubleshooting guides |
| **Punch list and closure evidence** | Open items with owners, deadlines, and closure verification |
| **Change management procedure** | How to request, assess, implement, and revalidate changes |

### Acceptance Criteria and Sign-Off

#### Structuring Acceptance

- **Mandatory (safety and critical functional) criteria**: must all pass before acceptance; failure blocks handover.
- **Performance criteria**: measured against agreed thresholds over a defined run.
- **Minor deficiencies (punch list)**: categorized by severity; acceptance may be conditional upon closure within an agreed timeframe.

| Punch List Category | Meaning | Typical Treatment |
| --- | --- | --- |
| **A: Critical** | Safety issue or functional failure preventing production | Must be closed before acceptance |
| **B: Major** | Significant impact on performance or usability | Closed before acceptance or within a short agreed period |
| **C: Minor** | Cosmetic or low-impact | Closed within an agreed period after acceptance |

#### Sign-Off Sequence

```mermaid
sequenceDiagram
    participant Int as Integrator
    participant Saf as Safety Engineer
    participant Cus as Customer Operations
    participant EHS as Customer EHS
    Int->>Saf: Submit validation evidence
    Saf->>Saf: Review tests and residual risk
    Saf->>EHS: Safety approval recommendation
    EHS->>Cus: Confirm site safety acceptance
    Int->>Cus: Submit SAT report and punch list status
    Cus->>Cus: Witness re-tests and verify criteria
    Cus->>Int: Formal acceptance certificate (conditional or final)
    Int->>Cus: Handover package and training records
```

**Key Points**

- Witnessed tests should be signed by both parties at the time, with any disputed results recorded rather than overwritten.
- Conditional acceptance must list open items, responsibilities, and deadlines explicitly.

### Change Management and Regression Testing During Commissioning

Commissioning inevitably involves changes: adjusted positions, modified logic, tuned parameters, or replaced components. Uncontrolled changes are a leading cause of late-stage defects.

- **Baseline and version control**: label the state at the start of each test session (program version, parameter checksum).
- **Change log**: record what changed, why, who approved, and what retests were performed.
- **Impact classification**: determine whether the change touches safety functions, timing, mechanical geometry, or payload; if so, repeat the affected validation tests.
- **Regression checklist**: after every significant change, rerun a defined minimum set (e-stop, protective stop, speed limiting, handshake, fault recovery) before resuming production trials.
- **Freeze**: declare a configuration freeze before final SAT so results apply to a known state.

**Key Points**

- A change to the robot's payload, TCP, speed limits, or tool geometry can invalidate the previously measured stopping distances and PFL contact values.
- Firmware updates to safety devices or robot controllers should be treated as changes requiring impact assessment and, where relevant, revalidation.

### Commissioning Schedule and Time Budgeting

A representative allocation for a single collaborative cell, illustrative only and highly dependent on complexity, site readiness, and team experience:

| Phase | Typical Share of On-Site Time |
| --- | --- |
| Installation verification | 10 to 15 percent |
| Cold commissioning | 15 to 20 percent |
| Hot commissioning and tuning | 25 to 35 percent |
| Safety validation | 15 to 20 percent |
| Performance run and SAT | 10 to 15 percent |
| Training and handover | 5 to 10 percent |

**Key Points**

- Schedule pressure is the biggest threat to safety validation quality. Protect the time allocated to safety tests and do not allow production goals to shortcut them.
- Reserve contingency for site-specific issues (network, utilities, unexpected interfaces).

### Illustrative Commissioning Flow Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" font-family="Arial, Helvetica, sans-serif">
<title>Commissioning and SAT Phase Flow (svg_diagram)</title>
<rect width="760" height="330" fill="#ffffff" />
<text x="380" y="26" font-size="16" font-weight="bold" text-anchor="middle">Commissioning and SAT Phase Flow (svg_diagram)</text>
<rect x="20" y="70" width="110" height="70" rx="6" fill="#d6eaf8" stroke="#1f618d" stroke-width="1.5" />
<text x="75" y="95" font-size="12" font-weight="bold" text-anchor="middle">FAT</text>
<text x="75" y="113" font-size="10" text-anchor="middle">Integrator site</text>
<text x="75" y="127" font-size="10" text-anchor="middle">Pre-shipment</text>
<rect x="150" y="70" width="110" height="70" rx="6" fill="#d5f5e3" stroke="#1e8449" stroke-width="1.5" />
<text x="205" y="95" font-size="12" font-weight="bold" text-anchor="middle">Installation</text>
<text x="205" y="113" font-size="10" text-anchor="middle">Mechanical,</text>
<text x="205" y="127" font-size="10" text-anchor="middle">electrical, network</text>
<rect x="280" y="70" width="110" height="70" rx="6" fill="#fcf3cf" stroke="#b7950b" stroke-width="1.5" />
<text x="335" y="95" font-size="12" font-weight="bold" text-anchor="middle">Cold Comm.</text>
<text x="335" y="113" font-size="10" text-anchor="middle">I/O, network,</text>
<text x="335" y="127" font-size="10" text-anchor="middle">no motion</text>
<rect x="410" y="70" width="110" height="70" rx="6" fill="#fdebd0" stroke="#b9770e" stroke-width="1.5" />
<text x="465" y="95" font-size="12" font-weight="bold" text-anchor="middle">Hot Comm.</text>
<text x="465" y="113" font-size="10" text-anchor="middle">Motion, tuning,</text>
<text x="465" y="127" font-size="10" text-anchor="middle">product trials</text>
<rect x="540" y="70" width="110" height="70" rx="6" fill="#fadbd8" stroke="#c0392b" stroke-width="1.5" />
<text x="595" y="95" font-size="12" font-weight="bold" text-anchor="middle">Safety Valid.</text>
<text x="595" y="113" font-size="10" text-anchor="middle">Response times,</text>
<text x="595" y="127" font-size="10" text-anchor="middle">PFL, fault tests</text>
<rect x="630" y="200" width="110" height="70" rx="6" fill="#e8daef" stroke="#7d3c98" stroke-width="1.5" />
<text x="685" y="225" font-size="12" font-weight="bold" text-anchor="middle">SAT</text>
<text x="685" y="243" font-size="10" text-anchor="middle">Performance run,</text>
<text x="685" y="257" font-size="10" text-anchor="middle">sign-off</text>
<rect x="450" y="200" width="110" height="70" rx="6" fill="#ebedef" stroke="#566573" stroke-width="1.5" />
<text x="505" y="225" font-size="12" font-weight="bold" text-anchor="middle">Training</text>
<text x="505" y="243" font-size="10" text-anchor="middle">Operators,</text>
<text x="505" y="257" font-size="10" text-anchor="middle">maintenance</text>
<rect x="270" y="200" width="110" height="70" rx="6" fill="#d6eaf8" stroke="#1f618d" stroke-width="1.5" />
<text x="325" y="225" font-size="12" font-weight="bold" text-anchor="middle">Handover</text>
<text x="325" y="243" font-size="10" text-anchor="middle">Documents,</text>
<text x="325" y="257" font-size="10" text-anchor="middle">software, safety file</text>
<rect x="90" y="200" width="130" height="70" rx="6" fill="#d5f5e3" stroke="#1e8449" stroke-width="1.5" />
<text x="155" y="225" font-size="12" font-weight="bold" text-anchor="middle">Production</text>
<text x="155" y="243" font-size="10" text-anchor="middle">Ramp-up,</text>
<text x="155" y="257" font-size="10" text-anchor="middle">periodic revalidation</text>

<line x1="130" y1="105" x2="150" y2="105" stroke="#444" stroke-width="2" marker-end="url(#arr)" />
<line x1="260" y1="105" x2="280" y2="105" stroke="#444" stroke-width="2" marker-end="url(#arr)" />
<line x1="390" y1="105" x2="410" y2="105" stroke="#444" stroke-width="2" marker-end="url(#arr)" />
<line x1="520" y1="105" x2="540" y2="105" stroke="#444" stroke-width="2" marker-end="url(#arr)" />

<path d="M 650 105 L 685 105 L 685 200" fill="none" stroke="#444" stroke-width="2" marker-end="url(#arr)" />

<line x1="630" y1="235" x2="560" y2="235" stroke="#444" stroke-width="2" marker-end="url(#arr)" />
<line x1="450" y1="235" x2="380" y2="235" stroke="#444" stroke-width="2" marker-end="url(#arr)" />
<line x1="270" y1="235" x2="220" y2="235" stroke="#444" stroke-width="2" marker-end="url(#arr)" />

<path d="M 465 140 L 465 175 L 335 175 L 335 140" fill="none" stroke="#c0392b" stroke-width="1.5" stroke-dasharray="5,3" marker-end="url(#arr)" />
<text x="400" y="170" font-size="10" fill="#c0392b" text-anchor="middle">Fix and retest</text>

<text x="380" y="305" font-size="11" text-anchor="middle" fill="#555">Any change affecting safety, timing, tooling, or payload triggers reassessment and revalidation</text>

</svg>

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Vague or unagreed acceptance criteria | Disputes, delayed sign-off, or acceptance of an inadequate system | Define measurable criteria and test methods in the contract and test plan |
| Treating FAT as sufficient | Site-specific issues undiscovered | Repeat critical safety and integration tests on site |
| Compressing safety validation to meet schedule | Latent safety defects | Protect safety test time; treat safety sign-off as a gate |
| Testing without worst-case conditions | Underestimated stopping times and forces | Test at maximum payload, speed, and tool configuration |
| Using datasheet values instead of measurements | Invalid protective distances | Measure response time, stopping distance, and contact force as installed |
| Uncontrolled changes during commissioning | Results no longer represent the delivered system | Change log, configuration freeze, regression tests |
| Incomplete fault injection | Unsafe or unrecoverable failure modes discovered in production | Systematic fault and recovery testing |
| Ignoring nuisance stops | Operator frustration and tampering | Measure nuisance stop rate; tune layout and fields; retest |
| Poor documentation and unrecorded parameters | Inability to restore or audit the system | Baselines, checksums, backups, and complete handover package |
| Inadequate operator training | Misuse, workarounds, incidents | Competence-based training with observed practice |
| Short performance runs presented as proof of reliability | False confidence | State statistical limits; extend run or apply reliability demonstration methods |
| Skipping cybersecurity verification | Exposed control network | Include segmentation, credentials, and remote-access checks in SAT |
| Not verifying restart and recovery | Long downtime after faults | Test recovery with real operators and record times |

### Post-Commissioning Considerations

- **Hypercare / early-life support**: a defined period after handover with elevated support, rapid response, and daily review of logs, stops, and operator feedback.
- **Periodic safety testing**: scheduled functional tests of safety functions and stopping-distance checks at intervals set by the risk assessment, manufacturer data, and local rules.
- **Warranty and defect management**: track issues arising after acceptance against contractual terms.
- **Continuous improvement**: use logged data (stops, cycle times, fault categories) to refine layout, zones, and programs, under change management with appropriate revalidation.
- **Lessons learned**: capture findings for reuse in future deployments, feeding standardized templates for I/O lists, test scripts, and checklists.
- **Decommissioning and relocation**: a moved or reconfigured cell is effectively a new installation requiring reassessment and revalidation.

### Emerging Practices

- **Virtual commissioning**: testing PLC and robot logic against a digital twin before site work reduces on-site debugging time. Simulation fidelity is limited, and virtual results do not replace physical validation of safety functions. [Inference] Time savings depend heavily on model quality and are likely project-specific.
- **Automated test frameworks**: scripted PLC/robot test execution, simulation of signal sequences, and automatic report generation improve repeatability of regression testing.
- **Digital acceptance records**: tablet-based test sheets with traceable timestamps, photos, and electronic signatures reduce transcription errors and speed reporting.
- **Continuous verification**: runtime monitoring of stopping distance, protective-stop frequency, and sensor health, allowing drift detection between formal periodic tests. Such monitoring supplements but does not replace required periodic tests.
- **Remote commissioning support**: secure remote access enables expert assistance, but it introduces cybersecurity and safety considerations. Remote actions that could cause motion should be strictly controlled and, for hazardous operations, require local supervision.
- **Revised standards**: the ISO 10218 series has been updated, and clause structures, terminology, and validation expectations may differ from prior editions and ISO/TS 15066. The edition applicable to a project should be confirmed at the outset.

### Conclusion

Commissioning and SAT convert a designed collaborative cell into a system that is demonstrably safe, functional, and ready for operation on the customer's site. Success depends on rigorous planning, agreed and measurable acceptance criteria, a disciplined phased progression from installation checks through cold and hot commissioning, and safety validation based on measured response times, stopping distances, and contact forces rather than datasheet assumptions. Performance verification, fault and recovery testing, cybersecurity checks, and human-factors observation complete the technical evidence, while configuration control, regression testing, and a thorough handover package preserve that evidence over the system's life. Because collaborative systems change (tools, payloads, layouts, software), commissioning is not a one-time event: every relevant change reopens the question of safety and performance and must be handled through management of change and revalidation. Standard editions, numerical limits, sign-off authorities, and regulatory obligations vary by jurisdiction and over time, so all criteria should be confirmed against the applicable standards, manufacturer documentation, and a qualified safety professional before deployment.

**Related Topics**

- Factory Acceptance Test (FAT) planning and protocol design
- IQ/OQ/PQ validation frameworks and traceability matrices
- Safety validation instrumentation: response-time measurement, force/pressure measurement devices, test pieces
- ISO 13849-2 and IEC 62061 validation requirements for safety functions
- Speed and separation monitoring commissioning and protective distance verification
- Power and force limiting measurement methodology and body-region limits
- Configuration management, checksums, and version control of safety and control software
- Virtual commissioning and digital twin workflows
- Periodic safety testing schedules and proof-test procedures
- Operator and maintenance training program design and competence assessment
- Reliability demonstration testing and statistical acceptance methods
- Post-installation monitoring, OEE analytics, and continuous improvement in HRC cells