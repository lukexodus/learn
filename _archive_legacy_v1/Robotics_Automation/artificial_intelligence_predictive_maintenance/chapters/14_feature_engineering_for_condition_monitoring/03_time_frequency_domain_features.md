## Time Frequency Domain Features


### Overview

Time frequency domain features are quantitative descriptors computed from a signal's joint time-frequency representation — such as the spectrogram (from the Short-Time Fourier Transform), the scalogram (from the Wavelet Transform), or the Hilbert spectrum (from the Hilbert-Huang Transform) — capturing how a signal's frequency content evolves over time within a single feature set. This entry addresses the general concept and taxonomy of time-frequency domain features as a distinct category within the broader feature engineering landscape for condition monitoring, alongside the previously covered time domain statistical features and frequency domain feature extraction, situating it as the natural feature-engineering counterpart to the specific extraction methodology already detailed under time-frequency feature extraction.

### Motivation: Bridging Time Domain and Frequency Domain Feature Categories

Time domain statistical features (RMS, kurtosis, crest factor) summarize overall signal amplitude behavior but discard all frequency information. Frequency domain features (spectral centroid, band energy, harmonic ratios) summarize frequency content but assume the signal is reasonably stationary across the analysis window, discarding information about *when* specific frequency content occurred. Time frequency domain features fill this gap directly, preserving a two-dimensional (time and frequency) view of the signal's behavior, which is particularly valuable for:

- **Non-stationary operating conditions**: Machinery undergoing speed or load changes exhibits frequency content that shifts over time in ways a single-window frequency spectrum cannot capture.
- **Transient and intermittent fault signatures**: A fault that produces occasional, non-continuous impacts (rather than a steady-state periodic signature) is better characterized by when and how strongly it appears over time, not just its average frequency content.
- **Richer input representations for deep learning**: Time-frequency representations, treated as 2D image-like data, enable convolutional neural network architectures to learn spatial (time-frequency) patterns directly, a capability neither pure time domain nor pure frequency domain features naturally support.

### Categories of Time Frequency Domain Features

```mermaid
flowchart TD
    A[Time-Frequency Representation: Spectrogram / Scalogram / Hilbert Spectrum] --> B[Global Statistical Features]
    A --> C[Localized Ridge and Trajectory Features]
    A --> D[Temporal Evolution Features]
    A --> E[Joint Time-Frequency Entropy Features]
    A --> F[Image/Texture-Based Features]
    B --> G[Feature Vector for Classification or Trending]
    C --> G
    D --> G
    E --> G
    F --> G
```

**Key Points**

- **Global statistical features**: Descriptors computed over the entire time-frequency matrix without regard to specific time or frequency localization — such as overall energy, mean magnitude, or global kurtosis of the coefficient distribution, conceptually extending time domain statistics into the joint time-frequency plane.
- **Localized ridge and trajectory features**: Descriptors tracking a specific, identifiable frequency component's path through time — such as the instantaneous frequency of a dominant order during a speed ramp, or the trajectory of a resonance frequency shift.
- **Temporal evolution features**: Descriptors of how energy or a specific band's amplitude changes over the duration of the analyzed window — such as the rate of energy increase, the number of distinct transient events detected, or the time between successive impulsive bursts.
- **Joint time-frequency entropy features**: Entropy computed over the two-dimensional normalized energy distribution, extending the frequency domain's spectral entropy concept into the time-frequency plane, quantifying how concentrated versus diffusely spread energy is across both dimensions simultaneously.
- **Image/texture-based features**: Treating the time-frequency representation as a 2D image and applying standard image-processing feature extraction (GLCM contrast/homogeneity, Local Binary Patterns), as detailed under time-frequency feature extraction.

### Localized Ridge and Trajectory Features in Detail

**Key Points**

- **Instantaneous frequency trajectory**: Extracted via the Hilbert Transform applied to a specific IMF (from Empirical Mode Decomposition) or via ridge-tracking algorithms applied to a spectrogram/scalogram, representing how a dominant frequency component's exact frequency value changes moment-to-moment.
- **Ridge amplitude modulation**: Tracking how the amplitude *along* a tracked frequency ridge varies over time, useful for detecting amplitude-modulation patterns superimposed on an otherwise stable frequency trajectory — a pattern characteristic of certain bearing and gear fault mechanisms.
- **Resonance crossing detection**: Identifying the specific time at which a swept or varying frequency trajectory crosses a known structural resonance frequency, directly relevant to critical-speed identification during machinery startup/shutdown transients.
- **Order trajectory features (under variable speed)**: When combined with order tracking, a time-frequency representation of the angle-domain-resampled signal can reveal how a specific order's amplitude evolves across an operating cycle, rather than assuming a stationary steady-state condition.

### Temporal Evolution and Transient-Counting Features

**Key Points**

- **Transient event count**: The number of distinct, above-threshold impulsive bursts detected within the analyzed time-frequency window, directly relevant to characterizing intermittent bearing fault impacting rate, complementary to but distinct from the frequency-domain envelope spectrum's periodicity-based approach.
- **Inter-transient interval statistics**: The mean and variability of the time intervals between successive detected transient events, which can be compared against the expected periodicity implied by a known kinematic fault frequency (e.g., BPFO) to corroborate a specific fault hypothesis.
- **Energy growth rate**: The rate of change of overall time-frequency energy across the analyzed window, useful as a trending feature for tracking a fault's rate of progression rather than only its current severity.
- **Band-specific temporal variance**: The variance of energy within a specific frequency band across time, distinguishing a steady, continuously present tonal component (low temporal variance) from an intermittent or bursting one (high temporal variance).

### Practical Implementation (Python)

```python
import numpy as np
from scipy.signal import stft, find_peaks

def extract_ridge_trajectory(spectrogram_magnitude, freqs, band_min, band_max):
    """
    Extract the dominant frequency ridge (the frequency bin with
    maximum energy at each time frame) within a specified band.
    """
    band_mask = (freqs >= band_min) & (freqs <= band_max)
    band_freqs = freqs[band_mask]
    band_spectrogram = spectrogram_magnitude[band_mask, :]

    ridge_freq_indices = np.argmax(band_spectrogram, axis=0)
    ridge_frequencies = band_freqs[ridge_freq_indices]
    ridge_amplitudes = np.max(band_spectrogram, axis=0)

    return ridge_frequencies, ridge_amplitudes


def transient_event_features(spectrogram_magnitude, times, energy_threshold_factor=3.0):
    """
    Detect distinct transient (impulsive) events from a spectrogram's
    time-varying total energy, and compute count/interval statistics.
    """
    frame_energy = np.sum(spectrogram_magnitude ** 2, axis=0)
    baseline = np.median(frame_energy)
    mad = np.median(np.abs(frame_energy - baseline))
    threshold = baseline + energy_threshold_factor * 1.4826 * mad

    peak_indices, _ = find_peaks(frame_energy, height=threshold)
    event_count = len(peak_indices)

    if event_count > 1:
        event_times = times[peak_indices]
        intervals = np.diff(event_times)
        mean_interval = np.mean(intervals)
        std_interval = np.std(intervals)
    else:
        mean_interval = np.nan
        std_interval = np.nan

    return {
        'transient_event_count': event_count,
        'mean_inter_event_interval': mean_interval,
        'inter_event_interval_std': std_interval
    }


def joint_time_frequency_entropy(spectrogram_magnitude):
    """
    Compute Shannon entropy over the full 2D normalized
    time-frequency energy distribution.
    """
    power = spectrogram_magnitude ** 2
    p = power.flatten() / (np.sum(power) + 1e-12)
    p = p[p > 0]
    return -np.sum(p * np.log(p))

# Example usage
# freqs, times, Zxx = stft(vib_signal, fs=25600, nperseg=1024)
# magnitude = np.abs(Zxx)
# ridge_freqs, ridge_amps = extract_ridge_trajectory(magnitude, freqs, 90, 110)
# transient_features = transient_event_features(magnitude, times)
# tf_entropy = joint_time_frequency_entropy(magnitude)
```

[Unverified] The specific thresholding approach shown for transient event detection (median absolute deviation-based, with an illustrative `energy_threshold_factor=3.0`) is a reasonable general-purpose starting point, but appropriate sensitivity depends on the specific signal's baseline noise characteristics and the fault mechanism's expected impacting rate, and should generally be validated against labeled examples of known transient events where available.

### Time Frequency Domain Features vs. Pure Time or Frequency Features

| Aspect | Time Domain Statistical Features | Frequency Domain Features | Time Frequency Domain Features |
| --- | --- | --- | --- |
| Captures amplitude distribution | Yes | No (discarded in favor of frequency content) | Partially, within each time frame |
| Captures frequency localization | No | Yes | Yes |
| Captures temporal evolution of frequency content | No | No (assumes stationarity) | Yes |
| Computational cost | Lowest | Moderate | Highest |
| Suitability for non-stationary/variable-speed signals | Limited | Requires order tracking preprocessing | Naturally accommodates evolving content, though order tracking still improves interpretability |
| Typical use case | Real-time, low-overhead first-line monitoring | Fault-type localization under steady-state conditions | Transient, intermittent, or non-stationary fault characterization |

### Applications in Predictive Maintenance

- **Intermittent fault characterization**: Transient event count and inter-event interval features directly quantify irregular or intermittent impacting patterns that a single-window frequency spectrum's periodicity-based envelope analysis might average away or fail to represent clearly.
- **Startup/shutdown transient diagnostics**: Ridge trajectory features tracking how a shaft-order frequency evolves through a speed ramp, useful for identifying critical-speed resonance crossings.
- **Deep learning model inputs**: Global statistical and image/texture-based time-frequency features can supplement or substitute for raw spectrogram/scalogram images as more compact, interpretable inputs to classical machine learning classifiers, when a full CNN-based end-to-end approach is not preferred.
- **RUL trend features under variable operating conditions**: Energy growth rate and band-specific temporal variance features provide degradation trend indicators that remain meaningful even when a machine's operating speed or load varies over its monitored lifetime, unlike simpler steady-state frequency domain features.

### Limitations

- Time-frequency representations and their derived features are generally more computationally expensive to compute than either time domain or frequency domain features alone, which can matter for high-throughput streaming pipelines or resource-constrained edge deployment.
- Ridge-tracking and ridge-amplitude features can be sensitive to tracking errors when multiple frequency components of similar strength are present nearby, particularly if a stronger unrelated component crosses or overlaps the frequency band of interest.
- Transient event detection thresholds require careful tuning; overly sensitive thresholds can misclassify ordinary noise fluctuations as transient fault events, while overly conservative thresholds can miss genuinely weak early-stage fault impacts.
- [Inference] As with the general time-frequency feature extraction methodology it builds on, time frequency domain features are most valuable specifically when the underlying phenomenon of diagnostic interest is genuinely non-stationary or intermittent; for steady-state, continuously periodic fault signatures under constant operating conditions, simpler frequency domain features computed from a single well-chosen analysis window may provide comparable diagnostic value at lower computational cost.

### Next Steps

- Time-Frequency Feature Extraction — Detailed Extraction Methodology and Tooling
- Hilbert Huang Transform and Empirical Mode Decomposition — Ridge Trajectory Extraction
- Order Tracking for Variable Speed Machinery — Combining with Time-Frequency Analysis
- CNN Architectures for Spectrogram/Scalogram-Based Fault Classification
- Remaining Useful Life (RUL) Estimation Using Trended Condition Indicators