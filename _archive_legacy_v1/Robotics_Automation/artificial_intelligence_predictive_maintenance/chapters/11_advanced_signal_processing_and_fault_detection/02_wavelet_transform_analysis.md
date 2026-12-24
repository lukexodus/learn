## Wavelet Transform Analysis


### Overview

Wavelet Transform Analysis is a time-frequency (or time-scale) decomposition technique that represents a signal as a combination of shifted and scaled versions of a localized waveform called a "mother wavelet." Unlike the Short-Time Fourier Transform (STFT), which uses a fixed-length window across all frequencies, the wavelet transform uses variable-length windows: narrow windows at high frequencies (capturing fast transients with good time resolution) and wide windows at low frequencies (capturing slow oscillations with good frequency resolution). This multi-resolution property makes wavelet analysis particularly effective for non-stationary vibration signals containing both sharp impulsive faults and slower-varying periodic components, which is common in rotating machinery diagnostics.

### Motivation: Beyond Fixed-Resolution Time-Frequency Analysis

The Short-Time Fourier Transform, covered as a fixed-window time-frequency method, imposes a single resolution trade-off across the entire frequency range, governed by the Heisenberg-Gabor uncertainty principle. A window short enough to resolve a bearing impact's precise timing is often too short to resolve low-frequency shaft harmonics accurately, and vice versa. Wavelet analysis addresses this by scaling the analysis window itself: short, high-frequency wavelets for transient detection, and long, low-frequency wavelets for slowly varying trends, all within a single decomposition.

### Continuous Wavelet Transform (CWT)

The CWT decomposes a signal $x(t)$ using a mother wavelet $\psi(t)$ that is scaled by a factor $a$ (controlling frequency/dilation) and translated by $b$ (controlling time position):

$$CWT(a, b) = \frac{1}{\sqrt{|a|}} \int_{-\infty}^{\infty} x(t)\, \psi^*\left(\frac{t - b}{a}\right) dt$$

where $\psi^*$ denotes the complex conjugate of the mother wavelet. Small values of $a$ compress the wavelet, producing high-frequency, short-duration analysis; large values of $a$ dilate the wavelet, producing low-frequency, long-duration analysis. The result is a **scalogram**, analogous to a spectrogram, showing energy distribution across scale (or pseudo-frequency) and time.

### Common Mother Wavelets

| Wavelet Family | Characteristics | Typical Use Case |
| --- | --- | --- |
| Morlet | Complex-valued, Gaussian-modulated sinusoid; good time-frequency localization | General vibration analysis, bearing fault detection |
| Daubechies (dbN) | Compactly supported, orthogonal, varying smoothness by order $N$ | Discrete Wavelet Transform, denoising, compression |
| Mexican Hat (Ricker) | Real-valued, second derivative of a Gaussian | Edge/transient detection |
| Symlet | Near-symmetric variant of Daubechies | Signal reconstruction with reduced phase distortion |
| Coiflet | Higher vanishing moments for both wavelet and scaling function | Applications requiring smoother approximations |

[Inference] The Morlet wavelet is widely favored for bearing fault diagnostics specifically because its shape resembles the damped oscillatory transient produced by an impact exciting a structural resonance, giving it good correlation with the physical fault signature, though the "best" wavelet is generally application- and dataset-dependent rather than universally fixed.

### Discrete Wavelet Transform (DWT) and Multi-Resolution Analysis

For computational efficiency, the Discrete Wavelet Transform samples scale and translation parameters on a dyadic (powers-of-two) grid, implemented via a cascade of high-pass and low-pass filters followed by downsampling — known as the **Mallat pyramid algorithm**:

```mermaid
flowchart TD
    A[Signal x n] --> B[Low-Pass Filter]
    A --> C[High-Pass Filter]
    B --> D[Downsample by 2]
    C --> E[Downsample by 2]
    D --> F[Approximation Coefficients cA1]
    E --> G[Detail Coefficients cD1]
    F --> H[Low-Pass Filter Level 2]
    F --> I[High-Pass Filter Level 2]
    H --> J[Downsample by 2]
    I --> K[Downsample by 2]
    J --> L[Approximation cA2]
    K --> M[Detail cD2]
```

At each decomposition level:

- **Approximation coefficients** (cA) capture the low-frequency content, passed to the next level for further decomposition.
- **Detail coefficients** (cD) capture the high-frequency content at that scale and are retained as-is.

This produces a tree of coefficients representing the signal at progressively coarser frequency bands, commonly used for **denoising** (thresholding small detail coefficients assumed to be noise) and **feature extraction** (computing energy or statistical features per band).

### Wavelet Packet Decomposition (WPD)

An extension of the DWT, Wavelet Packet Decomposition further decomposes the *approximation* coefficients **and** the *detail* coefficients at every level, rather than only the approximation branch. This produces a full, balanced binary tree of frequency bands with uniform bandwidth, offering finer frequency resolution in the high-frequency region than standard DWT — often useful when the fault-relevant information lies in a high-frequency band that standard DWT would otherwise leave undivided.

### Practical Implementation (Python)

```python
import numpy as np
import pywt

def cwt_analysis(signal, fs, wavelet='morl', scales=None):
    """
    Compute the Continuous Wavelet Transform and pseudo-frequencies.

    Parameters
    ----------
    signal : np.ndarray
        Time-domain vibration signal.
    fs : float
        Sampling frequency in Hz.
    wavelet : str
        Mother wavelet name (e.g., 'morl', 'mexh', 'cmor1.5-1.0').
    scales : np.ndarray
        Range of scales to analyze; if None, a default range is used.
    """
    if scales is None:
        scales = np.arange(1, 128)

    coefficients, frequencies = pywt.cwt(signal, scales, wavelet, sampling_period=1/fs)
    scalogram = np.abs(coefficients) ** 2
    return frequencies, scalogram


def dwt_feature_extraction(signal, wavelet='db4', level=4):
    """
    Decompose a signal via DWT and extract per-band energy features.
    """
    coeffs = pywt.wavedec(signal, wavelet, level=level)
    # coeffs[0] = approximation at coarsest level; coeffs[1:] = detail coefficients
    energies = [np.sum(np.square(c)) for c in coeffs]
    return coeffs, energies

# Example usage
# freqs, scalogram = cwt_analysis(vib_signal, fs=25600, wavelet='morl')
# coeffs, energies = dwt_feature_extraction(vib_signal, wavelet='db4', level=5)
```

### Applications in Predictive Maintenance

- **Bearing fault transient detection**: The CWT scalogram highlights the precise timing and repetition rate of impulsive bearing fault impacts, complementing envelope analysis (a demodulation-based method for extracting bearing fault characteristic frequencies such as BPFO and BPFI) by preserving both time localization and frequency content simultaneously.
- **Signal denoising**: Wavelet thresholding removes broadband noise while preserving transient fault signatures, which is often a necessary preprocessing step before envelope analysis or feature extraction, since noise can otherwise mask low-energy early-stage faults.
- **Gear fault detection under non-stationary speed**: WPD-based energy features across sub-bands are commonly used as inputs to machine learning classifiers for gear crack and tooth-breakage detection, particularly under varying load and speed.
- **Multi-scale feature extraction for ML/DL models**: Wavelet coefficients or scalogram images serve as input features or 2D image-like representations for classifiers, including CNNs, in fault classification pipelines analogous to spectrogram-based CNN approaches.

### Wavelet Selection Considerations

**Key Points**

- Vanishing moments (how many polynomial orders a wavelet can represent as zero) affect how well a wavelet captures smooth vs. abrupt signal features; higher vanishing moments better represent smooth regions but may blur sharp transients.
- Compact support (finite duration) improves time localization but can reduce frequency resolution.
- Symmetry/orthogonality affects reconstruction accuracy and phase distortion; Daubechies wavelets are orthogonal but asymmetric, while symlets improve symmetry with similar properties.
- Similarity between the mother wavelet's shape and the expected fault transient shape is often used as an informal selection heuristic, sometimes formalized via cross-correlation or Maximum Correlation Kurtosis criteria.

### Wavelet Transform vs. STFT

| Aspect | Wavelet Transform | STFT |
| --- | --- | --- |
| Window length | Variable (scales with frequency) | Fixed |
| Time resolution at high frequency | High | Constant (moderate) |
| Frequency resolution at low frequency | High | Constant (moderate) |
| Basis function | Mother wavelet (many families available) | Complex sinusoid |
| Computational complexity | $O(N \log N)$ for DWT; higher for CWT depending on scale count | $O(N \log N)$ per frame |
| Best suited for | Signals mixing transients and slow trends | Signals with roughly uniform time-scale content of interest |

### Limitations

- CWT is computationally more expensive than DWT due to redundant (non-dyadic) scale sampling, which can be a constraint for real-time or high-throughput industrial monitoring.
- Wavelet choice introduces a degree of subjectivity; results can vary meaningfully between wavelet families, and there is no single universally optimal choice.
- Boundary effects (edge artifacts) occur at the start and end of finite-length signals, requiring padding or truncation strategies that can slightly distort results near signal edges.
- [Inference] Interpreting scalograms typically requires more domain expertise than reading a standard FFT spectrum, since scale is not linearly related to frequency in the same intuitive way, which can complicate manual interpretation by less experienced analysts.

### Next Steps

- Wavelet Packet Decomposition for Fine-Grained Frequency Band Analysis
- Wavelet-Based Signal Denoising via Coefficient Thresholding
- Combining Wavelet Features with Envelope Analysis for Bearing Diagnostics
- CNN Architectures for Scalogram-Based Fault Classification
- Maximum Correlation Kurtosis for Optimal Wavelet Selection