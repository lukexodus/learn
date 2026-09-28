## Analog Filtering: Low-Pass, High-Pass, Band-Pass, and Notch


### Definition and Conceptual Basis

An analog filter is a circuit that selectively attenuates or passes signal energy as a function of frequency, prior to or as part of the analog signal chain. In sensor signal conditioning, filters serve two primary roles: **anti-aliasing** (band-limiting a signal before analog-to-digital conversion to satisfy the Nyquist criterion) and **noise/interference rejection** (removing unwanted frequency content — e.g., mains hum, high-frequency EMI, DC drift — that is not part of the measurand of interest). Filters are classified by their frequency-domain transfer characteristic (low-pass, high-pass, band-pass, notch) and by their pole arrangement/response shape (Butterworth, Chebyshev, Bessel, elliptic).

### Filter Types by Passband Shape

**Key Points**

- **Low-pass filter (LPF):** passes frequencies below a cutoff $f_c$, attenuates above it. The dominant filter type for anti-aliasing ahead of an ADC.
- **High-pass filter (HPF):** passes frequencies above $f_c$, attenuates below it. Commonly used to remove DC offset/drift from AC-coupled sensor signals (e.g., accelerometer vibration sensing, dynamic pressure sensing).
- **Band-pass filter (BPF):** passes a range of frequencies between a lower cutoff $f_{c1}$ and upper cutoff $f_{c2}$, attenuating both below and above. Used when the signal of interest occupies a known, bounded frequency band (e.g., ultrasonic receiver front-ends tuned to the transmit frequency).
- **Notch (band-reject) filter:** attenuates a narrow frequency band while passing frequencies above and below it. The canonical application is rejecting mains interference (50/60 Hz and harmonics) picked up by sensor wiring.

**Frequency Response Comparison**

| Filter Type | Passes | Attenuates | Common Sensor Application |
| --- | --- | --- | --- |
| Low-pass | $f < f_c$ | $f > f_c$ | Anti-aliasing before ADC |
| High-pass | $f > f_c$ | $f < f_c$ | DC offset/drift removal |
| Band-pass | $f_{c1} < f < f_{c2}$ | outside band | Ultrasonic/acoustic receiver front-ends |
| Notch | all except narrow band | narrow band around $f_0$ | 50/60 Hz mains interference rejection |

### Passive First-Order RC Low-Pass and High-Pass

**Key Points**

- The simplest analog filter is a single resistor-capacitor (RC) network, providing a first-order (−20 dB/decade, or 6 dB/octave) rolloff.
- Passive RC filters require no power and introduce no active-component noise, but provide only gentle rolloff and their cutoff frequency shifts if loaded by a low downstream impedance — a key limitation motivating active filter designs in precision applications.

**RC Low-Pass:**

$$f_c = \frac{1}{2\pi RC}$$

with the resistor in series and capacitor to ground (output taken across the capacitor).

**RC High-Pass:**

Same cutoff formula, with capacitor in series and resistor to ground (output taken across the resistor).

**Example**

An accelerometer's raw output includes both the DC gravity component and AC vibration signal. To isolate vibration content above 1 Hz while removing the DC bias, a first-order RC high-pass filter is placed after the sensor:

$$f_c = \frac{1}{2\pi RC} = 1\,\text{Hz} \implies RC = 0.159\,\text{s}$$

Choosing $C = 1\,\mu F$ gives $R \approx 159\,\text{k}\Omega$. This single-pole filter attenuates at only 6 dB/octave below 1 Hz, so residual low-frequency content is not fully suppressed — a higher-order filter (or a much lower cutoff with margin) is typically used when strict DC rejection is required.

### Active Filter Topologies

**Key Points**

- Active filters use op-amps (typically in Sallen-Key or multiple-feedback topologies) combined with RC networks to achieve higher-order rolloff (steeper attenuation), unity or adjustable passband gain, and high input/low output impedance that avoids the loading problems of passive filters.
- Filter **order** determines rolloff steepness: an $n$-th order filter provides $-20n$ dB/decade attenuation in the stopband.
- Higher-order filters are built by cascading multiple second-order (biquad) stages, since a single op-amp stage typically implements up to a second-order response efficiently.

**Sallen-Key Low-Pass (2nd Order)**

A common active low-pass topology using a single op-amp, two resistors, and two capacitors in a positive-feedback arrangement:

$$f_c = \frac{1}{2\pi\sqrt{R_1 R_2 C_1 C_2}}$$

The damping/Q factor is set by the ratio of component values and determines whether the response is maximally flat (Butterworth-aligned) or peaked near cutoff.

### Filter Response Families (Approximation Types)

**Key Points**

- **Butterworth:** maximally flat magnitude response in the passband, at the cost of a less sharp transition and non-linear phase (group delay varies with frequency); the standard default choice for anti-aliasing when passband flatness matters most.
- **Chebyshev (Type I):** sharper rolloff than Butterworth for the same order, at the cost of passband ripple; used when transition-band steepness is prioritized over passband flatness.
- **Bessel:** optimized for maximally flat *group delay* (linear phase), preserving pulse/transient waveform shape at the cost of a gentler magnitude rolloff than Butterworth or Chebyshev of the same order; preferred when preserving the time-domain shape of a transient sensor signal (e.g., an impact or shock pulse) matters more than steep frequency selectivity.
- **Elliptic (Cauer):** sharpest possible transition band for a given order, achieved at the cost of ripple in both passband and stopband; used when stopband attenuation requirements are strict and phase linearity is not a concern.

**Selection Guidance Table**

| Response Family | Passband | Transition Steepness | Phase Linearity | Best Use |
| --- | --- | --- | --- | --- |
| Butterworth | Flat | Moderate | Moderate | General-purpose anti-aliasing |
| Chebyshev I | Ripple | Sharp | Poor | Frequency-selective rejection, ripple tolerable |
| Bessel | Flat | Gentle | Excellent | Pulse/transient sensor signals |
| Elliptic | Ripple | Sharpest | Poor | Strict stopband spec, phase not critical |

### Notch Filter: Twin-T Topology

**Key Points**

- A common passive notch topology is the Twin-T network, formed from two RC "T" sections (one low-pass-like, one high-pass-like) combined so their outputs cancel at the target notch frequency $f_0$.
- The notch (center) frequency for a symmetric Twin-T network is:

$$f_0 = \frac{1}{2\pi RC}$$

- Passive Twin-T notches typically have a limited, fixed depth and Q; active variants (adding op-amp feedback around the Twin-T) allow the notch depth and Q to be independently tuned, and are the standard approach when strong rejection of mains hum is required in a precision sensor front end (e.g., biopotential or strain measurement).

### Filter Placement in the Sensor Signal Chain

```mermaid
flowchart LR
    A[Sensor] --> B[Instrumentation/Op-Amp<br/>Amplification]
    B --> C[High-Pass Filter<br/>DC/drift removal]
    C --> D[Notch Filter<br/>50/60 Hz rejection]
    D --> E[Low-Pass Filter<br/>Anti-Aliasing]
    E --> F[ADC]
```

### Anti-Aliasing Filter Design Considerations

**Key Points**

- The Nyquist-Shannon sampling theorem requires that no signal content above half the ADC sampling rate ($f_s/2$) reach the sampler undistorted, or that content above this frequency be attenuated below the system's noise floor / resolution limit; an anti-aliasing low-pass filter is placed immediately before the ADC to enforce this.
- Filter order and cutoff frequency are jointly chosen based on the required attenuation at $f_s/2$: a steeper (higher-order) filter permits a cutoff frequency closer to $f_s/2$, preserving more of the useful signal bandwidth, at the cost of increased circuit complexity and, for non-Bessel responses, phase distortion near cutoff.
- [Inference] In practice, many sensor systems oversample (choosing $f_s$ well above twice the signal bandwidth of interest) specifically to relax the anti-aliasing filter's required steepness, trading ADC/data-rate budget for analog filter simplicity — this is a widely used design heuristic rather than a claim about any single documented standard.

**Related Topics**

- Digital filtering as a complement/alternative to analog filtering (FIR/IIR design)
- Nyquist-Shannon sampling theorem and oversampling/decimation
- Active filter topologies: Sallen-Key vs. multiple-feedback (MFB) tradeoffs
- Group delay and phase distortion in filtered transient signals
- EMI/RFI shielding and grounding as a complement to notch filtering
- ADC selection and anti-aliasing filter co-design