## Risk Assessment and Hazard Analysis


### Overview

Risk assessment and hazard analysis form the foundation of every functional safety project. Before a safety PLC, safety relay, or guard system can be specified, the engineer must know *what can go wrong*, *how badly*, *how often*, and *how much risk reduction is needed*. The output of this work drives the choice of safety functions and their required integrity (Safety Integrity Level, SIL, or Performance Level, PL).

Two related activities are distinguished:

- **Hazard analysis (hazard identification)**: systematically finding sources of potential harm and the events through which they could injure people or damage property and the environment.
- **Risk assessment**: estimating and evaluating the risk from each identified hazard (combining severity and likelihood), and deciding whether the risk is tolerable or requires further reduction.

Refresher on two prerequisite concepts:

- A **hazard** is a potential source of harm (for example, a rotating shaft, stored pressure, or a hot surface).
- **Risk** is the combination of the probability of occurrence of harm and the severity of that harm.

**Key Points**

- Risk assessment is an *iterative* process: assess, reduce, re-assess, until residual risk is tolerable.
- The result is documented, traceable, and owned. Undocumented assessments cannot be verified or maintained.
- Method selection (risk graph, matrix, LOPA, HAZOP, FMEA, and others) depends on the domain (machinery vs. process industry), the stage of the project, and the required rigor.
- Specific standards, tables, and numerical criteria differ by standard and edition. Confirm against the current edition of the standard in force for the jurisdiction.

---

### Terminology

| Term | Meaning |
| --- | --- |
| Hazard | Potential source of harm |
| Hazardous situation | Circumstance in which a person, property, or environment is exposed to one or more hazards |
| Hazardous event | Event that can cause harm |
| Harm | Physical injury or damage to health, property, or the environment |
| Severity | Extent of possible harm |
| Probability of occurrence | Likelihood that harm occurs, made up of exposure, hazardous event occurrence, and possibility of avoidance or limitation |
| Risk | Combination of probability and severity of harm |
| Tolerable (acceptable) risk | Risk accepted in a given context based on current values of society |
| Residual risk | Risk remaining after protective measures |
| Intended use | Use of the machine or process in accordance with the information provided by the supplier |
| Reasonably foreseeable misuse | Use not intended by the designer but which may result from readily predictable human behavior |
| Limits of the machine or process | Use, space, time, and other boundaries within which the assessment is carried out |
| Task | Activity performed by a person on or near the equipment (operation, setting, cleaning, maintenance, fault finding) |
| Initiating event | Cause that starts a sequence leading to a hazardous event |
| Independent protection layer (IPL) | A protection layer capable of preventing a scenario from proceeding to the consequence, independent of the initiating event and other layers |

---

### Overall Risk Assessment Process

```mermaid
flowchart TD
    A[Determine limits: intended use, foreseeable misuse, space, time, lifecycle phases] --> B[Identify hazards and hazardous situations]
    B --> C[Estimate risk for each hazard: severity and probability]
    C --> D[Evaluate risk: is it tolerable?]
    D -- No --> E[Reduce risk: design, safeguarding, safety functions, information for use]
    E --> F[Re-estimate residual risk]
    F --> D
    D -- Yes --> G[Document results and assumptions]
    G --> H[Review after changes, incidents, or periodic interval]
    H --> A
```

This iterative loop follows the general structure of ISO 12100 for machinery, and closely parallels the hazard and risk analysis phases of the IEC 61508 and IEC 61511 lifecycles.

#### Step 1: Determine the Limits

Define the scope before searching for hazards:

- **Use limits**: intended operators, environments, operating modes (automatic, manual, setup, maintenance), and foreseeable misuse.
- **Space limits**: range of movement, installation space, access points.
- **Time limits**: lifetime of the equipment, service intervals, proof-test intervals.
- **Other limits**: materials processed, environmental conditions, interfaces with other equipment.

#### Step 2: Identify Hazards

Consider *all lifecycle phases* (transport, installation, commissioning, normal operation, cleaning, maintenance, fault finding, decommissioning) and *all tasks* by all persons who might be exposed.

Common hazard categories for PLC-controlled equipment:

| Category | Examples |
| --- | --- |
| Mechanical | Crushing, shearing, entanglement, impact, drawing-in, ejection of parts |
| Electrical | Electric shock, arc flash, unintended energization |
| Thermal | Hot or cold surfaces, fire, radiation |
| Hydraulic and pneumatic | Stored energy, hose whip, pressure release |
| Chemical and biological | Toxic release, flammable atmosphere, hazardous substances |
| Noise and vibration | Hearing damage, whole-body or hand-arm vibration |
| Radiation | Laser, ionizing, electromagnetic |
| Ergonomic | Awkward posture, repetitive strain |
| Control-system related | Unexpected start-up, failure to stop, loss of control, incorrect logic, communication failure |
| Environmental | Emissions, spills |

**Unexpected start-up** and **failure to stop** are two hazards particularly relevant to PLC-based systems, because control logic, networks, and I/O failures can directly cause them.

#### Step 3: Estimate Risk

For each hazardous situation, estimate:

- **Severity of harm**: for example, minor first-aid injury, serious reversible injury, irreversible injury, fatality; and the number of people affected.
- **Probability of occurrence**, often decomposed into:
  - *Exposure* of persons to the hazard (frequency and duration)
  - *Occurrence of a hazardous event* (technical and human reliability factors)
  - *Possibility to avoid or limit harm* (speed of onset, awareness, human ability to react)

#### Step 4: Evaluate Risk

Compare the estimated risk with tolerable-risk criteria (company policy, regulatory limits, industry practice, standards). If not tolerable, risk-reduction measures are required.

#### Step 5: Reduce Risk (Three-Step Method)

| Priority | Measure | Examples |
| --- | --- | --- |
| 1 | Inherently safe design | Remove the hazard, reduce speed and force, reduce energy, use lower voltage, eliminate pinch points |
| 2 | Safeguarding and complementary protective measures | Fixed guards, interlocked guards, light curtains, area scanners, emergency stop, two-hand control, safety-related control functions |
| 3 | Information for use | Warnings, signs, manuals, training, procedures, personal protective equipment |

Measures in step 1 are preferred because they remove the hazard permanently. Step 3 is the weakest because it depends on human behavior.

---

### Hazard Identification Techniques

| Technique | Description | Typical Application |
| --- | --- | --- |
| Checklists | Predefined lists of hazards (for example, from ISO 12100 Annex B) | Early screening of machinery |
| Task-based analysis | Walk through each task and phase and ask what can go wrong | Machinery, maintenance activities |
| What-if analysis | Brainstorm "what if" questions about deviations | Early design, simple systems |
| HAZOP | Structured guide-word study of deviations from design intent | Process plants, complex systems |
| FMEA / FMECA | Analyze failure modes of components and their effects | Equipment, control system design |
| FTA (Fault Tree Analysis) | Top-down logic diagram from an undesired event to its causes | Quantifying combinations of failures |
| ETA (Event Tree Analysis) | Forward analysis from an initiating event through success/failure of safeguards | Consequence and protection-layer analysis |
| STPA | System-theoretic approach: analyze unsafe control actions | Software-intensive and complex systems [newer method; uptake varies by industry] |
| Bow-tie analysis | Combined view of causes, hazardous event, barriers, and consequences | Communication and barrier management |
| PHA (Preliminary Hazard Analysis) | Early high-level hazard listing during concept | Early lifecycle stage |

#### HAZOP in Detail

A **Hazard and Operability study** is a structured team review of a process or system (usually broken into *nodes*, such as a pipe section or a vessel) using **guide words** applied to **process parameters** to generate **deviations** from design intent.

| Guide Word | Meaning | Example Deviation (Parameter: Flow) |
| --- | --- | --- |
| No / None | Complete negation of intent | No flow |
| More | Quantitative increase | More flow |
| Less | Quantitative decrease | Less flow |
| As well as | Qualitative increase | Contaminant along with flow |
| Part of | Qualitative decrease | Only part of the intended composition |
| Reverse | Opposite of intent | Reverse flow |
| Other than | Complete substitution | Wrong material |

For each deviation the team records:

1. **Causes** (for example, valve fails closed, pump trips, operator error)
2. **Consequences** (for example, overheating, overpressure, release)
3. **Existing safeguards** (for example, relief valve, alarm, interlock)
4. **Risk ranking** (severity and likelihood)
5. **Recommendations / actions** (for example, add high-pressure trip as a safety function)
6. **Responsible person and due date**

**Example: HAZOP Worksheet Excerpt**

| Node | Parameter | Guide Word | Deviation | Cause | Consequence | Safeguards | Recommendation |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Feed line to reactor R-101 | Flow | No | No flow to reactor | Feed pump trip, valve fails closed | Loss of cooling effect on reaction if feed carries coolant; reactor temperature rises | Low-flow alarm | Evaluate high-temperature trip that shuts heating (candidate safety function) |
| Reactor R-101 | Pressure | More | High pressure | Blocked outlet, runaway reaction | Vessel rupture, toxic release | Pressure relief valve, high-pressure alarm | Assess need for a safety instrumented function on high pressure; conduct LOPA |

#### FMEA in Detail

**FMEA** works bottom-up. For each component or function it asks: *how can it fail (failure mode), what is the effect on the system, how severe is it, how likely, and can it be detected?*

A common scoring approach ranks three factors, each on a 1-10 scale, and multiplies them into a **Risk Priority Number**:

$$RPN = S \times O \times D$$

where:

- $S$ = severity of the effect
- $O$ = occurrence (likelihood of the cause)
- $D$ = detection (likelihood that the failure is detected before it causes harm; a *higher* number means *worse* detectability)

**Example**

A relay in a guard-door interlock circuit: failure mode "contacts weld closed," effect "door monitoring signal remains healthy while door is open." Assigned scores: $S = 9$, $O = 3$, $D = 7$.

$$RPN = 9 \times 3 \times 7 = 189$$

**Output**: $RPN = 189$. If the organization's action threshold is 100, this item requires action, for example using a relay with force-guided contacts and adding feedback monitoring to improve detection ($D$ falls, for instance, from 7 to 2, giving $RPN = 9 \times 3 \times 2 = 54$).

**Caution**: RPN has known limitations. Different combinations of $S$, $O$, $D$ can yield the same product while representing very different risk, and severity should generally take priority over the numerical product. Many organizations therefore also apply rules such as "any severity 9 or 10 item must be addressed regardless of RPN" [common practice; requirements vary by organization and standard].

FMEDA (FMEA with Diagnostic Analysis) extends FMEA by classifying failure modes into safe/dangerous and detected/undetected and by computing failure rates that feed SIL calculations.

---

### Risk Estimation and Evaluation Methods

#### 1. Risk Matrix

A risk matrix combines a severity category with a likelihood category to produce a risk rank.

| Likelihood \ Severity | Minor | Serious | Critical | Catastrophic |
| --- | --- | --- | --- | --- |
| Frequent | Medium | High | Very high | Very high |
| Probable | Low | Medium | High | Very high |
| Occasional | Low | Medium | High | High |
| Remote | Low | Low | Medium | High |
| Improbable | Low | Low | Low | Medium |

The exact categories, definitions, and thresholds are set by the organization or standard. A matrix without calibrated definitions produces inconsistent results between assessors.

#### 2. Risk Graph (Machinery: ISO 13849-1 Annex A)

Determines the **required Performance Level (PL$_r$)** for a safety function from three parameters:

| Parameter | Options |
| --- | --- |
| S: Severity of injury | S1: slight (normally reversible); S2: serious (normally irreversible, including death) |
| F: Frequency and/or duration of exposure | F1: seldom to less often and/or short; F2: frequent to continuous and/or long |
| P: Possibility of avoiding the hazard or limiting harm | P1: possible under specific conditions; P2: scarcely possible |

```mermaid
flowchart LR
    S1 --> F1a[F1] --> P1a[P1] --> PLa[PLr = a]
    F1a --> P2a[P2] --> PLb[PLr = b]
    S1 --> F2a[F2] --> P1b[P1] --> PLb2[PLr = b]
    F2a --> P2b[P2] --> PLc[PLr = c]
    S2 --> F1b[F1] --> P1c[P1] --> PLc2[PLr = c]
    F1b --> P2c[P2] --> PLd[PLr = d]
    S2 --> F2b[F2] --> P1d[P1] --> PLd2[PLr = d]
    F2b --> P2d[P2] --> PLe[PLr = e]
```

The mapping shown reflects the commonly published ISO 13849-1 risk graph. Always confirm against the current edition of the standard.

**Example**

Task: an operator loads parts into a press several times per hour (F2). A press stroke can crush a hand, resulting in irreversible injury (S2). The operator cannot withdraw a hand quickly enough once the stroke begins (P2).

Path: S2, F2, P2, giving $PL_r = e$.

#### 3. SIL Determination with a Risk Graph (IEC 61508 / IEC 61511)

The IEC 61511 process-industry risk graph commonly uses four parameters:

| Parameter | Meaning |
| --- | --- |
| C | Consequence severity |
| F | Frequency and exposure time in the hazardous zone |
| P | Possibility of avoiding the hazard |
| W | Demand rate of the hazardous event without the safety function (the "W" factor from the W1/W2/W3 categories) |

The path leads to a required SIL (or a note that no special safety requirements or that a single SIF is insufficient). Because calibration of risk graphs is user-specific, the parameter values must be aligned with the organization's tolerable-risk criteria.

#### 4. Layer of Protection Analysis (LOPA)

LOPA is a semi-quantitative method that starts from a specific hazardous scenario (an initiating event with a consequence) and evaluates the independent protection layers (IPLs) available. The mitigated frequency of the consequence is:

$$f_{consequence} = f_{IE} \times \prod_{j} PFD_{IPL,j}$$

where:

- $f_{IE}$ = frequency of the initiating event (per year)
- $PFD_{IPL,j}$ = probability of failure on demand of the $j$-th independent protection layer

If $f_{consequence}$ exceeds the tolerable frequency $f_{tolerable}$, additional risk reduction is required. The needed reduction for the safety instrumented function is:

$$PFD_{SIF,required} = \frac{f_{tolerable}}{f_{IE} \times \prod_{j} PFD_{IPL,j}}$$

**Example: LOPA Calculation**

Scenario: loss of cooling causes reactor overpressure and vessel rupture.

| Item | Value |
| --- | --- |
| Initiating event: cooling-water pump failure | $f_{IE} = 0.1$ per year |
| IPL 1: Basic process control system (BPCS) high-pressure control loop | $PFD = 0.1$ |
| IPL 2: Pressure relief valve | $PFD = 0.01$ |
| Tolerable frequency for this consequence | $f_{tolerable} = 1\times10^{-5}$ per year |

Mitigated frequency without additional SIF:

$$f = 0.1 \times 0.1 \times 0.01 = 1\times10^{-4}\ \text{per year}$$

Required SIF risk reduction:

$$PFD_{SIF,required} = \frac{1\times10^{-5}}{1\times10^{-4}} = 0.1$$

**Output**: the SIF must achieve $PFD_{avg} \le 0.1$, which corresponds to a SIL 1 target (low-demand range $10^{-2}$ to $10^{-1}$).

**Conclusion**: the numerical values are illustrative. Real LOPA studies use data from the organization's own criteria, credited only for layers that are independent, specific, dependable, and auditable. A BPCS loop credited as an IPL must be independent from the initiating event (if the initiating event *is* a BPCS failure, that same BPCS cannot also be credited).

#### 5. Fault Tree Analysis (FTA)

FTA models the logical combination of basic events that lead to a top event, using AND and OR gates.

For independent basic events with probabilities $p_i$:

$$P_{AND} = \prod_i p_i$$



$$P_{OR} = 1 - \prod_i (1 - p_i)$$

**Example**

Top event: "Machine starts while operator is inside guarded area." It occurs if (door interlock fails to detect open door) AND (start command issued by control). The interlock failure is caused by (switch fails) OR (wiring fault).

| Event | Probability (per demand) |
| --- | --- |
| Switch fails | 0.001 |
| Wiring fault | 0.0005 |
| Start command issued while operator inside | 0.01 |

$$P_{interlock\ fail} = 1 - (1-0.001)(1-0.0005) \approx 0.0015$$



$$P_{top} = 0.0015 \times 0.01 = 1.5\times10^{-5}$$

**Output**: $P_{top} \approx 1.5\times10^{-5}$ per demand.

```mermaid
flowchart TD
    T[Top event: machine starts with operator inside] --> G1{AND}
    G1 --> A[Interlock fails to detect open door]
    G1 --> B[Start command issued]
    A --> G2{OR}
    G2 --> A1[Switch fails]
    G2 --> A2[Wiring fault]
```

The calculation above assumes independence of events and constant probabilities; common cause failures require additional treatment.

#### 6. Event Tree Analysis (ETA)

ETA starts with an initiating event and branches at each safeguard (success or failure), yielding outcome frequencies. It is useful to show how successive protection layers change the distribution of consequences.

$$f_{outcome} = f_{IE} \times \prod (\text{branch probabilities along the path})$$



---

### Machinery Risk Assessment in Practice (ISO 12100 Approach)

For machine builders, a typical assessment record includes, for each hazard:

| Field | Content |
| --- | --- |
| Hazard ID and description | For example, "Crushing between press ram and die" |
| Lifecycle phase and task | For example, "Die change during setup" |
| Persons exposed | Operators, maintenance staff, bystanders |
| Initial risk estimate | Severity, exposure, probability of occurrence, avoidance |
| Risk-reduction measure(s) | Design change, guard, light curtain, safety function |
| Safety function ID and required PL/SIL | Link to the safety requirements specification |
| Residual risk estimate | After measures are applied |
| Verification and validation reference | Test report, calculation |
| Owner and date | Accountability and revision control |

**Example: Assessment Row**

| Field | Entry |
| --- | --- |
| Hazard | Crushing of hand in robot cell during part loading |
| Task | Operator loads fixture inside cell |
| Initial risk | S2, F2, P2 (irreversible injury, frequent exposure, unavoidable) |
| Measure | Interlocked guard door with monitored, dual-channel switches; robot stops on door opening |
| Safety function | SF-01 Guard door stop |
| Required PL | $PL_r = e$ |
| Residual risk | Tolerable when SF-01 achieves PL e and is validated |

---

### Process Industry Approach (IEC 61511 Lifecycle)

In process plants, the sequence typically runs:

1. **Process hazard analysis (PHA)**: HAZOP, What-if, or similar to identify scenarios.
2. **Risk assessment**: evaluate scenarios against corporate tolerable-risk criteria.
3. **Allocation of safety functions to protection layers**: determine which scenarios need a safety instrumented function (SIF).
4. **SIL determination**: through LOPA, risk graph, or another calibrated method.
5. **SIS safety requirements specification** for each SIF.
6. **Verification**: check that the design achieves the required SIL (PFD calculation, architectural constraints, systematic capability).
7. **Ongoing**: proof testing, management of change, and periodic reassessment (often at intervals such as every five years, or after significant changes; intervals are set by company practice and regulation).

---

### Human Factors in Risk Assessment

Human behavior is a central component of many hazardous situations:

- **Foreseeable misuse** must be considered, including defeating or bypassing safeguards when they hinder production. Well-known accident patterns include bypassed interlocks, jammed-open guard doors, and wrongly used reset buttons.
- **Ergonomics of safety devices**: an emergency stop that is hard to reach, a reset button located where the operator cannot see the danger zone, or muting arrangements that are too easy to defeat all increase risk.
- **Task-based analysis** identifies non-routine work (cleaning, jam clearing, troubleshooting, maintenance) where injuries commonly occur because normal safeguards are deliberately disabled.
- **Reset behavior**: a manual reset should be located outside the hazardous zone with visibility of the entire zone, to prevent restart with a person inside.

---

### Linking Risk Assessment to PLC Safety Design

The assessment output feeds the **Safety Requirements Specification (SRS)**. Each safety function derived from the assessment should specify:

| Attribute | Description |
| --- | --- |
| Function name and ID | For example, SF-01 Emergency stop |
| Hazard addressed | Reference to the hazard register entry |
| Trigger (demand) | Input conditions |
| Safe state and action | Outputs and end states |
| Required integrity | $PL_r$ or SIL |
| Response time | Maximum time from demand to safe state |
| Reset type | Manual, automatic, monitored |
| Operating modes | Where the function is active or muted, including bypass conditions |
| Diagnostic requirements | Fault reaction, discrepancy times |

Traceability from *hazard → risk estimate → safety function → design → validation test* is central for audits and for management of change.

**Example: Traceability Matrix**

| Hazard ID | Safety Function | Required Integrity | Implemented By | Validation Test |
| --- | --- | --- | --- | --- |
| H-003 Crushing at press | SF-02 Light curtain stops ram | PL e | Type 4 light curtain, safety PLC, dual contactors | VT-02: interrupt beam, measure stopping time |
| H-007 Unexpected restart after guard opening | SF-04 Guard interlock with restart prevention | PL d | Guard-locking switch, safety relay | VT-04: open door during cycle, verify no restart on close without reset |

---

### Documentation and Review

A defensible assessment record contains:

- Scope, system boundaries, and assumptions
- Team members, roles, and competence
- Methods and criteria used, including calibration of matrices and risk graphs
- Hazard register with initial and residual risk
- Risk-reduction measures and their verification status
- Open actions with owners and due dates
- Reference documents (drawings, P&IDs, cause-and-effect matrices, standards, and editions used)
- Revision history and approvals

**Trigger events for reassessment**

- Modification of equipment, software, or process
- Change in intended use, operating mode, or personnel
- Incident, near miss, or audit finding
- New standards or regulatory requirements
- Periodic review intervals defined by policy

---

### Common Pitfalls

| Pitfall | Consequence |
| --- | --- |
| Assessment done late, after design is frozen | Costly retrofits; reliance on weak measures |
| Ignoring non-routine tasks (maintenance, cleaning, jam clearing) | Injuries during precisely those tasks |
| Uncalibrated risk matrices or graphs | Inconsistent or non-defensible results |
| Crediting non-independent layers in LOPA | Underestimated risk |
| Treating administrative controls as primary protection | Depends entirely on human compliance |
| Using RPN alone in FMEA | Severe-but-rare failures deprioritized |
| No link between assessment and the safety requirements specification | Safety functions designed without a clear target integrity |
| Assessment carried out by one person | Missing perspectives (operations, maintenance, engineering, safety) |
| Not reassessing after changes | Residual risk drifts upward unnoticed |
| Ignoring foreseeable misuse and defeating of safeguards | Protective measures bypassed in practice |

---

### Worked Example: From Hazard to Safety Function

**Situation**: a palletizing cell with a PLC-controlled robot. Operators enter the cell through a gated door to clear jams several times per shift.

1. **Limits**: normal operation is automatic; jam clearing occurs with the operator inside the fenced area.
2. **Hazard identification**: robot arm motion (crushing, impact); unexpected start-up while the operator is inside.
3. **Risk estimation** (ISO 13849-1 risk graph): severity S2 (serious, irreversible injury), frequency F2 (several entries per shift), avoidance P2 (robot speed makes escape difficult). Result: $PL_r = e$.
4. **Risk reduction**:
   - Step 1 (design): reduce speed in setup mode; remove pinch points where practical.
   - Step 2 (safeguarding): interlocked guard door with dual-channel monitored switches, safety PLC, redundant contactors or drive Safe Torque Off, manual reset outside the cell with a view into it.
   - Step 3 (information): warning signs and a documented jam-clearing procedure, with lockout/tagout for maintenance.
5. **Safety function specification**: *SF-01: On opening of the guard door, the robot motion shall stop within 200 ms (Stop Category 1) and shall not restart until the door is closed and a manual reset is issued.* Required integrity: $PL_r = e$.
6. **Verification**: calculate achieved PL from architecture (Category 4), MTTF$_d$, DC, and CCF measures; confirm achieved PL $\ge PL_r$.
7. **Validation**: functional tests (open door during motion, verify stop time; attempt restart without reset; test fault injection such as disconnecting one channel).
8. **Documentation and review**: record results, add the function to the traceability matrix, and schedule reassessment on any change.

```mermaid
flowchart TD
    A[Hazard: robot motion during jam clearing] --> B[Risk estimate: S2 F2 P2 gives PLr e]
    B --> C[Measures: speed limit, interlocked guard, safe stop, manual reset]
    C --> D[Safety function SF-01 specified]
    D --> E[Design: Cat 4 safety PLC with monitored dual-channel inputs and outputs]
    E --> F[Verify achieved PL >= PLr]
    F --> G[Validate by functional testing and fault injection]
    G --> H[Document and review on change]
```

---

### Summary

- Risk assessment and hazard analysis identify what can cause harm, estimate its severity and likelihood, decide whether the risk is tolerable, and define the risk-reduction needed.
- The process is iterative and covers all lifecycle phases, tasks, persons, and foreseeable misuse.
- Common identification methods include checklists, task analysis, What-if, HAZOP, FMEA, FTA, ETA, and bow-tie analysis. Common estimation methods include risk matrices, risk graphs (PL$_r$ and SIL determination), and LOPA.
- The three-step method prioritizes inherent design, then safeguarding and safety-related control functions, then information for use.
- Outputs (required PL or SIL, response times, reset behavior) feed the safety requirements specification for safety PLC and safety device design, and must remain traceable through verification and validation.
- Numerical criteria, risk-graph tables, and required methods depend on the standard and edition applied. Confirm with the current standards and applicable regulations before finalizing any assessment.

**Related Topics**

- Safety requirements specification (SRS) development
- SIL and PL verification calculations (PFD, PFH, MTTF$_d$, DC, CCF)
- Safety function design: emergency stop, guard interlocking, light curtains, safe drive functions
- Proof testing and functional safety management
- Management of change and periodic reassessment
- Safety validation, commissioning tests, and fault-injection testing
- Lockout/tagout and maintenance safety procedures
- Alarm management and its role as a protection layer
- Cybersecurity risk assessment interplay with functional safety (IEC 62443)
- Collaborative robot risk assessment (ISO 10218, ISO/TS 15066)