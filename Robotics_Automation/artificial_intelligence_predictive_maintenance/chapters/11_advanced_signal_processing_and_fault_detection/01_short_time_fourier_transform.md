## Short Time Fourier Transform


### Overview

The Short-Time Fourier Transform (STFT) is a time-frequency analysis technique that extends the Fourier Transform to non-stationary signals by computing the frequency content of a signal within successive, short, overlapping time windows. Rather than producing a single frequency spectrum for an entire signal (as the standard FFT does), the STFT produces a sequence of spectra localized in time, allowing frequency content to be tracked as it changes. This makes it well-suited to predictive maintenance applications, where fault signatures (bearing impacts, gear mesh sidebands, transient resonances) evolve over time and under varying operating conditions such as speed and load.

### Motivation: Limitations of the Global Fourier Transform

The standard Fourier Transform assumes the signal is stationary, meaning its statistical and spectral properties do not change over time. For a signal $x(t)$:

$$X(f) = \int_{-\infty}^{\infty} x(t) e^{-j2\pi ft} \, dt$$

This produces perfect frequency resolution but no time information: a transient event occurring at a single instant contributes to every frequency bin, and there is no way to determine *when* a particular frequency component occurred. In rotating machinery, faults often manifest as transient events (impacts, chirps during speed ramps, intermittent rubs) whose timing is diagnostically important. The global FFT cannot localize these events in time, which motivates a windowed approach.

### Mathematical Definition

The STFT applies a sliding analysis window $w(t)$ to the signal before taking the Fourier Transform, computing a new spectrum for each window position:

$$STFT\{x(t)\}(\tau, f) = \int_{-\infty}^{\infty} x(t)\, w(t - \tau)\, e^{-j2\pi f t} \, dt$$

where $\tau$ is the time offset of the window and $w(t)$ is a window function (e.g., Hann, Hamming, Gaussian) that tapers the signal at its edges to reduce spectral leakage.

For discrete-time signals, the STFT is computed as:

$$STFT\{x[n]\}(m, k) = \sum_{n=-\infty}^{\infty} x[n]\, w[n - m R]\, e^{-j2\pi kn/N}$$

where $m$ indexes the frame number, $R$ is the hop size (samples advanced between successive windows), $N$ is the FFT length, and $k$ indexes the frequency bin.

The squared magnitude of the STFT produces the **spectrogram**:

$$S(\tau, f) = |STFT\{x(t)\}(\tau, f)|^2$$

### The Time-Frequency Resolution Trade-off

**Key Points**

- A short window provides good time resolution but poor frequency resolution (wide, blurred frequency peaks), since fewer samples are available per FFT computation.
- A long window provides good frequency resolution but poor time resolution, since transient events become smeared across the window duration.
- This trade-off is governed by the Heisenberg-Gabor uncertainty principle, which places a fundamental lower bound on the product of time and frequency resolution: $\Delta t \cdot \Delta f \geq \frac{1}{4\pi}$.
- Unlike the Continuous Wavelet Transform, which uses variable-length windows scaled by frequency, the STFT uses a fixed window length across all frequencies, meaning resolution trade-offs are constant throughout the analysis.

### Window Selection and Parameters

| Parameter | Effect | Typical Consideration |
| --- | --- | --- |
| Window length $N$ | Longer = better frequency resolution, worse time resolution | Choose based on the shortest transient of interest |
| Hop size $R$ | Smaller = smoother spectrogram, more computation | Typically $R = N/4$ to $N/2$ (75%–50% overlap) |
| Window function | Affects spectral leakage and sidelobe levels | Hann/Hamming for general use; flat-top for amplitude accuracy |
| FFT length | Can exceed window length via zero-padding | Zero-padding improves frequency bin interpolation, not true resolution |

[Inference] In practice, window length is often chosen empirically by ensuring several cycles of the lowest frequency of interest fit within the window, since too short a window will fail to resolve that frequency component at all.

### STFT Processing Pipeline

```mermaid
flowchart TD
    A[Raw Time-Domain Signal] --> B[Segment into Overlapping Frames]
    B --> C[Apply Window Function per Frame]
    C --> D[Compute FFT per Frame]
    D --> E[Assemble Frames into Time-Frequency Matrix]
    E --> F[Spectrogram: Magnitude-Squared STFT]
    F --> G[Feature Extraction / Visualization]
```

### Practical Implementation (Python)

```python
import numpy as np
from scipy.signal import stft
import matplotlib.pyplot as plt

def compute_stft(signal, fs, window='hann', nperseg=1024, noverlap=None):
    """
    Compute the STFT and spectrogram of a vibration signal.

    Parameters
    ----------
    signal : np.ndarray
        Time-domain vibration signal.
    fs : float
        Sampling frequency in Hz.
    window : str
        Window function name.
    nperseg : int
        Window length in samples.
    noverlap : int
        Number of overlapping samples between windows (default: 75% of nperseg).
    """
    if noverlap is None:
        noverlap = int(nperseg * 0.75)

    freqs, times, Zxx = stft(
        signal, fs=fs, window=window,
        nperseg=nperseg, noverlap=noverlap
    )
    magnitude = np.abs(Zxx)
    return freqs, times, magnitude

# Example usage
# freqs, times, magnitude = compute_stft(vib_signal, fs=25600, nperseg=2048)
# plt.pcolormesh(times, freqs, 20 * np.log10(magnitude + 1e-12), shading='gouraud')
# plt.ylabel('Frequency (Hz)')
# plt.xlabel('Time (s)')
# plt.colorbar(label='Magnitude (dB)')
```

### Applications in Predictive Maintenance

- **Speed ramp-up/coast-down analysis**: During variable-speed operation, resonance frequencies and fault harmonics shift over time; the STFT visualizes these as diagonal "chirp" trajectories, useful for order tracking and resonance identification (e.g., identifying critical speeds where shaft harmonics cross structural natural frequencies).
- **Transient fault detection**: Intermittent faults such as a cracked gear tooth or a localized bearing spall produce short-duration impacts that appear as vertical broadband energy bursts at regular intervals in the spectrogram.
- **Input to CNN-based classifiers**: Spectrograms are frequently used as 2D image-like inputs to convolutional neural networks for automated fault classification, since CNN architectures are well-suited to detecting localized time-frequency patterns.
- **Non-stationary gearbox diagnostics**: Under fluctuating load, gear mesh frequency sidebands change in a way that is more interpretable in the time-frequency domain than in a single averaged FFT.

### STFT vs. Alternative Time-Frequency Methods

| Method | Time-Frequency Resolution | Key Characteristic |
| --- | --- | --- |
| STFT | Fixed resolution across all frequencies | Simple, well-understood, widely supported in libraries |
| Continuous Wavelet Transform (CWT) | Variable: high time resolution at high frequencies, high frequency resolution at low frequencies | Better suited to signals with both fast transients and slow oscillations |
| Wigner-Ville Distribution | High resolution but suffers from cross-term interference | Better resolution than STFT, at the cost of interpretability for multi-component signals |
| Empirical Mode Decomposition (EMD) + Hilbert Transform (Hilbert-Huang Transform) | Fully adaptive, data-driven | No fixed window; sensitive to mode mixing and noise |

[Inference] The choice between STFT and wavelet-based methods is often a practical one: STFT's fixed-resolution grid is simpler to implement, interpret, and feed into standard ML pipelines, while wavelet approaches are typically favored when the signal contains both very short transients and long slow-varying components that a single STFT window length cannot represent well simultaneously.

### Limitations

- Fixed window length is a fundamental constraint: no single window size is optimal for both high-frequency transients and low-frequency trends within the same signal.
- Spectral leakage occurs when the window does not contain an integer number of signal periods, smearing energy into adjacent frequency bins; windowing functions mitigate but do not eliminate this effect.
- Computational cost scales with the number of frames and FFT length, which can be significant for long-duration, high-sampling-rate condition monitoring data.
- The STFT assumes local stationarity within each window; if the signal changes rapidly within a single window duration, the resulting spectral estimate for that frame will be an average that does not accurately represent any single instant.

### Next Steps

- Continuous Wavelet Transform (CWT) for Multi-Resolution Fault Analysis
- Order Tracking for Variable-Speed Machinery Diagnostics
- CNN-Based Fault Classification Using Spectrogram Images
- Wigner-Ville Distribution and Cross-Term Suppression Techniques
- Time-Frequency Feature Extraction for Remaining Useful Life (RUL) Models