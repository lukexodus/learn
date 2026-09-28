## Signal Processing Libraries and Toolkits


### Overview

Signal processing libraries provide the mathematical and computational tools needed to transform raw sensor waveforms (vibration, acoustic, current, pressure) into features suitable for machine learning models. In predictive maintenance, signal processing is often the difference between a model that detects failures reliably and one that overfits to noise, since raw time-domain signals rarely expose the frequency-domain or time-frequency signatures that correlate with mechanical degradation (bearing wear, gear mesh faults, imbalance, misalignment).

### Role in the Predictive Maintenance Pipeline

```mermaid
flowchart TD
    A[Raw Sensor Signal - Time Domain] --> B[Preprocessing - Filtering, Denoising]
    B --> C{Domain Transformation}
    C --> D[Frequency Domain - FFT, PSD]
    C --> E[Time-Frequency Domain - STFT, Wavelets]
    C --> F[Statistical Features - RMS, Kurtosis, Crest Factor]
    D --> G[Feature Vector]
    E --> G
    F --> G
    G --> H[ML/DL Model Input]
```

### Core Python Signal Processing Libraries

**Key Points**

- **NumPy** — foundational array operations; provides `numpy.fft` for basic Fast Fourier Transform operations
- **SciPy** — `scipy.signal` module provides filtering (Butterworth, Chebyshev, FIR), spectral analysis (`welch`, `spectrogram`), and peak detection
- **PyWavelets (`pywt`)** — wavelet transforms for time-frequency analysis, particularly suited to transient fault detection
- **librosa** — originally built for audio/music analysis, but widely repurposed for acoustic emission and vibration analysis due to its mature spectral feature extraction
- **obspy** — originally seismology-focused, occasionally used for specialized waveform processing
- **tsfresh** — automated time-series feature extraction, generating hundreds of statistical/spectral features per signal automatically
- **MATLAB Signal Processing Toolbox** — proprietary, widely used in industrial/legacy environments, often the source of reference algorithms later reimplemented in Python

### Time-Domain Statistical Features

Time-domain features are computationally cheap and often the first line of defense for anomaly detection:

```python
import numpy as np
from scipy.stats import kurtosis, skew

def extract_time_domain_features(signal):
    return {
        "rms": np.sqrt(np.mean(signal**2)),
        "peak": np.max(np.abs(signal)),
        "crest_factor": np.max(np.abs(signal)) / np.sqrt(np.mean(signal**2)),
        "kurtosis": kurtosis(signal),
        "skewness": skew(signal),
        "std_dev": np.std(signal),
        "peak_to_peak": np.max(signal) - np.min(signal)
    }
```

**Kurtosis** is particularly relevant for bearing fault detection: healthy bearing vibration signals approximate a Gaussian distribution (kurtosis near 3), while impulsive faults (spalling, pitting) produce sharp transients that elevate kurtosis significantly above 3.

### Frequency-Domain Analysis (FFT)

The Fast Fourier Transform converts a time-domain signal into its frequency-domain representation, revealing periodic components tied to rotational speed, gear mesh frequency, and bearing defect frequencies.

```python
import numpy as np

def compute_fft(signal, sampling_rate):
    n = len(signal)
    fft_vals = np.fft.rfft(signal)
    fft_freqs = np.fft.rfftfreq(n, d=1/sampling_rate)
    magnitude = np.abs(fft_vals) / n
    return fft_freqs, magnitude

freqs, magnitude = compute_fft(vibration_signal, sampling_rate=10000)
```

$$X(f) = \sum_{n=0}^{N-1} x(n) e^{-j2\pi fn/N}$$

For rotating machinery, characteristic fault frequencies (Ball Pass Frequency Outer/Inner race, Ball Spin Frequency, Fundamental Train Frequency) are computed from bearing geometry and shaft speed, then checked for elevated energy in the FFT spectrum.

### Power Spectral Density (Welch's Method)

Raw FFT magnitude is noisy for stochastic vibration signals; Welch's method averages multiple overlapping FFT segments to produce a smoother power spectral density estimate:

```python
from scipy import signal as sp_signal

freqs, psd = sp_signal.welch(vibration_signal, fs=10000, nperseg=1024, noverlap=512)
```

`nperseg` controls the segment length (trading frequency resolution for variance reduction) and `noverlap` controls the overlap between segments; larger overlap generally reduces variance in the PSD estimate at the cost of additional computation.

### Time-Frequency Analysis: Short-Time Fourier Transform (STFT)

Many faults are non-stationary (their frequency content changes over time, e.g., during speed ramp-up). STFT computes FFT over sliding windows, producing a spectrogram:

```python
frequencies, times, Zxx = sp_signal.stft(vibration_signal, fs=10000, nperseg=256)
spectrogram_magnitude = np.abs(Zxx)
```

The resulting 2D time-frequency matrix can be fed directly into convolutional neural networks (treating the spectrogram as an image), a common architecture pattern for deep learning-based fault diagnosis.

### Wavelet Transform Analysis

Wavelets provide better time localization for transient, non-periodic fault signatures (e.g., impulsive bearing defects) than STFT, due to their variable time-frequency resolution:

```python
import pywt

# Continuous Wavelet Transform
coefficients, frequencies = pywt.cwt(vibration_signal, scales=np.arange(1, 128), wavelet="morl")

# Discrete Wavelet Transform for denoising
coeffs = pywt.wavedec(vibration_signal, wavelet="db4", level=4)
denoised_signal = pywt.waverec(coeffs, wavelet="db4")
```

[Inference] The choice of mother wavelet (Morlet, Daubechies, Symlet, etc.) affects how well specific fault signatures are captured; selection is generally guided by empirical comparison against the specific fault types of interest rather than a single universally optimal wavelet.

### Filtering Techniques

Filters remove noise or isolate frequency bands of interest before feature extraction:

```python
from scipy.signal import butter, filtfilt

def bandpass_filter(signal, lowcut, highcut, fs, order=4):
    nyquist = 0.5 * fs
    low, high = lowcut / nyquist, highcut / nyquist
    b, a = butter(order, [low, high], btype="band")
    return filtfilt(b, a, signal)

filtered = bandpass_filter(vibration_signal, lowcut=500, highcut=2000, fs=10000)
```

`filtfilt` applies the filter forward and backward, producing zero phase distortion, which is important when the timing of fault-related transients must be preserved for further analysis.

### Envelope Analysis (Demodulation)

A standard technique specifically for bearing fault detection: high-frequency resonance excited by bearing defects is amplitude-modulated by the defect repetition rate. Envelope analysis extracts this modulating signal via the Hilbert transform:

```python
from scipy.signal import hilbert

def envelope_spectrum(signal, fs):
    analytic_signal = hilbert(signal)
    envelope = np.abs(analytic_signal)
    envelope_centered = envelope - np.mean(envelope)
    freqs, magnitude = compute_fft(envelope_centered, fs)
    return freqs, magnitude
```

The resulting envelope spectrum typically shows sharp peaks at bearing defect frequencies that are otherwise masked by broadband vibration in the raw spectrum.

### Automated Feature Extraction with tsfresh

For large-scale feature engineering across many sensors, `tsfresh` automates extraction of hundreds of statistical and spectral features:

```python
from tsfresh import extract_features
from tsfresh.utilities.dataframe_functions import impute

# df must have columns: id, time, value
features = extract_features(df, column_id="machine_id", column_sort="time")
features = impute(features)  # handles NaN from undefined features (e.g., division by zero)
```

`tsfresh` also provides `extract_relevant_features`, which combines extraction with statistical significance filtering against a target variable to reduce dimensionality before model training.

### Comparison of Toolkits by Use Case

| Library | Primary Strength | Typical PdM Use Case |
| --- | --- | --- |
| SciPy (`scipy.signal`) | General-purpose filtering, FFT, spectrograms | Core signal preprocessing pipeline |
| PyWavelets | Time-frequency, transient detection | Bearing/gear impulsive fault detection |
| librosa | Mature spectral/acoustic features | Acoustic emission monitoring |
| tsfresh | Automated bulk feature extraction | Feature engineering at scale across sensor fleets |
| MATLAB Signal Processing Toolbox | Reference implementations, GUI-based exploration | Legacy industrial environments, algorithm prototyping |

### Integration with ML/DL Pipelines

```mermaid
flowchart LR
    A[Raw Signal] --> B[scipy.signal Preprocessing]
    B --> C[Feature Extraction Layer]
    C --> D{Model Type}
    D --> E[Tabular Features to XGBoost/Random Forest]
    D --> F[Spectrogram Image to CNN]
    D --> G[Raw Windowed Signal to LSTM/1D-CNN]
```

Two general strategies exist: (1) hand-engineered feature extraction feeding classical ML models or shallow networks, and (2) minimal preprocessing with raw or lightly-transformed signals feeding deep learning models that learn features automatically. [Inference] The choice between these approaches typically depends on available labeled data volume, interpretability requirements, and domain expertise availability, with hand-engineered features often preferred when labeled failure data is scarce and interpretability matters for maintenance technician trust.

### Common Pitfalls

- **Aliasing from insufficient sampling rate**: signals must be sampled at least at twice the highest frequency of interest (Nyquist criterion), otherwise high-frequency content aliases into lower frequencies and corrupts the spectrum
- **Spectral leakage**: applying FFT to non-integer numbers of signal periods produces smeared spectral peaks; windowing functions (Hann, Hamming, Flat-top) mitigate this at the cost of reduced frequency resolution
- **Ignoring DC offset**: sensor signals with a nonzero mean produce a large spurious spike at 0 Hz in the FFT; mean subtraction before transformation is standard practice
- **Over-reliance on one domain**: relying solely on time-domain statistics can miss frequency-localized faults, while relying solely on frequency-domain analysis can miss non-stationary transient faults; combining domains is generally more robust

### Example: Complete Feature Extraction Pipeline

```python
import numpy as np
from scipy import signal as sp_signal
from scipy.stats import kurtosis

def full_feature_pipeline(raw_signal, fs=10000):
    # 1. Preprocessing
    detrended = raw_signal - np.mean(raw_signal)
    filtered = bandpass_filter(detrended, 100, 4000, fs)

    # 2. Time-domain features
    time_features = {
        "rms": np.sqrt(np.mean(filtered**2)),
        "kurtosis": kurtosis(filtered),
        "crest_factor": np.max(np.abs(filtered)) / np.sqrt(np.mean(filtered**2))
    }

    # 3. Frequency-domain features
    freqs, psd = sp_signal.welch(filtered, fs=fs, nperseg=1024)
    dominant_freq = freqs[np.argmax(psd)]

    # 4. Envelope spectrum for bearing faults
    env_freqs, env_mag = envelope_spectrum(filtered, fs)

    return {
        **time_features,
        "dominant_frequency": dominant_freq,
        "envelope_peak_freq": env_freqs[np.argmax(env_mag)]
    }
```

**Related Topics**

- Bearing fault frequency calculation (BPFO, BPFI, BSF, FTF) from geometry and shaft speed
- Order tracking and analysis for variable-speed rotating machinery
- Convolutional neural networks on spectrogram images for fault classification
- Sensor selection and placement strategies for vibration monitoring
- Acoustic emission monitoring as a complementary signal modality
- Real-time/streaming signal processing architectures for edge deployment
- Feature selection and dimensionality reduction (PCA, mutual information) for extracted feature sets