## Sampling Theorem and Aliasing

### Overview

Digital control systems operate on sampled measurements of continuous-time physical signals rather than the continuous signals themselves. The **sampling theorem** (commonly attributed to Nyquist and Shannon) establishes the mathematical condition under which a continuous-time signal can be exactly reconstructed from its discrete-time samples, and **aliasing** describes the distortion that occurs when this condition is violated — a phenomenon with direct and often severe practical consequences for digital control and sensor processing in robotics.

### The Sampling Process

A continuous-time signal $x(t)$ is converted to a discrete-time sequence $x[n]$ by sampling at a fixed interval $T_s$ (the sampling period):

$$x[n] = x(nT_s), \quad n = 0, 1, 2, \dots$$

The corresponding **sampling frequency** is:

$$f_s = \frac{1}{T_s} \quad \text{(Hz)}, \qquad \omega_s = 2\pi f_s \quad \text{(rad/s)}$$

### The Nyquist-Shannon Sampling Theorem

**Theorem statement:** A continuous-time signal $x(t)$ that is **band-limited** — meaning its frequency content contains no energy above some maximum frequency $f_{max}$ — can be exactly reconstructed from its samples if and only if the sampling frequency satisfies:

$$f_s > 2f_{max}$$

The quantity $2f_{max}$ is called the **Nyquist rate**, and $f_s/2$ is called the **Nyquist frequency** — the highest frequency that can be unambiguously represented at a given sampling rate.

**Key Points:**

- The theorem requires **strict** inequality ($f_s > 2f_{max}$, not $\geq$) for guaranteed exact reconstruction in the idealized theoretical case; sampling exactly at $2f_{max}$ is a boundary condition that can fail to preserve phase information for certain signals (e.g., a sinusoid sampled exactly at its own period can appear as a constant if sampled at zero-crossings).
- The theorem assumes the signal is exactly band-limited and that reconstruction uses an ideal (theoretically non-causal, infinite-duration) low-pass filter — neither assumption holds exactly for real physical signals or real reconstruction hardware, which is why practical sampling rates are chosen well above the theoretical minimum.

### Aliasing: What Happens When the Theorem Is Violated

When a signal contains frequency content above the Nyquist frequency ($f_s/2$) and is sampled anyway, those high-frequency components do not simply disappear — they are **misrepresented as lower-frequency components** in the sampled signal, indistinguishable from genuine low-frequency content. This phenomenon is called **aliasing**.

For a sinusoidal component at frequency $f$ sampled at rate $f_s$, the frequency that actually appears in the sampled signal (the "alias") is:

$$f_{alias} = |f - k f_s|, \quad k = \text{integer chosen so that } f_{alias} \in [0, f_s/2]$$

```mermaid
flowchart TD
    A["Continuous signal contains frequency f > f_s/2"] --> B["Sampled at rate f_s"]
    B --> C["Samples are indistinguishable from a lower-frequency signal at f_alias"]
    C --> D["Reconstructed/processed signal shows false low-frequency content"]
    D --> E["Controller reacts to a frequency that was never physically present"]
```

**Key Points:**

- Aliasing is fundamentally an **information-loss and misidentification** problem, not merely a "noisy" or "distorted" signal — once aliased, the true high-frequency content cannot be recovered from the samples alone, because the alias is mathematically indistinguishable from a genuine low-frequency signal at $f_{alias}$.
- In control systems, aliased high-frequency sensor noise or mechanical resonance can appear to the controller as a legitimate low-frequency disturbance or plant behavior, potentially causing the controller to respond inappropriately — a particularly insidious failure mode because it can masquerade as a plausible physical signal rather than obviously corrupted data.

### Worked Example: Visualizing Aliasing

```python
import numpy as np

# True signal: 12 Hz sinusoid
f_true = 12.0
t_continuous = np.linspace(0, 1, 10000)
x_continuous = np.sin(2*np.pi*f_true*t_continuous)

# Sample at 10 Hz (below Nyquist rate of 24 Hz required for a 12 Hz signal)
fs_bad = 10.0
Ts_bad = 1.0/fs_bad
n_samples = int(1.0 / Ts_bad)
t_sampled_bad = np.arange(n_samples) * Ts_bad
x_sampled_bad = np.sin(2*np.pi*f_true*t_sampled_bad)

# Compute the alias frequency
f_alias = abs(f_true - round(f_true/fs_bad)*fs_bad)
print(f"True frequency: {f_true} Hz")
print(f"Sampling frequency: {fs_bad} Hz (Nyquist freq = {fs_bad/2} Hz)")
print(f"Aliased apparent frequency: {f_alias} Hz")

# Sample correctly at 50 Hz (well above Nyquist rate of 24 Hz)
fs_good = 50.0
Ts_good = 1.0/fs_good
n_samples_good = int(1.0/Ts_good)
t_sampled_good = np.arange(n_samples_good) * Ts_good
x_sampled_good = np.sin(2*np.pi*f_true*t_sampled_good)
print(f"\nWith fs = {fs_good} Hz (Nyquist freq = {fs_good/2} Hz), "
      f"12 Hz signal is well above the minimum sampling requirement and reconstructs correctly.")
```

**Output**: with `f_true = 12` Hz sampled at `fs_bad = 10` Hz (violating the Nyquist condition, since $10 < 2 \times 12 = 24$), the alias frequency computes to $f_{alias} = 2$ Hz — the sampled data is indistinguishable from a genuine 2 Hz sinusoid, even though no 2 Hz component was ever physically present in the original signal. Sampling the same signal at 50 Hz satisfies the Nyquist condition and avoids this misrepresentation.

### Anti-Aliasing Filters

Because real-world signals are rarely perfectly band-limited (sensor noise, electrical interference, and genuine high-frequency plant dynamics like structural resonances all contribute energy above any chosen Nyquist frequency), the standard engineering solution is to insert an **anti-aliasing filter** — an analog low-pass filter — *before* the analog-to-digital conversion, attenuating frequency content above the Nyquist frequency before sampling occurs.

```mermaid
flowchart LR
    A["Continuous physical signal (may contain high-frequency content)"] --> B["Analog Anti-Aliasing Low-Pass Filter"]
    B --> C["Analog-to-Digital Converter (sampling at f_s)"]
    C --> D["Discrete samples x[n], now free of aliased high-frequency content"]
```

**Key Points:**

- The anti-aliasing filter **must be analog** and applied before sampling — a digital filter applied after sampling cannot undo aliasing, because the information loss/misidentification has already occurred at the moment of sampling.
- Real anti-aliasing filters have finite (non-infinite) roll-off, so they cannot perfectly eliminate all energy above the Nyquist frequency; filter design involves a tradeoff between roll-off sharpness, phase distortion introduced in the passband, and implementation complexity/cost.
- Common practical guidance sets the anti-aliasing filter's cutoff frequency comfortably below the Nyquist frequency (rather than exactly at it), providing margin for the filter's non-ideal roll-off characteristic. [Inference — specific margin choices are implementation- and application-dependent engineering judgment rather than a single universal rule.]

### Practical Consequences for Digital Control Systems

**Key Points:**

- **Sensor noise aliasing:** high-frequency electrical or mechanical noise on a sensor signal, if not filtered before sampling, can fold down into the controller's operating frequency band, appearing as spurious low-frequency disturbances that the feedback loop then actively (and incorrectly) tries to correct.
- **Mechanical resonance aliasing:** structural resonances in a robotic mechanism (e.g., a flexible arm link) occurring above the control loop's Nyquist frequency can alias into the controller's observable frequency range, potentially exciting unstable interactions between the controller and the (aliased-appearing) resonance — a known concern in high-performance motion control system design.
- **Choosing the control sampling rate:** the sampling theorem provides a *necessary minimum*, but practical control system design typically samples well above the Nyquist rate relative to the closed-loop bandwidth of interest, since the sampling theorem addresses signal reconstruction fidelity, while closed-loop control performance (phase lag introduced by the sample-and-hold process, discretization effects on stability margins) generally benefits from sampling rates substantially faster than the bare Nyquist minimum. A commonly cited rule of thumb in control system design practice is sampling at roughly 10–30 times the desired closed-loop bandwidth, though this is a practical guideline rather than a strict theoretical requirement. [Inference — this multiplier range reflects commonly cited control engineering practice rather than a rule derivable directly from the sampling theorem itself.]

### Frequency-Domain Visualization

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340">
<text x="320" y="24" font-size="15" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Aliasing in the Frequency Domain (svg_diagram)</text>
<line x1="60" y1="290" x2="600" y2="290" stroke="#1a1a1a" stroke-width="1.5" />
<text x="590" y="310" font-size="11" fill="#1a1a1a">frequency</text>

<text x="60" y="310" font-size="10" fill="`#1a1a1a`">0</text>

<line x1="330" y1="285" x2="330" y2="295" stroke="`#1a1a1a`" stroke-width="1.5" />

<text x="310" y="310" font-size="10" fill="`#1a1a1a`">f_s/2 (Nyquist)</text>

<line x1="600" y1="285" x2="600" y2="295" stroke="`#1a1a1a`" stroke-width="1.5" />

<text x="580" y="310" font-size="10" fill="`#1a1a1a`">f_s</text>

<path d="M 60 290 L 90 180 L 130 290" fill="#bbf7d0" stroke="#15803d" stroke-width="1.5" />
<text x="80" y="170" font-size="10" fill="#1a1a1a">True signal band</text>
<path d="M 380 290 L 420 200 L 460 290" fill="#fecaca" stroke="#dc2626" stroke-width="1.5" />
<text x="390" y="190" font-size="10" fill="#1a1a1a">Content above Nyquist</text>
<path d="M 200 290 L 240 220 L 280 290" fill="#fef08a" stroke="#ca8a04" stroke-width="1.5" stroke-dasharray="4,3" />
<text x="190" y="210" font-size="10" fill="#1a1a1a">Alias appears here</text>
<path d="M 420 210 C 350 140, 300 140, 250 215" fill="none" stroke="#7c2d12" stroke-width="1.5" stroke-dasharray="3,2" marker-end="url(#arrow3)" />
<text x="300" y="140" font-size="10" fill="#7c2d12">folds down to</text>
</svg>

### Aliasing vs. Related Digital Control Phenomena

| Phenomenon | Cause | Distinct From Aliasing Because |
| --- | --- | --- |
| Quantization error | Finite bit-depth of ADC | A rounding effect, not a frequency-misidentification effect |
| Sample-and-hold phase lag | Zero-order hold reconstruction | Introduces phase delay in the sampled bandwidth, doesn't create false low-frequency content |
| Aliasing | Sampling below Nyquist rate for present frequency content | High-frequency content is misidentified as different, false low-frequency content |
| Spectral leakage (in FFT analysis) | Finite observation window, non-integer number of cycles | A windowing artifact in frequency analysis, unrelated to the sampling rate itself |

### Related Topics

- Zero-Order Hold and Sample-and-Hold Reconstruction
- Z-Transform and Discrete-Time System Analysis
- Discretization Methods for Continuous-Time Plants
- Digital Filter Design (Anti-Aliasing Low-Pass Filters)
- Choosing Control Loop Sampling Rates Relative to Closed-Loop Bandwidth
- Quantization Effects in Digital Control
- Sensor Noise and Signal Conditioning in Robotics