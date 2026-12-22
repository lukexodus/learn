## Sensor Selection, Placement, and Redundancy


Sensor selection, placement, and redundancy form the design discipline that determines whether a Cyber-Physical System (CPS) can observe its physical process accurately, reliably, and safely. In Industry 4.0 environments, every downstream capability (closed-loop control, predictive maintenance, digital twins, and safety functions) is bounded by the quality of the measurements feeding it. Poor selection yields biased or noisy data, poor placement yields unrepresentative or blind measurements, and insufficient redundancy yields single points of failure.

### 1. Sensor Selection

Selection is a requirements-driven trade study. The goal is to map measurand characteristics, environment, and system constraints onto sensor technologies.

#### 1.1 Requirements Capture

Begin from the measurand and the decision the measurement supports.

- **Measurand**: physical quantity (temperature, pressure, displacement, vibration, flow, force, gas concentration, etc.)
- **Range and span**: minimum and maximum expected values, including abnormal excursions
- **Accuracy and uncertainty budget**: required total measurement uncertainty at the point of use
- **Dynamics**: required bandwidth or response time relative to process dynamics
- **Environment**: temperature, humidity, ingress, vibration, EMI, chemical exposure, hazardous-area classification
- **Interface and integration**: analog, digital, fieldbus, industrial Ethernet, wireless
- **Lifecycle**: expected life, calibration interval, maintainability, cost of ownership

#### 1.2 Static and Dynamic Performance Metrics

**Key Points**

| Metric | Definition | Selection Implication |
| --- | --- | --- |
| Range / Span | Interval of measurable values | Size so normal operation sits in the mid-to-upper portion of the range |
| Resolution | Smallest detectable change | Must be finer than the required control increment |
| Accuracy | Closeness to true value | Derived from the uncertainty budget |
| Precision / Repeatability | Agreement among repeated readings | Critical for closed-loop stability |
| Linearity | Deviation from a straight-line response | Affects need for linearization |
| Hysteresis | Output difference for rising vs. falling inputs | Important in mechanical and magnetic sensors |
| Sensitivity | $S = \Delta y / \Delta x$ | Trade-off against noise and range |
| Drift | Slow change of output at constant input | Determines calibration interval |
| Response time | Time to reach a given fraction of final value | Must be shorter than process time constants |
| Bandwidth | Frequency range with acceptable gain | See the Nyquist criterion below |

A first-order sensor with time constant $\tau$ responds to a step input as:

$$y(t) = y_\infty \left(1 - e^{-t/\tau}\right)$$

Its $-3\ \text{dB}$ bandwidth is:

$$f_c = \frac{1}{2\pi\tau}$$

As a rule of thumb, the sensor bandwidth should exceed the highest frequency of interest in the signal by a comfortable margin (commonly a factor of 3 to 10, [Inference]: the exact factor depends on the acceptable amplitude and phase error).

The sampling rate $f_s$ of the downstream acquisition system must satisfy the Nyquist–Shannon sampling criterion (a signal must be sampled at more than twice its highest frequency component to avoid aliasing):

$$f_s > 2 f_{max}$$

In practice, an anti-aliasing filter precedes the analog-to-digital converter (ADC), and $f_s$ is often set to 5 to 10 times $f_{max}$.

#### 1.3 Uncertainty Budget

Independent error sources are commonly combined by root-sum-square (RSS):

$$u_c = \sqrt{u_{sensor}^2 + u_{cond}^2 + u_{ADC}^2 + u_{install}^2 + u_{env}^2}$$

where the terms represent sensor, signal conditioning, ADC quantization, installation, and environmental (temperature, EMI) contributions. Systematic, correlated errors should be added linearly or handled through a covariance model rather than RSS.

ADC quantization step for an $N$-bit converter over full-scale range $V_{FS}$:

$$q = \frac{V_{FS}}{2^N}$$

The quantization noise standard deviation is approximately $q/\sqrt{12}$.

#### 1.4 Sensing Technology Comparison

| Measurand | Common Technologies | Strengths | Limitations |
| --- | --- | --- | --- |
| Temperature | Thermocouple, RTD (Pt100/Pt1000), thermistor, IR pyrometer | TC: wide range, fast; RTD: accurate, stable; IR: non-contact | TC: low signal, cold-junction compensation; RTD: self-heating; IR: emissivity dependence |
| Pressure | Piezoresistive, capacitive, piezoelectric, strain-gauge | Mature, wide ranges | Piezoelectric: dynamic only; temperature sensitivity |
| Position / Displacement | LVDT, potentiometer, optical encoder, magnetostrictive, laser triangulation | LVDT: robust, frictionless | Optical: contamination sensitive |
| Proximity / Presence | Inductive, capacitive, photoelectric, ultrasonic | Non-contact, low cost | Target material and surface dependence |
| Vibration | Piezoelectric accelerometer, MEMS accelerometer, velocity probe | MEMS: low cost, digital | MEMS: limited bandwidth and noise floor vs. piezoelectric |
| Flow | Coriolis, electromagnetic, ultrasonic, vortex, differential pressure | Coriolis: mass flow, high accuracy | Cost; fluid conductivity or clarity requirements |
| Force / Torque | Strain-gauge load cell, piezoelectric | High accuracy | Mounting sensitivity, creep |
| Vision / Range | Cameras, LiDAR, time-of-flight, radar | Rich data | Compute cost, lighting or weather sensitivity |
| Gas | Electrochemical, NDIR, catalytic bead, PID | Selective detection | Cross-sensitivity, poisoning, aging |

#### 1.5 Output Interface Selection

| Interface | Characteristics | Typical Use |
| --- | --- | --- |
| 4–20 mA analog | Noise-immune, live-zero enables wire-break detection | Legacy process instrumentation |
| 0–10 V analog | Simple, susceptible to noise and cable drop | Short runs, machine internals |
| HART | Digital overlay on 4–20 mA | Configuration and diagnostics |
| IO-Link | Point-to-point digital, parameterization, diagnostics | Smart sensors on factory floors |
| Modbus RTU/TCP | Simple, widely supported | Legacy and general integration |
| PROFINET / EtherNet/IP / EtherCAT | Deterministic industrial Ethernet | Real-time control |
| OPC UA | Semantic, platform-independent information model | IT/OT integration |
| Wireless (WirelessHART, ISA100.11a, LoRaWAN, BLE) | Reduced cabling, latency and reliability trade-offs | Retrofits, remote assets |

The 4–20 mA "live zero" allows a reading below approximately 3.6 mA to be interpreted as a fault (NAMUR NE43 defines diagnostic ranges; exact thresholds depend on the device and configuration).

#### 1.6 Smart Sensors and Industry 4.0 Attributes

Smart sensors integrate sensing, conditioning, digitization, and local processing. Desirable Industry 4.0 features include:

- Self-identification (electronic datasheet, e.g., IEEE 1451 TEDS, IO-Link IODD)
- Self-diagnostics (health status, out-of-range, wire-break)
- Local pre-processing (filtering, linearization, feature extraction)
- Standardized semantic output (OPC UA companion specifications)
- Time synchronization (IEEE 1588 PTP, TSN) for multi-sensor fusion
- Cybersecurity (secure boot, authenticated firmware, IEC 62443 alignment)

#### 1.7 Selection Decision Workflow

```mermaid
flowchart TD
    A[Define measurand and decision] --> B[Derive range, accuracy, bandwidth]
    B --> C[Characterize environment and hazards]
    C --> D[Shortlist sensing technologies]
    D --> E[Check interface and integration]
    E --> F[Compute uncertainty budget]
    F --> G{Meets requirements?}
    G -- No --> D
    G -- Yes --> H[Evaluate lifecycle cost and maintainability]
    H --> I[Select and prototype]
    I --> J[Validate in situ]
    J --> K{Validated?}
    K -- No --> D
    K -- Yes --> L[Release to design]
```

**Example: Selecting a Temperature Sensor for a Heat-Treatment Furnace Zone**

Requirements: range 200–900 °C, required uncertainty ±2 °C, response time under 2 s, harsh atmosphere, controller accepts thermocouple inputs.

- RTDs (Pt100) are accurate but typically limited to about 600 °C for standard industrial types, so they are excluded.
- A Type K thermocouple covers the range, is low cost, and is widely supported. Standard-limit Type K tolerance is commonly around ±2.2 °C or ±0.75% of reading (whichever is greater), so a special-limits grade or in-situ calibration may be needed to meet ±2 °C.
- A sheathed, grounded-junction probe provides faster response than an ungrounded one but is more exposed to ground-loop noise; an ungrounded junction is preferred with noisy environments if the slower response is acceptable.
- Cold-junction compensation and extension wire of matching type must be included in the uncertainty budget.

### 2. Sensor Placement

Placement determines whether the sensor measures the quantity that is actually relevant to the control or monitoring objective.

#### 2.1 Placement Principles

- **Representativeness**: the sensor location must reflect the state of interest (e.g., bulk fluid temperature, not pipe wall temperature).
- **Observability**: the set of sensor locations must allow the system's internal states to be inferred.
- **Minimal disturbance**: the sensor should not perturb the measurand (intrusive flow probes, thermal mass, self-heating).
- **Accessibility**: allow for calibration, replacement, and inspection.
- **Environmental isolation**: avoid heat sources, EMI sources, vibration transmission paths, and contamination.
- **Time-delay awareness**: transport lag between actuator and sensor impacts loop stability.

#### 2.2 Process Instrumentation Placement Guidelines

| Measurand | Placement Guidance |
| --- | --- |
| Temperature (pipe) | Insert the probe tip to the center third of the pipe flow; ensure sufficient immersion depth (commonly 10 or more sensor diameters, [Inference]: application dependent) to limit stem conduction error |
| Flow (differential pressure, vortex, ultrasonic) | Provide straight-run upstream and downstream pipe lengths (commonly specified in pipe diameters by the manufacturer) to obtain a developed flow profile |
| Pressure | Mount away from pulsation sources; use impulse lines or siphons (for steam) as appropriate; orient taps according to fluid phase |
| Level | Avoid inlet turbulence, agitators, and foam zones; consider stilling wells |
| Vibration | Mount rigidly, close to the bearing load zone, on a flat, clean surface; stud mounting gives the best high-frequency response compared to magnets or adhesive |
| Proximity / Position | Maintain specified sensing gap; avoid metal masses affecting inductive fields |
| Gas | Place according to gas density relative to air (lighter-than-air gases accumulate high, heavier-than-air low) and airflow patterns |

#### 2.3 Sensor Placement as an Optimization Problem

For distributed systems (structural health monitoring, thermal fields, wireless networks), placement is formulated as selecting a subset of $k$ locations from $n$ candidates to maximize information.

**Observability-based criterion.** For a linear time-invariant system:

$$\dot{x} = Ax + Bu, \quad y = Cx$$

the system is observable if the observability matrix has full rank:

$$\mathcal{O} = \begin{bmatrix} C \\ CA \\ CA^2 \\ \vdots \\ CA^{n-1} \end{bmatrix}, \quad \text{rank}(\mathcal{O}) = n$$

Sensor placement then selects the rows of $C$ to ensure full rank and, beyond that, a well-conditioned $\mathcal{O}$ (e.g., maximize its smallest singular value).

**Observability Gramian criterion.**

$$W_o = \int_0^T e^{A^T t} C^T C e^{At}\, dt$$

Common scalar metrics include maximizing $\log\det(W_o)$ (D-optimality), $\lambda_{min}(W_o)$ (E-optimality), or minimizing $\text{tr}(W_o^{-1})$ (A-optimality).

**Fisher information criterion (parameter estimation and structural identification).**

$$\mathbf{F} = \sum_{i \in S} \mathbf{J}_i^T \mathbf{R}_i^{-1} \mathbf{J}_i$$

where $\mathbf{J}_i$ is the sensitivity (Jacobian) of sensor $i$'s output with respect to the parameters and $\mathbf{R}_i$ is its noise covariance. Placement maximizes a scalar function of $\mathbf{F}$, subject to a budget:

$$\max_{S \subseteq \{1..n\},\ |S| = k} \log\det(\mathbf{F}(S))$$

Because $\log\det$ of the information matrix is submodular under common conditions, greedy selection provides a provable approximation guarantee ([Inference]: the guarantee holds under the standard submodularity assumptions, and should be checked for the specific formulation).

**Example: Greedy Placement (Python)**

```python
import numpy as np

def greedy_sensor_placement(J_candidates, R_inv, k, reg=1e-9):
    """
    J_candidates: list of (m_i x p) sensitivity matrices, one per candidate location
    R_inv:        list of (m_i x m_i) inverse noise covariance matrices
    k:            number of sensors to select
    Returns the selected candidate indices in selection order.
    """
    p = J_candidates[0].shape[1]
    F = reg * np.eye(p)              # regularization keeps F invertible early on
    selected, remaining = [], set(range(len(J_candidates)))

    for _ in range(k):
        best_idx, best_gain = None, -np.inf
        for i in remaining:
            F_new = F + J_candidates[i].T @ R_inv[i] @ J_candidates[i]
            sign, logdet = np.linalg.slogdet(F_new)
            if sign > 0 and logdet > best_gain:
                best_idx, best_gain = i, logdet
        selected.append(best_idx)
        remaining.remove(best_idx)
        F += J_candidates[best_idx].T @ R_inv[best_idx] @ J_candidates[best_idx]
    return selected
```

Behavior may vary with numerical conditioning; the regularization constant and candidate-set scaling should be tuned for the specific problem.

#### 2.4 Multi-Sensor Geometry and Coverage

- **Triangulation and trilateration** (indoor positioning, UWB, machine vision): the geometric dilution of precision (GDOP) quantifies how sensor geometry amplifies measurement noise. For a geometry matrix $\mathbf{H}$:

$$\text{GDOP} = \sqrt{\text{tr}\left[(\mathbf{H}^T\mathbf{H})^{-1}\right]}$$

Lower GDOP indicates better geometry; near-collinear anchor placement yields high GDOP.

- **Coverage planning** (cameras, LiDAR, safety scanners, wireless nodes): analyze fields of view, occlusion, resolution at range, and overlap needed for handover or fusion.
- **Wireless sensor networks**: placement balances coverage, connectivity, and energy, and must account for link budget, obstruction, and interference (Wi-Fi, Bluetooth, and industrial machinery).

#### 2.5 Installation Effects and Error Sources

| Effect | Description | Mitigation |
| --- | --- | --- |
| Thermal conduction (stem loss) | Heat conducted along the probe sheath to ambient | Adequate immersion depth, thermowell design |
| Thermowell lag | Added thermal mass slows response | Thin-wall or tapered well, thermal paste, smaller diameter |
| Radiation error | Probe exchanges heat with hot or cold surfaces | Radiation shields, aspirated probes |
| Ground loops | Multiple ground paths inject noise | Isolated signal conditioners, single-point shield grounding |
| EMI coupling | Inductive or capacitive noise from drives and power cables | Shielded twisted pair, cable segregation, ferrites |
| Mechanical resonance | Bracket resonance amplifies vibration readings | Rigid mounts, verify mounting resonance above measurement band |
| Cable effects | Lead resistance (RTD), capacitance, triboelectric noise | 3-/4-wire RTD, low-noise cable, strain relief |
| Fouling and contamination | Deposits change sensitivity | Cleaning schedules, self-cleaning designs, diagnostics |

**Example: RTD Lead-Wire Compensation**

A 2-wire Pt100 measurement adds lead resistance $R_L$ (both wires) directly to the reading. With a Pt100 sensitivity of approximately 0.385 Ω/°C near 0 °C, a total lead resistance of 1 Ω produces an error of roughly:

$$\Delta T \approx \frac{1\ \Omega}{0.385\ \Omega/^\circ\text{C}} \approx 2.6\ ^\circ\text{C}$$

A 3-wire configuration cancels lead resistance under the assumption of equal lead resistances, and a 4-wire (Kelvin) configuration removes it essentially entirely.

### 3. Sensor Redundancy

Redundancy provides fault tolerance and, when combined with diagnostics, supports functional safety and high availability. It should be applied where the consequence and probability of sensor failure justify the added cost and complexity.

#### 3.1 Types of Redundancy

| Type | Description | Example |
| --- | --- | --- |
| Hardware (physical) redundancy | Multiple identical sensors measure the same quantity | Triple pressure transmitters on a reactor |
| Diverse (dissimilar) redundancy | Sensors use different principles or vendors to defeat common-cause failures | Coriolis plus differential-pressure flow measurement |
| Analytical (virtual) redundancy | A model or estimator predicts the measurement from other signals | Observer-based residual generation |
| Temporal redundancy | Repeated measurement over time with consistency checks | Multi-sample voting, plausibility over time |
| Information redundancy | Error-detecting or correcting codes and protocol-level checks | CRC, safety protocols (PROFIsafe, CIP Safety, FSoE) |

#### 3.2 Voting Architectures

Notation follows $M$oo$N$ ("$M$ out of $N$"): the function is available or trips when $M$ of $N$ channels agree.

| Architecture | Fault Tolerance | Behavior |
| --- | --- | --- |
| 1oo1 | None | Any dangerous failure defeats the function |
| 1oo2 | Tolerates one dangerous failure | Favors safety (either channel can trigger); higher spurious trip rate |
| 2oo2 | Tolerates one safe failure without loss of availability | Favors availability against spurious trips; lower safety |
| 2oo3 | Tolerates one failure in either direction | Balance of safety and availability |
| 1oo2D | 1oo2 with diagnostics | Diagnostics detect failures and shift to safe voting |

Key point: 1oo2 improves the probability of detecting a dangerous condition but raises spurious trips, while 2oo2 does the opposite. 2oo3 (triple modular redundancy, TMR) is a common compromise for high-integrity and high-availability applications.

**Mid-value select (median) voting** for analog signals with three sensors:

$$\hat{y} = \text{median}(y_1, y_2, y_3)$$

The median rejects a single arbitrary faulty reading without needing to identify which sensor failed.

```mermaid
flowchart LR
    S1[Sensor A] --> V{2oo3 Voter}
    S2[Sensor B] --> V
    S3[Sensor C] --> V
    V --> O[Validated Output]
    V --> D[Deviation Diagnostics]
    D --> AL[Alarm / Maintenance Flag]
```

**Example: Median Voter with Deviation Alarm (Python)**

```python
import numpy as np

def vote_2oo3(readings, max_dev, stale_flags=None):
    """
    readings:   sequence of 3 analog values
    max_dev:    allowable deviation from the median before a channel is flagged
    stale_flags: optional sequence of 3 booleans (True = channel invalid/stale)
    Returns (validated_value, channel_status_list)
    """
    r = np.asarray(readings, dtype=float)
    valid = np.ones(3, dtype=bool)
    if stale_flags is not None:
        valid &= ~np.asarray(stale_flags, dtype=bool)
    valid &= np.isfinite(r)

    if valid.sum() == 3:
        med = float(np.median(r))
    elif valid.sum() == 2:
        med = float(np.mean(r[valid]))   # degrade to 1oo2-style averaging
    elif valid.sum() == 1:
        med = float(r[valid][0])         # last channel; raise a critical alarm upstream
    else:
        raise RuntimeError("No valid channels: transition to safe state")

    status = []
    for i in range(3):
        if not valid[i]:
            status.append("INVALID")
        elif abs(r[i] - med) > max_dev:
            status.append("DEVIATION")
        else:
            status.append("OK")
    return med, status
```

Degraded-mode behavior (2-channel averaging, single-channel operation) is a design decision that must be defined by the safety requirements of the specific application.

#### 3.3 Reliability and Availability Quantification

For a component with constant failure rate $\lambda$, reliability is:

$$R(t) = e^{-\lambda t}$$

For a parallel (1oo2, ideal, ignoring common cause) redundant pair of identical channels:

$$R_{1oo2}(t) = 1 - \left(1 - e^{-\lambda t}\right)^2 = 2e^{-\lambda t} - e^{-2\lambda t}$$

For 2oo3 with identical, independent channels:

$$R_{2oo3}(t) = 3e^{-2\lambda t} - 2e^{-3\lambda t}$$

Note that for long mission times, 2oo3 can have lower reliability than a single channel, since it requires two working channels. The crossover occurs at:

$$R_{single} = R_{2oo3} \Rightarrow e^{-\lambda t} = 0.5 \Rightarrow t = \frac{\ln 2}{\lambda}$$

Beyond this time, a single channel is more reliable than 2oo3 in the absence of repair. This reinforces the value of proof testing and repair in redundant systems.

**Common-cause failures** (CCF) are modeled with the beta-factor model, where a fraction $\beta$ of a channel's failures affects all redundant channels simultaneously:

$$\lambda_{DU,1oo2} \approx (1-\beta)^2 \lambda_{DU}^2 \frac{T_i^2}{3} + \beta\, \lambda_{DU}\frac{T_i}{2}$$

where $\lambda_{DU}$ is the dangerous undetected failure rate and $T_i$ is the proof test interval. This is a commonly used simplified form for the average probability of failure on demand ($PFD_{avg}$) of a 1oo2 group. Exact expressions differ by standard and approach (e.g., IEC 61508-6), so this should be treated as an approximation.

The single-channel average is:

$$PFD_{avg,1oo1} \approx \frac{\lambda_{DU} T_i}{2}$$

Typical values of $\beta$ range from about 1% to 10% (application and design dependent). Diversity, physical separation, and independent power/signal paths reduce $\beta$.

#### 3.4 Functional Safety Context

Sensor redundancy is often part of a Safety Instrumented Function (SIF) designed to a target Safety Integrity Level (SIL) under IEC 61508 (general) and IEC 61511 (process industry), or an equivalent Performance Level (PL) under ISO 13849-1 (machinery).

**Key Points**

| SIL | $PFD_{avg}$ (low-demand mode) |
| --- | --- |
| 1 | $10^{-2}$ to $<10^{-1}$ |
| 2 | $10^{-3}$ to $<10^{-2}$ |
| 3 | $10^{-4}$ to $<10^{-3}$ |
| 4 | $10^{-5}$ to $<10^{-4}$ |

Architectural constraints link the achievable SIL to the Hardware Fault Tolerance (HFT) and Safe Failure Fraction (SFF):

$$SFF = \frac{\lambda_S + \lambda_{DD}}{\lambda_S + \lambda_{D}}$$

where $\lambda_S$ is the safe failure rate, $\lambda_{DD}$ the dangerous detected rate, and $\lambda_D = \lambda_{DD} + \lambda_{DU}$ the total dangerous rate.

Certified sensors ("proven-in-use" or with IEC 61508 assessment and a safety manual) are typically required for SIL-rated functions. Specific requirements should be verified against the applicable standard edition.

#### 3.5 Analytical Redundancy and Fault Detection

Analytical redundancy uses a mathematical model to generate a residual, the difference between measured and predicted output:

$$r(t) = y(t) - \hat{y}(t)$$

Under fault-free conditions $r(t)$ is near zero (noise only). A fault is declared when the residual exceeds a threshold, often after statistical processing.

**Observer-based residual (Luenberger observer):**

$$\dot{\hat{x}} = A\hat{x} + Bu + L\left(y - C\hat{x}\right), \quad \hat{y} = C\hat{x}$$

with observer gain $L$ chosen so that $A - LC$ is stable.

**Kalman filter with innovation-based checking.** The innovation $\nu_k = y_k - C\hat{x}_{k|k-1}$ has covariance $S_k = C P_{k|k-1} C^T + R$. The normalized innovation squared (NIS) is:

$$\epsilon_k = \nu_k^T S_k^{-1} \nu_k$$

Under nominal conditions $\epsilon_k$ follows a chi-squared distribution with degrees of freedom equal to the measurement dimension, so a threshold at a chosen confidence level (e.g., 99%) can be used for outlier or fault gating.

**Example: Innovation Gating for a Scalar Sensor (Python)**

```python
import numpy as np
from scipy.stats import chi2

class ScalarKalman:
    def __init__(self, x0, P0, Q, R, gate_prob=0.99):
        self.x, self.P, self.Q, self.R = x0, P0, Q, R
        self.gate = chi2.ppf(gate_prob, df=1)

    def step(self, z):
        # Predict (random-walk model)
        x_pred = self.x
        P_pred = self.P + self.Q
        # Innovation
        nu = z - x_pred
        S = P_pred + self.R
        nis = nu * nu / S
        if nis > self.gate:
            self.x, self.P = x_pred, P_pred  # reject measurement, coast on model
            return self.x, False
        K = P_pred / S
        self.x = x_pred + K * nu
        self.P = (1 - K) * P_pred
        return self.x, True
```

Persistent rejection should escalate to a sensor-fault alarm, since a permanent process shift would also produce sustained gating and must be distinguished from a sensor fault.

#### 3.6 Multi-Sensor Fusion for Redundant Measurements

When redundant sensors have known noise variances $\sigma_i^2$ and independent errors, the minimum-variance unbiased estimate is the inverse-variance weighted mean:

$$\hat{y} = \frac{\sum_i y_i/\sigma_i^2}{\sum_i 1/\sigma_i^2}, \qquad \sigma_{\hat{y}}^2 = \left(\sum_i \frac{1}{\sigma_i^2}\right)^{-1}$$

For $N$ identical sensors with variance $\sigma^2$, the fused variance falls to $\sigma^2/N$. This improvement applies only to random, uncorrelated noise, not to systematic bias or common-mode error.

#### 3.7 Fault Modes and Diagnostics

| Fault Type | Symptom | Detection Method |
| --- | --- | --- |
| Stuck-at | Output frozen | Variance/rate-of-change check, dither injection |
| Offset / bias | Constant shift | Cross-comparison, model residual |
| Drift | Slowly growing error | Trend analysis, periodic calibration comparison |
| Gain error | Scaled response | Multi-point comparison across operating range |
| Noise increase | Elevated variance | Windowed variance monitoring |
| Open / short circuit | Out-of-range or rail value | Range check, live-zero, loop diagnostics |
| Intermittent | Dropouts, spikes | Persistence filtering, watchdog/timestamp checks |
| Communication loss | Stale data | Heartbeat, sequence counters, timeout monitoring |

**Plausibility check rules of thumb:**

- Range check: $y_{min} \le y \le y_{max}$
- Rate check: $\left|y_k - y_{k-1}\right| / \Delta t \le \dot{y}_{max}$ (based on physically possible dynamics)
- Cross-check: agreement with correlated variables (e.g., flow versus pump speed and differential pressure)

### 4. Integrated Design Practice

#### 4.1 Combining Selection, Placement, and Redundancy

Redundant sensors should not simply be co-located and identical. To limit common-cause failures:

- Separate physical mounting locations (with each still representative of the measurand)
- Use independent process connections (separate taps or nozzles)
- Use separate cable routes, junction boxes, and power supplies
- Consider diverse technologies or vendors for high-consequence measurements
- Allocate channels across independent I/O modules and controllers

Conversely, redundant sensors placed at different physical locations may legitimately read different values due to spatial gradients, so acceptance bands for cross-comparison must account for those differences.

#### 4.2 Calibration and Maintenance Strategy

- Establish initial calibration and periodic recalibration traceable to reference standards
- Define proof-test intervals (for safety functions) and methods, including partial-stroke or online tests where applicable
- Use redundant-channel comparison as an online drift check
- Record calibration history and sensor health in the asset management system (integrated with a CMMS or digital twin)
- Stagger replacement or calibration of redundant channels so they do not age in lockstep

#### 4.3 Cybersecurity Considerations

Sensors are attack surfaces. Redundant measurements also provide an integrity check against spoofing or false-data injection:

- Authenticate and integrity-protect sensor data links where supported (e.g., OPC UA security modes, secure IO-Link and wireless provisioning)
- Cross-validate independent sensors and model predictions to detect inconsistent data
- Segment sensor networks in line with IEC 62443 zone-and-conduit concepts
- Secure firmware update paths for smart sensors

Note that physically diverse sensors are harder for a single attack to compromise consistently than identical sensors sharing one data path, a diversity benefit that extends beyond fault tolerance.

#### 4.4 Design Checklist

| Stage | Question |
| --- | --- |
| Selection | Does the sensor's uncertainty budget meet the requirement in the actual environment? |
| Selection | Is bandwidth adequate and is anti-aliasing considered? |
| Selection | Does the interface support diagnostics and time synchronization? |
| Placement | Is the location representative and free of installation error sources? |
| Placement | Are observability and coverage sufficient for the estimator or controller? |
| Redundancy | Is the required architecture (1oo2, 2oo3) derived from a risk assessment? |
| Redundancy | Are common-cause paths (power, cabling, process tap, software) addressed? |
| Redundancy | Are fault detection and degraded-mode behavior defined? |
| Lifecycle | Are calibration, proof testing, and spares planned? |

**Example: Reactor Pressure Monitoring Case Study**

A reactor requires a high-pressure trip. The hazard analysis assigns a target of SIL 2.

1. **Selection**: choose IEC 61508-certified 4–20 mA HART pressure transmitters with a range placing the trip point at roughly 60–70% of span, with accuracy better than 0.1% of span.
2. **Placement**: install on separate process taps on the vessel head, above the liquid level, with independent impulse lines and no shared isolation valve.
3. **Redundancy**: use 2oo3 voting in a safety PLC, with three transmitters on independent analog input cards and independent power feeds.
4. **Diagnostics**: median voter with deviation alarm, live-zero wire-break detection, and HART device diagnostics monitored by the asset manager.
5. **Analytical cross-check**: compare pressure with a temperature-based saturation-pressure estimate for plausibility. [Inference]: usefulness depends on the process phase behavior and should be validated.
6. **Maintenance**: proof-test the transmitters at the interval established by the $PFD_{avg}$ calculation, and stagger calibration across the three channels.

### 5. Common Pitfalls

- Selecting on datasheet accuracy alone and ignoring installation and environmental error terms
- Identical, co-located redundant sensors sharing the same tap, cable, or power source (high $\beta$)
- Confusing precision with accuracy, so a repeatable but biased sensor passes acceptance testing
- Sampling without anti-aliasing filtering, so vibration or noise aliases into the control band
- Voting logic with no defined degraded mode or alarm for loss of redundancy, so failed channels go unnoticed until a second failure
- Averaging redundant readings and treating the fused variance as valid when the errors are correlated
- Neglecting transport delay and sensor lag in control-loop design
- Overlooking the cybersecurity and time-synchronization needs of networked smart sensors

### 6. Conclusion

Sensor selection, placement, and redundancy should be treated as a single coupled design problem. Selection sets the measurement capability, placement determines whether that capability reflects the true process state, and redundancy determines whether the measurement remains trustworthy under faults. Quantitative tools (uncertainty budgets, observability and information metrics, and reliability and PFD models) turn these decisions from heuristics into verifiable engineering.

**Related Topics**

- Signal Conditioning and Analog-to-Digital Conversion
- Sensor Calibration and Traceability
- Sensor Fusion and State Estimation (Kalman, Complementary, and Particle Filters)
- Fault Detection, Isolation, and Reconfiguration (FDIR)
- Functional Safety and Safety Instrumented Systems (IEC 61508 / IEC 61511)
- Time Synchronization for Sensor Networks (IEEE 1588 PTP, TSN)
- Smart Sensor Standards (IEEE 1451, IO-Link, OPC UA for Sensors)
- Wireless Sensor Networks in Industrial Environments
- Cybersecurity for Sensor Data Integrity (IEC 62443)
- Digital Twin-Based Virtual Sensing