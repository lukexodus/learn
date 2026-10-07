## Predictive Maintenance Using Sensor Data


### Introduction and Scope

**Predictive Maintenance (PdM)** is a maintenance strategy in which the timing of intervention is determined by the measured or inferred health of an asset, and by a forecast of how that health will evolve, instead of by a fixed calendar or usage interval. For end-effectors (grippers, vacuum tooling, welding tips, dispensing heads, screwdriving spindles, deburring heads, tool changers), PdM uses sensor data from the tool, the robot controller, the PLC, and the process to detect degradation early, diagnose its cause, estimate **Remaining Useful Life (RUL)**, and schedule the intervention at the point that maximizes tool life without risking quality or safety.

Terminology used throughout:

| Term | Definition |
| --- | --- |
| Condition Monitoring (CM) | Measuring parameters that indicate machine health and comparing them to baselines or limits |
| Condition-Based Maintenance (CBM) | Acting when a measured condition crosses a threshold |
| Predictive Maintenance (PdM) | CBM plus forecasting of future condition and RUL |
| Prognostics and Health Management (PHM) | The wider discipline covering detection, diagnosis, prognosis, and decision support |
| Health Indicator (HI) | A scalar derived from sensor data that tracks degradation |
| Remaining Useful Life (RUL) | Estimated time or cycles until the asset can no longer meet its function |
| P-F interval | Time between a detectable potential failure (P) and functional failure (F) |

End-effectors present a distinctive PdM problem:

- **Short, repeated cycles.** Each grip, weld, or screw-drive is a discrete event that generates a small, information-rich signal (a pressure transient, a current pulse, a torque-angle curve).
- **Wear parts with usage-driven degradation.** Cups, pads, tips, and bits degrade by cycle count, so the degradation clock is usage, not time.
- **Strong dependence on product and process.** Signals vary with part geometry, mass, surface condition, and recipe, so baselines must be conditioned on operating context.
- **Embedded sensors with limited space.** Sensor choice is constrained by size, mass, cabling, and dress-pack routing.
- **Hidden and safety-related functions.** Part-presence sensing, grip-loss detection, and lock monitoring are functions whose failure may not be self-revealing.
- **Low failure counts per tool.** Run-to-failure data are scarce because tools are replaced before failure, so purely supervised learning is often not feasible.

This reference covers the end-to-end PdM pipeline: failure-mode-driven sensor selection, instrumentation, data acquisition and context tagging, signal processing and feature extraction, health indicators, anomaly detection, diagnostics, prognostics and RUL estimation, decision logic, deployment architecture, validation, and a reference Python implementation.

**Key Points**

- Start from failure modes and their detectable symptoms, not from available sensors. A PdM signal is useful only if it responds to a degradation mechanism with enough warning time.
- Condition the baseline on operating context (recipe, payload, speed, temperature), or normal variation will be mistaken for degradation.
- Combine physics-informed features, statistical process monitoring, and data-driven models. Purely black-box models are hard to validate when failure examples are scarce.
- Prognostics requires a defined failure threshold, a degradation model, and honest uncertainty bounds.
- A PdM program is a decision system. Model accuracy matters less than whether alerts arrive early enough, rarely enough, and clearly enough to act on.

---

### The Predictive Maintenance Pipeline

```mermaid
flowchart TD
    A["FMEA: identify failure modes and symptoms"] --> B["Select sensors and signals per failure mode"]
    B --> C["Acquire data with context: tool ID, recipe, cycle count"]
    C --> D["Preprocess: synchronize, filter, segment per cycle"]
    D --> E["Feature extraction: time, frequency, curve features"]
    E --> F["Build health indicator and baseline per context"]
    F --> G{"Anomaly detected?"}
    G -->|No| C
    G -->|Yes| H["Diagnosis: classify failure mode and severity"]
    H --> I["Prognosis: estimate RUL with uncertainty"]
    I --> J["Decision: schedule maintenance, adjust process, or stop"]
    J --> K["Execute work order and record as-found condition"]
    K --> L["Feed outcomes back to refine models and thresholds"]
    L --> C
```

---

### Failure-Mode-Driven Sensing

Each end-effector failure mode has symptoms that appear in specific signals. The table maps common mechanisms to monitored signals and indicators.

| End-Effector | Failure Mode | Primary Signals | Degradation Signature |
| --- | --- | --- | --- |
| Vacuum gripper | Cup lip wear, cracking | Vacuum pressure vs. time per pick | Longer build-up time, lower steady-state level |
| Vacuum gripper | Filter clogging | Vacuum build-up time, differential pressure | Slower evacuation with unchanged steady-state level initially |
| Vacuum gripper | Leakage in tubing/fittings | Vacuum decay rate during hold | Rising decay slope |
| Pneumatic gripper | Seal wear, air leakage | Stroke time, supply pressure, flow, position-sensor timing | Increasing stroke time, pressure drop |
| Pneumatic gripper | Guide wear/jaw play | Position sensor timing, vibration | Variation in stroke time, impact signatures |
| Electric gripper | Screw/gear wear, friction increase | Motor current, position error, temperature | Rising current at constant load, growing following error |
| Electric gripper | Encoder/sensor drift | Encoder vs. reference position | Offset in homing or end-position values |
| Spot-weld gun | Tip mushrooming | Dynamic resistance, weld current and voltage | Characteristic shift in dynamic-resistance curve |
| Spot-weld gun | Cooling-water restriction | Flow, return temperature | Reduced flow, rising temperature |
| Dispensing head | Nozzle clogging | Dispense pressure, flow, bead vision | Rising pressure for fixed flow, bead width variation |
| Screwdriving spindle | Bit wear, cam-out tendency | Torque-angle curve, cam-out count | Curve shape change, increased angle to reach torque |
| Spindle/abrasive head | Bearing wear | Vibration, acoustic emission, current | Spectral energy increase near bearing defect frequencies |
| Abrasive head | Abrasive loading/wear | Contact force, spindle current, removal result | Rising current/force for equal removal |
| Tool changer | Locking element wear, contamination | Lock-actuation time, lock sensor timing, air pressure | Longer lock/unlock time, intermittent sensor faults |
| Cables/dress pack | Flex fatigue | Signal integrity, resistance, error counters | Intermittent dropouts, rising noise |
| Force/torque sensor | Drift, damage | Zero offset, saturation events | Slow baseline shift, abrupt offset after collision |

**P-F interval check.** A signal is a viable PdM indicator only if its detectable potential failure occurs sufficiently ahead of functional failure. If the warning window (P-F interval) is shorter than the time needed to respond, or shorter than the sampling interval, condition monitoring cannot prevent the failure, and a usage-based replacement or design change is the better answer. [Inference: P-F intervals are strongly application-specific and are best established from historical failure analysis and run-to-failure trials on the specific tool.]

---

### Sensors and Instrumentation

| Quantity | Sensor Types | Typical Use in End-Effectors | Practical Notes |
| --- | --- | --- | --- |
| Pressure/vacuum | Piezoresistive and ceramic transducers, pressure switches | Vacuum level, supply pressure, decay | Analog output preferred over a binary switch for trending; locate near the cup to reduce tubing-volume lag |
| Air flow | Thermal mass flow sensors | Leak detection, air consumption | Flow sensing at the supply line reveals leakage growth |
| Position | Magnetic reed/Hall switches, LVDTs, linear encoders, potentiometers | Jaw position, stroke end positions | Switch timing gives free stroke-time data |
| Force/torque | Strain-gauge and piezoelectric sensors | Grip force, contact force, screw torque | Mass and compliance of the sensor affect tool dynamics |
| Motor current | Drive-integrated current measurement | Friction and load changes in electric tools | Often available at no extra hardware cost from the drive |
| Vibration | MEMS and piezoelectric accelerometers | Spindles, bearings, impact events | Mount rigidly; bandwidth and mounting resonance matter |
| Acoustic | Microphones, acoustic emission sensors | Air leaks, bearing and abrasive process noise | Sensitive to ambient noise; ultrasonic leak detection is common |
| Temperature | Thermocouples, RTDs, thermistors, infrared | Motor and bearing heating, coolant, tip temperature | Response time and placement affect usefulness |
| Electrical process signals | Current clamps, Rogowski coils, voltage taps | Weld current, dynamic resistance | Bandwidth and waveform type must be matched |
| Vision | Cameras, laser profilometers | Bead geometry, tip condition, part placement | Calibration and lighting stability are part of the measurement |
| Contact/part presence | Proximity, capacitive, photoelectric sensors | Pick confirmation, hidden-function monitoring | Itself a monitored asset |

Selection guidance:

- **Prefer signals already available** (drive current, controller counters, existing pressure sensors, cycle times) before adding hardware, since they carry no additional installation burden or failure risk.
- **Match bandwidth and sampling rate to the physics.** A vacuum transient lasting 200 ms needs sampling well above 100 Hz to resolve its shape. Vibration analysis of bearings needs sampling at least above twice the highest frequency of interest (Nyquist criterion), with an anti-aliasing filter ahead of the converter.
- **Quantify measurement quality** (resolution, drift, calibration) as part of the PdM program, because degradation of the sensor can be mistaken for degradation of the tool. See Measurement System Analysis for tool verification.
- **Plan for sensor health.** Treat the sensor as a monitored asset with plausibility checks (range, rate of change, flatline detection).

---

### Data Acquisition and Contextualization

#### Cycle-Segmented Data

End-effector data are naturally organized per cycle. Capture a **cycle record** containing:

| Field | Purpose |
| --- | --- |
| Tool ID (RFID/barcode) and component IDs | Stratify by tool and individual wear part |
| Cycle counter since last maintenance | Degradation clock for usage-driven wear |
| Recipe/part number, payload mass | Condition the baseline |
| Station, robot program, speed override | Condition the baseline |
| Timestamps with synchronized clocks | Align signals across devices |
| Raw or downsampled waveforms per phase (approach, grip, hold, release) | Feature extraction |
| Event flags (crash, fault, manual intervention, maintenance) | Exclude or label abnormal periods |
| Ambient conditions (temperature, supply pressure) | Separate environmental effects from wear |

#### Phase Segmentation

Divide each cycle into phases tied to controller events, such as vacuum-on, build-up, hold, and release for a vacuum gripper. Extract features per phase, because degradation often affects one phase first (build-up time for cup wear, hold-phase decay for leaks).

#### Edge versus Cloud

| Layer | Role | Example Tasks |
| --- | --- | --- |
| Sensor/device | Signal conditioning, simple features | Peak detection, threshold flags |
| Edge (PLC/industrial PC/gateway) | Per-cycle feature extraction, real-time anomaly flags, buffering | Compute build-up time, run EWMA, publish features |
| Plant/cloud platform | Fleet-wide analytics, model training, long-term storage | Cross-tool comparison, RUL model training, dashboards |

Edge feature extraction reduces bandwidth and latency, while retaining a sample of raw waveforms (triggered on anomalies and periodically) supports later diagnosis and model retraining. Common transports include OPC UA, MQTT, and fieldbus-to-gateway connections; availability varies by vendor and device.

#### Data Quality

- Detect missing samples, stuck sensors, saturation, and unit changes.
- Keep a **data dictionary** with units, sensor calibration status, and filter settings, and place firmware or parameter changes under change control, since a silent change in filtering shifts every feature.
- Label maintenance events, tool changes, and known faults, since labels are expensive and valuable for validating models.

---

### Signal Processing and Feature Extraction

#### Time-Domain Features

For a per-cycle signal segment $x_1,\dots,x_N$:

| Feature | Formula | Sensitivity |
| --- | --- | --- |
| Mean | $\bar{x} = \frac{1}{N}\sum x_i$ | Level shifts (e.g., steady-state vacuum) |
| RMS | $\sqrt{\frac{1}{N}\sum x_i^2}$ | Energy (current, vibration) |
| Peak-to-peak | $\max x - \min x$ | Amplitude changes |
| Crest factor | $\dfrac{\max\lvert x\rvert}{\text{RMS}}$ | Impulsive content such as impacts |
| Skewness | $\dfrac{1}{N}\sum\left(\dfrac{x_i-\bar{x}}{s}\right)^3$ | Asymmetry |
| Kurtosis | $\dfrac{1}{N}\sum\left(\dfrac{x_i-\bar{x}}{s}\right)^4$ | Impulsiveness (early bearing defects) |
| Slope | Linear-fit gradient over a window | Decay rate, build-up rate |
| Time-to-threshold | First time the signal crosses a level | Vacuum build-up time, stroke time |
| Area under curve | $\int x\,dt$ | Total energy or charge, torque-angle work |

#### Curve and Profile Features

Many end-effector signals are curves (vacuum vs. time, torque vs. angle, force vs. time, dynamic resistance vs. time). Options:

- **Landmark features**: peak value, time of peak, slope at a defined point, plateau level.
- **Distance to reference**: compare each curve to a reference or envelope built from healthy data, using Euclidean distance after time alignment, or Dynamic Time Warping (DTW) when timing varies.
- **Functional or PCA representation**: project curves onto a small number of principal components and monitor the scores.

#### Frequency-Domain Features

For vibration and acoustic signals, the Fast Fourier Transform gives the spectrum:

$$X[k] = \sum_{n=0}^{N-1} x[n]\,e^{-j2\pi kn/N}$$

Useful derived quantities include band energy in selected frequency ranges, spectral centroid, and amplitude at specific harmonic or defect frequencies. For rolling-element bearings, characteristic defect frequencies depend on geometry (ball count, pitch and ball diameter, contact angle) and shaft speed, and the formulas are given in bearing manufacturer documentation. **Envelope analysis** (band-pass filtering around a structural resonance, demodulating with the Hilbert transform, then analyzing the envelope spectrum) is a standard technique for revealing repetitive impacts from early bearing damage.

#### Time-Frequency Features

For non-stationary signals (start-ups, transient impacts, variable-speed operation), use the Short-Time Fourier Transform or wavelet transforms. These localize energy in both time and frequency, which suits transient events within a short cycle.

#### Order Tracking

If the machine speed varies, resample vibration signals by shaft angle (order tracking) so that spectral peaks remain at fixed orders and do not smear across frequency.

#### Normalization and Conditioning

Raw features vary with operating context. Conditioning methods:

- **Stratified baselines**: separate baselines per recipe, payload class, or station.
- **Regression adjustment**: model the feature as a function of covariates (payload, speed, supply pressure) and monitor the residual:

$$e_t = y_t - f(\mathbf{c}_t)$$

where $\mathbf{c}_t$ are covariates and $f$ is fit on healthy data. A degradation signal is then a systematic change in $e_t$.

- **Cross-tool normalization**: compare a tool to its peers running the same recipe to separate tool-specific change from process-wide change.

---

### Health Indicators

A **health indicator (HI)** compresses multi-signal information into a scalar that tracks degradation. Desirable properties:

| Property | Meaning | Common Metric |
| --- | --- | --- |
| Monotonicity | HI trends consistently in one direction with wear | Spearman or Kendall rank correlation with time |
| Trendability | Similar shape across units of the same type | Correlation between HI trajectories of different units |
| Prognosability | Failure thresholds cluster tightly across units | Spread of final HI values relative to total range |
| Robustness | Low sensitivity to noise and outliers | Signal-to-noise of the HI |

Construction approaches:

1. **Single physical feature** (e.g., vacuum build-up time). Most interpretable, and often sufficient.
2. **Weighted combination** of features, with weights chosen to maximize monotonicity and trendability.
3. **Distance-based HI**: Mahalanobis distance of the current feature vector from the healthy distribution:

$$D_M(\mathbf{x}) = \sqrt{(\mathbf{x}-\boldsymbol{\mu})^{\top}\,\boldsymbol{\Sigma}^{-1}\,(\mathbf{x}-\boldsymbol{\mu})}$$

4. **PCA-based HI**: Hotelling's $T^2$ and squared prediction error (SPE/$Q$) statistics from a PCA model of healthy data.
5. **Reconstruction-error HI**: error of an autoencoder trained on healthy data.

Smooth the HI (e.g., EWMA or a robust moving median) so that cycle-to-cycle noise does not dominate, while keeping latency acceptable.

---

### Anomaly Detection

Because labeled failures are scarce, **unsupervised or semi-supervised anomaly detection** trained on healthy data is the usual starting point.

#### Statistical Process Control on Features

Apply control charts (individuals, EWMA, CUSUM) to features or HIs, with limits from healthy baselines. EWMA and CUSUM are effective for the small, persistent shifts typical of early wear:

$$z_t = \lambda x_t + (1-\lambda) z_{t-1}$$



$$C_t^{+} = \max\bigl[0,\; x_t - (\mu_0 + k\sigma) + C_{t-1}^{+}\bigr]$$

Reset memory-type statistics at maintenance events, since stale accumulated values will produce false alarms after a tool change.

#### Multivariate Methods

| Method | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| Hotelling $T^2$ / PCA-SPE | Distance from healthy subspace | Interpretable, fast, well understood | Assumes roughly linear, Gaussian behavior |
| Mahalanobis distance | Correlation-aware distance | Simple | Needs good covariance estimate; sensitive to outliers |
| Isolation Forest | Anomalies are isolated by fewer random splits | Handles nonlinearity, little tuning | Provides limited interpretability |
| One-Class SVM | Boundary around healthy data | Flexible | Sensitive to kernel and scale choices |
| Local Outlier Factor | Local density comparison | Detects local anomalies | Costly on large data |
| Autoencoder | Reconstruction error on healthy data | Handles high-dimensional curves | Needs adequate healthy data; harder to validate |
| Gaussian mixture models | Probability density of healthy modes | Handles multiple operating modes | Choice of mixture components |

#### Handling Multiple Operating Modes

If the tool runs several recipes, a single global model may flag mode changes as anomalies. Remedies are per-mode models, mode as an explicit covariate, or a mixture model with mode identification.

#### Alert Design

Define two or more levels:

| Level | Meaning | Typical Response |
| --- | --- | --- |
| Information | Mild deviation, within normal tolerance | Log and watch |
| Alert | Persistent deviation; degradation likely | Schedule maintenance at next opportunity |
| Alarm | Severe deviation or fast change | Prompt action, possibly stop process |

Use persistence rules (e.g., $k$ of the last $m$ cycles beyond a limit) to suppress isolated noise. The false-alarm rate should be tracked explicitly, since a PdM system that cries wolf is ignored and loses credibility.

---

### Diagnostics: From Anomaly to Cause

Detection says that something changed. **Diagnosis** says what and where.

**Rule-based and physics-informed diagnosis.** Encode the symptom patterns from the failure-mode table as logic. For example, in a vacuum gripper:

| Observation | Likely Cause |
| --- | --- |
| Build-up time longer, steady-state level unchanged | Filter clogging or restricted supply |
| Build-up time longer, steady-state level lower | Leakage (cup wear, fitting leak) |
| Decay rate rising during hold only for one cup position | Single damaged cup |
| Sudden step change | Crash, tubing disconnected, or sensor fault |
| Slow monotonic drift over many thousand cycles | Normal wear |

**Data-driven classification.** When labeled examples exist from seeded-fault experiments or historical records, supervised classifiers (random forest, gradient boosting, support vector machines, 1D convolutional networks on curves) can classify fault types. Seeded-fault tests, such as using a deliberately worn cup or partially blocked filter, are an efficient way to create labeled data without waiting for natural failures. Data from seeded faults may not match natural degradation exactly. [Inference: the degree of transfer from seeded to naturally occurring faults depends on how faithfully the fault is emulated.]

**Contribution analysis.** For multivariate detectors, contribution plots indicate which variable drives the anomaly statistic, which guides diagnosis.

**Sensor-fault discrimination.** Before declaring a tool fault, check whether the sensor itself failed (flatline, out-of-range, implausible rate of change, disagreement with redundant sensors).

---

### Prognostics and Remaining Useful Life

**Prognostics** forecasts how the health indicator will evolve and when it will cross the failure threshold. Three ingredients are needed: a health indicator, a **failure threshold** (a level of HI at which the function is no longer acceptable, ideally derived from specification and quality limits), and a **degradation model**.

$$\text{RUL}(t) = \inf\{\, \tau > 0 : \text{HI}(t+\tau) \ge H_{\text{fail}} \,\}$$

#### Approach Families

| Family | Idea | Data Requirement | Notes |
| --- | --- | --- | --- |
| Physics-based | Wear laws (e.g., Archard-type wear), fatigue models | Material and process parameters | Interpretable; parameters need calibration |
| Statistical/stochastic | Wiener or gamma process models of HI, regression with random effects | Degradation trajectories | Gives uncertainty directly |
| Reliability-based | Weibull/life distributions, proportional hazards models with covariates | Failure/suspension times | Works with usage-based covariates |
| Data-driven ML | Regression on features to predict RUL (random forest, gradient boosting, LSTM, CNN) | Many run-to-failure trajectories | Scarce for end-effectors; risk of overfitting |
| Hybrid | Physics for structure, data for parameters, filters for state tracking | Moderate data | Often best trade-off |

#### Linear and Exponential Degradation Models

For steady wear, a linear model $\text{HI}(c) = a + b\,c$ (with cycles $c$) gives:

$$\text{RUL}(c_0) = \frac{H_{\text{fail}} - \widehat{\text{HI}}(c_0)}{\hat{b}}$$

Where wear accelerates near end of life, an exponential form is often used:

$$\text{HI}(c) = a + b\,e^{\gamma c}$$

and the failure cycle follows by solving $\text{HI}(c^{*}) = H_{\text{fail}}$.

#### Wiener Process Model

A common stochastic model represents HI as a drifted Brownian motion:

$$\text{HI}(c) = \text{HI}_0 + \mu\,c + \sigma\,B(c)$$

The first-passage time to a threshold $H$ follows an inverse Gaussian distribution, with mean $(H - \text{HI}_0)/\mu$. This produces a full RUL distribution rather than a point estimate. It assumes stationary increments, which should be checked against the data.

#### Bayesian Updating and Filtering

State-space approaches (Kalman filter for linear-Gaussian cases, extended/unscented Kalman filters, or particle filters for nonlinear, non-Gaussian cases) update the degradation state and model parameters as each cycle's HI arrives. Particle filters propagate a set of weighted parameter hypotheses forward to the threshold and read the RUL distribution from the crossing times. Bayesian updating also lets prior knowledge (vendor life data, Weibull fits) inform predictions early, when little tool-specific data exist.

#### Reporting RUL

- Always give an **interval or distribution**, not only a point estimate, for example "RUL 40,000 cycles, 80% interval 25,000 to 60,000".
- Prefer a **conservative bound** (e.g., the lower 10th percentile) for scheduling.
- Track **prognostic accuracy metrics** as data accumulate: the relative error of RUL predictions at fixed fractions of life, and the **prognostic horizon** (how far before failure the prediction first stays within an accuracy band).

#### Worked Example: Vacuum Cup RUL

A vacuum gripper's cup health is tracked by the **vacuum build-up time** $t_b$ (time to reach the pick threshold). Healthy baseline: $t_b = 0.120$ s with within-subgroup standard deviation of 0.004 s. The functional failure threshold (above which cycle time targets or pick reliability are compromised) is $t_b = 0.200$ s.

Daily averages over the last 10 days (each point is the mean of that day's cycles), with cycle counts in thousands of cycles since cup installation, give a fitted line:

$$t_b(c) = 0.1195 + 0.00048\,c \quad (\text{s},\; c \text{ in thousands of cycles})$$

At the current age $c_0 = 90$ thousand cycles, the fitted value is $0.1195 + 0.00048\times 90 = 0.1627$ s. Remaining life to threshold:

$$\text{RUL} = \frac{0.200 - 0.1627}{0.00048} \approx 77.7 \text{ thousand cycles}$$

With a slope standard error of $0.00006$ s per thousand cycles, a pessimistic slope of $0.00048 + 1.28\times 0.00006 = 0.000557$ gives:

$$\text{RUL}_{\text{conservative}} \approx \frac{0.0373}{0.000557} \approx 67 \text{ thousand cycles}$$

At 10,000 cycles per day, the conservative RUL is about 6.7 days, so the replacement should be scheduled within the next week and aligned to a planned stop. This example uses only slope uncertainty. The full uncertainty also includes intercept uncertainty and the risk of accelerating wear, so in practice the interval should be widened or checked with a nonlinear model.

---

### Decision Logic and Maintenance Optimization

#### From Prediction to Action

A PdM decision weighs the cost of intervening too early (lost remaining life, downtime) against the cost of intervening too late (failure, scrap, secondary damage).

For a planned replacement at predicted age with RUL distribution $f_R(r)$ and a scheduling lead time $\ell$ (time needed to plan the intervention), schedule the replacement when:

$$P\bigl(\text{RUL} \le \ell\bigr) \ge p_{\text{act}}$$

where $p_{\text{act}}$ is a risk threshold set from the cost ratio of failure to planned replacement. A larger failure-to-planned cost ratio justifies a smaller $p_{\text{act}}$ (earlier action).

#### Decision Matrix

| Condition Estimate | RUL vs. Planning Lead Time | Action |
| --- | --- | --- |
| Healthy | Far beyond lead time | Continue; log |
| Degrading, within limits | Beyond lead time | Plan maintenance in a convenient window; order parts |
| Degrading | Comparable to lead time | Schedule at next planned stop; pre-stage spare tool |
| Near threshold | Shorter than lead time | Prompt replacement; consider reduced-speed or quality sort |
| Alarm | Immediate | Stop, contain suspect product, replace or repair |

#### Integration with Existing Maintenance

- **Hybrid with PM.** Retain usage-based replacement as a backstop, so that if the PdM system fails (sensor fault, model error), a maximum-life limit still protects quality. PdM can then extend or shorten intervals within bounded limits.
- **Link to spares.** A predicted replacement date triggers parts reservation and tool-pool rotation. See spare parts strategy.
- **Link to quality.** Connect alert levels to inspection frequency, so that elevated degradation increases sampling of product characteristics.
- **Closed-loop compensation.** In some processes (dispense pressure compensation for nozzle wear, torque or TCP offset updates), the control system can compensate for wear. Monitor the *compensation effort* itself as a degradation indicator, since a rising correction means the underlying wear continues even though output looks stable.

---

### Architecture and Deployment

```mermaid
flowchart LR
    A["Sensors: pressure, current, force, vibration"] --> B["PLC / robot controller / smart end-effector"]
    B --> C["Edge gateway: segmentation, features, anomaly flags"]
    C --> D["Time-series historian and data lake"]
    D --> E["Analytics platform: model training, RUL, fleet comparison"]
    E --> F["Dashboards and alerts"]
    E --> G["CMMS: auto work orders, spares reservation"]
    C --> H["Local HMI: operator alerts"]
    G --> I["Maintenance execution and as-found data"]
    I --> D
    E --> J["Model registry and versioning"]
    J --> C
```

Practical guidance:

- **Latency tiers.** Safety-relevant or fast-reacting checks (e.g., grip-loss detection) belong in the controller or PLC with deterministic timing. Trend and prognostic analytics can run at the edge or in the cloud without real-time constraints.
- **Model lifecycle management.** Version models, thresholds, and feature definitions, and tie each alert to the model version that produced it. A firmware or filter change can invalidate a baseline.
- **Cybersecurity and data governance.** Segment the OT network, authenticate gateways, and control which data leave the plant. Relevant frameworks include the IEC 62443 series for industrial automation security.
- **Interoperability.** Use common data models where possible (e.g., OPC UA companion specifications for robotics and machine data, ISO 13374 for condition-monitoring data processing architecture), though support varies across vendors.
- **Compute budget.** Prefer lightweight models at the edge (control charts, PCA, Isolation Forest, small autoencoders), and push heavy training to the platform.

---

### Validation, Metrics, and Economic Justification

#### Detection and Alert Metrics

| Metric | Definition | Interpretation |
| --- | --- | --- |
| Detection rate (recall) | Detected degradations ÷ actual degradations | Missed warnings |
| False alarm rate | False alerts per unit time or per 1000 cycles | Alarm fatigue |
| Precision | True alerts ÷ all alerts | Credibility |
| Detection lead time | Time from first alert to functional failure | Warning available for planning |
| Detection delay | Time from true onset to first alert | Sensitivity |

Evaluate on held-out tools and time periods, not random splits of cycles from the same tool, since consecutive cycles are highly correlated and random splitting inflates apparent accuracy.

#### Prognostic Metrics

Common measures include the mean absolute error of RUL at defined life fractions, the $\alpha$-$\lambda$ accuracy (fraction of predictions within $\pm\alpha$ of the true RUL at fraction $\lambda$ of life), and calibration of predicted intervals (do 80% intervals contain the truth about 80% of the time?).

#### Economic Evaluation

Compare strategies by cost per unit of operation. A simple expected-cost comparison:

$$C_{\text{PdM}} = C_{\text{sys}} + n_{\text{planned}}\,C_{p} + n_{\text{missed}}\,C_{f} + n_{\text{false}}\,C_{\text{fa}}$$

where $C_{\text{sys}}$ is the program cost (sensors, software, support), $C_p$ the cost of a planned intervention, $C_f$ the cost of a failure, and $C_{\text{fa}}$ the cost of a false alarm. PdM pays off when avoided failures and extended tool life outweigh program and false-alarm costs. For low-cost, non-critical wear parts, usage-based replacement is often cheaper than instrumenting for PdM. [Inference: break-even depends strongly on downtime cost and failure consequence, so each use case needs its own estimate.]

#### Pilot Approach

1. Choose one high-consequence, high-frequency failure mode (e.g., vacuum cup wear on a bottleneck line).
2. Instrument or tap existing signals and collect healthy baselines and several full-life trajectories.
3. Run in **shadow mode** (alerts logged but not acted upon) and compare predictions against actual replacements and inspection findings.
4. Tune thresholds and persistence rules, then move to advisory and finally to action mode.
5. Scale to other tools and failure modes after the economics and the false-alarm rate are demonstrated.

---

### Reference Implementation in Python

The code below implements cycle feature extraction for a vacuum signal, a conditioned baseline residual, EWMA and CUSUM monitoring with reset at maintenance, an anomaly detector (PCA T² / SPE), a linear-trend RUL with a conservative bound, and a decision rule. It uses NumPy, SciPy, and scikit-learn. Validate against known cases and the plant's own data before relying on it.

**Example**

```python
import numpy as np
from scipy import stats
from sklearn.decomposition import PCA
from sklearn.preprocessing import StandardScaler


# ---------- Feature extraction per cycle (vacuum vs. time) ----------
def vacuum_features(t, p, pick_threshold, hold_start):
    """t [s], p [kPa below ambient]. Returns build-up time, steady level, decay slope."""
    idx = np.argmax(p >= pick_threshold)
    build_time = t[idx] if p[idx] >= pick_threshold else np.nan
    hold = (t >= hold_start)
    level = p[hold].mean()
    slope = np.polyfit(t[hold], p[hold], 1)[0]            # kPa/s (negative = decay)
    return np.array([build_time, level, slope])


# ---------- Conditioned baseline: regress feature on covariates ----------
class ConditionedBaseline:
    def fit(self, X_cov, y):
        A = np.c_[np.ones(len(X_cov)), X_cov]
        self.coef_, *_ = np.linalg.lstsq(A, y, rcond=None)
        res = y - A @ self.coef_
        self.sigma_ = res.std(ddof=A.shape[1])
        return self

    def residual(self, X_cov, y):
        A = np.c_[np.ones(len(X_cov)), X_cov]
        return y - A @ self.coef_


# ---------- Memory-type monitors (reset at maintenance events) ----------
class EWMAMonitor:
    def __init__(self, mu0, sigma, lam=0.1, L=2.8):
        self.mu0, self.sigma, self.lam, self.L = mu0, sigma, lam, L
        self.reset()

    def reset(self):
        self.z, self.t = self.mu0, 0

    def update(self, x):
        self.t += 1
        self.z = self.lam * x + (1 - self.lam) * self.z
        w = self.L * self.sigma * np.sqrt(
            self.lam / (2 - self.lam) * (1 - (1 - self.lam) ** (2 * self.t)))
        return self.z, abs(self.z - self.mu0) > w


class CUSUMMonitor:
    def __init__(self, mu0, sigma, k=0.5, h=5.0):
        self.mu0, self.sigma, self.k, self.h = mu0, sigma, k, h
        self.reset()

    def reset(self):
        self.cp = self.cm = 0.0

    def update(self, x):
        self.cp = max(0.0, x - (self.mu0 + self.k * self.sigma) + self.cp)
        self.cm = max(0.0, (self.mu0 - self.k * self.sigma) - x + self.cm)
        return max(self.cp, self.cm) > self.h * self.sigma


# ---------- Multivariate anomaly detection: PCA with T2 and SPE ----------
class PCAMonitor:
    def __init__(self, n_components=2, alpha=0.01):
        self.nc, self.alpha = n_components, alpha

    def fit(self, X_healthy):
        self.sc = StandardScaler().fit(X_healthy)
        Z = self.sc.transform(X_healthy)
        self.pca = PCA(n_components=self.nc).fit(Z)
        T = self.pca.transform(Z)
        self.lam_ = self.pca.explained_variance_
        t2 = np.sum(T ** 2 / self.lam_, axis=1)
        spe = np.sum((Z - self.pca.inverse_transform(T)) ** 2, axis=1)
        self.t2_lim = np.quantile(t2, 1 - self.alpha)      # empirical limits
        self.spe_lim = np.quantile(spe, 1 - self.alpha)
        return self

    def score(self, X):
        Z = self.sc.transform(X)
        T = self.pca.transform(Z)
        t2 = np.sum(T ** 2 / self.lam_, axis=1)
        spe = np.sum((Z - self.pca.inverse_transform(T)) ** 2, axis=1)
        return t2, spe, (t2 > self.t2_lim) | (spe > self.spe_lim)


# ---------- Linear-trend RUL with conservative bound ----------
def linear_rul(cycles, hi, h_fail, quantile=0.10):
    cycles, hi = np.asarray(cycles, float), np.asarray(hi, float)
    res = stats.linregress(cycles, hi)
    c0 = cycles[-1]
    hi0 = res.intercept + res.slope * c0
    if res.slope <= 0:
        return {"rul": np.inf, "rul_conservative": np.inf, "slope": res.slope}
    rul = (h_fail - hi0) / res.slope
    # pessimistic slope at the chosen one-sided quantile
    z = stats.norm.ppf(1 - quantile)
    slope_hi = res.slope + z * res.stderr
    rul_c = max(0.0, (h_fail - hi0) / slope_hi)
    return {"rul": max(0.0, rul), "rul_conservative": rul_c, "slope": res.slope}


def maintenance_decision(rul_conservative, lead_time_cycles):
    if rul_conservative <= 0.5 * lead_time_cycles:
        return "STOP_AND_REPLACE"
    if rul_conservative <= lead_time_cycles:
        return "SCHEDULE_NEXT_STOP"
    return "CONTINUE"


# ---------- Usage with simulated data ----------
rng = np.random.default_rng(3)
n = 600
cycles = np.arange(n) * 150.0                           # cycles since cup install
payload = rng.choice([0.5, 1.0, 1.5], n)                # kg covariate
build = 0.100 + 0.015 * payload + 6e-7 * cycles + rng.normal(0, 0.003, n)

# Fit conditioned baseline on the first 100 healthy cycles
base = ConditionedBaseline().fit(payload[:100, None], build[:100])
resid = base.residual(payload[:, None], build)

ew = EWMAMonitor(mu0=0.0, sigma=base.sigma_, lam=0.1)
cs = CUSUMMonitor(mu0=0.0, sigma=base.sigma_)
first_ewma = first_cusum = None
for i, r in enumerate(resid):
    _, f1 = ew.update(r)
    f2 = cs.update(r)
    if f1 and first_ewma is None: first_ewma = i
    if f2 and first_cusum is None: first_cusum = i
print("First EWMA alarm at cycle:", None if first_ewma is None else int(cycles[first_ewma]))
print("First CUSUM alarm at cycle:", None if first_cusum is None else int(cycles[first_cusum]))

# RUL on the smoothed residual with a failure threshold of +0.050 s above baseline
k = 15
smooth = np.convolve(resid, np.ones(k) / k, mode="valid")
rul = linear_rul(cycles[k - 1:], smooth, h_fail=0.050)
print({kk: round(float(v), 1) for kk, v in rul.items() if kk != "slope"})
print("Decision:", maintenance_decision(rul["rul_conservative"], lead_time_cycles=20_000))

# Multivariate monitor on a three-feature vector
feat = np.c_[build, 60 - 1e-5 * cycles + rng.normal(0, 0.8, n),
             -0.05 - 2e-6 * cycles + rng.normal(0, 0.02, n)]
pm = PCAMonitor(2, alpha=0.01).fit(feat[:100])
_, _, flags = pm.score(feat)
print("PCA flagged cycles (last 100):", int(flags[-100:].sum()), "of 100")
```

**Output**

The script prints the cycle index at which the EWMA and CUSUM monitors first signal (both should fire well before the end of the simulated life, since wear adds a steady upward drift to the build-up time), a point and conservative RUL estimate in cycles, a maintenance decision derived from the lead time, and the number of PCA-flagged cycles in the last 100. Because the data are simulated with a fixed random seed, exact values depend on the seed and the simulated wear rate. In real use, thresholds and limits should come from validated healthy baselines, and the RUL should be accompanied by a full uncertainty treatment.

---

### Typical PdM Use Cases by End-Effector

| End-Effector | Health Indicator | Anomaly Method | Prognostic Approach | Action |
| --- | --- | --- | --- | --- |
| Vacuum gripper | Build-up time, hold-phase decay slope | EWMA/CUSUM on conditioned residual | Linear or exponential trend to threshold | Cup/filter replacement scheduled at next planned stop |
| Pneumatic gripper | Stroke time, supply pressure drop | Control chart on stroke time | Trend of stroke time | Seal kit, lubrication, leak repair |
| Electric gripper | Motor current at reference move, following error | PCA on current features | Wiener or linear model on current RMS | Lubrication, drive inspection |
| Spot-weld gun | Dynamic-resistance features | Profile monitoring vs. reference curve | Weld-count-based trend | Tip dressing or change |
| Dispensing head | Pressure per unit flow, bead width | CUSUM on pressure; vision features | Trend of pressure ratio | Nozzle clean/replace |
| Screwdriving spindle | Torque-angle curve distance | DTW/PCA on curves | Trend of curve distance | Bit change, spindle service |
| Deburring/abrasive head | Spindle current at constant feed | EWMA on current | Linear wear model | Abrasive replacement |
| Tool changer | Lock/unlock time, sensor chatter | Control chart on timing | Trend of lock time | Clean, lubricate, replace locking elements |

---

### Common Pitfalls

- **Starting from the data instead of the failure mode.** Collecting everything and hoping for insight rarely yields actionable PdM. Start with FMEA and P-F analysis.
- **Ignoring operating context.** Recipe, payload, speed, and supply pressure change signals as much as wear does. Condition the baseline.
- **Random train/test splits across correlated cycles.** This inflates accuracy. Split by tool and by time.
- **Too many false alarms.** Alarm fatigue erodes trust. Track false-alarm rate, use persistence rules, and tune against cost.
- **Treating sensor drift as tool degradation.** Monitor sensor health and include plausibility and cross-checks.
- **Not resetting memory statistics after maintenance.** Stale EWMA/CUSUM values flag the fresh tool.
- **Overreliance on black-box models with few failures.** Prefer physics-informed features, simple baselines, and shadow-mode validation.
- **Point-estimate RUL without uncertainty.** Operational decisions need intervals and conservative bounds.
- **No backstop.** Retain usage-based maximum-life limits so a PdM failure cannot lead to unbounded tool life.
- **Neglecting model and firmware change control.** Silent changes in filters, thresholds, or software invalidate baselines.
- **Instrumenting low-value parts.** Where failure consequence is low, simple replacement is often more economical than PdM.
- **Closing the loop without monitoring compensation.** When automatic compensation hides wear, the compensation effort is the true health signal.
- **Insufficient labeling of maintenance events.** Without accurate event records, models cannot be validated or improved.

---

### Standards and References

Confirm current editions and applicability for the industry and customer.

- ISO 17359 (condition monitoring and diagnostics of machines: general guidelines)
- ISO 13374 series (condition monitoring and diagnostics: data processing, communication and presentation)
- ISO 13379 (data interpretation and diagnostics techniques) and ISO 13381 (prognostics)
- ISO 20958 (condition monitoring of electrical signature analysis for three-phase induction motors)
- ISO 10816 / ISO 20816 series (mechanical vibration evaluation of machines)
- ISO 14224 (collection and exchange of reliability and maintenance data for equipment)
- ISO 55000 series (asset management)
- IEC 62443 series (industrial automation and control systems security)
- SAE JA1011 / JA1012 and IEC 60300-3-11 (Reliability-Centered Maintenance)
- Jardine, A.K.S., Lin, D., and Banjevic, D., "A review on machinery diagnostics and prognostics implementing condition-based maintenance," *Mechanical Systems and Signal Processing*
- Lei, Y. et al., "Machinery health prognostics: A systematic review from data acquisition to RUL prediction," *Mechanical Systems and Signal Processing*
- Randall, R.B., *Vibration-based Condition Monitoring*, and Si, X.-S. et al., "Remaining useful life estimation: a review on the statistical data driven approaches," *European Journal of Operational Research*
- Manufacturer documentation for the specific grippers, vacuum components, welding equipment, spindles, and tool changers, including any built-in diagnostic features

---

**Key Points**

- Build PdM from failure modes outward: identify the symptom, the signal that carries it, the P-F interval, and the action it enables.
- Segment data per cycle and phase, tag every record with tool ID, recipe, and cycle count since maintenance, and condition baselines on operating context.
- Use control charts and multivariate methods on healthy baselines for detection, rule-based and data-driven methods for diagnosis, and degradation models with uncertainty for RUL.
- Report RUL as an interval, schedule on a conservative bound, and keep usage-based limits as a backstop.
- Validate on held-out tools in shadow mode, track false alarms and lead time, and justify each use case economically.
- Treat sensors, models, and thresholds as controlled assets with their own health monitoring and change control.

**Conclusion**

Predictive maintenance for end-effectors converts the continuous stream of cycle-level sensor data into advance warning, a diagnosis, and a forecast of remaining life. It works best when it is anchored in failure modes, uses context-conditioned baselines, combines physics-informed health indicators with statistical monitoring and prognostic models, and feeds a clear decision process linked to spares, quality, and planned downtime. Because failure data are scarce and behavior varies by tool, process, and installation, thresholds, models, and economic assumptions should be validated through shadow-mode trials on the specific equipment before they drive maintenance actions.

**Related Topics**

- Condition monitoring signal processing: envelope analysis, order tracking, and wavelets
- Weibull analysis and life-data modeling for wear components
- Prognostics with particle filters and Wiener process models
- Anomaly detection with autoencoders for curve and waveform data
- Torque-angle and dynamic-resistance profile monitoring
- Preventive maintenance scheduling and hybrid PM/PdM strategies
- Wear parts inventory and spare parts strategy
- Edge analytics and industrial data architectures (OPC UA, MQTT)
- Digital twins for end-effector health and simulation-based prognostics
- Measurement System Analysis for in-process sensors