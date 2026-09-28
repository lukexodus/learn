## Frequency Response Fundamentals


### Purpose and Context

Frequency response analysis is the second major analytical framework in classical control theory, complementing the time-domain approach (step response, $\zeta$/$\omega_n$, pole location) developed throughout previous topics. Rather than characterizing a system by its response to a step or ramp in time, frequency response characterizes how a system responds to **sinusoidal inputs of varying frequency** — a perspective that offers direct experimental measurability (via sinusoidal sweep testing, previously introduced in system identification), natural stability margin interpretation, and a complementary design toolkit (Bode plots, Nyquist analysis) to the time-domain root locus approach.

### The Core Concept: Sinusoidal Steady-State Response

For a stable LTI system with transfer function $G(s)$, subjected to a sinusoidal input $r(t) = A\sin(\omega t)$, the **steady-state** output (after all transients have decayed) is also a sinusoid at the **same frequency**, but with modified amplitude and phase:

$$c_{ss}(t) = A|G(j\omega)|\sin(\omega t + \angle G(j\omega))$$

This remarkable and foundational result follows from evaluating the transfer function at $s=j\omega$ — substituting the imaginary axis variable directly into the Laplace-domain transfer function derived from any of the physical modeling methods established previously (mass-spring-damper, RLC, DC motor, etc.).

| Quantity | Symbol | Meaning |
| --- | --- | --- |
| Magnitude ratio | $\lvert G(j\omega)\rvert$ | Output amplitude / input amplitude, at frequency $\omega$ |
| Phase shift | $\angle G(j\omega)$ | Phase lag (or lead) of output relative to input, at frequency $\omega$ |

**Why this works — brief derivation sketch**: substituting $s=j\omega$ into $G(s)$ is mathematically justified because a sustained sinusoid can be represented as $e^{j\omega t}$ (via Euler's formula), and the Laplace transform of $e^{j\omega t}$ evaluated in steady state directly corresponds to evaluating $G(s)$ at $s=j\omega$ — this is the same $s=\sigma+j\omega$ complex-frequency variable used throughout all prior Laplace-domain transfer function work, now restricted to the special case $\sigma=0$ (the imaginary axis).

### The Frequency Response Function

$$G(j\omega) = |G(j\omega)|\, e^{j\angle G(j\omega)}$$

is a **complex-valued function of the real variable $\omega$**, obtained by evaluating the transfer function along the imaginary axis of the s-plane. Computing $G(j\omega)$ across a range of $\omega$ values produces the complete frequency response — the raw data underlying both Bode plots and Nyquist plots.

### Worked Example: First-Order System Frequency Response

Recall the standard first-order transfer function (previously established): $G(s) = \dfrac{K}{\tau s+1}$

$$G(j\omega) = \frac{K}{j\omega\tau+1}$$

**Magnitude**:

$$|G(j\omega)| = \frac{K}{\sqrt{(\omega\tau)^2+1}}$$

**Phase**:

$$\angle G(j\omega) = -\tan^{-1}(\omega\tau)$$

**Behavior at key frequencies**:

| Frequency | $|G(j\omega)|$ | $\angle G(j\omega)$ |

|---|---|---|

| $\omega=0$ (DC) | $K$ | $0°$ |

| $\omega=1/\tau$ (corner frequency) | $K/\sqrt2 \approx 0.707K$ | $-45°$ |

| $\omega\to\infty$ | $\to 0$ | $\to -90°$ |

The frequency $\omega=1/\tau$ — exactly the reciprocal of the first-order time constant already established in time-domain analysis — is called the **corner frequency** or **break frequency**, and marks the transition from the flat low-frequency region to the roll-off region. This is the direct frequency-domain counterpart of the time constant, illustrating that $\tau$ governs both the time-domain speed of response and the frequency-domain bandwidth of the same system.

### Worked Example: Second-Order System Frequency Response

For the standard second-order form $G(s) = \dfrac{K\omega_n^2}{s^2+2\zeta\omega_n s+\omega_n^2}$:

$$G(j\omega) = \frac{K\omega_n^2}{(j\omega)^2+2\zeta\omega_n(j\omega)+\omega_n^2} = \frac{K\omega_n^2}{(\omega_n^2-\omega^2)+j(2\zeta\omega_n\omega)}$$

**Magnitude**:

$$|G(j\omega)| = \frac{K\omega_n^2}{\sqrt{(\omega_n^2-\omega^2)^2+(2\zeta\omega_n\omega)^2}}$$

**Phase**:

$$\angle G(j\omega) = -\tan^{-1}\left(\frac{2\zeta\omega_n\omega}{\omega_n^2-\omega^2}\right)$$

**Resonant peak**: for underdamped systems with $\zeta<1/\sqrt2\approx0.707$, the magnitude exhibits a peak (resonance) at frequency:

$$\omega_r = \omega_n\sqrt{1-2\zeta^2}$$

with peak magnitude:

$$M_r = |G(j\omega_r)| = \frac{K}{2\zeta\sqrt{1-\zeta^2}}$$

**[Inference]** The condition $\zeta<0.707$ for resonance to exist is the same threshold sometimes cited as a "good design" damping ratio in time-domain contexts (from the second-order pole-location topic) — this is not a coincidence: it reflects the same underlying mathematical transition, viewed from the frequency-domain perspective, and is one of several places where the two analytical frameworks (time-domain and frequency-domain) intersect on the same physical parameter.

### Diagram: Frequency Response Concept (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 480 260">
<text x="70" y="20" font-size="14" font-family="sans-serif" font-weight="bold">Sinusoidal Steady-State Response (svg_diagram)</text>
<line x1="40" y1="80" x2="440" y2="80" stroke="gray" stroke-width="1" />
<path d="M40,80 Q65,50 90,80 T140,80 T190,80 T240,80 T290,80 T340,80 T390,80 T440,80" stroke="blue" stroke-width="2" fill="none" />
<text x="40" y="65" font-size="11" fill="blue">Input: A sin(wt)</text>
<rect x="200" y="110" width="80" height="40" fill="lightgray" stroke="black" stroke-width="2" />
<text x="215" y="135" font-size="13">G(jω)</text>
<line x1="40" y1="200" x2="440" y2="200" stroke="gray" stroke-width="1" />
<path d="M90,200 Q115,175 140,200 T190,200 T240,200 T290,200 T340,200 T390,200" stroke="red" stroke-width="2" fill="none" />
<text x="90" y="230" font-size="11" fill="red">Output: A|G(jw)| sin(wt + angle G)</text>
<line x1="240" y1="90" x2="240" y2="110" stroke="black" stroke-width="1" marker-end="url(#arrowhead)" />
</svg>

### Relationship to Root Locations: Why $s=j\omega$ Matters

The imaginary axis in the s-plane is the frequency-response "measurement line" — recall from the pole-location topic that the imaginary axis represents the **marginal stability boundary** ($\zeta=0$, purely oscillatory poles). Frequency response analysis is, geometrically, evaluating the transfer function's magnitude and phase **at every point along this critical boundary line**, which is precisely why frequency response provides such direct insight into a system's proximity to instability — a connection formalized later in gain and phase margin analysis.

### Diagram: Frequency Sweep Concept

```mermaid
flowchart TD
    A[Transfer function G of s] --> B[Substitute s = j*omega]
    B --> C[Sweep omega from 0 to infinity]
    C --> D[Compute magnitude |G of j*omega| at each omega]
    C --> E[Compute phase angle G of j*omega at each omega]
    D --> F[Plot magnitude vs omega: Bode magnitude plot]
    E --> G[Plot phase vs omega: Bode phase plot]
    F --> H[Combined: complete frequency response characterization]
    G --> H
```

### Experimental Measurement (Connecting to System Identification)

As previously established in the system identification topic, frequency response can be measured directly and experimentally: applying sinusoidal inputs at a series of frequencies $\omega_1, \omega_2,\ldots$ to a physical plant and measuring the resulting steady-state output amplitude ratio and phase lag at each frequency produces empirical $|G(j\omega)|$ and $\angle G(j\omega)$ data points — this experimental sinusoidal-sweep method requires no assumed transfer function model structure in advance, making frequency-response identification one of the most model-agnostic experimental characterization techniques available, in contrast to time-domain step-response fitting which typically assumes a specific order/structure upfront.

### Decibels and Logarithmic Scaling (Setup for Bode Plots)

Frequency response magnitude is conventionally expressed in **decibels (dB)**:

$$|G(j\omega)|_{dB} = 20\log_{10}|G(j\omega)|$$

and frequency is conventionally plotted on a **logarithmic axis**. This dual logarithmic convention (log magnitude, log frequency) is what enables the straight-line asymptotic approximation techniques central to Bode plot construction — a system's frequency response, when plotted this way, tends to be well-approximated by a series of straight-line segments with slope changes exactly at each pole/zero's corner frequency, a graphical convenience that does not hold on linear axes.

### Common Pitfalls

- **Confusing frequency response with time-domain step response**: these are related (both derived from the same transfer function $G(s)$) but are fundamentally different characterizations — frequency response describes sinusoidal steady-state behavior, while step response describes transient behavior to a step input; a system's step-response overshoot and its frequency-response resonant peak are related but distinct quantities.
- **Forgetting that frequency response describes only the steady-state sinusoidal response**: any transient behavior immediately after a sinusoid is first applied is not captured by $G(j\omega)$ alone.
- **Applying the resonant peak formula when $\zeta\geq0.707$**: no resonant peak exists in this regime (the magnitude decreases monotonically from DC), so the $\omega_r$, $M_r$ formulas are not meaningful there.
- **Mixing up magnitude-in-dB and magnitude-as-a-raw-ratio** when performing calculations — dB values must be converted back to raw ratios (or vice versa) consistently before combining with other non-logarithmic quantities.

**Related Topics**

- Bode plot construction and asymptotic approximation
- Damping ratio, natural frequency, and pole location (imaginary-axis stability boundary connection)
- System identification from experimental data (sinusoidal sweep methodology)
- Gain margin and phase margin (frequency-domain stability measures)
- Nyquist stability criterion
- Resonance and bandwidth in feedback control systems