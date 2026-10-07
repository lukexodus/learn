## Case Study: Industrial Robot Incident Investigations


### Purpose and Scope

This case study shows how Verification & Validation (V&V) principles apply retrospectively when an industrial robot incident occurs. An incident investigation is V&V in reverse: instead of proving before deployment that a system meets its requirements, the investigator reconstructs which requirement, hazard analysis, verification activity, or validation assumption failed, and why it went undetected.

The material covers:

- Incident taxonomy and typical failure patterns
- Governing standards and regulatory context
- A structured investigation methodology
- Evidence collection and forensic data analysis
- Root cause analysis (RCA) techniques
- Two composite worked case studies
- Translating findings into V&V improvements
- Reporting and organizational learning

**Note:** The case studies below are **composite scenarios** built from common patterns reported in public safety literature. They are illustrative, not accounts of specific real events. Standards editions, regulatory thresholds, and reporting requirements vary by jurisdiction and change over time; verify against current documents.

---

### Foundational Concepts

#### Key Terminology

| Term | Definition |
| --- | --- |
| **Incident** | An unplanned event that caused, or could have caused, harm or damage |
| **Accident** | An incident that resulted in injury, illness, or significant damage |
| **Near miss** | An incident with no harm but with credible potential for harm |
| **Hazard** | A potential source of harm |
| **Risk** | Combination of the probability of harm and its severity |
| **Root cause** | The most fundamental cause that, if corrected, would prevent recurrence |
| **Contributing factor** | A condition that increased likelihood or severity but was not sufficient alone |
| **Safety function** | A function whose failure increases risk (e.g., protective stop, speed and separation monitoring) |
| **Performance Level (PL)** | Discrete level (a to e) of a safety function's ability to perform under foreseeable conditions (ISO 13849-1) |
| **Safety Integrity Level (SIL)** | Discrete level (1 to 4) of safety function integrity (IEC 61508 / IEC 62061) |

#### Why Robot Incidents Differ from Generic Software Incidents

Industrial robots are cyber-physical systems. An investigation must consider:

1. **Energy transfer**: Kinetic energy of the manipulator, end-effector, and payload, plus stored energy (gravity on a vertical axis, pneumatic or hydraulic accumulators, springs).
2. **Human-robot interaction**: Access during teaching, maintenance, recovery from faults, and cleaning are the phases where most serious injuries historically occur, rather than normal automatic operation.
3. **Layered protection**: Safety depends on engineered controls (guards, interlocks, safety-rated controllers), procedural controls (lockout/tagout), and human factors (training, supervision).
4. **Integration-level hazards**: The robot may be compliant with its own standard while the *cell* (robot + tooling + conveyors + fixtures + peripherals) is not.

---

### Governing Standards and Regulatory Context

**Key Points**

- Robot safety is layered: the robot manufacturer's standard, the integrator's cell standard, and machinery-level and functional safety standards all apply.
- Investigators should map each finding to the specific clause that was, or should have been, satisfied.

| Standard | Focus |
| --- | --- |
| ISO 10218-1 | Safety requirements for industrial robots (manufacturer) |
| ISO 10218-2 | Safety requirements for robot systems, integration, and installation (integrator) |
| ISO/TS 15066 | Collaborative robot operation (force/pressure limits, four collaborative modes) |
| ISO 13849-1 / -2 | Safety-related parts of control systems: PL, categories, validation |
| IEC 62061 | Functional safety of machinery control systems (SIL-based) |
| IEC 61508 | Generic functional safety of E/E/PE systems |
| ISO 12100 | General principles for risk assessment and risk reduction |
| ISO 13855 | Positioning of safeguards with respect to approach speeds of body parts |
| ISO 14119 | Interlocking devices associated with guards |
| ISO 13850 | Emergency stop function |
| ANSI/RIA R15.06 | US adoption of ISO 10218 (with national differences) |
| IEC 60204-1 | Electrical equipment of machines |

**Regulatory reporting** (illustrative, jurisdiction dependent): in the United States, workplace fatalities and certain serious injuries must be reported to OSHA within short statutory windows; in the EU, the Machinery Directive/Regulation and national occupational safety authorities apply. Investigators should confirm current obligations with legal counsel.

---

### Incident Taxonomy

#### By Operating Mode at Time of Incident

| Mode | Typical Incident Pattern |
| --- | --- |
| Automatic production | Unexpected motion, guard bypass, fixture or payload ejection |
| Manual/teach (reduced speed) | Enabling device misuse, unintended motion due to program error |
| Maintenance/servicing | Energy not isolated, unexpected restart, stored energy release |
| Fault recovery/clearing jams | Operator enters cell while robot is in a "paused" not "safe" state |
| Commissioning/integration | Untested logic, disabled safety functions left disabled |
| Collaborative operation | Exceeding force/pressure limits, incorrect body region assumptions |

#### By Failure Category

1. **Hardware failure**: brake failure, encoder fault, contactor welding, cable damage.
2. **Software/logic failure**: incorrect interlock logic, race conditions, unhandled state transitions, incorrect restart behavior.
3. **Specification/design failure**: hazards omitted from risk assessment, wrong PL determined.
4. **Integration failure**: mismatch between robot controller and cell PLC, safety signal wiring errors.
5. **Procedural/human failure**: bypassed interlocks, missing lockout/tagout, inadequate training.
6. **Organizational failure**: production pressure, weak change management, missing audits.

---

### Investigation Methodology

#### Phased Process

```mermaid
flowchart TD
    A[Incident Occurs] --> B[Immediate Response and Scene Safety]
    B --> C[Preserve Evidence and Secure Scene]
    C --> D[Notify Authorities and Stakeholders]
    D --> E[Assemble Investigation Team]
    E --> F[Collect Evidence: Physical, Digital, Testimonial, Documentary]
    F --> G[Reconstruct Timeline]
    G --> H[Analyze: Causal Factors and Root Causes]
    H --> I[Test Hypotheses: Reproduction and Simulation]
    I --> J{Hypothesis Confirmed?}
    J -- No --> H
    J -- Yes --> K[Identify V and V Gaps]
    K --> L[Define Corrective and Preventive Actions]
    L --> M[Verify Corrective Actions]
    M --> N[Report and Share Lessons Learned]
```

#### Phase 1: Immediate Response and Scene Preservation

**Priorities in order:**

1. Care for the injured and call emergency services.
2. Make the hazard safe (remove energy) **without destroying evidence**.
3. Secure the scene and restrict access.
4. Document the as-found state before any change.

**Critical evidence-preservation rules:**

- Do **not** power-cycle the controller if avoidable. Volatile memory (event logs, I/O state, error buffers) may be lost.
- Photograph or video the cell, including the position of the robot, tooling, guards, interlock devices, key switches, enabling devices, and mode selector.
- Record the position of every selector switch, E-stop button (latched or released), and safety-related key.
- Preserve the teach pendant state and any program open on it.
- If de-energization is required for safety, document *how* and *when* it was done.

#### Phase 2: Team Composition

A competent investigation team typically includes:

- Safety engineer (functional safety competent)
- Robot controls/programming specialist
- Electrical/PLC engineer
- Mechanical engineer
- Human factors specialist
- Operations/maintenance representative
- Independent lead investigator (not involved in the design or operation of the cell)
- Regulator or insurer representative, where required

**Key Point:** Independence matters. Investigators who designed or commissioned the cell have an inherent conflict of interest in assessing its verification adequacy.

#### Phase 3: Evidence Collection

| Evidence Class | Examples | Notes |
| --- | --- | --- |
| **Physical** | Guards, interlock switches, light curtains, E-stop devices, brakes, cabling, end-effector | Tag, photograph, chain-of-custody; do not test destructively until documented |
| **Digital** | Controller event logs, alarm history, safety PLC diagnostics, network captures, HMI logs, backup images | Image before any modification; hash images |
| **Documentary** | Risk assessment, safety requirements spec, PL/SIL calculations, validation reports, FAT/SAT records, wiring diagrams, change records, maintenance logs, LOTO procedures | Check revision history against as-built state |
| **Testimonial** | Operators, maintenance staff, supervisors, integrator personnel | Interview separately; use open questions; avoid leading |
| **Environmental** | Lighting, noise, layout, floor markings, production schedule | Context for human factors analysis |

**Chain of custody** should record who collected each item, when, where it is stored, and every transfer.

---

### Digital Forensics for Robot Systems

#### Data Sources

- **Robot controller logs**: alarm/error history, motion logs, program execution trace, mode changes, speed overrides, I/O change logs.
- **Safety controller/safety PLC**: diagnostic buffers, input discrepancy events, forced or bypassed inputs, safety program checksum.
- **Cell PLC**: interlock state, sequence step, communication timeouts.
- **Industrial network**: fieldbus diagnostics (e.g., PROFIsafe/CIP Safety telegram errors), packet captures if available.
- **Vision/sensor systems**: last frames or detection results before the event.
- **Access control and production systems (MES)**: badge scans, shift data, production rates.

#### Timeline Reconstruction

Synchronize timestamps across sources. Clock drift between the robot controller, PLC, and HMI is common; establish offsets using a shared event (e.g., an E-stop press visible in every log).

**Example: Time-aligned event table**

| T (s, aligned) | Source | Event |
| --- | --- | --- |
| -12.4 | Cell PLC | Operator requests door release (part jam) |
| -11.9 | Safety PLC | Guard door input channel A opens |
| -11.9 | Safety PLC | Guard door input channel B opens (discrepancy 0 ms) |
| -11.7 | Robot controller | Protective stop category 2 triggered |
| -6.0 | Robot controller | Mode selector: AUTO (unchanged) |
| -3.2 | Cell PLC | Operator requests "resume" via HMI |
| -3.1 | Robot controller | Protective stop reset accepted |
| 0.0 | Robot controller | Axis 2 motion begins |
| +0.8 | Safety PLC | Guard door input remains open |
| +1.1 | Robot controller | Contact detection / overcurrent alarm |

Reading this table, an investigator would immediately ask why a protective-stop reset was accepted while the guard door input remained open. That points to a reset/restart logic defect, which is a verifiable, testable hypothesis.

#### Example: Scripted Log Correlation (Python)

```python
import pandas as pd

# Load exported logs (CSV exports from controller, safety PLC, cell PLC)
robot = pd.read_csv("robot_events.csv", parse_dates=["timestamp"])
splc  = pd.read_csv("safety_plc_diag.csv", parse_dates=["timestamp"])
cplc  = pd.read_csv("cell_plc_events.csv", parse_dates=["timestamp"])

# Apply clock offsets estimated from a shared anchor event (E-stop press)
robot["timestamp"] += pd.Timedelta(milliseconds=-230)
cplc["timestamp"]  += pd.Timedelta(milliseconds=+118)

robot["source"], splc["source"], cplc["source"] = "ROBOT", "SAFETY_PLC", "CELL_PLC"
merged = pd.concat([robot, splc, cplc]).sort_values("timestamp").reset_index(drop=True)

# Window around the incident
t0 = pd.Timestamp("2025-03-14 10:42:31.400")
window = merged[(merged.timestamp > t0 - pd.Timedelta(seconds=15)) &
                (merged.timestamp < t0 + pd.Timedelta(seconds=5))]

window["t_rel_s"] = (window.timestamp - t0).dt.total_seconds()
print(window[["t_rel_s", "source", "event"]].to_string(index=False))
```

**Output** (abbreviated, illustrative):



```
 t_rel_s     source                          event
   -11.9 SAFETY_PLC       GUARD_DOOR_CH_A_OPEN
   -11.7      ROBOT       PROTECTIVE_STOP_CAT2
    -3.1      ROBOT       PSTOP_RESET_ACCEPTED
     0.0      ROBOT       AXIS2_MOTION_START
     0.8 SAFETY_PLC       GUARD_DOOR_CH_A_OPEN (persisting)
```

**Caveat:** Exports, timestamp resolution, and event naming differ by vendor and firmware version. Validate parsing against known reference events before drawing conclusions.

---

### Root Cause Analysis Techniques

#### Comparison of Techniques

| Technique | Strength | Limitation |
| --- | --- | --- |
| **5 Whys** | Fast, simple | Tends toward a single linear chain; can stop at human error |
| **Fault Tree Analysis (FTA)** | Explicit logic of causes; quantifiable | Requires known failure modes; static |
| **Ishikawa (Fishbone)** | Brainstorming across categories | Not causal logic; can be shallow |
| **Barrier analysis / Swiss cheese** | Shows which defenses failed | Needs a well-defined barrier list |
| **STAMP/CAST** | Systemic; models control structure and flawed feedback | Steeper learning curve |
| **AcciMap / Rasmussen risk management framework** | Organizational and regulatory layers | Qualitative |
| **Change analysis** | Compares "before" and "after" states | Requires reliable baseline |
| **ECFA / MES (events and causal factors)** | Visual event chains | Can become large |

#### Fault Tree Example

Top event: *Robot moves while a person is inside the guarded area.*

```mermaid
flowchart TD
    TOP[Robot moves while person inside cell]
    TOP --> G1{AND}
    G1 --> A[Person inside guarded area]
    G1 --> B[Robot commanded to move]

    A --> A1{OR}
    A1 --> A2[Entered via door during jam clearing]
    A1 --> A3[Entered via bypassed interlock]

    B --> B1{OR}
    B1 --> B2[Automatic restart accepted while guard open]
    B1 --> B3[Operator resume command via HMI]
    B1 --> B4[Spurious motion command from PLC fault]

    B2 --> B2a[Reset logic ignores guard state]
    B2 --> B2b[Safety input muted or forced]
```

**Reading the tree:** Both branches of the AND gate must be true. Eliminating either "person inside" (physical prevention) or "robot commanded to move" (restart prevention) breaks the top event. Layered defenses target both.

#### Barrier Analysis Table

| Barrier | Intended Function | Status at Incident | Failure Mode |
| --- | --- | --- | --- |
| Fixed guard | Prevent access | Present | N/A |
| Interlocked door | Stop robot on opening | Operated correctly | N/A |
| Restart interlock | Prevent motion while door open | **Failed** | Reset logic did not check door state |
| Lockout/tagout | Isolate energy for entry | **Not applied** | Procedure not required for "quick" jam clearing |
| Training | Ensure safe practice | **Ineffective** | Not covering jam clearing in AUTO |
| Trapped-key / presence sensing | Confirm cell empty before restart | **Absent** | Not identified in risk assessment |

#### Systemic Analysis with STAMP/CAST

STAMP treats safety as a control problem. CAST examines, for each component in the control structure, the following:

1. Safety-related responsibilities and constraints
2. Controls and feedback that were in place
3. Process model flaws (what the controller believed vs. reality)
4. Contextual factors and coordination failures

**Example process-model flaw:** The cell PLC believed "cell empty" because the door sensor reported closed at last check, while the safety PLC had already latched an open-door event. The two controllers held inconsistent process models of the same physical state.

---

### Worked Case Study A: Unexpected Restart During Jam Clearing (Composite)

#### Scenario

A machine-tending cell loads castings into a CNC machine. A part jams in a gripper. The operator opens the interlocked cell door, triggering a protective stop. The operator reaches in to clear the part. A supervisor at the HMI, seeing the cell "paused" and unaware of the entry, presses "Resume." The robot resumes its cycle and strikes the operator.

#### Findings from the Investigation

1. **Immediate cause**: Robot motion resumed while a person was in the hazard zone.
2. **Direct technical cause**: The protective stop reset and cycle-resume sequence did not verify that the guard interlock was closed.
3. **V&V gap 1 (Verification)**: Safety requirements specified "opening the door shall cause a protective stop," but no requirement stated "restart shall be prevented while the door is open," and no test checked for it.
4. **V&V gap 2 (Validation)**: Validation testing exercised the door-open stop but never the sequence *door open, reset, resume*. Test cases followed the nominal path rather than foreseeable misuse.
5. **Risk assessment gap**: Jam clearing was treated as an "exceptional" task and was not evaluated, despite occurring several times per shift.
6. **Organizational factor**: A production metric rewarded uptime and implicitly discouraged full lockout for short interventions.

#### Corrective Action Verification

**Example: Requirement and test derived from the finding**

| ID | Requirement | Verification Method |
| --- | --- | --- |
| SR-041 | Manipulator motion shall not be enabled while any guard interlock input is in the open state | Test, inspection of safety logic |
| SR-042 | Restart after a protective stop shall require a deliberate local reset located outside the guarded area with full view of the cell | Test, inspection |
| SR-043 | Reset shall be rejected if guard state is open, regardless of source (HMI, PLC, pendant) | Test (negative testing), fault injection |

```python
# Example pytest-style verification against a cell simulator/HIL rig
import pytest

@pytest.mark.parametrize("reset_source", ["HMI", "PLC", "PENDANT", "FIELDBUS"])
def test_reset_rejected_while_guard_open(cell_sim, reset_source):
    cell_sim.set_mode("AUTO")
    cell_sim.open_guard_door()
    assert cell_sim.robot_state() == "PROTECTIVE_STOP"

    cell_sim.request_reset(source=reset_source)
    cell_sim.request_resume(source=reset_source)

    assert cell_sim.robot_state() == "PROTECTIVE_STOP"
    assert not cell_sim.axes_enabled()
    assert cell_sim.last_reject_reason() == "GUARD_OPEN"
```

**Note:** The above assumes a simulator or hardware-in-the-loop (HIL) rig exposing these interfaces. Verification of safety functions on the real cell must also be performed and documented, since simulator fidelity is limited.

---

### Worked Case Study B: Collaborative Robot Contact Exceeds Allowable Limits (Composite)

#### Scenario

A collaborative robot assists with screw driving. Power and force limiting (PFL) was configured following a generic assumption of transient contact with the forearm. In practice, the fixture geometry allowed the operator's hand to be pinned between the tool and a rigid fixture (clamping), and the tool held a sharp screw bit. The operator sustained a soft-tissue injury.

#### Findings

1. **Direct cause**: Contact force and pressure exceeded the tolerable range for the affected body region, and the pinch configuration made contact quasi-static (clamping) rather than transient.
2. **Design gap**: The risk assessment relied on the robot's built-in force limit rather than evaluating the *application* (tool geometry, fixture, payload, speed, approach direction).
3. **Verification gap**: No contact force/pressure measurement had been performed with a calibrated measurement device at the relevant body locations.
4. **Validation gap**: The claim "the cobot is inherently safe" was accepted without application-level validation.
5. **Change management gap**: A tool change (sharper bit, higher payload) after initial validation was not re-assessed.

#### Physics of the Analysis

Transient and quasi-static contact are treated differently. Where a human body region can be clamped, allowable values are typically lower than for free (transient) contact. The energy at impact can be approximated as:

$$E_k = \tfrac{1}{2} m_{\text{eff}} v^2$$

where $m_{\text{eff}}$ is the effective mass of the moving system (robot and payload) reduced to the contact point, and $v$ is the relative speed at contact. Pressure at the contact surface is:

$$p = \frac{F}{A}$$

Reducing tool contact area $A$ raises pressure $p$ for the same force $F$, which is why a sharp tool can exceed limits even when force is within range.

**Key Points**

- Limits in ISO/TS 15066 are body-region specific. Consult the current edition and any successor documents for exact values.
- Measurement uses a force/pressure measuring device with defined spring constants representing body region stiffness. Measured values are compared against the region-specific limits.
- Pressure, not only force, must be evaluated wherever tool geometry concentrates contact.

**Example: Application-level validation record (skeleton)**

| Contact Scenario | Body Region | Contact Type | Measured Peak Force | Measured Pressure | Limit (from standard) | Result |
| --- | --- | --- | --- | --- | --- | --- |
| Tool approach to fixture pinch point | Hand | Quasi-static | (measured) | (measured) | (per current standard) | Pass/Fail |
| Forearm sweep at max speed | Forearm | Transient | (measured) | (measured) | (per current standard) | Pass/Fail |

---

### Mapping Findings to V&V Lifecycle Gaps

```mermaid
flowchart LR
    R[Hazard Analysis and Risk Assessment] --> S[Safety Requirements]
    S --> D[Design and Implementation]
    D --> V[Verification]
    V --> VA[Validation]
    VA --> O[Operation and Maintenance]
    O --> C[Change Management]
    C --> R

    R -. "Gap: missed task or misuse" .-> G1[Finding]
    S -. "Gap: missing or ambiguous requirement" .-> G2[Finding]
    V -. "Gap: nominal-only tests" .-> G3[Finding]
    VA -. "Gap: no application-level validation" .-> G4[Finding]
    C -. "Gap: change not re-validated" .-> G5[Finding]
```

#### Recurring V&V Failure Patterns in Investigations

| Pattern | Description | Countermeasure |
| --- | --- | --- |
| **Missing negative requirements** | Only "shall do X" specified, never "shall not do Y" | Derive prohibitions systematically from hazard analysis |
| **Nominal-path testing** | Tests confirm intended behavior only | Add misuse, fault injection, and sequence-abuse tests |
| **Component vs. system verification** | Certified components, unverified integration | Require cell-level safety function validation |
| **Stale risk assessment** | Not updated after changes | Trigger reassessment through change management |
| **Bypass normalization** | Muting/bypass becomes routine | Monitoring, audits, design that removes the incentive to bypass |
| **Assumption drift** | Original assumptions (e.g., jam frequency) no longer valid | Track operational data against assumptions |
| **Mode blind spots** | Teach, maintenance, and recovery modes under-analyzed | Analyze every operating mode and task explicitly |
| **Simulator over-trust** | Simulation passes, physical behavior differs | Complement with physical safety function tests |

---

### Human Factors Considerations

Investigations that stop at "operator error" are usually incomplete. Consider:

- **Task design**: Is the safe way the easy way? Is the unsafe shortcut faster?
- **Interface design**: Does the HMI communicate the true state of the cell? Is "Resume" reachable without confirming the cell is clear?
- **Situation awareness**: Could the person pressing "Resume" see the cell?
- **Workload and incentives**: Production targets, staffing, shift pressure.
- **Training and competency**: Coverage of non-routine tasks; evidence of competence, not just attendance.
- **Normalization of deviance**: Repeated unpunished bypasses reset the perceived risk baseline.

**Key Point:** Treat human action as a symptom to be explained by the system, not as a terminal cause.

---

### Reproduction and Hypothesis Testing

Before finalizing a root cause, attempt to reproduce it under controlled conditions.

1. **Safe reproduction**: Use an isolated cell, a duplicate cell, a HIL rig, or a simulation. Never test a hypothesis with a person in the hazard zone.
2. **Restore the as-found state**: Load the exact program, safety configuration, and firmware from the preserved backups.
3. **Fault injection**: Inject candidate faults (stuck-at input, channel discrepancy, communication loss, delayed reset) and observe outputs.
4. **Negative confirmation**: Show that with the proposed fix, the hazardous behavior no longer occurs.

**Example: Fault-injection matrix for interlock logic**

| Injected Condition | Expected Safe Response | Observed (as-found) | Observed (post-fix) |
| --- | --- | --- | --- |
| Door channel A open, B closed | Stop, fault latched (discrepancy) | Stop, fault cleared automatically | Stop, fault latched |
| Reset from HMI while door open | Reject | **Accepted** | Rejected |
| Loss of fieldbus safety telegram | Safe state within reaction time | Safe state | Safe state |
| Interlock input forced high in PLC | Force not permitted in safety program | Permitted | Blocked, alarm raised |

---

### Corrective and Preventive Actions (CAPA)

Prioritize using the hierarchy of controls, since administrative measures alone are the weakest.

| Priority | Control Type | Example |
| --- | --- | --- |
| 1 | Elimination | Redesign to remove the need to enter the cell for jam clearing |
| 2 | Substitution/engineering | Add a jam-clearing station outside the guarded area |
| 3 | Engineering controls | Restart interlock, presence-sensing, trapped-key systems |
| 4 | Administrative | Updated procedures, training, signage |
| 5 | PPE | Protective equipment (last resort) |

**Every corrective action needs a verification step**: define how it will be shown effective, who verifies, and by when. Effectiveness checks after deployment (audit, log review, near-miss trending) close the loop.

---

### Reporting the Investigation

#### Recommended Report Structure

1. Executive summary
2. Scope, team, and method
3. Description of the incident and consequences
4. Evidence inventory and chain of custody
5. Timeline
6. Analysis (causal factors, root causes, barrier analysis)
7. V&V gap analysis (requirements, verification, validation, change management)
8. Findings distinguished as facts, inferences, and unresolved questions
9. Recommendations with owners, priorities, and verification criteria
10. Appendices (logs, drawings, interview summaries, test data)

#### Standards for Findings

- Separate **facts** (supported by evidence) from **inferences** (reasoned but not directly evidenced) and **open questions**.
- Use precise, non-blaming language.
- State confidence and evidence for each root cause.
- Record alternative hypotheses considered and why they were rejected.

---

### Applied Exercise: Investigation Checklist

**Scene and evidence**

- [ ] Casualty care completed and emergency services engaged
- [ ] Scene photographed before disturbance
- [ ] Selector, key, and E-stop positions recorded
- [ ] Controller and PLC data imaged before power cycling
- [ ] Chain of custody established

**Documents**

- [ ] Risk assessment and its revision history
- [ ] Safety requirements, PL/SIL determinations, and validation reports
- [ ] FAT/SAT records and commissioning punch lists
- [ ] Change records since last validation
- [ ] Maintenance, LOTO, and training records

**Analysis**

- [ ] Time-aligned event timeline
- [ ] At least two independent RCA methods applied
- [ ] Barrier analysis completed
- [ ] Human factors evaluated beyond "operator error"
- [ ] Hypotheses tested by reproduction

**Outputs**

- [ ] V&V gaps mapped to lifecycle phases
- [ ] Corrective actions ranked by the hierarchy of controls
- [ ] Verification and effectiveness criteria defined
- [ ] Lessons shared across similar cells and sites

---

### Conclusion

Industrial robot incident investigations expose where V&V evidence diverged from reality: requirements that omitted a prohibition, tests that covered only nominal paths, risk assessments that skipped non-routine tasks, and changes that were never revalidated. A rigorous investigation preserves evidence, reconstructs a synchronized timeline, applies complementary RCA methods, tests hypotheses by controlled reproduction, and converts each finding into a verifiable requirement and a regression test. Treating human action as a systemic symptom, and recommending controls high on the hierarchy, produces corrective actions that prevent recurrence rather than merely assign blame.

---

**Related Topics**

- Hazard Analysis Techniques (HAZOP, FMEA, STPA) for robotic cells
- Safety Function Verification and PL/SIL Validation
- Speed and Separation Monitoring and Protective Separation Distance Calculation
- Collaborative Robot Force/Pressure Measurement Practice
- Lockout/Tagout and Safe Maintenance Procedures for Robotic Cells
- Change Management and Revalidation Triggers
- Fault Injection and Hardware-in-the-Loop Testing for Safety Controllers
- Safety Case and Assurance Case Development
- Cybersecurity Contributions to Robot Safety Incidents
- Autonomous Mobile Robot (AMR) and Mobile Manipulator Incident Analysis
- Safety Culture and Organizational Learning Metrics