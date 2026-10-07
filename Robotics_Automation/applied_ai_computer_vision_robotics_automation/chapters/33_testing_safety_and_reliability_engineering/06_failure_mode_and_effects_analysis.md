## Failure Mode and Effects Analysis


### Overview

Failure Mode and Effects Analysis (FMEA) is a structured, bottom-up (inductive) reliability and safety technique. For each element of a design or process, the analyst enumerates how it could fail (the **failure mode**), what that failure would cause locally and at the system level (the **effects**), why it might happen (the **causes**), how it would be noticed (the **detection** controls), and what should be done about it (the **actions**). The output is a prioritized, traceable record of risks and the mitigations chosen to reduce them.

In Applied AI and Computer Vision for robotics and automation, FMEA is applied to:

- **Hardware**: sensors (cameras, lidar, IMUs, encoders), actuators, drives, power distribution, harnesses and connectors, compute modules.
- **Software and functions**: perception pipelines, state estimators, planners, controllers, mode managers, middleware, and safety monitors.
- **Machine learning components**: treated at the function level (for example, "person detection") because internal weights are not decomposable into physical parts. Learned-model failure modes are described as functional insufficiencies (missed detection, mislocalization, misclassification, overconfidence under distribution shift).
- **Processes**: manufacturing, calibration, deployment, data collection and labeling, model update, and maintenance procedures.

FMEA is not a probabilistic proof of safety. It is a systematic way to reason about failures, and its quality depends on the analyst team's coverage of the design, the accuracy of the functional model, and the rigor of follow-through on actions. It is typically performed together with hazard analysis, fault tree analysis, and verification testing.

### Terminology

| Term | Meaning |
| --- | --- |
| **Item / function** | The element under analysis and what it is required to do |
| **Failure mode** | The manner in which the item fails to perform its intended function (for example, "no output", "output too high", "delayed output", "intermittent output", "unintended output") |
| **Failure effect** | The consequence at local level, next-higher level, and end-item (system or vehicle/robot) level |
| **Failure cause / mechanism** | The reason the failure mode occurs (design weakness, wear, environmental stress, data gap, software defect) |
| **Severity (S)** | Rating of the seriousness of the worst credible effect |
| **Occurrence (O)** | Rating of how likely the cause and mode are to occur |
| **Detection (D)** | Rating of the ability of current controls to detect the cause or failure mode before harm or shipment (a higher number means harder to detect in the classical scale) |
| **Current controls** | Prevention controls (reduce occurrence) and detection controls (reveal the fault or cause) already in the design or process |
| **Recommended action** | Additional measures to reduce risk, with an owner and target date |
| **Special characteristic / critical item** | An item flagged due to high severity or safety and regulatory relevance |

### Types of FMEA

- **System FMEA**: analyzes the interactions among subsystems and interfaces at the architecture level, including interfaces between perception, planning, and control, and between hardware and software.
- **Design FMEA (DFMEA)**: analyzes a product design (component, module, or software function) for failure modes arising from design weaknesses.
- **Process FMEA (PFMEA)**: analyzes manufacturing, assembly, calibration, or operational processes for failure modes that produce defective products or unsafe operations.
- **Functional FMEA**: starts from functions rather than components, well suited to early design and to software and ML-enabled functions where a physical parts list does not yet exist.
- **Hardware FMEA versus software FMEA**: hardware FMEA is component-based and uses failure-rate data; software FMEA analyzes design faults in functions and states and typically cannot rely on random failure rates, so it focuses on detectability, error propagation, and defensive design.
- **FMECA (Failure Mode, Effects, and Criticality Analysis)**: adds a quantitative criticality analysis using failure rates and mode ratios.
- **FMEDA (Failure Modes, Effects, and Diagnostic Analysis)**: extends FMEA with failure-rate splits between safe and dangerous failures and diagnostic coverage, producing the metrics used in IEC 61508 and ISO 26262 (for example, Safe Failure Fraction, SPFM, LFM).
- **MSR (Monitoring and System Response) supplement**: in the AIAG-VDA approach, analyzes diagnostic monitoring and the system reaction for faults during customer operation.

### Relationship to Other Techniques

```mermaid
flowchart LR
    A[Hazard analysis: PHA, HAZOP, STPA] -->|hazards and safety goals| B[FMEA: bottom-up failure enumeration]
    B -->|failure modes and effects| C[FTA: top-down quantification of top events]
    C -->|critical basic events| B
    B --> D[FMEDA: failure rates and diagnostic coverage]
    D --> E[Safety metrics: SFF, SPFM, LFM, PFH]
    B --> F[Test plans: fault injection, HIL, DV/PV]
    F -->|findings| B
```

- **FMEA versus FTA**: FMEA is inductive (single failure to consequences) and exhaustive at the component level; FTA is deductive (top event down to causes) and handles combinations of faults. FMEA classically considers single-point failures, so multi-fault and common-cause scenarios need FTA or extended FMEA.
- **FMEA versus HAZOP and STPA**: HAZOP and STPA find hazards arising from deviations and unsafe control interactions, including cases where no component fails. FMEA complements them by analyzing component and function failure modes. [Inference] A robust safety analysis usually combines a hazard-driven method with FMEA rather than relying on FMEA alone, because FMEA can miss interaction hazards and specification errors.
- **FMEA versus ETA**: event trees model how an initiating failure propagates through protective barriers.

### The FMEA Process

The AIAG-VDA harmonized FMEA method (2019) organizes analysis into seven steps. The steps also serve as a generally useful outline for other FMEA formats.

```mermaid
flowchart TD
    S1[1. Planning and preparation: scope, team, boundaries, baseline] --> S2[2. Structure analysis: system, elements, interfaces]
    S2 --> S3[3. Function analysis: functions, requirements, characteristics, function networks]
    S3 --> S4[4. Failure analysis: failure modes, effects, causes as failure chains]
    S4 --> S5[5. Risk analysis: ratings S, O, D and Action Priority; current controls]
    S5 --> S6[6. Optimization: actions, responsibility, target date, re-rating]
    S6 --> S7[7. Results documentation: report, lessons learned, communication]
    S7 -. design changes or field data .-> S1
```

1. **Planning and preparation**: define scope, boundaries (what is in and out), interfaces, timeline, team composition (design, software, systems, safety, test, manufacturing, service), and the baseline (previous FMEAs, field failures, known issues). Establish rating scales and criteria before scoring begins to keep the analysis consistent.
2. **Structure analysis**: decompose the system into elements (a structure tree, block diagram, or boundary diagram), identifying interfaces and interactions (physical, electrical, data, energy, and human).
3. **Function analysis**: for each element state the functions with measurable requirements, and link functions across levels in a **function network** so that failures propagate logically (for example, a lidar's "measure range" function supports the perception function "detect obstacles within 30 m", which supports the system function "stop before collision").
4. **Failure analysis**: for each function, identify failure modes, then derive **failure effects** (higher level) and **failure causes** (lower level), forming failure chains.
5. **Risk analysis**: assign S, O, D ratings and determine priority for action; document current prevention and detection controls.
6. **Optimization**: define actions to reduce risk, assign owners and dates, implement, then re-rate to confirm effectiveness (the residual rating must reflect verified evidence, not intent).
7. **Results documentation**: summarize findings, actions, open risks, and lessons learned, and keep the document as a living record updated with design changes, field data, and new failure discoveries.

### Identifying Failure Modes

A systematic prompt list reduces omissions. Generic failure-mode categories for a function include:

- **Loss of function** (no output, complete failure).
- **Degraded function** (partial output, reduced range, reduced accuracy, slower response).
- **Intermittent function** (drop-outs, glitches).
- **Unintended function** (spurious activation, output without demand).
- **Excessive function** (output too high or too large).
- **Delayed or early function** (timing violation).
- **Wrong value or wrong direction** (sign error, scaling error, stuck-at value, offset, drift).
- **Wrong sequence or state** (mode confusion, incorrect transition).
- **Corrupted or stale data** (bit errors, repeated frame, out-of-order message).

**Perception and ML-specific failure modes** (functional level):

| Function | Failure mode | Example causes |
| --- | --- | --- |
| Person detection | Missed detection (false negative) | Unusual pose or clothing, occlusion, low light, distribution shift, insufficient training coverage |
| Person detection | Ghost detection (false positive) | Reflection, texture pattern, over-sensitive threshold |
| Depth estimation | Depth bias or holes | Reflective, transparent, or textureless surfaces; calibration drift |
| Object localization | Position error above bound | Miscalibration, motion blur, rolling-shutter artifacts |
| Classification | Wrong class with high confidence | Out-of-distribution input, adversarial pattern, label noise in training |
| Tracking | Identity switch or track loss | Crowded scenes, occlusion, association error |
| State estimation | Divergence or inconsistency | Sensor bias, poor initialization, outlier acceptance |
| Confidence output | Miscalibrated confidence | Overfit model, dataset shift, temperature scaling mismatch |
| Timestamping | Sensor-to-compute time offset | Clock drift, driver buffering, unsynchronized triggers |

### Effects Analysis

Effects are analyzed at multiple levels and the **worst credible effect** at the end-item level normally determines severity.

Example effect chain for "lidar returns no data" in a mobile manipulator:

- **Local effect**: lidar point cloud topic stops publishing.
- **Next-higher effect**: fusion node loses one modality; obstacle detection relies on the camera only.
- **End effect**: reduced detection reliability in low light; if the camera also degrades, an undetected obstacle could be struck at speed (potential injury) unless the system reduces speed or stops.

Documenting the effect chain makes the reasoning auditable and reveals whether an existing safety mechanism (speed reduction on modality loss) already breaks the chain.

### Rating Scales

#### Classical S, O, D Scales (1 to 10)

| Rating | Severity (illustrative) | Occurrence (illustrative) | Detection (illustrative) |
| --- | --- | --- | --- |
| 9-10 | Safety hazard or regulatory non-compliance, possibly without warning | Very high, failure almost inevitable | Almost impossible to detect; no known control |
| 7-8 | Loss of primary function; high customer dissatisfaction | High, repeated failures | Low detection likelihood |
| 4-6 | Degraded performance, comfort or secondary function affected | Moderate, occasional failures | Moderate detection likelihood |
| 2-3 | Minor annoyance, small effect | Low, isolated failures | High detection likelihood |
| 1 | No discernible effect | Remote, failure unlikely | Certain detection |

Organizations define their own tables with concrete criteria (for example, occurrence tied to failure rates in FIT or ppm, or to test-based evidence for software and ML functions). The **rating criteria should be defined before analysis begins and applied consistently**. [Unverified] Specific published scale wordings differ between AIAG, VDA, SAE J1739, and MIL-STD-1629A, so use the criteria adopted by the governing standard or customer.

#### Risk Priority Number (RPN)

The traditional prioritization metric is

$$RPN = S \times O \times D$$

with range 1 to 1000. It is simple but has recognized weaknesses:

- It multiplies **ordinal** scales, which is mathematically questionable (a rating of 8 is not "twice" a rating of 4 in any calibrated sense).
- Very different risk profiles produce identical RPNs (for example, $S{=}10, O{=}1, D{=}5$ gives 50, and $S{=}5, O{=}5, D{=}2$ also gives 50, yet the first involves a possibly catastrophic effect).
- Rank reversals can occur when scales are slightly redefined.
- Fixed RPN thresholds (for example, "act if RPN > 100") can delay action on high-severity, low-RPN items.
- It gives equal weight to S, O, and D although severity typically deserves priority.

Common mitigation: always review **high-severity items** (for example, $S \ge 9$, or $S \ge 8$ for safety-related effects) regardless of RPN, and consider severity-weighted or ordered rules.

#### Action Priority (AP)

The AIAG-VDA method replaces RPN thresholds with **Action Priority** tables that map S, O, D combinations to High (H), Medium (M), or Low (L) priority, giving precedence to severity first, then occurrence, then detection. High priority means action is required (or a justification for why current controls are adequate must be documented); medium means action should be considered; low means action is at the team's discretion. The AP tables are defined in the published standard, so use the official tables rather than reproducing values from memory.

**Illustrative severity-first logic** (a simplified stand-in, not the official table):

```python
def action_priority(S, O, D):
    """
    Illustrative severity-first Action Priority logic.
    NOT the official AIAG-VDA table; use the published table for real projects.
    Returns 'H', 'M', or 'L'.
    """
    if S >= 9:
        # Safety/regulatory effects: high unless occurrence is remote AND detection is strong
        return "L" if (O <= 1 and D <= 2) else "H"
    if S >= 7:
        if O >= 6 or (O >= 4 and D >= 5):
            return "H"
        return "M" if (O >= 3 or D >= 5) else "L"
    if S >= 4:
        if O >= 7 and D >= 7:
            return "H"
        return "M" if (O >= 5 and D >= 4) else "L"
    return "L"

for s, o, d in [(10, 2, 5), (8, 5, 6), (5, 5, 5), (3, 8, 8)]:
    print(f"S={s} O={o} D={d} -> AP={action_priority(s, o, d)}, RPN={s*o*d}")
```

**Output**:



```
S=10 O=2 D=5 -> AP=H, RPN=100
S=8 O=5 D=6 -> AP=H, RPN=240
S=5 O=5 D=5 -> AP=M, RPN=125
S=3 O=8 D=8 -> AP=L, RPN=192
```

The last row shows how a purely RPN-driven ranking (192, higher than the first row's 100) would rank a low-severity item above a safety-critical one, which severity-first logic avoids.

### Worked Example: DFMEA of a Vision-Guided Cobot Cell

**Scope**: a collaborative robot arm with a fixed workspace camera and a 2D safety laser scanner. Perception detects humans entering the shared workspace; a safety controller triggers protective stop or speed reduction.

**Function**: "Detect a human entering the collaborative zone and trigger a protective stop within 300 ms."

| # | Item | Failure mode | Effect (local / system / end) | S | Cause | Current prevention | Current detection | O | D | AP |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | Camera (person detector) | Missed detection of a person | No stop request from vision / arm continues at speed / person struck | 9 | Model unseen on person in unusual posture; low illumination | Training data coverage review; illumination spec | Independent laser scanner cross-check; field test scenarios | 5 | 4 | H |
| 2 | Camera | Frame freeze (stale image) | Old frame processed / person position outdated / late stop | 9 | Driver buffer stall; USB bandwidth saturation | Bandwidth budget; interface qualification | Frame counter and timestamp watchdog | 3 | 3 | M/H per table |
| 3 | Safety laser scanner | Field output stuck "clear" | No stop from scanner / relies on vision only / possible impact | 10 | Internal fault; output stage failure | Certified safety-rated device (dual channel) | Device internal diagnostics; cyclic test | 2 | 2 | Table-based |
| 4 | Detection-to-stop chain | Latency exceeds budget | Stop later than required / separation distance violated | 8 | GPU contention; thermal throttling | Latency budget; thermal design | Runtime latency monitor; HIL latency test | 4 | 4 | H |
| 5 | Safety controller | Spurious protective stop | Unwanted halt / production loss | 4 | Noisy detections; threshold too sensitive | Temporal filtering; hysteresis | Stop-cause logging | 6 | 3 | M |
| 6 | Camera calibration | Extrinsic drift shifts workspace map | Person localized at wrong position / zone violation missed | 8 | Mount loosening; thermal expansion | Rigid mounting; torque specification | Periodic calibration target check | 4 | 5 | H |

**Recommended actions** derived from high-priority rows:

- Row 1: add a diverse redundant sensing path (already partly present via the laser scanner), define an ODD lighting envelope with a runtime illumination monitor, expand posture and clothing coverage of test data, and add an uncertainty-aware reaction (reduce speed when confidence is low).
- Row 4: add end-to-end latency monitoring and enforce a worst-case latency budget through real-time scheduling, and verify by HIL fault and load injection.
- Row 6: add a calibration verification routine with a fiducial target at start-up and a drift monitor.

After implementing and verifying actions, the team re-rates occurrence and detection based on evidence (test results, monitor coverage), not on the intention of the action.

### Example: A Simple FMEA Data Model and Ranking Tool

```python
from dataclasses import dataclass, field
from typing import List

@dataclass
class FMEARow:
    item: str
    function: str
    failure_mode: str
    effect: str
    severity: int
    cause: str
    occurrence: int
    detection: int
    prevention: str = ""
    detection_ctrl: str = ""
    actions: List[str] = field(default_factory=list)

    def __post_init__(self):
        for name in ("severity", "occurrence", "detection"):
            v = getattr(self, name)
            if not (1 <= v <= 10):
                raise ValueError(f"{name} must be in 1..10, got {v}")

    @property
    def rpn(self) -> int:
        return self.severity * self.occurrence * self.detection

rows = [
    FMEARow("Camera", "Detect person", "Missed detection", "Person struck",
            9, "Unusual posture", 5, 4),
    FMEARow("Camera", "Provide frames", "Frame freeze", "Late stop",
            9, "Driver stall", 3, 3),
    FMEARow("Controller", "Trigger stop", "Spurious stop", "Production loss",
            4, "Noisy detections", 6, 3),
    FMEARow("Calibration", "Map workspace", "Extrinsic drift", "Zone violation missed",
            8, "Mount loosening", 4, 5),
]

# Severity-first ordering, then RPN
ranked = sorted(rows, key=lambda r: (r.severity, r.rpn), reverse=True)
for r in ranked:
    print(f"S={r.severity:2d} RPN={r.rpn:3d}  {r.item}: {r.failure_mode}")

critical = [r for r in rows if r.severity >= 9]
print(f"\nSafety-critical rows requiring review regardless of RPN: {len(critical)}")
```

**Output**:



```
S= 9 RPN=180  Camera: Missed detection
S= 9 RPN= 81  Camera: Frame freeze
S= 8 RPN=160  Calibration: Extrinsic drift
S= 4 RPN=108  Controller: Spurious stop

Safety-critical rows requiring review regardless of RPN: 2
```

The "Frame freeze" row (RPN 81) would fall below a naive RPN cutoff of 100 despite severity 9, which is why the severity-based review rule exists.

### FMECA: Adding Quantitative Criticality

FMECA quantifies criticality for each failure mode. In the classical MIL-STD-1629A style, the **mode criticality number** is

$$C_m = \beta \cdot \alpha \cdot \lambda_p \cdot t$$

where $\beta$ is the conditional probability that the failure effect results in the identified severity class, $\alpha$ is the failure mode ratio (fraction of the item's failure rate attributable to this mode), $\lambda_p$ is the item failure rate, and $t$ is the operating time. The **item criticality number** sums $C_m$ over modes of that severity class:

$$C_r = \sum_{m} C_m$$

Failure rates come from field data, test data, or reliability handbooks and prediction standards (for example, MIL-HDBK-217F, FIDES, Telcordia SR-332, or IEC TR 62380), whose predictions should be treated as estimates with substantial uncertainty. [Unverified] The relevance and currency of these handbooks vary, and many organizations prefer supplier data and field returns.

### FMEDA and Safety Metrics

FMEDA classifies each component failure mode into categories and quantifies diagnostic effectiveness. Typical categories in a functional-safety analysis:

- **Safe** failures (do not violate the safety goal).
- **Dangerous detected** ($\lambda_{DD}$) and **dangerous undetected** ($\lambda_{DU}$) failures.
- In ISO 26262 terms: single-point faults, residual faults, latent multiple-point faults, and detected/perceived multiple-point faults.

Key derived quantities:

$$DC = \frac{\lambda_{DD}}{\lambda_{DD} + \lambda_{DU}}$$



$$SFF = \frac{\lambda_S + \lambda_{DD}}{\lambda_S + \lambda_{DD} + \lambda_{DU}}$$

In ISO 26262, the **Single-Point Fault Metric (SPFM)** and **Latent-Fault Metric (LFM)** play similar roles, with target values that depend on ASIL.

**Example**: computing DC and SFF from a small FMEDA table.

```python
# Failure rates in FIT (failures per 1e9 hours) - illustrative values only
components = [
    # name,               lambda_total, safe_frac, dd_frac_of_dangerous
    ("Position encoder",  120.0, 0.30, 0.90),
    ("Motor driver",      200.0, 0.40, 0.75),
    ("Safety MCU core",    50.0, 0.20, 0.99),
]

lam_S = lam_DD = lam_DU = 0.0
for name, total, safe_frac, dd_frac in components:
    safe = total * safe_frac
    dangerous = total - safe
    dd = dangerous * dd_frac
    du = dangerous - dd
    lam_S += safe; lam_DD += dd; lam_DU += du
    print(f"{name:18s} S={safe:6.1f}  DD={dd:6.1f}  DU={du:6.1f}")

dc  = lam_DD / (lam_DD + lam_DU)
sff = (lam_S + lam_DD) / (lam_S + lam_DD + lam_DU)
print(f"\nDC  = {dc:.3f}")
print(f"SFF = {sff:.3f}")
print(f"Total dangerous undetected rate = {lam_DU:.1f} FIT")
```

**Output**:



```
Position encoder   S=  36.0  DD=  75.6  DU=   8.4
Motor driver       S=  80.0  DD=  90.0  DU=  30.0
Safety MCU core    S=  10.0  DD=  39.6  DU=   0.4

DC  = 0.847
SFF = 0.888
Total dangerous undetected rate = 38.8 FIT
```

All rates and fractions above are illustrative and do not represent real component data.

### Software and ML Considerations

**Software FMEA** differs from hardware FMEA because software faults are systematic (design defects) rather than random wear-out failures. Practical approaches:

- Analyze at **function and interface level**: for each function, apply the failure-mode prompts (no output, wrong value, late, stale, out of sequence) and trace effects through data flow and control flow.
- Consider **error propagation across software components** and check whether **defensive mechanisms** (input validation, plausibility checks, watchdogs, timeouts, freedom-from-interference partitions) contain the error.
- Do not assign statistical occurrence values from random failure rates. Instead, rate occurrence using process evidence (development rigor, coverage of tests, static analysis, prior field history, complexity). [Inference] Because occurrence is judgment-based for software, detection and prevention controls are usually the more meaningful levers.
- Include **configuration and parameter faults**, **resource exhaustion**, **concurrency faults**, and **update and deployment faults**.

**ML functional FMEA**:

- Model the ML component as a function with a **specified operating domain and performance requirement** (for example, recall at critical range within the ODD).
- Failure modes are performance shortfalls: false negatives, false positives, localization error, latency, miscalibrated confidence, and sensitivity to input perturbations.
- Causes include **data issues** (coverage gaps, label noise, class imbalance, leakage), **training and model issues** (overfitting, underspecification), **distribution shift**, and **deployment issues** (quantization error, preprocessing mismatch between training and inference, sensor pipeline differences).
- Detection controls include OOD detection, uncertainty estimation, redundant channels, runtime monitors, and offline evaluation on stress and edge-case datasets.
- Occurrence ratings should be supported by measured statistics (for example, upper confidence bounds on miss rate in critical scenarios), and the analysis should state the assumed ODD.

```python
import numpy as np

def upper_bound_miss_rate(misses, trials, z=1.96):
    """Wilson score upper bound on miss probability (95% by default)."""
    if trials == 0:
        return 1.0
    p = misses / trials
    denom = 1 + z**2 / trials
    center = p + z**2 / (2 * trials)
    margin = z * np.sqrt(p * (1 - p) / trials + z**2 / (4 * trials**2))
    return (center + margin) / denom

# Evidence from a stress-test set: 4 misses in 9,000 critical-range person instances
ub = upper_bound_miss_rate(4, 9000)
print(f"Point estimate = {4/9000:.2e}, 95% upper bound = {ub:.2e}")
```

Using an **upper bound** rather than a point estimate is a conservative way to translate test evidence into an occurrence rating. The bound applies only to conditions represented in the test data, so it should be tied to the tested ODD.

### Team, Process, and Quality Practices

- **Cross-functional team**: design, systems, software, ML, safety, test/validation, manufacturing, service, and where appropriate supplier and customer representatives. Single-author FMEAs tend to miss failure modes.
- **Start early**: perform functional FMEA at concept stage and refine as the design matures, so findings can still influence architecture.
- **Use prior knowledge**: field returns, warranty data, lessons learned, and FMEAs of similar products (a **foundation FMEA** or **family FMEA** reused with change analysis).
- **Trace to requirements and tests**: every high-priority failure mode should link to a requirement, a design control, and a verification activity.
- **Keep it living**: update on design changes, software and model releases, field incidents, supplier changes, and process changes.
- **Verification of actions**: close actions only with evidence, re-rate, and record residual risk.
- **Review and audit**: independent review checks completeness of functions and failure modes, rating consistency, and action follow-through.

**Tooling**: spreadsheets are common but scale poorly; dedicated FMEA software (or model-based tools integrated with SysML/AADL models) improves traceability, function-network consistency, and reuse. [Unverified] Specific tool features vary by vendor and version.

### Standards and References

- **AIAG & VDA FMEA Handbook (1st edition, 2019)**: harmonized DFMEA/PFMEA with seven-step approach, Action Priority, and MSR supplement.
- **SAE J1739**: potential failure mode and effects analysis for design and process (automotive).
- **IEC 60812**: techniques for FMEA and FMECA (international, general).
- **MIL-STD-1629A** (historical, cancelled but still referenced): procedures for FMECA.
- **ISO 26262** (Parts 5 and 9): FMEA and related analyses for hardware architectural metrics and safety analyses.
- **IEC 61508 and ISO 13849-1**: FMEA/FMEDA as inputs to diagnostic coverage and safety-integrity calculations.
- **ARP4761**: aerospace safety assessment guidelines including FMEA and FMES (Failure Modes and Effects Summary).
- **ISO 14971 and related**: use of FMEA within risk management for medical devices.
- **ISO 21448 (SOTIF)** and **UL 4600**: address functional insufficiencies and safety cases where FMEA of ML functions is one input.

[Unverified] Edition numbers, required formats, and applicability vary by industry and customer, so confirm the currently mandated version for a given project.

### Limitations and Common Pitfalls

- **Single-fault focus**: standard FMEA analyzes one failure mode at a time and may not capture combinations or latent-fault interactions. Supplement with FTA, multi-fault analysis, and common-cause analysis.
- **Interaction and specification hazards**: FMEA can miss hazards where all components operate as specified but the combined behavior is unsafe. Use STPA or HAZOP alongside it.
- **Subjective ratings**: S, O, D depend on team judgment. Calibrate with defined criteria, evidence, and cross-review.
- **RPN misuse**: treating RPN as a precise risk measure or applying a rigid threshold. Use severity-first review and Action Priority.
- **Incomplete function analysis**: failure modes cannot be found if functions and requirements are unclear or unmeasurable.
- **Detection score inflation**: crediting a control that does not actually detect the specific cause, or that itself has unverified reliability.
- **Actions without follow-through**: recommended actions never implemented or verified, leaving the FMEA a paper exercise.
- **Static document**: analysis performed once for a milestone and not updated after design or model changes.
- **Boilerplate and copy-paste**: reused rows without reassessing context, leading to irrelevant or missed items.
- **Overlooking the human and process side**: maintenance, calibration, and misuse failure modes are often neglected.
- **Overconfidence in ML analysis**: rating ML occurrence from aggregate accuracy without scenario-, range-, and ODD-specific evidence.

**Key Points**

- FMEA systematically identifies failure modes, their causes and effects, current controls, and mitigation actions, forming a prioritized and traceable risk record.
- The structured process (planning, structure, function, failure, risk analysis, optimization, documentation) depends on a clear functional model with measurable requirements.
- Severity should drive prioritization: RPN is a limited heuristic, and Action Priority or severity-first review is preferred practice.
- FMECA adds quantitative criticality from failure rates; FMEDA adds diagnostic coverage and safe/dangerous splits, producing standard safety metrics.
- ML and software functions are analyzed as functions with functional-insufficiency failure modes, and occurrence ratings should be backed by test evidence and stated ODD assumptions.
- FMEA complements, but does not replace, hazard analysis, FTA, STPA, and testing.

**Conclusion**

FMEA turns tacit engineering knowledge about how things can go wrong into an explicit, reviewable, and actionable record. Its value comes from disciplined function modeling, cross-functional participation, honest and evidence-based ratings, severity-first prioritization, and closing the loop with verified actions and updates as the design and field knowledge evolve. For robotic AI systems, extending FMEA from components to perception, planning, and ML functions, and pairing it with hazard analysis, fault tree analysis, fault injection, and HIL testing, gives a defensible basis for safety and reliability claims. Results depend on team expertise, model assumptions, data quality, and the chosen scales and standards, and may vary between organizations and projects.

**Next Steps**

- Fault tree analysis with common-cause failure modeling
- FMEDA and diagnostic coverage estimation for safety mechanisms
- STPA and HAZOP as complementary hazard-driven analyses
- Action Priority tables and rating criteria in the AIAG-VDA method
- Functional FMEA of ML perception components using ODD-specific evidence
- Software FMEA and error propagation analysis
- Fault injection and HIL testing to verify FMEA detection and reaction claims
- Linking FMEA to safety cases and requirements traceability tools