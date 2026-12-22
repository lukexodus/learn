## Fault Types and Failure Modes


### Introduction and Scope

In a Cyber-Physical System (CPS), physical processes, embedded computation, sensing, actuation, and networks are tightly coupled. A defect in any layer can degrade the behaviour of all the others. Fault detection, diagnosis, and anomaly detection can only be designed once the *faults they must find* are described precisely: where they occur, how they evolve in time, how they alter signals, and what they cause at system level.

This reference covers:

- the vocabulary that separates **faults**, **errors**, **failures**, **failure modes**, **failure mechanisms**, and **failure effects**
- classification schemes for faults in CPS and Industry 4.0 systems
- mathematical fault models used in model-based and data-driven detection
- failure modes and mechanisms for mechanical, electrical, sensing, actuation, software, network, and cyber layers
- reliability and safety metrics tied to failure modes (Weibull, series/parallel structures, diagnostic coverage)
- structured analysis methods (FMEA/FMECA, fault tree analysis)
- fault injection with a runnable example

### Core Terminology

The definitions below follow common usage in fault-diagnosis literature, dependability engineering, and condition monitoring vocabulary (ISO 13372). Wording varies between standards, so check the specific standard being applied.

| Term | Meaning | Example |
| --- | --- | --- |
| **Fault** | An unpermitted deviation of at least one characteristic property of a system from its acceptable condition; the adjudged or hypothesized cause of an error | A cracked bearing race, a calibration offset, a software bug |
| **Error** | The part of the system state that deviates from the correct state and may lead to failure | Wrong speed estimate inside a controller |
| **Failure** | A permanent interruption of the system's ability to perform a required function under specified conditions | Conveyor cannot hold position |
| **Malfunction** | An intermittent irregularity in fulfilling a function | Occasional encoder dropout |
| **Disturbance** | An external input that is part of normal operation and not a fault | Load change, ambient temperature variation |
| **Failure mode** | The manner in which an item fails, as observed at the item's level | "Bearing seized", "valve stuck open", "output stuck at zero" |
| **Failure mechanism** | The physical, chemical, or logical process leading to the failure | Fatigue crack growth, corrosion, electromigration, memory leak |
| **Failure cause** | Circumstances during design, manufacture, or use that lead to the failure | Overload, contamination, inadequate lubrication, misconfiguration |
| **Failure effect** | The consequence of a failure mode at local, next-higher, and end-system level | Local: torque loss; system: line stoppage |
| **Symptom** | An observable change in a signal or feature caused by a fault | Rising envelope amplitude at a defect frequency |

#### The Fault–Error–Failure Chain

```mermaid
flowchart LR
    A["Root cause<br/>(design flaw, wear, human error, attack)"] --> B["Fault<br/>(dormant or active defect)"]
    B -->|"activation"| C["Error<br/>(incorrect internal state)"]
    C -->|"propagation"| D["Failure<br/>(service deviates from specification)"]
    D --> E["Fault as seen by the<br/>enclosing system or component"]
    E -.->|"recursion at next level"| C
```

A fault may stay dormant until a particular operating condition activates it. A failure of a lower-level component is a fault from the perspective of the system that contains it, so the chain repeats across component, subsystem, and system boundaries. This recursive structure is central to CPS, where a sensor failure becomes a fault of the controller and a controller failure becomes a fault of the process.

### Classification of Faults

```mermaid
flowchart TD
    R["Fault classification in CPS"]
    R --> L["By location"]
    R --> T["By time behaviour"]
    R --> M["By model form"]
    R --> O["By origin"]
    R --> S["By severity and safety effect"]
    L --> L1["Sensor"]
    L --> L2["Actuator"]
    L --> L3["Process / component"]
    L --> L4["Controller / software"]
    L --> L5["Communication"]
    L --> L6["Human / cyber"]
    T --> T1["Abrupt"]
    T --> T2["Incipient (drift)"]
    T --> T3["Intermittent"]
    T --> T4["Transient"]
    T --> T5["Permanent"]
    M --> M1["Additive"]
    M --> M2["Multiplicative"]
    O --> O1["Random hardware"]
    O --> O2["Systematic (design, software)"]
    O --> O3["Malicious (attack)"]
    S --> S1["Degradation"]
    S --> S2["Total loss of function"]
    S --> S3["Safe / dangerous, detected / undetected"]
```

#### Classification by Location in the CPS Loop

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 380" width="960" height="380" font-family="Arial, Helvetica, sans-serif">
<rect width="960" height="380" fill="#ffffff" />
<text x="480" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#0f172a">Fault Locations in a CPS Control Loop (svg_diagram)</text>
<rect x="60" y="90" width="150" height="70" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="135" y="120" text-anchor="middle" font-size="13" font-weight="bold" fill="#1e3a8a">Controller</text>
<text x="135" y="140" text-anchor="middle" font-size="11" fill="#1e293b">PLC / edge software</text>
<rect x="270" y="90" width="110" height="70" rx="8" fill="#ede9fe" stroke="#6d28d9" stroke-width="1.5" />
<text x="325" y="120" text-anchor="middle" font-size="13" font-weight="bold" fill="#4c1d95">Network</text>
<text x="325" y="140" text-anchor="middle" font-size="11" fill="#1e293b">command path</text>
<rect x="440" y="90" width="130" height="70" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="505" y="120" text-anchor="middle" font-size="13" font-weight="bold" fill="#1e3a8a">Actuator</text>
<text x="505" y="140" text-anchor="middle" font-size="11" fill="#1e293b">drive, valve, motor</text>
<rect x="630" y="90" width="150" height="70" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="705" y="120" text-anchor="middle" font-size="13" font-weight="bold" fill="#14532d">Process / Plant</text>
<text x="705" y="140" text-anchor="middle" font-size="11" fill="#1e293b">machine, components</text>
<rect x="630" y="240" width="150" height="70" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="705" y="270" text-anchor="middle" font-size="13" font-weight="bold" fill="#1e3a8a">Sensor</text>
<text x="705" y="290" text-anchor="middle" font-size="11" fill="#1e293b">transducer + ADC</text>
<rect x="440" y="240" width="130" height="70" rx="8" fill="#ede9fe" stroke="#6d28d9" stroke-width="1.5" />
<text x="505" y="270" text-anchor="middle" font-size="13" font-weight="bold" fill="#4c1d95">Network</text>
<text x="505" y="290" text-anchor="middle" font-size="11" fill="#1e293b">feedback path</text>
<line x1="210" y1="125" x2="268" y2="125" stroke="#334155" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="380" y1="125" x2="438" y2="125" stroke="#334155" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="570" y1="125" x2="628" y2="125" stroke="#334155" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="705" y1="160" x2="705" y2="238" stroke="#334155" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="628" y1="275" x2="572" y2="275" stroke="#334155" stroke-width="1.5" marker-end="url(#arr2)" />
<polyline points="438,275 135,275 135,162" fill="none" stroke="#334155" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="705" y1="52" x2="705" y2="88" stroke="#334155" stroke-width="1.5" marker-end="url(#arr2)" />
<text x="715" y="62" font-size="11" fill="#475569">Disturbance d(t)</text>
<circle cx="60" cy="90" r="13" fill="#fee2e2" stroke="#b91c1c" stroke-width="1.5" />
<text x="60" y="94" text-anchor="middle" font-size="11" font-weight="bold" fill="#7f1d1d">F1</text>
<circle cx="270" cy="90" r="13" fill="#fee2e2" stroke="#b91c1c" stroke-width="1.5" />
<text x="270" y="94" text-anchor="middle" font-size="11" font-weight="bold" fill="#7f1d1d">F2</text>
<circle cx="440" cy="90" r="13" fill="#fee2e2" stroke="#b91c1c" stroke-width="1.5" />
<text x="440" y="94" text-anchor="middle" font-size="11" font-weight="bold" fill="#7f1d1d">F3</text>
<circle cx="780" cy="90" r="13" fill="#fee2e2" stroke="#b91c1c" stroke-width="1.5" />
<text x="780" y="94" text-anchor="middle" font-size="11" font-weight="bold" fill="#7f1d1d">F4</text>
<circle cx="780" cy="240" r="13" fill="#fee2e2" stroke="#b91c1c" stroke-width="1.5" />
<text x="780" y="244" text-anchor="middle" font-size="11" font-weight="bold" fill="#7f1d1d">F5</text>
<circle cx="440" cy="240" r="13" fill="#fee2e2" stroke="#b91c1c" stroke-width="1.5" />
<text x="440" y="244" text-anchor="middle" font-size="11" font-weight="bold" fill="#7f1d1d">F6</text>

<text x="40" y="345" font-size="12" fill="`#1e293b`">F1 controller / software fault F2, F6 communication faults (delay, loss, corruption, attack) F3 actuator fault</text>

<text x="40" y="364" font-size="12" fill="`#1e293b`">F4 process / component fault F5 sensor fault</text>

</svg>

| Location | Representative faults | Typical consequence |
| --- | --- | --- |
| **Sensor** | Bias, drift, gain error, stuck output, spikes, increased noise, dropout, saturation, miscalibration, time-stamp errors | Wrong feedback; controller acts on false data |
| **Actuator** | Stuck, loss of effectiveness, backlash, saturation, leakage, sluggish response, partial or total loss | Commanded action not realized |
| **Process / component** | Bearing wear, gear tooth damage, fouling, leakage, blockage, insulation degradation, parameter change (friction, mass, resistance) | Changed plant dynamics, efficiency loss, damage |
| **Controller / software** | Logic errors, race conditions, task overruns, memory leaks, configuration errors, incorrect parameterization, firmware defects | Incorrect commands, timeouts, crashes |
| **Communication** | Packet loss, latency and jitter, reordering, corruption, clock desynchronization, bus-off, gateway failure | Stale or missing data, instability from delay |
| **Human** | Operator error, maintenance-induced faults, wrong setpoints, bypassed interlocks | Unsafe or off-spec operation |
| **Cyber** | False data injection, replay, spoofing, denial of service, malware | Deliberate corruption of measurements or commands |

#### Classification by Time Behaviour

| Profile | Description | Typical cause | Mathematical form ($H$ is the unit step) |
| --- | --- | --- | --- |
| **Abrupt (step)** | Sudden change, then constant | Broken wire, sudden bias | $f(t) = f_0\,H(t-t_0)$ |
| **Incipient (drift)** | Slow growth from onset | Wear, fouling, sensor aging | $f(t) = \alpha\,(t-t_0)\,H(t-t_0)$ |
| **Exponential growth** | Accelerating degradation | Crack propagation, bearing spall | $f(t) = f_0\left(e^{\gamma (t-t_0)}-1\right)H(t-t_0)$ |
| **Intermittent** | Appears and disappears repeatedly | Loose connector, thermal contact | $f(t) = f_0\,\sum_k \Pi\!\left(\frac{t-t_k}{\tau_k}\right)$ |
| **Transient** | Brief event that self-clears | EMI burst, single packet corruption | $f(t) = f_0\,\delta$-like pulse of short duration |
| **Permanent** | Persists until repaired | Component breakage | Step with no return |

Here $\Pi$ is a unit rectangular pulse. Abrupt faults are generally easier to detect quickly. Incipient faults are harder to detect early but offer more lead time for prognostics, while intermittent faults often defeat detectors that require persistence.

#### Classification by Model Form

In model-based diagnosis a fault is expressed as an additional input to a system model. A linear time-invariant system with fault vector $f(t)$ is commonly written

$$\dot{x}(t) = A x(t) + B u(t) + E_f f(t), \qquad y(t) = C x(t) + D u(t) + F_f f(t)$$

where $E_f$ and $F_f$ are fault distribution matrices describing how each fault enters the states and outputs.

- **Additive faults** appear as an extra signal: for a sensor, $y_m(t) = y(t) + f_s(t)$. They affect the mean of residuals.
- **Multiplicative faults** change a parameter of the model: $y_m(t) = (1+\Delta k)\,y(t)$ for gain error, or a change $\Delta A$ in the system matrix for a component fault. They change system dynamics and are only visible when the process is excited.

Common actuator and sensor fault models:

| Fault | Model |
| --- | --- |
| Sensor bias | $y_m = y + b$ |
| Sensor gain error | $y_m = (1+\Delta k)\,y$ |
| Sensor stuck | $y_m(t) = y(t_0)$ for $t \ge t_0$ |
| Sensor drift | $y_m = y + \alpha\,(t - t_0)$ |
| Actuator loss of effectiveness | $u_a = (1-\lambda)\,u_c, \quad 0 < \lambda \le 1$ |
| Actuator stuck | $u_a(t) = u_a(t_0)$ |
| Actuator additive offset | $u_a = u_c + f_a$ |

#### Classification by Origin and Nature

Dependability research distinguishes faults along several independent axes, among them:

- **Phase of creation**: development-time faults (design, implementation) versus operational faults.
- **System boundary**: internal faults versus external faults.
- **Dimension**: hardware faults versus software or information faults.
- **Objective**: non-malicious versus malicious (attack-related) faults.
- **Persistence**: permanent versus transient.

Functional-safety practice (IEC 61508 style) also splits **random hardware failures**, which follow statistical laws, from **systematic failures**, which are deterministic consequences of design, specification, or procedure errors and are only eliminated by changing the design or process. This distinction matters because statistical failure rates apply to the former but not the latter.

#### Classification by Severity and Safety Effect

Failures are often categorized as *safe* or *dangerous*, and as *detected* or *undetected* by diagnostics:

| Category | Symbol | Meaning |
| --- | --- | --- |
| Safe detected | $\lambda_{SD}$ | Failure that moves toward the safe state and is detected |
| Safe undetected | $\lambda_{SU}$ | Failure that moves toward the safe state and is not detected |
| Dangerous detected | $\lambda_{DD}$ | Failure that could prevent the safety function and is detected |
| Dangerous undetected | $\lambda_{DU}$ | Failure that could prevent the safety function and is not detected |

Two metrics derived from these rates are

$$DC = \frac{\lambda_{DD}}{\lambda_{DD}+\lambda_{DU}}, \qquad SFF = \frac{\lambda_{S} + \lambda_{DD}}{\lambda_{S} + \lambda_{D}}$$

where $\lambda_S = \lambda_{SD}+\lambda_{SU}$ and $\lambda_D = \lambda_{DD}+\lambda_{DU}$. $DC$ is the diagnostic coverage and $SFF$ is the safe failure fraction. They link directly to the quality of the fault detection function.

### Failure Modes by Domain

#### Mechanical Components

| Component | Failure modes | Typical mechanisms | Symptoms |
| --- | --- | --- | --- |
| Rolling bearing | Spall on inner/outer race, rolling element damage, cage failure, seizure | Rolling contact fatigue, lubrication failure, contamination, misalignment | Defect-frequency peaks, rising high-frequency energy, temperature rise |
| Gear | Pitting, tooth crack, tooth breakage, scuffing | Fatigue, overload, lubrication breakdown | Sidebands around mesh frequency, kurtosis increase |
| Shaft | Unbalance, bow, crack, misalignment | Fatigue, thermal distortion, assembly error | $1\times$ or $2\times$ running-speed components |
| Seal | Leakage, hardening, extrusion | Wear, chemical attack, thermal aging | Pressure loss, contamination |
| Belt / coupling | Slip, wear, fracture | Fatigue, misalignment | Speed ratio change, impulsive vibration |

#### Electrical and Electronic Components

| Component | Failure modes | Typical mechanisms | Symptoms |
| --- | --- | --- | --- |
| Motor winding | Turn-to-turn short, ground fault, open phase | Insulation aging, thermal stress, contamination | Current imbalance, negative-sequence current, insulation resistance drop |
| Rotor | Broken bars, eccentricity | Thermal and mechanical stress | Sidebands in current spectrum |
| Power semiconductor | Open or short circuit, parameter drift | Thermal cycling, bond-wire lift-off, solder fatigue | Increased on-state voltage, thermal resistance rise |
| Capacitor | Capacitance loss, ESR increase, short | Electrolyte evaporation, voltage stress | Ripple increase, temperature rise |
| Connector / cable | Open circuit, intermittent contact, short | Fretting, fatigue, corrosion | Intermittent signal loss |
| Integrated circuit | Latch-up, stuck-at, bit flips | ESD, radiation, electromigration | Data corruption, resets |

#### Sensors

| Failure mode | Description | Signature |
| --- | --- | --- |
| Bias / offset | Constant shift | Constant residual offset |
| Drift | Slowly growing error | Ramp in residual |
| Gain / scale error | Proportional error | Residual proportional to signal |
| Stuck-at | Output frozen | Near-zero variance of the signal |
| Spike / outlier | Isolated large values | Single-sample residual excursions |
| Increased noise | Higher variance | Residual variance growth |
| Dropout | Missing or NaN values | Timeouts, invalid flags |
| Saturation | Output clipped at limit | Flat tops at range limit |
| Time-stamp error | Wrong or jittering timestamps | Cross-channel misalignment |

#### Actuators and Fluid Power

Typical modes include stuck valve, sluggish response, internal leakage, cavitation, loss of torque, backlash growth, contamination-induced sticking, and incorrect position feedback. In pneumatic and hydraulic systems, leakage and pressure loss are among the most frequent failure modes.

#### Software and Control

Software faults are *systematic*: given the same inputs and state, they recur. Common failure modes include:

- logic and boundary errors
- race conditions and deadlocks
- task overruns that violate real-time deadlines
- numerical overflow and unit mismatches
- resource exhaustion and memory leaks (software aging)
- configuration and parameter errors
- version incompatibility between firmware, protocols, and models

Some software faults only appear under rare timing or load conditions and may not reproduce on demand.

#### Communication and Networks

Typical failure modes are packet loss, latency growth, jitter, reordering, duplication, corruption, loss of clock synchronization, bus-off conditions, topology changes, and gateway or switch failure. In feedback control, additional delay $\tau$ reduces phase margin and can destabilize a loop even though no data is corrupted.

#### Cyber-Induced Faults

Attacks produce fault-like effects but are *intelligent*: they are chosen to avoid detection.

| Attack | Fault-like effect |
| --- | --- |
| False data injection | Additive sensor or command fault, possibly shaped to stay inside residual thresholds |
| Replay | Previously valid data re-sent, so statistics look normal while the data is stale |
| Denial of service | Dropout or delay |
| Spoofing | Wrong source or identity |
| Parameter or firmware tampering | Systematic fault |

The key difference from random faults is that an attacker may use knowledge of the model to craft a *stealthy* disturbance. Detection methods that assume random, independent faults can therefore be bypassed.

#### Data-Driven and AI Components

Machine-learning components in CPS have their own failure modes: covariate shift and concept drift, sensor changes that invalidate training data, label errors, out-of-distribution inputs, and sensitivity to adversarial perturbations. These degrade the quality of the diagnosis itself, so the diagnostic function should be monitored too.

### Failure Mechanisms and Reliability Models

#### Common Physical Mechanisms

| Mechanism | Domain | Driver |
| --- | --- | --- |
| Fatigue | Mechanical, solder joints | Cyclic stress |
| Wear (abrasive, adhesive) | Mechanical | Sliding contact, contamination |
| Corrosion | Mechanical, electrical | Moisture, chemicals |
| Creep | Mechanical | Sustained load and temperature |
| Thermal degradation | Insulation, polymers, electronics | Elevated temperature |
| Electromigration | Semiconductors | Current density |
| Dielectric breakdown | Insulation | Electric field |
| Fretting | Connectors | Micro-motion |
| Cavitation erosion | Pumps, valves | Pressure drops |

#### Failure Rate Over Life and Weibull Model

Component failure rates classically follow a "bathtub" pattern: a decreasing rate during early life (infant mortality), a roughly constant rate during useful life, and an increasing rate during wear-out. The two-parameter Weibull distribution represents all three regimes through its shape parameter $\beta$:

$$R(t) = \exp\!\left[-\left(\frac{t}{\eta}\right)^{\beta}\right], \qquad h(t) = \frac{\beta}{\eta}\left(\frac{t}{\eta}\right)^{\beta-1}$$

where $R(t)$ is reliability (survival probability), $h(t)$ is the hazard rate, $\eta$ is the characteristic life, and $\beta$ is the shape parameter.

| Shape | Behaviour | Interpretation |
| --- | --- | --- |
| $\beta < 1$ | Decreasing hazard | Infant mortality, manufacturing or installation defects |
| $\beta = 1$ | Constant hazard (exponential) | Random failures |
| $\beta > 1$ | Increasing hazard | Wear-out and fatigue |

The mean time to failure is $MTTF = \eta\,\Gamma(1 + 1/\beta)$.

**Worked example:** A pump bearing has $\beta = 2.5$ and $\eta = 8000$ h.

$$R(5000) = \exp\!\left[-(0.625)^{2.5}\right] \approx \exp(-0.3088) \approx 0.734$$



$$h(5000) = \frac{2.5}{8000}(0.625)^{1.5} \approx 1.54\times 10^{-4}\ \text{h}^{-1}$$



$$MTTF = 8000\,\Gamma(1.4) \approx 8000 \times 0.8873 \approx 7098\ \text{h}$$

The hazard rate rises with age, so condition monitoring is better justified for this wear-out bearing than for a constant-hazard component.

#### System Structures

For independent components:

$$R_{series} = \prod_{i=1}^{n} R_i, \qquad R_{parallel} = 1 - \prod_{i=1}^{n}\left(1 - R_i\right)$$

Examples: series components with $R = 0.95, 0.98, 0.90$ give $R_{series} = 0.838$. Two redundant parallel channels with $R = 0.90$ each give $R_{parallel} = 0.99$. Redundancy helps only against independent failures; **common-cause failures** (shared power supply, shared software, shared environment) can defeat it.

Steady-state availability is

$$A = \frac{MTBF}{MTBF + MTTR}$$

where $MTBF$ is mean time between failures and $MTTR$ is mean time to repair. Fast fault detection and diagnosis reduces $MTTR$ and so raises availability.

### Structured Analysis of Failure Modes

#### FMEA and FMECA

Failure Mode and Effects Analysis (IEC 60812 describes the general method) systematically lists each item, its failure modes, causes, effects, and existing detection controls. The Criticality Analysis extension (FMECA, as in MIL-STD-1629A style analysis) adds quantitative criticality.

**Procedure:**

1. Define system boundaries and functions.
2. List components or functions.
3. Identify failure modes for each.
4. Identify causes and mechanisms.
5. Determine local, next-level, and end effects.
6. Identify detection methods and existing controls.
7. Score severity, occurrence, and detection, and prioritize.
8. Define actions and re-evaluate.

The classical Risk Priority Number is

$$RPN = S \times O \times D$$

where $S$ is severity, $O$ is occurrence, and $D$ is detectability (higher means harder to detect), each commonly scored 1–10. Some current industry handbooks have moved toward an "action priority" scheme instead of raw $RPN$, so confirm which scheme applies in your sector.

The quantitative FMECA failure-mode criticality number is

$$C_m = \beta\,\alpha\,\lambda_p\,t, \qquad C_r = \sum_m C_m$$

where $\beta$ is the conditional probability that the failure effect occurs given the failure mode, $\alpha$ is the fraction of the part's failures attributable to this mode, $\lambda_p$ is the part failure rate, $t$ is the operating time, and $C_r$ is the item criticality. For example, $\beta = 0.5$, $\alpha = 0.4$, $\lambda_p = 2\times10^{-5}\ \text{h}^{-1}$, $t = 8000\ \text{h}$ gives $C_m = 0.032$.

**Illustrative FMEA for a servo-driven pick-and-place axis** (scores are examples):

| Item | Failure mode | Cause / mechanism | System effect | $S$ | $O$ | $D$ | $RPN$ | Detection means |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Encoder | Signal loss | Cable fatigue | Position unknown, axis halts | 8 | 4 | 3 | 96 | Signal validity flags, tracking error |
| Motor bearing | Wear / spall | Fatigue, lubrication loss | Vibration, positioning error | 7 | 5 | 4 | 140 | Vibration envelope analysis |
| Servo drive | Overtemperature trip | Fan failure, dust | Axis stop | 9 | 3 | 3 | 81 | Heat-sink temperature trend |
| Pneumatic valve | Stuck spool | Contamination | Gripper does not actuate | 6 | 4 | 5 | 120 | Command-response timing |
| Fieldbus | Packet loss / jitter | EMI, loose connector | Missed setpoints | 6 | 5 | 4 | 120 | Cycle counter and CRC statistics |
| PLC task | Deadline overrun | CPU overload | Control instability | 8 | 3 | 6 | 144 | Watchdog, task-time monitoring |

#### Fault Tree Analysis

Fault tree analysis works top-down from an undesired top event to combinations of basic events. For independent events:

$$P_{AND} = \prod_i P_i, \qquad P_{OR} = 1 - \prod_i (1 - P_i)$$

FMEA is bottom-up (what happens if this component fails?). Fault trees are top-down (what combinations can cause this event?). Using both gives better coverage.

#### Standard Failure-Mode Vocabularies

Reliability data standards such as ISO 14224 (petroleum, petrochemical and natural gas industries) provide coded lists of failure modes so that data from different plants can be compared. Examples include codes for failure to start on demand, failure to stop on demand, external leakage, overheating, vibration, abnormal instrument reading, and spurious operation. [Unverified] Specific code abbreviations and their equipment-class applicability differ between editions, so consult the published standard before using them in a data schema.

### Fault Signatures and Detectability

Residual-based diagnosis compares measurements with expected behaviour:

$$r(t) = y(t) - \hat{y}(t)$$

where $\hat{y}$ comes from a model, a redundant sensor, a digital twin, or a learned predictor. Healthy operation gives $E[r] \approx 0$, and a fault is flagged when $|r|$ or a statistic of $r$ exceeds a threshold. In a linear framework, $r(s) = G_{rf}(s)\,f(s)$ for the fault-to-residual transfer function $G_{rf}$. A fault is **detectable** if $G_{rf}(s) \ne 0$ (it influences the residual), and two faults are **isolable** if their residual signatures can be distinguished.

| Fault | Typical signature | Suitable indicator |
| --- | --- | --- |
| Sensor bias / gain | Constant or signal-proportional residual offset | Residual mean, EWMA, CUSUM |
| Sensor drift | Residual ramp | CUSUM, trend test |
| Stuck sensor | Variance of signal near zero | Rolling variance of the signal or its first difference |
| Spike | Single-sample large residual | Instantaneous outlier test |
| Noise increase | Residual variance growth | Variance ratio, chi-square test |
| Dropout | Missing or invalid samples | Data-quality and timeout checks |
| Actuator loss of effectiveness | Gain mismatch between command and response | Parameter estimation, command-response ratio |
| Bearing outer-race defect | Peaks at defect frequency in the envelope spectrum | Envelope spectrum amplitude |
| Winding short | Current imbalance, negative-sequence current | Symmetrical components |
| Network congestion | Latency and jitter growth, retransmissions | Round-trip time and loss statistics |
| Software overrun | Task execution time near deadline | Watchdog, execution-time monitoring |
| Replay attack | Statistically normal but time-incoherent data | Challenge-response, watermarking [Inference: effectiveness depends on system and attacker model] |

**Important caveats:**

- Residuals also respond to disturbances, mode changes, and model errors, so thresholds must separate faults from normal variability.
- Multiplicative faults require system excitation to be visible.
- Multiple simultaneous faults can mask or mimic one another.
- Faults inside a closed feedback loop can be partially compensated by the controller, hiding the fault in the process variable while it shows up in the control effort.

### Fault Injection Example

Fault injection reproduces fault behaviour in simulation, hardware-in-the-loop setups, or test benches. It is used to validate detectors, estimate detection delay, and build labelled datasets when real faults are rare.

The Python sketch below simulates a temperature measurement with a model-based estimate. It injects seven sensor fault types at $t = 400$ s and applies four simple detectors: an EWMA level detector on the residual, an instantaneous outlier detector, a rolling variance-ratio detector on the first difference of the signal, and a missing-data detector. The thresholds are illustrative and untuned.

**Example**

```python
"""Sensor fault injection and simple residual-based detection (illustrative)."""
import numpy as np

N, T0, FS_HZ = 1200, 400, 1.0
SIG_S, SIG_M = 0.3, 0.2            # sensor noise std, model-prediction error std

def make_signals(seed=7):
    rng = np.random.default_rng(seed)
    t = np.arange(N) / FS_HZ
    x = 50 + 5 * np.sin(2 * np.pi * t / 900)        # true process variable
    y = x + rng.normal(0, SIG_S, N)                  # healthy measurement
    xhat = x + rng.normal(0, SIG_M, N)               # model / twin / redundant estimate
    return t, x, y, xhat, rng

def inject(kind, t, y, rng):
    y = y.copy(); k = np.arange(N) >= T0
    if kind == "bias":        y[k] += 2.0
    elif kind == "drift":     y[k] += 0.02 * (t[k] - T0)
    elif kind == "gain":      y[k] *= 0.95
    elif kind == "stuck":     y[k] = y[T0 - 1]
    elif kind == "spike":     y[T0] += 8.0
    elif kind == "noise":     y[k] += rng.normal(0, 4 * SIG_S, k.sum())
    elif kind == "dropout":   y[T0:T0 + 20] = np.nan
    return y

def detect(y, xhat):
    """Return {detector: first alarm index or None} using simple detectors."""
    r = y - xhat
    base = slice(0, 200)
    sr = np.nanstd(r[base]); dstd0 = np.nanstd(np.diff(y[base]))
    out = {}
    # (a) EWMA level detector on residual
    lam = 0.1; z = 0.0; lim = 4 * sr * np.sqrt(lam / (2 - lam)); first = None
    for i in range(N):
        if not np.isnan(r[i]): z = lam * r[i] + (1 - lam) * z
        if i >= 200 and abs(z) > lim and first is None: first = i
    out["EWMA-level"] = first
    # (b) instantaneous outlier detector
    idx = np.where((np.abs(r) > 5 * sr) & (np.arange(N) >= 200))[0]
    out["outlier"] = int(idx[0]) if len(idx) else None
    # (c) rolling-variance detector on first difference of y (catches stuck / noise)
    w = 30; first = None
    dy = np.diff(y, prepend=y[0])
    for i in range(200 + w, N):
        s = np.nanstd(dy[i - w + 1:i + 1])
        if s < 0.2 * dstd0 or s > 2.5 * dstd0: first = i; break
    out["var-ratio"] = first
    # (d) data-quality detector: missing samples
    nan_idx = np.where(np.isnan(y))[0]
    out["missing"] = int(nan_idx[0]) if len(nan_idx) else None
    return out

if __name__ == "__main__":
    print(f"{'fault':<8} {'earliest alarm':<28} {'delay [s]':>9}  all detectors")
    for kind in ["bias", "drift", "gain", "stuck", "spike", "noise", "dropout"]:
        t, x, y, xhat, rng = make_signals()
        yf = inject(kind, t, y, rng)
        res = detect(yf, xhat)
        hits = {k: v for k, v in res.items() if v is not None}
        if hits:
            k0 = min(hits, key=hits.get)
            print(f"{kind:<8} {k0:<28} {hits[k0]-T0:>9}  {hits}")
        else:
            print(f"{kind:<8} {'none':<28} {'-':>9}  {{}}")
    t, x, y, xhat, rng = make_signals()
    print("healthy  ", detect(y, xhat))
```

**Output**

The output below was produced by executing the script with Python 3 and NumPy. Exact values depend on the NumPy version and random seed.

```plaintext
fault    earliest alarm               delay [s]  all detectors
bias     outlier                              0  {'EWMA-level': 401, 'outlier': 400}
drift    EWMA-level                          18  {'EWMA-level': 418, 'outlier': 464}
gain     outlier                              0  {'EWMA-level': 401, 'outlier': 400}
stuck    EWMA-level                          20  {'EWMA-level': 420, 'outlier': 455, 'var-ratio': 428}
spike    EWMA-level                           0  {'EWMA-level': 400, 'outlier': 400, 'var-ratio': 400}
noise    outlier                             16  {'EWMA-level': 419, 'outlier': 416, 'var-ratio': 416}
dropout  missing                              0  {'missing': 400}
healthy   {'EWMA-level': None, 'outlier': None, 'var-ratio': None, 'missing': None}
```

**Interpretation:**

- Large additive and multiplicative errors (bias of 2.0, 5% gain loss) are caught immediately by the outlier test because they exceed the residual noise level by a wide margin. Smaller offsets would take longer or be missed.
- The drift fault is caught after about 18 s by the EWMA detector, well before the instantaneous outlier test (64 s), because the EWMA accumulates small consistent deviations.
- The stuck sensor was detected by the EWMA detector after 20 s only because the true signal keeps moving slowly and the residual grows. The variance-based check on the first difference fired at 28 s. On a process that holds a constant setpoint, a stuck sensor would produce almost no residual, which is why a variance check on the signal itself is needed.
- The noise-increase fault does not shift the mean, so the EWMA level detector fires late and the outlier and variance detectors carry the detection.
- No detector alarmed on the healthy signal, but this is one short run. Thresholds should be validated against longer healthy data and varied operating modes before deployment.

### Best Practices and Common Pitfalls

- **Separate faults from disturbances and mode changes.** Load steps, start-up, and recipe changes legitimately alter signals. Include operating mode in the residual generation or threshold logic.
- **Define fault models before choosing detectors.** The time profile (abrupt, incipient, intermittent) and form (additive, multiplicative) determine which statistics are effective.
- **Consider fault propagation.** In a feedback loop a sensor fault can look like a process fault, and a controller can mask an actuator fault. Use redundant or independent information sources where possible.
- **Plan for multiple and common-cause faults.** Single-fault assumptions are convenient but unrealistic. Shared power, clocks, networks, and software create dependent failures.
- **Treat systematic and random faults differently.** Statistical models apply to random hardware failures. Systematic faults need process controls, testing, and design diversity.
- **Treat attacks as intelligent faults.** If cyber threats are in scope, include adversarial scenarios in the fault library, not just random failures.
- **Maintain a fault library.** Record fault type, location, profile, signature, detection method, and confirmed outcomes, ideally using a standard failure-mode vocabulary.
- **Validate with injection and field data.** Simulated faults are repeatable but may not capture real fault physics, while field faults are rare and uncontrolled. Use both and be explicit about the gap.
- **Track diagnostic quality.** Monitor false alarm rate, missed detection rate, detection delay, and isolation accuracy, and re-evaluate after process or model changes.
- **Do not overstate certainty.** Detected anomalies are evidence of deviation, not proof of a specific fault. Report confidence and alternative hypotheses.

**Key Points**

- A *fault* is a cause or deviation, an *error* is incorrect internal state, and a *failure* is loss of required function. The chain recurs at every system boundary.
- A *failure mode* is the manner of failure, a *failure mechanism* is the physical or logical process behind it, and a *failure effect* is its consequence at local and system level.
- CPS faults are classified by location (sensor, actuator, process, controller, communication, human, cyber), time profile (abrupt, incipient, intermittent, transient, permanent), model form (additive, multiplicative), origin (random, systematic, malicious), and safety effect (safe or dangerous, detected or undetected).
- Mathematical fault models, such as $y_m = y + f_s$ or $u_a = (1-\lambda)u_c$, connect fault types to residual signatures and make detectability and isolability analysis possible.
- Weibull shape $\beta$ distinguishes infant mortality ($\beta<1$), random failure ($\beta=1$), and wear-out ($\beta>1$); only wear-out modes are strongly suited to condition-based and predictive strategies.
- FMEA/FMECA and fault tree analysis provide complementary bottom-up and top-down views of failure modes and drive monitoring priorities.
- Fault injection supports detector validation, but results depend on injected profiles, thresholds, and noise assumptions and should be confirmed with field data.

**Conclusion**

A precise vocabulary and taxonomy of faults and failure modes is the foundation of any fault detection, diagnosis, and anomaly detection design. It determines which signals to measure, which models and statistics are appropriate, how quickly a fault can be detected, and how much confidence to place in the diagnosis. In CPS and Industry 4.0 settings, where physical degradation, software behaviour, network effects, and adversarial actions interact, faults must be analysed across layers rather than component by component. Structured methods (FMEA, fault trees, reliability models) combined with systematic fault injection give a defensible basis for deciding what to detect and how.

**Related Topics**

- Model-based fault detection: observers, parity space, and residual generation
- Signal-based and statistical detection: CUSUM, EWMA, spectral and envelope analysis
- Data-driven anomaly detection: autoencoders, isolation forests, one-class methods
- Fault isolation and root cause analysis
- Fault-tolerant control and graceful degradation
- Functional safety (IEC 61508, ISO 13849) and diagnostic coverage
- Cybersecurity of CPS: false data injection and stealthy attack detection
- Reliability engineering: Weibull analysis, accelerated life testing, and degradation modelling
- Prognostics and remaining useful life estimation
- Fault injection frameworks and hardware-in-the-loop testing
- Digital twins for fault simulation and diagnosis
- Failure data standards and CMMS failure coding (for example ISO 14224)