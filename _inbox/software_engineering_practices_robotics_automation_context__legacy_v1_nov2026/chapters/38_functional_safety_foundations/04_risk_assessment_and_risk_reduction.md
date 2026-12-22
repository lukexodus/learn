## Risk Assessment and Risk Reduction


### Overview

**Risk assessment** is the structured process of determining the limits of a system, identifying its hazards, estimating the risk each hazard poses, and judging whether that risk is acceptable. **Risk reduction** is the set of design, protective, and organizational measures applied when the risk is not acceptable, followed by re-assessment until the **residual risk** is tolerable.

The two activities form an iterative loop. Risk assessment tells the team *how much* reduction is needed and *where*. Risk reduction supplies the measures, and each measure must itself be re-assessed because it can introduce new hazards, reduce productivity, or encourage defeat.

In robotics and automation, this loop governs industrial manipulators, collaborative cells, AMRs and AGVs, drones, exoskeletons, and automated production lines. Software engineers take part because software implements many protective measures (speed and separation monitoring, safe speed limits, safe stop reactions, mode logic, diagnostics), and because software defects can create the very hazards the assessment is trying to control.

**Terminology note:** Definitions and methods differ between ISO 12100 (general machinery), ISO 10218-1/-2 (industrial robots), ISO/TS 15066 (collaborative operation), ISO 13849-1, IEC 62061, IEC 61508, ISO 26262, ISO 3691-4, and MIL-STD-882E. The material below describes the common structure. Consult the edition applicable to your certification path for normative wording, parameters, and tables.

### Core Terminology

| Term | Definition (paraphrased) | Robotics Example |
| --- | --- | --- |
| Harm | Physical injury or damage to the health of people, or damage to property or the environment | Crushed hand, collision damage |
| Hazard | A potential source of harm | Moving arm with stored kinetic energy |
| Hazardous situation | Circumstance in which a person, property, or environment is exposed to a hazard | Operator reaches into an energized cell |
| Hazardous event | Event that can cause harm in a hazardous situation | Arm starts while a hand is in the workspace |
| Risk | Combination of the probability of occurrence of harm and the severity of that harm | Crushing risk at a loading station |
| Risk analysis | Determination of limits, hazard identification, and risk estimation | Study of a pick-and-place cell |
| Risk evaluation | Judgment, based on risk analysis, of whether risk reduction is required | Comparison against acceptance criteria |
| Risk assessment | Risk analysis plus risk evaluation | Complete documented study |
| Risk reduction | Measures that lower severity, probability, or both | Guards, speed limits, safe stop |
| Protective measure | Measure intended to achieve risk reduction | Light curtain, interlock, training |
| Tolerable (acceptable) risk | Risk accepted in a given context based on current values of society | Residual risk below the criteria of the applicable standards |
| Residual risk | Risk remaining after protective measures are implemented | Risk left after fencing and a safety scanner are installed |
| Inherently safe design measure | Measure that eliminates hazards or reduces risk by changing the design | Lower speed, lower payload, rounded geometry |
| Safeguarding | Protective measures using guards or protective devices | Fixed guard, interlocked door, light curtain |
| Information for use | Communication of residual risk to users | Warning labels, manuals, training |
| Reasonably foreseeable misuse | Use not intended by the designer but resulting from predictable human behavior | Bypassing an interlock, taping down an enabling switch |
| Safety function | Function whose failure can increase risk, intended to achieve or maintain a safe state | Protective stop on scanner intrusion |
| Required performance level (PLr) / target SIL | Integrity level that a safety function must achieve | PL d, Category 3 |
| Risk element | Hazard, severity, exposure, probability of event, possibility of avoidance | Parameters of the risk estimate |

**Key distinction:** risk assessment *determines how much reduction is needed*. Risk reduction *achieves it*. A safety function's required integrity is an *output* of the assessment and an *input* to design.

### The Iterative Process

The general method (ISO 12100 and similar standards) is a loop that ends only when the risk is adequately reduced and no new hazards have been introduced.

```mermaid
flowchart TD
    A["Determine limits of the machine or system: use, space, time, environment"] --> B["Hazard identification"]
    B --> C["Risk estimation"]
    C --> D["Risk evaluation"]
    D --> E{"Risk adequately reduced?"}
    E -- "No" --> F["Risk reduction using the three-step method"]
    F --> G{"New hazards introduced?"}
    G -- "Yes" --> B
    G -- "No" --> C
    E -- "Yes" --> H["Document, record residual risk, provide information for use"]
    H --> I["Monitor in operation; reassess on change"]
    I -. "trigger" .-> A
```

| Stage | Question Answered | Typical Output |
| --- | --- | --- |
| Limits determination | What is the system, who uses it, where, and when? | Use limits, space limits, time limits, environmental limits |
| Hazard identification | What can cause harm, in which situations and events? | Hazard log |
| Risk estimation | How severe and how likely is the harm? | Risk level per hazard, required integrity level |
| Risk evaluation | Is the risk acceptable as it stands? | Decision per hazard: accept or reduce |
| Risk reduction | What measures bring the risk to a tolerable level? | Design changes, safety functions, information for use |
| Re-assessment | Did the measure reduce risk without creating new hazards? | Updated hazard log and residual risk |
| Documentation | What evidence supports the conclusion? | Risk assessment report, traceability to requirements |

#### Determining the Limits

The assessment is only valid within stated limits. Typical limit categories:

| Limit Type | Contents | Robotics Example |
| --- | --- | --- |
| Use limits | Intended use, users, foreseeable misuse, operating modes, training level | Trained operators in automatic mode; untrained visitors near the cell perimeter |
| Space limits | Range of motion, installation space, human-machine interface space | Reach envelope of the arm, shelf aisles for an AMR |
| Time limits | Expected lifetime, service intervals, wear-out | Brake wear over five years |
| Environmental limits | Temperature, dust, lighting, electromagnetic environment | Reflective floors affecting laser scanners |
| Interfaces | Other machines, networks, humans, upstream and downstream processes | Conveyor handoff, fleet management commands |

Changes to any limit (a new payload, a new site, a new user group) can invalidate the assessment.

### Hazard Identification (Input to Assessment)

Hazard identification feeds the assessment. Common techniques include checklists, preliminary hazard analysis, HAZOP, FMEA, FTA, STPA, what-if analysis, and task-based analysis. Coverage must include:

- **All life cycle phases:** transport, installation, commissioning, normal operation, setup, teaching, fault recovery, maintenance, cleaning, decommissioning.
- **All operating modes:** automatic, manual, collaborative, maintenance, degraded.
- **All user groups:** operators, maintenance staff, bystanders, visitors.
- **Foreseeable misuse and defeat of safeguards.**
- **Hazard categories:** mechanical, electrical, thermal, energy storage, battery, radiation, noise and vibration, ergonomic, environmental, software and control, cybersecurity, human factors.

Many injuries occur during non-routine tasks, when guards are open or bypassed and people are closest to the machine, so task-based analysis is essential.

### Risk Estimation

#### Risk Elements

Risk is estimated from the severity of harm and the probability of its occurrence. The probability is itself decomposed:

$$R = f(S, P_{harm})$$



$$P_{harm} = P_{exposure} \times P_{event} \times P_{no\ avoidance}$$

| Element | Meaning | Influences |
| --- | --- | --- |
| Severity (S) | Magnitude of the harm | Energy, mass, speed, body region, sharp edges, temperature |
| Exposure ($P_{exposure}$) | How often and how long a person is in the hazard zone | Task frequency, need for access, duration, number of people |
| Event occurrence ($P_{event}$) | Likelihood of the hazardous event | Reliability, failure rates, software quality, misuse tendency, security |
| Possibility of avoidance ($P_{no\ avoidance}$) | Chance the person cannot avoid or limit the harm | Speed of onset, visibility, reaction time, escape routes, training |

The decomposition shows why different measures work: access control reduces exposure, reliable design and diagnostics reduce event occurrence, and slow, visible, or compliant motion improves avoidance and reduces severity.

A simple product $R = P_{harm} \times S$ hides important differences, because a very rare catastrophic event and a frequent minor event can produce equal numeric values while being treated very differently. Standards therefore usually use **risk graphs, matrices, or categorized parameters** rather than a single multiplied number.

#### Estimation Approaches

| Approach | Description | Typical Use |
| --- | --- | --- |
| Qualitative matrix | Severity and likelihood categories map to a risk class | Project-level hazard logs, early assessment |
| Risk graph | Parameters (S, F, P) lead to a required integrity level | ISO 13849-1 PLr determination |
| Numerical scoring | Parameter scores are added or multiplied into an index | Industrial practice (for example, hazard rating number methods) |
| Quantitative analysis | Failure rates, exposure times, and consequence models yield probabilities | Fault tree quantification, IEC 61508 target failure measures |
| Layer of protection analysis (LOPA) | Semi-quantitative accounting of independent protection layers | Process industry, relevant to automated process plants |
| Scenario-based and simulation-assisted | Scenario catalogs and simulation estimate exposure and collision outcomes | Autonomous robots and AMRs |

Early in a project, likelihood is a judgment. Record the rationale and assumptions so a reviewer can challenge them.

#### Illustrative Qualitative Matrix

The following generic matrix is for project hazard logs. It is not a standard-mandated tool, and organizations define their own cell ratings and required actions.

| Severity \ Likelihood | Rare | Unlikely | Possible | Likely |
| --- | --- | --- | --- | --- |
| Catastrophic | Medium | High | Unacceptable | Unacceptable |
| Critical | Medium | High | High | Unacceptable |
| Marginal | Low | Medium | Medium | High |
| Negligible | Low | Low | Low | Medium |

| Risk Class | Typical Required Action |
| --- | --- |
| Unacceptable | Design change required before release |
| High | Risk reduction required, with senior review and justified residual risk |
| Medium | Reduce as far as reasonably practicable, document rationale |
| Low | Accept with monitoring |

#### Risk Graph for Required Performance Level

ISO 13849-1 determines the **required Performance Level (PLr)** of a safety function from three parameters.

| Parameter | Option | Meaning |
| --- | --- | --- |
| Severity (S) | S1 | Slight, normally reversible injury |
|  | S2 | Serious, normally irreversible injury, including death |
| Frequency and/or duration of exposure (F) | F1 | Seldom to less often, and/or short exposure time |
|  | F2 | Frequent to continuous, and/or long exposure time |
| Possibility of avoiding the hazard or limiting harm (P) | P1 | Possible under specific conditions |
|  | P2 | Scarcely possible |

The standard's graph maps combinations to PLr (a lowest to e highest). Two anchor points are well known: **S1, F1, P1 leads to PL a**, and **S2, F2, P2 leads to PL e**. Intermediate combinations must be read from the normative graph and are not reproduced here.

**Example:** a table-driven helper that encodes a risk graph as data, so assessments are reproducible and testable. The mapping below is a **placeholder structure with only the two anchor points filled from the text above**. Replace the remaining entries with the values from the normative standard before any use.

```python
from dataclasses import dataclass

# Placeholder mapping. Only the two anchor combinations are stated in this reference.
# Fill every other entry from the normative risk graph of the applicable standard.
RISK_GRAPH = {
    ("S1", "F1", "P1"): "a",
    ("S2", "F2", "P2"): "e",
    # ("S1", "F1", "P2"): ...,   # to be filled from the standard
    # ("S1", "F2", "P1"): ...,
    # ... remaining combinations
}


@dataclass(frozen=True)
class SafetyFunctionRisk:
    function_id: str
    severity: str    # "S1" or "S2"
    exposure: str    # "F1" or "F2"
    avoidance: str   # "P1" or "P2"


def required_pl(r: SafetyFunctionRisk) -> str:
    key = (r.severity, r.exposure, r.avoidance)
    if key not in RISK_GRAPH:
        raise KeyError(
            f"{r.function_id}: combination {key} not populated; "
            "complete the table from the normative standard"
        )
    return RISK_GRAPH[key]


for r in [
    SafetyFunctionRisk("SF-01", "S2", "F2", "P2"),
    SafetyFunctionRisk("SF-02", "S1", "F1", "P1"),
    SafetyFunctionRisk("SF-03", "S2", "F1", "P1"),
]:
    try:
        print(f"{r.function_id}: PLr = {required_pl(r)}")
    except KeyError as exc:
        print(f"ERROR: {exc}")
```

**Output**

```text
SF-01: PLr = e
SF-02: PLr = a
ERROR: SF-03: combination ('S2', 'F1', 'P1') not populated; complete the table from the normative standard
```

Failing loudly on an unpopulated entry is deliberate. A silent default in a safety assessment tool is a latent defect.

#### Integrity Level Systems

| Standard / Domain | Level Scheme | Determined From |
| --- | --- | --- |
| ISO 13849-1 (machinery) | PL a to e, Categories B, 1, 2, 3, 4 | S, F, P risk graph |
| IEC 62061 (machinery) | SIL 1 to 3 (SIL claim limit) | Severity, frequency and duration, probability of event, avoidance |
| IEC 61508 (generic) | SIL 1 to 4 | Risk graph, LOPA, or quantitative methods |
| ISO 26262 (road vehicles) | ASIL A to D (and QM) | Severity, exposure, controllability |
| ISO 25119 (agricultural) | AgPL a to e | Severity, exposure, controllability |
| MIL-STD-882E (system safety) | Risk assessment codes by severity and probability | Severity and probability categories |

**Approximate PL to PFH correspondence** (ISO 13849-1, high demand or continuous mode):

| PL | PFH (per hour) | Approximate SIL equivalent |
| --- | --- | --- |
| a | $\geq 10^{-5}$ to $< 10^{-4}$ | none |
| b | $\geq 3 \times 10^{-6}$ to $< 10^{-5}$ | 1 |
| c | $\geq 10^{-6}$ to $< 3 \times 10^{-6}$ | 1 |
| d | $\geq 10^{-7}$ to $< 10^{-6}$ | 2 |
| e | $\geq 10^{-8}$ to $< 10^{-7}$ | 3 |

### Risk Evaluation and Acceptance

#### Tolerable Risk

Zero risk is unattainable for any system that performs useful physical work, so the evaluation compares the estimated risk with **acceptance criteria**. Frameworks differ:

| Framework | Idea |
| --- | --- |
| ALARP / SFAIRP | Risk is divided into an unacceptable region, a tolerable region where it must be reduced as far as reasonably practicable, and a broadly acceptable region |
| State of the art (machinery) | Risk reduction must use the best available protective measures consistent with intended use and standards |
| Comparison with existing systems (GAMAB, MEM) | New systems must be at least as safe as comparable existing ones |
| Quantitative targets | Target failure measures (PFH, PFD) derived from tolerable risk |

```mermaid
flowchart TB
    U["Unacceptable region: risk cannot be justified except in extraordinary circumstances"]
    T["Tolerable region (ALARP): reduce as far as reasonably practicable; accept only if reduction is impracticable or grossly disproportionate"]
    B["Broadly acceptable region: manage and monitor"]
    U --> T --> B
```

#### Evaluation Questions

For each hazard, the evaluation asks:

1. Is the estimated risk within the acceptance criteria?
2. Do applicable product standards (for example, ISO 10218, ISO 3691-4) prescribe specific measures regardless of the estimate?
3. Is the measure consistent with the state of the art?
4. Can further reduction be achieved at reasonable effort?
5. Is the residual risk communicated to users?

Acceptance of residual risk should be an explicit, recorded decision by a named, competent, and authorized person or body, not a default outcome.

### Risk Reduction

#### The Three-Step Method

Measures are applied in a strict priority order, from most to least effective:

| Step | Measure Type | Principle | Robotics Examples |
| --- | --- | --- | --- |
| 1 | Inherently safe design | Remove the hazard or reduce risk through design | Lower speed and payload, rounded geometry, no pinch points, limited joint torque, lower voltage, mechanical stops, counterbalance |
| 2 | Safeguarding and complementary protective measures | Prevent access to the hazard or stop hazardous motion when a person approaches | Fixed guards, interlocked doors, light curtains, laser scanners, safety mats, emergency stop, safety-rated monitored stop, enabling device |
| 3 | Information for use | Inform users of residual risk | Warning labels, manuals, floor markings, training, personal protective equipment, procedures |

```mermaid
flowchart TD
    S1["Step 1: Inherently safe design (eliminate or reduce the hazard at its source)"] --> Q1{"Risk adequately reduced?"}
    Q1 -- "No" --> S2["Step 2: Safeguarding and complementary protective measures"]
    Q1 -- "Yes" --> DONE["Document and verify"]
    S2 --> Q2{"Risk adequately reduced?"}
    Q2 -- "No" --> S3["Step 3: Information for use"]
    Q2 -- "Yes" --> DONE
    S3 --> Q3{"Residual risk tolerable?"}
    Q3 -- "No" --> REDESIGN["Redesign: return to Step 1"]
    Q3 -- "Yes" --> DONE
```

Step 3 measures alone are generally not acceptable for high-severity hazards, because they depend on human behavior and attention.

#### Which Risk Element Does Each Measure Reduce?

| Measure | Severity | Exposure | Event Probability | Avoidance |
| --- | --- | --- | --- | --- |
| Lower speed, lower mass, lower force | Strong |  |  | Improves |
| Rounded or padded surfaces | Strong |  |  |  |
| Compliant actuators and force limiting | Strong |  |  |  |
| Fixed guard or interlocked door |  | Strong |  |  |
| Automation of the hazardous task |  | Strong |  |  |
| Light curtain, scanner, protective stop | Reduces (by stopping) | Strong |  | Improves |
| Diagnostics, redundancy, quality processes |  |  | Strong |  |
| Slow, visible, or audible motion cues |  |  |  | Strong |
| Training and procedures |  |  | Slight | Slight |

Matching the measure to the dominant risk element avoids spending effort where it has little effect.

#### Inherently Safe Design in Robotics

- **Reduce stored energy:** lower payload, lower maximum speed, lighter links, smaller motors.
- **Remove pinch and shear points:** gaps larger than body-part dimensions, or small enough to prevent entry.
- **Limit force and pressure:** compliant joints, series elastic actuators, soft covers.
- **Use passive safe states:** brakes that engage on power loss, springs, mechanical locks.
- **Limit workspace:** mechanical hard stops that bound the reach envelope.
- **Choose safer technologies:** low-voltage buses, intrinsically safe grippers, cell chemistries with lower thermal runaway risk.
- **Design for safe maintenance:** accessible lockout points, tools that avoid reaching into the workspace.

#### Safeguarding and Safety Functions

When inherent design is insufficient, safety functions provide protection. Each safety function is specified with its trigger, safe state, response time, integrity target, fault reaction, and reset behavior (see the safety function template below). Common functions include emergency stop, protective stop, safe torque off (STO), safe stop 1 and 2 (SS1, SS2), safely limited speed (SLS), safely limited position, safe brake control, speed and separation monitoring (SSM), power and force limiting (PFL), hand guiding, enabling device monitoring, and safe obstacle detection for mobile robots.

| Field | Content |
| --- | --- |
| ID | Unique identifier |
| Hazardous event | Event being mitigated |
| Trigger | Condition that activates the function |
| Safe state | State to reach |
| Reaction | How the safe state is reached (for example SS1 then STO) |
| Response time | Maximum time from trigger to safe state |
| Operating modes | Where the function is active |
| Integrity target | Required PL, SIL, or ASIL |
| Fault reaction | Behavior on detected failure |
| Reset behavior | Conditions for resuming operation |
| Validation method | How effectiveness is demonstrated |

#### Safety Distance and Timing

For protective devices that detect approach, the minimum distance between the device and the hazard follows the general form of ISO 13855:

$$S = (K \times T) + C$$



$$T = t_{sensor} + t_{logic} + t_{output} + t_{stop}$$

$S$ is the minimum distance, $K$ the assumed approach speed, $T$ the total stopping time, and $C$ an additional distance depending on detection capability and reach-over possibilities. Parameter values come from the standard and the device datasheets. A latency regression in safety logic or wear in brakes increases $T$ and can invalidate a layout, which makes timing a risk-reduction property that software must preserve.

**Example:** a check that verifies measured timing against the budget implied by a fixed installed distance, rearranging the formula to solve for the permitted total time.

```python
def max_allowed_stop_time_s(installed_distance_mm, k_mm_per_s, c_mm):
    """Rearranged S = K*T + C  ->  T_max = (S - C) / K."""
    return (installed_distance_mm - c_mm) / k_mm_per_s


def check_timing(installed_distance_mm, k_mm_per_s, c_mm, measured_ms):
    t_max_s = max_allowed_stop_time_s(installed_distance_mm, k_mm_per_s, c_mm)
    t_meas_s = sum(measured_ms.values()) / 1000.0
    margin_s = t_max_s - t_meas_s
    return t_max_s, t_meas_s, margin_s


# Illustrative values only. Use the standard and device datasheets in real work.
measured = {"sensor": 20.0, "logic": 10.0, "output": 15.0, "stop": 250.0}
t_max, t_meas, margin = check_timing(
    installed_distance_mm=700.0, k_mm_per_s=2000.0, c_mm=100.0, measured_ms=measured)

print(f"Allowed total time : {t_max*1000:.0f} ms")
print(f"Measured total time: {t_meas*1000:.0f} ms")
print(f"Margin             : {margin*1000:.0f} ms")
print("PASS" if margin >= 0 else "FAIL: relayout or reduce stopping time")
```

**Output**

```text
Allowed total time : 300 ms
Measured total time: 295 ms
Margin             : 5 ms
PASS
```

A 5 ms margin is thin. Real assessments define a minimum margin, measure at worst-case payload, speed, and wear, and re-measure after changes.

#### Information for Use

Information for use does not remove hazards. It communicates residual risk. Effective practice:

- State residual hazards, the situations where they remain, and the required precautions.
- Give instructions for safe setup, operation, maintenance, and recovery.
- Mark hazard zones on the floor and on equipment.
- Define training and competence requirements.
- Specify personal protective equipment where it is a necessary complement.
- Make status indications unambiguous (mode, motion enabled, stop reason).

#### Verifying Whether a Measure Is Adequate

A measure is adequate only if it:

- Reduces the targeted risk element enough to reach the acceptance criteria.
- Introduces no new hazards (for example, a guard that creates a trapping space or blocks visibility).
- Is compatible with the working method, so users have no motivation to defeat it.
- Is maintainable and testable over the life of the system.
- Does not degrade the effectiveness of other measures.

### Defeat of Protective Measures

Protective measures that obstruct work get bypassed. Defeat is a foreseeable misuse, so the assessment must analyze it.

| Cause of Defeat | Design Response |
| --- | --- |
| Frequent nuisance trips | Improve sensor geometry, filtering, and field design; analyze the trip rate in validation |
| Slow or awkward recovery after a stop | Provide safe, fast, authorized recovery procedures |
| Need to enter the zone for routine tasks | Provide safe access methods (for example, muting with strict conditions, or a restricted-speed access mode) |
| Easily bypassed interlocks | Use coded or tamper-resistant devices, and monitor for bypass |
| Unclear indication of state | Improve status indicators and mode feedback |
| Pressure to increase throughput | Design the process so safe operation is also the efficient path |

Software can contribute by logging bypass events, requiring authentication for safety-relevant mode changes, and removing the need for bypass by improving the workflow.

### Worked Example: Collaborative Pick-and-Place Cell

**System:** a collaborative arm loads parts into a machine. An operator replaces material bins and occasionally clears jams in the shared workspace.

#### Step 1: Limits

| Limit | Value |
| --- | --- |
| Use | Trained operators; automatic and collaborative modes; foreseeable misuse includes reaching in during motion and defeating the enabling switch |
| Space | Reach envelope of 900 mm, operator access from the front |
| Time | Eight-year lifetime, brake test interval defined |
| Environment | Indoor factory, moderate dust |

#### Step 2: Hazard Identification and Risk Estimation

| ID | Hazardous Event | Harm | S | F | P | Initial Risk |
| --- | --- | --- | --- | --- | --- | --- |
| H1 | Arm moves at hazardous speed while the operator's hand is in the workspace | Crush or impact injury | S2 | F2 | P2 | High |
| H2 | Gripper closes with fingers between jaws | Finger crush | S2 | F2 | P1 | Medium to High |
| H3 | Brake fails with the arm raised, person beneath | Impact, crush | S2 | F1 | P2 | Medium to High |
| H4 | Robot runs at full automatic speed while in collaborative mode | Impact at high speed | S2 | F2 | P2 | High |

These ratings are illustrative. Real estimates use the agreed method and are justified in the report.

#### Step 3: Risk Reduction by the Three-Step Method

| ID | Step 1: Inherent Design | Step 2: Safeguarding / Safety Function | Step 3: Information |
| --- | --- | --- | --- |
| H1 | Reduce maximum speed, reduce tool mass, rounded geometry | Speed and separation monitoring or protective stop via safety laser scanner; or power and force limiting | Floor markings, training |
| H2 | Gripper with limited force, finger guards | Safe force monitoring, enabling device for manual gripper release | Warning label on gripper |
| H3 | Counterbalance, lower payload | Safe brake control with periodic brake test, STO | Instruction for safe positioning during maintenance |
| H4 | Mode-dependent speed profile | Safely limited speed in collaborative mode, secure mode selection | Mode indicator light |

#### Step 4: Residual Risk Evaluation

| ID | Residual Risk | Decision | Condition |
| --- | --- | --- | --- |
| H1 | Medium | Accept | Validation shows stopping distance within the layout, trip rate acceptable |
| H2 | Low | Accept | Force measurements below the permitted limits |
| H3 | Medium | Accept | Brake test automated and mandatory, mechanical lock for maintenance |
| H4 | Medium | Accept | Mode selection verified, speed limit tested in fault injection |

#### Step 5: Safety Function Specification (H1)

| Field | Value |
| --- | --- |
| ID | SF-01 |
| Hazardous event | Arm moves at hazardous speed while a person is inside the monitored zone |
| Function | Speed and separation monitoring with protective stop below a minimum distance |
| Input | Dual-channel safety-rated laser scanner (illustrative) |
| Logic | Safety controller evaluating zones every cycle |
| Output | Safe stop 1 followed by STO via safety-rated drive |
| Safe state | Drives de-energized, brakes engaged |
| Response time | At most 200 ms from zone violation to the start of deceleration (illustrative); total stopping time verified by measurement |
| Integrity target | PL d, Category 3 (illustrative, derived from the risk graph) |
| Fault reaction | Any detected sensor or logic fault commands the safe state |
| Reset | Manual reset from outside the protected area |

### Collaborative Operation Risk Assessment

Collaborative applications require risk assessment of the **contact** between robot and person. ISO/TS 15066 describes four collaborative operation types (the specific content and current edition status should be verified):

| Collaborative Mode | Principle | Key Risk Parameters |
| --- | --- | --- |
| Safety-rated monitored stop | Robot stops when a person enters the collaborative workspace and resumes when they leave | Stop reliability, response time |
| Hand guiding | Operator guides the robot by hand through a controlled device | Enabling device, safe speed, safe force |
| Speed and separation monitoring | Robot speed adapts to the distance between person and robot | Protective separation distance, detection capability |
| Power and force limiting | Contact is permitted but forces and pressures are limited to biomechanical thresholds | Contact type (transient or quasi-static), body region, force and pressure limits, effective mass, speed |

For power and force limiting, the assessment analyzes each potential contact (body region, contact geometry, effective mass, approach speed) and compares measured force and pressure with body-region limits. A simplified energy-based reasoning for transient contact uses the kinetic energy transferred:

$$E_k = \tfrac{1}{2}\, m_{eff}\, v^2$$

where $m_{eff}$ is the effective mass of the moving system at the contact and $v$ the relative speed. The permitted speed for a given body region follows from the permitted force or pressure and the system's stiffness and effective mass. The limit values are defined in the standard and in technical specifications, and real validation uses calibrated force and pressure measurement devices rather than calculations alone.

### Mobile Robots and Autonomous Systems

Mobile robot risk assessment adds hazards from travel in shared environments:

| Aspect | Consideration |
| --- | --- |
| Hazards | Collision with people and objects, crushing against fixed structures, falling loads, tip-over on slopes, battery fire |
| Environment | Pedestrian crossings, doors, ramps, narrow aisles, reflective or glass surfaces |
| Safety functions | Safety-rated obstacle detection with speed-dependent protective fields, safe speed limiting, emergency stop, safe brake control, safe field switching |
| Stopping distance | Depends on speed, payload, floor friction, and braking system; protective field size must cover total stopping distance plus detection and reaction |
| Standards | ISO 3691-4, ANSI/RIA R15.08 (verify current editions and regional applicability) |

Autonomous and learning-enabled systems extend the assessment problem:

- **Hazards without failures:** the system may behave unsafely when every component works as specified, due to perception limits or planning errors. SOTIF-style analysis (ISO 21448 for road vehicles) addresses triggering conditions and performance limitations.
- **Operational design domain (ODD):** define the conditions the system is designed for, and treat leaving the ODD as a hazardous situation that requires a minimal-risk reaction.
- **Learned components:** apply interface-level analysis (missing object, ghost object, wrong class, late output) and use statistical performance evidence with confidence bounds, plus runtime monitors.
- **Safety monitor pattern:** a small, high-integrity supervisor constrains the outputs of a complex, lower-integrity planner. The required integrity then concentrates on the monitor and its freedom from interference.
- **Scenario-based assessment:** use scenario catalogs, simulation (with a qualified simulator), and field data to estimate exposure and coverage of the ODD.

### Software's Role in Risk Reduction

#### Software as a Protective Measure

| Software Function | Risk Element Addressed |
| --- | --- |
| Safe speed and position limiting | Severity, event probability |
| Zone and mode logic | Exposure, event probability |
| Protective stop handling | Exposure, severity |
| Diagnostics and watchdogs | Event probability |
| Brake and safety input test routines | Event probability (latent faults) |
| Secure mode selection and authentication | Event probability (misuse, security) |

#### Software as a Source of Risk

Defects in non-safety code can issue unsafe commands, or interfere with safety code that shares a processor, memory, or bus. Principles for keeping software from raising risk:

| Principle | Explanation |
| --- | --- |
| Keep the safety function small and simple | Easier to analyze, test, and verify |
| Separate safety from non-safety | Separate processors or provable partitioning (memory protection, time partitioning) |
| Fail to a defined safe state | Map every detected failure to a reaction |
| Do not trust inputs | Validate range, plausibility, freshness, and sequence |
| Bound timing | Define and test worst-case execution time and end-to-end latency |
| Deterministic behavior | Avoid unbounded loops and uncontrolled dynamic allocation in safety code |
| Traceability | Link hazard to requirement to design to code to test |
| Independent verification | Review and test by people not involved in implementation |

Software faults are **systematic**: they do not wear out, and they are controlled through process rigor (requirements, design, coding rules, verification, testing), not statistics.

#### Residual-Risk-Aware Runtime Behavior

Software can also act on residual risk in operation, for example by lowering speed when conditions degrade. The following sketch derives a speed limit from the distance to the nearest person and the system's stopping characteristics, using a simple constant-deceleration stopping model. It is a teaching illustration of the principle, not a certified implementation.

```python
import math


def speed_limit_for_distance(distance_m, reaction_time_s, decel_mps2,
                             safety_margin_m=0.3, v_max=1.5):
    """Largest speed v such that reaction distance + braking distance + margin <= distance.

        d = v * t_r + v^2 / (2 * a) + margin
    Solve the quadratic  v^2/(2a) + t_r * v - (d - margin) = 0  for v >= 0.
    """
    available = distance_m - safety_margin_m
    if available <= 0.0:
        return 0.0
    a, t_r = decel_mps2, reaction_time_s
    v = a * (-t_r + math.sqrt(t_r * t_r + 2.0 * available / a))
    return max(0.0, min(v, v_max))


for d in [0.2, 0.5, 1.0, 2.0, 5.0]:
    v = speed_limit_for_distance(d, reaction_time_s=0.3, decel_mps2=1.0)
    print(f"distance {d:4.1f} m -> max speed {v:4.2f} m/s")
```

**Output**

```text
distance  0.2 m -> max speed 0.00 m/s
distance  0.5 m -> max speed 0.34 m/s
distance  1.0 m -> max speed 0.71 m/s
distance  2.0 m -> max speed 1.17 m/s
distance  5.0 m -> max speed 1.50 m/s
```

A real implementation of such a limit belongs in a safety-rated controller with validated parameters, because a general-purpose, non-real-time process cannot provide the integrity a safety function requires.

### Documentation and Traceability

#### Risk Assessment Report Contents

| Section | Contents |
| --- | --- |
| Scope and limits | System description, use limits, space limits, time limits, environment |
| Methods | Techniques used, scales, acceptance criteria, team and roles |
| Hazard list | Hazards, hazardous situations, events, harm, life cycle phase, mode |
| Risk estimation | Parameters, initial risk, rationale |
| Risk reduction | Measures by three-step category, linked requirements |
| Residual risk | Estimate, acceptance decision, conditions, responsible person |
| Verification and validation references | Test plans and results proving the measures work |
| Information for use | Residual risks communicated to users |
| Revision history | Changes, reasons, approvals |

#### Traceability Chain

```mermaid
flowchart LR
    H["Hazard and hazardous event"] --> RE["Risk estimate"]
    RE --> RM["Risk reduction measure"]
    RM --> SF["Safety function and integrity target"]
    SF --> REQ["Safety requirements (system, hardware, software)"]
    REQ --> IMP["Design and implementation"]
    IMP --> VER["Verification"]
    VER --> VAL["Validation: residual risk confirmed"]
    VAL --> RR["Residual risk record and information for use"]
```

**Example:** a consistency check over a hazard log that finds missing measures, high residual risk, and missing validation evidence.

```python
RISK_ORDER = {"Low": 1, "Medium": 2, "High": 3, "Unacceptable": 4}
ACCEPTABLE_RESIDUAL = {"Low", "Medium"}

hazards = [
    {"id": "H1", "initial": "High", "residual": "Medium",
     "measures": ["SF-01", "DES-02"], "validated": True,  "accepted_by": "Safety Manager"},
    {"id": "H2", "initial": "High", "residual": "Low",
     "measures": ["DES-05"],          "validated": False, "accepted_by": "Safety Manager"},
    {"id": "H3", "initial": "High", "residual": "High",
     "measures": ["SF-03"],          "validated": True,  "accepted_by": None},
    {"id": "H4", "initial": "Medium", "residual": "Medium",
     "measures": [],                  "validated": False, "accepted_by": None},
]

findings = []
for h in hazards:
    if RISK_ORDER[h["initial"]] >= RISK_ORDER["Medium"] and not h["measures"]:
        findings.append(f"{h['id']}: risk above Low with no risk reduction measure")
    if RISK_ORDER[h["residual"]] < RISK_ORDER[h["initial"]] and not h["validated"]:
        findings.append(f"{h['id']}: claimed risk reduction without validation evidence")
    if h["residual"] not in ACCEPTABLE_RESIDUAL:
        findings.append(f"{h['id']}: residual risk {h['residual']} exceeds acceptance criteria")
    if h["accepted_by"] is None:
        findings.append(f"{h['id']}: residual risk not formally accepted by a named person")

print("\n".join(findings) if findings else "No findings")
print("Release gate:", "FAIL" if findings else "PASS")
```

**Output**

```text
H2: claimed risk reduction without validation evidence
H3: residual risk High exceeds acceptance criteria
H3: residual risk not formally accepted by a named person
H4: risk above Low with no risk reduction measure
H4: residual risk not formally accepted by a named person
Release gate: FAIL
```

Such checks catch administrative gaps only. Independent review of the assessment content is still required.

### Verification and Validation of Risk Reduction

Risk reduction is a claim until demonstrated.

| Activity | Question Answered | Examples |
| --- | --- | --- |
| Verification | Was the measure built to its specification? | Reviews, static analysis, unit and integration tests, PL calculation, fault injection |
| Validation | Does the measure actually reduce the real risk in the real context? | Intrusion tests, stopping distance measurement at worst-case payload and wear, force and pressure measurement, misuse tests, environmental tests |

Validation of a protective stop should include approach from several angles and speeds, worst-case load, degraded brake condition, loss of one channel, simulated sensor failure, and attempted bypass. A measure that passes functional tests but fails under foreseeable misuse has not reduced the risk.

### Maintaining the Assessment Over the Life Cycle

Risk assessment is a living activity. Triggers for reassessment include:

- Design changes, new variants, new tooling, payload changes.
- Software updates, parameter changes, safety configuration changes.
- New operating environment, layout changes, new user groups.
- Incidents, near misses, and field failure data.
- Changes in standards, regulations, or the state of the art.
- Evidence that safeguards are being defeated.

```mermaid
flowchart TD
    T["Trigger: change, incident, field data, new standard"] --> I["Identify affected hazards via traceability"]
    I --> R["Reassess risk and verify existing measures remain valid"]
    R --> Q{"Risk still tolerable?"}
    Q -- "Yes" --> U["Update records and baseline"]
    Q -- "No" --> RR["Additional risk reduction"]
    RR --> V["Verify and validate affected measures"]
    V --> U
    U --> F["Feed back into information for use and training"]
```

Safety-relevant software changes should go through change impact analysis, with trace links used to select the requirements and tests that must be repeated.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Starting with safeguards instead of inherent design | Higher cost, weaker protection, more reliance on human behavior | Apply the three-step method in order |
| Treating information for use as a main measure for severe hazards | Residual risk remains high | Reserve it for residual risk communication |
| Incomplete limits definition | Assessment invalid for actual use | Define use, space, time, and environment explicitly and revisit on change |
| Ignoring non-routine tasks and foreseeable misuse | Injuries during setup, recovery, and maintenance | Include task-based analysis and misuse scenarios |
| Single-number risk scores without rationale | Non-defensible conclusions | Record parameter rationale and use the normative method |
| Assuming a safeguard is perfect | Latent dependence on one mechanism | Analyze failure and bypass of every safeguard |
| New hazards from protective measures | Net risk not reduced | Re-assess after each measure |
| Safeguards that obstruct work | Defeat and bypass | Involve operators, measure nuisance trips, design the efficient path to be the safe one |
| Safety distance computed once | Invalid after latency or wear changes | Re-measure timing after software and hardware changes |
| Integrity level assigned without architecture evidence | Claimed PL or SIL not achieved | Verify with category, diagnostic coverage, MTTFd, common cause measures |
| Mixed safety and non-safety software without isolation | Interference or full-codebase rigor | Partition and analyze freedom from interference |
| Residual risk accepted implicitly | No accountability | Record a named, authorized acceptance decision |
| Assessment treated as a one-time document | Obsolete analysis | Define reassessment triggers and update under change control |
| Ignoring security | Unauthorized changes defeat safety functions | Include configuration and command authorization in the assessment |

### Practical Checklist

1. Define use limits, space limits, time limits, environment, interfaces, and foreseeable misuse.
2. Identify hazards across all life cycle phases, operating modes, and user groups using several techniques.
3. Estimate risk with an agreed method (matrix, risk graph, or quantitative) and record the rationale for every parameter.
4. Evaluate against acceptance criteria and against prescriptive requirements in applicable product standards.
5. Reduce risk in order: inherently safe design, safeguarding and safety functions, then information for use.
6. Match each measure to the risk element it addresses (severity, exposure, event probability, avoidance).
7. Specify each safety function with trigger, safe state, response time, integrity target, fault reaction, and reset behavior.
8. Calculate safety distances and timing budgets from measured response and stopping times, with margin.
9. Check that no new hazards or defeat incentives have been introduced, then re-estimate residual risk.
10. Keep safety-related software small, isolated, deterministic, and independently verified.
11. Verify and validate each measure, including worst-case conditions, fault injection, and misuse.
12. Record residual risk, the acceptance decision with a named person, and information for use.
13. Maintain traceability from hazard to measure to requirement to test, with automated gap checks.
14. Reassess on change, incident, new environment, or evidence of defeat.

**Key Points**

- Risk assessment (analysis plus evaluation) determines how much risk reduction is required. Risk reduction delivers it. The two repeat until the residual risk is tolerable and no new hazards remain.
- Risk is estimated from severity and probability of harm, with probability decomposed into exposure, event occurrence, and possibility of avoidance. Each factor points to a different class of measure.
- Standards generally use risk graphs, matrices, or categorized parameters rather than a single multiplied number, and they map results to integrity levels (PL, SIL, ASIL).
- The three-step method sets the priority: inherently safe design first, then safeguarding and safety functions, then information for use. Information alone is generally inadequate for severe hazards.
- Tolerable risk is a documented, justified, explicitly accepted position, not zero risk. ALARP and similar frameworks structure the decision.
- Safety distance depends on total stopping time, so software latency, brake wear, and payload directly affect whether a layout remains safe.
- Protective measures that obstruct work get defeated, so the assessment must treat defeat as a foreseeable misuse and design the safe path to be the efficient path.
- Software contributes to risk reduction and is also a risk source. Keep safety software small, isolated, deterministic, and independently verified, and treat its faults as systematic.
- Risk reduction is a claim until validated in the real context under worst-case, fault, and misuse conditions.
- The assessment is a living record. Reassess on design, software, environment, or user changes and on incidents, and keep traceability from hazard to evidence.
- Autonomous and learning-enabled systems need additional methods (ODD definition, SOTIF-style analysis, safety monitors, scenario-based assessment). Levels, tables, and parameter values vary by standard and edition, so treat those here as illustrative and confirm against the normative documents.

**Conclusion**

Risk assessment and risk reduction turn the vague goal of being safe into a controlled, evidence-based loop. Limits are set, hazards are identified, risk is estimated and evaluated against explicit criteria, and measures are applied in order of effectiveness: design out the hazard, guard against it, and only then inform about what remains. Every measure is re-assessed, verified, and validated under realistic conditions, and the residual risk is recorded and formally accepted. For robotics and automation, the practical discipline is to analyze all modes and misuse paths, preserve timing and independence in software-based safety functions, avoid creating incentives to defeat protection, and keep the assessment current as the system, its software, and its environment change.

**Related Topics**

- Hazard identification techniques: PHA, HAZOP, FMEA, FTA, and STPA
- Safety Integrity Levels, Performance Levels, and ASIL allocation
- ISO 13849-1 Performance Level calculation: categories, MTTFd, diagnostic coverage, and common cause failure
- Safety functions, safe states, and response time budgeting
- Layer of Protection Analysis (LOPA) and quantitative risk assessment
- Collaborative robot risk assessment: ISO 10218, ISO/TS 15066, and biomechanical limits
- Mobile robot safety: ISO 3691-4 and ANSI/RIA R15.08
- Safety requirements engineering and bidirectional traceability
- Verification and validation of safety functions, fault injection, and timing analysis
- SOTIF, operational design domain, and risk assessment for learning-enabled components
- Safety and security co-engineering (IEC 62443, ISO/SAE 21434)
- Safety cases and Goal Structuring Notation