## Predictive Maintenance Fundamentals


Predictive maintenance (PdM) is a maintenance strategy that uses measured equipment condition, operating context, and failure-physics or statistical models to estimate when a component will degrade to the point of failure, so that intervention is scheduled just in time. A Programmable Logic Controller (PLC) is a ruggedized controller that executes control logic in a deterministic scan cycle and exposes its variables as tags. In industrial IoT deployments, PLC tags, drive diagnostics, and dedicated sensors supply the condition data, and edge and cloud analytics turn that data into health indicators, alerts, and maintenance decisions.

PdM sits within a broader discipline of reliability engineering. The goal is not to run an algorithm for its own sake, but to avoid unplanned downtime, extend asset life, reduce spare-parts and labor cost, and improve safety, while avoiding the cost of unnecessary interventions.

### Purpose and Scope

| Objective | How PdM Contributes |
| --- | --- |
| Reduce unplanned downtime | Detect degradation early enough to plan repairs in a scheduled stop |
| Lower maintenance cost | Replace parts based on condition instead of conservative fixed intervals |
| Extend asset life | Avoid both premature replacement and run-to-failure secondary damage |
| Improve safety | Reduce catastrophic failures and emergency interventions |
| Improve planning | Provide lead time for parts, crews, and production scheduling |
| Capture knowledge | Convert failure history and sensor data into reusable models |

**Key Points**

- PdM depends on a **measurable degradation signal** with enough lead time between detection and failure.
- Data quality, labeled failure history, and operating context usually matter more than model sophistication.
- Simple methods (limits, trends, statistical baselines) often deliver most of the value, and machine learning is added where simple methods fall short.
- PdM supplements, and never replaces, machinery protection systems and safety instrumented functions.
- Value is realized only when an alert triggers a planned, completed maintenance action and the outcome is fed back.

### Maintenance Strategies

| Strategy | Trigger | Strengths | Limitations | Typical Fit |
| --- | --- | --- | --- | --- |
| Reactive (run-to-failure) | Failure occurs | No monitoring cost | Unplanned downtime, secondary damage, safety risk | Low-criticality, cheap, redundant assets |
| Preventive (time or usage based) | Calendar or counter interval | Simple, predictable | Over-maintenance, misses early failures, introduces maintenance-induced faults | Wear-out failures with stable life distribution |
| Condition-based (CBM) | Measured condition crosses a limit | Acts on actual condition | Needs thresholds and sensors, gives limited lead-time estimate | Assets with a clear, monitorable indicator |
| Predictive (PdM) | Forecast of remaining life or failure risk | Plans interventions ahead, optimizes timing | Needs data history, models, and governance | Critical assets with measurable degradation |
| Prescriptive | Recommended action with trade-offs | Optimizes decisions against cost and schedule | Requires reliable prediction plus optimization and context | Mature programs with integrated planning |

Condition-based maintenance and predictive maintenance overlap in practice. A common distinction is that CBM reacts to a present condition, while PdM adds a forecast of future condition.

### Failure and Reliability Fundamentals

#### Failure Modes and the P-F Curve

A **failure mode** is the specific way a component stops performing its function (for example, a bearing outer-race spall). Degradation often follows a recognizable path:

- **Incipient failure (I)**: degradation begins but is not measurable.
- **Potential failure (P)**: degradation first becomes detectable by a monitoring technique.
- **Functional failure (F)**: the asset can no longer perform its required function.

The time between P and F is the **P-F interval**. It defines how much warning exists once the condition becomes detectable.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 520" width="100%" role="img" aria-label="P-F curve and detection window (svg_diagram)">
<title>P-F Curve and Detection Window (svg_diagram)</title>
<rect x="0" y="0" width="960" height="520" fill="#ffffff" />
<rect x="10" y="10" width="940" height="40" rx="6" fill="#1f3a5f" />
<text x="480" y="36" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#ffffff">P-F Curve and Detection Window (svg_diagram)</text>
<rect x="90" y="62" width="290" height="26" fill="#eaf7ee" stroke="#2f6b3f" />
<text x="235" y="80" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Healthy operation</text>
<rect x="380" y="62" width="195" height="26" fill="#fff7e0" stroke="#b7791f" />
<text x="477" y="80" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Degrading, not yet detectable</text>
<rect x="575" y="62" width="225" height="26" fill="#fdeaea" stroke="#b03a3a" />
<text x="687" y="80" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Detectable: act within P-F interval</text>
<rect x="800" y="62" width="120" height="26" fill="#f8d7d7" stroke="#8b1e1e" />
<text x="860" y="80" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Failed</text>
<line x1="80" y1="100" x2="80" y2="430" stroke="#333333" stroke-width="2" />
<line x1="80" y1="430" x2="920" y2="430" stroke="#333333" stroke-width="2" />
<text x="40" y="265" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333" transform="rotate(-90 40 265)">Condition (health)</text>
<text x="500" y="500" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">Time or usage (hours, cycles)</text>
<line x1="80" y1="397" x2="920" y2="397" stroke="#8b1e1e" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="95" y="389" font-family="sans-serif" font-size="11" fill="#8b1e1e">Functional failure threshold</text>
<path d="M90 170 L380 170 C480 170 520 215 575 262 C650 325 720 380 800 397" fill="none" stroke="#1f3a5f" stroke-width="3" />
<line x1="575" y1="262" x2="575" y2="430" stroke="#777777" stroke-width="1.5" stroke-dasharray="4 3" />
<line x1="800" y1="397" x2="800" y2="430" stroke="#777777" stroke-width="1.5" stroke-dasharray="4 3" />
<circle cx="380" cy="170" r="6" fill="#b7791f" />
<text x="380" y="152" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">I: degradation begins</text>
<circle cx="575" cy="262" r="6" fill="#b03a3a" />
<text x="588" y="250" font-family="sans-serif" font-size="11" fill="#1a1a1a">P: potential failure (detectable)</text>
<circle cx="800" cy="397" r="6" fill="#8b1e1e" />
<text x="812" y="385" font-family="sans-serif" font-size="11" fill="#1a1a1a">F: functional failure</text>
<line x1="575" y1="458" x2="800" y2="458" stroke="#1f3a5f" stroke-width="2" marker-start="url(#arrPF)" marker-end="url(#arrPF)" />
<text x="687" y="450" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1f3a5f">P-F interval</text>
<rect x="100" y="210" width="275" height="150" rx="8" fill="#f4f4f4" stroke="#777777" />
<text x="237" y="232" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Typical detection technologies</text>
<text x="112" y="254" font-family="sans-serif" font-size="11" fill="#1a1a1a">Earliest: ultrasound, oil debris,</text>
<text x="112" y="270" font-family="sans-serif" font-size="11" fill="#1a1a1a">high-frequency vibration</text>
<text x="112" y="292" font-family="sans-serif" font-size="11" fill="#1a1a1a">Middle: vibration spectra, motor</text>
<text x="112" y="308" font-family="sans-serif" font-size="11" fill="#1a1a1a">current signature analysis</text>
<text x="112" y="330" font-family="sans-serif" font-size="11" fill="#1a1a1a">Latest: temperature, noise, visible</text>
<text x="112" y="346" font-family="sans-serif" font-size="11" fill="#1a1a1a">damage, smell</text>
</svg>

Which technology gives the earliest warning depends on the failure mode, so the ordering shown is typical, not universal.

#### Inspection Interval Rule

For a condition-monitoring task to catch a failure before it happens, the monitoring interval $I$ must be shorter than the P-F interval $PF$. A common rule of thumb sets:

$$I \le \frac{PF}{2}$$

If onset is uniformly random in time and detection is perfect once a condition is detectable, the probability that a periodic check catches the degradation before functional failure is:

$$P_{detect} = \min\left(1, \frac{PF}{I}\right)$$

**Example**: with $PF = 6$ weeks, monthly inspections ($I = 4.3$ weeks) give $P_{detect} = 1$ under these assumptions, while quarterly inspections ($I = 13$ weeks) give $P_{detect} \approx 0.46$. Continuous online monitoring removes this limit.

#### Reliability Mathematics

Reliability $R(t)$ is the probability that an item survives beyond time $t$. The two-parameter Weibull model is widely used for life data:

$$R(t) = e^{-(t/\eta)^{\beta}}$$



$$\lambda(t) = \frac{\beta}{\eta}\left(\frac{t}{\eta}\right)^{\beta - 1}$$

Here $\eta$ is the characteristic life and $\beta$ is the shape parameter.

| Shape | Failure Rate | Interpretation | Maintenance Implication |
| --- | --- | --- | --- |
| $\beta < 1$ | Decreasing | Infant mortality | Time-based replacement does not help; fix quality and commissioning |
| $\beta \approx 1$ | Constant | Random failures | Fixed-interval replacement does not help; use condition monitoring or redundancy |
| $\beta > 1$ | Increasing | Wear-out | Time-based replacement can help; PdM can improve timing further |

Availability from mean time between failures and mean time to repair:

$$A = \frac{MTBF}{MTBF + MTTR}$$

#### Criticality and Failure Analysis

Not every asset justifies PdM. Common prioritization tools:

- **Criticality assessment**: rank assets by consequence (safety, production loss, cost, environmental impact) and likelihood.
- **FMEA / FMECA** (Failure Modes and Effects Analysis, with Criticality): list failure modes, effects, causes, and detection methods. A risk priority number is often computed as $RPN = S \times O \times D$, where $S$ is severity, $O$ is occurrence, and $D$ is detectability (higher $D$ meaning harder to detect).
- **Reliability-Centered Maintenance (RCM)**: a structured process that selects the maintenance task for each failure mode (run-to-failure, time-based, condition-based, redesign).

Good PdM candidates have high criticality, a failure mode with a measurable precursor, and a P-F interval long enough to act.

### Condition Data in a PLC Environment

PdM draws on several data sources.

| Source | Examples | Notes |
| --- | --- | --- |
| PLC process and device tags | Motor current, run state, start count, cycle count, temperatures, pressures, valve stroke time, position feedback | Low-rate, already available, rich context |
| Drive and starter diagnostics | VFD current, torque, DC bus voltage, thermal model, fault history | Often available through industrial protocols |
| Dedicated condition sensors | Accelerometers, ultrasonic sensors, thermal sensors, oil particle counters | High-rate waveforms usually need dedicated acquisition |
| Alarms and events | Alarm history, trips, manual overrides | Useful labels and context |
| Maintenance records | Work orders, failure codes, parts replaced | Source of labels, but often noisy |
| Operating context | Load, speed, recipe, product, ambient conditions | Needed to separate load effects from degradation |

PLC scan cycles and tag polling are generally too slow and too coarse for vibration waveform analysis. Waveform capture is typically done by dedicated sensors or modules, with the PLC receiving summary values (such as overall RMS velocity) and status. [Inference: exact capabilities depend on the hardware and the sampling rates the modules support.]

#### Failure Modes and Typical Indicators

| Equipment | Failure Mode | Typical Indicators |
| --- | --- | --- |
| Electric motor | Bearing wear | High-frequency vibration, envelope spectrum peaks, temperature rise |
| Electric motor | Broken rotor bar | Current signature sidebands, speed ripple |
| Electric motor | Insulation degradation | Insulation resistance trend, winding temperature, partial discharge |
| Pump | Cavitation | Broadband high-frequency vibration, noise, pressure fluctuation |
| Pump | Impeller wear or fouling | Efficiency drop: flow and head versus power |
| Gearbox | Tooth wear | Gear-mesh sidebands, oil debris, temperature |
| Valve or actuator | Stiction, wear | Longer stroke time, higher torque or current, positioner error |
| Conveyor | Belt wear, misalignment | Motor current, speed deviation, temperature |
| Compressor | Valve leakage | Temperature and pressure ratio changes, specific energy |
| Hydraulic system | Filter clogging, internal leakage | Differential pressure, particle count, flow loss |

#### PLC-Side Condition Indicators

Simple health indicators can run directly in the PLC without extra hardware. The following IEC 61131-3 Structured Text function blocks measure valve stroke time against a commissioned baseline, and generate debounced warning and alarm outputs that are gated by operating state.

```iecst
FUNCTION_BLOCK FB_ValveStrokeMonitor
VAR_INPUT
    CmdOpen     : BOOL;        // open command
    LimOpen     : BOOL;        // open limit switch
    BaselineMs  : DINT;        // commissioned stroke time in ms
    TolPct      : REAL := 25.0;
END_VAR
VAR_OUTPUT
    StrokeMs    : DINT;        // last measured stroke time in ms
    Degraded    : BOOL;
    StrokeCount : UDINT;
END_VAR
VAR
    tmr   : TON;
    rtCmd : R_TRIG;
    rtLim : R_TRIG;
    run   : BOOL;
END_VAR

rtCmd(CLK := CmdOpen);
rtLim(CLK := LimOpen);

IF rtCmd.Q THEN
    run := TRUE;
END_IF;

tmr(IN := run, PT := T#60S);

IF run AND rtLim.Q THEN
    StrokeMs := TIME_TO_DINT(tmr.ET);     // conversion function names vary by platform
    StrokeCount := StrokeCount + 1;
    Degraded := DINT_TO_REAL(StrokeMs) > DINT_TO_REAL(BaselineMs) * (1.0 + TolPct / 100.0);
    run := FALSE;
END_IF;

IF NOT run THEN
    tmr(IN := FALSE, PT := T#60S);
END_IF;
END_FUNCTION_BLOCK
```

```iecst
FUNCTION_BLOCK FB_ConditionAlarm
VAR_INPUT
    Value      : REAL;
    WarnLimit  : REAL;
    AlarmLimit : REAL;
    Hysteresis : REAL;
    OnDelay    : TIME := T#30S;
    Enable     : BOOL;         // TRUE only in a valid state (running, steady load)
END_VAR
VAR_OUTPUT
    Warning : BOOL;
    Alarm   : BOOL;
END_VAR
VAR
    tWarn  : TON;
    tAlarm : TON;
END_VAR

tWarn(IN := Enable AND (Value >= WarnLimit OR (Warning AND Value >= WarnLimit - Hysteresis)),
      PT := OnDelay);
tAlarm(IN := Enable AND (Value >= AlarmLimit OR (Alarm AND Value >= AlarmLimit - Hysteresis)),
       PT := OnDelay);

Warning := tWarn.Q;
Alarm   := tAlarm.Q;
END_FUNCTION_BLOCK
```

The `Enable` input suppresses alarms during start-up, shutdown, and load transients, and the on-delay and hysteresis prevent chattering. Timer behavior, function names, and data type conversions differ between PLC platforms, so validate on the target runtime.

### Reference Architecture and Workflow

#### Functional Blocks

ISO 13374 (condition monitoring and diagnostics of machines) describes a layered processing model that is widely used in PdM system design (often called OSA-CBM):

1. Data acquisition
2. Data manipulation (filtering, feature extraction)
3. State detection (baseline comparison, limits)
4. Health assessment (diagnosis, severity)
5. Prognostics assessment (remaining useful life)
6. Advisory generation (recommended actions)

```mermaid
flowchart LR
    A[Data Acquisition: sensors and PLC tags] --> B[Data Manipulation: filtering and features]
    B --> C[State Detection: baseline and limits]
    C --> D[Health Assessment: diagnosis and severity]
    D --> E[Prognostics: remaining useful life]
    E --> F[Advisory Generation: recommended action]
    F --> G[CMMS work order and planning]
    G --> H[Maintenance outcome and failure codes]
    H -.->|labels and feedback| B
```

#### Where Each Step Runs

| Location | Typical Functions |
| --- | --- |
| PLC | Counters, simple limits, rate-of-change, state gating, stroke-time and runtime indicators |
| Edge device | Waveform processing, feature extraction, model inference, local buffering, event-triggered raw capture |
| Cloud or data center | Model training, fleet-wide comparison, long-history analytics, work-order integration, dashboards |

Edge processing is usually necessary because raw waveforms are large. For a three-axis accelerometer sampled at 12 kHz with 2 bytes per sample:

$$R_{raw} = 12000 \times 2 \times 3 = 72000 \text{ bytes/s}$$



$$V_{day} = 72000 \times 86400 \approx 6.2 \times 10^{9} \text{ bytes}$$

That is about 6.2 GB per day per sensor. Sending 50 numeric features (8 bytes each) once a minute is about 400 bytes per minute, or roughly 576 KB per day. The usual pattern is to send features continuously and upload raw bursts only when an event or anomaly occurs.

#### Publishing Health Data

A health indicator published to an MQTT topic (MQTT is a lightweight publish/subscribe protocol, and a Unified Namespace organizes such topics in a hierarchy that mirrors the enterprise) lets historians, dashboards, and maintenance systems consume it:

```json
{
  "asset": "acme/baguio01/packaging/line1/filler/pump1",
  "hi": 6.8,
  "state": "WARNING",
  "rul_h": 410,
  "rul_ci_h": [250, 620],
  "features": {"rms_mm_s": 3.1, "kurtosis": 4.6, "bpfo_amp": 0.042},
  "model": "pump-health-v1.3",
  "ts": 1763366102000,
  "q": "GOOD"
}
```

Include model version, uncertainty, and quality so downstream users can judge trust.

#### Alert-to-Action Flow

```mermaid
sequenceDiagram
    participant PLC as PLC
    participant Edge as Edge Analytics
    participant UNS as MQTT Broker
    participant PdM as PdM Service
    participant Planner as Maintenance Planner
    participant CMMS as CMMS
    PLC->>Edge: Process and vibration data
    Edge->>Edge: Extract features and compute health index
    Edge->>UNS: Publish health state
    UNS->>PdM: Health state and trend
    PdM->>PdM: Confirm persistence and estimate RUL
    PdM->>CMMS: Create work order with evidence
    CMMS->>Planner: Notify and schedule
    Planner->>CMMS: Plan window, parts, and crew
    CMMS-->>PdM: Closure with failure code and findings
    PdM->>PdM: Update labels and retrain when needed
```

### Signal Processing and Feature Engineering

#### Sampling

To represent frequencies up to $f_{max}$, the sampling rate must satisfy the Nyquist criterion:

$$f_s \ge 2 f_{max}$$

In practice vibration systems use roughly $2.56 \times f_{max}$ or more and an anti-aliasing filter before the converter.

#### Time-Domain Features

$$x_{rms} = \sqrt{\frac{1}{N}\sum_{i=1}^{N} x_i^2}$$



$$CF = \frac{x_{peak}}{x_{rms}}$$



$$K = \frac{\frac{1}{N}\sum_{i=1}^{N}(x_i - \bar{x})^4}{\left(\frac{1}{N}\sum_{i=1}^{N}(x_i - \bar{x})^2\right)^2}$$

Kurtosis $K$ is about 3 for Gaussian noise and rises with impulsive content such as early bearing damage. Crest factor $CF$ also rises with impulses, but both can fall again as damage becomes widespread, so they are best used as trends alongside RMS.

#### Frequency-Domain Analysis

- **FFT spectrum** shows energy by frequency, useful for imbalance (1x running speed), misalignment (2x), looseness (harmonics), and gear mesh.
- **Envelope (demodulation) analysis** band-pass filters around a structural resonance, extracts the amplitude envelope (for example with a Hilbert transform), and takes a spectrum of that envelope to reveal repetitive bearing impacts.
- **Order tracking** resamples to shaft angle on variable-speed machines so fault frequencies stay fixed.
- **Motor current signature analysis (MCSA)** examines sidebands around the line frequency in motor current to detect rotor and some mechanical faults.

#### Bearing Fault Frequencies

For $n$ rolling elements, ball diameter $d$, pitch diameter $D$, contact angle $\theta$, and shaft frequency $f_r$:

$$BPFO = \frac{n}{2} f_r \left(1 - \frac{d}{D}\cos\theta\right)$$



$$BPFI = \frac{n}{2} f_r \left(1 + \frac{d}{D}\cos\theta\right)$$



$$BSF = \frac{D}{2d} f_r \left(1 - \left(\frac{d}{D}\cos\theta\right)^2\right)$$



$$FTF = \frac{f_r}{2}\left(1 - \frac{d}{D}\cos\theta\right)$$

BPFO and BPFI are the ball-pass frequencies of the outer and inner race, BSF is the ball spin frequency, and FTF is the cage (fundamental train) frequency.

**Example** (illustrative geometry): $n = 9$, $d = 7.94$ mm, $D = 39.04$ mm, $\theta = 0$, shaft speed 1800 rpm ($f_r = 30$ Hz). Then $d/D = 0.2034$, giving $BPFO = 4.5 \times 30 \times 0.7966 \approx 107.5$ Hz and $BPFI = 4.5 \times 30 \times 1.2034 \approx 162.5$ Hz. Use the manufacturer's geometry for real bearings.

#### Vibration Severity Standards

ISO 20816 is the current family for evaluating machine vibration, and it consolidates earlier standards.

- ISO 20816 supersedes the older ISO 10816 series part by part, and the evaluation boundaries carry over; only the document number changed for reissued parts. [fabrico](https://www.fabrico.io/ro/blog/iso-20816-vibration-severity-zones/)
- ISO 20816-3 replaced ISO 10816-3 for industrial machines above 15 kW and speeds between 120 and 30,000 rpm. [fabrico](https://www.fabrico.io/pl/blog/iso-20816-vibration-severity-zones/)
- It evaluates a single broadband number: RMS vibration velocity in mm/s, measured on non-rotating parts over roughly 10 to 1000 Hz. [fabrico](https://www.fabrico.io/ro/blog/iso-10816-3-vibration-severity/)
- Zone A represents a newly commissioned machine, Zone B is acceptable for unrestricted long-term operation, Zone C is unsatisfactory for long-term running but allows operation for a limited period while repair is planned, and Zone D is severe enough to cause damage. [fabrico](https://www.fabrico.io/bg/blog/iso-10816-3-vibration-severity/)

| Machine Group (RMS velocity, mm/s) | A/B | B/C | C/D |
| --- | --- | --- | --- |
| Group 1 (above 300 kW, rigid support) | 2.3 | 4.5 | 7.1 |
| Group 2 (15 to 300 kW, rigid support) | 1.4 | 2.8 | 4.5 |

Guidance for setting limits sets the alarm at the machine's own steady baseline plus 25 percent of the upper Zone B limit, normally not above 1.25 times that Zone B limit. Trip limits do not follow the baseline and should normally stay at or below 1.25 times the upper limit of Zone C. A step change larger than 25 percent of the Zone B/C boundary, up or down, is treated as significant even if the reading remains inside a zone. These values were taken from secondary summaries of the standard [Unverified against the standard text]. Check the current standard for your machine group, support type, and application before setting limits. A severity zone indicates that a machine is in trouble, not why. [iso 20816 vibration severity zones +2](https://www.fabrico.io/blog/iso-20816-vibration-severity-zones/)

### Detection, Diagnosis, and Prognosis Methods

| Method Family | Examples | Data Needs | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| Limit and threshold | ISO zones, manufacturer limits, alarm setpoints | Minimal | Simple, explainable | Poor sensitivity to early or context-dependent change |
| Statistical process control | Control charts, EWMA, CUSUM | Healthy baseline | Detects small shifts, low compute | Needs stable operating regime |
| Statistical baselines | Z-score, Mahalanobis distance, PCA $T^2$ and Q | Healthy baseline | Multivariate, no fault labels | Sensitive to regime changes |
| Physics-based models | Thermal, hydraulic, fatigue and crack-growth models | Engineering knowledge, parameters | Explains mechanism, extrapolates | Needs accurate models and parameters |
| Unsupervised ML | Isolation forest, one-class SVM, autoencoders | Healthy data | Works without failure labels | Anomaly is not diagnosis; false alarms from new but benign states |
| Supervised ML | Classifiers for fault type | Labeled faults | Gives diagnosis | Failures are rare; labels are costly |
| RUL regression and survival analysis | Gradient boosting, recurrent networks, Cox or Weibull models | Run-to-failure histories, censored data | Direct life estimate | Needs many failure histories; uncertainty must be quantified |
| Hybrid | Physics plus data-driven residual | Both | Robust, interpretable | More engineering effort |

#### Statistical Process Control

Exponentially weighted moving average (EWMA), with smoothing factor $\lambda$:

$$z_t = \lambda x_t + (1 - \lambda) z_{t-1}$$

Cumulative sum (CUSUM), with target $\mu_0$, allowance $k$, and decision threshold $h$:

$$S_t = \max(0, S_{t-1} + x_t - \mu_0 - k), \quad \text{alarm if } S_t > h$$

#### Multivariate Health Index

For a feature vector $\mathbf{x}$ with healthy-baseline mean $\boldsymbol{\mu}$ and covariance $\boldsymbol{\Sigma}$, the Mahalanobis distance is:

$$D_M = \sqrt{(\mathbf{x} - \boldsymbol{\mu})^{T}\boldsymbol{\Sigma}^{-1}(\mathbf{x} - \boldsymbol{\mu})}$$

If the baseline features are approximately Gaussian, $D_M^2$ follows a chi-square distribution with degrees of freedom equal to the number of features, which provides a principled alarm threshold.

#### Remaining Useful Life

Remaining useful life (RUL) at time $t$ is the time until the end of life $T_{EOL}$:

$$RUL(t) = T_{EOL} - t$$

When a health indicator $HI$ degrades toward a failure threshold $HI_{fail}$:

- Linear extrapolation: $RUL = \dfrac{HI_{fail} - HI_t}{\dot{HI}}$
- Exponential degradation $HI(t) = a e^{bt}$: $RUL = \dfrac{1}{b}\ln\dfrac{HI_{fail}}{HI_t}$

Any RUL should carry an uncertainty range (prediction interval), because a single number gives a false sense of precision. Methods include bootstrapped ensembles, Bayesian filters (Kalman or particle filters), and quantile regression.

### Hands-On Example: Health Index and RUL Estimate

This Python example simulates vibration windows from a bearing that develops an outer-race defect, extracts features (RMS, crest factor, kurtosis, and the envelope-spectrum amplitude near BPFO), builds a Mahalanobis health index from healthy windows, smooths it with EWMA, sets a chi-square alarm threshold, and extrapolates a remaining-life estimate. The signal model is synthetic and illustrative.

```python
import numpy as np
from scipy.signal import butter, filtfilt, hilbert
from scipy.stats import kurtosis, chi2

rng = np.random.default_rng(7)
FS = 12_000                  # sampling rate, Hz
N = 12_000                   # one-second windows
FR = 30.0                    # shaft frequency, Hz (1800 rpm)
BPFO = 107.5                 # outer-race fault frequency, Hz
RES = 3500.0                 # structural resonance, Hz

def simulate(severity: float) -> np.ndarray:
    t = np.arange(N) / FS
    x = 0.5 * np.sin(2 * np.pi * FR * t) + 0.3 * rng.standard_normal(N)
    if severity > 0:
        period = int(FS / BPFO)
        burst_t = np.arange(0, 200) / FS
        burst = np.exp(-900 * burst_t) * np.sin(2 * np.pi * RES * burst_t)
        for k in range(0, N - len(burst), period):
            x[k:k + len(burst)] += 2.5 * severity * burst
    return x

def features(x: np.ndarray) -> np.ndarray:
    x = x - x.mean()
    rms = np.sqrt(np.mean(x ** 2))
    crest = np.max(np.abs(x)) / rms
    kurt = kurtosis(x, fisher=False)
    b, a = butter(4, [2000, 5000], btype="band", fs=FS)
    env = np.abs(hilbert(filtfilt(b, a, x)))
    env -= env.mean()
    spec = np.abs(np.fft.rfft(env * np.hanning(len(env)))) / len(env)
    freqs = np.fft.rfftfreq(len(env), 1 / FS)
    band = (freqs > BPFO - 3) & (freqs < BPFO + 3)
    return np.array([rms, crest, kurt, spec[band].sum()])

# 1. Healthy baseline
base = np.array([features(simulate(0.0)) for _ in range(80)])
mu = base.mean(axis=0)
cov = np.cov(base, rowvar=False) + 1e-9 * np.eye(base.shape[1])
cov_inv = np.linalg.inv(cov)

def health_index(f: np.ndarray) -> float:
    d = f - mu
    return float(np.sqrt(d @ cov_inv @ d))

# 2. Alarm threshold from the chi-square distribution (99.9 percent, 4 features)
THRESH = float(np.sqrt(chi2.ppf(0.999, df=4)))

# 3. Degradation sequence with EWMA smoothing
LAMBDA, z, hi_series = 0.3, None, []
for i in range(120):
    sev = max(0.0, (i - 30) / 90)          # defect grows after window 30
    hi = health_index(features(simulate(sev)))
    z = hi if z is None else LAMBDA * hi + (1 - LAMBDA) * z
    hi_series.append(z)

# 4. Linear RUL estimate over the last 15 windows toward a failure level
HI_FAIL = 60.0
t_idx = np.arange(len(hi_series))[-15:]
slope, intercept = np.polyfit(t_idx, np.array(hi_series)[-15:], 1)
now = hi_series[-1]
rul_windows = (HI_FAIL - now) / slope if slope > 0 else float("inf")

first_alarm = next((i for i, v in enumerate(hi_series) if v > THRESH), None)
print(f"alarm threshold (Mahalanobis): {THRESH:.2f}")
print(f"first alarm at window: {first_alarm}")
print(f"current HI: {now:.1f}, slope: {slope:.2f} per window")
print(f"estimated RUL: {rul_windows:.0f} windows")
```

**Output** (illustrative; values vary with the random seed and signal model):

```text
alarm threshold (Mahalanobis): 4.30
first alarm at window: 38
current HI: 37.2, slope: 0.94 per window
estimated RUL: 24 windows
```

In production, replace the simulated data with real windows, keep the baseline per operating regime (speed and load bins), and report the RUL with a prediction interval. The failure level `HI_FAIL` should be calibrated against real run-to-failure or inspection findings.

### Economics: Maintenance Policy Cost

#### Age-Replacement Policy

If a component is replaced preventively at age $T$ for cost $C_p$ or fails earlier at higher cost $C_f$, the long-run cost per unit time is:

$$C(T) = \frac{C_p R(T) + C_f \left(1 - R(T)\right)}{\int_0^{T} R(t)\,dt}$$

Run-to-failure costs $C_f / MTTF$ per unit time, where for a Weibull model $MTTF = \eta\,\Gamma\!\left(1 + \frac{1}{\beta}\right)$.

```python
import numpy as np
from scipy.integrate import quad
from scipy.optimize import minimize_scalar
from scipy.special import gamma

beta, eta = 2.5, 8000.0          # illustrative wear-out component, hours
Cp, Cf = 2_000.0, 20_000.0       # cost units: planned versus failure

R = lambda t: np.exp(-(t / eta) ** beta)

def cost_rate(T):
    return (Cp * R(T) + Cf * (1 - R(T))) / quad(R, 0, T)[0]

res = minimize_scalar(cost_rate, bounds=(500, 20_000), method="bounded")
mttf = eta * gamma(1 + 1 / beta)
print(f"optimal replacement age ~ {res.x:.0f} h, cost rate {res.fun:.2f} CU/h")
print(f"run-to-failure cost rate {Cf / mttf:.2f} CU/h (MTTF {mttf:.0f} h)")
```

**Output** (approximate; computed by hand-checked numerical integration, so run the code to confirm):

```text
optimal replacement age ~ 2800 h, cost rate 1.19 CU/h
run-to-failure cost rate 2.82 CU/h (MTTF 7098 h)
```

Preventive replacement at about 2800 hours lowers the cost rate from roughly 2.8 to 1.2 cost units per hour (about 58 percent) for this wear-out example. Condition-based and predictive approaches aim to beat the fixed-age policy by using each unit's actual condition, and for $\beta \le 1$ a fixed-age policy provides no benefit, which is where condition monitoring is most valuable.

#### Program Business Case

$$NB = N_{TP}\,(C_{unplanned} - C_{planned}) - N_{FP}\,C_{insp} - C_{program}$$

Here $N_{TP}$ is the number of true-positive catches (failures avoided or converted to planned work), $N_{FP}$ is the number of false alarms, $C_{insp}$ is the cost of investigating a false alarm, and $C_{program}$ is the annual program cost (sensors, software, people).

**Example**: 6 avoided unplanned failures per year at 50,000 CU versus 8,000 CU planned, 15 false alarms at 500 CU each, and a 120,000 CU annual program cost:

$$NB = 6 \times (50000 - 8000) - 15 \times 500 - 120000 = 124500 \text{ CU/year}$$

### Model Evaluation and Alerting

#### Classification and Alert Metrics

| Metric | Meaning |
| --- | --- |
| Precision | Fraction of alerts that were real problems |
| Recall (detection rate) | Fraction of real problems that were alerted |
| False alarm rate | Alerts without a confirmed problem per asset per time |
| Lead time | Time between the first valid alert and failure or repair |
| Detection delay | Time between actual onset and the first alert |
| Cost-weighted score | Total cost of missed detections and false alarms |

Choose the alert threshold $\tau$ by minimizing expected cost rather than maximizing accuracy:

$$E[C](\tau) = C_{FN}\,FN(\tau) + C_{FP}\,FP(\tau)$$

Because a missed failure is typically far more expensive than a false alarm, the optimal threshold is usually more sensitive than the default, but excessive false alarms erode trust and lead to ignored alerts.

#### RUL Metrics

Use mean absolute error and root mean square error of the RUL, scored over the stage of life that matters (close to failure). Asymmetric scoring that penalizes late predictions more than early ones better reflects maintenance consequences. Also evaluate whether the reported uncertainty intervals contain the true value at the stated rate (calibration).

#### Alert Policy Design

| Technique | Purpose |
| --- | --- |
| Persistence (n of m windows) | Avoid single-window noise triggering alerts |
| Hysteresis | Prevent alert chatter near a threshold |
| Operating-state gating | Suppress alerts during start-up, shutdown, and transients |
| Severity levels | Normal, advisory, warning, critical, each mapped to an action |
| Rate-of-change checks | Catch fast degradation before absolute limits |
| Deduplication and cooldown | Limit repeated notifications for the same condition |

### Data and Modeling Challenges

- **Rare failures and class imbalance**: most data is healthy, so supervised fault models are hard to train. Prefer anomaly detection plus expert diagnosis rules, and add supervised models as labeled failures accumulate.
- **Label quality**: CMMS failure codes can be inconsistent, delayed, or wrong. Review labels with maintenance staff, and record the failure date and mode precisely.
- **Censored data**: assets that were repaired or replaced before failing still carry information about survival. Survival analysis methods handle this, and naive regression does not.
- **Maintenance resets**: an intervention changes the degradation state. Mark maintenance events in the data and split sequences accordingly.
- **Operating regime effects**: load, speed, temperature, and product change signals independent of degradation. Normalize by regime or model them as inputs.
- **Time-series leakage**: split training and test sets by time and by asset, because random shuffling leaks future information.
- **Sensor drift and faults**: a failing sensor looks like a failing machine. Monitor sensor health and quality codes.
- **Concept drift**: processes, products, and components change. Monitor model performance and retrain under change control.
- **Transferability**: models trained on one asset often do not transfer to another without recalibration, even for nominally identical machines.

### Implementation Roadmap

| Phase | Activities | Output |
| --- | --- | --- |
| 1. Select assets | Criticality ranking, FMEA, check P-F interval and detectability | Prioritized asset and failure-mode list |
| 2. Data readiness | Inventory tags, add sensors where needed, verify sampling, timestamps, quality, and context | Reliable, contextualized data feed |
| 3. Baseline and rules | Establish normal behavior, standard limits, simple trends | Working condition-based alerts |
| 4. Pilot analytics | Build health indicators, anomaly models, and RUL where data allows | Validated models with measured lead time and false alarm rate |
| 5. Integrate | Connect alerts to the maintenance system, define response procedures and owners | Closed-loop alert-to-work-order flow |
| 6. Scale and govern | Roll out to more assets, version models, monitor drift, review outcomes | Managed PdM program with KPIs |

Start with a small number of assets where failures are costly and precursors are known, prove value, and then expand.

### KPIs for a PdM Program

| KPI | Definition |
| --- | --- |
| Unplanned downtime hours | Production stops from unexpected failures |
| MTBF and MTTR | Mean time between failures and mean time to repair |
| Availability and OEE | Share of planned time the asset is available and productive |
| Planned maintenance percentage | Share of maintenance hours that are planned |
| Alert precision and false alarm rate | Quality of alerts |
| Lead time achieved | Time between valid alert and repair |
| Cost of maintenance per unit output | Maintenance cost normalized by production |
| Alert-to-action time | Time from alert to started work |

### Tools and Platform Notes

PdM tooling changes quickly, so check availability and lifecycle status before committing.

- Amazon Lookout for Equipment was scheduled to be discontinued on October 7, 2026, and AWS pointed customers to alternative anomaly-detection options. The service had closed to new customers in October 2024, and the suggested alternatives included partner solutions and building custom models with Amazon SageMaker. AWS also published guidance on maintaining access to and finding alternatives for Amazon Monitron after it closed to new customers. Treat these services as unavailable for new designs, and confirm current status on AWS pages. [Artificial Intelligence +2](https://aws.amazon.com/blogs/machine-learning/preserve-access-and-explore-alternatives-for-amazon-lookout-for-equipment)
- General-purpose machine learning platforms (Azure Machine Learning, Google Vertex AI, Amazon SageMaker, Databricks) and open-source libraries (scikit-learn, PyOD, tsfresh, River for streaming, PyTorch) provide building blocks for custom models.
- Time-series analytics tools (such as Seeq), historians, and vendor condition-monitoring systems from machinery and drive manufacturers provide domain-specific features and integrations.
- Maintenance systems (CMMS and enterprise asset management platforms) hold work orders, asset hierarchies, and failure codes, and are the target for alert-to-action integration.

Prefer architectures where data, features, and models are portable, so a retired or changed service does not strand the program.

### Safety, Security, and Governance

- **Protection systems stay independent**: machinery protection trips and safety instrumented functions must not depend on PdM analytics, networks, or cloud services.
- **Human in the loop**: require review of high-consequence recommendations, and keep an audit trail of alerts, decisions, and outcomes.
- **Model governance**: version models and features, document training data and assumptions, monitor drift, and control retraining and deployment.
- **Data security**: protect sensor and maintenance data in transit and at rest, apply least-privilege access, and segment OT networks.
- **Explainability**: provide the evidence behind an alert (trend plots, spectra, feature contributions) so maintenance staff can verify and act.

### Common Pitfalls and Best Practices

**Pitfalls**

- Starting with algorithms before confirming that failure modes have measurable precursors and enough lead time.
- Monitoring every asset instead of prioritizing by criticality.
- Ignoring operating context, so load changes generate false alarms.
- Training on one asset or time period and expecting the model to transfer.
- Relying on noisy failure codes as ground truth without review.
- Producing alerts without a defined owner, procedure, or maintenance window.
- Skipping the feedback loop, so models never learn from outcomes.
- Using fixed alarm thresholds from a datasheet without establishing the machine's own baseline.
- Treating PdM as a replacement for protection systems or routine inspections.

**Best Practices**

- Pair reliability engineers and maintenance staff with data scientists from the start.
- Begin with simple, explainable methods and baselines, and add complexity only where it improves results.
- Gate alerts by operating state, require persistence, and tune thresholds on cost.
- Record maintenance events and findings precisely so labels improve over time.
- Keep features and health indicators interpretable, and report uncertainty with RUL.
- Run PdM and existing time-based maintenance in parallel during validation.
- Measure outcomes (avoided downtime, lead time, false alarm rate) and review them regularly.

Behavior of sensors, standards limits, vendor platforms, and PLC runtimes varies by product, version, and application. Validate methods and thresholds on representative assets before relying on them for maintenance decisions.

**Conclusion**

Predictive maintenance combines reliability engineering, condition data, signal processing, and statistical or machine learning models to forecast equipment health and schedule maintenance at the right time. Success rests on choosing assets whose failures give measurable warning, collecting clean and contextualized data from PLCs and sensors, building explainable health indicators with defined alert policies, and connecting predictions to maintenance planning with a feedback loop. Simple limits, baselines, and trends are the foundation, with machine learning and remaining-life models added where data and value justify them. Governance, uncertainty reporting, and independence from safety and protection systems keep the program trustworthy.

**Related Topics**

- Reliability-Centered Maintenance and FMEA
- Condition monitoring techniques: vibration, thermography, ultrasound, oil analysis, MCSA
- ISO 13374, ISO 17359, ISO 13381-1, and ISO 20816 standards
- Survival analysis and Weibull life data analysis
- Anomaly detection for industrial time series
- Remaining useful life estimation and uncertainty quantification
- Edge analytics and ML inference on industrial hardware
- Data modeling and contextualization of asset data
- CMMS and enterprise asset management integration
- Digital twins for asset health
- OEE and maintenance KPIs
- MLOps and model monitoring for industrial deployments

**Next Steps**

1. Rank assets by criticality, and perform FMEA on the top candidates to identify failure modes with measurable precursors and usable P-F intervals.
2. Audit available PLC tags, drive diagnostics, and sensor coverage, and close data gaps (timestamps, quality, operating-state context).
3. Establish baselines and alert policies (persistence, hysteresis, state gating) for a pilot set of assets, and connect alerts to the maintenance system.
4. Add feature-based health indicators and RUL estimates with uncertainty, then evaluate lead time, false alarm rate, and cost impact before scaling.