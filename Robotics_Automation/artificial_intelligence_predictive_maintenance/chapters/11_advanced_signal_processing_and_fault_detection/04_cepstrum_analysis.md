## Cepstrum Analysis

### Overview

Cepstrum analysis is a signal processing technique that transforms a spectrum into a new domain — the **quefrency domain** — in which periodic patterns within the frequency spectrum itself (such as harmonic families and sideband structures) appear as distinct, well-separated peaks. The term "cepstrum" is a deliberate anagram of "spectrum," and its associated terminology (quefrency, rahmonics, liftering) similarly mirrors frequency-domain vocabulary. In rotating machinery diagnostics, cepstrum analysis is particularly valuable for detecting and separating families of harmonics and sidebands that are difficult to distinguish in a standard FFT spectrum, especially when multiple harmonic families overlap or share closely spaced frequencies.

### Motivation: Separating Overlapping Harmonic Families

Gear mesh vibration, bearing fault impacts, and other periodic mechanical phenomena often produce not a single spectral line but an entire family of harmonics and sidebands spaced at a fundamental periodicity. When multiple fault mechanisms are present simultaneously (e.g., a gear fault and a bearing fault with harmonic families that happen to overlap in frequency), a standard FFT spectrum can become cluttered and difficult to interpret, since harmonically related peaks are scattered across the frequency axis according to their absolute frequency rather than their common spacing. Cepstrum analysis re-organizes this information: harmonics and sidebands with a common spacing collapse into a single peak in the quefrency domain, regardless of where in the frequency spectrum they occur.

### Mathematical Definition

The **power cepstrum** of a signal $x(t)$ is defined as the inverse Fourier Transform of the logarithm of the power spectrum:

$$C(q) = \left| \mathcal{F}^{-1} \left\{ \log \left( |X(f)|^2 \right) \right\} \right|^2$$

where $X(f)$ is the Fourier Transform of $x(t)$, and $q$ (quefrency) has units of time, analogous to how $f$ has units of frequency in the original spectrum.

A related and commonly used variant in machinery diagnostics is the **real cepstrum**:

$$c(q) = \mathcal{F}^{-1} \left\{ \log |X(f)| \right\}$$

The logarithmic operation is central to the cepstrum's usefulness: it converts multiplicative and periodic structures in the spectrum (such as a series of harmonics multiplied by a modulating envelope) into additive structures, which the subsequent inverse transform can then separate by periodicity.

### Cepstrum Analysis Pipeline

```mermaid
flowchart TD
    A[Time-Domain Signal x t] --> B[Fourier Transform]
    B --> C[Power Spectrum: Magnitude Squared]
    C --> D[Logarithm of Power Spectrum]
    D --> E[Inverse Fourier Transform]
    E --> F[Power Cepstrum C q]
    F --> G[Identify Rahmonic Peaks]
    G --> H[Convert Quefrency Peaks to Fundamental Spacing]
```

### Key Terminology

**Key Points**

- **Quefrency ($q$)**: The independent variable of the cepstrum, with units of time (typically seconds). A quefrency of $q_0$ corresponds to a family of harmonics in the original spectrum spaced at $1/q_0$ Hz apart.
- **Rahmonics**: Peaks in the cepstrum at multiples of a fundamental quefrency, analogous to harmonics in the frequency spectrum.
- **Liftering**: The cepstral-domain equivalent of filtering — selectively zeroing out (or retaining) portions of the cepstrum before transforming back to the frequency domain, used to separate excitation source characteristics from transmission-path effects.
- **Short-pass liftering**: Retaining only low-quefrency components, typically associated with the smooth spectral envelope (formant-like structure) of the signal.
- **Long-pass liftering**: Retaining only high-quefrency components, typically associated with fine harmonic/sideband detail — most relevant for gear and bearing fault diagnostics.

### Interpreting Cepstral Peaks

A peak at quefrency $q_0$ in the cepstrum indicates a family of equally spaced components in the spectrum with spacing:

$$\Delta f = \frac{1}{q_0}$$

This is directly useful for gearbox diagnostics: gear mesh frequency sidebands, spaced at shaft rotational frequency $f_r$ on either side of the gear mesh frequency, produce a strong cepstral peak at quefrency $q_0 = 1/f_r$. If a gear develops a localized fault (e.g., a cracked tooth), the sideband family around the gear mesh frequency becomes more extensive and the corresponding rahmonic amplitudes in the cepstrum increase, providing a compact severity indicator that does not require manually counting and summing individual sidebands in the spectrum.

### Example

Consider a gearbox with shaft speed $f_r = 25$ Hz and gear mesh frequency $GMF = 500$ Hz. A developing gear fault produces sidebands at $GMF \pm f_r, GMF \pm 2f_r, GMF \pm 3f_r, \ldots$ (i.e., 475, 525, 450, 550 Hz, and so on).

In the raw FFT spectrum, this appears as a cluster of closely spaced peaks around 500 Hz, whose total energy is hard to quantify by inspection. In the cepstrum, this entire sideband family collapses into a single dominant peak at:

$$q_0 = \frac{1}{f_r} = \frac{1}{25} = 0.04 \text{ s}$$

along with rahmonics at $2q_0 = 0.08$ s, $3q_0 = 0.12$ s, and so on. Tracking the amplitude of this rahmonic family over time provides a trend indicator for gear fault severity that is less sensitive to which specific sidebands happen to be strongest at a given moment.

### Practical Implementation (Python)

```python
import numpy as np
from scipy.fft import fft, ifft, fftfreq

def power_cepstrum(signal, fs):
    """
    Compute the power cepstrum of a vibration signal.

    Parameters
    ----------
    signal : np.ndarray
        Time-domain vibration signal.
    fs : float
        Sampling frequency in Hz.
    """
    N = len(signal)
    spectrum = fft(signal)
    power_spectrum = np.abs(spectrum) ** 2

    # Avoid log(0) with a small epsilon
    log_power_spectrum = np.log(power_spectrum + 1e-12)

    cepstrum = np.abs(ifft(log_power_spectrum)) ** 2

    # Quefrency axis in seconds
    quefrency = np.arange(N) / fs

    # Only the first half is typically meaningful (real signal symmetry)
    return quefrency[:N // 2], cepstrum[:N // 2]


def liftering(signal, fs, cutoff_quefrency, mode='long-pass'):
    """
    Apply liftering to isolate low- or high-quefrency components,
    then transform back to the frequency domain.
    """
    N = len(signal)
    spectrum = fft(signal)
    log_spectrum = np.log(np.abs(spectrum) + 1e-12)
    cepstrum = ifft(log_spectrum)

    cutoff_idx = int(cutoff_quefrency * fs)
    lifter_window = np.zeros(N)

    if mode == 'long-pass':
        lifter_window[cutoff_idx:N - cutoff_idx] = 1
    elif mode == 'short-pass':
        lifter_window[:cutoff_idx] = 1
        lifter_window[N - cutoff_idx:] = 1

    liftered_cepstrum = cepstrum * lifter_window
    reconstructed_log_spectrum = fft(liftered_cepstrum)
    reconstructed_spectrum = np.exp(np.real(reconstructed_log_spectrum))

    return reconstructed_spectrum

# Example usage
# quefrency, cep = power_cepstrum(vib_signal, fs=25600)
# peak_idx = np.argmax(cep[10:]) + 10  # skip near-zero quefrency
# fundamental_spacing_hz = 1 / quefrency[peak_idx]
```

### Applications in Predictive Maintenance

- **Gearbox fault severity trending**: Rahmonic amplitude sums provide a compact scalar feature correlating with sideband family energy, widely used as a gear condition indicator that trends over time as a fault develops.
- **Separating multiple harmonic families**: When a signal contains harmonics from more than one source (e.g., overlapping gear mesh harmonics from two different gear pairs in a multi-stage gearbox), the cepstrum can separate them by their distinct fundamental spacings, even when their harmonics overlap in the frequency domain.
- **Source-transmission path separation**: Short-pass liftering can isolate the smooth transmission path/resonance envelope from the fine excitation-source harmonic structure, useful in structural or acoustic diagnostics.
- **Complementing envelope analysis**: While envelope analysis (a demodulation technique for extracting bearing fault characteristic frequencies) targets amplitude-modulated impacts in a specific resonance band, cepstrum analysis targets the periodic harmonic/sideband structure across the full spectrum, and the two are often used as complementary diagnostic tools for the same dataset.

### Cepstrum vs. Related Methods

| Method | Domain | Primary Strength |
| --- | --- | --- |
| Cepstrum | Quefrency (inverse of frequency spacing) | Separating harmonic/sideband families by common spacing |
| Envelope Analysis | Demodulated amplitude spectrum | Extracting bearing fault characteristic frequencies from resonance-modulated impacts |
| Autocorrelation | Lag (time) | Detecting periodicity directly in the time domain, related but not identical to cepstral analysis |
| STFT / Wavelet | Time-frequency / time-scale | Tracking how spectral content changes over time |

[Inference] Cepstrum analysis is generally considered complementary to, rather than a replacement for, envelope analysis and time-frequency methods, since it addresses a distinct diagnostic question (harmonic family spacing) rather than resonance-modulated impact timing or non-stationary behavior.

### Limitations

- Requires a sufficiently long, reasonably stationary signal segment to produce a well-defined spectrum before the log and inverse transform are applied; short or highly non-stationary segments can produce noisy, hard-to-interpret cepstra.
- The logarithm operation is sensitive to spectral noise floor and windowing choices in the initial FFT; inconsistent preprocessing can shift cepstral peak amplitudes in ways unrelated to the underlying fault condition.
- Interpretation requires converting quefrency back to a fundamental frequency spacing and matching it against known machine kinematic frequencies (shaft speed, gear mesh, bearing fault frequencies), which requires accurate knowledge of machine geometry and operating speed.
- [Inference] Because cepstrum analysis operates on an already-computed spectrum, its diagnostic value is bounded by the quality and resolution of that underlying spectral estimate — inadequate FFT resolution or excessive spectral leakage will propagate into a degraded cepstrum.

### Next Steps

- Autocorrelation and Cyclostationary Analysis for Periodicity Detection
- Combining Cepstrum Analysis with Envelope Analysis for Gearbox and Bearing Diagnostics
- Gear Mesh Frequency Sideband Analysis and Severity Indicators
- Order Tracking for Variable-Speed Machinery Diagnostics
- Feature Fusion Techniques for Multi-Domain Fault Classification