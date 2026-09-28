## Predictive Maintenance for Bearings


### Overview

Predictive maintenance for bearings addresses the domain-specific application of condition monitoring and machine learning to rolling-element bearings, among the most common and well-studied failure-prone components in rotating machinery. Bearing failures are estimated in reliability engineering literature to account for a substantial proportion of rotating machinery failures, making bearing-specific predictive maintenance one of the most mature and widely deployed applications of the general methodologies (attention visualization, uncertainty quantification, scheduling, risk prioritization) covered throughout this curriculum. This topic grounds those general methods in the specific physics, failure modes, and signal-processing conventions particular to bearing diagnostics.

### Key Points

- Bearing degradation follows well-characterized physical failure modes (fatigue spalling, wear, corrosion, electrical erosion, lubrication failure) each producing distinguishable vibration and thermal signatures, providing strong domain-specific inductive bias that specialized bearing diagnostic methods exploit.
- Bearing fault frequencies are analytically derivable from bearing geometry, giving bearing diagnostics an unusually strong physics-based foundation relative to many other predictive maintenance domains where failure signatures must be learned largely empirically.
- [Inference] This strong physical grounding means bearing predictive maintenance benefits particularly from hybrid physics-informed approaches that combine analytically-derived fault frequencies with data-driven anomaly detection, rather than relying purely on end-to-end learned models as is more common in domains lacking comparable analytical structure.
- Vibration analysis remains the dominant condition-monitoring modality for bearings, though acoustic emission, oil analysis (for lubricated bearings), and thermal monitoring provide complementary and sometimes earlier-warning signals.
- The well-established nature of bearing fault frequency analysis makes bearings a common benchmark domain for validating new ML architectures (attention-based models, deep learning classifiers) in the broader predictive maintenance literature, given the availability of public bearing fault datasets (e.g., CWRU, IMS, PRONOSTIA/FEMTO).

### Bearing Failure Modes

```mermaid
flowchart TD
    A[Bearing Failure Modes] --> B[Fatigue Spalling]
    A --> C[Wear]
    A --> D[Corrosion]
    A --> E[Electrical Erosion]
    A --> F[Lubrication Failure]
    A --> G[Overload / Brinelling]
    B --> B1[Subsurface fatigue crack propagation to surface, cyclic loading]
    C --> C1[Abrasive/adhesive material loss, often from contamination]
    D --> D1[Moisture or chemical exposure, often lubrication-related]
    E --> E1[Current passage through bearing, e.g. from VFD-driven motors]
    F --> F1[Insufficient or degraded lubricant, increased friction and heat]
    G --> G1[Static indentation from excessive load or impact]
```

### Bearing Fault Characteristic Frequencies

The defining analytical tool in bearing diagnostics: given bearing geometry and shaft rotational speed, the frequency at which a fault at a specific bearing location produces a repeating impact signature is analytically derivable:

$$BPFO = \frac{n}{2} f_r \left(1 - \frac{d}{D}\cos\phi\right) \quad \text{(Ball Pass Frequency, Outer race)}$$



$$BPFI = \frac{n}{2} f_r \left(1 + \frac{d}{D}\cos\phi\right) \quad \text{(Ball Pass Frequency, Inner race)}$$



$$BSF = \frac{D}{2d} f_r \left[1 - \left(\frac{d}{D}\cos\phi\right)^2\right] \quad \text{(Ball Spin Frequency)}$$



$$FTF = \frac{f_r}{2}\left(1 - \frac{d}{D}\cos\phi\right) \quad \text{(Fundamental Train Frequency, cage)}$$

where $n$ is the number of rolling elements, $f_r$ is shaft rotational frequency, $d$ is rolling element diameter, $D$ is pitch diameter, and $\phi$ is the contact angle. A spectral peak appearing at or near one of these frequencies (and its harmonics) in the vibration signal is diagnostic of a fault at the corresponding bearing component.

```python
import numpy as np

def bearing_fault_frequencies(n_balls, ball_diameter, pitch_diameter,
                                contact_angle_deg, shaft_freq_hz):
    phi = np.radians(contact_angle_deg)
    ratio = (ball_diameter / pitch_diameter) * np.cos(phi)

    bpfo = (n_balls / 2) * shaft_freq_hz * (1 - ratio)
    bpfi = (n_balls / 2) * shaft_freq_hz * (1 + ratio)
    bsf = (pitch_diameter / (2 * ball_diameter)) * shaft_freq_hz * (1 - ratio ** 2)
    ftf = (shaft_freq_hz / 2) * (1 - ratio)

    return {"BPFO": bpfo, "BPFI": bpfi, "BSF": bsf, "FTF": ftf}

freqs = bearing_fault_frequencies(
    n_balls=9, ball_diameter=7.94, pitch_diameter=39.04,
    contact_angle_deg=0, shaft_freq_hz=29.95,  # ~1797 RPM
)
```

### Illustration: Bearing Anatomy and Fault Locations (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 320">
<text x="250" y="20" text-anchor="middle" font-size="14" font-weight="bold" font-family="sans-serif">Rolling Element Bearing Anatomy (svg_diagram)</text>
<circle cx="250" cy="170" r="120" fill="none" stroke="#1e3a8a" stroke-width="8" />
<text x="250" y="60" text-anchor="middle" font-size="10" font-family="sans-serif" fill="#1e3a8a">Outer Race</text>
<circle cx="250" cy="170" r="60" fill="none" stroke="#7c3aed" stroke-width="8" />
<text x="250" y="230" text-anchor="middle" font-size="10" font-family="sans-serif" fill="#7c3aed">Inner Race</text>
<circle cx="250" cy="90" r="14" fill="#dc2626" />
<circle cx="313" cy="130" r="14" fill="#dc2626" />
<circle cx="313" cy="210" r="14" fill="#dc2626" />
<circle cx="250" cy="250" r="14" fill="#dc2626" />
<circle cx="187" cy="210" r="14" fill="#dc2626" />
<circle cx="187" cy="130" r="14" fill="#dc2626" />
<text x="360" y="130" font-size="9" font-family="sans-serif" fill="#dc2626">Rolling Elements</text>
<circle cx="313" cy="130" r="4" fill="#000" />
<text x="400" y="60" font-size="9" font-family="sans-serif">Fault sites:</text>
<circle cx="313" cy="65" r="3" fill="#000" />
<text x="405" y="70" font-size="8" font-family="sans-serif">Outer race spall</text>
<circle cx="250" cy="230" r="3" fill="#f59e0b" />
<text x="405" y="235" text-anchor="start" font-size="8" font-family="sans-serif">Inner race spall (rotates with shaft)</text>
</svg>

### Signal Processing Pipeline

```mermaid
flowchart TD
    A[Raw vibration signal, accelerometer] --> B[Preprocessing: filtering, denoising]
    B --> C[Feature domain selection]
    C --> D[Time domain: RMS, kurtosis, crest factor]
    C --> E[Frequency domain: FFT, envelope spectrum]
    C --> F[Time-frequency domain: wavelet, STFT, spectrogram]
    D --> G[Feature vector / spectrogram image]
    E --> G
    F --> G
    G --> H[Predictive model: classification, RUL regression, or anomaly detection]
```

**Time-domain features**: statistical moments capturing overall vibration energy and impulsiveness — RMS (overall energy level), kurtosis (impulsiveness, sensitive to early-stage spalling's sharp impacts), and crest factor (peak-to-RMS ratio), all computationally cheap and useful as first-pass health indicators feeding directly into the condition-based maintenance threshold policies.

**Envelope analysis (amplitude demodulation)**

The standard specialized technique for bearing fault detection: since bearing faults produce high-frequency resonance excitation modulated by the low-frequency fault characteristic frequency, envelope analysis band-pass filters around a resonance frequency, extracts the envelope via Hilbert transform, then computes the FFT of the envelope to reveal the fault frequency clearly, which is often obscured in the raw spectrum by other machine vibration components:

```python
import numpy as np
from scipy.signal import hilbert, butter, filtfilt

def envelope_spectrum(signal, fs, band=(2000, 5000)):
    b, a = butter(4, [band[0] / (fs / 2), band[1] / (fs / 2)], btype="band")
    filtered = filtfilt(b, a, signal)
    envelope = np.abs(hilbert(filtered))
    envelope_fft = np.abs(np.fft.rfft(envelope - envelope.mean()))
    freqs = np.fft.rfftfreq(len(envelope), 1 / fs)
    return freqs, envelope_fft
```

**Time-frequency representations**: wavelet transforms and short-time Fourier transform spectrograms capture non-stationary vibration behavior, particularly relevant for variable-speed operation where fault frequencies shift over time and a single static FFT is insufficient.

### Machine Learning Approaches Applied to Bearings

| Approach | Typical Input | Notes |
| --- | --- | --- |
| CNN on spectrogram/scalogram images | Time-frequency image representation | Leverages image-classification architectures; connects to Vision Transformer attention visualization discussed earlier when using attention-based variants |
| 1D CNN on raw or lightly-processed vibration signal | Raw time-series waveform | Avoids manual feature engineering, learns discriminative features directly |
| RNN/LSTM/Transformer on feature sequences | Extracted feature time series (RMS, kurtosis trends over time) | Suited to RUL regression given sequential degradation trend |
| Physics-informed hybrid models | Analytically-derived fault frequency features + learned residual features | [Inference] Combines the strong physical prior with data-driven flexibility, generally improving generalization when training data covers limited failure instances |

### Bearing RUL Estimation

Bearing degradation is frequently modeled via a health indicator trend extracted from vibration features, feeding directly into the RUL estimation and uncertainty quantification methods covered earlier:

```mermaid
flowchart LR
    A[Vibration signal] --> B[Extract health indicator: RMS, kurtosis, or learned embedding]
    B --> C[Fit degradation trend model]
    C --> D[Project trend to failure threshold]
    D --> E[RUL estimate with uncertainty interval]
    E --> F[Feed into CBM policy threshold or maintenance scheduling]
```

Public benchmark datasets such as PRONOSTIA/FEMTO-Bearing provide full run-to-failure vibration trajectories specifically to support RUL model development and benchmarking, given the practical difficulty of collecting comparable failure-to-completion data in real industrial settings without incurring the very failures predictive maintenance aims to avoid.

### Illustration: Bearing Degradation Stages and Vibration Signature (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 280">
<text x="340" y="20" text-anchor="middle" font-size="14" font-weight="bold" font-family="sans-serif">Bearing Degradation Stages (svg_diagram)</text>
<line x1="60" y1="240" x2="620" y2="240" stroke="#333" stroke-width="1" />
<line x1="60" y1="240" x2="60" y2="40" stroke="#333" stroke-width="1" />
<text x="340" y="265" text-anchor="middle" font-size="12" font-family="sans-serif">operating time</text>
<text x="30" y="140" text-anchor="middle" font-size="12" font-family="sans-serif" transform="rotate(-90 30 140)">vibration amplitude</text>
<rect x="60" y="40" width="120" height="200" fill="#bbf7d0" opacity="0.4" />
<text x="120" y="55" text-anchor="middle" font-size="9" font-family="sans-serif">Stage 1: Normal</text>
<rect x="180" y="40" width="140" height="200" fill="#fef08a" opacity="0.4" />
<text x="250" y="55" text-anchor="middle" font-size="9" font-family="sans-serif">Stage 2: Incipient</text>
<text x="250" y="67" text-anchor="middle" font-size="8" font-family="sans-serif">(ultrasonic/high-freq only)</text>
<rect x="320" y="40" width="150" height="200" fill="#fdba74" opacity="0.4" />
<text x="395" y="55" text-anchor="middle" font-size="9" font-family="sans-serif">Stage 3: Fault frequencies</text>
<text x="395" y="67" text-anchor="middle" font-size="8" font-family="sans-serif">appear in spectrum</text>
<rect x="470" y="40" width="150" height="200" fill="#fca5a5" opacity="0.4" />
<text x="545" y="55" text-anchor="middle" font-size="9" font-family="sans-serif">Stage 4: Rapid degradation</text>
<text x="545" y="67" text-anchor="middle" font-size="8" font-family="sans-serif">to failure</text>

<path d="M 60,225 L 180,220 Q 250,210 320,190 Q 400,150 470,100 Q 550,60 610,45" fill="none" stroke="`#1e3a8a`" stroke-width="2.5" />

</svg>

### Domain-Specific Considerations for Predictive Maintenance Integration

- **Variable speed and load operation**: order tracking (resampling vibration signal in the angular domain rather than time domain) is standard practice for bearings operating under variable shaft speed, since fault frequencies scale directly with speed and time-domain FFT analysis becomes unreliable under speed variation.
- **Sensor placement**: accelerometer placement (as close as possible to the load zone of the bearing under diagnosis) materially affects signal quality and fault detectability, a practical consideration independent of any modeling choice.
- **Multiple simultaneous fault modes**: advanced-stage bearing degradation can produce compound fault signatures (e.g., simultaneous outer race and cage faults) that complicate the clean fault-frequency-matching diagnostic logic, motivating the data-driven/hybrid approaches noted above for later degradation stages.
- **Electrical bearing damage in VFD-driven motors**: variable-frequency-drive-induced shaft currents can cause electrical erosion/fluting damage with a distinct signature from mechanical fatigue, requiring awareness of the specific drive system context rather than treating all bearings as subject to identical failure mode distributions.

### Limitations and Caveats

- [Inference] Public bearing benchmark datasets (CWRU, IMS, FEMTO/PRONOSTIA), while valuable for method development and comparison, are generated under controlled laboratory conditions (often seeded/accelerated faults) that may not fully represent the failure progression characteristics, noise conditions, and operating variability of a specific industrial deployment; model performance validated on these benchmarks should be re-validated against deployment-specific data before production use.
- Analytically-derived fault frequencies assume nominal bearing geometry and constant shaft speed within the analysis window; geometric tolerances, slip between rolling elements and races, and speed variation introduce frequency-estimate uncertainty that should be accounted for (e.g., via a frequency tolerance band) rather than treated as exact.
- Envelope analysis and other specialized signal processing techniques require domain expertise to correctly select analysis parameters (band-pass frequency range, resonance frequency identification); an incorrectly parameterized envelope analysis can fail to reveal genuine fault signatures or produce misleading spurious peaks.
- Compound or advanced-stage faults, along with faults from failure modes not well-characterized by the classical fault-frequency framework (e.g., cage failure, severe lubrication breakdown), may require the more data-driven/learned approaches noted above rather than relying solely on physics-based fault-frequency matching.

**Related Topics**

- Predictive Maintenance for Motors and Generators
- Vibration Analysis Fundamentals for Rotating Machinery
- Attention Visualization for Deep Learning Models
- Uncertainty Quantification Methods
- Condition Based Maintenance Policies
- Remaining Useful Life Estimation Methods
- Physics-Informed Machine Learning for Mechanical Systems