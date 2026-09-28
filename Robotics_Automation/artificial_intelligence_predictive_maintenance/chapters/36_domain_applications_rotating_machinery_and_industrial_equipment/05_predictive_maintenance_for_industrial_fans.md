## Predictive Maintenance for Industrial Fans

### Overview

Industrial fans (centrifugal, axial, and inline units used in HVAC, ventilation, cooling towers, and process exhaust systems) are high-duty-cycle rotating assets whose failure modes are well characterized by vibration, thermal, and acoustic signatures. Predictive maintenance (PdM) for fans combines condition monitoring sensors with machine learning models to estimate remaining useful life (RUL) and detect incipient faults before unplanned downtime or catastrophic bearing/blade failure occurs.

### Fan Failure Modes

- **Bearing degradation**: Progresses through spalling, pitting, and cage wear; dominant driver of unplanned fan failures.
- **Imbalance**: Caused by dust/debris accumulation on blades, erosion, or manufacturing wear; manifests as elevated 1x running-speed vibration.
- **Misalignment**: Shaft-to-motor coupling misalignment produces 1x and 2x harmonics with distinct phase relationships.
- **Belt wear/slippage** (belt-driven fans): Produces sub-synchronous frequency components tied to belt length and pulley ratio.
- **Blade fouling and erosion**: Gradual efficiency loss, detectable via airflow/pressure differential trends rather than vibration alone.
- **Resonance and structural looseness**: Amplifies at specific frequencies tied to mounting structure natural frequency.

### Sensing Architecture

**Key Points:**

- Accelerometers (piezoelectric, 3-axis) mounted at drive-end and non-drive-end bearing housings for vibration spectra.
- Temperature sensors (RTD or thermocouple) at bearing housings and motor windings.
- Acoustic emission sensors for early-stage bearing spall detection (higher frequency range than standard vibration).
- Current/power sensors (motor current signature analysis, MCSA) as a low-cost proxy when direct vibration sensors are impractical.
- Differential pressure and airflow sensors for aerodynamic performance degradation (fouling, blade damage).
- Tachometer or once-per-revolution (OPR) sensor for accurate order tracking under variable-speed operation (VFD-driven fans).

```mermaid
flowchart LR
    A[Vibration Accelerometers] --> E[Edge Data Acquisition]
    B[Bearing Temp RTD] --> E
    C[Motor Current MCSA] --> E
    D[Differential Pressure] --> E
    E --> F[Feature Extraction]
    F --> G[Time Domain Features]
    F --> H[Frequency Domain FFT]
    F --> I[Envelope Spectrum]
    G --> J[ML Model]
    H --> J
    I --> J
    J --> K[Fault Classification and RUL Estimate]
    K --> L[CMMS Work Order Trigger]
```

### Feature Engineering

**Time-domain features** (computed per sampling window):

$$\text{RMS} = \sqrt{\frac{1}{N}\sum_{i=1}^{N} x_i^2}$$



$$\text{Kurtosis} = \frac{\frac{1}{N}\sum_{i=1}^{N}(x_i - \bar{x})^4}{\left(\frac{1}{N}\sum_{i=1}^{N}(x_i - \bar{x})^2\right)^2}$$

- **RMS**: Tracks overall vibration energy; trends upward with general wear.
- **Kurtosis**: Sensitive to impulsive events (bearing spalls); baseline near 3 for Gaussian noise, spikes with defect impacting.
- **Crest factor**: Peak-to-RMS ratio, an early indicator of localized bearing defects before RMS rises significantly.
- **Peak-to-peak amplitude**, **skewness**, **shape factor**: supplementary statistical descriptors.

**Frequency-domain features**:

- FFT-derived amplitude at characteristic bearing fault frequencies: BPFO (ball pass frequency outer race), BPFI (inner race), BSF (ball spin frequency), FTF (fundamental train frequency), computed from bearing geometry and shaft speed.
- Order tracking (amplitude at 1x, 2x, 3x running speed) for imbalance/misalignment discrimination.
- Envelope spectrum (Hilbert transform demodulation) to expose bearing defect frequencies masked by structural resonance.

$$\text{BPFO} = \frac{n}{2} f_r \left(1 - \frac{d}{D}\cos\phi\right)$$

where $n$ is the number of rolling elements, $f_r$ is shaft rotational frequency, $d$ is ball diameter, $D$ is pitch diameter, and $\phi$ is the contact angle.

### Model Architectures

**Anomaly detection (unsupervised)**:

- Autoencoders trained on healthy-state vibration/thermal features; reconstruction error above a control-limit threshold flags anomalies.
- Isolation Forest or One-Class SVM on engineered feature vectors for tabular sensor data with limited labeled failures.

**Fault classification (supervised)**:

- Gradient-boosted trees (XGBoost, LightGBM) on engineered time/frequency features when labeled fault data exists across bearing/imbalance/misalignment categories.
- 1D CNNs applied directly to raw or lightly preprocessed vibration waveforms, learning fault signatures without manual feature engineering.

**RUL estimation**:

- LSTM or Temporal Convolutional Networks (TCN) on multivariate sensor time series, trained against run-to-failure datasets, outputting a degradation curve.
- Cox proportional hazards or Weibull-based survival models when failure event data is sparse but censored run-time data is abundant. [Inference: Weibull-based approaches are commonly favored in industrial fan PdM literature because bearing wear follows a well-documented Weibull-distributed failure pattern, though the specific shape parameter is asset- and lubrication-dependent.]

### Example: Feature Extraction Pipeline (Python)

```python
import numpy as np
from scipy.fft import rfft, rfftfreq
from scipy.stats import kurtosis

def extract_features(signal, fs, shaft_freq):
    n = len(signal)
    rms = np.sqrt(np.mean(signal**2))
    kurt = kurtosis(signal, fisher=False)
    crest_factor = np.max(np.abs(signal)) / rms

    # Frequency domain
    freqs = rfftfreq(n, d=1/fs)
    spectrum = np.abs(rfft(signal)) / n

    def band_energy(f_center, tol=2.0):
        mask = (freqs > f_center - tol) & (freqs < f_center + tol)
        return np.sum(spectrum[mask])

    order_1x = band_energy(shaft_freq)
    order_2x = band_energy(2 * shaft_freq)

    return {
        "rms": rms,
        "kurtosis": kurt,
        "crest_factor": crest_factor,
        "order_1x_amp": order_1x,
        "order_2x_amp": order_2x,
    }
```

**Output**: A feature dictionary per time window, suitable as input rows for the classification or anomaly-detection model.

### Deployment Architecture

```mermaid
flowchart TD
    A[Fan-Mounted Sensors] --> B[Edge Gateway]
    B --> C{Preprocessing}
    C --> D[Local Feature Store]
    C --> E[Cloud Ingestion MQTT/OPC-UA]
    E --> F[Time-Series Database]
    F --> G[Batch Model Training]
    F --> H[Real-Time Inference Service]
    H --> I[Alert/RUL Dashboard]
    I --> J[CMMS Integration]
    G --> H
```

- Edge preprocessing reduces bandwidth by transmitting extracted features rather than raw high-frequency waveforms, though raw waveform buffers are typically retained locally for diagnostic replay.
- Industrial protocols (OPC-UA, Modbus, MQTT) bridge sensor gateways to cloud/on-prem time-series databases (InfluxDB, TimescaleDB).
- Inference services expose fault scores and RUL estimates to a CMMS (Computerized Maintenance Management System) for automated work-order generation.

### Threshold Setting and Alerting

- **ISO 10816 / ISO 20816** vibration severity standards provide baseline zone thresholds (A/B/C/D) for general machinery classes, commonly adapted as a starting point for fan-specific control limits.
- Statistical process control (SPC) limits (e.g., mean ± 3σ of the healthy baseline) are often preferred over fixed standard thresholds since fan operating envelopes vary by installation, duct static pressure, and mounting structure.
- Alerting should escalate through severity tiers (watch, warning, critical) rather than a single binary threshold, reducing alarm fatigue.

### Practical Considerations

- **Variable-speed fans (VFD-driven)**: Order tracking (frequency normalized to shaft speed) is required instead of fixed-frequency analysis, since fault frequencies shift proportionally with operating speed.
- **Data labeling scarcity**: Run-to-failure datasets for fans are rare in most facilities; semi-supervised or unsupervised anomaly detection is frequently the practical starting point until sufficient failure history accumulates.
- **Sensor placement**: Accelerometer readings are highly sensitive to mounting location and orientation; inconsistent placement across sensor replacements can introduce feature drift unrelated to actual asset condition.
- Behavior of any specific PdM model in production may vary with installation-specific noise, sensor calibration drift, and duct/structural resonance not present in training data.

### SVG: Bearing Fault Frequency Spectrum (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320">
<rect x="0" y="0" width="640" height="320" fill="#ffffff" />
<text x="320" y="20" font-size="14" text-anchor="middle" font-family="sans-serif" font-weight="bold">Bearing Fault Frequency Spectrum (svg_diagram)</text>
<line x1="50" y1="270" x2="600" y2="270" stroke="#333" stroke-width="1.5" />
<line x1="50" y1="270" x2="50" y2="40" stroke="#333" stroke-width="1.5" />
<text x="325" y="300" font-size="12" text-anchor="middle" font-family="sans-serif">Frequency (Hz)</text>
<text x="20" y="160" font-size="12" text-anchor="middle" font-family="sans-serif" transform="rotate(-90 20 160)">Amplitude</text>
<line x1="120" y1="270" x2="120" y2="230" stroke="#2563eb" stroke-width="3" />
<text x="120" y="285" font-size="10" text-anchor="middle" font-family="sans-serif">1x</text>
<line x1="190" y1="270" x2="190" y2="250" stroke="#2563eb" stroke-width="3" />
<text x="190" y="285" font-size="10" text-anchor="middle" font-family="sans-serif">2x</text>
<line x1="300" y1="270" x2="300" y2="130" stroke="#dc2626" stroke-width="3" />
<text x="300" y="285" font-size="10" text-anchor="middle" font-family="sans-serif">BPFO</text>
<line x1="380" y1="270" x2="380" y2="180" stroke="#dc2626" stroke-width="3" />
<text x="380" y="285" font-size="10" text-anchor="middle" font-family="sans-serif">BPFI</text>
<line x1="460" y1="270" x2="460" y2="255" stroke="#16a34a" stroke-width="3" />
<text x="460" y="285" font-size="10" text-anchor="middle" font-family="sans-serif">BSF</text>
<rect x="290" y="120" width="100" height="70" fill="none" stroke="#dc2626" stroke-dasharray="4,3" />
<text x="340" y="110" font-size="10" text-anchor="middle" font-family="sans-serif" fill="#dc2626">Defect sidebands</text>
</svg>

**Next Steps:**

- Vibration Analysis Fundamentals for Rotating Machinery
- Motor Current Signature Analysis (MCSA) for Induction Motors
- Survival Analysis Models for Remaining Useful Life Estimation
- Edge Computing Architectures for Industrial IoT Sensor Networks
- Bearing Defect Frequency Calculation and Envelope Analysis
- CMMS Integration Patterns for Automated Work Order Generation