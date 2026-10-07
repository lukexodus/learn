## Risk Assessment Methodologies


### Overview

Risk assessment is the structured process of identifying hazards, estimating the likelihood and severity of harm, and deciding whether the resulting risk is acceptable. In Applied AI and Computer Vision for robotics and automation, the discipline must address two intertwined failure classes: **classical failures** (hardware faults, software bugs, sensor dropouts, actuator malfunctions) and **AI-specific failures** (perception errors, distribution shift, adversarial inputs, out-of-distribution scenes, and unpredictable learned behavior). A perception model that misses a human in low light is a hazard source just as much as a failed brake driver.

Core vocabulary used throughout:

- **Hazard**: a potential source of harm (e.g., a moving manipulator arm in a shared workspace).
- **Hazardous event**: the occurrence in which a hazard produces harm (e.g., the arm strikes a worker).
- **Risk**: the combination of the probability of harm and its severity, often written as $R = S \times P$ (or extended with detectability, see FMEA below).
- **Residual risk**: risk remaining after mitigation measures are applied.
- **Safety function**: a control function whose failure increases risk (e.g., protective stop on human detection).
- **Safety integrity level**: a discrete level of required risk reduction assigned to a safety function (SIL in IEC 61508, PL in ISO 13849, ASIL in ISO 26262).

### The Generic Risk Management Loop

Nearly all methodologies instantiate the same iterative loop defined in ISO 12100 (safety of machinery) and ISO 14971 (a widely adopted analogous structure): scope the system, identify hazards, estimate risk, evaluate acceptability, reduce risk, verify, and monitor.

```mermaid
flowchart TD
    A[Define system scope and operating context] --> B[Identify hazards]
    B --> C[Estimate risk: severity, probability, detectability]
    C --> D{Risk acceptable?}
    D -- No --> E[Apply risk reduction]
    E --> F[Verify and validate mitigation]
    F --> C
    D -- Yes --> G[Document residual risk and safety case]
    G --> H[Field monitoring and re-assessment]
    H --> B
```

**Risk reduction hierarchy** (the "three-step method" in ISO 12100), applied in strict priority order:

1. **Inherently safe design**: eliminate the hazard or reduce it by design (lower speed, lower force, rounded geometry, power and force limiting).
2. **Safeguarding and protective measures**: guards, light curtains, safety-rated monitored stop, speed and separation monitoring.
3. **Information for use**: warnings, training, signage, procedures. This is the weakest layer and must not substitute for the first two.

### Qualitative Methodologies

#### Preliminary Hazard Analysis (PHA)

PHA is an early-lifecycle, inductive technique performed when little design detail exists. Analysts list hazards, causes, consequences, and candidate mitigations, and assign a coarse risk ranking.

**Example**: PHA row for an autonomous mobile robot (AMR) in a warehouse.

| Hazard | Cause | Consequence | Severity | Likelihood | Initial mitigation |
| --- | --- | --- | --- | --- | --- |
| Collision with pedestrian | Person not detected by camera in glare | Injury | Critical | Occasional | Add lidar redundancy; speed limit near aisles |
| Load drop | Gripper slip on unseen surface | Injury or damage | Marginal | Probable | Force sensing; conservative acceleration |

#### HAZOP (Hazard and Operability Study)

HAZOP systematically applies **guide words** (No, More, Less, As well as, Part of, Reverse, Other than, Early, Late) to each design intent or data flow to discover deviations. It adapts well to robotic and ML pipelines by treating each interface (camera frame, detection list, planned trajectory, motor command) as a "node."

**Example**: applying guide words to the interface "object detector to motion planner".

| Guide word | Deviation | Possible cause | Consequence | Mitigation |
| --- | --- | --- | --- | --- |
| No | No detections delivered | Inference process crashed | Planner assumes free space | Heartbeat watchdog; fail to safe stop |
| Late | Detections delayed 300 ms | GPU contention | Stale obstacle positions | Timestamp checks; latency budget enforcement |
| Less | Lower confidence than normal | Low light, lens contamination | Missed obstacles | Confidence-aware speed reduction |
| Other than | Wrong class label | Distribution shift | Incorrect behavior policy | Class-agnostic obstacle fallback |

#### What-If and Checklist Analysis

What-If analysis poses free-form questions ("What if the camera is blinded by sunlight?"). Checklists encode organizational experience and standards clauses. Both are fast and inexpensive but depend heavily on assessor experience and can miss novel, interaction-driven hazards.

### Inductive Reliability Methodologies

#### FMEA and FMECA (Failure Mode and Effects Analysis)

FMEA is a bottom-up method: for each component or function, enumerate failure modes, their local and system-level effects, and their causes. The classic prioritization metric is the **Risk Priority Number**:

$$RPN = S \times O \times D$$

where $S$ is severity, $O$ is occurrence, and $D$ is detection difficulty, each typically scored 1 to 10. FMECA adds a criticality analysis with quantitative failure rates.

[Inference] RPN has known weaknesses: it multiplies ordinal scales (which is mathematically questionable), and different $(S, O, D)$ combinations can produce identical RPNs with very different real-world importance. Modern practice (e.g., the AIAG-VDA FMEA handbook) moves to an **Action Priority** table that ranks by severity first rather than a raw product.

**Example**: FMEA rows for a vision-guided bin-picking cell.

| Function | Failure mode | Effect | S | O | D | RPN | Action |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Pose estimation | Pose error > 5 mm | Failed grasp, jam | 6 | 5 | 4 | 120 | Add hand-eye recalibration check |
| Depth sensing | Reflective part yields holes | Missed object | 4 | 6 | 5 | 120 | Multi-exposure fusion; validity mask |
| Gripper | Vacuum leak | Part drop over operator zone | 8 | 3 | 3 | 72 | Pressure monitoring; exclusion zone |

A short sketch computing and ranking RPNs:

```python
from dataclasses import dataclass

@dataclass
class FailureMode:
    name: str
    severity: int      # 1-10
    occurrence: int    # 1-10
    detection: int     # 1-10 (10 = hardest to detect)

    @property
    def rpn(self) -> int:
        return self.severity * self.occurrence * self.detection

modes = [
    FailureMode("Pose error > 5 mm", 6, 5, 4),
    FailureMode("Depth holes on reflective part", 4, 6, 5),
    FailureMode("Vacuum leak", 8, 3, 3),
]

# Rank primarily by severity, then RPN, reflecting Action Priority thinking
for m in sorted(modes, key=lambda m: (m.severity, m.rpn), reverse=True):
    print(f"{m.name:35s} S={m.severity} RPN={m.rpn}")
```

**Output**:



```
Vacuum leak                         S=8 RPN=72
Pose error > 5 mm                   S=6 RPN=120
Depth holes on reflective part      S=4 RPN=120
```

Note how severity-first ordering promotes the vacuum leak above higher-RPN items.

### Deductive and Quantitative Methodologies

#### Fault Tree Analysis (FTA)

FTA is top-down: start from an undesired top event (e.g., "robot strikes human at speed above limit") and decompose it using Boolean gates (AND, OR) into basic events. Given independent basic-event probabilities, gate probabilities follow:

$$P_{AND} = \prod_{i} P_i \qquad P_{OR} = 1 - \prod_{i}(1 - P_i)$$

**Example**: top event "undetected human in collision path".

```mermaid
flowchart TD
    T[Top event: human struck at unsafe speed] --> G1{AND}
    G1 --> E1[Human enters path]
    G1 --> G2{OR}
    G2 --> G3{AND}
    G2 --> E4[Safety controller fault]
    G3 --> E2[Camera misses human]
    G3 --> E3[Lidar misses human]
```

If $P(\text{camera miss}) = 10^{-2}$, $P(\text{lidar miss}) = 10^{-3}$ (assumed independent), and $P(\text{controller fault}) = 10^{-5}$ per demand, then:

$$P_{G3} = 10^{-2} \times 10^{-3} = 10^{-5}$$



$$P_{G2} = 1 - (1 - 10^{-5})(1 - 10^{-5}) \approx 2 \times 10^{-5}$$

The independence assumption is the crucial caveat. Camera and lidar misses may be **correlated** (common-cause failures such as heavy fog, dust, or an occluding object), which makes the true probability materially higher than the product suggests.

```python
import numpy as np

def p_and(ps): return float(np.prod(ps))
def p_or(ps):  return float(1 - np.prod([1 - p for p in ps]))

p_camera_miss, p_lidar_miss, p_ctrl_fault = 1e-2, 1e-3, 1e-5
g3 = p_and([p_camera_miss, p_lidar_miss])
g2 = p_or([g3, p_ctrl_fault])
print(f"G3 (both sensors miss): {g3:.2e}")
print(f"G2 (perception or controller path): {g2:.2e}")
```

**Output**:



```
G3 (both sensors miss): 1.00e-05
G2 (perception or controller path): 2.00e-05
```

#### Event Tree Analysis (ETA)

ETA is forward-looking: start from an initiating event and branch on the success or failure of each protective barrier, yielding outcome sequences and their frequencies. It complements FTA by modeling *consequence spread*. For example, initiating event "camera occlusion" branches on whether the fallback lidar engages, whether the speed monitor triggers, and whether the emergency stop succeeds.

#### Bow-Tie Analysis

A bow-tie places a hazardous event in the center, fault-tree-like threats and preventive barriers on the left, and event-tree-like consequences and mitigative barriers on the right. It communicates barrier coverage to non-specialists and highlights **barrier degradation factors** (e.g., "lens contamination degrades the vision barrier").

#### Markov and Stochastic Reliability Models

For systems with repair, degradation, or mode switching, continuous-time Markov chains model state transitions with rates $\lambda$ (failure) and $\mu$ (repair). Steady-state availability of a simple two-state (up/down) component is:

$$A = \frac{\mu}{\lambda + \mu}$$

Standard reliability metrics used alongside include $MTBF$, $MTTR$, and the exponential reliability function $R(t) = e^{-\lambda t}$.

### System-Theoretic Methodologies

#### STPA (System-Theoretic Process Analysis)

Developed by Nancy Leveson on the STAMP accident model, STPA treats accidents as arising from **inadequate control** and unsafe interactions among components, not merely from component failure. This makes it particularly suitable for software-intensive and learning-enabled robotic systems, where hazards can occur with *no component failing*.

STPA steps:

1. Define purpose of analysis: losses, system-level hazards, and safety constraints.
2. Model the hierarchical **control structure** (controllers, control actions, feedback, process models).
3. Identify **Unsafe Control Actions (UCAs)** using four types: not provided, provided (causing hazard), provided too early/late/out of order, stopped too soon or applied too long.
4. Identify **loss scenarios** explaining why each UCA could occur (flawed process model, faulty feedback, sensor blind spots, model misperception).

**Example**: UCA table for a mobile manipulator's motion controller.

| Control action | Not provided | Provided unsafely | Wrong timing | Stopped too soon / too long |
| --- | --- | --- | --- | --- |
| Stop arm | Human within 0.5 m, no stop issued | n/a | Stop issued after contact | Stop released before human clears zone |

A perception-driven loss scenario: the controller's **process model** believes the zone is empty because the detector reported no persons (a false negative on a person in unusual clothing or posture), so "stop arm" is never provided.

### Standards-Driven Methodologies

#### ISO 12100 and ISO 10218 / ISO/TS 15066 (Industrial and Collaborative Robots)

ISO 12100 defines the general risk assessment and reduction process. ISO 10218-1/-2 specify robot and robot-system safety requirements, and ISO/TS 15066 provides guidance for collaborative operation, including four collaborative modes: safety-rated monitored stop, hand guiding, speed and separation monitoring (SSM), and power and force limiting (PFL). PFL relies on biomechanical body-region pain/injury thresholds to bound permissible contact force and pressure.

Speed and separation monitoring uses a protective separation distance $S_p$ that must exceed the following (simplified form of the ISO/TS 15066 model):

$$S_p = S_h + S_r + S_s + C + Z_d + Z_r$$

where $S_h$ is the distance the human travels during reaction and stopping time, $S_r$ the robot's travel during reaction time, $S_s$ the robot's stopping distance, $C$ an intrusion distance, and $Z_d$, $Z_r$ the position uncertainties of the human detection and the robot. This is where perception uncertainty enters risk assessment directly: larger detection error $Z_d$ forces a larger separation, lowering productivity.

```python
def protective_separation(v_h, v_r, t_react, t_stop_robot, s_stop,
                          c_intrusion, z_d, z_r):
    """Simplified SSM protective separation distance in meters."""
    s_h = v_h * (t_react + t_stop_robot)   # human motion until robot stops
    s_r = v_r * t_react                    # robot motion during reaction
    return s_h + s_r + s_stop + c_intrusion + z_d + z_r

sp = protective_separation(v_h=1.6, v_r=0.8, t_react=0.1,
                           t_stop_robot=0.3, s_stop=0.15,
                           c_intrusion=0.10, z_d=0.10, z_r=0.02)
print(f"Protective separation distance: {sp:.2f} m")
```

**Output**:



```
Protective separation distance: 1.09 m
```

#### ISO 13849-1 and IEC 62061 / IEC 61508 (Functional Safety)

These assign required integrity to safety functions.

- **ISO 13849-1** uses **Performance Levels (PL a to e)**, derived from a risk graph over severity (S1/S2), frequency of exposure (F1/F2), and possibility of avoidance (P1/P2), verified by architecture category, MTTF$_d$, diagnostic coverage (DC), and common cause failure measures.
- **IEC 62061 / IEC 61508** use **Safety Integrity Levels (SIL 1 to 4)**, tied to target probability of dangerous failure per hour (PFH) for high-demand/continuous mode. Approximate PFH bands: SIL 1 in $[10^{-6}, 10^{-5})$, SIL 2 in $[10^{-7}, 10^{-6})$, SIL 3 in $[10^{-8}, 10^{-7})$, SIL 4 in $[10^{-9}, 10^{-8})$.

#### ISO 26262 (Automotive) and ISO 21448 SOTIF

ISO 26262 handles malfunction-related hazards using Hazard Analysis and Risk Assessment (HARA) with **ASIL A to D** derived from severity (S), exposure (E), and controllability (C). ISO 21448 (SOTIF) addresses hazards arising from *functional insufficiencies and reasonably foreseeable misuse with no fault present*, which is the category where perception limitations fall. SOTIF partitions scenario space into four regions: known safe, known unsafe, unknown unsafe, and unknown safe, with the goal of shrinking the two "unsafe" regions through verification and validation.

```mermaid
flowchart LR
    A[Area 1: Known safe] 
    B[Area 2: Known unsafe]
    C[Area 3: Unknown unsafe]
    D[Area 4: Unknown safe]
    B -->|Mitigate: design changes, fallback| A
    C -->|Discover: testing, field data, simulation| B
    C -->|Approach: reduce residual area 3| D
```

#### UL 4600 and Safety Case Approaches

UL 4600 (for autonomous products) is goal-based rather than prescriptive: the developer builds a **safety case**, a structured argument, supported by evidence, that the system is acceptably safe. Argument notations include **GSN (Goal Structuring Notation)** and **CAE (Claims-Arguments-Evidence)**. The structure is: top claim, decomposition into sub-claims via strategies, and evidence leaves (test results, analyses, field data). Assurance-case practice also tracks **defeaters** (doubts) and confidence in each argument step.

### AI and Machine Learning-Specific Risk Assessment

Learning-enabled perception breaks assumptions behind classical methods: failure rates are not derived from physical wear, behavior is data-dependent, and specification is implicit in training data.

#### Sources of ML Risk

- **Dataset and specification gaps**: unrepresentative operational data, label noise, missing rare classes (e.g., people using wheelchairs).
- **Distribution shift and out-of-distribution (OOD) inputs**: lighting, weather, sensor aging, new environments.
- **Uncalibrated confidence**: high softmax score does not imply correctness.
- **Adversarial and physical perturbations**: adversarial patches, sensor spoofing.
- **Temporal and compounding effects**: perception errors propagating into planning and control.
- **Emergent system-level failure**: correct component behavior producing an unsafe combination.

#### Operational Design Domain (ODD) Definition

An ODD specifies the conditions under which the system is designed to operate (environment, speeds, lighting, object types, infrastructure). Risk assessment is only meaningful *relative to* an explicit ODD, and runtime monitors should detect ODD exit and trigger a minimal-risk condition.

#### Quantifying Perception Risk

Rather than a single accuracy figure, safety-relevant metrics focus on **false negative rate on critical classes within critical ranges**. Given recall $r$ for the "person" class in a range band and $N$ independent exposure frames per hour with tracking fusion effects ignored, the per-hour miss expectation is approximately $N(1 - r)$, though [Inference] frame-level errors are strongly correlated in time, so this naive estimate typically understates the true probability of a *sustained* miss.

```python
import numpy as np

def wilson_upper(k_fail, n, z=1.96):
    """Upper Wilson bound on failure probability given k failures in n trials."""
    if n == 0:
        return 1.0
    p = k_fail / n
    denom = 1 + z**2 / n
    center = p + z**2 / (2 * n)
    margin = z * np.sqrt(p * (1 - p) / n + z**2 / (4 * n**2))
    return (center + margin) / denom

# 3 missed persons in 12,000 labeled critical-range test instances
ub = wilson_upper(3, 12000)
print(f"Point estimate: {3/12000:.2e}, 95% upper bound: {ub:.2e}")
```

**Output** (approximate):



```
Point estimate: 2.50e-04, 95% upper bound: 7.30e-04
```

Using a confidence *upper bound* rather than a point estimate is the safe practice when feeding perception error rates into a fault tree.

#### Runtime Safety Mechanisms Informed by Risk Analysis

- **Redundant, diverse sensing** with common-cause analysis.
- **Uncertainty estimation and OOD detection** (ensembles, MC dropout, energy-based scores), used to reduce speed or stop when confidence is low.
- **Safety monitors / supervisors** implemented as simple, verifiable logic independent of the ML stack (a "safety cage" or Simplex architecture).
- **Graceful degradation** to a minimal-risk condition (controlled stop, safe pose).

```mermaid
flowchart LR
    S[Sensors] --> P[ML perception]
    S --> R[Redundant classical detector]
    P --> M{Safety monitor: agreement, confidence, ODD check}
    R --> M
    M -- pass --> PL[Planner]
    M -- fail --> F[Fallback: reduce speed or protective stop]
    PL --> C[Controller]
    F --> C
```

#### Emerging Guidance for AI Risk

Relevant references include ISO/IEC TR 5469 (functional safety and AI systems), ISO/IEC 23894 (AI risk management), the NIST AI Risk Management Framework (Govern, Map, Measure, Manage), and, in the EU, the AI Act's risk-tier approach combined with machinery regulation. [Unverified] Exact clause numbers, applicability timelines, and harmonized-standard status change over time, so verify the current published versions for a given jurisdiction before relying on them for compliance.

### Simulation-Based and Statistical Risk Assessment

- **Scenario-based testing**: parameterize scenarios (speed, human trajectory, lighting) and sweep them in simulation; use **importance sampling** or **adaptive stress testing** to concentrate on rare failure regions.
- **Monte Carlo risk estimation**: sample uncertain inputs (sensor noise, component failures) to estimate the distribution of harm outcomes.
- **Fault injection**: deliberately inject sensor dropouts, delayed frames, corrupted messages, and actuator faults (software-implemented or hardware-in-the-loop) to validate detection and reaction.

```python
import numpy as np

rng = np.random.default_rng(42)
N = 200_000

# Uncertain inputs (illustrative distributions)
human_speed = rng.normal(1.4, 0.3, N).clip(0.2, 2.5)     # m/s
detect_range = rng.normal(4.0, 0.8, N).clip(0.5, None)   # m, detection distance
latency = rng.gamma(shape=4.0, scale=0.05, size=N)       # s, perception+reaction
robot_v = 1.0                                            # m/s
decel = 2.0                                              # m/s^2

stop_dist = robot_v * latency + robot_v**2 / (2 * decel)
closing_gap = detect_range - human_speed * latency
collision = stop_dist > closing_gap

print(f"Estimated collision probability per encounter: {collision.mean():.4f}")
```

The output depends on the assumed distributions, which is the point: Monte Carlo results are only as trustworthy as the input models, and [Inference] tail probabilities require very large sample counts or variance-reduction techniques to estimate stably.

### Choosing and Combining Methodologies

| Lifecycle stage | Typical method | Purpose |
| --- | --- | --- |
| Concept | PHA, What-If | Early hazard discovery |
| Architecture | HAZOP, STPA, FTA | Interaction and control-flaw analysis; probability targets |
| Detailed design | FMEA/FMECA, Markov models | Component failure effects and reliability |
| ML component development | ODD definition, dataset analysis, OOD and calibration tests | Address functional insufficiency |
| Verification | Fault injection, scenario simulation, HIL | Validate mitigations |
| Certification | Safety case (GSN), standards compliance | Argue and evidence acceptable risk |
| Operation | Field monitoring, incident analysis | Update assumptions, drive re-assessment |

No single method is sufficient. A common effective combination for a learning-enabled collaborative robot is: PHA to seed hazards, STPA to find unsafe control interactions (including perception faults), FTA and FMEA to quantify and prioritize hardware/software failures, SOTIF-style scenario analysis for perception insufficiencies, and a GSN safety case to unify the evidence.

### Risk Acceptance Criteria

Acceptability is decided against defined criteria, commonly framed by **ALARP** (As Low As Reasonably Practicable): risk is divided into an unacceptable region, a tolerable-if-ALARP region where cost-benefit judgment applies, and a broadly acceptable region. Alternative frameworks include **GAMAB** (Globalement Au Moins Aussi Bon), **MEM** (Minimum Endogenous Mortality), and quantitative societal-risk (F-N) curves. [Unverified] Specific numeric thresholds are set by regulators, standards, or the organization and vary by industry and jurisdiction.

### Common Pitfalls

- Treating a high offline test accuracy as evidence of safety without ODD-aware, critical-class analysis.
- Assuming independence between redundant sensors or channels without a common-cause analysis.
- Over-reliance on RPN ordering and ordinal-scale arithmetic.
- Assessing once at design time and never updating after field data, software updates, or model retraining. Each retrained model or ODD change can invalidate earlier risk arguments.
- Using "information for use" (warnings, training) as the primary mitigation.
- Ignoring **human factors**: misuse, complacency, automation surprise, and workarounds when safety measures hurt productivity.
- Failing to trace hazards to requirements, tests, and evidence (loss of traceability).

**Key Points**

- Risk assessment is iterative and lifecycle-wide, not a one-time gate.
- Combine inductive (FMEA, ETA), deductive (FTA), and system-theoretic (STPA) methods to cover component failures *and* unsafe interactions.
- ML perception introduces functional insufficiencies best handled with ODD definition, uncertainty-aware monitoring, diverse redundancy, and scenario-based validation (SOTIF-style thinking).
- Quantitative estimates must carry confidence bounds and explicit assumptions, especially independence.
- A safety case ties hazards, mitigations, and evidence into a defensible argument.

**Conclusion**

Effective risk assessment for robotic AI systems blends established safety engineering (hazard identification, FMEA, FTA, functional-safety integrity levels) with methods tailored to learning-enabled components (STPA, SOTIF, ODD-bounded validation, runtime monitoring). The methodology chosen matters less than the discipline of making assumptions explicit, quantifying uncertainty honestly, mitigating in priority order, and continuously re-assessing as the system and its environment evolve. Behavior of specific systems and the applicability of specific standards may vary by domain, configuration, and jurisdiction.

**Next Steps**

- Safety case construction with GSN
- STPA-driven requirements derivation for perception pipelines
- Uncertainty estimation and OOD detection for safety monitors
- Fault injection frameworks and hardware-in-the-loop validation
- Scenario-based testing and adaptive stress testing
- Operational Design Domain specification and runtime ODD monitoring
- Functional safety certification workflows (ISO 13849, IEC 61508, ISO 26262)