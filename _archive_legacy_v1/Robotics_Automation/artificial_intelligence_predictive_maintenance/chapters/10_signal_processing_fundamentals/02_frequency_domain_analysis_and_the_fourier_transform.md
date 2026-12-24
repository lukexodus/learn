## Frequency Domain Analysis and the Fourier Transform


### Overview

Frequency domain analysis transforms a time-domain signal into a representation of its constituent frequency components, revealing periodicities and harmonic content that are often invisible or ambiguous in the raw time-domain waveform. This is the analytical foundation of most rotating machinery diagnostics, since nearly every mechanical fault mechanism — imbalance, misalignment, bearing defects, gear mesh faults, electrical faults — produces energy concentrated at specific, physically predictable frequencies rather than uniformly across the spectrum, making frequency-domain analysis the primary tool for translating a raw vibration or current signal into an actionable fault diagnosis.

### The Fourier Transform: Theoretical Foundation

#### Continuous and Discrete Fourier Transform

The Fourier transform decomposes a signal into a sum of sinusoidal components at different frequencies, amplitudes, and phases. For a continuous time signal $x(t)$:

$$X(f) = \int_{-\infty}^{\infty} x(t) e^{-j2\pi ft}\, dt$$

For digitally sampled data (the practical case in all PdM systems), the **Discrete Fourier Transform (DFT)** operates on a finite sequence of $N$ samples:

$$X_k = \sum_{n=0}^{N-1} x_n e^{-j2\pi kn/N}, \quad k = 0, 1, \dots, N-1$$

**Key Points**

- The **Fast Fourier Transform (FFT)** is not a different mathematical transform but an efficient computational algorithm for computing the DFT, reducing computational complexity from $O(N^2)$ (direct DFT computation) to $O(N \log N)$ — this efficiency gain is what makes real-time or near-real-time spectral analysis of industrial sensor data computationally practical at the sample rates and data volumes typical of vibration monitoring.
- FFT algorithms conventionally require the number of samples $N$ to be a power of 2 for the classic radix-2 algorithm (though modern FFT implementations, such as those in most signal processing libraries, efficiently handle arbitrary sample counts via mixed-radix algorithms), a practical consideration when selecting acquisition block sizes.

#### Frequency Resolution and the Sampling Theorem

**Key Points**

- **Frequency resolution** ($\Delta f$) of an FFT is determined by the sample rate ($f_s$) and the number of samples ($N$) in the analysis window: $\Delta f = f_s / N$. Achieving finer frequency resolution (smaller $\Delta f$) requires either a longer acquisition time (more samples at a fixed sample rate) or, equivalently, more samples at the same duration — a fundamental trade-off between frequency resolution and the time required to acquire the data.
- The **Nyquist-Shannon sampling theorem** establishes that a signal must be sampled at a rate at least twice its highest frequency component of interest ($f_s \geq 2f_{max}$) to avoid **aliasing** — a phenomenon where frequency content above the Nyquist frequency ($f_s/2$) is incorrectly represented as a lower, false frequency in the sampled data.
- **Anti-aliasing filters** (analog low-pass filters applied before digitization) are standard practice in vibration data acquisition hardware to remove frequency content above the Nyquist frequency before sampling, preventing aliasing artifacts that could otherwise be misinterpreted as genuine (but false) low-frequency fault signatures.

### Spectral Leakage and Windowing

**Key Points**

- **Spectral leakage** occurs because the FFT implicitly assumes the analyzed signal segment is periodic (repeats exactly at the boundaries of the analysis window); if the actual signal does not contain an exact integer number of cycles within the window, discontinuities at the window boundaries "leak" spectral energy into adjacent frequency bins, smearing what should be a sharp spectral peak into a broader, less precise one.
- **Window functions** (Hanning, Hamming, Flat-Top, Blackman-Harris, and others) taper the signal amplitude toward zero at the edges of the analysis window before the FFT is computed, reducing the discontinuity-driven leakage at the cost of some frequency resolution and amplitude accuracy — the specific window choice involves a trade-off between frequency resolution (how well closely-spaced frequency peaks can be distinguished) and amplitude accuracy (how accurately the true peak amplitude is represented), with different windows optimized differently along this trade-off.
- The **Hanning window** is a commonly used general-purpose choice offering a reasonable balance for typical vibration analysis; the **Flat-Top window** offers superior amplitude accuracy (important for calibration or precise amplitude-based severity assessment) at the cost of wider, less frequency-resolved peaks, making window selection application-dependent rather than a single universal default.

### Interpreting the Vibration Spectrum

#### Fundamental and Harmonic Frequencies

**Key Points**

- Rotating machinery fault frequencies are typically expressed as multiples ("orders") of the shaft's rotational speed (1X, 2X, 3X, etc., where 1X is the fundamental running speed frequency) — this "orders" framing is particularly useful because it remains meaningful across varying operating speeds, unlike a fixed absolute frequency value.
- Common fault-to-order associations (well-established in vibration analysis practice, though always considered alongside other diagnostic evidence rather than in isolation): predominant 1X energy often indicates imbalance; predominant 2X energy often indicates misalignment or looseness; a broad "harmonic series" of many orders (3X, 4X, 5X, etc.) often indicates mechanical looseness or a more severe/complex fault condition.
- **[Inference]** These order-to-fault associations are well-established general diagnostic heuristics widely taught and used in vibration analysis practice, but definitive fault diagnosis in practice typically also considers phase relationships, the specific amplitude pattern across multiple orders, trending over time, and other complementary diagnostic evidence (from time-domain or envelope analysis, for instance) rather than treating a single dominant order in isolation as conclusive.

#### Sidebands and Modulation

**Key Points**

- **Sidebands** — smaller spectral peaks appearing at regular frequency offsets on either side of a larger "carrier" peak — indicate that the carrier frequency's amplitude or phase is being modulated by a lower-frequency process, a signature pattern seen in gear mesh frequency modulation by shaft rotation (indicating eccentricity or a localized gear tooth fault) and in motor current spectra modulated by mechanical fault frequencies (the physical basis of MCSA, as discussed in the electrical signature sensing context).
- The spacing between sidebands directly reveals the modulating frequency, making sideband pattern analysis a powerful diagnostic tool once the underlying physical relationship for a specific fault type (gear mesh, bearing, electrical) is understood.

#### Spectral Averaging

**Key Points**

- Multiple successive FFT computations are commonly averaged together (linear averaging) to reduce the influence of random noise on the resulting spectrum, since random noise tends to average toward a lower, flatter level across multiple spectra while genuine periodic signal content reinforces consistently — directly analogous in principle to time synchronous averaging's noise-reduction mechanism, but applied in the frequency domain across successive spectral snapshots rather than in the time domain across shaft-synchronized cycles.
- **Peak-hold averaging** (retaining the maximum value observed at each frequency bin across multiple spectra, rather than averaging) is used specifically to capture transient or intermittent fault-related peaks that might be averaged away or diluted under linear averaging — useful for detecting an intermittent fault that does not produce a consistent spectral signature on every single measurement.

### Advanced Frequency-Domain Techniques

#### Cepstrum Analysis

The cepstrum is the inverse Fourier transform of the logarithm of a signal's power spectrum, effectively treating the spectrum itself as a signal and searching for periodicity within it.

**Key Points**

- Cepstrum analysis is particularly useful for detecting families of evenly spaced harmonics or sidebands (common in gear mesh fault signatures with their characteristic sideband families) that can be difficult to fully characterize by visual inspection of a complex spectrum with many overlapping harmonic series, since the cepstrum consolidates a repeating spectral pattern into a single, more clearly identifiable peak ("quefrency," in cepstrum terminology).

#### Order Tracking

For machinery operating at variable speed (as opposed to constant speed), a standard fixed-frequency FFT spectrum becomes difficult to interpret since fault frequencies shift with speed. **Order tracking** resamples the vibration signal synchronously with shaft rotation (using a tachometer reference) prior to spectral analysis, producing a spectrum expressed in orders of shaft speed that remains stable and interpretable even as the actual operating speed varies over time.

**Key Points**

- Order tracking is essential for effective vibration-based diagnostics on variable-speed equipment (VFD-driven motors, wind turbines, some compressors) where fixed-frequency spectral analysis would otherwise produce a smeared, difficult-to-interpret spectrum as fault-related frequencies continuously shift with changing operating speed.

### Spectral Analysis Comparison Summary

| Technique | Purpose | Typical Application |
| --- | --- | --- |
| Standard FFT | Basic frequency decomposition | General spectral diagnosis at fixed/near-constant speed |
| Windowed FFT (Hanning, Flat-Top) | Reduce spectral leakage | Standard practice for all practical FFT-based vibration analysis |
| Linear Spectral Averaging | Reduce random noise influence | Improving SNR for consistent, steady-state fault signatures |
| Peak-Hold Averaging | Capture intermittent/transient peaks | Detecting intermittent or infrequent fault-related events |
| Cepstrum Analysis | Identify harmonic/sideband families | Gear mesh fault diagnosis with complex sideband patterns |
| Order Tracking | Speed-independent spectral analysis | Variable-speed machinery (VFD-driven motors, wind turbines) |

### Frequency Domain Analysis Pipeline

```mermaid
flowchart TD
    A[Raw Time-Domain Signal] --> B[Anti-Aliasing Filter]
    B --> C[Analog-to-Digital Sampling at f_s]
    C --> D[Apply Window Function]
    D --> E[Compute FFT]
    E --> F{Operating Condition}
    F -->|Constant Speed| G[Fixed-Frequency Spectrum]
    F -->|Variable Speed| H[Order Tracking / Synchronous Resampling]
    G --> I[Fault Frequency / Order Identification]
    H --> I
    I --> J[Sideband Pattern Analysis]
    I --> K[Cepstrum Analysis for Harmonic Families]
    G --> L{Averaging Method}
    L -->|Steady Noise Reduction| M[Linear Averaging]
    L -->|Intermittent Fault Capture| N[Peak-Hold Averaging]
    J --> O[Fault Diagnosis]
    K --> O
    M --> O
    N --> O
    O --> P[PdM Feature Store / Alarming]
```

### Windowing Effect on Spectral Leakage Illustration (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 300">
<text x="400" y="25" font-size="16" font-weight="bold" text-anchor="middle" fill="#111">Effect of Windowing on Spectral Leakage (svg_diagram)</text>
<line x1="80" y1="250" x2="720" y2="250" stroke="#333" stroke-width="2" />
<line x1="80" y1="250" x2="80" y2="50" stroke="#333" stroke-width="2" />
<text x="400" y="280" font-size="12" text-anchor="middle">Frequency</text>
<text x="35" y="150" font-size="12" text-anchor="middle" transform="rotate(-90,35,150)">Amplitude</text>
<path d="M 300,250 L 350,240 L 370,150 L 390,60 L 410,150 L 430,240 L 500,250" stroke="#357" stroke-width="2.5" fill="none" />
<text x="390" y="50" font-size="11" fill="#357" text-anchor="middle">No window (rectangular): sharp but leaky sidelobes</text>
<path d="M 280,250 Q 330,245 360,200 Q 390,90 400,90 Q 410,90 440,200 Q 470,245 520,250" stroke="#b33" stroke-width="2.5" fill="none" />
<text x="400" y="270" font-size="11" fill="#b33" text-anchor="middle">Hanning window: reduced leakage, slightly wider peak</text>
</svg>

**Related Topics**

- Order Tracking and Synchronous Resampling for Variable-Speed Machinery Diagnostics
- Window Function Selection Trade-offs: Hanning, Flat-Top, Blackman-Harris
- Cepstrum Analysis for Gear Mesh Sideband Family Identification
- Nyquist Sampling Theorem and Anti-Aliasing Filter Design for Vibration DAQ
- Sideband Modulation Physics in Gear Mesh and Motor Current Spectra
- Envelope Analysis and the Relationship Between Time and Frequency Domain Techniques