## Envelope Analysis for Bearing Faults

### Overview

Envelope analysis, also known as amplitude demodulation or the High-Frequency Resonance Technique (HFRT), is a signal processing method used to detect and diagnose localized faults in rolling element bearings. Bearing defects (on the inner race, outer race, rolling elements, or cage) generate periodic impacts as damaged surfaces make contact during rotation. These impacts excite high-frequency structural resonances that are amplitude-modulated at the fault's characteristic frequency. Envelope analysis extracts this modulating signal, making the low-amplitude, low-frequency fault signature visible against a background of dominant low-frequency vibration from shaft imbalance, misalignment, and gear meshing.

### Why Raw Spectral Analysis Fails for Bearings

A raw Fast Fourier Transform (FFT) of vibration data often fails to reveal early-stage bearing faults for several reasons:

- **Energy masking**: Bearing fault impacts are impulsive and broadband but low in energy relative to shaft rotational harmonics and gear mesh frequencies, which dominate the raw spectrum.
- **Resonance modulation**: The fault impact does not appear directly at the fault frequency in the raw spectrum. Instead, it excites a structural resonance (often in the kHz range) that is then modulated by the fault repetition rate.
- **Non-stationary transients**: The impacts are short-duration transients, and their periodicity is better represented in the envelope (amplitude modulation) domain than in the raw frequency domain.

### Bearing Fault Characteristic Frequencies

Bearing geometry determines four fundamental fault frequencies, derived from the number of rolling elements $n$, ball diameter $d$, pitch diameter $D$, contact angle $\phi$, and shaft speed $f_r$ (in Hz):

**Ball Pass Frequency Outer race (BPFO)**:

$$BPFO = \frac{n}{2} f_r \left(1 - \frac{d}{D}\cos\phi\right)$$

**Ball Pass Frequency Inner race (BPFI)**:

$$BPFI = \frac{n}{2} f_r \left(1 + \frac{d}{D}\cos\phi\right)$$

**Ball Spin Frequency (BSF)**:

$$BSF = \frac{D}{2d} f_r \left(1 - \left(\frac{d}{D}\cos\phi\right)^2\right)$$

**Fundamental Train Frequency (FTF)**, i.e., cage frequency:

$$FTF = \frac{f_r}{2} \left(1 - \frac{d}{D}\cos\phi\right)$$

These values are typically supplied by bearing manufacturers or computed from datasheet geometry. [Inference] In practice, measured fault frequencies often deviate slightly (by a few percent) from theoretical values due to slip between rolling elements and races, so diagnosticians usually allow a tolerance band rather than expecting an exact match.

### The Envelope Analysis Pipeline

The standard processing chain consists of the following stages:

```mermaid
flowchart TD
    A[Raw Vibration Signal] --> B[Bandpass Filter around Resonance Band]
    B --> C[Hilbert Transform / Rectification]
    C --> D[Envelope Signal Extraction]
    D --> E[Low-pass Filter / Downsampling]
    E --> F[FFT of Envelope Signal]
    F --> G[Envelope Spectrum]
    G --> H[Compare Peaks to BPFO/BPFI/BSF/FTF]
```

#### Step 1: Resonance Band Identification

Before filtering, the frequency band containing the resonance excited by fault impacts must be identified. This is typically done using:

- **Spectral Kurtosis (SK)**: Computes the kurtosis of the signal as a function of frequency, identifying bands where the signal is most impulsive (highest kurtosis indicates transient, non-Gaussian content).
- **Kurtogram**: A 2D map of spectral kurtosis across frequency bands and filter bandwidths, used to automatically select the optimal center frequency and bandwidth for the bandpass filter.

#### Step 2: Bandpass Filtering

A bandpass filter isolates the resonance band (commonly identified via the kurtogram), removing low-frequency structural vibration (shaft speed, unbalance, gear mesh) that would otherwise dominate the envelope.

#### Step 3: Demodulation (Hilbert Transform)

The analytic signal is constructed using the Hilbert transform $\mathcal{H}$. For a real bandpass-filtered signal $x(t)$, the analytic signal is:

$$z(t) = x(t) + j\mathcal{H}\{x(t)\}$$

The envelope (instantaneous amplitude) is then:

$$e(t) = |z(t)| = \sqrt{x(t)^2 + \mathcal{H}\{x(t)\}^2}$$

An alternative, computationally simpler approach uses rectification (absolute value or squaring) followed by low-pass filtering, though the Hilbert transform is standard in modern condition monitoring software because it preserves phase information and avoids harmonic distortion introduced by rectification.

#### Step 4: Envelope Spectrum

An FFT is applied to the envelope signal $e(t)$, producing the **envelope spectrum**. Peaks in this spectrum at (or near) BPFO, BPFI, BSF, or FTF — along with their harmonics and sidebands — indicate the presence and location of a fault.

### Interpreting the Envelope Spectrum

**Key Points**

- A peak at BPFO with harmonics ($2\times$BPFO, $3\times$BPFO) indicates an outer race defect.
- A peak at BPFI, often accompanied by sidebands spaced at $f_r$ (shaft speed), indicates an inner race defect, since the load zone modulates the impact amplitude once per revolution.
- A peak at BSF, frequently appearing with sidebands at FTF, indicates a rolling element (ball/roller) defect.
- A peak at FTF indicates cage or retainer defects, though these are less common and often lower in amplitude.
- Sideband spacing is diagnostically important: inner race faults typically show sidebands at shaft speed because the fault passes in and out of the load zone as the shaft rotates.

### Example

Consider a bearing with $n = 9$ rolling elements, $d/D = 0.25$, $\phi = 0°$, and a shaft speed $f_r = 30$ Hz (1800 RPM).

$$BPFO = \frac{9}{2}(30)\left(1 - 0.25\right) = 135 \times 0.75 = 101.25 \text{ Hz}$$



$$BPFI = \frac{9}{2}(30)\left(1 + 0.25\right) = 135 \times 1.25 = 168.75 \text{ Hz}$$

If the envelope spectrum shows a strong peak at approximately 101 Hz with harmonics at 202 Hz and 303 Hz, this is strong evidence of an outer race defect. [Inference] The exact peak may appear a few Hz below or above the theoretical value depending on operating conditions and minor slip, which is expected rather than a sign of measurement error.

### Practical Implementation (Python)

```python
import numpy as np
from scipy.signal import hilbert, butter, filtfilt
from scipy.fft import fft, fftfreq

def envelope_spectrum(signal, fs, band=(2000, 6000)):
    """
    Compute the envelope spectrum of a vibration signal.

    Parameters
    ----------
    signal : np.ndarray
        Raw time-domain vibration signal.
    fs : float
        Sampling frequency in Hz.
    band : tuple
        Bandpass filter cutoffs (low, high) in Hz, ideally selected
        via kurtogram analysis of the resonance region.
    """
    nyq = fs / 2
    low, high = band[0] / nyq, band[1] / nyq
    b, a = butter(4, [low, high], btype='band')
    filtered = filtfilt(b, a, signal)

    # Hilbert transform to extract envelope
    analytic_signal = hilbert(filtered)
    envelope = np.abs(analytic_signal)

    # Remove DC offset before FFT
    envelope = envelope - np.mean(envelope)

    N = len(envelope)
    freqs = fftfreq(N, d=1/fs)[:N // 2]
    spectrum = np.abs(fft(envelope))[:N // 2] * 2 / N

    return freqs, spectrum

# Example usage
# freqs, spectrum = envelope_spectrum(vib_signal, fs=25600, band=(3000, 5000))
```

[Unverified] The bandpass range of 2000–6000 Hz used above is a generic placeholder; the correct band is machine- and sensor-specific and should be determined empirically via kurtogram analysis or accelerometer resonance characteristics rather than assumed.

### Envelope Analysis in Predictive Maintenance Pipelines

In an AI-driven predictive maintenance context, envelope analysis typically serves as a **feature engineering** stage rather than the final diagnostic step:

- **Feature extraction**: Envelope spectrum peak amplitudes at BPFO/BPFI/BSF/FTF (and harmonics) are extracted as features for machine learning classifiers (e.g., gradient boosted trees, CNNs on envelope spectrograms).
- **Trending**: The amplitude of the dominant fault-frequency peak is tracked over time to build degradation trend curves, feeding into Remaining Useful Life (RUL) estimation models.
- **Automated band selection**: Deep learning approaches (e.g., using spectrograms or scalograms as CNN input) can bypass manual kurtogram-based band selection by learning discriminative frequency bands directly from labeled fault data, though this requires substantially more labeled training data than a classical envelope pipeline.
- **Sideband pattern recognition**: Sideband spacing and count around BPFI/BSF are informative features for severity classification, since sideband families tend to proliferate as a localized defect grows into a spall.

### Limitations and Practical Considerations

- Envelope analysis assumes the fault produces periodic impacts; it is less effective for faults causing continuous surface degradation (e.g., generalized wear or lubrication breakdown) without discrete impacting.
- Variable-speed machinery requires **order tracking** (resampling in the angle domain rather than time domain) before envelope analysis, since fault frequencies scale with instantaneous shaft speed.
- [Inference] Sensor mounting location and orientation strongly affect which resonance bands are excited and observable, so envelope analysis results can differ meaningfully between accelerometers placed at different points on the same machine.
- Background noise from adjacent rotating equipment can obscure fault frequencies, especially in early-stage faults with low impact energy.

### Next Steps

- Spectral Kurtosis and the Kurtogram for Automated Band Selection
- Order Tracking and Angle-Domain Resampling for Variable-Speed Machinery
- Cepstrum Analysis for Harmonic and Sideband Family Detection
- Deep Learning on Time-Frequency Representations (Spectrograms, Scalograms) for Bearing Fault Classification
- Remaining Useful Life (RUL) Estimation from Bearing Degradation Trends