## Noise Filtering Strategies


### Overview

Noise filtering strategies encompass the range of signal processing techniques used to remove or suppress unwanted noise components from sensor data while preserving genuine, diagnostically relevant signal content. In predictive maintenance (PdM), vibration and acoustic signals are commonly contaminated by electrical interference, background mechanical noise from unrelated equipment, transducer self-noise, and quantization effects, all of which can obscure or distort the fault-related signatures that techniques such as envelope analysis, cepstrum analysis, and time-frequency feature extraction depend on. Selecting an appropriate filtering strategy requires balancing noise suppression against the risk of also attenuating or distorting genuine signal content, particularly since fault signatures can themselves resemble certain types of "noise" (e.g., broadband impulsive content) if not handled carefully.

### Motivation: Why Naive Filtering Can Backfire in PdM

Noise filtering in a general signal-processing context often assumes a relatively clean separation between a "signal of interest" and "noise" occupying different, well-separated frequency bands. PdM vibration signals frequently violate this assumption:

- **Overlapping spectral content**: Bearing fault impacts, gear mesh harmonics, and various noise sources can occupy overlapping frequency ranges, meaning a simple frequency-selective filter risks removing genuine fault-related energy along with noise.
- **Impulsive fault signatures resembling noise**: A developing bearing fault produces short-duration, broadband impulsive events — a signal characteristic that some noise-reduction approaches (designed to suppress transient noise spikes) could inadvertently treat as noise to be smoothed away.
- **Non-stationary and unknown noise characteristics**: Background noise sources in an industrial environment (nearby machinery, electrical switching transients) are often themselves non-stationary and not perfectly characterized in advance, complicating the design of an optimal fixed filter.

### General Filtering Pipeline

```mermaid
flowchart TD
    A[Raw Noisy Sensor Signal] --> B[Characterize Noise Source and Spectral Content]
    B --> C{Noise Type}
    C -->|Narrowband, Known Frequency| D[Notch / Band-Reject Filtering]
    C -->|Broadband, Known Band of Interest| E[Band-Pass / Low-Pass / High-Pass Filtering]
    C -->|Non-Stationary, Unknown Structure| F[Adaptive Filtering]
    C -->|Random, Statistically Characterizable| G[Wavelet Denoising / Statistical Filtering]
    D --> H[Filtered Signal]
    E --> H
    F --> H
    G --> H
    H --> I[Downstream Feature Extraction / Diagnostics]
```

### Classical Frequency-Selective Filtering

**Key Points**

- **Low-pass filtering**: Attenuates frequency content above a chosen cutoff, used when noise is known to be concentrated at high frequencies above the diagnostic band of interest.
- **High-pass filtering**: Attenuates frequency content below a chosen cutoff, commonly used to remove low-frequency drift, DC offset, or mounting-resonance-unrelated structural motion.
- **Band-pass filtering**: Retains only a specified frequency range, directly analogous to the resonance-band isolation step used in envelope analysis, where the bandpass filter isolates the structural resonance band excited by bearing fault impacts.
- **Notch (band-reject) filtering**: Removes a narrow frequency band, most commonly used to eliminate known narrowband interference such as electrical mains hum (50/60 Hz and its harmonics) or a specific, well-characterized unrelated mechanical frequency (e.g., from an adjacent machine).

**Filter Design Types**

| Filter Type | Characteristics | Typical Trade-off |
| --- | --- | --- |
| Butterworth | Maximally flat passband response | No passband ripple, but slower roll-off compared to some alternatives |
| Chebyshev Type I | Steeper roll-off than Butterworth | Introduces passband ripple |
| Chebyshev Type II | Steeper roll-off, flat passband | Introduces stopband ripple |
| Elliptic (Cauer) | Steepest roll-off for a given filter order | Ripple in both passband and stopband |
| FIR (Finite Impulse Response) | Can achieve exactly linear phase response | Generally requires a higher filter order (more computation) than an equivalent IIR filter for comparable roll-off |
| IIR (Infinite Impulse Response) | Computationally efficient for a given roll-off steepness | Generally introduces nonlinear phase distortion unless specifically designed to avoid it |

[Inference] Linear-phase FIR filters are often preferred over IIR filters specifically in applications where preserving the precise timing and shape of a transient event (such as a bearing fault impact) is diagnostically important, since IIR filters' typically nonlinear phase response can distort the relative timing of different frequency components within a transient, whereas the added computational cost of a higher-order FIR filter is generally an acceptable trade-off for the phase linearity it provides.

### Adaptive Filtering

Adaptive filters adjust their own coefficients over time based on the incoming signal, making them well-suited to noise sources that are non-stationary or not fully known in advance:

- **Least Mean Squares (LMS) adaptive filter**: Iteratively updates filter coefficients to minimize the mean squared error between the filter output and a desired reference signal, commonly used when a reference signal correlated with the noise (but not the signal of interest) is available.
- **Recursive Least Squares (RLS) adaptive filter**: Similar goal to LMS but generally converges faster at the cost of higher computational complexity per update.
- **Adaptive noise cancellation**: A specific application pattern using a secondary reference sensor that predominantly captures the noise source (e.g., a sensor mounted to capture electrical or structural interference specifically, away from the machine of interest) to adaptively estimate and subtract the noise component from the primary signal.

```mermaid
flowchart TD
    A[Primary Sensor: Signal Plus Noise] --> B[Adaptive Filter]
    C[Reference Sensor: Noise-Correlated Signal] --> B
    B --> D[Adaptively Estimated Noise Component]
    A --> E[Subtract Estimated Noise]
    D --> E
    E --> F[Cleaned Signal Estimate]
    F --> G[Update Filter Coefficients: Minimize Residual Error]
    G --> B
```

### Wavelet-Based Denoising

Building on the Wavelet Transform's multi-resolution decomposition, wavelet denoising exploits the tendency of genuine signal content to concentrate energy into relatively few large wavelet coefficients, while noise tends to spread more uniformly across many small coefficients:

1. Decompose the signal via the Discrete Wavelet Transform into approximation and detail coefficients across multiple levels.
2. Apply a **thresholding** rule to the detail coefficients: **hard thresholding** sets coefficients below a threshold to zero, while **soft thresholding** additionally shrinks retained coefficients toward zero by the threshold amount, generally producing a smoother result with less risk of introducing artificial discontinuities.
3. Reconstruct the signal from the thresholded coefficients via the inverse DWT.

Threshold selection methods include **universal thresholding** (based on the estimated noise standard deviation and signal length) and **SURE (Stein's Unbiased Risk Estimate) thresholding**, which adaptively selects a threshold minimizing an estimate of the reconstruction risk.

### Statistical and Averaging-Based Filtering

**Key Points**

- **Moving average / smoothing filters**: Simple low-pass-like smoothing, effective for reducing random high-frequency noise in slowly varying signals but can meaningfully blur or attenuate genuine sharp transients if the averaging window is not chosen carefully.
- **Median filtering**: Replaces each point with the median of a surrounding window, effective at removing impulsive "salt-and-pepper" type noise spikes while better preserving sharp genuine edges/transients than a linear moving average filter.
- **Synchronous (time) averaging**: For periodic signals synchronized to a reference (e.g., shaft rotation, following order-tracking-style angle-domain resampling), averaging multiple repetitions of the periodic waveform together reinforces the consistent, repeating signal component while averaging out non-synchronous noise and other non-repeating vibration sources — a technique particularly valuable for isolating a specific gear or shaft's vibration signature from a complex gearbox signal.

### Practical Implementation (Python)

```python
import numpy as np
import pywt
from scipy.signal import butter, filtfilt, medfilt, iirnotch

def bandpass_filter(sig, fs, lowcut, highcut, order=4):
    """
    Apply a zero-phase Butterworth bandpass filter.
    """
    nyq = fs / 2
    b, a = butter(order, [lowcut / nyq, highcut / nyq], btype='band')
    return filtfilt(b, a, sig)


def notch_filter(sig, fs, notch_freq, quality_factor=30):
    """
    Remove a narrowband interference component (e.g., mains hum)
    using an IIR notch filter.
    """
    nyq = fs / 2
    b, a = iirnotch(notch_freq / nyq, quality_factor)
    return filtfilt(b, a, sig)


def wavelet_denoise(sig, wavelet='db4', level=4, threshold_mode='soft'):
    """
    Denoise a signal using wavelet coefficient thresholding.
    """
    coeffs = pywt.wavedec(sig, wavelet, level=level)

    # Estimate noise sigma from the finest-level detail coefficients
    # using the median absolute deviation (robust to outliers)
    sigma = np.median(np.abs(coeffs[-1])) / 0.6745
    universal_threshold = sigma * np.sqrt(2 * np.log(len(sig)))

    denoised_coeffs = [coeffs[0]] + [
        pywt.threshold(c, universal_threshold, mode=threshold_mode)
        for c in coeffs[1:]
    ]

    denoised_signal = pywt.waverec(denoised_coeffs, wavelet)
    return denoised_signal[:len(sig)]


def synchronous_average(angle_domain_signal, samples_per_rev, n_revolutions):
    """
    Perform synchronous (time) averaging on an angle-domain-resampled
    signal to reinforce shaft-synchronous content and average out
    non-synchronous noise.
    """
    n_complete_revs = len(angle_domain_signal) // samples_per_rev
    n_to_average = min(n_complete_revs, n_revolutions)

    reshaped = angle_domain_signal[:n_to_average * samples_per_rev].reshape(
        n_to_average, samples_per_rev
    )
    averaged_waveform = np.mean(reshaped, axis=0)
    return averaged_waveform

# Example usage
# filtered = bandpass_filter(vib_signal, fs=25600, lowcut=2000, highcut=6000)
# clean = notch_filter(filtered, fs=25600, notch_freq=60)
# denoised = wavelet_denoise(clean, wavelet='db4', level=5)
# avg_waveform = synchronous_average(angle_signal, samples_per_rev=1024, n_revolutions=50)
```

[Unverified] The universal threshold formula and MAD-based noise sigma estimation shown for wavelet denoising are standard, well-established techniques from the wavelet denoising literature; however, the specific wavelet family, decomposition level, and thresholding mode should generally be validated against the specific signal characteristics and diagnostic goal, since overly aggressive thresholding can suppress genuine low-amplitude fault-related transients along with noise.

### Filtering Strategy Selection Guide

| Noise Characteristic | Recommended Strategy |
| --- | --- |
| Known narrowband interference (mains hum, specific interfering frequency) | Notch filtering |
| Noise outside the diagnostic band of interest | Band-pass filtering (as in envelope analysis's resonance-band isolation) |
| Non-stationary or not fully characterized noise, with an available reference | Adaptive noise cancellation |
| Broadband random noise, unknown spectral structure | Wavelet denoising |
| Impulsive noise spikes to be removed while preserving genuine sharp transients | Median filtering (with care to distinguish genuine fault impacts from noise) |
| Repeating periodic signal buried in non-synchronous noise | Synchronous (time) averaging |

### Applications in Predictive Maintenance

- **Pre-processing for envelope analysis**: Band-pass filtering to isolate the resonance band, and potentially notch filtering to remove known electrical interference, before the demodulation step.
- **Improving signal-to-noise ratio for early-stage fault detection**: Wavelet denoising or adaptive filtering to reveal weak, early-stage fault signatures that would otherwise be obscured by broadband noise.
- **Isolating gear-specific vibration signatures**: Synchronous averaging to extract a specific gear's periodic vibration pattern from a complex multi-gear gearbox signal, averaging out contributions from other, non-synchronous sources.
- **Removing known interference sources**: Notch filtering to eliminate a consistently observed interference frequency traced to a specific electrical source (e.g., a nearby variable-frequency drive's switching frequency).

### Limitations and Practical Considerations

- Any filtering operation risks attenuating or distorting genuine diagnostic signal content along with noise; filter design should always be informed by knowledge of which frequency bands and signal characteristics are diagnostically relevant for the specific fault modes of interest.
- Nonlinear-phase IIR filters can distort the relative timing of frequency components within a transient event, which may matter for techniques sensitive to precise impact timing or shape, even though such filters are often computationally cheaper than a comparable linear-phase FIR design.
- Wavelet denoising and adaptive filtering both involve threshold or convergence parameters that require some tuning and validation; overly aggressive settings risk removing genuine low-amplitude fault signatures, particularly relevant for early-stage fault detection where signal amplitude is inherently low.
- [Inference] Because fault-related transients and noise can share overlapping statistical or spectral characteristics, validating a chosen filtering strategy against a labeled dataset containing known genuine faults (confirming that the fault signature survives the filtering process) is generally a more reliable practice than relying solely on generic noise-suppression performance metrics that do not specifically account for preserving the diagnostic signal of interest.

### Next Steps

- Envelope Analysis for Bearing Faults — Resonance Band Filtering in Practice
- Synchronous Averaging for Gear and Shaft Fault Isolation
- Wavelet Transform Analysis — Denoising Threshold Selection Methods
- Adaptive Noise Cancellation System Design for Industrial Environments
- Signal-to-Noise Ratio Considerations for Early-Stage Fault Detection