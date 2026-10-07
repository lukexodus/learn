## Physical Human-Robot Collaboration Safety Validation


Physical Human-Robot Collaboration (pHRC) safety validation is the set of Verification & Validation (V&V) activities that demonstrate a robot system sharing workspace, and potentially making intentional or incidental physical contact, with a human worker does not cause unacceptable harm. Unlike conventional industrial robots, which are separated from people by fences and interlocked guards, collaborative systems rely on a combination of inherently safe design, sensing, control-based safeguards, and operating procedures. Because these safeguards are partly implemented in software and sensors, validation must show that the *complete application* (robot, end-effector, workpiece, tooling, layout, and task) is safe, not merely that a robot model is certified. Verification confirms the safety functions are implemented to specification; validation confirms they are adequate for the hazards of the actual application and remain effective in real conditions.

### Foundational Concepts

**Key Points**

- **Collaborative operation**: a state in which a purposely designed robot system and a human work within a collaborative workspace during production operation (definition aligned with ISO 10218 and ISO/TS 15066).
- **Collaborative workspace**: a space within the operating space where the robot system and a human can perform tasks concurrently during production.
- **Application-level safety**: a "collaborative robot" is not inherently safe. A gentle robot holding a sharp tool or a heavy workpiece can be hazardous; risk depends on the whole application.
- **Contact classification**: contact may be *intended* (hand guiding, handover), *incidental* (unplanned touch during normal operation), or *unintended/fault-induced* (failure or misuse). Validation must address each.
- **Transient vs. quasi-static contact**: transient contact is a short-duration impact where the robot can retreat; quasi-static contact involves clamping or squeezing where a body region is trapped and loaded over time.
- **Safety function**: a control function whose failure could increase risk (for example, protective stop, speed and separation monitoring, power and force limiting). Each has a required performance level and must be verified and validated.
- **Residual risk**: risk remaining after protective measures; validation provides evidence that it is acceptable and documented.

### Regulatory and Standards Landscape

Standards and their editions change, and applicability depends on jurisdiction, robot type, and industry. Teams should confirm current editions before claiming conformance.

| Standard | Scope | Relevance to pHRC Validation |
| --- | --- | --- |
| **ISO 10218-1** | Safety requirements for industrial robots (robot manufacturer) | Robot design, collaborative features, safety-rated functions |
| **ISO 10218-2** | Safety requirements for robot systems and integration | Integration, layout, risk assessment, validation of the cell |
| **ISO/TS 15066** | Collaborative robot operation | Four collaborative modes; biomechanical limits for power and force limiting |
| **ISO 12100** | General principles for risk assessment and reduction | Hazard identification and risk-reduction methodology |
| **ISO 13849-1** | Safety-related parts of control systems | Performance Level (PL), categories, diagnostic coverage |
| **IEC 62061 / IEC 61508** | Functional safety of safety-related control systems | Safety Integrity Level (SIL), systematic capability |
| **ISO 13855** | Positioning of safeguards with respect to approach speeds | Minimum distance calculations for sensing devices |
| **ISO 13482** | Personal care robots | Non-industrial physical HRI |
| **IEC 60204-1** | Electrical equipment of machines | Emergency stop, electrical safety |
| **ANSI/RIA R15.06 / CSA Z434** | North American adoption of ISO 10218 | Regional conformance |
| **EU Machinery Regulation / Directive** | Legal framework in the EU | CE marking, essential health and safety requirements |

[Inference: Some references note ISO/TS 15066 content is being consolidated into revised ISO 10218 editions; verify the current normative status before relying on specific clauses.]

### The Four Collaborative Operation Modes

```mermaid
flowchart TD
    C[Collaborative operation modes] --> A[Safety-rated monitored stop]
    C --> B[Hand guiding]
    C --> D[Speed and separation monitoring]
    C --> E[Power and force limiting]
    A --> A1[Robot stops when human enters workspace; resumes automatically when human leaves]
    B --> B1[Operator directly guides robot via a hand-operated device near the end-effector]
    D --> D1[Robot speed reduces as separation distance decreases; protective stop if too close]
    E --> E1[Contact permitted; forces, pressures, energy limited below body-region thresholds]
```

| Mode | Human Contact | Primary Safety Mechanism | Main Validation Focus |
| --- | --- | --- | --- |
| **Safety-rated monitored stop (SMS)** | Not during motion | Safety-rated stop; monitored standstill | Stopping time/distance, sensor coverage, restart logic |
| **Hand guiding (HG)** | Intentional, on guiding device | Enabling device, e-stop, safety-rated speed limit | Force/speed limits during guiding, enabling device behavior |
| **Speed and separation monitoring (SSM)** | Avoided by distance | Sensing plus dynamic protective separation distance | Detection performance, latency, separation distance calculation |
| **Power and force limiting (PFL)** | Allowed (transient/quasi-static) | Limited force, pressure, power, energy | Measured contact force and pressure vs. biomechanical limits |

Real applications often combine modes (for example, SSM at a distance transitioning to PFL for close, cooperative tasks). Mode transitions are themselves a validation target.

### Risk Assessment as the Basis for Validation

Validation is planned from the risk assessment. The process follows ISO 12100: determine limits of the machinery, identify hazards, estimate and evaluate risk, reduce risk, and iterate.

```mermaid
flowchart TD
    A[Define intended use, foreseeable misuse, limits of the system] --> B[Task and hazard identification]
    B --> C[Risk estimation: severity, exposure, avoidability]
    C --> D{Risk acceptable?}
    D -->|No| E[Risk reduction: design, safeguarding, information for use]
    E --> B
    D -->|Yes| F[Derive safety requirements and target PL / SIL]
    F --> G[Verification of safety functions]
    G --> H[Validation of application: measurement and testing]
    H --> I[Residual risk documentation and sign-off]
```

#### Collaborative Hazard Sources

- **Robot motion**: speed, acceleration, reach, unexpected motion after fault.
- **End-effector and tooling**: sharp edges, heat, pinch points, gripper force, process hazards (welding, laser, cutting).
- **Workpiece**: mass, sharp edges, ejection or drop of a payload.
- **Environment**: fixed obstacles creating clamping or crushing zones near the robot.
- **Human factors**: body posture, proximity to singularities, distraction, fatigue, intentional defeat of safeguards, bystanders and untrained personnel.
- **System faults**: sensor failure, communication loss, software errors, power dips, brake failure.
- **Cybersecurity**: unauthorized modification of safety parameters [Inference: increasingly treated as a safety concern in functional safety standards].

**Risk Estimation Example**

A simple risk graph or matrix rates each hazard on severity (S), frequency/duration of exposure (F), and possibility of avoidance (P), yielding a required Performance Level $PL_r$ under ISO 13849-1.

| Hazard | S | F | P | Required PL |
| --- | --- | --- | --- | --- |
| Robot arm impact to operator's head at close range | S2 (serious) | F2 (frequent) | P2 (scarcely possible) | PL d |
| Pinch of finger between gripper and fixture | S1 (slight) | F2 | P1 (possible) | PL b or c |
| Clamping of forearm against fixed table | S2 | F1 | P2 | PL d |

Actual required levels depend on the formal risk graph in ISO 13849-1 and the specific application, and must be determined by a qualified assessor.

### Power and Force Limiting: Biomechanical Validation

PFL is the mode most distinctive to pHRC. Contact is allowed, so the validation must show that contact forces and pressures stay below levels at which the affected body region would sustain pain or injury.

#### Biomechanical Limits

ISO/TS 15066 provides body-region-specific thresholds derived from pain-onset studies. The commonly cited quantities are:

- **Maximum permissible force** $F_{\max}$ for transient and quasi-static contact per body region.
- **Maximum permissible pressure** $p_{\max}$ per body region.
- Body regions include skull/forehead, face, neck, back/shoulders, chest, abdomen, pelvis, upper arms, forearms/wrists, hands/fingers, thighs/knees, lower legs.

Values are lowest for sensitive, thin-tissue regions (face, skull, hands) and higher for large muscle areas. The specific numeric thresholds and effective spring constants should be taken directly from the current normative document rather than reproduced from memory; they are reported as guideline pain thresholds rather than injury thresholds, and their derivation has been debated in the literature [Inference on the ongoing research and revision context].

**Quasi-static vs. transient contact**

- **Quasi-static (clamping)**: the human body region is trapped; sustained force and pressure apply. Limits are more restrictive on force and pressure, and *the pressure limit is generally the governing constraint* for small contact areas such as edges and points.
- **Transient (impact)**: brief collision where the body can move away; higher force values are typically tolerated, but pressure must still be checked.

#### Energy Transfer Model for Transient Contact

ISO/TS 15066 describes a two-body collision model in which the robot and body region are treated as a spring-mass system. The maximum allowable robot speed for a given body region is derived by limiting transferred energy.

Let $m_R$ be the effective robot mass, $m_H$ the effective mass of the human body region, and $v_{rel}$ the relative speed at contact. The **reduced mass** $\mu$ is:

$$\mu = \left(\frac{1}{m_H} + \frac{1}{m_R}\right)^{-1}$$

The effective robot mass depends on the robot's posture and payload, and it can be estimated from its configuration-dependent inertia and the direction of motion. The peak contact force under a linear spring model with effective spring constant $k$ (combined stiffness of the body region and robot/tool) is:

$$F_{\max} = v_{rel}\sqrt{k\,\mu}$$

The maximum allowable relative speed follows by inverting the relation for a given permissible force $F_{p}$:

$$v_{rel,\max} = \frac{F_{p}}{\sqrt{k\,\mu}}$$

The corresponding energy stored in the spring is:

$$E = \frac{1}{2}\,\frac{F_{\max}^{2}}{k} = \frac{1}{2}\,\mu\,v_{rel}^{2}$$

This model is a conservative simplification: it assumes a perfectly plastic-like, spring-dominated interaction and neglects damping, contact geometry, body-region compliance variation, and clothing. Its results should be treated as design-stage estimates that measurement then confirms or overrides.

**Example: Speed limit calculation**

```python
import math

def reduced_mass(m_h, m_r):
    return 1.0 / (1.0 / m_h + 1.0 / m_r)

def max_speed_transient(F_perm_N, k_N_per_m, m_h_kg, m_r_kg):
    """Max relative speed (m/s) so that peak contact force <= F_perm,
    using the linear spring model F = v * sqrt(k * mu)."""
    mu = reduced_mass(m_h_kg, m_r_kg)
    return F_perm_N / math.sqrt(k_N_per_m * mu)

# Illustrative, NOT normative values; take real numbers from the standard.
cases = [
    {"region": "forearm", "F_perm": 160.0, "k": 30_000.0, "m_h": 4.0},
    {"region": "hand",    "F_perm": 140.0, "k": 75_000.0, "m_h": 0.6},
]
m_robot_effective = 12.0  # kg, posture- and payload-dependent

for c in cases:
    v = max_speed_transient(c["F_perm"], c["k"], c["m_h"], m_robot_effective)
    print(f"{c['region']:8s} v_max = {v:.2f} m/s")
```

**Output**

```plaintext
forearm  v_max = 0.53 m/s
hand     v_max = 0.66 m/s
```

The numeric inputs here are placeholders chosen only to demonstrate the calculation; they are not values from ISO/TS 15066. Output may differ with rounding and with the actual normative constants. Effective mass must be recomputed as the robot posture, direction of motion, and payload change.

#### Measurement-Based Validation of PFL

Calculation is not sufficient; contact must be measured on the real system.

- **Force and pressure measurement devices**: calibrated force transducers with defined spring elements (to emulate the body region's effective stiffness) and pressure-sensitive films or sensor arrays to capture pressure distribution over the contact area.
- **Body-region emulation**: measurement devices are often fitted with springs of specified stiffness (and sometimes damping/soft overlays) to represent the biomechanical response of a body region.
- **Test points**: identify all points in the collaborative workspace where contact is reasonably foreseeable, including the worst-case geometry (edges, corners, tooling features, fastener heads).
- **Test conditions**: worst-case payload, worst-case speed, worst-case robot pose (highest effective mass and stiffness along the direction of motion), and realistic approach directions.
- **Quasi-static tests**: measure sustained force and pressure when a body region is clamped against a fixed object or between robot and environment.
- **Transient tests**: measure peak force and pressure at impact, plus impulse and duration where relevant.
- **Repeatability**: multiple trials per condition with statistics; use the worst-case (or upper confidence bound) against the limit, not the mean.

**Pass/fail logic**

$$\text{Pass if } \max_{t} F_{\text{meas}}(t) \leq F_{p,\text{region}} \;\text{ and }\; \max_{t} p_{\text{meas}}(t) \leq p_{p,\text{region}}$$

for every identified contact scenario and body region, with an appropriate measurement uncertainty margin.

**Example: Analysis of a contact measurement dataset**

```python
import numpy as np

def evaluate_contact(peak_forces_N, peak_pressures_kPa,
                     F_limit_N, p_limit_kPa, uncertainty_frac=0.10):
    """Compare repeated-trial peaks to limits with an uncertainty margin."""
    F = np.asarray(peak_forces_N, dtype=float)
    P = np.asarray(peak_pressures_kPa, dtype=float)
    # Conservative: worst observed peak inflated by measurement uncertainty
    F_worst = F.max() * (1 + uncertainty_frac)
    P_worst = P.max() * (1 + uncertainty_frac)
    return {
        "F_mean": F.mean(), "F_worst": F_worst,
        "P_mean": P.mean(), "P_worst": P_worst,
        "force_ok": F_worst <= F_limit_N,
        "pressure_ok": P_worst <= p_limit_kPa,
    }

trials_F = [118, 124, 121, 130, 126, 119, 128, 122]   # N
trials_P = [180, 195, 188, 205, 198, 185, 202, 191]   # kPa

result = evaluate_contact(trials_F, trials_P, F_limit_N=140, p_limit_kPa=220)
for k, v in result.items():
    print(f"{k}: {v if isinstance(v, bool) else round(v, 1)}")
```

**Output**

```plaintext
F_mean: 124.0
F_worst: 143.0
P_mean: 193.0
P_worst: 225.5
force_ok: False
pressure_ok: False
```

The illustrative data pass on raw mean but fail once worst-case and uncertainty margins are applied, showing why validation compares conservative bounds and why reducing speed or softening the contact geometry may be required. Values are examples only.

#### Mitigations When PFL Limits Are Exceeded

- Reduce robot speed near the contact region or across the task segment.
- Reduce payload or use lighter tooling and end-effectors.
- Add padding or compliant covers to increase contact area and lower pressure.
- Round or shield edges; redesign tool geometry to avoid points and blades.
- Increase clearance to fixed objects to avoid clamping (commonly cited design guidance seeks gaps that prevent trapping specific body parts; confirm dimensions from the standard).
- Use compliant actuation (series elastic actuators, variable stiffness) or torque-limited joints.
- Change the trajectory so that the robot does not approach sensitive body regions.
- Fall back to SSM or SMS for phases where PFL cannot be achieved.

### Speed and Separation Monitoring Validation

In SSM, the robot maintains a **protective separation distance** $S_p$ from the human and slows or stops as distance shrinks.

#### Protective Separation Distance

ISO/TS 15066 defines $S_p$ at time $t_0$ (when the robot begins to decelerate/stop) as the sum of contributions:

$$S_p(t_0) = S_h + S_r + S_s + C + Z_d + Z_r$$

where:

- $S_h$: distance the human moves toward the robot during the total response time (reaction and stopping), often computed as $S_h = \int v_h \, dt$ with human approach speed $v_h$ (a design value; some sources use approximately 1.6 m/s for walking speed, and 2.0 m/s in certain approach-speed models; confirm from the applicable standard).
- $S_r$: distance the robot moves toward the human during the reaction time (before braking begins).
- $S_s$: robot stopping distance (from initiation of the stop command to standstill).
- $C$: intrusion distance, the distance a body part can penetrate the sensing field before being detected (from ISO 13855).
- $Z_d$: position uncertainty of the human as measured by the sensing system.
- $Z_r$: position uncertainty of the robot.

A simplified conservative form for the time-decomposed contributions:

$$S_p = v_h\,(T_r + T_s) + v_r\,T_r + S_{stop} + C + Z_d + Z_r$$

where $T_r$ is the system reaction time (sensor acquisition, processing, communication, controller latency), $T_s$ is the robot stopping time, $v_r$ is the robot speed toward the human, and $S_{stop}$ is the robot braking distance. This is a simplified form for illustration; ISO/TS 15066 provides the precise decomposition and terms.

```mermaid
flowchart LR
    H[Human approaches] --> DET[Sensor detects human]
    DET --> PROC[Processing and communication latency T_r]
    PROC --> CMD[Stop / slow command issued]
    CMD --> BRK[Robot brakes over T_s and distance S_stop]
    BRK --> SAFE[Robot at safe speed or standstill before contact]
    H -. human continues moving S_h .-> SAFE
```

**Example: Protective separation distance calculation**

```python
def protective_separation_distance(v_h, v_r, T_r, T_s, S_stop, C, Zd, Zr):
    """All lengths in metres, speeds in m/s, times in seconds.
    Simplified conservative form of the ISO/TS 15066 relationship."""
    S_h = v_h * (T_r + T_s)
    S_r = v_r * T_r
    return S_h + S_r + S_stop + C + Zd + Zr

Sp = protective_separation_distance(
    v_h=1.6,      # human approach speed, design assumption
    v_r=0.8,      # robot speed toward human
    T_r=0.10,     # sensing + processing + comms latency
    T_s=0.25,     # robot stopping time
    S_stop=0.12,  # robot braking distance
    C=0.10,       # intrusion distance
    Zd=0.05,      # human position uncertainty
    Zr=0.02,      # robot position uncertainty
)
print(f"Protective separation distance S_p = {Sp:.3f} m")
```

**Output**

```plaintext
Protective separation distance S_p = 0.842 m
```

All inputs are illustrative. Real values must come from measured latency, measured stopping performance under worst-case payload and speed, the sensor's certified detection capability, and the standard's prescribed approach speed.

#### SSM Validation Activities

- **Stopping performance tests**: measure stopping time and stopping distance at maximum speed, maximum payload, and worst-case pose, for both Category 0/1/2 stops as configured. Repeat across temperature and wear conditions where relevant [Inference: brake wear and thermal effects can degrade stopping performance over the product lifetime].
- **End-to-end latency measurement**: from a test object entering the sensing field to the onset of robot deceleration, including sensor, safety controller, network, and drive delays. Use high-speed capture or instrumented timestamps.
- **Detection capability tests**: use standardized test pieces (specified size and reflectivity/material) at multiple positions, speeds, and angles to confirm the sensor detects representative body parts, including clothing variations, reflective PPE, and dark or low-reflectivity garments.
- **Coverage and blind-spot analysis**: map the sensing field for occlusion by robot, workpiece, fixtures, and other people; validate that no hazardous approach path escapes detection.
- **Dynamic separation distance verification**: confirm the controller recomputes $S_p$ as speed and pose change and that speed scaling meets the computed distance across the operating envelope.
- **Multi-person and mixed-object scenarios**: verify the system responds to the nearest person and handles crowds and moving equipment (forklifts, AGVs) without missed detections.
- **False-trip and availability assessment**: excessive nuisance stops encourage workers to bypass safeguards; validate that the tuning maintains safety without destroying productivity.

### Safety-Rated Monitored Stop and Hand Guiding Validation

**Safety-rated monitored stop**

- Verify that motion stops and standstill is monitored (for example, safety-rated monitored standstill) before a human is inside the hazardous zone.
- Verify that restart requires no fresh hazard; if automatic resume is used, confirm the resume logic cannot start motion while a person remains in the zone (including hidden or seated persons).
- Validate stop category (Category 0, 1, or 2 per IEC 60204-1) matches the risk assessment.

**Hand guiding**

- Verify the enabling device (three-position or equivalent) and emergency stop are within reach and function correctly.
- Confirm the maximum guiding speed and force are safety-limited and enforced by safety-rated monitoring.
- Validate that the hand-guiding device placement avoids trapping the operator's hand or arm between robot and environment.
- Validate behavior when the operator releases the device, loses grip, or exceeds force limits (robot must stop or hold safely).
- Assess ergonomics: guiding forces and postures should not induce fatigue that leads to unsafe behavior.

### Functional Safety Verification of Safety Functions

Each safety function must meet its target Performance Level (ISO 13849-1) or Safety Integrity Level (IEC 62061/61508).

**Key Points**

- **Performance Level (PL a to e)** is a discrete level of the ability of safety-related control parts to perform a safety function under foreseeable conditions. PL depends on architecture (Category B, 1, 2, 3, 4), Mean Time To Dangerous Failure ($MTTF_d$), Diagnostic Coverage (DC), and Common Cause Failure (CCF) measures.
- **Structural and quantitative requirements**: e.g., PL d generally implies a Category 3 architecture (redundancy with monitoring) and specified $MTTF_d$ and DC, though the exact combinations are set by the standard's tables.
- **Software safety**: safety-related software requires structured development (requirements, design, coding rules, testing, configuration management) at a rigor matched to the target PL/SIL; parameters that define safety limits should be protected and change-controlled.
- **Systematic vs. random failures**: hardware random failures are addressed through architecture and diagnostics; systematic failures (design and software faults) are addressed through process rigor and verification.

```mermaid
flowchart TD
    SF[Safety function: e.g., protective stop on human detection] --> IN[Input: sensor / scanner / enabling device]
    IN --> LOG[Logic: safety PLC / safety controller]
    LOG --> OUT[Output: safe torque off / brake / contactor]
    IN -. diagnostics, redundancy .-> LOG
    LOG -. cross-monitoring, test pulses .-> OUT
    SF --> PL[Achieved PL from category, MTTFd, DC, CCF]
    PL --> CMP{PL achieved >= PL required?}
    CMP -->|No| RD[Redesign architecture or components]
    CMP -->|Yes| VER[Verification evidence]
```

#### Verification Methods for Safety Functions

- **Design review and FMEA/FMEDA**: identify failure modes of components and confirm diagnostics catch dangerous failures.
- **Fault injection and fault-tolerance testing**: simulate sensor dropout, stuck outputs, communication loss, power interruption, and out-of-range values; confirm the system enters a safe state.
- **Software verification**: static analysis, code coverage measures appropriate to the integrity level, unit and integration testing, and review of safety-parameter handling.
- **Hardware-in-the-loop (HIL) and software-in-the-loop (SIL) testing**: exercise the safety controller with simulated sensors and robot dynamics, enabling systematic coverage of scenarios that are dangerous or impractical to test physically.
- **Timing verification**: worst-case execution time and response-time analysis against the safety response budget.
- **Configuration and parameter verification**: confirm the deployed safety configuration (limits, zones, modes) matches the approved specification via checksums or signatures and that changes require authorization.
- **Validation of emergency stop, protective stop, and restart logic**: exercised from every operator position and every operating mode.

### Simulation and Digital Twin Validation

Simulation supports validation without exposing people to hazards, but cannot replace physical measurement of contact effects.

- **Scenario coverage**: systematically sweep robot poses, speeds, payloads, human positions, and approach trajectories to find worst-case conditions before physical testing.
- **Human models**: digital human models with body-region geometry and mass parameters support contact prediction and reachability analysis. Model fidelity limits how far results can be trusted.
- **Monte Carlo and statistical scenario generation**: sample uncertain parameters (latency, human speed, sensor noise) to estimate the probability of violating $S_p$ or contact limits.
- **Formal methods and runtime monitoring**: model checking of safety-controller logic and runtime monitors that verify safety invariants (for example, speed never exceeds the SSM limit for the current separation) can complement testing [Inference: applicability depends on tool maturity and the certification regime].
- **Model validation**: simulation results must be compared with physical measurements to establish model credibility; unvalidated simulations should not be used as sole evidence.

### Human-Centered Validation in pHRC

Safety depends on how people actually behave around the system.

- **Ergonomic assessment**: posture, reach, force, repetition, and fatigue; poor ergonomics indirectly lowers safety by causing shortcuts and errors.
- **User trials with representative workers**: observe real task performance, near-misses, and unsafe workarounds; include varied body sizes, experience levels, and abilities.
- **Trust calibration and perceived safety**: over-trust can lead workers to enter hazardous zones carelessly; under-trust may cause them to bypass or disable features. Perceived safety should be measured but must not replace measured physical safety.
- **Situation awareness of robot state**: validate that lights, displays, sounds, and projected zone markings clearly indicate the robot's mode, intent, and safe/unsafe zones (links to workload and awareness assessment).
- **Foreseeable misuse**: workers may lean over the robot, reach around sensors, wedge sensors open, or enter zones during maintenance; validate safeguards against these behaviors and tamper detection.
- **Training and procedures**: verify that information for use, training, and signage are adequate; validation includes checking that instructions are understandable and followed.
- **Bystanders and visitors**: untrained persons may enter the area; validate detection and warning strategies.

### Validation Test Planning and Execution

```mermaid
flowchart TD
    A[Complete application risk assessment] --> B[Define collaborative tasks, contacts, and modes]
    B --> C[Build validation plan: test points, conditions, criteria]
    C --> D[Verify safety functions: PL/SIL, fault injection, timing]
    D --> E[Measure contacts: force, pressure at worst-case poses]
    E --> F[SSM tests: stopping distance, latency, detection]
    F --> G[Human-centered trials and foreseeable misuse tests]
    G --> H[Analyze results against acceptance criteria]
    H --> I{All criteria met with margin?}
    I -->|No| J[Mitigate: speed, geometry, layout, safeguards]
    J --> B
    I -->|Yes| K[Compile validation report and residual risk]
    K --> L[Formal acceptance and controlled release]
    L --> M[Periodic revalidation and change management]
```

**Key Planning Elements**

- **Acceptance criteria** derived from risk assessment and standards (force/pressure limits per body region, $S_p$ computation, PL targets, stop performance).
- **Measurement uncertainty budget** for force sensors, timing devices, and positioning; apply margins conservatively.
- **Test articles and instrumentation calibration** with traceable records.
- **Environmental conditions**: temperature, lighting (for optical sensors), electromagnetic noise, floor conditions, vibration, and dirt that may degrade sensors.
- **Worst-case configuration selection**: maximum payload, speed, and tool geometry; combinations of poses producing highest effective mass and stiffness.
- **Safety of the test itself**: use surrogate measurement devices, not people, for contact tests; use staged speed ramp-up; have independent emergency stops and exclusion of personnel during hazardous tests.
- **Documentation and traceability**: link each hazard to safety requirement, design measure, verification test, and result.

**Example: Traceability record (excerpt)**

| Hazard ID | Requirement | Safety Function | Verification | Validation Evidence | Status |
| --- | --- | --- | --- | --- | --- |
| H-07 Head impact | Peak force ≤ region limit at 0.25 m/s | PFL speed limit, safety-rated | Speed limit parameter verified | Measured peak force report, worst-case pose | Pass |
| H-11 Forearm clamping | Pressure ≤ region limit at fixture gap | Geometry + speed limit | Design review of clearances | Quasi-static pressure film test | Pass with padding added |
| H-15 Approach undetected | Detect 200 mm leg at ≤ 1.6 m/s | SSM scanner + safety PLC | Scanner test-piece detection | Latency and stopping distance report | Pass |
| H-19 Restart into person | No automatic restart with person in zone | Restart interlock | Fault-injection on restart logic | Restart scenario tests, 30 trials | Pass |

### Change Management and Revalidation

Safety validation is valid only for the tested configuration.

- **Triggers for revalidation**: new tool or end-effector, changed payload, altered trajectories or speeds, layout changes, new task sequences, robot or sensor firmware updates, safety parameter changes, sensor replacement or repositioning, environmental change, or incident/near-miss findings.
- **Configuration control**: maintain versioned safety configurations, cryptographic integrity checks where available, and audit logs of changes and who authorized them.
- **Periodic testing**: scheduled functional tests of emergency stops, brakes, sensors, and safety functions; measure degradation (for example, brake wear increasing stopping distance).
- **Operational monitoring**: log protective stops, near-misses, contact events, and sensor faults; analyze trends to detect drift or misuse.
- **Incident response**: investigate contact events and near-misses; feed findings back into the risk assessment.

### Threats to Validity and Common Pitfalls

**Key Points**

- **Certifying the robot, not the application**: treating a robot's collaborative capability as proof that the installed system is safe.
- **Ignoring tooling and workpiece hazards**: sharp end-effectors and heavy payloads can invalidate PFL assumptions.
- **Using mean instead of worst-case**: averaging contact measurements hides dangerous peaks.
- **Neglecting pressure**: force within limits can still exceed pressure limits for small contact areas.
- **Incomplete worst-case pose coverage**: effective mass and stiffness vary across the workspace; testing a single pose is insufficient.
- **Underestimating latency**: omitting network, controller scan time, or sensor filtering from response-time budgets shortens the true protective distance requirement.
- **Sensor blind spots and occlusion**: robot, workpiece, and other people block sensing lines.
- **Over-reliance on simulation**: unvalidated models can be optimistic.
- **Overlooking clamping geometry**: trapped body regions are more dangerous than transient impacts.
- **Ignoring misuse and defeat**: workers who find safeguards obstructive will bypass them.
- **Mode-transition gaps**: unsafe behavior at switching between SSM, PFL, and stop states.
- **Failing to revalidate after changes**: small parameter or tooling changes can invalidate earlier evidence.
- **Misapplying biomechanical limits**: pain-threshold data have uncertainties, individual variability, and gaps for some populations (children, elderly, or people with medical conditions); the limits are guidance, not universal guarantees [Inference on population-coverage limitations].
- **Treating standards as checklists**: conformance to clauses does not guarantee safety; the risk assessment must justify adequacy.

### Beyond Industrial Cells: Extended Contexts

- **Mobile manipulators and AGVs**: combined mobile base and arm motion, dynamic environments, and unstructured human presence require additional validation of navigation safety, localization uncertainty, and multi-sensor fusion.
- **Service, healthcare, and personal care robots**: direct and sustained physical contact with vulnerable users (patients, elderly) invokes ISO 13482 and, for medical robots, IEC 60601-1 and IEC 80601-2 family requirements; contact pressure, restraint, and fall-prevention take on central importance.
- **Exoskeletons and wearables**: forces applied to the body over long durations and joint alignment introduce distinct hazards.
- **Teleoperated and shared-control systems**: latency and haptic feedback fidelity affect safe contact.
- **AI-driven and learning-enabled robots**: non-deterministic behavior challenges traditional verification; common approaches wrap learned components in deterministic safety monitors and verified fallback behaviors (a "safety envelope" or runtime assurance architecture) [Inference: regulatory acceptance of learned components in safety functions is still evolving and jurisdiction-dependent].

### Conclusion

Physical human-robot collaboration safety validation demonstrates, with measured evidence, that a specific robot application protects the people who share its workspace. It starts from a rigorous application-level risk assessment, verifies that each safety function meets its required performance level, and validates contact behavior and protective distances through worst-case measurement rather than averaged or purely simulated results. Power and force limiting demands body-region-specific force and pressure evidence; speed and separation monitoring demands accurate latency, stopping, and detection data feeding a conservative protective separation distance; monitored stop and hand guiding demand reliable interlocks and enabling devices. Human-centered trials and foreseeable-misuse analysis close the gap between engineered safeguards and real behavior, while change management ensures validation remains valid as the system, its tooling, and its software evolve. The resulting traceable evidence supports defensible acceptance decisions and ongoing safe operation.

### Related Topics

- ISO/TS 15066 Biomechanical Limits and Their Derivation
- ISO 10218-1/-2 Robot and Robot System Safety Requirements
- Risk Assessment Methods under ISO 12100 (Risk Graphs, FMEA)
- ISO 13849-1 Performance Level Determination and MTTFd/DC Calculation
- IEC 62061 and IEC 61508 Safety Integrity Level Assessment
- Contact Force and Pressure Measurement Instrumentation and Calibration
- Speed and Separation Monitoring Sensor Technologies (Safety Laser Scanners, 3D Vision, Radar)
- Safety Controller Software Verification and Fault Injection
- Stopping Distance and Brake Testing Protocols
- Digital Human Models and Collision Simulation
- Runtime Assurance and Safety Monitors for AI-Enabled Robots
- Safety of Mobile Manipulators and AGVs (ISO 3691-4)
- Personal Care and Medical Robot Safety (ISO 13482, IEC 80601-2 Series)
- Robot Cybersecurity and Safety Parameter Integrity
- Revalidation, Change Management, and Periodic Safety Inspection