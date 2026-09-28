## Sampling Theory and the Nyquist Criterion

### Definition and Conceptual Basis

Sampling theory addresses the conditions under which a continuous-time analog signal can be converted into a discrete-time sequence of samples and later reconstructed without loss of information. The central result, the **Nyquist-Shannon sampling theorem**, establishes the minimum sampling rate required to unambiguously represent a band-limited signal. This theory underlies every analog-to-digital conversion stage in a sensor signal chain and directly determines the required anti-aliasing filter specification discussed under Analog Filtering.

### The Nyquist-Shannon Sampling Theorem

**Key Points**

- The theorem states that a continuous-time signal containing no frequency components above $f_{max}$ can be perfectly reconstructed from its samples if it is sampled at a rate $f_s$ strictly greater than $2 f_{max}$.
- The quantity $2 f_{max}$ is called the **Nyquist rate**; the quantity $f_s / 2$ (half the actual sampling rate) is called the **Nyquist frequency**, representing the highest frequency that can be unambiguously represented at a given sampling rate.
- The theorem is a statement about *exact* reconstruction of an idealized, perfectly band-limited signal; in practice, no real-world sensor signal is perfectly band-limited, and no real sampling system achieves perfect reconstruction, which is why practical systems sample well above the strict minimum and apply anti-aliasing filtering.

**Formal Statement**

For a signal $x(t)$ whose Fourier transform $X(f)$ satisfies $X(f) = 0$ for $|f| > f_{max}$:

$$f_s > 2 f_{max}$$

is sufficient for the sample sequence $x[n] = x(nT_s)$, where $T_s = 1/f_s$, to uniquely determine $x(t)$.

### Aliasing

**Key Points**

- **Aliasing** is the distortion that occurs when a signal is sampled below its Nyquist rate: frequency components above the Nyquist frequency are not simply lost, but are misrepresented as (or "folded down" into) lower, false frequencies within the representable band, indistinguishable in the sampled data from genuine low-frequency content.
- The aliased (folded) frequency for an input component at frequency $f_{in} > f_s/2$ can be found by reflecting repeatedly around multiples of $f_s/2$; for the simplest case where $f_s/2 < f_{in} < f_s$:

$$f_{alias} = f_s - f_{in}$$

- Aliasing is not a correctable post-processing artifact — once a signal has been sampled below Nyquist, the false low-frequency content is mathematically indistinguishable from genuine signal content, meaning aliasing must be prevented *before* sampling (via anti-aliasing filtering) rather than removed afterward.

**Example**

A vibration sensor's signal contains a genuine mechanical resonance at 6 kHz, but the ADC samples at only 8 kHz (Nyquist frequency 4 kHz), well below the requirement for faithfully representing 6 kHz content. Applying the aliasing formula:

$$f_{alias} = f_s - f_{in} = 8\,\text{kHz} - 6\,\text{kHz} = 2\,\text{kHz}$$

The digitized data shows a spurious 2 kHz component that did not exist in the original mechanical vibration, and this false 2 kHz signal is indistinguishable in the sampled record from a genuine 2 kHz vibration source — a classic and well-documented failure mode when sensor sampling rate is chosen without regard to the signal's actual frequency content.

### Aliasing Illustration Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 420">
<text x="400" y="28" font-size="18" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Aliasing: Undersampled High-Frequency Signal (svg_diagram)</text>
<line x1="60" y1="200" x2="750" y2="200" stroke="#333" stroke-width="1" />
<text x="760" y="205" font-size="12" fill="#333">t</text>

<path d="M 60 200 Q 85 130 110 200 Q 135 270 160 200 Q 185 130 210 200 Q 235 270 260 200 Q 285 130 310 200 Q 335 270 360 200 Q 385 130 410 200 Q 435 270 460 200 Q 485 130 510 200 Q 535 270 560 200 Q 585 130 610 200 Q 635 270 660 200 Q 685 130 710 200" stroke="`#3a7bd5`" stroke-width="2" fill="none" />

<text x="120" y="100" font-size="12" fill="`#1a4d8f`">True signal: 6 kHz</text>

<circle cx="60" cy="200" r="5" fill="#c0392b" />
<circle cx="185" cy="130" r="5" fill="#c0392b" />
<circle cx="310" cy="200" r="5" fill="#c0392b" />
<circle cx="435" cy="270" r="5" fill="#c0392b" />
<circle cx="560" cy="200" r="5" fill="#c0392b" />
<circle cx="685" cy="130" r="5" fill="#c0392b" />
<path d="M 60 200 Q 185 100 310 200 Q 435 300 560 200 Q 685 100 810 200" stroke="#c0392b" stroke-width="2" stroke-dasharray="6,3" fill="none" />
<text x="600" y="330" font-size="12" fill="#c0392b">Reconstructed alias: 2 kHz (false)</text>

<text x="400" y="380" font-size="12" text-anchor="middle" fill="#555">Red dots: samples at 8 kHz. The sparse samples are equally consistent with</text>

<text x="400" y="398" font-size="12" text-anchor="middle" fill="#555">a genuine low-frequency (2 kHz) signal — the two are indistinguishable after sampling.</text>

</svg>

### The Role of Anti-Aliasing Filtering

**Key Points**

- Since real-world sensor signals typically contain noise and interference extending to arbitrarily high frequencies (thermal noise, EMI pickup, sensor resonances), an anti-aliasing low-pass filter is placed before the ADC to attenuate all content above the Nyquist frequency to a level below the system's noise floor or resolution limit, preventing it from aliasing into the passband.
- The filter's required cutoff frequency and rolloff steepness are jointly determined by how close the desired signal bandwidth sits to the Nyquist frequency: a signal bandwidth close to $f_s/2$ demands a steep (high-order) filter to sufficiently attenuate content just above the passband before it reaches the Nyquist frequency; more margin between signal bandwidth and Nyquist frequency permits a gentler, simpler filter.
- This connects directly to filter response family selection: Butterworth or elliptic responses are often preferred for anti-aliasing specifically because passband flatness or steep transition, respectively, are more relevant here than the phase linearity a Bessel response would prioritize.

### Oversampling

**Key Points**

- **Oversampling** refers to deliberately sampling at a rate well above the strict Nyquist minimum required for the signal bandwidth of interest.
- Oversampling provides two distinct benefits: it relaxes the required steepness (and thus complexity/cost) of the anti-aliasing filter, since the "transition band" between the signal bandwidth and the (now much higher) Nyquist frequency is wider; and, when combined with digital filtering/decimation, it can improve effective resolution beyond the ADC's native bit-width by averaging down quantization noise spread over the wider oversampled bandwidth — the same underlying mechanism exploited explicitly and architecturally by sigma-delta ADC design.
- The tradeoff for oversampling is increased data rate/throughput requirement (more raw samples must be acquired, transferred, and processed) prior to any decimation/downsampling stage.

**Example**

A sensor signal of interest is band-limited to 1 kHz. Strict Nyquist sampling would require $f_s > 2\,\text{kHz}$. Choosing instead to oversample at $f_s = 20\,\text{kHz}$ (a 10× oversampling ratio) pushes the Nyquist frequency to 10 kHz, giving an 9 kHz-wide transition band (from 1 kHz signal bandwidth to 10 kHz Nyquist) for the anti-aliasing filter to work with, versus essentially no transition band margin at the strict minimum rate — allowing a simple, low-order (even single-pole RC) anti-aliasing filter to suffice where the strict-minimum case would have required a much steeper, more complex filter.

### Reconstruction and the Sampling Rate Relationship

```mermaid
flowchart TD
    A[Continuous Signal<br/>bandwidth f_max] --> B{Anti-Aliasing<br/>Low-Pass Filter}
    B --> C[Sample at f_s]
    C --> D{f_s > 2 x f_max?}
    D -->|Yes| E[Faithful digital representation<br/>no aliasing]
    D -->|No| F[Aliasing:<br/>false low-frequency content]
    E --> G[Accurate reconstruction possible]
    F --> H[Irrecoverable distortion]
```

### Practical Sampling Rate Selection for Sensor Systems

**Key Points**

- Practical sampling rate selection begins with identifying the true bandwidth of the measurand (informed by the sensor's own bandwidth limit and the physical process being measured), then applying margin above the strict Nyquist minimum to accommodate non-ideal (finite-order) anti-aliasing filter rolloff and to provide usable transition-band width.
- A widely used practical guideline (not a strict theorem requirement) is to sample at 5–10× the signal bandwidth of interest when a simple, low-order anti-aliasing filter is used, reserving sampling rates closer to the strict 2× minimum for systems using steep, high-order anti-aliasing filters specifically designed to exploit a narrow transition band.
- [Inference] The specific oversampling margin chosen in a given design reflects a cost/complexity tradeoff between analog anti-aliasing filter complexity and digital sampling/processing throughput capacity, and differs across applications based on which resource (analog design effort vs. digital data-rate budget) is more constrained — this describes general design practice rather than a fixed rule from the sampling theorem itself.

**Related Topics**

- Analog anti-aliasing filter design (Butterworth, Chebyshev, elliptic response selection)
- Sigma-delta ADC architecture as an applied oversampling/noise-shaping technique
- Digital decimation filtering and downsampling
- Quantization error and effective number of bits (ENOB)
- Sample-and-hold circuits and aperture jitter effects on sampling accuracy
- Discrete Fourier Transform (DFT) and spectral leakage in sampled sensor data analysis