## Digital Filtering: FIR and IIR Filters


In a Cyber-Physical System (CPS), sensor data is digitized and then processed in software or firmware running on microcontrollers, PLCs, DSPs, FPGAs, and edge gateways. Digital filters remove noise and interference, isolate frequency bands of interest (such as bearing-fault vibration bands), reject mains hum, smooth slow process variables, differentiate or integrate signals, and reduce data rates before transmission. A digital filter is a discrete-time algorithm that maps an input sample sequence $x[n]$ to an output sequence $y[n]$. The two fundamental families are **Finite Impulse Response (FIR)** filters, which use only current and past inputs, and **Infinite Impulse Response (IIR)** filters, which also feed back past outputs. Choosing between them, designing them to a specification, and implementing them reliably on constrained hardware are core skills in signal conditioning and data acquisition for Industry 4.0 systems.

### 1. Discrete-Time Foundations

**Sampling refresher.** An analog-to-digital converter (ADC) samples a continuous signal at rate $f_s$ (sample period $T_s = 1/f_s$), producing $x[n] = x(nT_s)$. Content above $f_s/2$ (the Nyquist frequency) folds back into the band as aliasing. A digital filter cannot distinguish aliased content from genuine content, so an analog anti-aliasing filter or sufficient oversampling must precede the ADC.

Digital frequency is expressed in radians per sample:

$$\omega = 2\pi \frac{f}{f_s}, \qquad \omega \in [-\pi, \pi]$$

where $\omega = \pi$ corresponds to $f_s/2$.

**Linear time-invariant (LTI) systems.** A filter is LTI if it obeys superposition and its behavior does not change over time. An LTI filter is completely described by its impulse response $h[n]$ (the output produced by a unit impulse), and the output is the convolution:

$$y[n] = \sum_{k=-\infty}^{\infty} h[k]\,x[n-k]$$

**Transfer function.** The z-transform converts the difference equation to an algebraic form. A general causal filter has:

$$y[n] = \sum_{k=0}^{M} b_k\,x[n-k] - \sum_{k=1}^{N} a_k\,y[n-k]$$



$$H(z) = \frac{Y(z)}{X(z)} = \frac{\sum_{k=0}^{M} b_k z^{-k}}{1 + \sum_{k=1}^{N} a_k z^{-k}}$$

The roots of the numerator are the **zeros** and the roots of the denominator are the **poles**. The frequency response is $H(z)$ evaluated on the unit circle, $H(e^{j\omega})$.

**Key response descriptors**

- **Magnitude response:** $20\log_{10}|H(e^{j\omega})|$ in dB.
- **Phase response:** $\phi(\omega) = \angle H(e^{j\omega})$.
- **Group delay:** the delay experienced by a narrowband signal component, in samples:

$$\tau_g(\omega) = -\frac{d\phi(\omega)}{d\omega}$$

A constant group delay means all frequency components are delayed equally, so the waveform shape is preserved. A varying group delay causes phase (dispersion) distortion.

**Stability.** A causal filter is bounded-input bounded-output (BIBO) stable if and only if all poles lie strictly inside the unit circle, $|p_i| < 1$.

### 2. Filter Specification

Filters are specified by a tolerance template on the magnitude response.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" width="640" height="320" font-family="sans-serif" font-size="13">
<title>Low-Pass Filter Specification Template (svg_diagram)</title>
<rect x="0" y="0" width="640" height="320" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-weight="bold" fill="#000000">Low-Pass Filter Specification Template (svg_diagram)</text>
<rect x="60" y="80" width="160" height="14" fill="#dcfce7" stroke="#15803d" stroke-width="1" />
<rect x="340" y="50" width="240" height="170" fill="#fee2e2" stroke="#b91c1c" stroke-width="1" stroke-dasharray="5,3" />
<line x1="60" y1="50" x2="60" y2="270" stroke="#000000" stroke-width="2" />
<line x1="60" y1="270" x2="600" y2="270" stroke="#000000" stroke-width="2" />
<polyline points="60,85 100,91 140,83 180,91 220,92 260,130 300,180 340,222 380,232 420,226 460,234 500,228 580,236" fill="none" stroke="#1f3a8a" stroke-width="2.5" />
<line x1="220" y1="50" x2="220" y2="270" stroke="#555555" stroke-width="1" stroke-dasharray="4,4" />
<line x1="340" y1="50" x2="340" y2="270" stroke="#555555" stroke-width="1" stroke-dasharray="4,4" />
<text x="220" y="288" text-anchor="middle" fill="#000000">f_p</text>
<text x="340" y="288" text-anchor="middle" fill="#000000">f_st</text>
<text x="580" y="288" text-anchor="middle" fill="#000000">f_s/2</text>
<text x="330" y="308" text-anchor="middle" fill="#000000">Frequency</text>
<text x="52" y="84" text-anchor="end" fill="#000000">0 dB</text>
<text x="52" y="98" text-anchor="end" fill="#000000">-A_p</text>
<text x="52" y="224" text-anchor="end" fill="#000000">-A_s</text>
<text x="20" y="160" fill="#000000" transform="rotate(-90 20,160)">Magnitude (dB)</text>
<text x="140" y="120" text-anchor="middle" fill="#000000">Passband</text>
<text x="280" y="66" text-anchor="middle" fill="#000000">Transition</text>
<text x="460" y="120" text-anchor="middle" fill="#000000">Stopband (forbidden zone above -A_s)</text>
</svg>

| Parameter | Meaning |
| --- | --- |
| Passband edge $f_p$ | Highest frequency that must pass within the ripple tolerance |
| Stopband edge $f_{st}$ | Lowest frequency that must be attenuated by at least $A_s$ |
| Transition width $\Delta f = f_{st} - f_p$ | Narrower transitions require higher filter order |
| Passband ripple $A_p$ | Allowed variation in the passband, in dB |
| Stopband attenuation $A_s$ | Minimum rejection in the stopband, in dB |
| Sample rate $f_s$ | All frequencies are meaningful only relative to $f_s$ |
| Latency / group delay | Time between an input event and its influence on the output |
| Step response | Overshoot, ringing, and settling time |

Ripple values in linear terms $\delta_p, \delta_s$ convert to decibels as:

$$A_p = 20\log_{10}\frac{1+\delta_p}{1-\delta_p}, \qquad A_s = -20\log_{10}\delta_s$$

**Filter types:** low-pass (LP), high-pass (HP), band-pass (BP), band-stop or notch (BS), all-pass (phase correction only), differentiators, and Hilbert transformers.

**Noise reduction metric.** For zero-mean white noise of variance $\sigma^2$ applied to an LTI filter, the output variance is:

$$\sigma_y^2 = \sigma^2 \sum_{n} h^2[n]$$

The factor $\sum h^2[n]$ is the **noise power gain**, which is smaller than 1 for a low-pass filter with unity DC gain.

### 3. FIR Filters

#### 3.1 Definition and Properties

An FIR filter of order $M$ (with $M+1$ coefficients, called taps) computes:

$$y[n] = \sum_{k=0}^{M} b_k\,x[n-k], \qquad h[k] = b_k$$



$$H(z) = \sum_{k=0}^{M} b_k z^{-k}$$

All poles sit at $z=0$, so the filter has only zeros as meaningful features.

| Property | Consequence |
| --- | --- |
| Always BIBO stable | No pole placement risk, even with quantized coefficients |
| Exactly linear phase possible | Constant group delay, no waveform dispersion |
| No feedback | Errors do not recirculate. Finite-precision noise does not accumulate through recursion |
| Finite memory | The output depends only on the last $M+1$ inputs, so transients die out after $M$ samples |
| Higher order for sharp filters | Typically many more multiply-accumulate (MAC) operations than an IIR of similar selectivity |

#### 3.2 Linear-Phase FIR Filters

If the coefficients are symmetric or antisymmetric, the frequency response has the form $H(e^{j\omega}) = e^{-j\omega M/2}\,A(\omega)$ with $A(\omega)$ real. The group delay is constant at:

$$\tau_g = \frac{M}{2}\ \text{samples}$$

| Type | Symmetry | Order $M$ | Taps | Forced zeros | Suitable for |
| --- | --- | --- | --- | --- | --- |
| I | $h[n]=h[M-n]$ | even | odd | none | LP, HP, BP, BS |
| II | $h[n]=h[M-n]$ | odd | even | $z=-1$ ($\omega=\pi$) | LP, BP (not HP or BS) |
| III | $h[n]=-h[M-n]$ | even | odd | $z=1$ and $z=-1$ | Hilbert transformers, BP |
| IV | $h[n]=-h[M-n]$ | odd | even | $z=1$ ($\omega=0$) | Differentiators, Hilbert, HP |

When $M$ is odd, the delay is a half-integer number of samples. This matters when the filtered output must be time-aligned with another signal.

#### 3.3 FIR Design Methods

**Window method.** The ideal (infinite, non-causal) low-pass impulse response with cutoff $\omega_c$ is:

$$h_d[n] = \frac{\sin\big(\omega_c (n - M/2)\big)}{\pi (n - M/2)}, \qquad h_d[M/2] = \frac{\omega_c}{\pi}$$

Truncate to $M+1$ samples by multiplying with a window $w[n]$: $h[n] = h_d[n]\,w[n]$. The window trades transition width against stopband attenuation. Normalize so that $\sum h[n] = 1$ for unity DC gain.

| Window | Peak sidelobe (dB) | Approx. transition width (cycles/sample, $N$ = taps) | Approx. min. stopband attenuation (dB) |
| --- | --- | --- | --- |
| Rectangular | -13 | $0.9/N$ | 21 |
| Hann | -31 | $3.1/N$ | 44 |
| Hamming | -41 | $3.3/N$ | 53 |
| Blackman | -57 | $5.5/N$ | 74 |
| Kaiser | adjustable via $\beta$ | adjustable | adjustable |

These values are standard approximations. Verify the final design by measurement.

**Kaiser window design.** For a required stopband attenuation $A$ (dB) and normalized transition width $\Delta f = (f_{st}-f_p)/f_s$:

$$\beta = \begin{cases} 0.1102\,(A - 8.7) & A > 50 \\ 0.5842\,(A-21)^{0.4} + 0.07886\,(A-21) & 21 \le A \le 50 \\ 0 & A < 21 \end{cases}$$



$$M \approx \frac{A - 7.95}{14.36\,\Delta f}$$

The cutoff is placed at the center of the transition band, $f_c = (f_p + f_{st})/2$.

**Example: Kaiser Low-Pass Design**

Specification: $f_s = 10$ kHz, $f_p = 500$ Hz, $f_{st} = 700$ Hz, $A = 60$ dB.

- $\Delta f = 200/10000 = 0.02$
- $M \approx (60 - 7.95)/(14.36 \times 0.02) \approx 181.2$, so use $M = 182$ (even, Type I), giving 183 taps
- $\beta = 0.1102\,(60 - 8.7) \approx 5.65$
- Cutoff $f_c = 600$ Hz
- Group delay $= M/2 = 91$ samples $= 9.1$ ms at 10 kHz
- Cost: 183 MACs per output sample, or about 1.83 million MACs per second at 10 kHz (roughly half if the symmetric structure is exploited)

**Equiripple (Parks-McClellan) design.** The Remez exchange algorithm finds the linear-phase FIR that minimizes the maximum weighted error over the specified bands. For a given order, it gives the smallest peak error (minimax optimality), and its errors are equiripple in each band. It typically achieves a target specification with fewer taps than the window method. An approximate order estimate is:

$$M \approx \frac{-10\log_{10}(\delta_p\,\delta_s) - 13}{14.6\,\Delta f}$$

**Least-squares design.** Minimizes the integrated squared error rather than the peak error. It yields lower average error but larger worst-case ripple near band edges than equiripple designs.

**Frequency-sampling design.** Specifies the desired response at uniformly spaced frequencies and inverse-transforms. It is simple, and useful for arbitrary magnitude shapes, but control over ripple between samples is limited.

**Special-purpose FIR filters**

- **Moving average (boxcar):** $h[k] = 1/L$ for $k = 0,\dots,L-1$.
- **Savitzky-Golay:** local polynomial least-squares smoothing that preserves peak shape and enables smoothed derivatives.
- **Differentiator and Hilbert transformer:** Type III or IV antisymmetric designs, used for rate estimation and envelope or analytic-signal extraction.
- **Matched filter:** $h[n]$ is a time-reversed template, maximizing SNR for detecting a known pulse in white noise.

**Moving average analysis.** The frequency response is:

$$H(e^{j\omega}) = \frac{1}{L}\,\frac{\sin(L\omega/2)}{\sin(\omega/2)}\,e^{-j\omega (L-1)/2}$$

The nulls fall at $f = k f_s / L$ for integer $k$, the $-3$ dB frequency is approximately $0.443\,f_s/L$ for large $L$, the delay is $(L-1)/2$ samples, and white noise variance is reduced by a factor of $1/L$ (standard deviation by $1/\sqrt{L}$).

**Example: Mains Rejection with a Moving Average**

At $f_s = 1000$ Hz, choose $L = f_s / 50 = 20$. The nulls fall at 50, 100, 150, ... Hz, so 50 Hz interference and all its harmonics are removed. The $-3$ dB point is near $0.443 \times 1000/20 \approx 22$ Hz, and the delay is $9.5$ ms. If the actual mains frequency drifts, the nulls misalign and residual interference passes.

#### 3.4 FIR Structures and Efficient Implementation

- **Direct form:** a delay line (circular buffer) with $M+1$ multiplications per output.
- **Transposed form:** the same transfer function with registers between adders, sometimes favorable for pipelined hardware.
- **Folded (symmetric) form:** for linear-phase filters, add mirrored samples first, then multiply, halving the multiplications.
- **Frequency-domain (overlap-add / overlap-save):** long filters are applied with FFT-based fast convolution. Complexity drops from $O(N_h)$ per sample to $O(\log N_h)$ per sample. The break-even tap count depends on the platform [Inference: often in the tens to low hundreds of taps].
- **Polyphase decomposition:** essential for multirate filtering (Section 6.3).

### 4. IIR Filters

#### 4.1 Definition and Properties

An IIR filter includes feedback:

$$y[n] = \sum_{k=0}^{M} b_k\,x[n-k] - \sum_{k=1}^{N} a_k\,y[n-k]$$

Its impulse response theoretically continues forever, since past outputs re-enter the computation. The filter order is $N$ (the number of poles).

| Property | Consequence |
| --- | --- |
| Sharp response with low order | Far fewer MACs and less memory than FIR for comparable magnitude selectivity |
| Stability must be verified | Poles must be inside the unit circle, including after coefficient quantization |
| Nonlinear phase | Group delay varies across frequency, especially near band edges |
| Recursive error accumulation | Finite-precision effects (noise, limit cycles) are more significant |
| Initial state matters | Start-up transients depend on the state registers |
| Derived from analog prototypes | Mature, closed-form design formulas exist |

#### 4.2 Analog Prototype Families

| Family | Passband | Stopband | Roll-off for given order | Phase / group delay |
| --- | --- | --- | --- | --- |
| Butterworth | Maximally flat, monotonic | Monotonic | Moderate | Moderate variation |
| Chebyshev Type I | Equiripple | Monotonic | Steeper than Butterworth | Larger variation |
| Chebyshev Type II | Monotonic | Equiripple | Steeper than Butterworth | Moderate variation |
| Elliptic (Cauer) | Equiripple | Equiripple | Steepest | Largest variation near the band edge |
| Bessel | Monotonic, gentle roll-off | Monotonic | Slowest | Nearly constant group delay in passband (analog) |

The bilinear transform's frequency warping degrades the flat group delay of a Bessel prototype, so a digital Bessel-type design is only an approximation.

**Butterworth magnitude and order.** For an analog prototype:

$$|H(j\Omega)|^2 = \frac{1}{1 + (\Omega/\Omega_c)^{2N}}$$

The minimum order for passband attenuation $A_p$ at $\Omega_p$ and stopband attenuation $A_s$ at $\Omega_s$ is:

$$N \ge \frac{\log_{10}\!\left[\dfrac{10^{A_s/10}-1}{10^{A_p/10}-1}\right]}{2\log_{10}(\Omega_s/\Omega_p)}$$

In the digital domain, $\Omega_s/\Omega_p$ is computed from pre-warped frequencies, $\tan(\pi f_s^{edge}/f_s)$.

#### 4.3 Digital IIR Design by Analog Transformation

**Bilinear transform.** Substitute:

$$s = \frac{2}{T_s}\,\frac{1 - z^{-1}}{1 + z^{-1}}$$

It maps the entire left half of the s-plane into the interior of the unit circle, so a stable analog prototype yields a stable digital filter. It maps the whole analog frequency axis onto one trip around the unit circle, so no aliasing occurs. The cost is nonlinear **frequency warping**:

$$\Omega = \frac{2}{T_s}\tan\!\left(\frac{\omega}{2}\right)$$

Critical frequencies are **pre-warped** before designing the analog prototype, so the digital band edges land at the intended frequencies.

**Impulse invariance.** Sets $h[n] = T_s\,h_a(nT_s)$. It preserves the analog impulse-response shape but suffers aliasing if the analog response is not sufficiently band-limited, and it is unsuitable for high-pass and band-stop designs.

**Direct design methods.** Least-squares and optimization-based methods can design IIR filters to arbitrary magnitude and group-delay targets, but they need stability checks.

#### 4.4 Worked Example: Second-Order Butterworth Low-Pass

Specification: $f_s = 10$ kHz, $f_c = 500$ Hz, $-3$ dB at cutoff.

**Step 1: Pre-warp.** $K = \tan(\pi f_c/f_s) = \tan(0.15708) \approx 0.158384$. The pre-warped analog cutoff is $\Omega_c = 2 f_s K \approx 3167.7$ rad/s, versus the naive $2\pi \cdot 500 = 3141.6$ rad/s.

**Step 2: Apply the bilinear transform** to $H(s) = \Omega_c^2/(s^2 + \sqrt{2}\,\Omega_c s + \Omega_c^2)$. With $D = 1 + \sqrt{2}K + K^2$:

$$b_0 = \frac{K^2}{D},\quad b_1 = 2b_0,\quad b_2 = b_0,\quad a_1 = \frac{2(K^2 - 1)}{D},\quad a_2 = \frac{1 - \sqrt{2}K + K^2}{D}$$

**Step 3: Evaluate.** $K^2 \approx 0.025085$, $D \approx 1.249080$:

| Coefficient | Value |
| --- | --- |
| $b_0 = b_2$ | 0.020083 |
| $b_1$ | 0.040167 |
| $a_1$ | -1.561018 |
| $a_2$ | 0.641352 |

**Result.** The difference equation is:

$$y[n] = 0.020083\,x[n] + 0.040167\,x[n-1] + 0.020083\,x[n-2] + 1.561018\,y[n-1] - 0.641352\,y[n-2]$$

**Checks**

- DC gain: $\sum b / (1 + a_1 + a_2) = 0.080334/0.080334 = 1$.
- Pole radius $= \sqrt{a_2} \approx 0.8008 < 1$, so the filter is stable. The poles lie at approximately $0.8008\,\angle\,\pm 12.98^\circ$.
- Gain at 500 Hz is $-3.01$ dB by construction. At 700 Hz it is approximately $-6.96$ dB, so this low-order filter is far less selective than the 183-tap FIR of Section 3.3.
- Group delay at DC is approximately 4.46 samples $\approx 0.446$ ms.

**Example: Order Comparison for One Specification**

Specification: $f_s = 10$ kHz, passband edge 500 Hz with $A_p = 3$ dB, stopband edge 800 Hz with $A_s = 40$ dB.

| Design | Order / taps (approximate) | Multiplications per output (approximate) |
| --- | --- | --- |
| Butterworth | order 10 (5 biquads) | 25 |
| Chebyshev Type I | order about 5 (3 biquads) | about 15 |
| Elliptic | order 4 (2 biquads) | 10 |
| FIR (Kaiser, 40 dB, equal-ripple estimate) | about 75 to 76 taps | about 76, or about 38 folded |

Elliptic and Chebyshev designs reach the target with the fewest operations, but with the most phase distortion and passband ripple. The FIR estimate assumes a tighter passband ripple (about 0.17 dB) than the 3 dB IIR passband spec, and it preserves waveform shape.

#### 4.5 IIR Structures

| Structure | Description | Notes |
| --- | --- | --- |
| Direct Form I | Separate feedforward and feedback delay lines | Four delays per biquad. Intermediate overflow is less problematic |
| Direct Form II | Shared state, fewer delays | Canonical (minimum delays). Internal states can have large dynamic range |
| Transposed Direct Form II | Transposed version of Direct Form II | Popular in floating-point software and libraries |
| Cascade of second-order sections (SOS or biquads) | Product of 2nd-order sections | Preferred: low coefficient sensitivity, easy scaling and ordering |
| Parallel form | Sum of 2nd-order sections | Useful for some scaling and speed cases |
| Lattice and wave digital | Specialized, low-sensitivity structures | Used where robustness to coefficient quantization is critical |

**Transposed Direct Form II biquad.** With state variables $s_1, s_2$:

$$y[n] = b_0 x[n] + s_1[n-1]$$



$$s_1[n] = b_1 x[n] - a_1 y[n] + s_2[n-1]$$



$$s_2[n] = b_2 x[n] - a_2 y[n]$$

**Why cascade second-order sections.** In a high-order direct-form filter, the roots of the denominator polynomial are extremely sensitive to coefficient errors, especially when poles cluster near the unit circle (narrowband or low cutoff-to-sample-rate designs). Splitting into second-order sections limits each section's sensitivity, keeps coefficients within a modest numeric range, and lets you choose pole-zero pairing and section ordering to control internal signal levels.

```text
Cascade of second-order sections

x[n] --> [ gain g ] --> [ SOS 1 ] --> [ SOS 2 ] --> ... --> [ SOS K ] --> y[n]
```

#### 4.6 Practical First- and Second-Order IIR Building Blocks

**Exponential moving average (EMA), single-pole low-pass:**

$$y[n] = \alpha\,x[n] + (1-\alpha)\,y[n-1], \qquad 0 < \alpha \le 1$$

- One multiplication-add pair and one state variable, with a pole at $z = 1-\alpha$.
- Equivalent time constant $\tau = -T_s/\ln(1-\alpha) \approx T_s/\alpha$ for small $\alpha$.
- Cutoff frequency $f_c \approx \alpha f_s/(2\pi)$ for small $\alpha$.
- DC group delay $(1-\alpha)/\alpha$ samples.
- White noise variance gain $\alpha/(2-\alpha)$.
- Step response $1-(1-\alpha)^n$, so 99% settling takes $n = \ln(0.01)/\ln(1-\alpha)$ samples.

**Example:** $\alpha = 0.1$ gives a pole at 0.9, a DC delay of 9 samples, a noise variance gain of $0.1/1.9 \approx 0.053$, and about 44 samples to reach 99% of a step.

**DC blocker (high-pass):**

$$y[n] = x[n] - x[n-1] + R\,y[n-1], \qquad R \approx 0.99\text{ to }0.999$$

The corner frequency is approximately $(1-R)\,f_s/(2\pi)$. For $R = 0.995$ and $f_s = 10$ kHz, this is about 8 Hz. It removes sensor offset and slow drift.

**Second-order notch (band-stop) filter.** For center frequency $f_0$ and quality factor $Q$ (so that $-3$ dB bandwidth $= f_0/Q$):

$$\omega_0 = \frac{2\pi f_0}{f_s},\quad \beta = \tan\!\left(\frac{\omega_0}{2Q}\right),\quad g = \frac{1}{1+\beta}$$



$$b = g\,[1,\ -2\cos\omega_0,\ 1], \qquad a = [1,\ -2g\cos\omega_0,\ 2g - 1]$$

The zeros lie on the unit circle at $\pm\omega_0$ (exact null at $f_0$), and the poles lie just inside. A narrower notch (higher $Q$) removes less signal energy but is more sensitive to drift in the interference frequency.

**All-pass filters.** Have unity magnitude and adjustable phase. They are used to equalize the group delay of other IIR filters.

#### 4.7 Phase Nonlinearity and Zero-Phase Filtering

IIR filters distort waveforms by delaying frequency components unequally. This matters for waveform-shape-sensitive analysis (pulse timing, transient detection) and for control loops, where phase lag reduces stability margin.

**Zero-phase forward-backward filtering.** For offline (batch) data, filtering forward, reversing the output, filtering again, and reversing yields zero phase distortion. The effective magnitude response is squared (the dB attenuation doubles), and the process is non-causal, so it cannot be used in real-time streaming. Edge transients must be handled with padding.

### 5. FIR versus IIR

| Criterion | FIR | IIR |
| --- | --- | --- |
| Phase | Exactly linear (symmetric taps) | Nonlinear (variable group delay) |
| Stability | Always stable | Requires pole check, including after quantization |
| Order for sharp transitions | High | Low |
| MACs and memory | Higher | Lower |
| Latency (group delay) | $M/2$ samples for linear phase, can be large | Typically a few samples, but frequency dependent |
| Finite-precision behavior | Benign, no limit cycles | Noise gain, coefficient sensitivity, limit cycles possible |
| Design | Window, equiripple, least squares | Analog prototypes plus bilinear transform |
| Adaptive filtering | Common (LMS, RLS) | Harder (stability constraints) |
| Transient duration | Finite ($M$ samples) | Decays but theoretically infinite |
| Multirate suitability | Excellent (polyphase) | Limited |

```mermaid
flowchart TD
    A["Define specs: fs, band edges, ripple, attenuation"] --> B{"Linear phase or waveform preservation required?"}
    B -- Yes --> F["FIR: symmetric or antisymmetric taps"]
    B -- No --> C{"Tight compute, memory, or latency budget?"}
    C -- Yes --> I["IIR: cascaded biquads, Butterworth, Chebyshev, elliptic, Bessel"]
    C -- No --> D{"Very sharp transition or arbitrary response needed?"}
    D -- Yes --> F
    D -- No --> I
    F --> G["Design: Kaiser window, Parks-McClellan, least squares"]
    I --> H["Design: analog prototype plus bilinear transform, pre-warping, SOS"]
    G --> V["Verify: magnitude, phase, group delay, step response, fixed-point behavior"]
    H --> V
    V --> P{"Specs met on target hardware?"}
    P -- No --> A
    P -- Yes --> R["Deploy, log, and monitor"]
```

### 6. Implementation Considerations

#### 6.1 Numeric Format and Finite-Precision Effects

**Floating point (32-bit).** Simple and adequate for most edge and gateway software. Watch for denormal (subnormal) numbers in recursive filters decaying toward zero, which can slow execution on some processors. Flush-to-zero modes or a tiny dither offset mitigate this.

**Fixed point (for example Q15 or Q31).** Common on low-cost microcontrollers and FPGAs.

- **Q15** represents $[-1, 1)$ with 15 fractional bits. Multiplying two Q15 numbers yields Q30, so accumulate in 32 bits or wider and shift right by 15.
- **Guard bits:** a sum of $N$ products can grow by up to $\lceil\log_2 N\rceil$ bits, so use a wide accumulator or scale inputs.
- **Biquad coefficients can exceed 1 in magnitude.** $|a_1|$ can approach 2, so use a format with an extra integer bit (for example Q1.14 or Q2.13) or apply a post-shift.
- **Saturating arithmetic** prevents wrap-around overflow from producing large spurious outputs.

**Quantization effects**

- **Coefficient quantization** shifts poles and zeros. FIR filters lose stopband attenuation gradually, since zeros move slightly. IIR filters can become unstable or badly distorted when poles are close to the unit circle. As a rule of thumb, each coefficient bit contributes on the order of 6 dB of achievable stopband depth [Inference: design and structure dependent].
- **Rounding noise** has power approximately $q^2/12$ per rounding operation, where $q$ is the quantization step. In recursive filters, this noise is shaped by the noise-to-output transfer function, so narrowband low-cutoff IIR filters amplify it.
- **Limit cycles and overflow oscillations** are self-sustained small oscillations in IIR filters with fixed-point rounding, even with zero input.
- **Very low cutoff-to-sample-rate ratios** (a few thousandths or below) are difficult in direct or cascaded fixed-point IIR form. Decimate first (Section 6.3) or use higher precision.

#### 6.2 Real-Time Considerations

- **Latency budget:** total delay is the filter's group delay plus buffering and processing time. For a control loop, a pure delay $\tau$ adds phase lag $\phi = -360\,f\,\tau$ degrees at frequency $f$.
- **Sample-by-sample vs. block processing:** block processing improves throughput (cache use, SIMD, DMA), but adds buffering latency equal to the block duration.
- **State continuity:** when data arrives in chunks, preserve filter states between chunks. Resetting them injects a transient at every block boundary.
- **Initial conditions:** initialize the state to the steady-state value for the first input sample when the signal has a large offset (for example a temperature reading), to avoid a start-up transient.
- **Runtime coefficient changes:** switching coefficients abruptly can create output glitches. Cross-fade outputs or update the states consistently.
- **Uniform sampling is required.** LTI filters assume a constant sample interval. Timestamp jitter, dropped samples, or event-driven (non-uniform) data violate this, and the data must be resampled or interpolated first.
- **Filter placement:** filter each channel separately. Filtering after multiplexing or interleaving without accounting for channel structure mixes channels.

**Example: Phase Lag of a Filter in a Control Loop**

A speed loop has a crossover frequency of 20 Hz, and the feedback signal is filtered at $f_s = 10$ kHz.

- The 183-tap linear-phase FIR from Section 3.3 has a delay of 9.1 ms, adding $360 \times 20 \times 0.0091 \approx 65.5^\circ$ of phase lag at 20 Hz.
- The second-order Butterworth from Section 4.4 has a DC delay of about 0.446 ms, adding about $360 \times 20 \times 0.000446 \approx 3.2^\circ$.

The comparison is not like-for-like in selectivity, since the FIR is much sharper. It shows why sharp linear-phase FIR filters in the feedback path of fast loops can erode stability margin, and why control feedback paths often use low-order IIR filters while linear-phase FIR filters are used for monitoring and analytics.

#### 6.3 Multirate Processing

When the useful bandwidth is much lower than $f_s/2$, reduce the rate to save computation and bandwidth.

- **Decimation by $R$:** low-pass filter with cutoff near $f_s/(2R)$, then keep every $R$-th sample. Skipping the anti-alias filter aliases out-of-band noise into the retained band. This is a common error when reducing telemetry rates for cloud upload.
- **Polyphase implementation:** computes only the retained output samples, reducing the workload by a factor of about $R$.
- **Efficiency for narrow cutoffs:** a filter with a very low cutoff relative to $f_s$ needs a very long FIR (order scales as $f_s/\Delta f$). Decimating in stages, filtering at the lower rate, is far cheaper.
- **CIC (cascaded integrator-comb) filters:** multiplier-free decimators with $N$ stages, decimation ratio $R$, and differential delay $D$:

$$H(z) = \left[\frac{1}{RD}\,\frac{1 - z^{-RD}}{1 - z^{-1}}\right]^{N}$$

The magnitude is a $\text{sinc}^N$ shape with passband droop. The register width must grow to $B_{in} + \lceil N\log_2(RD)\rceil$ bits. A short FIR compensation filter usually corrects the droop.

- **Sigma-delta ADCs** include internal $\text{sinc}^N$ digital decimation filters with nulls at integer multiples of the output data rate. Setting the output data rate to 50 or 60 Hz (or a submultiple) places a null on mains interference.

#### 6.4 Reference Implementations

**C: FIR with circular buffer**

```c
#include <stdint.h>

#define NTAPS 183

typedef struct {
    float    h[NTAPS];    /* coefficients */
    float    buf[NTAPS];  /* circular delay line */
    uint32_t idx;         /* index of newest sample */
} fir_t;

float fir_step(fir_t *f, float x)
{
    f->buf[f->idx] = x;

    float acc = 0.0f;
    uint32_t j = f->idx;
    for (uint32_t k = 0; k < NTAPS; k++) {
        acc += f->h[k] * f->buf[j];
        j = (j == 0) ? (NTAPS - 1) : (j - 1);
    }

    f->idx = (f->idx + 1 == NTAPS) ? 0 : (f->idx + 1);
    return acc;
}
```

**C: Transposed Direct Form II biquad**

```c
typedef struct {
    float b0, b1, b2, a1, a2;  /* a0 normalized to 1 */
    float s1, s2;              /* state */
} biquad_t;

static inline float biquad_step(biquad_t *q, float x)
{
    float y = q->b0 * x + q->s1;
    q->s1   = q->b1 * x - q->a1 * y + q->s2;
    q->s2   = q->b2 * x - q->a2 * y;
    return y;
}
```

For a cascade, feed each section's output into the next. On Arm Cortex-M processors, the CMSIS-DSP library provides optimized routines such as `arm_fir_f32`, `arm_fir_q15`, `arm_biquad_cascade_df2T_f32`, and `arm_fir_decimate_f32`. Check the library documentation for the coefficient layout and post-shift conventions of the specific version.

### 7. Design and Analysis in Python

The following script designs a Kaiser FIR and a Butterworth SOS filter, measures their responses, and shows a chunked (streaming) filtering pattern with preserved state.

```python
import numpy as np
from scipy import signal

fs = 10_000.0

# ---------- FIR: Kaiser window low-pass ----------
f_pass, f_stop, atten_db = 500.0, 700.0, 60.0
width = (f_stop - f_pass) / (fs / 2)             # normalized to Nyquist
numtaps, beta = signal.kaiserord(atten_db, width)
numtaps |= 1                                      # force odd length (Type I)
fc = 0.5 * (f_pass + f_stop)                      # center of transition band
h = signal.firwin(numtaps, fc, window=("kaiser", beta), fs=fs)
print(f"FIR taps: {numtaps}, beta: {beta:.2f}, "
      f"delay: {(numtaps - 1) // 2} samples "
      f"({(numtaps - 1) / 2 / fs * 1e3:.2f} ms)")

# ---------- IIR: 2nd-order Butterworth as second-order sections ----------
sos = signal.butter(2, 500.0, btype="low", fs=fs, output="sos")
print("IIR biquad:", np.round(sos[0], 6))

# ---------- Frequency response comparison ----------
f = np.linspace(1, fs / 2, 20_000)
_, H_fir = signal.freqz(h, worN=f, fs=fs)
_, H_iir = signal.sosfreqz(sos, worN=f, fs=fs)

def gain_db(H, f0):
    return 20 * np.log10(np.abs(H[np.argmin(np.abs(f - f0))]))

print(f"IIR gain @500 Hz: {gain_db(H_iir, 500):.2f} dB, "
      f"@700 Hz: {gain_db(H_iir, 700):.2f} dB")

stop = f >= f_stop
print(f"FIR worst stopband gain: {20*np.log10(np.abs(H_fir[stop]).max()):.1f} dB")

# ---------- Streaming with state preserved across chunks ----------
rng = np.random.default_rng(1)
t = np.arange(0, 1.0, 1 / fs)
x = np.sin(2 * np.pi * 50 * t) + 0.5 * rng.standard_normal(t.size) + 3.0  # offset

zi_iir = signal.sosfilt_zi(sos) * x[0]           # steady-state init for the offset
zi_fir = np.zeros(len(h) - 1)
y_iir, y_fir = [], []
for chunk in np.array_split(x, 20):
    yi, zi_iir = signal.sosfilt(sos, chunk, zi=zi_iir)
    yf, zi_fir = signal.lfilter(h, 1.0, chunk, zi=zi_fir)
    y_iir.append(yi)
    y_fir.append(yf)
y_iir = np.concatenate(y_iir)
y_fir = np.concatenate(y_fir)

# ---------- 50 Hz notch example ----------
b_n, a_n = signal.iirnotch(w0=50.0, Q=30.0, fs=fs)
```

**Output** (deterministic lines shown. The FIR stopband value prints a number near the 60 dB design target, since the Kaiser order formula is an estimate)

```text
FIR taps: 183, beta: 5.65, delay: 91 samples (9.10 ms)
IIR biquad: [ 0.020083  0.040167  0.020083  1.       -1.561018  0.641352]
IIR gain @500 Hz: -3.01 dB, @700 Hz: -6.96 dB
```

**Interpretation:** the two filters meet very different goals. The FIR provides deep, linear-phase stopband rejection at a cost of 183 taps and 9.1 ms delay. The biquad uses five coefficients and about 0.45 ms of delay, but offers only gentle roll-off. The streaming loop carries filter state between chunks, so the concatenated output matches what a single continuous call would produce, apart from the intended start-up handling.

### 8. Industry 4.0 and CPS Applications

| Application | Typical Filter Choice | Rationale |
| --- | --- | --- |
| Vibration and condition monitoring (bearing, gear faults) | Band-pass FIR or IIR (SOS), envelope detection via Hilbert transformer | Isolate resonance or fault bands. Linear phase for waveform analysis |
| Mains (50/60 Hz) rejection | Notch IIR, moving-average with $L = f_s/f_{mains}$, or sigma-delta sinc filter | Narrowband removal. Sinc and moving-average nulls also cover harmonics |
| Temperature and slow process variables | EMA or low-order low-pass IIR, or block averaging | Very low cutoff, minimal memory. Latency is usually acceptable |
| Load cells and weighing | Moving average or low-pass FIR with settling-time analysis | Trade noise against settling time. Fast step response matters |
| Motor current and speed feedback | Low-order IIR (Butterworth, Bessel-like) | Minimum phase lag inside the control loop |
| Position and velocity estimation from encoders | Differentiator FIR plus smoothing, Savitzky-Golay | Differentiation amplifies high-frequency noise in proportion to frequency, so smoothing is required |
| Power quality (harmonics analysis) | Band-pass or comb filter banks, FFT-based analysis | Isolate specific harmonics |
| Edge-gateway telemetry reduction | Decimating FIR, CIC plus compensation | Anti-alias filtering before rate reduction |
| Signal envelope and demodulation | Hilbert transformer, matched filter | Extract amplitude or detect known pulses |
| Sensor fusion pre-processing | Complementary low-pass and high-pass pairs | Combine slow, accurate sensors with fast, noisy ones |

### 9. Verification and Troubleshooting

**Verification checklist**

1. **Impulse response:** apply a unit impulse. For FIR, confirm the output equals the coefficient sequence. For IIR, confirm it decays.
2. **Step response:** check overshoot, ringing, and settling time against requirements.
3. **Sine sweep or chirp:** measure gain and phase at critical frequencies, including band edges and the notch center.
4. **Pole-zero check:** for IIR filters, compute the pole radii after coefficient quantization. Keep them safely below 1.
5. **Fixed-point vs. floating-point reference:** compare fixed-point output to a double-precision golden model to compute the signal-to-quantization-noise ratio (SQNR). Test full-scale, DC, and worst-case inputs for overflow.
6. **Timing:** measure worst-case execution time per sample or block, and confirm real-time deadlines.
7. **Long-run test:** run for hours with zero and constant inputs to expose limit cycles and drift.

**Common pitfalls**

- **Wrong sample rate in the design call.** Cutoffs are meaningful only relative to $f_s$. A sample-rate change requires redesign.
- **Decimating without an anti-alias filter.** High-frequency noise aliases into the band of interest.
- **Using forward-backward filtering in a real-time path.** It requires future samples.
- **High-order IIR in a single direct-form section.** Poles become extremely sensitive. Use cascaded biquads.
- **Ignoring group delay in loops.** Added lag reduces phase margin, as the worked example above shows.
- **Not initializing states.** A large input offset creates a long start-up transient.
- **Non-uniform sampling.** Jittered or dropped samples break the LTI assumption. Resample first.
- **Differentiating without smoothing.** Noise is amplified in proportion to frequency.
- **Assuming a notch tracks drift.** A fixed notch or moving-average null does not follow a drifting interference frequency, so residual interference passes.
- **Trusting design formulas without measurement.** Order estimates (Kaiser, Bellanger) are approximations, so always verify the realized response.

**Key Points**

- A digital filter is an LTI algorithm described by its impulse response or by the coefficients of a difference equation. Its frequency response is $H(z)$ evaluated on the unit circle.
- **FIR filters** are always stable, can have exactly linear phase, and are robust to finite-precision effects, but need many taps for sharp transitions.
- **IIR filters** achieve sharp selectivity with a few coefficients through feedback, but have nonlinear phase and require stability and quantization care.
- FIR design is done by windowing (Kaiser is the most flexible), equiripple (Parks-McClellan), or least squares. IIR design uses analog prototypes (Butterworth, Chebyshev, elliptic, Bessel) mapped by the bilinear transform with frequency pre-warping.
- Implement IIR filters as cascaded second-order sections, not high-order direct forms.
- Latency, phase lag, and settling time can matter more than magnitude selectivity in control and real-time applications.
- Multirate techniques (decimation with anti-alias filtering, polyphase, CIC) make narrowband processing efficient.
- Digital filtering complements, but does not replace, analog anti-aliasing, grounding, shielding, and good sensor design.
- Verify designs by measurement (impulse, step, sweep, fixed-point comparison), since order and precision estimates are approximate.

**Conclusion**

Digital filtering converts raw, noisy samples into usable measurements in CPS and Industry 4.0 systems. FIR filters offer stability, linear phase, and predictable finite-precision behavior at the cost of length and latency. IIR filters deliver selective responses cheaply but demand attention to phase, stability, and numeric precision. The right choice follows from the specification: whether waveform shape must be preserved, how much latency the application tolerates, how tight the compute and memory budget is, and what numeric format the target hardware supports. A disciplined workflow of specifying, designing with a proven method, implementing in a robust structure, and verifying against a reference model produces filters that hold up in real plants.

**Related Topics**

- Anti-aliasing filter design and oversampling
- Sigma-delta ADC architecture and sinc decimation filters
- Multirate signal processing: polyphase filters, CIC, and sample-rate conversion
- Adaptive filtering (LMS, RLS) and adaptive noise cancellation
- Kalman filtering and complementary filters for sensor fusion
- Fixed-point DSP design: scaling, Q-formats, and overflow analysis
- FFT-based spectral analysis and windowing
- Hilbert transform, envelope detection, and order tracking for machinery diagnostics
- Median and other nonlinear filters for impulsive noise
- Filter implementation on FPGAs: distributed arithmetic and systolic structures
- Group delay equalization and all-pass filter design
- Digital filter effects on control loop stability and phase margin