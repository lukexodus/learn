## Verification Methods and Acceptance Criteria


### Overview

**Verification** confirms that a system, subsystem, or component satisfies its specified requirements ("Did we build the system right?"). **Validation** confirms that the system fulfills its intended purpose for stakeholders in the operational environment ("Did we build the right system?"). **Acceptance** is the formal decision, typically by a customer or authorized body, that a delivered item meets the agreed criteria and can be taken into use.

In Robotics & Automation, verification is complicated by cyber-physical coupling: results depend on payload, friction, temperature, sensor noise, wireless conditions, and timing jitter. Verification planning therefore starts during requirements writing, not after design. A requirement that cannot be tied to a method and a pass/fail criterion is, in practice, unverifiable.

**Key Points**

- Every requirement should carry a **verification method**, a **verification level**, and **acceptance criteria** (pass/fail thresholds with conditions).
- The four classical methods are **Inspection**, **Analysis**, **Demonstration**, and **Test**; some organizations add **Similarity** (evidence from qualified equivalent items) and **Simulation** as a form of analysis.
- Acceptance criteria must state the measured quantity, threshold, conditions, sample size or duration, and measurement uncertainty handling.
- Verification is performed at multiple levels (component, subsystem, system, site) because passing lower levels does not by itself prove system-level behavior.
- Evidence must be recorded, reproducible, and traceable to the requirement and to the configuration of the item under test.

---

### Verification vs. Validation vs. Acceptance

| Activity | Question | Reference | Typical Performer | Robotics Example |
| --- | --- | --- | --- | --- |
| Verification | Does the item meet its specification? | Requirements | Engineering / independent V&V team | Measure repeatability against a ±0.05 mm requirement |
| Validation | Does the item meet stakeholder needs in use? | Stakeholder needs, operational scenarios | Customer, operators, pilot users | Run a pilot shift in the actual warehouse |
| Acceptance | Is the delivered item accepted contractually? | Contract, acceptance test plan | Customer with supplier | Factory Acceptance Test (FAT) and Site Acceptance Test (SAT) sign-off |
| Qualification | Does the design meet requirements across its environmental envelope? | Qualification spec | Engineering / test lab | Thermal and vibration testing |
| Certification | Does the item conform to regulatory or standard requirements? | Standards | Notified/independent body | Safety function assessment against applicable machinery standards |

---

### The Four Classical Verification Methods

#### Inspection

Visual or physical examination of hardware, documents, code, or configuration, without operating the item.

- **Typical uses:** dimensions, labeling, markings, presence of guarding, wiring conformity, documentation completeness, code review against coding standards, parameter configuration checks.
- **Evidence:** checklists, photographs, review records, measurement logs.
- **Robotics example:** "The cell shall display an emergency-stop button at each operator station" is verified by inspecting installed hardware against the layout drawing.

#### Analysis

Use of calculation, modeling, simulation, or reasoning on established data to show compliance.

- **Typical uses:** worst-case timing budgets, structural or thermal calculations, reliability prediction, stability analysis, simulation of kinematic reach, safety integrity calculations.
- **Evidence:** analysis report with stated assumptions, models, inputs, tool versions, and results.
- **Robotics example:** reach envelope and singularity analysis in a kinematic simulation; reliability prediction using component failure rates.
- **Caution:** an analysis is only as valid as its model. Model validity should itself be established (for example, by correlating model output with test data).

#### Demonstration

Operation of the item to show that it performs a function, generally with qualitative or pass/fail observation rather than precise instrumented measurement.

- **Typical uses:** operability, workflows, error-message display, maintainability tasks, mode transitions.
- **Evidence:** witnessed procedure, video, signed observation record.
- **Robotics example:** demonstrate that an operator can replace a gripper finger within a specified time using the standard tool kit.

#### Test

Controlled operation of the item with instrumentation to collect quantitative data compared against acceptance criteria.

- **Typical uses:** speed, accuracy, force, timing, endurance, environmental limits, electromagnetic compatibility, communication latency.
- **Evidence:** test procedure, calibrated instrument records, raw data, results report.
- **Robotics example:** measure protective-stop time with an oscilloscope across repeated trials.

#### Method Selection Guide

| Requirement Characteristic | Suggested Method |
| --- | --- |
| Physical presence, construction, marking, documentation | Inspection |
| Property that cannot be safely or economically measured directly (e.g., rare-event failure rates, extreme environments) | Analysis (possibly supported by partial tests) |
| Qualitative function, usability, human task | Demonstration |
| Quantified performance with tolerances | Test |
| Unverifiable in isolation but proven by equivalent qualified design | Similarity (with evidence of equivalence) |

Combining methods is common: a stopping-distance requirement may use test at sample conditions plus analysis to extend results to the full payload/speed envelope.

---

### Verification Levels and Stages

```mermaid
flowchart LR
    A[Component Verification] --> B[Subsystem Verification]
    B --> C[System Integration Verification]
    C --> D[Factory Acceptance Test]
    D --> E[Site Acceptance Test]
    E --> F[Operational Validation]
    R[Requirements] -.-> A
    R -.-> B
    R -.-> C
    N[Stakeholder Needs] -.-> F
```

| Level | Scope | Examples |
| --- | --- | --- |
| Unit / component | Single hardware part or software unit | Encoder accuracy bench test, unit tests of a trajectory generator |
| Subsystem | Group of components with local interfaces | Gripper with controller, vision subsystem calibration |
| Integration | Interfaces among subsystems | Safety chain end-to-end timing, fieldbus communication |
| System | Complete system in a controlled environment | Full cycle-time and accuracy verification at the factory |
| Acceptance (FAT/SAT) | Contractual demonstration | FAT at supplier; SAT at the customer site |
| Operational | Real conditions and users | Pilot production run |

**Verification cascade principle:** performance shown at a lower level is not automatically valid at a higher level. Timing alignment, electromagnetic interference, thermal coupling, and software interactions are emergent and require verification at the integrated level.

---

### Verification in Robotics: Software, Hardware, and Simulation

#### Software Verification Techniques

| Technique | Description | Robotics Context |
| --- | --- | --- |
| Static analysis / code review | Examine code without execution | Coding-standard conformance, detection of unsafe constructs |
| Unit testing | Test small units in isolation | Kinematics functions, state-machine transitions |
| Integration testing | Test interacting modules | Perception-to-planning data flow |
| Software-in-the-loop (SIL) | Run production software against simulated plant and sensors | Motion planner against simulated environment |
| Hardware-in-the-loop (HIL) | Run real controller hardware against simulated plant | Safety controller with simulated scanner and drive signals |
| Fault injection | Deliberately induce faults | Drop messages, corrupt sensor data, kill processes |
| Formal methods | Mathematical proof or model checking | Safety state machines, interlock logic |
| Regression testing | Re-run tests after changes | Automated suite in CI |

#### Hardware and System Verification Techniques

- **Bench testing** of components under controlled conditions.
- **Environmental testing** (temperature, humidity, vibration, shock, ingress protection).
- **Electromagnetic compatibility testing** for emissions and immunity.
- **Endurance / life testing** at accelerated or nominal duty cycles.
- **Metrology-based accuracy testing** using calibrated external instruments such as laser trackers.
- **Safety function verification** including validation of safety function response and diagnostic coverage assumptions.

#### Simulation as Evidence

Simulation is widely used because physical tests are costly or hazardous. Treat it as **analysis** and establish credibility:

- Document model fidelity, assumptions, and limitations.
- Correlate model output with physical test data where possible.
- Define the domain of validity (payloads, speeds, environments).
- Keep tool versions and model configuration under configuration control.

Simulation typically supplements physical testing rather than replacing it, especially for safety-relevant claims. Whether simulation alone is acceptable evidence depends on the applicable standard and the acceptance authority.

---

### Acceptance Criteria

#### Definition and Purpose

Acceptance criteria are the objective, measurable conditions that must be satisfied for a requirement, deliverable, or system to be considered verified or accepted. They convert requirement text into a decision rule.

#### Elements of a Well-Formed Acceptance Criterion

| Element | Description | Example |
| --- | --- | --- |
| Measured quantity | What is observed | Time from light-curtain interruption to drive-power removal |
| Threshold / limit | Numeric pass/fail value | ≤ 100 ms |
| Conditions | Mode, load, environment, configuration | Automatic mode, rated payload, 20 ± 5 °C |
| Sample size / duration | How many trials or how long | 30 consecutive trials, all must pass |
| Statistical basis | Percentile, confidence, or worst-case | 100% of trials (worst-case); or 95th percentile at 90% confidence |
| Measurement method and uncertainty | Instrument and accuracy | Oscilloscope, ±1 ms |
| Decision rule | How uncertainty affects pass/fail | Result plus measurement uncertainty shall not exceed threshold |
| Test configuration | Version of hardware and software | Firmware v2.3.1, controller build 4471 |

#### Example Transformation

**Requirement:**



```
SYS-SAF-014  When the perimeter light curtain is interrupted while the cell is in
             automatic mode, the robot controller shall initiate a protective stop
             within 100 ms.
```

**Acceptance criteria:**



```
AC-1  Across 30 consecutive trials with the cell in automatic mode at rated payload
      and maximum programmed speed, the interval from light-curtain output
      transition to removal of drive power, measured by a calibrated oscilloscope
      (uncertainty ±1 ms), shall not exceed 100 ms in any trial.
AC-2  The test shall be repeated with the cell at minimum and maximum rated
      operating temperature, with the same pass criterion.
AC-3  Test records shall identify hardware serial numbers and firmware version
      under test.
```

#### Qualities of Good Acceptance Criteria

- **Objective:** two independent evaluators reach the same verdict.
- **Measurable:** tied to a quantity, observation, or artifact.
- **Complete:** all conditions needed for the verdict are stated.
- **Achievable and agreed:** accepted by both supplier and customer before testing.
- **Traceable:** linked to a requirement and, where relevant, to a hazard or need.
- **Independent of the implementation** unless the requirement itself is a design constraint.

#### Acceptance Criteria Formats

**Checklist / rule-oriented:**



```
[ ] All emergency-stop devices are present at locations shown in drawing L-104.
[ ] Each E-stop removes drive power on all axes.
[ ] Restart after E-stop requires deliberate manual reset.
```

**Given–When–Then (behavior-oriented):**



```
Given the cell is in automatic mode with a full pallet at the exit station,
When the operator presses "Pallet Release",
Then the cell shall present the pallet within 15 s
And the "pallet ready" signal shall be asserted.
```

**Table-based (parametric):**

| Payload (kg) | Speed (% of max) | Max Stopping Distance (mm) | Pass Rule |
| --- | --- | --- | --- |
| 5 | 100 | 250 | All 10 trials ≤ limit |
| 25 | 100 | 400 | All 10 trials ≤ limit |
| 50 | 100 | 620 | All 10 trials ≤ limit |

(Values are illustrative.)

---

### Statistical Considerations

Because measurements vary, criteria often need a statistical formulation.

**Sample mean and standard deviation** for $n$ trials:

$$\bar{x} = \frac{1}{n}\sum_{i=1}^{n} x_i, \qquad s = \sqrt{\frac{1}{n-1}\sum_{i=1}^{n}(x_i - \bar{x})^2}$$

**Repeatability-style criteria** are often expressed as a limit on $s$ or on a multiple of $s$. Whether a requirement means standard deviation, three-sigma, or maximum deviation must be defined; different conventions can differ substantially.

**Confidence in reliability demonstration.** For a zero-failure demonstration of $n$ independent trials and a target success probability $R$, the confidence level $C$ satisfies:

$$C = 1 - R^{n} \quad\Longrightarrow\quad n = \frac{\ln(1 - C)}{\ln R}$$

Example: to demonstrate $R = 0.99$ at $C = 0.90$ with zero failures:

$$n = \frac{\ln(0.10)}{\ln(0.99)} \approx \frac{-2.3026}{-0.01005} \approx 229 \text{ trials}$$

This assumes independent, identically distributed trials with a fixed success probability; correlated trials or changing conditions reduce the meaning of the result.

**Measurement uncertainty and guard bands.** If a limit is $L$ and expanded measurement uncertainty is $U$, a conservative acceptance rule for an upper limit is:

$$x_{\text{measured}} + U \le L$$

Organizations differ on whether to apply guard bands, and standards such as those for conformity assessment describe the alternatives. State the chosen rule in the acceptance plan.

**Test-instrument adequacy.** A commonly cited guideline is that the measuring instrument's uncertainty should be substantially smaller than the tolerance being verified (often a ratio of 4:1 or better is quoted as a rule of thumb, though the appropriate ratio depends on context and applicable standards).

---

### Worked Example: Verification Plan for a Mobile Robot

**System requirements (illustrative):**

| ID | Requirement | Method | Level |
| --- | --- | --- | --- |
| PERF-001 | While carrying up to 100 kg, the AGV shall travel at a speed of at least 1.5 m/s on straight, unobstructed aisles. | Test | System |
| SAF-001 | When a person is detected within 3 m of the forward path, the AGV shall reduce speed to no more than 0.3 m/s. | Test | System |
| SAF-002 | When a person is detected within 1 m of the forward path, the AGV shall stop. | Test | System |
| END-001 | The AGV shall complete 8 hours of continuous operation on one charge at a 60 kg average payload. | Test + Analysis | System |
| MNT-001 | A trained technician shall replace the drive wheel module within 30 minutes using standard tools. | Demonstration | System |
| CON-001 | The AGV chassis shall carry a permanent rating label with model, serial number, and mass. | Inspection | Component |

**Verification matrix:**

| Req | Method | Procedure Summary | Acceptance Criteria | Equipment | Environment |
| --- | --- | --- | --- | --- | --- |
| PERF-001 | Test | Drive 30 m straight path at rated payload, measure mean speed over the constant-speed segment | Mean speed ≥ 1.5 m/s in each of 10 runs | Speed radar or timed gates | Dry, level floor |
| SAF-001 | Test | Mannequin/test body approaches on path; log speed after detection | Speed ≤ 0.3 m/s before the 3 m boundary reaches the vehicle, 20 of 20 trials | Test body, data logger | Standard lighting and floor |
| SAF-002 | Test | Test body enters at 1 m; record stopping | Vehicle standstill before contact point in all trials | Test body, distance measurement | Standard |
| END-001 | Test + Analysis | Run duty cycle to low-battery cutoff; extrapolate for battery aging by analysis | Test run ≥ 8 h; analysis shows margin at end-of-life battery capacity | Charger, cycle log | Ambient 20–25 °C |
| MNT-001 | Demonstration | Three technicians complete the replacement, timed | Each completion ≤ 30 min | Standard tool kit, procedure | Workshop |
| CON-001 | Inspection | Compare label to drawing and record | Label present and content matches | Checklist | Any |

---

### Verification Cross-Reference Matrix (VCRM)

A VCRM (also called a Verification Matrix) records for each requirement how, where, and when it is verified.

| Req ID | Method | Level | Phase | Test/Procedure ID | Responsible | Status |
| --- | --- | --- | --- | --- | --- | --- |
| SYS-SAF-014 | Test | System | FAT | TP-014 | Test engineer | Planned |
| SYS-SAF-020 | Analysis | System | Design review | AN-007 | Safety engineer | Complete |
| SUB-DRV-004 | Test | Component | Subsystem | TP-031 | Drive supplier | Passed |
| SYS-DOC-003 | Inspection | System | SAT | INS-002 | Customer QA | Planned |

Consistency checks: every requirement appears at least once; every verification activity traces to a requirement; verification methods match requirement type.

---

### Verification Planning and Procedure Content

A **Verification Plan** covers strategy, methods, levels, schedule, responsibilities, facilities, and entry/exit criteria. Each **Verification Procedure** (test procedure) typically includes:



```
Procedure ID:        TP-014
Title:               Protective stop response time
Requirements:        SYS-SAF-014
Item under test:     Robot cell, config record CFG-2026-11
Purpose:             Verify protective stop initiation time
Prerequisites:       Calibrated oscilloscope; safety checks complete; personnel briefed
Hazard precautions:  Guarded area; emergency stop tested first
Setup:               Connect probes to light-curtain output and drive-power contactor feedback
Steps:               1. Set automatic mode at rated payload and max speed
                     2. Interrupt light curtain using test rod
                     3. Record interval on oscilloscope
                     4. Repeat for 30 trials
Data to record:      Trial number, interval, temperature, firmware version
Acceptance criteria: Maximum interval ≤ 100 ms (measurement uncertainty ±1 ms)
Anomaly handling:    Stop test on any failure; record and raise a nonconformance
Sign-off:            Test engineer, witness
```

**Entry criteria** (before a test starts): item in the baseline configuration, procedure approved, instruments calibrated, safety precautions in place.

**Exit criteria** (test complete): all steps executed, data recorded, anomalies dispositioned, report issued.

---

### Nonconformance and Anomaly Handling

When a verification result fails or an anomaly occurs:

1. **Record** the observation with configuration, conditions, and data.
2. **Contain** by stopping the test if safety is affected and preserving evidence.
3. **Analyze root cause**: item defect, procedure error, instrument error, or requirement error.
4. **Disposition**: fix and retest, waive/deviate (with formal approval), or change the requirement through change control.
5. **Retest scope** determined by impact analysis, including regression of affected requirements.
6. **Update traceability** and verification records.

A waiver is a formal, approved acceptance of a non-conformance with documented rationale and risk assessment; it is not an informal pass.

---

### Factory and Site Acceptance Testing

| Aspect | Factory Acceptance Test (FAT) | Site Acceptance Test (SAT) |
| --- | --- | --- |
| Location | Supplier facility | Customer installation |
| Purpose | Demonstrate the system is complete and functional before shipment | Demonstrate the system works in the real installation and integrates with site systems |
| Typical content | Mechanical/electrical inspection, functional tests, safety function checks, documentation review | Installation inspection, interface tests with site systems, performance under real conditions, operator training verification |
| Limitations | Site conditions and integrations may be simulated | Faults found are costlier to fix on site |
| Outcome | Release for shipment, punch-list of open items | Formal acceptance, start of warranty period (per contract) |

**Punch list:** a tracked list of open items classified by severity (for example, must fix before acceptance vs. may fix after acceptance) with owners and deadlines.

---

### Verification in Safety-Critical Robotics

- **Trace verification evidence to hazards.** Each safety requirement should link to its hazard and its verification result.
- **Verify safety functions independently.** Separation between designers and verifiers is often required at higher integrity levels; consult the applicable standard for the degree of independence.
- **Verify fault behavior.** Include fault injection: sensor loss, communication failure, power dip, and single-fault conditions, confirming transition to the defined safe state.
- **Verify diagnostics.** Where diagnostic coverage is assumed in safety calculations, demonstrate that diagnostics detect faults as claimed.
- **Verify across modes and environments.** Teach, automatic, manual, and degraded modes differ; so do temperature, lighting, and payload.
- **Validate safety functions in the application.** Verification against the specification does not prove the specification addresses the real hazards; validation against the risk assessment closes that loop.

Numerical limits and required evidence depend on the applicable standards and risk assessment; values in this document are illustrative only.

---

### Coverage and Verification Metrics

$$\text{Verification planning coverage} = \frac{\text{requirements with assigned method and criteria}}{\text{total requirements}}$$



$$\text{Verification completion} = \frac{\text{requirements verified and closed}}{\text{total requirements}}$$



$$\text{First-pass yield} = \frac{\text{procedures passed on first execution}}{\text{procedures executed}}$$

Additional indicators: open nonconformances by severity, number of waivers, requirements changed after verification began, and defect escape rate (defects found later than the phase in which they could have been detected). High coverage indicates that evidence exists in the plan, not that the evidence is sufficient; content reviews remain necessary.

---

### Automating Verification Records

A minimal Python example checking that every requirement has a verification method and criteria, and that method choices match a simple rule set:

```python
requirements = [
    {"id": "SAF-001", "type": "safety", "method": "test", "criteria": "speed <= 0.3 m/s in 20/20 trials"},
    {"id": "MNT-001", "type": "maintainability", "method": "demonstration", "criteria": "each replacement <= 30 min"},
    {"id": "PERF-002", "type": "performance", "method": "demonstration", "criteria": ""},
    {"id": "CON-001", "type": "constraint", "method": None, "criteria": None},
]

VALID_METHODS = {"inspection", "analysis", "demonstration", "test", "similarity"}

def review(req):
    issues = []
    m = req["method"]
    if not m:
        issues.append("no verification method")
    elif m not in VALID_METHODS:
        issues.append(f"unknown method '{m}'")
    if not req["criteria"]:
        issues.append("no acceptance criteria")
    if req["type"] in {"performance", "safety"} and m == "demonstration":
        issues.append("quantitative type verified only by demonstration: review method choice")
    return issues

for r in requirements:
    for issue in review(r):
        print(f"{r['id']}: {issue}")
```

**Output**



```
PERF-002: no acceptance criteria
PERF-002: quantitative type verified only by demonstration: review method choice
CON-001: no verification method
CON-001: no acceptance criteria
```

The rule for quantitative types is a heuristic, not a universal standard; some performance requirements are legitimately verified by demonstration when the criterion is pass/fail observation.

---

### Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300" width="700" height="300" font-family="sans-serif" font-size="12">
<text x="350" y="22" text-anchor="middle" font-weight="bold" font-size="14">Verification Methods and Acceptance Decision (svg_diagram)</text>
<rect x="20" y="45" width="130" height="50" fill="#dbeafe" stroke="#1e40af" />
<text x="85" y="66" text-anchor="middle">Requirement</text>
<text x="85" y="82" text-anchor="middle" font-size="11">+ acceptance criteria</text>
<rect x="200" y="40" width="110" height="28" fill="#dcfce7" stroke="#166534" />
<text x="255" y="59" text-anchor="middle">Inspection</text>
<rect x="200" y="75" width="110" height="28" fill="#dcfce7" stroke="#166534" />
<text x="255" y="94" text-anchor="middle">Analysis</text>
<rect x="200" y="110" width="110" height="28" fill="#dcfce7" stroke="#166534" />
<text x="255" y="129" text-anchor="middle">Demonstration</text>
<rect x="200" y="145" width="110" height="28" fill="#dcfce7" stroke="#166534" />
<text x="255" y="164" text-anchor="middle">Test</text>
<line x1="150" y1="70" x2="200" y2="54" stroke="#333" />
<line x1="150" y1="70" x2="200" y2="89" stroke="#333" />
<line x1="150" y1="70" x2="200" y2="124" stroke="#333" />
<line x1="150" y1="70" x2="200" y2="159" stroke="#333" />
<rect x="360" y="80" width="130" height="60" fill="#fef9c3" stroke="#854d0e" />
<text x="425" y="106" text-anchor="middle">Evidence</text>
<text x="425" y="124" text-anchor="middle" font-size="11">data, reports, records</text>
<line x1="310" y1="54" x2="360" y2="105" stroke="#333" />
<line x1="310" y1="89" x2="360" y2="108" stroke="#333" />
<line x1="310" y1="124" x2="360" y2="112" stroke="#333" />
<line x1="310" y1="159" x2="360" y2="118" stroke="#333" />
<polygon points="590,80 650,110 590,140 530,110" fill="#f3e8ff" stroke="#6b21a8" />
<text x="590" y="114" text-anchor="middle" font-size="11">Meets criteria?</text>
<line x1="490" y1="110" x2="530" y2="110" stroke="#333" />
<text x="590" y="170" text-anchor="middle" font-size="11" fill="#166534">Yes: verified / accepted</text>
<text x="590" y="188" text-anchor="middle" font-size="11" fill="#991b1b">No: nonconformance process</text>
<line x1="590" y1="140" x2="590" y2="156" stroke="#333" />
<rect x="20" y="230" width="660" height="50" fill="#f1f5f9" stroke="#475569" />
<text x="350" y="252" text-anchor="middle">Levels: Component → Subsystem → Integration → System → FAT → SAT → Operational validation</text>
<text x="350" y="270" text-anchor="middle" font-size="11">Each level verifies requirements appropriate to its scope</text>
</svg>

---

### Common Pitfalls

**Key Points**

- **Verification method chosen too late:** discovering after design that a requirement cannot be measured.
- **Criteria without conditions:** "stops within 100 ms" with no payload, speed, mode, or temperature stated.
- **Ignoring measurement uncertainty:** a pass with margin smaller than instrument uncertainty is not a reliable pass.
- **Single-sample verification:** one successful trial is weak evidence for a stochastic or variable behavior.
- **Testing only nominal conditions:** failures often appear at envelope edges and in fault conditions.
- **Simulation without credibility evidence:** models presented as proof without correlation to physical data.
- **Unbaselined test configuration:** results cannot be tied to a specific hardware and software version.
- **Verification-validation confusion:** passing all specification tests does not guarantee the system meets stakeholder needs.
- **Acceptance criteria negotiated after testing:** thresholds altered to fit results undermine credibility.
- **Weak nonconformance handling:** informal waivers without risk assessment.
- **Regression gaps:** changes after verification without re-verification of affected requirements.
- **Human factors neglected:** operability and maintainability verified late or not at all.

---

### Best Practices

- Define verification method, level, and acceptance criteria at the time each requirement is written; review them together.
- Use a VCRM and keep it under configuration control.
- Prefer quantitative, conditions-explicit criteria; use Given–When–Then or checklists for behavioral criteria.
- Agree acceptance criteria with the customer before testing begins and record them in the acceptance test plan.
- Stage verification across levels; do not defer everything to system or site testing.
- Automate repeatable tests (software regression, HIL suites) and run them in continuous integration.
- Control test configurations, calibration records, and tool versions.
- Retain raw data, not only summary pass/fail results.
- Involve independent reviewers or witnesses for safety-relevant verification.
- Feed verification findings back into requirements: repeated failures may indicate an infeasible or ambiguous requirement.

---

### Conclusion

Verification demonstrates that each requirement is met through inspection, analysis, demonstration, or test, applied at appropriate levels from component to site. Acceptance criteria turn requirement statements into objective decision rules by stating the measured quantity, threshold, conditions, sample size, statistical basis, and uncertainty handling. In Robotics & Automation, where behavior depends on the physical environment and on tightly coupled timing, robust verification planning combines physical testing, simulation-based analysis, fault injection, and staged acceptance (FAT and SAT), all traced to requirements and hazards. Validation against stakeholder needs then confirms the verified system is the right one for its intended use.

**Related Topics**

- Verification and validation planning (V-model, test strategy, test-case derivation)
- Test procedure design and test-case specification techniques
- Hardware-in-the-loop and software-in-the-loop test architectures
- Measurement systems analysis and uncertainty evaluation
- Reliability demonstration testing and accelerated life testing
- Safety function validation and hazard-linked verification evidence
- Nonconformance management, waivers, and deviation control
- Acceptance test planning and contractual acceptance frameworks
- Simulation credibility assessment and model validation
- Requirements traceability and verification coverage analysis