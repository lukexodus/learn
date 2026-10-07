## Site Acceptance Testing for Tooling


### Overview

**Site Acceptance Testing (SAT)** is the formal, witnessed verification, performed at the customer's installation site, that delivered and installed tooling meets the contractual and functional requirements. In robotics, "tooling" here means the **end-effector system**: grippers, suction cups and vacuum generators, tool changers, force/torque and other sensors, fluid-power and electrical connections, dress pack (cables and tubes), fixtures that interact with the tool, tool-specific software and parameters, spare parts, and documentation.

SAT sits at the end of a verification chain:

- **Factory Acceptance Test (FAT):** the same or a similar test at the supplier's premises, before shipment, usually with surrogate parts and test-bench conditions.
- **Installation and commissioning:** mechanical and electrical installation, calibration and zeroing, vacuum and pneumatic checks, and the **dry run** (running the program without product) and **cold run** (running with surrogate parts and without process energy).
- **SAT:** a contract-level test, on site, under site conditions, with the customer's witnesses and agreed criteria.
- **Production trial or ramp-up:** extended running with real parts and production rate to demonstrate capability and reliability. Depending on the contract, parts of this may be included in the SAT or follow it.
- **Handover:** acceptance certificate, documentation, training, and warranty start.

The distinguishing features of SAT are that it is **criteria-driven** (each test traces to a written requirement), **witnessed** (the customer or an agreed third party observes), and **binding** (the outcome supports acceptance, conditional acceptance, or rejection, with commercial consequences defined in the contract).

**Key Points**

- A SAT is only as good as its **requirements and acceptance criteria**. Ambiguous criteria such as "gripper shall hold reliably" cannot be accepted or rejected objectively.
- Every test must be **traceable** to a requirement, and every requirement should be covered by at least one test or a documented justification for not testing it.
- **Measurement capability matters.** An instrument that is not accurate enough compared to the tolerance makes pass/fail decisions unreliable. Use calibrated instruments and a documented decision rule that accounts for measurement uncertainty.
- SAT validates **site-specific conditions** that a FAT cannot: actual air supply quality and pressure, environmental conditions, real fixtures and parts, operators, and interfaces to the customer's equipment.
- **Reliability claims need sample sizes.** A short run of successful cycles does not demonstrate a low failure rate. Plan the number of cycles from the stated reliability and confidence.
- Failures are **classified and dispositioned** (correct, retest, accept with conditions) under agreed rules, and retests cover the failed tests plus any tests affected by the correction.
- Standards, contracts, and regional regulations determine the formal requirements. Confirm applicable documents for your project, for example ISO 10218-1/-2 (industrial robots and robot systems), ISO/TS 15066 and ISO/TR 20218-1 (collaborative operation and end-effector safety), ISO 11593 (automatic end-effector exchange systems), ISO 14539 (grasp-type grippers), ISO 9409-1 (mechanical interface flanges), and ISO 9283 (robot performance criteria). Check the current editions.

---

### Acceptance Framework

#### Documents and Roles

| Document | Purpose |
| --- | --- |
| **Requirements specification** (user and functional) | States what the tooling must do, with measurable criteria |
| **Traceability matrix** | Maps each requirement to its verification method (test, inspection, analysis, demonstration) and to the test case ID |
| **SAT protocol (test plan)** | Scope, entry and exit criteria, test cases, instruments, roles, schedule, safety measures |
| **Test case sheets** | Step-by-step procedures with expected results and fields for measured values and signatures |
| **Instrument list and calibration certificates** | Evidence that measuring equipment is fit for purpose and within its calibration period |
| **Deviation and punch list** | Records every failure, deviation, or open item with classification, owner, and due date |
| **Acceptance certificate** | Formal outcome and any conditions |

| Role | Typical responsibility |
| --- | --- |
| **Tooling supplier** | Provides the tooling, procedures, spares, and support during the test |
| **System integrator** | Responsible for robot cell integration, safety validation, and program |
| **Customer (operations, engineering, quality)** | Witnesses tests, supplies parts and utilities, and decides on acceptance |
| **Safety representative** | Verifies safety functions and risk-assessment measures |
| **Quality or independent witness** | Confirms measurement methods and records (if specified) |

Names and splits vary by contract. Record who is authorized to sign and to approve deviations before the test begins.

#### Verification Methods

| Method | When it fits |
| --- | --- |
| **Inspection** | Visual or dimensional confirmation (labels, nameplates, torque marks, documentation) |
| **Test** | Measurement under defined conditions (pressure, force, time, repeatability, cycle success rate) |
| **Demonstration** | Showing a function works in operation (tool change, recovery after a stop) |
| **Analysis** | Calculation or reference to certified data when direct testing is impractical (for example, a fatigue life claim) |

Prefer direct tests for performance and safety-relevant claims, and document the justification for any claim verified only by analysis.

#### Process Flow

```mermaid
flowchart TD
    A["SAT readiness review: entry criteria"] --> B["Instruments calibrated, software baseline frozen"]
    B --> C["Execute tests per protocol with witnesses"]
    C --> D{"Result vs acceptance criterion"}
    D -- "Pass" --> E["Record evidence and sign"]
    D -- "Indeterminate" --> F["Improve measurement or repeat"]
    F --> C
    D -- "Fail" --> G["Log deviation and classify"]
    G --> H{"Critical or major?"}
    H -- "Yes" --> I["Correct, then retest failed and affected tests"]
    I --> C
    H -- "No" --> J["Add to punch list with owner and date"]
    E --> K{"All tests dispositioned?"}
    J --> K
    K -- "No" --> C
    K -- "Yes" --> L["Acceptance review and certificate"]
```

---

### Entry Criteria (Readiness Review)

Do not begin the witnessed SAT until these are confirmed and recorded:

| Area | Entry criterion |
| --- | --- |
| **FAT** | FAT completed, and its open items closed or formally carried over |
| **Installation** | Tooling mechanically and electrically installed per the supplier's instructions, with torque marks and labels in place |
| **Utilities** | Compressed air at the specified pressure and quality, electrical supply, network, and any vacuum supply available and verified |
| **Safety** | Safety functions verified by the responsible party, risk-assessment measures implemented, and the test area controlled |
| **Pre-SAT checks** | Calibration and zeroing completed (for example force/torque sensor zeroing and payload data), vacuum and pneumatic commissioning checks completed, dry run and cold run completed |
| **Software baseline** | Robot and PLC programs, tool parameters, and thresholds identified by version and backed up. Changes during SAT go through change control |
| **Documentation** | As-built drawings, schematics, manuals, parts lists, and the test protocol delivered to the agreed level |
| **Instruments** | Test equipment available, within its calibration period, with certificates on file |
| **Test articles** | Representative parts (including limit samples) and surrogates available, identified, and approved by the customer |
| **People** | Witnesses, operators, and signatories available. Training for the operators who will run the tests completed |

If an entry criterion is not met, record it and either delay the SAT or agree in writing to proceed with the risk accepted.

---

### Test Categories for Tooling

#### 1. Documentation and Physical Inspection

| Check | Acceptance basis |
| --- | --- |
| Identification: nameplates, serial numbers, part numbers match the documents | Records agree with the delivered items |
| Conformity and test documentation delivered (declarations, certificates, manuals, safety data) | Complete per the contract and applicable regulation |
| Mounting: flange interface, fastener class and torque marks, locating pins | Matches the drawings and the interface standard (for example ISO 9409-1) |
| Labels: pressure, vacuum, I/O, warning, and direction markings | Present, legible, and correct |
| Cabling and tubing: routing, bend radii, strain relief, clamps | Matches the installation instructions and passes a full-range-of-motion check |
| Spare parts and consumables on site | Match the agreed list |

#### 2. Mechanical and Geometric Verification

- **Mass and center of mass:** compare the installed tool's measured mass (weighing) and estimated center of mass with the payload data entered in the robot. A payload entry that is wrong degrades accuracy, dynamics, and collision detection.
- **Tool center point (TCP):** verify the TCP definition against a reference artifact or fixture, using a calibrated probe, dial indicator, or measurement system.
- **Tool changer repeatability:** measure the position of a reference feature after repeated coupling cycles. A repeatability metric based on ISO 9283 is computed below.
- **Gripper or cup geometry:** check finger positions, stroke, parallelism, cup height, and alignment to the pick plane.
- **Clearance and envelope:** confirm the tool envelope clears fixtures and neighbouring equipment over the working path, including tool-open and tool-extended states.

**Position repeatability (ISO 9283 style).** For $n$ measured points $(x_j,y_j,z_j)$ of the same commanded pose, let $(\bar x,\bar y,\bar z)$ be their barycentre, and

$$l_j=\sqrt{(x_j-\bar x)^2+(y_j-\bar y)^2+(z_j-\bar z)^2},\qquad
\bar l=\frac{1}{n}\sum_{j=1}^{n}l_j$$



$$S_l=\sqrt{\frac{\sum_{j=1}^{n}(l_j-\bar l)^2}{n-1}},\qquad
RP_l=\bar l+3S_l$$

$RP_l$ is the radius of a sphere, centred at the barycentre, that is expected to contain the points. The standard defines the measurement conditions (for example, the number of repeats and the load), so follow the exact procedure named in the contract.

**Example: repeatability calculation**

```python
import numpy as np

def position_repeatability(points_mm):
    """
    points_mm: array-like of shape (n, 3), measured positions of the same reference feature
    Returns (RP_l, mean_l, S_l, barycentre).
    """
    p = np.asarray(points_mm, dtype=float)
    bary = p.mean(axis=0)
    l = np.linalg.norm(p - bary, axis=1)
    l_mean = l.mean()
    s_l = l.std(ddof=1)
    return l_mean + 3.0 * s_l, l_mean, s_l, bary

# Illustrative data: 30 tool-change cycles, positions in mm relative to a reference
rng = np.random.default_rng(1)
pts = rng.normal(loc=[0.0, 0.0, 0.0], scale=[0.010, 0.010, 0.015], size=(30, 3))
rp, lbar, s, c = position_repeatability(pts)
print(f"RP_l = {rp:.3f} mm (mean l = {lbar:.3f} mm, S_l = {s:.3f} mm)")
```

**Output (illustrative, depends on the random sample)**

```text
RP_l = 0.045 mm (mean l = 0.018 mm, S_l = 0.009 mm)
```

#### 3. Fluid-Power Verification

Repeat, at final installed conditions, the measurements that matter for acceptance:

- Supply pressure under flow (no unacceptable sag during the fastest cycle).
- Vacuum level at the cups, evacuation time to the hold-safe level, and **leak rate** by decay test.
- Release behavior (blow-off pressure and time).
- Gripper open and close times and, where specified, measured grip force at the working pressure.
- Behavior on loss of air (part held or dropped as designed).

For a vacuum decay test on an isolated circuit of volume $V$, the equivalent free-air leak rate is approximately

$$Q_{leak}\approx\frac{V\,\Delta p}{p_{atm}\,\Delta t}$$

(isothermal assumption, temperature changes during the test affect the result).

#### 4. Electrical, Controls, and Sensor Verification

- **I/O and fieldbus:** verify every signal against the I/O list (forced outputs, read inputs), including the default state on loss of power and loss of communication.
- **Sensor scaling:** check sensor values against a reference instrument (for example vacuum sensor against a reference gauge, force sensor against a known mass).
- **Detection logic:** part-present, hold-safe, gripper position, and tool-changer lock signals behave correctly, with timeouts.
- **Interlocks:** tool-changer unlock is prevented while the tool is loaded or the supply is unsafe, and tool-specific interlocks work as designed.
- **Diagnostics and alarms:** every defined fault produces the specified message and action. Include test injection of sensor failure and communication loss.
- **Parameter and program integrity:** the delivered parameter set matches the baseline (compare checksums, exported parameter files, or a version list).

#### 5. Functional Performance

| Function | Typical measure | Example acceptance form (illustrative) |
| --- | --- | --- |
| **Cycle time** | Mean and worst-case time for pick, transport, place, and release | Mean below a stated limit and 99th percentile below a second limit |
| **Handling success** | Successful cycles over a defined number of cycles | Demonstrated reliability at stated confidence (see the sample-size section) |
| **Holding margin** | Vacuum or grip force relative to the requirement at worst-case part and motion | Margin above a stated minimum when the supply is reduced to a stated lower bound |
| **Placement accuracy** | Offset of the placed part from the nominal, measured on a fixture or with a measurement system | Capability index above a stated minimum, or all samples within tolerance |
| **Force-controlled operations** | Contact force accuracy and stability (for example, in insertion or polishing) | Measured force within a stated tolerance of the setpoint, using a reference sensor |
| **Part variation** | Performance across the largest, smallest, heaviest, and lightest permitted parts | All limit samples handled within the criteria |
| **Changeover** | Time and correctness of switching between product variants | Time under a limit, and correct parameters afterwards |

Each criterion should state the **conditions** (speed, part, supply pressure, environment), the **measurement method**, and the **sample size**.

#### 6. Safety Verification (Witnessed)

The integrator or the party responsible for the machine's safety validates the complete system under the applicable machinery safety framework. The SAT typically includes witnessing and recording the tooling-relevant tests:

- **Behavior on loss of air, power, and bus communication** while holding a representative part: the part is held, or released in the designed manner, and the cell reaches the specified state.
- **Emergency stop and protective stop** during pick, transport, and place: correct stop behavior, part state known, controlled restart.
- **Tool-changer fail-safe:** the lock holds on loss of air or power as designed, and the lock sensor behaves correctly.
- **Stored energy:** pneumatic and vacuum energy can be isolated and released, and lockout points are marked.
- **Pinch, crush, and sharp hazards at the tool:** guarding, force limits, or other measures from the risk assessment are in place and effective.
- **Collaborative operation (if applicable):** contact forces and pressures at the tool are measured against the limits chosen for the application using a suitable measuring device, with the measuring method defined by the applicable guidance. [Inference]: the permissible values depend on the body region and contact type, so take them from the project risk assessment and the cited documents, not from a general rule.

Safety tests are normally **pass or fail without conditional acceptance**. Any safety failure should block acceptance until it is corrected and retested.

#### 7. Endurance and Reliability

- Run a defined number of cycles at the target rate with real or representative parts and record every failure, stop, and intervention.
- Plan the number of cycles from the reliability and confidence you need to demonstrate, assuming independent cycles with a constant failure probability (an approximation).

With **zero failures** in $n$ cycles, reliability $R$ is demonstrated at confidence $C$ when

$$n\ge\frac{\ln(1-C)}{\ln R}$$

For example, $R=0.999$ at $C=95\,\%$ needs $n\ge\ln(0.05)/\ln(0.999)\approx2994$ cycles.

With $k$ failures in $n$ cycles, use the Clopper–Pearson one-sided upper bound on the failure probability:

$$p_U=B^{-1}(C;\,k+1,\,n-k)$$

where $B^{-1}$ is the Beta distribution quantile function.

For **time-based** claims such as mean time between failures (MTBF) $\theta$, assuming an exponential failure model and a zero-failure, time-terminated test, the required total test time is

$$T\ge\theta\,\ln\frac{1}{1-C}$$

For example, $\theta=500$ h at $C=90\,\%$ needs about $500\times2.30\approx1151$ h of accumulated operating time. Real tools show wear-out in consumables (cups, seals, fingers), so the exponential assumption is an approximation. Agree in the contract which consumable wear is excluded and which replacement intervals apply.

#### 8. Maintainability and Handover Readiness

| Check | Demonstration |
| --- | --- |
| **Cup, filter, or finger replacement** | Perform the replacement with the site's tools and measure the time. Confirm the tool is back to its baseline performance (vacuum level, grip force) |
| **Tool change time** | Time from the stop to production-ready, with the checks completed |
| **Access** | Maintenance points are reachable without removing unrelated equipment |
| **Spares and consumables** | Stock agrees with the list, and part numbers match the documents |
| **Training** | Operators and maintenance staff perform fault recovery, parameter checks, and routine maintenance unaided |
| **Documentation** | Manuals, schematics, and procedures are correct for the as-built state |

---

### Measurement Capability and Decision Rules

#### Instruments

| Quantity | Typical instruments | Consideration |
| --- | --- | --- |
| Force and grip force | Calibrated force gauge or load cell | Range and accuracy suit the force, and the contact surface is representative |
| Pressure and vacuum | Calibrated gauge or transducer | Gauge versus absolute convention, response time |
| Mass | Calibrated scale | Resolution relative to the tool mass |
| Position and repeatability | Dial indicator, touch probe, laser tracker, or vision-based measurement | Measurement uncertainty relative to the tolerance |
| Time and signals | Controller log, oscilloscope, or logic analyzer | Timestamp resolution relative to the response time |
| Contact force and pressure (collaborative) | Dedicated force and pressure measurement device | Method and device suited to the application guidance |

Record the instrument ID, calibration date, and certificate number for every test.

#### Test Uncertainty Ratio

A common check of measurement adequacy is the test uncertainty ratio

$$\text{TUR}=\frac{USL-LSL}{2\,U}$$

with $USL$ and $LSL$ the tolerance limits and $U$ the expanded uncertainty of the measurement (typically at about 95 % coverage). Ratios of about 4:1 or better are often used as a guideline, although the exact requirement depends on the contract, the quality system, and the consequence of a wrong decision. [Inference]: use the ratio set by your quality system.

#### Decision Rule with Guard Band

When the measurement uncertainty is not negligible, agree on a **decision rule** before the test. A simple form uses a guard band of width $w$ (often $w=U$):

- **Pass** if the measured value lies inside the **acceptance zone** $[LSL+w,\;USL-w]$.
- **Fail** if it lies outside $[LSL-w,\;USL+w]$.
- **Indeterminate** otherwise, in which case improve the measurement or repeat the test.

Documents such as ILAC-G8 discuss decision rules and statements of conformity. Check the version and the contract for the rule you must follow.

(svg_diagram) The zones are shown below.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 250" width="100%" font-family="sans-serif" font-size="12">
<title>Guard-Band Decision Zones (svg_diagram)</title>
<text x="480" y="24" text-anchor="middle" font-size="15" font-weight="bold">Guard-Band Decision Zones (svg_diagram)</text>
<rect x="60" y="70" width="140" height="60" fill="#fce8e6" stroke="#999" />
<text x="130" y="105" text-anchor="middle">FAIL</text>
<rect x="200" y="70" width="80" height="60" fill="#fff4e5" stroke="#999" />
<text x="240" y="98" text-anchor="middle">Indeter-</text>
<text x="240" y="114" text-anchor="middle">minate</text>
<rect x="280" y="70" width="400" height="60" fill="#e6f4ea" stroke="#999" />
<text x="480" y="105" text-anchor="middle">PASS (acceptance zone)</text>
<rect x="680" y="70" width="80" height="60" fill="#fff4e5" stroke="#999" />
<text x="720" y="98" text-anchor="middle">Indeter-</text>
<text x="720" y="114" text-anchor="middle">minate</text>
<rect x="760" y="70" width="140" height="60" fill="#fce8e6" stroke="#999" />
<text x="830" y="105" text-anchor="middle">FAIL</text>
<line x1="240" y1="60" x2="240" y2="140" stroke="#333" stroke-width="2" stroke-dasharray="4 3" />
<line x1="720" y1="60" x2="720" y2="140" stroke="#333" stroke-width="2" stroke-dasharray="4 3" />
<text x="240" y="55" text-anchor="middle">LSL</text>
<text x="720" y="55" text-anchor="middle">USL</text>
<line x1="200" y1="160" x2="280" y2="160" stroke="#333" />
<line x1="200" y1="154" x2="200" y2="166" stroke="#333" />
<line x1="280" y1="154" x2="280" y2="166" stroke="#333" />
<text x="240" y="182" text-anchor="middle">guard band 2w</text>
<line x1="680" y1="160" x2="760" y2="160" stroke="#333" />
<line x1="680" y1="154" x2="680" y2="166" stroke="#333" />
<line x1="760" y1="154" x2="760" y2="166" stroke="#333" />
<text x="720" y="182" text-anchor="middle">guard band 2w</text>
<text x="480" y="225" text-anchor="middle" fill="#444">Measured value on the horizontal axis. Guard half-width w is typically set equal to the expanded uncertainty U.</text>
</svg>

**Example: three-state evaluation with guard bands**

```python
from dataclasses import dataclass
from typing import Optional

@dataclass
class Criterion:
    test_id: str
    name: str
    unit: str
    lo: Optional[float]          # lower tolerance limit (None if one-sided)
    hi: Optional[float]          # upper tolerance limit (None if one-sided)
    U: float                     # expanded uncertainty of the measurement (same unit)

def decide(value: float, c: Criterion) -> str:
    """Returns PASS, FAIL or INDETERMINATE using a guard band w = U."""
    w = c.U
    pass_ok = ((c.lo is None or value >= c.lo + w) and
               (c.hi is None or value <= c.hi - w))
    fail = ((c.lo is not None and value < c.lo - w) or
            (c.hi is not None and value > c.hi + w))
    if pass_ok:
        return "PASS"
    if fail:
        return "FAIL"
    return "INDETERMINATE"

criteria = [
    (Criterion("SAT-FP-03", "Vacuum at cups, sealed part", "kPa(g)", lo=55.0, hi=None, U=1.0), 58.2),
    (Criterion("SAT-FP-04", "Evacuation time to hold-safe", "s", lo=None, hi=0.80, U=0.03), 0.78),
    (Criterion("SAT-GM-02", "Tool-changer repeatability RP_l", "mm", lo=None, hi=0.050, U=0.005), 0.047),
    (Criterion("SAT-FN-07", "Pick success per 3000 cycles (failures)", "count", lo=None, hi=0.0, U=0.0), 0.0),
]

for c, v in criteria:
    print(f"{c.test_id:11s} {c.name:42s} {v:8.3f} {c.unit:7s} -> {decide(v, c)}")
```

**Output (illustrative)**

```text
SAT-FP-03   Vacuum at cups, sealed part                58.200 kPa(g)  -> PASS
SAT-FP-04   Evacuation time to hold-safe                0.780 s       -> PASS
SAT-GM-02   Tool-changer repeatability RP_l             0.047 mm      -> INDETERMINATE
SAT-FN-07   Pick success per 3000 cycles (failures)     0.000 count   -> PASS
```

In this illustration the repeatability value is below the limit but within the guard band, so the decision is indeterminate: improve the measurement, or take more samples, rather than argue about the margin.

---

### Test Case Specification

Each test case should be written so that a different team could repeat it and reach the same result.

| Field | Content |
| --- | --- |
| **ID and title** | Unique identifier and a short name |
| **Requirement reference** | The requirement or clause the test verifies |
| **Objective** | What the test proves |
| **Preconditions** | Configuration, software version, supply conditions, parts, state of the cell |
| **Instruments** | IDs and calibration references |
| **Procedure** | Numbered steps, including how to set up the conditions and when to record |
| **Sample size** | Number of cycles or repetitions, and why |
| **Acceptance criterion** | Quantitative limit, units, and the decision rule |
| **Expected result** | The result that corresponds to pass |
| **Recorded results** | Measured values, raw data file name, and time |
| **Outcome** | Pass, fail, or indeterminate, with the reason |
| **Witness and signatures** | Name, role, date |

**Example: vacuum holding-margin test case**

```text
ID:            SAT-FP-06
Title:         Vacuum holding margin on heaviest part
Requirement:   Tooling shall retain the heaviest permitted part through the full motion
               profile with at least the agreed safety margin at the lowest permitted supply pressure.
Preconditions: Program version V-baseline. Supply regulator set to the minimum permitted pressure.
               Heaviest permitted part, worst-case surface (as agreed). Vacuum sensor verified
               against a reference gauge within its calibration period.
Instruments:   Reference vacuum gauge (ID, certificate). Controller data logger at the agreed sampling rate.
Procedure:
  1. Pick the part and hold it stationary. Record the vacuum value after it stabilizes.
  2. Run the full motion profile at 100 % speed, logging vacuum continuously.
  3. Record the minimum vacuum during motion. Repeat for the agreed number of cycles.
  4. Compare the minimum vacuum with the hold-safe threshold from the design calculation.
Acceptance:    Minimum vacuum during motion exceeds the hold-safe threshold by at least the
               agreed margin in every cycle. No part loss. Decision rule: guard band w = U of the
               vacuum measurement.
Results:       (to be completed by the test team: values, data file, outcome, signatures)
```

---

### Environmental and Site-Specific Factors

SAT is the first time the tooling runs under all site conditions. Typical differences from the FAT and what to check:

| Factor | Effect on tooling | Check at SAT |
| --- | --- | --- |
| **Air supply quality and pressure** | Cup sealing, valve life, ejector performance, gripper speed | Pressure under flow, condensate and filter condition, dryness as specified |
| **Temperature and humidity** | Cup and seal behavior, sensor drift, grease viscosity, condensation | Run at representative ambient conditions and note the range |
| **Contamination** | Dust, oil, or coolant on parts and cups | Test with representative contaminated or lubricated parts, if they occur in production |
| **Vibration and shock** | Loosening fasteners, sensor noise | Check torque marks after running and sensor noise at rest |
| **Electromagnetic environment** | Sensor and bus disturbance near drives and welding | Observe signal stability with neighbouring equipment running |
| **Lighting and background (vision-based tools)** | Detection reliability | Test across the lighting range of the site |
| **Real fixtures, feeders, and parts** | Position, tolerance, and presentation variation | Use real fixtures and parts, including limit samples |
| **Operators and shifts** | Handling, procedures, and fault recovery | Involve the operators who will run the system, across shifts if the contract requires it |

---

### Deviations, Punch Lists, and Retests

#### Classification

| Class | Meaning (example definitions) | Typical disposition |
| --- | --- | --- |
| **Critical (A)** | Safety function failure, or a failure that prevents intended use | Block acceptance until corrected and retested |
| **Major (B)** | Requirement not met, with workaround or reduced performance | Correct and retest before acceptance, or agree on conditional acceptance with a corrective plan |
| **Minor (C)** | Cosmetic, documentation, or low-impact items | Record on the punch list with owner and due date, and accept with conditions |

The classes and rules are contractual. Agree on them before the test, and record any acceptance of a deviation with the rationale and the approver.

#### Retest Policy

- Retest **every failed test** after the correction.
- Retest **affected tests** according to the nature of the change. Examples: a program or waypoint change requires clearance checks and the affected cycles. A vacuum threshold or gripper parameter change requires the holding margin, success rate, and detection tests. A safety configuration change requires re-verification of the affected safety functions. A sensor calibration change requires the dependent detection and force tests.
- Keep a **change log** during SAT. Any change not recorded undermines the validity of the results.
- If a test result depends on a number of cycles (for example, a reliability demonstration), a correction usually **restarts the count**, unless the contract defines otherwise.

---

### Records and Evidence

- **Raw data:** keep original logs and measurement files, not only summaries, with identifiers that link them to the test case and the program version. Consider storing checksums with the file names so later modification can be detected.
- **Photos and video:** useful for inspection items, installation state, and failure events. Label them with date, location, and test ID.
- **Signed protocols:** the witnessed test sheets with measured values, outcomes, and signatures.
- **Instrument records:** IDs and calibration certificates linked to each test.
- **Configuration snapshot:** final program, parameters, firmware versions, and safety configuration at the end of SAT, so the accepted state can be reproduced and later changes detected.
- **Deviation log and punch list** with closure evidence.

---

### Acceptance Outcomes

| Outcome | Meaning |
| --- | --- |
| **Accepted** | All tests passed, or all deviations closed, and the certificate is signed |
| **Conditionally accepted** | Only minor items remain open, with owners and dates, and the contract defines what is withheld or guaranteed until closure |
| **Not accepted** | One or more critical or major failures remain, a retest is required |

Commercial consequences (payment milestones, warranty start, retention, liquidated damages) are defined in the contract and are outside the technical scope of the test. Make sure the **acceptance certificate** references the exact protocol version, the configuration snapshot, and the list of open items.

---

### Common SAT Problems

| Problem | Typical cause | Preventive action |
| --- | --- | --- |
| Disputes about whether a result passes | Vague criteria or an undefined decision rule | Write quantitative criteria with conditions, sample sizes, and a decision rule before the test |
| Tests pass at FAT but fail at SAT | Different supply quality, parts, fixtures, or ambient conditions | Reproduce site conditions in the FAT where possible, and include real parts at SAT |
| Results not repeatable | Measurement system not capable, or uncontrolled test conditions | Check instrument accuracy against the tolerance, and standardize the method |
| Hidden changes during the test | Parameters adjusted without recording | Freeze a baseline, enforce change control, and compare the final configuration to the baseline |
| Reliability test inconclusive | Too few cycles for the claimed reliability | Compute the sample size in advance and agree on the treatment of failures and consumables |
| Safety test incomplete | Safety validation assumed to be someone else's | Assign responsibility and witnesses for tooling-related safety tests in the protocol |
| Simulated signals or bypasses left active | No removal check | Include a checklist step and a controller-side check for forced I/O before the formal run |
| Punch list never closes | No owners or dates | Assign each item an owner and a due date, and review at defined intervals |
| Operators cannot recover from faults | Training done late or without hands-on practice | Include recovery tasks in the protocol, performed by the operators |
| Documentation does not match the installed system | Late changes not reflected | Check documents against the as-built state during the inspection tests |

---

### SAT Readiness Checklist (Summary)

1. Requirements and acceptance criteria approved, with a traceability matrix.
2. SAT protocol and test cases approved, with decision rules and sample sizes.
3. FAT closed, installation complete, utilities verified, safety measures in place.
4. Calibration, zeroing, vacuum and pneumatic checks, dry run, and cold run completed and recorded.
5. Software and parameter baseline frozen and backed up.
6. Instruments within calibration and adequate for the tolerances.
7. Parts, limit samples, and surrogates available and approved.
8. Witnesses, operators, and signatories identified and available.
9. Deviation, classification, and retest rules agreed.
10. Records plan (raw data, photos, signatures, configuration snapshot) agreed.

**Conclusion**

Site Acceptance Testing for tooling converts a delivered and installed end-effector system into an accepted one, using written requirements, witnessed tests, calibrated measurements, and a documented decision process. Strong SATs share a few features: criteria that are measurable and traceable to requirements, instruments whose uncertainty is small relative to the tolerance, sample sizes that match the reliability claimed, explicit treatment of safety functions, site-specific conditions represented, controlled changes, and a clean record of evidence and configuration at the moment of acceptance. The numerical rules, formulas, and example thresholds shown here are planning examples. The contract, the quality system, applicable standards, and the equipment manufacturers' documentation define the binding requirements for a given project.

**Related Topics**

- Factory acceptance test (FAT) planning for end-effectors
- Requirements specification and traceability for robotic tooling
- Measurement uncertainty, test uncertainty ratio, and decision rules
- Reliability demonstration testing and statistical sample sizing
- Robot performance testing according to ISO 9283
- Safety validation of robot cells and collaborative end-effectors
- Tool changer qualification and repeatability testing
- Configuration management and baselining of robot and PLC programs
- Spare parts strategy and consumable life planning
- Ramp-up management and post-SAT performance monitoring