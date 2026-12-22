## Failure Mode and Effects Analysis (FMEA, FMECA)


### Overview

**Failure Mode and Effects Analysis (FMEA)** is a systematic, bottom-up technique that examines each element of a design or process, lists the ways it can fail (its **failure modes**), and traces the effects of each failure upward through the system. **Failure Mode, Effects, and Criticality Analysis (FMECA)** extends FMEA by ranking or quantifying the **criticality** of each failure mode, so effort can be directed to the failures that matter most.

The central questions are:

- **How can this element fail?** (failure mode)
- **Why would it fail?** (failure cause or mechanism)
- **What happens locally, at the next level, and at the system level?** (failure effects)
- **How would we notice, and what already prevents it?** (detection and controls)
- **How important is it, and what should we do?** (risk ranking and actions)

In robotics and automation, FMEA applies to drives, motors, encoders, brakes, safety scanners, safety controllers, power distribution, batteries, communication networks, grippers, and also to software elements such as safety monitors, watchdogs, and state machines. Software engineers use FMEA to analyze how a component's output can be wrong (wrong value, wrong timing, missing output) and whether the rest of the system detects and contains it.

**Terminology note:** Structure, rating scales, and required work products differ between IEC 60812 (FMEA/FMECA), AIAG-VDA FMEA Handbook (automotive), SAE J1739, SAE ARP4761 (aerospace), MIL-STD-1629A (withdrawn, still referenced), ISO 26262 Part 9, ISO 13849-1/-2, and IEC 61508. The material below describes the common structure. Consult the edition applicable to your certification path for normative wording and scales.

### Core Terminology

| Term | Definition (paraphrased) | Robotics Example |
| --- | --- | --- |
| Item / element | The part, function, or process step under analysis | Joint encoder, safety scanner, watchdog task |
| Function | What the element is intended to do | "Report joint angle every 1 ms with 0.01° accuracy" |
| Failure mode | The manner in which an element fails to perform its function | Output stuck at last value; output drifts; no output |
| Failure cause / mechanism | The reason a failure mode occurs | Contamination of the encoder disc; cosmic-ray bit flip; software defect |
| Failure effect | Consequence of a failure mode on operation, function, or status | Joint position is wrong, motion exceeds intended path |
| Local effect | Effect on the element's own output | Encoder reports constant angle |
| Next higher level effect | Effect on the adjacent subsystem | Servo loop sees zero velocity and drives harder |
| End effect | Effect at the system boundary, including safety consequences | Uncontrolled axis motion near a person |
| Detection method | Means by which the failure is revealed | Encoder plausibility check against motor current |
| Compensating provision / control | Design feature that prevents the failure or mitigates its effect | Redundant encoder; torque limit |
| Severity (S) | Rating of the seriousness of the end effect | S = 10: safety hazard without warning |
| Occurrence (O) | Rating of how likely the cause and mode are | O = 3: low probability |
| Detection (D) | Rating of how likely current controls are to detect the failure before harm | D = 7: poor chance of detection |
| Risk Priority Number (RPN) | Product $S \times O \times D$ used in traditional FMEA ranking | $RPN = 8 \times 3 \times 7 = 168$ |
| Action Priority (AP) | High/Medium/Low priority from the AIAG-VDA method, replacing a pure RPN ranking | AP = High for a severe, poorly detected failure |
| Criticality | Combination of severity and failure probability (FMECA) | Criticality number $C_m$ |
| Single point failure | A failure of one element that directly leads to the end effect, with no redundancy | Single-channel e-stop contact welds shut |
| Latent failure | A failure that is not detected or revealed until a second event or a demand occurs | Brake that fails to hold but is only used in power loss |
| Failure rate ($\lambda$) | Expected number of failures per unit time | $\lambda = 50$ FIT |
| FIT | Failures in time: failures per $10^9$ device hours | 50 FIT = $5 \times 10^{-8}$ per hour |
| Diagnostic coverage (DC) | Fraction of dangerous failures detected by diagnostics | DC = 90% |
| Safe failure fraction (SFF) | Fraction of failures that are safe or detected dangerous | SFF = 99% |

**Key distinction:** a **failure mode** is *how* the element fails (what is observed at its interface), a **failure cause** is *why* (the mechanism behind it), and a **failure effect** is *what follows* (the consequence). Mixing these three levels is the most common source of unusable FMEA worksheets.

### Where FMEA Fits in the Safety Lifecycle

FMEA is a design-phase analysis. It starts from a defined architecture and works upward to effects, which complements top-down methods that start from the hazard.

```mermaid
flowchart LR
    HZ["Hazard analysis and risk assessment: hazards, safety goals"] --> ARCH["Architecture and function allocation"]
    ARCH --> FM["FMEA / FMECA: bottom-up, element failure modes to effects"]
    HZ --> FT["FTA: top-down, hazardous event to causes"]
    FM --> REQ["New safety requirements, diagnostics, design changes"]
    FT --> REQ
    FM --> HW["Hardware metrics: SFF, DC, PFH inputs"]
    REQ --> VV["Verification and validation: fault injection, tests"]
    HW --> VV
    VV --> OPS["Operation: field data feedback"]
    OPS -. "update failure rates and modes" .-> FM
```

| Question | Technique |
| --- | --- |
| Which hazards exist and how severe? | PHA, HARA, risk assessment |
| Which deviations from design intent occur at interfaces? | HAZOP |
| What does each component failure do to the system? | **FMEA / FMECA** |
| Which combinations of failures cause this hazardous event? | FTA |
| Which unsafe control actions exist in the control structure? | STPA |

FMEA and FTA are complementary. FMEA enumerates single failures and their effects, and FTA shows how combinations of failures lead to a defined top event. FMEA results supply basic events and failure rates to the fault tree, and FTA results highlight which elements deserve a deeper FMEA.

### Types of FMEA

| Type | Subject | Typical Timing | Robotics Example |
| --- | --- | --- | --- |
| Concept FMEA | Early concept and functions | Concept phase | Functions of a mobile manipulator before component selection |
| System FMEA | Subsystems and interfaces | Architecture phase | Interaction of drives, safety controller, scanner, and brake |
| Design FMEA (DFMEA) | Components and their failure modes | Detailed design | Encoder, motor driver, power stage, connector |
| Hardware FMEA | Electronic and electromechanical parts | Hardware design | Resistor, capacitor, MOSFET, relay failure modes |
| Functional FMEA | Functions, independent of the implementation | Early design | "Detect person in protective field" fails |
| Software FMEA (SFMEA) | Software components, data flows, states | Software architecture and design | Safety monitor outputs stale value |
| Process FMEA (PFMEA) | Manufacturing, assembly, calibration, and service processes | Production planning | Wrong torque applied to a joint fastener; wrong safety configuration flashed |
| Use / application FMEA | Operator and maintenance tasks | Design and operation | Operator skips brake test |
| FMEDA | FMEA extended with diagnostic analysis and failure rate split | Hardware design and certification | Computes SFF and dangerous undetected failure rate |
| FMECA | FMEA plus criticality ranking | Any | Ranking motor driver failure modes by criticality |

#### FMEA, FMECA, and FMEDA

| Aspect | FMEA | FMECA | FMEDA |
| --- | --- | --- | --- |
| Purpose | Identify failure modes and effects | Add criticality ranking | Quantify diagnostics and safe/dangerous split |
| Ranking | Qualitative or S/O/D based | Criticality number or matrix | Failure rates per category |
| Output | Effects, actions | Prioritized failure modes | $\lambda_{S}$, $\lambda_{DD}$, $\lambda_{DU}$, SFF, DC |
| Typical standards | IEC 60812, AIAG-VDA | IEC 60812, MIL-STD-1629A | IEC 61508, ISO 13849-1, ISO 26262 |

### The FMEA Process

```mermaid
flowchart TD
    A["Plan: scope, team, boundary, level of analysis, rating scales"] --> B["Structure analysis: block diagram or function tree"]
    B --> C["Function analysis: define functions and requirements per element"]
    C --> D["Failure analysis: failure modes, causes, effects"]
    D --> E["Evaluate: severity, occurrence, detection or criticality"]
    E --> F["Define controls and actions"]
    F --> G["Implement actions; re-rate residual risk"]
    G --> H{"Residual risk acceptable?"}
    H -- "No" --> F
    H -- "Yes" --> I["Document results and feed requirements into the lifecycle"]
    I --> J["Maintain: update on design change, field data, new failure modes"]
```

#### Step 1: Planning and Scope

Define before starting:

- **Objective:** safety, reliability, availability, diagnostic coverage, or a combination.
- **Boundary:** which items are included, and which are treated as external interfaces.
- **Level of analysis:** system, subsystem, component, or part. Mixing levels in one worksheet produces inconsistent results.
- **Operating modes and environments:** automatic, manual, maintenance, temperature extremes, vibration, contamination.
- **Assumptions:** for example, single-fault assumption, initial state, power supply behavior.
- **Rating scales:** severity, occurrence, and detection definitions, agreed and documented.
- **Team:** design, hardware, software, safety, reliability, test, operations, and maintenance representatives.
- **Reference documents:** architecture, schematics, interface specifications, hazard log, failure rate sources.

#### Step 2: Structure Analysis

Decompose the item into elements using a block diagram, a function tree, or a data-flow diagram. For each element, record its **interfaces**: inputs, outputs, power, communication, and mechanical connections. The interfaces are where failure effects propagate.

#### Step 3: Function Analysis

State each element's **functions** and the **requirements** each function must meet, including quantitative limits where possible. A failure mode is defined as a departure from a function, so a vague function ("handle position") produces vague failure modes.

| Poor Function Statement | Good Function Statement |
| --- | --- |
| "Encoder works" | "Provide absolute joint angle with resolution ≤ 0.01° at 1 kHz, valid within 2 ms of measurement" |
| "Scanner detects people" | "Detect a 70 mm diameter test object within the protective field and signal both channels within 30 ms" |
| "Watchdog supervises the task" | "Force a safe state if the supervised task misses its deadline of 10 ms by more than 2 ms" |

#### Step 4: Failure Analysis

For each function, identify failure modes using prompts such as:

| Generic Failure Mode | Meaning |
| --- | --- |
| Loss of function | Function not performed at all |
| Degraded function | Performed with reduced capability or accuracy |
| Intermittent function | Performed on some occasions and not others |
| Unintended function | Performed when not intended (spurious) |
| Stuck / frozen | Output remains at a fixed value |
| Drift | Output gradually departs from the true value |
| Too high / too low | Output outside the specified range in either direction |
| Early / late | Timing deviates from the requirement |
| Out of sequence | Order of operations changes |
| Corrupted | Data content altered |
| Delayed or stale | Value is correct but outdated |
| Reversed | Polarity or direction inverted |

For each failure mode, record:

1. **Causes** (mechanisms): physical (wear, fatigue, contamination, overheating, electrical overstress), design (insufficient margin, wrong tolerances), software (defect, race, overflow), environmental (EMI, vibration), human (misconfiguration), and systemic (supplier change).
2. **Effects** at three levels: local, next higher level, and end effect.
3. **Current prevention controls** (reduce the occurrence of the cause) and **current detection controls** (reveal the failure or its effect).

Write each failure mode as an **observable departure at the interface**, not as an internal mechanism. "Encoder output frozen" is a failure mode. "Contaminated disc" is a cause.

#### Step 5: Evaluation

Rate severity, occurrence, and detection (or compute criticality in FMECA), as described in the next sections.

#### Step 6: Actions and Follow-up

For each failure mode with unacceptable priority, define actions in order of preference:

1. **Eliminate or reduce the failure mode** by design (derating, simplification, higher quality part, mechanical redesign).
2. **Reduce the effect** (fail-safe design, redundancy, limiting energy, safe state).
3. **Improve detection** (diagnostics, plausibility checks, watchdogs, built-in self-tests).
4. **Procedural measures** (maintenance, proof tests, training), the weakest category for severe effects.

After implementing actions, **re-rate** occurrence and detection. Record the responsible person, the due date, the evidence, and the status. An FMEA with open or unowned actions is incomplete.

### Rating Scales (Traditional S/O/D)

The following 1 to 10 scales illustrate the traditional approach. Organizations define their own definitions, and the applicable standard or handbook should be used when claiming compliance.

| Rating | Severity (S): effect on the system and safety |
| --- | --- |
| 10 | Hazardous without warning; potential fatality or serious injury, violates safety regulation |
| 9 | Hazardous with warning; serious injury potential |
| 8 | Loss of primary function; system inoperable |
| 7 | Reduced primary function; operator very dissatisfied |
| 5–6 | Loss or degradation of secondary function; moderate inconvenience |
| 3–4 | Minor effect; slight degradation noticed by few users |
| 2 | Very minor effect; noticed by discriminating users |
| 1 | No effect |

| Rating | Occurrence (O): likelihood of the cause producing the failure mode |
| --- | --- |
| 9–10 | Very high; failure almost inevitable (for example, more than 1 in 10) |
| 7–8 | High; repeated failures expected |
| 4–6 | Moderate; occasional failures |
| 2–3 | Low; relatively few failures |
| 1 | Remote; failure eliminated through preventive control |

| Rating | Detection (D): ability of current controls to detect before harm |
| --- | --- |
| 9–10 | Almost impossible to detect; no known control |
| 7–8 | Poor; detection unlikely or only late |
| 4–6 | Moderate; may be detected by controls |
| 2–3 | High; controls very likely to detect |
| 1 | Almost certain detection (for example, automatic, immediate, with safe reaction) |

Note the direction of the detection scale: a **high** detection rating means **poor** detectability.

### Risk Priority Number and Its Limitations

The traditional ranking is:

$$RPN = S \times O \times D$$

with $RPN \in [1, 1000]$ for 1 to 10 scales.

**Limitations of RPN:**

| Limitation | Explanation |
| --- | --- |
| Different combinations give the same value | $S=10, O=1, D=1$ yields 10, the same as $S=2, O=5, D=1$, although the first is a potential fatality |
| Ordinal scales are multiplied | Rating scale values are ordinal labels, so the product has no consistent physical meaning |
| Severity is underweighted | A severity-10 failure mode can have a low RPN because of good occurrence or detection ratings |
| Subjectivity | Ratings often reflect discussion dynamics and are not repeatable |
| Gaps in the value distribution | Many RPN values cannot occur, so thresholds like "act if RPN > 100" are arbitrary |
| Rating reductions can be gamed | Adding a procedural detection control can reduce the number without reducing real risk |

**Mitigation practices:**

- **Rank first by severity**, then by $S \times O$, and use RPN only as a secondary sort key.
- **Always address** failure modes with high severity (for example $S \geq 9$) regardless of RPN.
- **Use Action Priority tables** (AIAG-VDA) instead of RPN thresholds, where the method applies.
- **Document the rationale** for each rating to support review.

#### Action Priority (AIAG-VDA)

The AIAG-VDA FMEA Handbook replaces the RPN threshold with **Action Priority (AP)**, classified as **High (H)**, **Medium (M)**, or **Low (L)**, determined by lookup tables that emphasize severity first, then occurrence, then detection. The full tables are defined in the handbook, and are not reproduced here. The AP principle is:

| AP | Meaning |
| --- | --- |
| H | Highest priority for action: actions must be identified and implemented, or the decision not to act must be justified and approved by management |
| M | Medium priority: actions should be identified, or justified |
| L | Low priority: actions may be identified |

### Criticality Analysis (FMECA)

FMECA adds a criticality assessment to the FMEA. IEC 60812 and the withdrawn MIL-STD-1629A describe two approaches.

#### Qualitative Criticality Matrix

Failure modes are plotted by severity class and probability of occurrence level.

| Severity \ Probability | Remote | Occasional | Probable | Frequent |
| --- | --- | --- | --- | --- |
| Catastrophic | Medium | High | Unacceptable | Unacceptable |
| Critical | Low | Medium | High | Unacceptable |
| Marginal | Low | Low | Medium | High |
| Negligible | Low | Low | Low | Medium |

The matrix is illustrative. Organizations define the classes and the actions required for each rating.

#### Quantitative Criticality Number

For a failure mode $j$ of an item, the **failure mode criticality number** is:

$$C_m = \beta \cdot \alpha \cdot \lambda_p \cdot t$$

| Symbol | Meaning |
| --- | --- |
| $\beta$ | Conditional probability that the failure effect results in the identified severity class (loss-of-function probability given that the failure mode occurs) |
| $\alpha$ | Failure mode ratio: fraction of the item's failure rate attributable to this mode, with $\sum_j \alpha_j = 1$ |
| $\lambda_p$ | Item failure rate (per hour, or per cycle) |
| $t$ | Operating time (hours) or number of cycles in the period of interest |

The **item criticality number** for a given severity class sums over the item's failure modes:

$$C_r = \sum_{j=1}^{n} C_{m,j}$$

**Example:** an item with $\lambda_p = 2 \times 10^{-6}$ per hour, and a failure mode with $\alpha = 0.30$ and $\beta = 0.5$ for a mission of $t = 8760$ h gives:

$$C_m = 0.5 \times 0.30 \times 2 \times 10^{-6} \times 8760 \approx 2.6 \times 10^{-3}$$

Failure rate sources include field data, supplier data, and published handbooks and standards (for example, IEC TR 62380 historically, the FIDES guide, SN 29500 for electronic components, and the exida Electrical and Mechanical Component Reliability Handbook). Different sources use different models and assumptions, so state which source and operating profile you used, and expect the results to be estimates [Inference: absolute failure rates from handbooks are often conservative or optimistic depending on the source and application].

### Quantitative Extension: FMEDA

**FMEDA (Failure Modes, Effects, and Diagnostic Analysis)** extends FMEA to quantify, for each hardware component failure mode, whether the failure is **safe or dangerous** and whether it is **detected or undetected** by on-board diagnostics. It underpins the hardware metrics required by IEC 61508, ISO 13849-1, and ISO 26262.

#### Failure Rate Categories

| Symbol | Meaning |
| --- | --- |
| $\lambda_{S}$ | Safe failure rate (including safe detected and safe undetected) |
| $\lambda_{D}$ | Dangerous failure rate |
| $\lambda_{DD}$ | Dangerous detected |
| $\lambda_{DU}$ | Dangerous undetected |
| $\lambda_{total}$ | $\lambda_{S} + \lambda_{DD} + \lambda_{DU}$ |

#### Metrics

$$DC = \frac{\lambda_{DD}}{\lambda_{DD} + \lambda_{DU}}$$



$$SFF = \frac{\lambda_{S} + \lambda_{DD}}{\lambda_{S} + \lambda_{DD} + \lambda_{DU}}$$

For ISO 26262, the analogous metrics are the **single-point fault metric (SPFM)** and **latent fault metric (LFM)**, computed from single-point/residual and latent fault rates against the total of safety-related hardware failure rates, with ASIL-dependent targets. The exact definitions and thresholds are in ISO 26262 Part 5.

Relationship to the average dangerous failure rate: for a single-channel (1oo1) architecture, the dangerous failure rate that contributes to PFH is approximately $\lambda_{DU}$ plus a contribution from detected failures that do not reach the safe state in time. Real PFH calculation includes architecture, proof tests, repair, diagnostic test interval, and common cause factors, and follows the equations in IEC 61508-6 or the PL calculation in ISO 13849-1.

**Example:** a minimal FMEDA calculator that aggregates component failure mode rates into DC and SFF. Values are illustrative.

```python
from dataclasses import dataclass


@dataclass
class ModeRow:
    component: str
    mode: str
    lam_fit: float        # failure rate of this mode, in FIT (failures per 1e9 h)
    classification: str   # "safe" or "dangerous"
    dc: float             # diagnostic coverage of this mode, 0..1


# Illustrative data only. Real analyses use qualified failure rate sources.
rows = [
    ModeRow("Encoder",         "output stuck",           40.0, "dangerous", 0.90),
    ModeRow("Encoder",         "noise / jitter",         10.0, "safe",      0.00),
    ModeRow("ADC",             "gain error",             15.0, "dangerous", 0.60),
    ModeRow("Output relay",    "contacts weld closed",   30.0, "dangerous", 0.99),
    ModeRow("Output relay",    "contacts fail open",     50.0, "safe",      0.00),
    ModeRow("Watchdog IC",     "fails to trigger",        5.0, "dangerous", 0.00),
    ModeRow("Voltage monitor", "false trip",             20.0, "safe",      0.00),
]

lam_s = sum(r.lam_fit for r in rows if r.classification == "safe")
lam_d = sum(r.lam_fit for r in rows if r.classification == "dangerous")
lam_dd = sum(r.lam_fit * r.dc for r in rows if r.classification == "dangerous")
lam_du = lam_d - lam_dd

dc_total = lam_dd / lam_d
sff = (lam_s + lam_dd) / (lam_s + lam_d)

print(f"lambda_S  = {lam_s:7.2f} FIT")
print(f"lambda_DD = {lam_dd:7.2f} FIT")
print(f"lambda_DU = {lam_du:7.2f} FIT")
print(f"DC  = {dc_total*100:5.1f} %")
print(f"SFF = {sff*100:5.1f} %")
```

**Output**

```text
lambda_S  =   80.00 FIT
lambda_DD =   89.70 FIT
lambda_DU =   10.30 FIT
DC  =  89.7 %
SFF =  94.3 %
```

Here the total failure rate is 180 FIT, of which only 10.3 FIT is dangerous and undetected. The result shows how strongly the diagnostic coverage assumptions (such as the 99% credited to relay monitoring) drive the metrics, and why each claimed coverage value needs justification and test evidence.

### The FMEA Worksheet

#### Standard Columns

| Column | Content |
| --- | --- |
| ID | Unique identifier (for example FM-014) |
| Item / element | Component, function, or process step |
| Function and requirement | What it must do, with limits |
| Operating mode / phase | When the analysis applies |
| Failure mode | Observable departure from the function |
| Failure cause(s) | Mechanisms behind the mode |
| Local effect | Effect on the element's output |
| Next higher level effect | Effect on the adjacent subsystem |
| End effect | System-level and safety effect |
| Severity (S) | Rating with rationale |
| Prevention controls | Measures that reduce the cause or occurrence |
| Occurrence (O) | Rating with rationale |
| Detection controls | Measures that reveal the failure or effect |
| Detection (D) | Rating with rationale |
| RPN or AP | Priority result |
| Failure rate / mode ratio | For FMECA and FMEDA |
| Safe state reached? / time to detect | For safety-related analyses |
| Recommended action | Design change, diagnostic, test, or procedure |
| Owner, due date, status | Accountability |
| Residual S, O, D, RPN / AP | After action |
| Linked requirement / test | Traceability |

### Worked Example 1: Hardware FMEA of a Joint Drive Chain

**System:** a collaborative arm joint with a motor, a dual-channel safe torque off (STO) drive, an incremental encoder plus a motor-side absolute encoder, and a holding brake. Safety function: **safely limited speed (SLS)** and **STO** upon fault.

#### Block Diagram

```mermaid
flowchart LR
    SC["Safety controller"] -->|"STO channel A"| DR["Servo drive with STO"]
    SC -->|"STO channel B"| DR
    DR --> MT["Motor"]
    MT --> GB["Gearbox"]
    GB --> JT["Joint output"]
    ENC1["Motor encoder (incremental)"] --> DR
    ENC2["Output encoder (absolute)"] --> SC
    SC -->|"brake command"| BR["Holding brake"]
    BR --> MT
    PS["24 V supply"] --> SC
    PS --> DR
```

#### Worksheet (Excerpt)

| ID | Item | Function | Failure Mode | Cause | Local Effect | Next Level Effect | End Effect | S | Prevention / Detection Controls | O | D | RPN | Action |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| FM-01 | Output encoder | Report joint angle ≤ 0.01° at 1 kHz | Output frozen at last value | Interface IC latch-up, broken signal line | Constant angle reported | Safety controller computes zero velocity | Overspeed not detected; person may be struck at high speed | 10 | Plausibility check against motor encoder; timeout on data age | 3 | 3 | 90 | Verify the cross-check threshold and response time; add fault injection test |
| FM-02 | Output encoder | Same | Offset or drift | Mechanical slip of the encoder mount, temperature | Angle error grows | Position limit monitoring inaccurate | Joint exceeds software limit | 8 | Calibration check at power-up; cross-check | 4 | 5 | 160 | Add periodic cross-check against motor encoder; define maximum divergence |
| FM-03 | Motor encoder | Feed velocity loop | Noise, missing counts | EMI, cable damage | Velocity estimate wrong | Control loop instability | Uncommanded vibration or motion | 7 | Drive plausibility monitoring; shielding | 4 | 4 | 112 | EMC test; add count-rate monitor |
| FM-04 | Holding brake | Hold the axis when de-energized | Fails to hold (friction pads worn or contaminated) | Wear, oil contamination | Reduced holding torque | Arm drops under gravity on power loss | Crush injury below the arm | 10 | Periodic brake test (proof test) | 3 | 6 | 180 | Automate the brake test at each power-up and every defined interval; define wear limit |
| FM-05 | STO channel A | Disable torque on demand | Stuck active (does not disable) | Output transistor short | Channel A fails to disable | Channel B still disables torque | None, single fault covered by redundancy | 4 | Dual channel with discrepancy monitoring | 3 | 3 | 36 | Verify the discrepancy time and reaction; test channel fault injection |
| FM-06 | 24 V supply | Provide power | Over-voltage | Regulator failure | Over-voltage at logic and drive | Component damage, unpredictable output states | Undefined behavior of safety outputs | 9 | Over-voltage protection (crowbar), independent monitoring | 2 | 3 | 54 | Verify that the monitor forces the safe state independent of the controller |
| FM-07 | Safety controller | Evaluate speed limits | Wrong output due to CPU fault | Single event upset, hardware defect | Wrong limit evaluation | Speed limit not enforced | Overspeed | 10 | Dual-channel lockstep, program flow monitoring | 2 | 3 | 60 | Verify diagnostic coverage with a test; fault injection into the lockstep comparison |

The RPN values illustrate how ranking works but also the pitfall: FM-01, FM-04, and FM-07 have a severity of 10, so each must be addressed regardless of its RPN. FM-05 has a low RPN and a low severity, and it is covered because the architecture tolerates the single fault.

**Example:** ranking worksheet rows with severity first, then $S \times O$, then RPN, and flagging rows that need action by rule rather than by an RPN threshold.

```python
rows = [
    {"id": "FM-01", "S": 10, "O": 3, "D": 3},
    {"id": "FM-02", "S": 8,  "O": 4, "D": 5},
    {"id": "FM-03", "S": 7,  "O": 4, "D": 4},
    {"id": "FM-04", "S": 10, "O": 3, "D": 6},
    {"id": "FM-05", "S": 4,  "O": 3, "D": 3},
    {"id": "FM-06", "S": 9,  "O": 2, "D": 3},
    {"id": "FM-07", "S": 10, "O": 2, "D": 3},
]

SEVERITY_ALWAYS_ACT = 9      # organization-defined
RPN_REVIEW_THRESHOLD = 100   # secondary criterion only, organization-defined

for r in rows:
    r["RPN"] = r["S"] * r["O"] * r["D"]
    r["SxO"] = r["S"] * r["O"]
    reasons = []
    if r["S"] >= SEVERITY_ALWAYS_ACT:
        reasons.append(f"S>={SEVERITY_ALWAYS_ACT}")
    if r["RPN"] >= RPN_REVIEW_THRESHOLD:
        reasons.append(f"RPN>={RPN_REVIEW_THRESHOLD}")
    r["action"] = ", ".join(reasons) if reasons else "-"

ranked = sorted(rows, key=lambda r: (-r["S"], -r["SxO"], -r["RPN"], r["id"]))
print("id     S  O  D  RPN  action-trigger")
for r in ranked:
    print(f'{r["id"]}  {r["S"]:2d} {r["O"]:2d} {r["D"]:2d} {r["RPN"]:4d}  {r["action"]}')
```

**Output**

```text
id     S  O  D  RPN  action-trigger
FM-01  10  3  3   90  S>=9
FM-04  10  3  6  180  S>=9, RPN>=100
FM-07  10  2  3   60  S>=9
FM-06   9  2  3   54  S>=9
FM-02   8  4  5  160  RPN>=100
FM-03   7  4  4  112  RPN>=100
FM-05   4  3  3   36  -
```

### Worked Example 2: Software FMEA of a Safety Monitor

#### Why Software FMEA Differs

Software does not wear out, and its faults are **systematic**, introduced by errors in requirements, design, or code. Software FMEA therefore does not analyze random degradation of the code. Instead it analyzes the **failure modes of software components' outputs and behavior** (what a function delivers at its interface) regardless of the specific defect that causes them, and checks whether the surrounding design detects and contains those outputs.

| Aspect | Hardware FMEA | Software FMEA |
| --- | --- | --- |
| Failure origin | Random hardware failure and wear, plus systematic design faults | Systematic faults (specification, design, implementation) and the effect of hardware faults on execution |
| Failure rate | Available from data sources | Generally not statistically quantifiable. Occurrence is argued through process rigor and testing [Inference: quantitative software failure rate claims are rarely accepted for safety integrity] |
| Typical failure modes | Open, short, drift, stuck | No output, wrong value, late value, stale value, wrong sequence, corrupted data, wrong state |
| Typical level | Component, part | Component, function, interface, data flow, state machine |
| Occurrence rating | Based on failure rates | Based on complexity, process rigor, testing evidence, maturity |
| Detection controls | Diagnostics, comparison, test | Plausibility checks, watchdogs, program flow monitoring, redundant computation, runtime assertions |

Software FMEA is performed on the **architecture and design** level (components, interfaces, and state machines), not line by line. It can be refined to code-level for the most critical modules.

#### Software Failure Mode Prompts

| Category | Failure Modes to Consider |
| --- | --- |
| Output value | Wrong value, out of range, NaN or infinity, wrong units, wrong frame, wrong sign, precision loss, overflow or underflow |
| Timing | Late, early, missed deadline, jitter beyond tolerance, execution time overrun, deadlock, livelock, priority inversion |
| Sequence and state | Wrong state transition, stuck in a state, skipped initialization, wrong order of operations, mode confusion |
| Data | Stale data, corrupted data, duplicated message, lost message, out-of-order message, uninitialized variable |
| Resources | Memory exhaustion, stack overflow, memory corruption, handle leak, CPU starvation |
| Interference | Non-safety code overwrites safety data; shared bus or cache contention delays safety task |
| Configuration | Wrong parameter set, wrong version, corrupted configuration, unauthorized change |
| Interface | Violated pre- or post-condition, incompatible versions between components |
| Hardware interaction | Bit flips in RAM or registers, peripheral failure producing wrong inputs, clock drift |

#### Worksheet (Excerpt): Speed Limit Monitor

**Element:** a safety monitor task on a safety-rated controller. **Function:** read joint speed from two independent channels every 2 ms, compare to the limit of the active mode, and command STO via the safety output within 10 ms if the limit is exceeded or if the inputs are invalid.

| ID | Failure Mode | Possible Causes | Local Effect | End Effect | S | Prevention / Detection | O | D | Action |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| SF-01 | Task misses its deadline (late output) | Execution time overrun, interrupt storm, priority misconfiguration | Speed check evaluated late | Overspeed persists longer than allowed; safety distance may be invalid | 9 | Hardware watchdog with window; WCET analysis and test | 3 | 3 | Verify the watchdog window against the response time budget; stress test under worst-case load |
| SF-02 | Uses stale speed data | Input task stopped updating, buffer not refreshed | Old speed value compared to the limit | Overspeed not detected | 10 | Age check on every input; sequence counter | 3 | 3 | Define the maximum permitted age; add a test that stops the input producer |
| SF-03 | Wrong limit applied for the active mode | Mode logic error, race on mode variable | Limit too high | Overspeed accepted in collaborative mode | 10 | Mode input from two channels with comparison; mode-limit table protected by CRC | 3 | 4 | Add a test for each mode transition; review mode state machine independently |
| SF-04 | Comparison inverted (limit check passes when exceeded) | Coding error, wrong operator, wrong sign | Unsafe result | Overspeed not detected | 10 | Unit tests with boundary values; independent review; static analysis; diverse second channel | 2 | 3 | Require structural coverage and boundary-value tests; confirm diversity of the second channel |
| SF-05 | Non-finite input (NaN) propagates | Sensor error, divide by zero | Comparison with NaN evaluates false | Limit check never triggers | 10 | Input validation rejects non-finite values and commands the safe state | 3 | 2 | Add a fuzz test and a check that every comparison fails safe |
| SF-06 | Safety data corrupted by non-safety code | Wild pointer, buffer overflow in a non-safety task | Limit table or state overwritten | Wrong limit or wrong state | 10 | Memory protection unit, separate partitions, CRC on safety data | 2 | 3 | Verify MPU configuration; fault injection that writes into the protected region |
| SF-07 | STO command not issued although fault detected | Output driver defect, error handler skipped | Fault latched, but no reaction | Overspeed continues | 10 | Output readback and discrepancy monitor; independent hardware path | 2 | 3 | Verify the independent path with fault injection |
| SF-08 | Spurious STO | Noise in input, overly strict threshold | Unintended stop | Nuisance stops; operators tempted to bypass | 4 | Filtering with debounce; tuned thresholds | 4 | 2 | Measure the trip rate in validation and tune thresholds |

SF-08 captures a recurring theme: a failure mode that is "safe" in the strict sense can still erode safety if frequent nuisance stops push operators to defeat the protection.

**Example:** a software-level illustration of the controls referenced in SF-02, SF-05, and SF-07. The function validates input freshness and finiteness, and treats any doubtful condition as a request for the safe state. It is a teaching sketch, not a certified implementation.

```python
import math
from dataclasses import dataclass


@dataclass
class SpeedSample:
    value_mps: float
    timestamp_s: float
    sequence: int


class SpeedLimitCheck:
    """Teaching illustration of detection controls found by a software FMEA."""

    def __init__(self, limit_mps, max_age_s, plausible_max_mps=10.0):
        self.limit = limit_mps
        self.max_age = max_age_s
        self.plausible_max = plausible_max_mps
        self.last_seq = None

    def evaluate(self, sample, now_s):
        """Return (safe_to_continue, reason). Any doubt leads to the safe state."""
        if sample is None:
            return False, "no sample (loss of function)"
        if not math.isfinite(sample.value_mps):                      # SF-05
            return False, "non-finite value"
        if abs(sample.value_mps) > self.plausible_max:
            return False, "value outside plausible range"
        if now_s - sample.timestamp_s > self.max_age:                # SF-02
            return False, "stale sample"
        if self.last_seq is not None and sample.sequence != self.last_seq + 1:
            self.last_seq = sample.sequence
            return False, "sequence gap (lost or duplicated message)"
        self.last_seq = sample.sequence
        if abs(sample.value_mps) > self.limit:                       # SF-03/SF-04 core check
            return False, "limit exceeded"
        return True, "ok"


chk = SpeedLimitCheck(limit_mps=0.25, max_age_s=0.005)
cases = [
    (SpeedSample(0.10, 1.000, 1), 1.002),
    (SpeedSample(float("nan"), 1.002, 2), 1.004),
    (SpeedSample(0.10, 1.004, 3), 1.020),   # stale
    (SpeedSample(0.30, 1.020, 4), 1.021),   # over limit
    (SpeedSample(0.10, 1.022, 6), 1.023),   # sequence gap
]
for s, now in cases:
    print(chk.evaluate(s, now))
```

**Output**

```text
(True, 'ok')
(False, 'non-finite value')
(False, 'stale sample')
(False, 'limit exceeded')
(False, 'sequence gap (lost or duplicated message)')
```

In a real product, this logic runs on a safety-rated controller using a restricted language subset, with timing proven by worst-case execution time analysis. A general-purpose Python process on a non-real-time operating system is not appropriate for implementing a safety function.

### Worked Example 3: Process FMEA (PFMEA)

**Process:** loading the safety configuration into a robot controller at the end of production.

| Step | Failure Mode | Cause | Effect | S | Controls | O | D | Action |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Select configuration file | Wrong configuration variant loaded | Operator selects wrong file, similar file names | Wrong speed limits or field geometry in the delivered robot | 10 | Naming convention; checksum displayed | 4 | 5 | Automatic selection from the order data; checksum compared against the released baseline |
| Flash configuration | Partial write | Power interruption during write | Corrupted configuration, controller behavior undefined | 9 | CRC verified at start-up | 2 | 2 | Verify that a CRC failure forces the safe state; test power interruption |
| End-of-line test | Test skipped | Time pressure | Latent configuration error ships | 9 | Test result gates the release in the production system | 3 | 3 | Make the test result a mandatory release condition in the manufacturing execution system |

PFMEA matters for safety because **systematic errors introduced in production or commissioning** (wrong parameters, miscalibration, wrong firmware) can disable protection in an otherwise correct design.

### FMEA Variants for Robotics Architectures

| Subject | Typical Failure Modes | Notes |
| --- | --- | --- |
| Motor driver / power stage | Shoot-through, stuck-on, loss of phase, over-current | Check STO path independence from the main controller |
| Position and speed sensors | Stuck, drift, noise, offset, quadrature errors, communication loss | Combine with cross-checking and diverse sensor principles |
| Safety laser scanner | Missed detection, false detection, wrong field active, output stuck, lens contamination | Include environmental conditions (dust, reflective surfaces, direct light) |
| Holding brake | Fails to engage, fails to release, partial torque | Latent failures require proof tests |
| Battery and charger | Cell imbalance, internal short, over-charge, sensor failure in the monitoring circuit | Include thermal effects and propagation |
| Network and fieldbus | Message loss, duplication, delay, corruption, babbling idiot | Safety protocols (for example black-channel approaches) address these in a defined way |
| Power distribution | Over-voltage, under-voltage, brown-out, ground loss | Consider common cause failures |
| Gripper and pneumatics | Loss of pressure, unintended release or closure | Include residual energy and fail-safe valve states |
| Perception and ML components | Missed object, ghost object, wrong class, wrong position, late output, miscalibrated confidence | Analyze at the interface; internal behavior needs data-centric evidence |
| Communication to fleet manager | Stale command, duplicate command, unauthorized command | Security failure modes also belong here |

### Single-Fault and Multiple-Fault Considerations

Standard FMEA assumes **one failure at a time** (the **single-fault assumption**). This is appropriate for finding single point failures, but it does not reveal dangerous combinations.

| Concern | Approach |
| --- | --- |
| Latent faults that mask a second fault | Identify latent failure modes and set proof test or diagnostic intervals |
| Common cause failures | Perform common cause or dependent failure analysis: shared power, shared clock, shared software, shared environment |
| Cascading failures | Trace effects through interfaces to the end effect, and check whether one failure causes secondary failures |
| Dangerous combinations | Use FTA or multiple-fault analysis for the combinations that FMEA flags |

For safety-related systems, standards require that a **single fault in a safety function does not lead to loss of the safety function** at higher categories or integrity levels (for example, ISO 13849-1 Category 3 and 4 architectures, hardware fault tolerance in IEC 61508). FMEA is the standard method for demonstrating this claim by checking each element's failure modes against the redundancy and diagnostic design.

### Integrating FMEA with Other Safety Analyses

| Link | How FMEA Contributes |
| --- | --- |
| Hazard analysis | End effects are compared with the hazard log. New end effects reveal missing hazards |
| FTA | Provides basic events, failure modes, and their rates; FTA identifies top events that need deeper FMEA |
| HAZOP | Deviations at interfaces point to failure modes of connected elements |
| STPA | Hardware failure modes provide causal scenarios for unsafe control actions |
| Safety requirements | Detection and mitigation actions become requirements for diagnostics, reactions, and tests |
| ISO 13849-1 / IEC 62061 / IEC 61508 | Provides MTTFd/failure rates, DC, SFF, and the evidence for fault exclusion or fault detection claims |
| ISO 26262 Part 5 and 9 | Supplies the failure modes and rates for SPFM and LFM computation |
| Verification | Each detection or mitigation claim becomes a fault injection test case |
| Maintenance | Latent failure modes define proof test content and intervals |

#### From FMEA Findings to Fault Injection Tests

Every detection control claimed in an FMEA is a **testable claim**. Converting worksheet rows into test cases closes the loop between analysis and evidence.

**Example:** generating a fault injection test list from FMEA rows, flagging rows whose claimed detection has no associated test.

```python
fmea = [
    {"id": "FM-01", "mode": "Output encoder frozen",    "detection": "Plausibility vs motor encoder",   "test": "FI-101"},
    {"id": "FM-04", "mode": "Brake fails to hold",      "detection": "Periodic automated brake test",   "test": None},
    {"id": "SF-02", "mode": "Stale speed data",         "detection": "Age check on input",              "test": "FI-210"},
    {"id": "SF-06", "mode": "Safety data corrupted",    "detection": "MPU and CRC",                     "test": "FI-233"},
    {"id": "FM-06", "mode": "24 V over-voltage",        "detection": "Independent voltage monitor",     "test": None},
]

missing = [r for r in fmea if r["detection"] and not r["test"]]

print("Fault injection plan")
for r in fmea:
    status = r["test"] if r["test"] else "MISSING"
    print(f'{r["id"]:6s} | {r["mode"]:26s} | {status}')

print()
for r in missing:
    print(f'Gap: {r["id"]} claims detection "{r["detection"]}" but has no verifying test')
```

**Output**

```text
Fault injection plan
FM-01  | Output encoder frozen      | FI-101
FM-04  | Brake fails to hold        | MISSING
SF-02  | Stale speed data           | FI-210
SF-06  | Safety data corrupted      | FI-233
FM-06  | 24 V over-voltage          | MISSING

Gap: FM-04 claims detection "Periodic automated brake test" but has no verifying test
Gap: FM-06 claims detection "Independent voltage monitor" but has no verifying test
```

### Effort, Quality, and Review

#### Quality Criteria for an FMEA

| Criterion | Question |
| --- | --- |
| Completeness | Are all functions, modes, and life cycle phases covered? |
| Correct level | Are modes stated at the interface, and effects traced to the end effect? |
| Consistency | Are ratings consistent for similar items, with documented rationale? |
| Traceability | Are rows linked to hazards, requirements, tests, and actions? |
| Actionability | Do high-priority items have owners, dates, and verification evidence? |
| Independence | Has someone other than the author reviewed the content? |
| Currency | Does the analysis match the current design baseline? |

#### Team Practice

- A **facilitator** with FMEA experience, a **scribe**, and design owners for each element.
- Include **hardware, software, safety, test, manufacturing, and service** perspectives.
- Keep sessions focused, with time-boxed discussions of each function.
- Review the worksheet **independently** before approval.
- Maintain it under **configuration control** with a baseline for each release.

#### Planning Effort

The size of a worksheet grows with the number of elements, functions, and modes. If there are $n$ elements, $f_i$ functions per element, and $m_{ij}$ failure modes per function:

$$N_{rows} \approx \sum_{i=1}^{n}\sum_{j=1}^{f_i} m_{ij}$$

**Example:** 40 elements, an average of 2 functions per element, and 4 failure modes per function yield about $40 \times 2 \times 4 = 320$ rows. At 10 minutes of team discussion per row, the effort is about 53 hours of session time, plus preparation and review [Inference: planning estimate only; actual effort depends on team experience, documentation quality, and use of reusable libraries of failure modes]. Reusing a **failure mode library** per element type (sensor, relay, network link, task) reduces effort and improves consistency.

### Managing FMEA as Data

Worksheets kept in spreadsheets drift from the design. Practices that keep them reliable:

- Store rows as **structured data** under version control, and review changes via pull request.
- Give each row a **unique ID** and link it to hazards, requirements, tests, and actions.
- Run **automated consistency checks**: missing ratings, high severity without action, actions without owners, detection claims without tests, stale baselines.
- **Regenerate** derived metrics (DC, SFF, RPN or AP) from source rows, rather than editing them by hand.
- Keep the analyzed design baseline identifier in the document, because findings are valid only for that design.

**Example:** a quality gate that checks an FMEA export for administrative gaps.

```python
rows = [
    {"id": "FM-01", "S": 10, "O": 3, "D": 3, "action": "Add FI test",   "owner": "A. Cruz", "status": "closed", "test": "FI-101"},
    {"id": "FM-02", "S": 8,  "O": 4, "D": 5, "action": "",              "owner": None,      "status": "open",   "test": None},
    {"id": "FM-04", "S": 10, "O": 3, "D": 6, "action": "Auto brake test", "owner": None,    "status": "open",   "test": None},
    {"id": "FM-09", "S": 6,  "O": None, "D": 4, "action": "",          "owner": None,      "status": "open",   "test": None},
]

SEV_ALWAYS = 9
findings = []
for r in rows:
    if None in (r["S"], r["O"], r["D"]):
        findings.append(f'{r["id"]}: missing rating')
        continue
    if r["S"] >= SEV_ALWAYS and not r["action"]:
        findings.append(f'{r["id"]}: severity {r["S"]} without defined action')
    if r["action"] and not r["owner"]:
        findings.append(f'{r["id"]}: action without owner')
    if r["S"] >= SEV_ALWAYS and r["status"] != "closed":
        findings.append(f'{r["id"]}: high-severity action not closed')
    if r["S"] >= SEV_ALWAYS and not r["test"]:
        findings.append(f'{r["id"]}: high-severity item without verifying test')

print("\n".join(findings) if findings else "No findings")
print("Release gate:", "FAIL" if findings else "PASS")
```

**Output**

```text
FM-04: action without owner
FM-04: high-severity action not closed
FM-04: high-severity item without verifying test
FM-09: missing rating
Release gate: FAIL
```

Such checks only catch administrative gaps. They do not judge the quality of failure mode identification, which still requires independent expert review.

### Strengths and Limitations

| Strengths | Limitations |
| --- | --- |
| Systematic, bottom-up coverage of every element in scope | Considers one failure at a time, so combinations and interactions are easily missed |
| Easy to understand and widely accepted by standards and assessors | Labor-intensive for large systems; quality depends on the team |
| Provides failure effects that feed hazard analysis and requirements | Weak for emergent behavior, human factors, and control-structure flaws without extension |
| Basis for DC, SFF, SPFM, LFM, and FMEDA metrics | Ratings are subjective; RPN has mathematical weaknesses |
| Identifies latent failures and single points of failure | Software fault modes are systematic, so statistical occurrence is not meaningful |
| Drives fault injection tests and diagnostics | Depends on the quality of failure rate data for quantitative use |
| Reusable libraries speed up repeated analyses | Becomes outdated if not maintained under change control |

### Autonomous and Learning-Enabled Systems

FMEA applies to the **interfaces and supporting elements** of autonomous robots, but needs extensions for components whose behavior is statistical.

- **Perception outputs** can be analyzed with failure mode prompts at the interface: missing object, ghost object, wrong class, wrong position or velocity, late output, low-confidence output reported as high confidence, track ID swap.
- **Learned components** have no component-level wear-out or discrete defects to enumerate. Evidence comes from data lifecycle control, performance statistics with confidence bounds, out-of-distribution detection, and runtime monitors, in addition to the interface analysis [Inference: standards for this area are still maturing, so the accepted evidence set varies].
- **Insufficient performance without any failure** (for example, a camera blinded by sunlight) is outside a failure-based analysis and is the subject of SOTIF-style analysis (ISO 21448 for road vehicles), which complements FMEA.
- **Safety monitor pattern:** a small, verifiable supervisor checks the outputs of a complex planner. FMEA concentrates on the monitor, the interfaces, and the independence between them.
- **Operational design domain:** the failure effect depends on the situation, so effects should be analyzed across representative operational scenarios.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Confusing mode, cause, and effect | Unusable rows, circular logic | Write modes as observable output deviations, causes as mechanisms, effects as consequences |
| Mixed levels of analysis | Inconsistent coverage | Fix the level per worksheet and link levels explicitly |
| Vague function statements | Vague failure modes | Quantify functions and requirements |
| Relying on RPN thresholds | High-severity failures ignored | Rank by severity first, use AP or severity rules, justify decisions |
| Counting procedures as strong detection | Overstated risk reduction | Prefer automatic design controls, treat procedures as weak |
| Performed after design freeze | Findings are costly or ignored | Start at concept and update through design |
| One-person or one-discipline analysis | Missed modes | Use a multidisciplinary team with independent review |
| Crediting diagnostic coverage without evidence | Overstated SFF and DC | Justify coverage with the standard's tables or tests, verify by fault injection |
| Ignoring latent failures | Hidden second faults accumulate | Identify latent modes and define proof tests |
| Ignoring common cause failures | Redundancy claim invalid | Perform dependent failure analysis |
| Software treated like hardware with random failure rates | Meaningless occurrence ratings | Use process and verification arguments, analyze at the design level |
| No link to tests | Claims not verified | Generate fault injection tests from detection claims |
| Static document | Outdated analysis | Maintain under change control, review on every relevant change |
| Ignoring process and configuration failures | Systematic errors at production or commissioning | Add PFMEA for configuration, calibration, and service steps |
| Ignoring security | Unauthorized changes defeat safety | Include unauthorized modification as a failure cause and coordinate with threat analysis |

### Practical Checklist

1. Define scope, boundary, level, modes, assumptions, objectives, and rating scales.
2. Assemble a multidisciplinary team and collect the architecture, interface, and hazard documents.
3. Build a block diagram or function tree and list interfaces for each element.
4. State each function with measurable requirements.
5. Identify failure modes as observable departures from each function, using generic prompts and a failure mode library.
6. Record causes, then local, next-level, and end effects, down to the safety consequence.
7. Record existing prevention and detection controls, distinguishing automatic from procedural ones.
8. Rate severity, occurrence, and detection (or use criticality or AP), with a written rationale.
9. Rank by severity first and address every high-severity item regardless of the RPN.
10. Define actions in order of preference: eliminate the mode, reduce the effect, improve detection, then procedures.
11. For hardware, classify modes as safe or dangerous and detected or undetected, and compute DC and SFF (FMEDA).
12. Identify single point, latent, and common cause failures, and feed combinations to FTA.
13. Convert every detection and mitigation claim into a verification or fault injection test.
14. Re-rate after actions, assign owners and dates, and track to closure with evidence.
15. Link rows to hazards, requirements, and tests, run automated consistency checks, and baseline the worksheet.
16. Update the FMEA on design, software, or process changes, field failures, and new failure rate data.

**Key Points**

- FMEA is a bottom-up technique that lists failure modes of each element and traces their local, next-level, and end effects. FMECA adds criticality ranking, and FMEDA adds diagnostic analysis to quantify safe and dangerous, detected and undetected failure rates.
- A **failure mode** is the observable departure from a function, a **cause** is the mechanism behind it, and an **effect** is the consequence. Keeping them distinct is essential to a usable worksheet.
- Traditional ranking uses $RPN = S \times O \times D$, which has well-known weaknesses. Rank by severity first, always address high-severity items, and use Action Priority tables where the applicable method defines them.
- Criticality analysis computes $C_m = \beta \cdot \alpha \cdot \lambda_p \cdot t$ per failure mode, and metrics such as $DC = \lambda_{DD}/(\lambda_{DD}+\lambda_{DU})$ and $SFF$ support integrity level claims.
- Software FMEA analyzes failure modes of component outputs, timing, sequence, data, resources, interference, and configuration at the design level. Software faults are systematic, so occurrence arguments rest on process rigor and testing rather than statistical rates.
- Process FMEA covers production, calibration, and configuration steps where systematic errors can disable protection in a correct design.
- FMEA assumes single faults. Combine it with FTA for combinations, with common cause analysis for shared causes, and with proof tests for latent failures.
- Every detection or mitigation claim should become a fault injection test, so the analysis is backed by evidence.
- Treat the worksheet as versioned, traceable data with automated consistency checks and independent review, and update it when the design, software, process, or field data changes.
- Rating scales, tables, failure rate sources, and required work products vary by standard and edition. Treat the values here as illustrative and confirm against the normative documents that apply to your product.

**Conclusion**

FMEA, FMECA, and FMEDA give functional safety engineering a disciplined way to answer how each element can fail and what follows. By structuring the system, stating measurable functions, enumerating observable failure modes, tracing effects to the safety consequence, and ranking them with severity in front, teams find single points of failure, latent faults, and weak diagnostics early. The quantitative extension turns the same worksheet into hardware metrics for integrity claims, and the software and process variants extend the reach to systematic faults. For robotics and automation, the practical discipline is to analyze interfaces and safety function chains first, back every detection claim with a fault injection test, combine FMEA with FTA, HAZOP, and STPA, and keep the analysis current as the design and its field experience evolve.

**Related Topics**

- Fault Tree Analysis (FTA) and minimal cut sets
- FMEDA, diagnostic coverage, and safe failure fraction in IEC 61508
- ISO 13849-1 Performance Level calculation: categories, MTTFd, DC, and common cause failure
- ISO 26262 hardware metrics: single-point fault metric and latent fault metric
- Common cause and dependent failure analysis
- Fault injection testing and diagnostics validation
- Software FMEA, defensive programming, and runtime monitoring
- Proof testing strategy and latent fault management
- Reliability data sources and failure rate prediction
- STPA and HAZOP as complementary hazard analysis methods
- SOTIF and safety analysis of learning-enabled perception components
- Safety requirements traceability and change impact analysis