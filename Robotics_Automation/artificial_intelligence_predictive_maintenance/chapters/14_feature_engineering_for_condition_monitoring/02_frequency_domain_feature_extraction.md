## Frequency Domain Feature Extraction


### Overview

Frequency domain feature extraction refers to the process of computing quantitative descriptors from a signal's frequency spectrum — typically obtained via the Fast Fourier Transform (FFT) — for use as inputs to condition monitoring dashboards, threshold-based alarming, and machine learning models. Unlike time domain statistical features, which summarize a signal's amplitude distribution without regard to frequency content, frequency domain features localize energy to specific frequencies or frequency bands, enabling direct association with known kinematic fault frequencies (bearing fault frequencies, gear mesh frequency, shaft rotational harmonics) and providing diagnostic specificity that time domain features generally cannot offer on their own.

### Motivation: From Overall Energy to Localized Diagnosis

Time domain statistical features (RMS, kurtosis, crest factor) are effective at detecting *that* something has changed in a signal, but generally cannot indicate *which* physical fault mechanism is responsible, since they collapse the entire waveform into a single scalar without regard to frequency content. Frequency domain features address this gap by preserving (or summarizing) how signal energy is distributed across frequency, allowing a detected anomaly to be associated with a specific rotating component — a bearing, a gear pair, or shaft imbalance — based on where in the spectrum the anomalous energy is concentrated. This forms the foundation for more specialized techniques such as envelope analysis and cepstrum analysis, which themselves build on frequency domain concepts but target more specific diagnostic questions.

### Frequency Domain Feature Extraction Pipeline

```mermaid
flowchart TD
    A[Time-Domain Vibration Signal] --> B[Windowing Function]
    B --> C[FFT Computation]
    C --> D[Power Spectral Density / Magnitude Spectrum]
    D --> E[Spectral Statistical Features]
    D --> F[Band-Specific Energy Features]
    D --> G[Harmonic and Sideband Features]
    E --> H[Feature Vector]
    F --> H
    G --> H
    H --> I[Condition Monitoring Dashboard / ML Model]
```

### Preprocessing: Windowing and Spectral Estimation

Before extracting frequency domain features, standard FFT preprocessing steps are applied:

- **Windowing**: Applying a window function (Hann, Hamming, flat-top) to the time-domain signal before the FFT to reduce spectral leakage caused by the implicit periodicity assumption of the discrete Fourier transform, conceptually identical to the windowing step used in Short-Time Fourier Transform analysis.
- **Averaging (Welch's method)**: Computing the power spectral density by averaging the FFT magnitude-squared results across multiple overlapping segments of a longer signal, reducing the variance of the spectral estimate at the cost of reduced frequency resolution compared to a single long FFT.
- **Frequency resolution considerations**: The frequency resolution of an FFT is $\Delta f = f_s / N$, meaning longer analysis windows (larger $N$) provide finer frequency resolution, an important consideration when trying to resolve closely spaced fault frequencies or harmonics.

### Spectral Statistical Features

Analogous to time domain statistical features, several statistical descriptors can be computed treating the frequency spectrum itself as a distribution:

**Key Points**

- **Spectral centroid (mean frequency)**: The "center of mass" of the spectrum, computed as the amplitude-weighted average frequency; a shift in spectral centroid can indicate a change in the dominant frequency content of the signal.

$$f_{centroid} = \frac{\sum_k f_k \, |X(f_k)|}{\sum_k |X(f_k)|}$$

- **Spectral spread (variance)**: The amplitude-weighted variance of frequency around the spectral centroid, indicating how concentrated or spread out the signal's energy is across frequency.
- **Spectral skewness and kurtosis**: Analogous to their time domain counterparts, but computed over the frequency-amplitude distribution rather than the time-amplitude distribution, describing the asymmetry and peakedness of the spectral energy distribution.
- **Spectral entropy**: Shannon entropy computed over the normalized power spectrum, quantifying how concentrated (low entropy) versus uniformly spread (high entropy) the spectral energy distribution is; a developing fault that concentrates energy into specific frequency peaks typically reduces spectral entropy relative to a healthy baseline's more broadly distributed vibration energy.
- **Root Mean Square Frequency (RMSF)**: The square root of the mean of squared frequencies weighted by spectral amplitude, a frequency-domain analog to RMS that characterizes the overall frequency content's central tendency with an emphasis on higher frequencies relative to the simple centroid.

### Band-Specific Energy Features

Rather than describing the overall spectral shape, band-specific features quantify energy within predefined frequency ranges, often chosen to align with known kinematic frequencies or general diagnostic bands:

- **Sub-band energy ratios**: Dividing the full spectrum into a fixed set of frequency bands and computing the proportion of total energy within each, providing a coarse "fingerprint" of where in the spectrum a signal's energy is concentrated, conceptually related to the sub-band energy features discussed under time-frequency feature extraction and Wavelet Packet Decomposition.
- **Kinematic frequency band energy**: Computing energy specifically within narrow bands surrounding known bearing fault characteristic frequencies (BPFO, BPFI, BSF, FTF) or gear mesh frequency, directly targeting the frequencies most diagnostically relevant to specific fault mechanisms.
- **Harmonic energy summation**: Summing energy across a fundamental frequency and its harmonics (e.g., 1X, 2X, 3X shaft speed) as a single aggregated feature, since a genuine fault mechanism often manifests across multiple harmonics rather than a single isolated peak.

### Harmonic and Sideband Features

**Key Points**

- **Harmonic-to-fundamental ratio**: The ratio of energy at a harmonic (e.g., 2X shaft speed) to energy at the fundamental (1X shaft speed), useful for distinguishing certain fault types — for instance, misalignment classically tends to elevate 2X shaft-speed energy relative to imbalance, which primarily elevates 1X energy.
- **Sideband count and amplitude**: Counting the number of sidebands present around a carrier frequency (such as gear mesh frequency) exceeding a defined amplitude threshold, and summing their total energy, related to but distinct from the aggregated rahmonic-based approach used in cepstrum analysis.
- **Peak-to-average ratio within a band**: Quantifying how much a specific frequency bin's amplitude stands out relative to the average amplitude within its surrounding band, useful for automated peak significance testing rather than relying solely on visual spectrum inspection.

### Practical Implementation (Python)

```python
import numpy as np
from scipy.fft import fft, fftfreq
from scipy.signal import welch

def compute_power_spectrum(signal, fs, method='welch', nperseg=2048):
    """
    Compute the power spectrum of a signal using either a
    single windowed FFT or Welch's averaged periodogram method.
    """
    if method == 'welch':
        freqs, psd = welch(signal, fs=fs, nperseg=nperseg)
    else:
        n = len(signal)
        windowed = signal * np.hanning(n)
        spectrum = np.abs(fft(windowed))[:n // 2]
        freqs = fftfreq(n, d=1 / fs)[:n // 2]
        psd = spectrum ** 2
    return freqs, psd


def extract_spectral_statistical_features(freqs, psd):
    """
    Compute spectral centroid, spread, skewness, kurtosis, and entropy.
    """
    psd_norm = psd / (np.sum(psd) + 1e-12)

    centroid = np.sum(freqs * psd_norm)
    spread = np.sqrt(np.sum(((freqs - centroid) ** 2) * psd_norm))
    skewness = np.sum(((freqs - centroid) ** 3) * psd_norm) / (spread ** 3 + 1e-12)
    kurt = np.sum(((freqs - centroid) ** 4) * psd_norm) / (spread ** 4 + 1e-12)

    p = psd_norm[psd_norm > 0]
    entropy = -np.sum(p * np.log(p))

    rmsf = np.sqrt(np.sum((freqs ** 2) * psd_norm))

    return {
        'spectral_centroid': centroid,
        'spectral_spread': spread,
        'spectral_skewness': skewness,
        'spectral_kurtosis': kurt,
        'spectral_entropy': entropy,
        'rms_frequency': rmsf
    }


def band_energy_features(freqs, psd, band_edges):
    """
    Compute the proportion of total spectral energy within each
    of a set of defined frequency bands.

    Parameters
    ----------
    band_edges : list of tuples
        e.g., [(0, 500), (500, 1500), (1500, 5000)]
    """
    total_energy = np.sum(psd) + 1e-12
    features = {}
    for i, (low, high) in enumerate(band_edges):
        mask = (freqs >= low) & (freqs < high)
        band_energy = np.sum(psd[mask])
        features[f'band_{low}_{high}Hz_energy_ratio'] = band_energy / total_energy
    return features


def kinematic_band_energy(freqs, psd, kinematic_freq, tolerance_hz=2.0):
    """
    Compute energy within a narrow band surrounding a known
    kinematic fault frequency (e.g., BPFO, BPFI, gear mesh frequency).
    """
    mask = (freqs >= kinematic_freq - tolerance_hz) & (freqs <= kinematic_freq + tolerance_hz)
    return np.sum(psd[mask])

# Example usage
# freqs, psd = compute_power_spectrum(vib_signal, fs=25600, method='welch', nperseg=4096)
# stat_features = extract_spectral_statistical_features(freqs, psd)
# band_features = band_energy_features(freqs, psd, [(0, 500), (500, 2000), (2000, 8000)])
# bpfo_energy = kinematic_band_energy(freqs, psd, kinematic_freq=101.25, tolerance_hz=2.0)
```

[Unverified] The tolerance window (`tolerance_hz=2.0`) used for kinematic band energy extraction is an illustrative default; the appropriate tolerance depends on FFT frequency resolution, expected slip-related deviation from theoretical bearing fault frequencies (as noted under envelope analysis), and shaft speed stability, and should generally be validated against the specific machine and measurement setup.

### Frequency Domain vs. Related Techniques

| Technique | Primary Focus | Relationship to Frequency Domain Features |
| --- | --- | --- |
| Frequency domain feature extraction | General spectral shape and band energy descriptors | Foundational; provides the spectrum from which more specialized features are derived |
| Envelope analysis | Bearing fault frequencies revealed via demodulation of a resonance band | Applies frequency domain analysis to a demodulated envelope signal rather than the raw spectrum |
| Cepstrum analysis | Harmonic/sideband family spacing | Operates on the logarithm of the frequency spectrum, one level removed from direct frequency domain features |
| Time-frequency feature extraction | How spectral content evolves over time | Extends frequency domain features into a second, temporal dimension |

### Applications in Predictive Maintenance

- **Automated fault-type screening**: Comparing energy in kinematic frequency bands (BPFO, BPFI, gear mesh) against baseline to automatically flag which specific fault mechanism is most likely responsible for an observed anomaly, without requiring manual spectrum inspection.
- **Complementing time domain trending**: Providing frequency-localized confirmation when a time domain statistical feature (e.g., elevated kurtosis) crosses an alert threshold, helping distinguish a genuine bearing fault from an unrelated impulsive noise source.
- **Machine learning feature vectors**: Spectral statistical and band-energy features are commonly combined with time domain and time-frequency features into comprehensive feature vectors for fault classification and RUL estimation models.
- **Harmonic-ratio-based fault-type discrimination**: Using harmonic-to-fundamental energy ratios as an efficient, interpretable discriminator between certain classic fault types (e.g., imbalance versus misalignment) without requiring a full diagnostic workflow.

### Limitations

- Frequency resolution is fundamentally limited by the analysis window length ($\Delta f = f_s/N$); resolving closely spaced sidebands or harmonics may require impractically long windows, especially at low shaft speeds, motivating cepstrum analysis or other complementary techniques for such cases.
- Frequency domain features computed via a single FFT assume the signal is reasonably stationary within the analysis window; under variable-speed operation, order tracking's angle-domain resampling is typically required before frequency domain features are meaningful.
- Band-specific energy features that rely on known kinematic frequencies require accurate bearing geometry and shaft speed information; inaccurate kinematic frequency estimates can cause the energy-tracking band to miss the actual fault frequency, particularly given the slip-related deviations noted under envelope analysis.
- [Inference] Spectral statistical features (centroid, spread, entropy) are generally most useful as complementary, model-input features rather than as standalone diagnostic indicators on their own, since they summarize overall spectral shape without the same direct physical interpretability that a specific kinematic-frequency band energy feature provides.

### Next Steps

- Envelope Analysis for Bearing Faults — Demodulation-Based Frequency Extraction
- Cepstrum Analysis — Harmonic and Sideband Family Detection
- Order Tracking for Variable Speed Machinery — Prerequisite for Stationary Spectral Analysis
- Time-Frequency Feature Extraction — Extending Frequency Features Across Time
- Condition Indicator Trending and Threshold-Based Alarm Design