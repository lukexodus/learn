## Sampling Theory, Aliasing, and the Nyquist Criterion


Sampling theory describes how a continuous-time signal is converted into a discrete sequence of samples, and under what conditions the original signal can be recovered without loss. In a Cyber-Physical System (CPS), every measurement that enters a digital controller, edge node, or analytics pipeline passes through a sampling process. The choice of sampling rate, the presence or absence of an anti-aliasing filter, and the timing quality of the sampling clock determine whether digital data faithfully represents the physical process or contains irreversible artifacts. Aliasing, the folding of out-of-band energy into the band of interest, cannot be removed after sampling, so it must be prevented in the analog domain or by oversampling.

### 1. Foundations of Sampling

#### 1.1 Ideal Sampling Model

Ideal sampling multiplies a continuous-time signal $x(t)$ by an impulse train with period $T_s = 1/f_s$:

$$x_s(t) = x(t)\sum_{n=-\infty}^{\infty}\delta(t - nT_s) = \sum_{n=-\infty}^{\infty}x(nT_s)\,\delta(t - nT_s)$$

The discrete sequence is $x[n] = x(nT_s)$. Real converters use a sample-and-hold (S/H) circuit with finite aperture time rather than ideal impulses, which introduces additional effects discussed in Section 6.

#### 1.2 Spectral Interpretation

Multiplication in time corresponds to convolution in frequency. The impulse train has a spectrum that is itself an impulse train at multiples of $f_s$, so the sampled signal's spectrum is a periodic replication of the original spectrum $X(f)$:

$$X_s(f) = f_s\sum_{k=-\infty}^{\infty}X(f - kf_s)$$

Each replica (image) is centered at an integer multiple of $f_s$. If the replicas do not overlap, the original spectrum can be recovered by an ideal low-pass filter. If they overlap, information is lost (aliasing).

```mermaid
flowchart LR
    X[Continuous signal x of t] --> AAF[Anti-aliasing low-pass filter]
    AAF --> SH[Sample and hold]
    SH --> Q[Quantizer]
    Q --> XN[Discrete sequence x of n]
    CLK[Sampling clock fs] --> SH
```

**Key Points**

- Sampling makes the spectrum periodic with period $f_s$.
- Recovery is possible only when the replicas are separated.
- Quantization (amplitude discretization) is a separate operation from sampling (time discretization).

### 2. The Nyquist–Shannon Sampling Theorem

#### 2.1 Statement

A signal that is band-limited so that $X(f) = 0$ for $|f| > f_{max}$ is completely determined by its samples if the sampling rate satisfies:

$$f_s > 2f_{max}$$

The quantity $f_N = f_s/2$ is the Nyquist frequency, and $2f_{max}$ is the Nyquist rate. The inequality is strict for general signals: a sinusoid at exactly $f_s/2$ can be sampled at its zero crossings and produce all-zero samples, depending on phase.

#### 2.2 Ideal Reconstruction (Whittaker–Shannon Interpolation)

When the criterion is satisfied, the original signal is recovered by:

$$x(t) = \sum_{n=-\infty}^{\infty}x[n]\,\text{sinc}\!\left(\frac{t - nT_s}{T_s}\right), \qquad \text{sinc}(u) = \frac{\sin(\pi u)}{\pi u}$$

This corresponds to an ideal brick-wall low-pass filter with cutoff $f_s/2$. The ideal reconstruction filter is non-causal and infinitely long, so practical reconstruction uses realizable filters and accepts small errors.

#### 2.3 Practical Considerations

| Assumption of the theorem | Reality in CPS |
| --- | --- |
| Perfectly band-limited signal | Real signals have noise and broadband content; band-limiting is approximate |
| Infinite observation time | Finite records cause spectral leakage |
| Ideal impulse sampling | Finite aperture and S/H behavior |
| Perfect clock | Clock jitter perturbs sample instants |
| Infinite amplitude resolution | Quantization adds noise |
| Ideal reconstruction filter | Realizable filters have transition bands and phase distortion |

Because of these gaps, practical systems sample well above the theoretical minimum, commonly 2.5 to 10 times $f_{max}$ for data acquisition, and often 10 to 20 times the closed-loop bandwidth for control (a guideline rather than a rule).

### 3. Aliasing

#### 3.1 Mechanism

A tone at frequency $f_{in}$ is indistinguishable, after sampling, from tones at $f_{in} \pm kf_s$. The apparent (aliased) frequency observed in the baseband $[0, f_s/2]$ is:

$$f_{alias} = \left|f_{in} - k f_s\right|, \quad k = \text{round}\!\left(\frac{f_{in}}{f_s}\right)$$

**Example: Aliased Frequency Calculation**

A vibration sensor is sampled at $f_s = 1000\ \text{Hz}$.

| Input Frequency (Hz) | $k$ | Apparent Frequency (Hz) |
| --- | --- | --- |
| 300 | 0 | 300 |
| 700 | 1 | 300 |
| 1300 | 1 | 300 |
| 1700 | 2 | 300 |
| 600 | 1 | 400 |

A 700 Hz component and a genuine 300 Hz component are indistinguishable in the sampled data, which can lead to false diagnoses in condition monitoring.

#### 3.2 Folding Diagram and Nyquist Zones

The frequency axis divides into Nyquist zones of width $f_s/2$. Zone 1 is $[0, f_s/2]$, zone 2 is $[f_s/2, f_s]$, and so on. Frequencies in even-numbered zones appear spectrally inverted in baseband, and those in odd-numbered zones appear non-inverted.

```mermaid
flowchart LR
    Z1[Zone 1: 0 to fs/2 - direct] --> Z2[Zone 2: fs/2 to fs - mirrored]
    Z2 --> Z3[Zone 3: fs to 3fs/2 - direct]
    Z3 --> Z4[Zone 4: 3fs/2 to 2fs - mirrored]
    Z4 --> B[All fold into baseband 0 to fs/2]
```

#### 3.3 Time-Domain Manifestations

- **Wagon-wheel effect**: rotating machinery filmed or strobed at a rate near the rotation frequency appears stationary or reversed.
- **Stroboscopic measurement error**: sampling a periodic process synchronously with its period yields a constant value.
- **Moiré-like beat patterns** in trend data when a process oscillates at a frequency slightly different from a multiple of the logging rate.
- **Control-loop disturbances**: high-frequency noise or switching ripple aliasing into the control band appears as low-frequency drift the controller then tries to correct.

**Example: Sampled Tone Demonstration (Python)**

```python
import numpy as np

fs = 1000.0
n = np.arange(0, 1000)
t = n / fs

x_true  = np.sin(2 * np.pi * 300 * t)   # genuine 300 Hz
x_alias = np.sin(2 * np.pi * 700 * t)   # 700 Hz, aliases to 300 Hz (with inversion)

# sin(2*pi*700*n/fs) = sin(2*pi*n - 2*pi*300*n/fs) = -sin(2*pi*300*n/fs)
print(np.allclose(x_alias, -x_true, atol=1e-9))
```

**Output**

The comparison prints `True`, showing that the sampled 700 Hz sinusoid equals the negated sampled 300 Hz sinusoid. The aliased tone appears at 300 Hz with inverted phase, and no processing of the sampled data can distinguish it from a real 300 Hz component.

#### 3.4 Aliasing of Noise

Broadband noise also folds. With white noise of density $e_n$ present up to a wide analog bandwidth $B_{analog}$ and no anti-aliasing filter, the folded noise in the baseband is increased approximately by the ratio $B_{analog}/(f_s/2)$ in power, degrading the signal-to-noise ratio (SNR). This noise folding is why wideband amplifier noise can dominate the measurement floor in a poorly filtered system.

### 4. Anti-Aliasing Filter (AAF) Design

#### 4.1 Requirements

An AAF attenuates content that would alias into the band of interest. The lowest frequency that folds onto $f_{max}$ is $f_s - f_{max}$, so the filter must provide the required attenuation at that frequency.

$$A_{req}(f_s - f_{max}) \approx 6.02N + 1.76\ \text{dB}$$

for suppression to the least significant bit (LSB) level of an $N$-bit converter (a conservative target, which can be relaxed when the actual out-of-band content is small).

Guard-band design: the passband edge at $f_{max}$, the stopband edge at $f_s - f_{max}$, and the ratio between them set the required filter order:

$$\text{Transition ratio} = \frac{f_s - f_{max}}{f_{max}}$$

#### 4.2 Filter Order Estimation

For an $n$-th order Butterworth filter with cutoff $f_c = f_{max}$, attenuation at frequency $f$ well above cutoff is approximately $20n\log_{10}(f/f_c)$ dB. Solving for the order:

$$n \ge \frac{A_{req}}{20\log_{10}\!\left(\dfrac{f_s - f_{max}}{f_c}\right)}$$

**Example: AAF Order Selection**

A 12-bit acquisition samples at $f_s = 10\ \text{kHz}$ with $f_{max} = 1\ \text{kHz}$. The alias frequency is 9 kHz and the target attenuation is $6.02 \times 12 + 1.76 \approx 74\ \text{dB}$:

$$n \ge \frac{74}{20\log_{10}(9)} = \frac{74}{19.08} \approx 3.9$$

A 4th-order Butterworth filter meets the requirement on paper. Passband droop at $f_{max}$ (3 dB at $f_c$ for a Butterworth response) must be accounted for, so the cutoff is often placed above $f_{max}$, which slightly relaxes the stopband margin.

#### 4.3 Filter Type Trade-offs

| Filter | Roll-off per Order | Passband | Group Delay | Suitability |
| --- | --- | --- | --- | --- |
| Butterworth | Moderate | Maximally flat | Moderate variation | General-purpose AAF |
| Chebyshev Type I | Steeper | Ripple | Larger variation | Sharp cutoff when ripple is acceptable |
| Bessel | Gentle | Flat | Nearly constant | Preserving pulse and transient shape |
| Elliptic | Steepest | Ripple in both bands | Large variation | Minimum order for a given specification |

Filters with nonlinear phase distort transient waveforms, which matters for impact detection, pulse timing, and vibration waveform analysis. Filters also add group delay in the control feedback path.

#### 4.4 Oversampling and Digital Decimation

An alternative to a steep analog AAF is to sample at a much higher rate $f_s' = M f_s$ so that the required analog transition band becomes wide, permitting a simple first- or second-order analog filter. A digital low-pass filter then removes the residual out-of-band content, and the sequence is decimated by $M$:

```mermaid
flowchart LR
    A[Simple analog RC or 2nd-order filter] --> B[ADC at M times fs]
    B --> C[Digital FIR or IIR low-pass]
    C --> D[Downsample by M]
    D --> E[Output at fs]
```

Delta-sigma converters implement this approach internally: the modulator oversamples heavily and the digital decimation filter provides the sharp roll-off, which is why they need only a simple analog AAF.

**Key Points**

- Aliasing must be prevented before sampling; digital filtering after sampling cannot remove it.
- Oversampling shifts complexity from analog filter hardware to inexpensive digital filtering.
- Decimation must always be preceded by a low-pass filter, otherwise aliasing recurs in the downsampled data.

**Example: Decimation With and Without Filtering (Python)**

```python
import numpy as np
from scipy import signal

fs = 10_000.0
t = np.arange(0, 1.0, 1 / fs)
x = np.sin(2 * np.pi * 100 * t) + 0.5 * np.sin(2 * np.pi * 3200 * t)  # 3200 Hz is out of band after M=5

M = 5  # new rate = 2000 Hz, Nyquist = 1000 Hz

# Naive downsampling: 3200 Hz aliases to |3200 - 2*2000| = 800 Hz
y_naive = x[::M]

# Proper decimation: anti-alias FIR is applied before downsampling
y_good = signal.decimate(x, M, ftype="fir", zero_phase=True)

def peak_freqs(y, fs_new, count=2):
    spec = np.abs(np.fft.rfft(y * np.hanning(len(y))))
    freqs = np.fft.rfftfreq(len(y), 1 / fs_new)
    idx = np.argsort(spec)[-count:]
    return sorted(np.round(freqs[idx], 1))

print("naive :", peak_freqs(y_naive, fs / M))
print("proper:", peak_freqs(y_good, fs / M))
```

**Output**

The naive result shows spectral peaks near 100 Hz and 800 Hz, where the 800 Hz peak is the 3200 Hz tone folded into baseband. The properly decimated result is dominated by the 100 Hz peak, because the FIR filter removes the 3200 Hz content before downsampling (the second listed frequency in the proper case is a low-level leakage bin, so its exact value can vary).

### 5. Bandpass Sampling (Undersampling)

When a signal occupies a known narrow band $[f_L, f_H]$ with bandwidth $B = f_H - f_L$ far smaller than its center frequency, it can be sampled at a rate below $2f_H$ without aliasing overlap, provided the band lies wholly inside one Nyquist zone. The valid sampling rate ranges satisfy:

$$\frac{2f_H}{k} \le f_s \le \frac{2f_L}{k-1}, \quad 1 \le k \le \left\lfloor \frac{f_H}{B} \right\rfloor$$

The minimum theoretical rate is approaching $2B$, and practical designs use a comfortable multiple of that. Requirements include:

- A bandpass filter that rejects everything outside the band before sampling
- A converter with input bandwidth and S/H performance adequate for the highest frequency $f_H$, not just for $f_s$
- Low clock jitter, since jitter noise scales with the input frequency rather than the sample rate

**Example: Bandpass Sampling Rate**

A vibration sensor's resonance-based signal occupies 9.5 kHz to 10.5 kHz ($B = 1\ \text{kHz}$). Consider $k = 10$:

$$\frac{2 \times 10500}{10} = 2100\ \text{Hz} \le f_s \le \frac{2 \times 9500}{9} \approx 2111\ \text{Hz}$$

A sampling rate of about 2.1 kHz is valid, but the window is very narrow, so small clock drift could cause the band to straddle a zone edge. Choosing a lower $k$ gives wider windows (for example $k = 4$ gives $5250\ \text{Hz} \le f_s \le 6333\ \text{Hz}$), trading rate for robustness.

### 6. Non-Ideal Sampling Effects

#### 6.1 Aperture Effects and Sample-and-Hold Behavior

A real S/H holds each sample for a finite time (zero-order hold, ZOH). In reconstruction, the ZOH imposes a sinc-shaped frequency response:

$$|H_{ZOH}(f)| = \left|\frac{\sin(\pi f/f_s)}{\pi f/f_s}\right|$$

At $f = f_s/2$ the amplitude droop is about $-3.9\ \text{dB}$, and at $f = f_s/4$ about $-0.9\ \text{dB}$. Inverse-sinc compensation in digital or analog form corrects this droop where flat response near the Nyquist frequency is required.

#### 6.2 Clock Jitter

Random variation $\sigma_t$ (RMS) in the sampling instant produces an error proportional to the signal slew rate. The jitter-limited SNR for a full-scale sinusoid at $f_{in}$ is:

$$SNR_{jitter} = -20\log_{10}\!\left(2\pi f_{in}\,\sigma_t\right)\ \text{dB}$$

**Example: Jitter Requirement**

To keep jitter from limiting a 14-bit converter (ideal SNR about 86 dB) at $f_{in} = 50\ \text{kHz}$:

$$\sigma_t \le \frac{10^{-86/20}}{2\pi \times 50\times10^3} \approx \frac{5.0\times10^{-5}}{3.14\times10^{5}} \approx 0.16\ \text{ns}$$

An RMS jitter budget of roughly 160 ps (including the clock source, clock distribution, and converter aperture jitter) is needed, and in practice a margin is added.

#### 6.3 Quantization Noise and Total SNR

Amplitude quantization to $N$ bits adds noise with RMS value $V_{LSB}/\sqrt{12}$, giving the ideal SNR:

$$SNR_{q} = 6.02N + 1.76\ \text{dB}$$

Independent noise contributions combine in power:

$$SNR_{total} = -10\log_{10}\!\left(10^{-SNR_q/10} + 10^{-SNR_{jitter}/10} + 10^{-SNR_{thermal}/10}\right)$$

#### 6.4 Spectral Leakage and Windowing

Analyzing a finite record of $N_s$ samples with the discrete Fourier transform (DFT) implicitly assumes periodicity. If the record does not contain an integer number of cycles, energy spreads across bins (leakage). Window functions reduce leakage at the cost of frequency resolution.

| Window | Main-Lobe Width | Side-Lobe Level | Typical Use |
| --- | --- | --- | --- |
| Rectangular | Narrowest | Highest (about -13 dB) | Coherent sampling, transients |
| Hann | Moderate | About -31 dB | General-purpose spectrum analysis |
| Hamming | Moderate | About -41 dB | Narrowband separation |
| Blackman | Wider | About -58 dB | High dynamic range |
| Flat-top | Widest | Very low | Amplitude accuracy of a tone |

The DFT frequency resolution is:

$$\Delta f = \frac{f_s}{N_s} = \frac{1}{T_{record}}$$

Coherent sampling, choosing $f_s$ and $N_s$ so that an integer number of signal cycles $M_c$ fits in the record ($f_{in} = M_c f_s/N_s$ with $M_c$ and $N_s$ co-prime), eliminates leakage for a single tone without needing a window.

### 7. Multi-Channel and Timing Considerations

#### 7.1 Inter-Channel Skew

In multiplexed acquisition, channels are sampled sequentially with skew $\Delta t$. The phase error at signal frequency $f$ is:

$$\Delta\phi = 360^\circ\cdot f\cdot\Delta t$$

**Example: Skew Effect**

With $\Delta t = 5\ \mu\text{s}$ between two channels and a 1 kHz signal, $\Delta\phi = 1.8^\circ$. The same skew at 50 Hz produces $0.09^\circ$. Simultaneous sampling or software skew correction (by interpolation, using known channel timing) is needed where phase between channels matters, such as power measurement or vibration phase analysis.

#### 7.2 Timestamping and Time Synchronization

In distributed Industry 4.0 architectures, samples from different nodes must be aligned on a common timeline. Best practice is to capture timestamps in hardware at the acquisition event, using a clock disciplined by IEEE 1588 Precision Time Protocol (PTP) or a Time-Sensitive Networking (TSN) time base. Software timestamps taken after buffering or network transfer add variable latency, which acts as effective jitter on the sampling instants and can produce apparent aliasing in fused data.

#### 7.3 Irregular and Event-Based Sampling

| Scheme | Description | Consideration |
| --- | --- | --- |
| Uniform (periodic) | Fixed $T_s$ | Standard theory applies |
| Nonuniform | Varying intervals | Reconstruction requires specialized methods; can convert aliasing to broadband noise |
| Event-triggered (send-on-delta) | Sample when the signal changes by a threshold | Reduces network load; Nyquist analysis does not directly apply |
| Compressed sensing | Sub-Nyquist rates for sparse signals | Requires sparsity and a suitable measurement matrix ([Inference]: performance is application dependent) |

### 8. Sampling in Control and Monitoring Applications

#### 8.1 Choosing the Sampling Rate for Control

The sampling rate of a digital controller should be chosen relative to the closed-loop bandwidth $\omega_{bw}$. A common guideline:

$$f_s \approx 10\text{ to }30 \times f_{bw}$$

The sampling process and zero-order hold add an effective delay of about $T_s/2$, modeled as:

$$G_{ZOH}(s) = \frac{1 - e^{-sT_s}}{s} \approx T_s\,e^{-sT_s/2}$$

This delay reduces phase margin. The phase lag at crossover frequency $\omega_c$ from the ZOH is approximately:

$$\Delta\phi_{ZOH} \approx -\frac{\omega_c T_s}{2}\ \text{rad}$$

**Example: Phase Margin Loss**

For a loop with crossover at 100 Hz sampled at 2 kHz, $T_s = 0.5\ \text{ms}$:

$$\Delta\phi_{ZOH} \approx -\frac{2\pi\times100\times0.0005}{2} = -0.157\ \text{rad} \approx -9^\circ$$

Halving the sampling rate to 1 kHz doubles the loss to about 18°, which may push the loop toward instability.

#### 8.2 Sampling for Condition Monitoring

| Application | Typical Signal Content | Sampling Guidance |
| --- | --- | --- |
| Temperature and pressure logging | Below a few Hz | 1 to 10 Hz often sufficient; a simple analog filter suffices |
| Motor current signature analysis | Line frequency and sidebands, up to a few kHz | Several kHz; AAF required |
| Rolling-bearing vibration | Defect frequencies to a few kHz, resonances to tens of kHz | Tens of kHz; envelope analysis needs the resonance band captured |
| Gear-mesh vibration | Mesh harmonics to several kHz | 10 to 50 kHz depending on gear and harmonics of interest |
| Acoustic emission | 100 kHz to 1 MHz | High-speed acquisition; often bandpass or hardware feature extraction |
| Power-quality analysis | Harmonics to 2 kHz or 9 kHz for supraharmonics | 10 kHz and up depending on the standard used |

Rates in the table are illustrative; the correct choice depends on the fault physics, machine speed, and diagnostic method, and should be derived from a spectral analysis of representative data.

#### 8.3 Edge Data Reduction Without Aliasing

Industry 4.0 edge nodes often reduce data volume before transmission. Correct practice is:

1. Acquire at a rate that satisfies the Nyquist criterion for the highest frequency of diagnostic interest, with an AAF.
2. Extract features (RMS, peak, kurtosis, band energies, spectra) at the edge from the properly sampled data.
3. Transmit features or decimated data (decimation preceded by a low-pass filter) rather than naive subsampled raw data.

**Example: Feature Extraction Block (Python)**

```python
import numpy as np
from scipy import signal

def band_energy(x, fs, f_lo, f_hi):
    """Return power of x within [f_lo, f_hi] using a Welch PSD estimate."""
    f, pxx = signal.welch(x, fs=fs, nperseg=min(len(x), 4096))
    mask = (f >= f_lo) & (f <= f_hi)
    return np.trapz(pxx[mask], f[mask])

def features(x, fs):
    rms = np.sqrt(np.mean(x**2))
    peak = np.max(np.abs(x))
    crest = peak / rms if rms > 0 else np.nan
    return {
        "rms": rms,
        "peak": peak,
        "crest_factor": crest,
        "band_1_2kHz": band_energy(x, fs, 1000, 2000),
    }
```

### 9. Verification and Diagnosing Aliasing

Aliasing can be difficult to detect because aliased components look like legitimate signals. Recommended checks:

1. **Change the sampling rate**: if a spectral peak moves when $f_s$ changes but the physical source has not, that peak is an alias. True components remain at fixed frequencies.
2. **Inspect the analog path**: measure the signal with a wide-bandwidth oscilloscope or spectrum analyzer at the ADC input to reveal content above $f_s/2$.
3. **Short the input**: with the AAF and amplifier in place, verify that the noise floor matches the calculated noise budget and contains no unexplained tones.
4. **Sweep a test tone**: inject a sine wave sweeping past $f_s/2$ and confirm the measured amplitude falls at the expected AAF roll-off rate rather than reappearing at a mirrored frequency.
5. **Compare to a higher-rate reference**: acquire the same signal temporarily at a much higher rate and compare spectra.

```mermaid
flowchart TD
    A[Unexpected spectral peak] --> B[Change sampling rate fs]
    B --> C{Peak frequency moved?}
    C -- Yes --> D[Alias: improve AAF or raise fs]
    C -- No --> E[Real component or in-band interference]
    D --> F[Re-verify with swept tone and shorted input]
    E --> G[Investigate source: mains, drive harmonics, resonance]
```

### 10. Design Workflow

1. Determine $f_{max}$ from process physics, fault frequencies, or control bandwidth, including harmonics that carry diagnostic value.
2. Identify sources of out-of-band energy (switching ripple, motor drives, EMI, sensor resonances) and measure their amplitude.
3. Choose $f_s$ with margin (commonly 2.5 to 10 times $f_{max}$), balancing data volume and analog filter complexity.
4. Compute the required AAF attenuation and order, considering oversampling with digital decimation as an alternative.
5. Select filter type according to the phase and transient requirements (Bessel for waveform fidelity, Butterworth or Chebyshev for magnitude selectivity).
6. Budget clock jitter, quantization noise, and thermal noise into total SNR.
7. Synchronize sampling across channels and nodes, with hardware timestamps.
8. Validate with the diagnostic checks in Section 9 on the real hardware and cabling.

**Example: End-to-End Sizing for a Bearing Vibration Channel**

Requirements: accelerometer with resonance near 25 kHz, need bearing defect frequencies below 2 kHz plus a structural resonance band at 8 to 12 kHz for envelope analysis, 16-bit converter.

1. **Band of interest**: $f_{max} = 12\ \text{kHz}$.
2. **Sampling rate**: choose $f_s = 50\ \text{kHz}$ (about 4 times $f_{max}$) to leave a wide transition band.
3. **Alias frequency**: $f_s - f_{max} = 38\ \text{kHz}$, ratio to a 12 kHz cutoff is about 3.2.
4. **Required attenuation**: $6.02 \times 16 + 1.76 \approx 98\ \text{dB}$ for full suppression. The Butterworth order estimate is $98 / (20\log_{10}3.2) = 98/10.1 \approx 9.7$, which is impractical for an analog filter.
5. **Alternative**: sample at 200 kHz, giving an alias frequency of 188 kHz (ratio about 15.7). The estimate becomes $98/(20\log_{10}15.7) = 98/23.9 \approx 4.1$, so a 4th-order analog filter suffices, followed by a digital FIR low-pass and decimation by 4 to 50 kSPS.
6. **Sensor resonance**: the 25 kHz mounted resonance can amplify content above the band, and it must be attenuated by the AAF or a mechanical filter, otherwise it aliases into the 8 to 12 kHz envelope band at 50 kSPS (25 kHz sits exactly at the Nyquist frequency, folding onto itself).
7. **Jitter budget**: at $f_{in} = 12\ \text{kHz}$, keeping jitter-limited SNR above about 98 dB requires $\sigma_t \lesssim 0.1\ \text{ns}$.

### 11. Common Pitfalls

- Sampling at just over twice the highest frequency of interest without a guard band, leaving no room for a realizable anti-aliasing filter
- Omitting the analog AAF and relying on digital filtering after sampling
- Ignoring sensor resonances, switching ripple, and EMI as sources of out-of-band energy
- Decimating or downsampling data without low-pass filtering first
- Assuming the anti-aliasing filter protects only the signal band and not the noise floor (noise folding)
- Choosing a filter with excessive group-delay variation for waveform-shape-sensitive analyses
- Neglecting clock jitter at high input frequencies
- Treating quantization and sampling as the same effect
- Ignoring inter-channel skew in multiplexed acquisition
- Using software timestamps for time-sensitive multi-node data fusion
- Applying Nyquist analysis directly to event-triggered or nonuniform sampling schemes without adapting the theory
- Selecting sampling rate for control without accounting for zero-order-hold delay in the phase margin

### 12. Conclusion

Sampling theory establishes that a band-limited signal can be reconstructed exactly from uniformly spaced samples only if the sampling rate exceeds twice its highest frequency, and it shows that violating this condition irreversibly folds out-of-band energy onto the band of interest. In practice, robust CPS acquisition combines a sampling rate with margin, an anti-aliasing filter matched to the converter's resolution, optional oversampling with digital decimation, careful jitter and timing control, and verification on real hardware. Applying these principles ensures that the digital data feeding control loops, condition monitoring, and Industry 4.0 analytics represents the physical process rather than artifacts of the sampling operation.

**Related Topics**

- Analog to Digital and Digital to Analog Conversion
- Delta-Sigma Modulators and Digital Decimation Filters
- Amplifiers, Filters, and Instrumentation Circuits
- Digital Filter Design (FIR and IIR)
- Discrete Fourier Transform, FFT, and Spectral Analysis
- Multirate Signal Processing (Decimation and Interpolation)
- Discrete-Time Control and Sampled-Data Systems
- Time-Synchronized Data Acquisition (IEEE 1588, TSN)
- Compressed Sensing and Sub-Nyquist Acquisition
- Event-Triggered Sampling and Communication in CPS