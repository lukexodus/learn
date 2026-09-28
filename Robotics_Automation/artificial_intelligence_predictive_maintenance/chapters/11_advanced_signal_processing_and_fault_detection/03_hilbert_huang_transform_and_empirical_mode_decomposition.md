## Hilbert Huang Transform and Empirical Mode Decomposition


### Overview

The Hilbert-Huang Transform (HHT) is a fully data-driven time-frequency analysis technique consisting of two stages: **Empirical Mode Decomposition (EMD)**, which adaptively decomposes a signal into a finite set of oscillatory components called Intrinsic Mode Functions (IMFs), followed by application of the **Hilbert Transform** to each IMF to extract instantaneous frequency and amplitude. Unlike the Short-Time Fourier Transform (STFT), which uses a fixed window, or the Wavelet Transform, which relies on a predefined mother wavelet basis, HHT requires no predetermined basis function — the decomposition is derived entirely from the signal itself. This adaptivity makes it well-suited to strongly nonlinear and non-stationary vibration signals, such as those produced by machinery under varying speed and load or exhibiting complex, evolving fault signatures.

### Motivation: Adaptive Decomposition Without a Fixed Basis

Both STFT and Wavelet Transform methods decompose a signal against a fixed set of basis functions (sinusoids of fixed window length, or scaled/translated wavelets from a chosen family). This assumes the chosen basis is well-matched to the signal's underlying structure. Real-world vibration signals from rotating machinery, however, are often nonlinear (amplitude and frequency modulation vary in complex, non-sinusoidal ways) and non-stationary (statistical properties change over time due to speed/load variation or evolving fault severity). EMD addresses this by deriving the decomposition basis directly from the local characteristics of the signal, rather than imposing an external basis.

### Empirical Mode Decomposition (EMD) Algorithm

EMD decomposes a signal $x(t)$ into a sum of IMFs $c_i(t)$ plus a residual trend $r_n(t)$:

$$x(t) = \sum_{i=1}^{n} c_i(t) + r_n(t)$$

An IMF must satisfy two conditions:

1. The number of extrema and the number of zero-crossings must differ by at most one across the entire signal.
2. At any point, the mean value of the envelope defined by local maxima and the envelope defined by local minima must be zero (i.e., the signal is locally symmetric about zero).

#### The Sifting Process

IMFs are extracted iteratively through a process called **sifting**:

```mermaid
flowchart TD
    A[Input Signal x t] --> B[Identify Local Maxima and Minima]
    B --> C[Interpolate Upper Envelope via Cubic Spline]
    B --> D[Interpolate Lower Envelope via Cubic Spline]
    C --> E[Compute Mean Envelope m t]
    D --> E
    E --> F[Subtract: h t = x t minus m t]
    F --> G{Does h t Satisfy IMF Conditions?}
    G -->|No| H[Set x t = h t, Repeat Sifting]
    H --> B
    G -->|Yes| I[IMF Extracted: c1 t = h t]
    I --> J[Compute Residual: r t = x t minus c1 t]
    J --> K{Residual Monotonic or Below Threshold?}
    K -->|No| L[Set x t = r t, Extract Next IMF]
    L --> B
    K -->|Yes| M[Decomposition Complete: Final Residual r n t]
```

Sifting typically stops for each IMF when a stopping criterion (such as the Cauchy convergence test, comparing the standard deviation between successive sifting iterations against a threshold, commonly around 0.2–0.3) is satisfied. The overall decomposition terminates when the residual becomes a monotonic function or contains at most one extremum, from which no further IMF can be extracted.

**Key Points**

- IMFs are ordered from highest to lowest frequency: $c_1(t)$ captures the fastest oscillations, while later IMFs and the residual capture progressively slower trends.
- The number of IMFs produced is data-dependent and not fixed in advance.
- The residual $r_n(t)$ represents the overall trend of the signal.

### Hilbert Spectral Analysis

Once IMFs are extracted, the Hilbert Transform is applied to each IMF $c_i(t)$ to construct the analytic signal:

$$z_i(t) = c_i(t) + j\mathcal{H}\{c_i(t)\} = a_i(t) e^{j\theta_i(t)}$$

From this, the **instantaneous amplitude** $a_i(t)$ and **instantaneous frequency** $\omega_i(t)$ are derived:

$$a_i(t) = \sqrt{c_i(t)^2 + \mathcal{H}\{c_i(t)\}^2}$$



$$\omega_i(t) = \frac{d\theta_i(t)}{dt}, \quad \theta_i(t) = \arctan\left(\frac{\mathcal{H}\{c_i(t)\}}{c_i(t)}\right)$$

Summing across all IMFs produces the **Hilbert spectrum** $H(\omega, t)$, a time-frequency-amplitude representation without the fixed time-frequency resolution trade-off inherent to STFT, since frequency here is instantaneous and defined pointwise in time rather than averaged over a window.

$$x(t) = \text{Re}\left\{\sum_{i=1}^{n} a_i(t) e^{j\int \omega_i(t)\,dt}\right\}$$

### Ensemble Empirical Mode Decomposition (EEMD)

A significant limitation of standard EMD is **mode mixing** — a single IMF containing oscillations of dramatically different scales, or a similar oscillation appearing split across multiple IMFs. This typically results from intermittency or noise disrupting the extrema-based sifting process.

**EEMD** addresses mode mixing by adding an ensemble of white noise realizations to the signal, performing EMD on each noisy copy, and averaging the resulting IMFs across the ensemble:

1. Add white Gaussian noise $n_k(t)$ to the original signal: $x_k(t) = x(t) + n_k(t)$
2. Decompose each $x_k(t)$ into IMFs via standard EMD
3. Average the corresponding IMFs across all $k$ trials (typically 100+ trials) to obtain the final IMF set

Since noise is uncorrelated across trials, averaging cancels it out while preserving the true signal components, at the cost of significantly higher computational expense. **Complete Ensemble EMD with Adaptive Noise (CEEMDAN)** is a further refinement that adds noise adaptively at each decomposition stage and adds a unique noise realization per IMF extraction, improving mode separation and reducing residual noise leakage compared to standard EEMD.

### Practical Implementation (Python)

```python
import numpy as np
from PyEMD import EMD, EEMD
from scipy.signal import hilbert

def emd_decompose(signal):
    """
    Decompose a signal into Intrinsic Mode Functions using EMD.
    """
    emd = EMD()
    imfs = emd(signal)
    return imfs  # shape: (n_imfs, len(signal))


def eemd_decompose(signal, trials=100, noise_width=0.2):
    """
    Decompose a signal into IMFs using Ensemble EMD to mitigate mode mixing.
    """
    eemd = EEMD(trials=trials, noise_width=noise_width)
    imfs = eemd(signal)
    return imfs


def hilbert_spectrum(imfs, fs):
    """
    Compute instantaneous amplitude and frequency for each IMF.
    """
    inst_freqs = []
    inst_amps = []
    for imf in imfs:
        analytic = hilbert(imf)
        amplitude = np.abs(analytic)
        phase = np.unwrap(np.angle(analytic))
        freq = np.diff(phase) / (2.0 * np.pi) * fs
        inst_amps.append(amplitude)
        inst_freqs.append(freq)
    return inst_amps, inst_freqs

# Example usage
# imfs = eemd_decompose(vib_signal, trials=100)
# amps, freqs = hilbert_spectrum(imfs, fs=25600)
```

[Unverified] Trial counts and noise width for EEMD (shown above as 100 trials, 0.2 relative noise amplitude) are commonly cited starting defaults in the literature, but optimal values are dataset-dependent and typically require empirical tuning against a validation set.

### Applications in Predictive Maintenance

- **Nonlinear and non-stationary fault signal decomposition**: HHT is used to separate a composite vibration signal into physically meaningful oscillatory components, such as separating a bearing fault transient from lower-frequency shaft and gear mesh components, without requiring prior knowledge of a fixed basis function.
- **Instantaneous frequency tracking during transient operation**: During speed ramp-up or coast-down, instantaneous frequency trajectories from HHT can reveal how fault-related frequencies shift with speed more precisely than a fixed-window STFT spectrogram.
- **Feature extraction for RUL and classification models**: IMF energy, instantaneous frequency statistics, and Hilbert marginal spectrum features are used as inputs to machine learning models for fault classification and Remaining Useful Life (RUL) estimation.
- **Denoising and trend extraction**: The residual and low-order IMFs can be used to isolate long-term degradation trends from a vibration signal, separate from higher-frequency fault-related oscillations.

### HHT vs. STFT vs. Wavelet Transform

| Aspect | HHT (EMD + Hilbert) | Wavelet Transform | STFT |
| --- | --- | --- | --- |
| Basis function | None — fully data-adaptive | Predefined mother wavelet | Fixed complex sinusoid |
| Resolution trade-off | No fixed time-frequency trade-off (instantaneous frequency) | Variable, scale-dependent | Fixed across all frequencies |
| Suitability for nonlinear signals | High | Moderate | Low |
| Interpretability | Can be difficult (mode mixing, spurious IMFs) | Well-established, standardized | Well-established, standardized |
| Computational cost | High, especially EEMD/CEEMDAN | Moderate (CWT) to low (DWT) | Low |

### Limitations

- **Mode mixing** remains a fundamental challenge for standard EMD, partially but not fully resolved by EEMD/CEEMDAN, and can produce IMFs that mix physically distinct phenomena.
- **End effects**: Cubic spline interpolation for envelope construction is unreliable near the start and end of the signal, often requiring signal extension or mirroring techniques to mitigate boundary distortion.
- **Lack of a rigorous mathematical foundation**: Unlike the Fourier and Wavelet transforms, EMD is an algorithmic rather than analytically derived method, meaning theoretical guarantees (e.g., orthogonality, completeness) are weaker or absent. [Inference] This is often cited as a reason HHT is used alongside, rather than as a full replacement for, more established methods in industrial diagnostic pipelines, since regulatory or safety-critical contexts may favor mathematically well-characterized techniques.
- **Computational cost**: EEMD and CEEMDAN require many repeated EMD runs, which can be prohibitive for real-time monitoring of high-sampling-rate signals without optimization or hardware acceleration.
- **Negative instantaneous frequencies and spurious oscillations** can occur, particularly for IMFs with low signal-to-noise ratio, requiring careful post-processing or filtering of results.

### Next Steps

- Variational Mode Decomposition (VMD) as an Alternative Adaptive Decomposition Method
- CEEMDAN for Improved Mode Mixing Reduction
- Instantaneous Frequency Estimation Techniques and Pitfalls
- Combining HHT Features with Deep Learning for Fault Classification
- Order Tracking for Variable-Speed Machinery Diagnostics