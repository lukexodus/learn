## Time Domain Analysis Techniques

### Overview

Time domain analysis examines a signal directly as it evolves over time, computing statistical descriptors from the raw waveform amplitude values without transforming into frequency space. These techniques are computationally inexpensive, require no assumptions about signal periodicity or stationarity, and often serve as the first-pass screening layer in a PdM pipeline — flagging general condition changes before more computationally intensive frequency-domain or envelope analysis is applied to diagnose the specific fault mechanism.

### Fundamental Statistical Descriptors

#### Mean and DC Offset

$$\bar{x} = \frac{1}{N}\sum_{i=1}^{N} x_i$$

**Key Points**

- The mean (average) value represents the signal's DC component; for AC-coupled sensors (piezoelectric accelerometers, IEPE sensors), the mean of a vibration signal is expected to be approximately zero, and a persistent non-zero mean can indicate sensor bias drift, a grounding/wiring issue, or in some cases a genuine DC-coupled measurement of interest (e.g., MEMS accelerometer tilt/orientation sensing).

#### Root Mean Square (RMS)

$$RMS = \sqrt{\frac{1}{N}\sum_{i=1}^{N} x_i^2}$$

**Key Points**

- RMS represents the signal's overall energy content and is one of the most widely used single-number vibration severity metrics, forming the basis of standards such as ISO 10816/20816, which define RMS velocity severity zones for different machine classes.
- RMS is a relatively stable, low-noise-sensitivity metric well suited to general trending of overall machine condition, but it is not diagnostic on its own — an elevated RMS value indicates something has changed, but does not by itself indicate which fault mechanism is responsible, motivating the use of additional time-domain shape metrics and frequency-domain analysis for diagnosis.

#### Peak and Peak-to-Peak

**Key Points**

- **Peak amplitude** captures the maximum instantaneous magnitude of the signal (positive or negative), sensitive to short-duration high-amplitude events (impacts) that RMS, being an averaging metric, may under-represent if such events are brief relative to the total measurement window.
- **Peak-to-peak** (difference between maximum and minimum values) is commonly used in displacement measurement (e.g., shaft relative displacement in fluid-film bearings via proximity probes), where the full mechanical excursion range is the diagnostically relevant quantity per API 670 and related machinery protection standards.

### Higher-Order Statistical Shape Descriptors

#### Crest Factor

$$CF = \frac{Peak}{RMS}$$

**Key Points**

- Crest factor characterizes the "peakiness" of a signal relative to its overall energy: a signal with occasional sharp impacts riding on a low overall energy baseline (characteristic of an early-stage, localized bearing defect) produces a high crest factor, while a signal with more uniformly distributed energy (characteristic of general wear, imbalance, or a more advanced/widespread bearing defect where impacting becomes more continuous) produces a lower crest factor.
- **[Inference]** Crest factor trending over the life of a developing bearing defect often shows a characteristic pattern — rising as discrete impacting begins, then declining again as the defect becomes more severe and impacting becomes more continuous/less discrete — though this pattern and its specific timing are influenced by defect type, load, and speed, and should not be treated as a rigid universal timeline for every bearing failure.

#### Kurtosis

$$Kurtosis = \frac{\frac{1}{N}\sum_{i=1}^{N}(x_i - \bar{x})^4}{\left(\frac{1}{N}\sum_{i=1}^{N}(x_i - \bar{x})^2\right)^2}$$

**Key Points**

- Kurtosis measures the "tailedness" of the signal's amplitude distribution — a Gaussian (normal) distribution has a kurtosis of 3 (or 0, under the "excess kurtosis" convention that subtracts 3 as a baseline); values significantly above this baseline indicate a distribution with heavier tails, i.e., more frequent extreme/outlier values than a normal distribution would produce.
- Elevated kurtosis is a well-established indicator of impulsive, impact-driven signal content (early-stage bearing defects, gear tooth chipping) since these fault mechanisms produce occasional sharp impacts against a comparatively quiet baseline — exactly the "heavy tail, low overall spread" signature kurtosis is designed to detect.
- **[Inference]** Similar to crest factor, kurtosis often trends non-monotonically over the progression of certain fault types (rising with onset of discrete impacting, then declining as damage becomes widespread/continuous), making it — like crest factor — most reliable as an early-warning indicator rather than a metric that reliably tracks fault severity monotonically across the full degradation life of the component.

#### Skewness

$$Skewness = \frac{\frac{1}{N}\sum_{i=1}^{N}(x_i - \bar{x})^3}{\left(\frac{1}{N}\sum_{i=1}^{N}(x_i - \bar{x})^2\right)^{3/2}}$$

**Key Points**

- Skewness measures the asymmetry of the signal's amplitude distribution; a symmetric distribution (like an undamaged, balanced rotating machine's vibration signal) has skewness near zero, while asymmetric fault mechanisms (e.g., certain rubbing conditions, or asymmetric shaft/coupling faults) can introduce measurable skewness.
- Skewness is generally used less frequently as a primary diagnostic metric compared to kurtosis and crest factor in mainstream industrial vibration analysis practice, though it remains a documented and occasionally useful supplementary time-domain feature. [Inference] Its relative underuse compared to kurtosis likely reflects that fewer common fault mechanisms produce a strongly asymmetric signature compared to the impulsive, symmetric-but-heavy-tailed signature that kurtosis is well-suited to detect.

#### Shape Factor and Impulse Factor

$$Shape\ Factor = \frac{RMS}{\frac{1}{N}\sum|x_i|}, \qquad Impulse\ Factor = \frac{Peak}{\frac{1}{N}\sum|x_i|}$$

**Key Points**

- These metrics normalize peak and RMS values against the mean absolute amplitude rather than against each other directly, providing alternative formulations of the "peakiness" concept that crest factor also captures, occasionally used as supplementary or alternative features in machine learning feature sets for fault classification.

### Autocorrelation

$$R_{xx}(\tau) = \frac{1}{N}\sum_{i=1}^{N-\tau} x_i \cdot x_{i+\tau}$$

**Key Points**

- Autocorrelation measures the similarity of a signal to a time-shifted copy of itself, revealing periodicities in the signal directly in the time domain without requiring an explicit frequency-domain transform.
- Useful for detecting a signal's fundamental periodicity (e.g., confirming a suspected repetition rate corresponding to a shaft rotation or gear mesh period) and can help distinguish genuinely periodic fault-related components from random broadband noise, which will show a rapidly decaying autocorrelation compared to a periodic signal's more sustained, repeating autocorrelation pattern.

### Time Synchronous Averaging (TSA)

TSA averages multiple consecutive vibration cycles, synchronized precisely to a shaft's rotational position (via a once-per-revolution tachometer or key-phasor reference signal), to isolate signal content synchronous with that specific shaft while suppressing non-synchronous noise and signal content from other shafts/components.

**Key Points**

- Since random noise and non-synchronous signal content tend to average toward zero across many synchronized averages while the synchronous (shaft-locked) signal content reinforces, TSA can substantially improve the signal-to-noise ratio for detecting subtle faults on a specific shaft, particularly valuable in gearboxes with multiple shafts running at different speeds where signals from different shafts would otherwise overlap and obscure one another in a standard (non-synchronized) measurement.
- TSA is a foundational preprocessing step for several more advanced gear diagnostic techniques (e.g., residual signal analysis, which subtracts the expected/healthy gear mesh pattern from the TSA signal to highlight anomalous residual content indicative of a developing gear fault).

### Time-Domain Feature Comparison Summary

| Feature | Sensitive To | Typical PdM Use |
| --- | --- | --- |
| RMS | Overall signal energy | General severity trending (ISO 10816/20816-aligned) |
| Peak / Peak-to-Peak | Short-duration high-amplitude events | Impact detection, shaft displacement (proximity probes) |
| Crest Factor | Ratio of peak to overall energy ("peakiness") | Early-stage bearing/gear fault detection |
| Kurtosis | Tail heaviness of amplitude distribution | Early-stage impulsive fault detection (bearings, gear chipping) |
| Skewness | Distribution asymmetry | Supplementary feature, asymmetric fault conditions |
| Autocorrelation | Periodicity/self-similarity over time lag | Confirming periodic fault signatures, noise vs. signal discrimination |
| Time Synchronous Average | Shaft-synchronous signal content | Gear/shaft-specific fault isolation in multi-shaft systems |

### Time Domain Feature Extraction Pipeline

```mermaid
flowchart TD
    A[Raw Sensor Waveform] --> B{Feature Category}
    B -->|Basic Statistics| C[Mean, RMS, Peak, Peak-to-Peak]
    B -->|Shape Descriptors| D[Crest Factor, Kurtosis, Skewness]
    B -->|Periodicity Analysis| E[Autocorrelation]
    B -->|Shaft-Synchronous Isolation| F[Time Synchronous Averaging]
    F --> G[Residual Signal Analysis]
    C --> H[Overall Severity Trend]
    D --> I[Early-Stage Impulsive Fault Indicator]
    E --> J[Periodicity Confirmation]
    G --> K[Shaft/Gear-Specific Fault Isolation]
    H --> L[PdM Feature Store]
    I --> L
    J --> L
    K --> L
```

### Kurtosis and Crest Factor Trend Illustration (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 300">
<text x="400" y="25" font-size="16" font-weight="bold" text-anchor="middle" fill="#111">Non-Monotonic Trend of Kurtosis/Crest Factor Over Fault Progression (svg_diagram)</text>
<line x1="80" y1="250" x2="720" y2="250" stroke="#333" stroke-width="2" />
<line x1="80" y1="250" x2="80" y2="50" stroke="#333" stroke-width="2" />
<text x="400" y="280" font-size="12" text-anchor="middle">Time / Fault Progression</text>
<text x="35" y="150" font-size="12" text-anchor="middle" transform="rotate(-90,35,150)">Metric Value</text>
<path d="M 90,220 L 200,215 L 280,120 L 350,90 L 420,140 L 500,190 L 600,215 L 700,225" stroke="#b33" stroke-width="2.5" fill="none" />
<text x="350" y="80" font-size="11" fill="#b33" text-anchor="middle">Kurtosis / Crest Factor</text>
<path d="M 90,240 L 200,235 L 300,220 L 400,190 L 500,150 L 600,110 L 700,80" stroke="#357" stroke-width="2.5" fill="none" />
<text x="620" y="70" font-size="11" fill="#357" text-anchor="middle">RMS (monotonic overall trend)</text>

<text x="200" y="270" font-size="10" text-anchor="middle" fill="#666">Onset</text>

<text x="420" y="270" font-size="10" text-anchor="middle" fill="#666">Progression</text>

<text x="650" y="270" font-size="10" text-anchor="middle" fill="#666">Severe/Widespread</text>

</svg>

**Related Topics**

- ISO 10816/20816 RMS Velocity Severity Zones for Rotating Machinery
- Time Synchronous Averaging and Residual Signal Analysis for Gearbox Diagnostics
- Statistical Distribution Analysis and Higher-Order Moments in Signal Processing
- Envelope Analysis as a Complement to Time-Domain Impulsive Fault Detection
- Feature Engineering for Machine Learning-Based Fault Classification
- API 670 Shaft Displacement Measurement and Peak-to-Peak Severity Criteria