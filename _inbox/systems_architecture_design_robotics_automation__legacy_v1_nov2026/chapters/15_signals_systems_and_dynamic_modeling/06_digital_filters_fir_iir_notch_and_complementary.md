## Digital Filters: FIR, IIR, Notch and Complementary


### Scope and Role in Robotic Systems

Digital filters shape the frequency content of sampled signals. In robotics and automation they sit between sensing and control. They:

- reject noise, vibration and mains interference on IMU, encoder, current and force signals;
- produce usable derivatives, such as velocity from position;
- remove structural or actuator resonances from control loops;
- fuse sensors whose error spectra are complementary, such as gyroscope plus accelerometer.

Every filter trades attenuation against latency. In a feedback loop, latency is phase lag, and phase lag erodes stability margin. Filter selection is therefore a system-architecture decision, not a signal-processing afterthought.

**Key Points**

- FIR filters have a finite impulse response and are always stable. They can be exactly linear-phase (constant group delay), at the cost of many taps and higher latency.
- IIR filters use feedback. They meet a magnitude spec at much lower order and latency, but have nonlinear phase and require attention to stability and numerics.
- A notch filter removes a narrow band (motor harmonics, mains hum, mechanical resonance) while leaving the rest of the spectrum nearly untouched.
- A complementary filter is a pair of filters whose transfer functions sum to one. It fuses sensors that are accurate in different frequency bands.

### Discrete-Time Foundations

A causal linear time-invariant (LTI) filter maps input $x[n]$ to output $y[n]$ by the difference equation:

$$y[n] = \sum_{k=0}^{M} b_k\,x[n-k] - \sum_{k=1}^{N} a_k\,y[n-k]$$

Its transfer function (the z-transform of the impulse response) is:

$$H(z) = \frac{\sum_{k=0}^{M} b_k z^{-k}}{1 + \sum_{k=1}^{N} a_k z^{-k}}$$

The frequency response is $H(e^{j\omega})$ with normalized angular frequency $\omega = 2\pi f / f_s$, where $f_s$ is the sample rate and $T_s = 1/f_s$.

| Quantity | Definition | Meaning |
| --- | --- | --- |
| Magnitude response | magnitude of $H(e^{j\omega})$ | Gain at each frequency |
| Phase response | $\angle H(e^{j\omega})$ | Phase shift at each frequency |
| Group delay | $\tau_g(\omega) = -\dfrac{d\angle H(e^{j\omega})}{d\omega}$ (samples) | Delay of a narrowband packet near $\omega$ |
| Poles / zeros | Roots of denominator / numerator | Poles set resonances and stability; zeros set nulls |

**Stability.** A causal filter is bounded-input bounded-output (BIBO) stable if and only if all poles lie strictly inside the unit circle. FIR filters (no feedback) have all poles at the origin and are always stable.

**Sampling constraints.**

- Content above the Nyquist frequency $f_s/2$ aliases into the baseband. No digital filter can undo aliasing, so an analog anti-alias filter (or a sensor with an internal digital low-pass filter) must precede the ADC.
- A discrete filter is only as good as its sample timing. Jittery sample intervals turn a fixed-coefficient filter into a time-varying one.

**Group delay in seconds and its effect on loops.** A pure delay $\tau_d$ contributes phase $\phi = -2\pi f \tau_d$. For example, 5 ms of delay at 20 Hz gives $-360 \times 20 \times 0.005 = -36^\circ$.

### FIR Filters

#### Structure and Properties

An FIR filter of order $M$ (length $M+1$) is a weighted sum of the most recent inputs:

$$y[n] = \sum_{k=0}^{M} h[k]\,x[n-k]$$

The coefficients $h[k]$ are the impulse response.

- Always stable, with no limit cycles from feedback.
- Exact linear phase is possible.
- Zeros can be placed anywhere, so nulls are easy to design.
- Cost is $M+1$ multiply-accumulates per output sample.
- Steep transitions need long filters. The Kaiser estimate for the order is approximately

$$M \approx \frac{A - 8}{2.285\,\Delta\omega}$$

where $A$ is the stopband attenuation in dB and $\Delta\omega$ is the transition width in rad/sample.

#### Linear-Phase Types

A real FIR filter has exactly linear phase when its taps are symmetric ($h[k] = h[M-k]$) or antisymmetric ($h[k] = -h[M-k]$). The group delay is then a constant $M/2$ samples, or $M/(2 f_s)$ seconds.

| Type | Length | Symmetry | Forced zeros | Suitable for |
| --- | --- | --- | --- | --- |
| I | odd | symmetric | none | Low-pass, high-pass, band-pass, band-stop |
| II | even | symmetric | $z=-1$ | Low-pass, band-pass (no high-pass) |
| III | odd | antisymmetric | $z=1$ and $z=-1$ | Differentiators, Hilbert transformers |
| IV | even | antisymmetric | $z=1$ | High-pass, differentiators, Hilbert transformers |

#### Design Methods

1. **Windowed sinc.** Truncate the ideal impulse response and taper it with a window. For an ideal low-pass with cutoff $\omega_c$:

$$h_d[n] = \frac{\sin\big(\omega_c (n - M/2)\big)}{\pi (n - M/2)}, \qquad h[n] = h_d[n]\,w[n]$$

The window sets the attenuation (Hamming about 53 dB, Blackman about 74 dB; Kaiser is tunable through $\beta$). The Kaiser parameter for stopband attenuation $A$ dB is:

$$\beta = \begin{cases} 0.1102\,(A - 8.7) & A > 50 \\ 0.5842\,(A-21)^{0.4} + 0.07886\,(A-21) & 21 \le A \le 50 \\ 0 & A < 21 \end{cases}$$

2. **Frequency sampling.** Specify $H$ at uniform frequency points and inverse-DFT. It is simple, but ripple between the samples is uncontrolled.
3. **Least-squares.** Minimize weighted squared error over specified bands (`scipy.signal.firls`).
4. **Parks–McClellan / Remez.** Minimax (equiripple) design that gives the minimum order for a given ripple specification (`scipy.signal.remez`).

#### Common FIR Building Blocks

**Moving average.** With length $N$ and all taps equal to $1/N$:

$$H(e^{j\omega}) = \frac{1}{N}\,\frac{\sin(N\omega/2)}{\sin(\omega/2)}\,e^{-j\omega (N-1)/2}$$

- The −3 dB frequency is approximately $0.443\,f_s / N$ for large $N$.
- Nulls fall at $f = k f_s/N$ for $k = 1, 2, \dots$
- If $N = f_s / f_{hum}$, the average removes the hum frequency and all its harmonics while preserving DC. Sidelobes are poor (about −13 dB for the first one).
- It can be implemented recursively with a running sum: $y[n] = y[n-1] + (x[n] - x[n-N])/N$. Integer arithmetic keeps this exact. In floating point the accumulated rounding error drifts, so use double precision or re-sum periodically.

**Savitzky–Golay.** A polynomial least-squares fit over a sliding window, expressed as FIR taps. It smooths and differentiates simultaneously while preserving peak shapes better than a moving average (`scipy.signal.savgol_coeffs`). A causal version (fitting the window's trailing edge) trades smoothing for latency.

**FIR differentiator.** Type III or IV taps approximating $H(e^{j\omega}) \approx j\omega$ over the band of interest. The naive backward difference $(x[n]-x[n-1])/T_s$ amplifies high-frequency noise. Band-limit it or use a Savitzky–Golay derivative.

**Example**

```python
import numpy as np
from scipy import signal

fs = 1000.0  # Hz

# Kaiser-window low-pass: 40 Hz cutoff, 60 dB stopband, 20 Hz transition width
numtaps, beta = signal.kaiserord(ripple=60.0, width=20.0 / (fs / 2))
numtaps |= 1                                   # force odd length -> Type I
h = signal.firwin(numtaps, 40.0, window=("kaiser", beta), fs=fs)

delay_ms = 1000.0 * (numtaps - 1) / 2 / fs
print(f"taps={numtaps}, beta={beta:.3f}, group delay={delay_ms:.1f} ms")

# Equiripple alternative (Parks-McClellan)
h_pm = signal.remez(numtaps=101, bands=[0, 40, 60, fs / 2],
                    desired=[1, 0], fs=fs)

# Causal streaming with preserved state across blocks
zi = signal.lfilter_zi(h, [1.0]) * 0.0         # start from zero state
y, zi = signal.lfilter(h, [1.0], np.random.randn(2048), zi=zi)
```

**Output**

```text
taps=183, beta=5.653, group delay=91.0 ms
```

Values follow SciPy's Kaiser estimate and may differ slightly across SciPy versions.

**Example (C, circular-buffer FIR)**

```c
#include <stddef.h>

typedef struct {
    const float *h;   /* taps, length N; h[0] multiplies newest sample */
    float       *buf; /* history, length N, zero-initialized           */
    size_t       N;
    size_t       idx; /* write position                                */
} fir_t;

static inline float fir_step(fir_t *f, float x)
{
    f->buf[f->idx] = x;
    float  acc = 0.0f;
    size_t j   = f->idx;
    for (size_t k = 0; k < f->N; ++k) {
        acc += f->h[k] * f->buf[j];
        j = (j == 0) ? f->N - 1 : j - 1;
    }
    f->idx = (f->idx + 1 == f->N) ? 0 : f->idx + 1;
    return acc;
}
```

For symmetric taps, fold the sum ($h[k](x[n-k] + x[n-M+k])$) to halve the multiplications. Actual speed depends on the target, compiler and available DSP/SIMD instructions.

### IIR Filters

#### Structure

An IIR filter feeds past outputs back, so a low-order recursion can realize a long, smooth impulse response:

$$H(z) = \frac{b_0 + b_1 z^{-1} + \dots + b_M z^{-M}}{1 + a_1 z^{-1} + \dots + a_N z^{-N}}$$

- Much lower order than FIR for the same magnitude specification.
- Phase is nonlinear and group delay varies with frequency, most strongly near the band edge.
- Stability depends on pole locations. Coefficient quantization moves poles, and poles near $z = 1$ (low cutoff relative to $f_s$) are especially sensitive.

#### Analog Prototypes

| Prototype | Passband | Stopband | Selectivity per order | Phase behavior | Typical use |
| --- | --- | --- | --- | --- | --- |
| Butterworth | Maximally flat | Monotonic | Moderate | Smooth, moderate group-delay variation | General sensor conditioning |
| Chebyshev I | Equiripple | Monotonic | Higher | Larger group-delay variation | Sharper cutoff, tolerable passband ripple |
| Chebyshev II | Monotonic | Equiripple | Higher | Better than Chebyshev I | Flat passband, guaranteed stopband floor |
| Elliptic | Equiripple | Equiripple | Highest | Worst group-delay variation | Minimum order for a given spec |
| Bessel | Smooth, gradual roll-off | Monotonic | Lowest | Maximally flat group delay in the analog prototype | Waveform preservation, minimal step overshoot |

The Butterworth magnitude and order estimate are:

$$\lvert H(j\Omega)\rvert^2 = \frac{1}{1 + (\Omega/\Omega_c)^{2N}}, \qquad N \ge \frac{\log\!\left(\dfrac{10^{0.1A_s}-1}{10^{0.1A_p}-1}\right)}{2\log(\Omega_s/\Omega_p)}$$

The low-frequency group delay of an order-$N$ analog Butterworth prototype is $\tau_g(0) = \dfrac{1}{\Omega_c \sin(\pi/2N)}$. The bilinear transform distorts this slightly, and the Bessel property of flat delay is not preserved exactly once the bilinear transform warps the frequency axis.

#### Digitization

**Bilinear transform** maps the analog $s$-plane to the $z$-plane:

$$s = \frac{2}{T_s}\,\frac{1 - z^{-1}}{1 + z^{-1}}$$

- It preserves stability, and no aliasing occurs because the entire $j\Omega$ axis maps to the unit circle.
- Frequencies warp according to $\Omega = \frac{2}{T_s}\tan(\omega/2)$. **Prewarp** the critical frequency ($\Omega_c = \frac{2}{T_s}\tan(\omega_c/2)$) so the digital cutoff lands where intended.

**Impulse invariance** and **matched-z** are alternatives. Impulse invariance aliases the response, so it is mostly limited to strongly band-limited prototypes. Matched-z maps poles and zeros through $z = e^{sT_s}$.

#### First-Order Low-Pass (Exponential Smoothing)

$$y[n] = \alpha\,x[n] + (1-\alpha)\,y[n-1], \qquad \tau = \frac{1}{2\pi f_c}$$

Two common choices for $\alpha$:

$$\alpha = 1 - e^{-T_s/\tau}\ \text{(step-invariant, exact for a piecewise-constant input)} \qquad \alpha = \frac{T_s}{\tau + T_s}\ \text{(backward Euler)}$$

For $f_s = 1$ kHz and $f_c = 10$ Hz: $\tau = 15.9$ ms, giving $\alpha \approx 0.0609$ (exact) or $0.0591$ (backward Euler). The two converge as $T_s/\tau \to 0$.

#### Biquad Cascades and Realization Forms

Factor any high-order IIR filter into second-order sections (biquads) and cascade them. This localizes coefficient sensitivity: each section's poles depend on only two coefficients, whereas a high-order direct form makes every pole depend on every coefficient.

$$H(z) = \prod_{i=1}^{L} \frac{b_{0i} + b_{1i}z^{-1} + b_{2i}z^{-2}}{1 + a_{1i}z^{-1} + a_{2i}z^{-2}}$$

A biquad is stable if and only if $\lvert a_2\rvert < 1$ and $\lvert a_1\rvert < 1 + a_2$ (the stability triangle).

| Form | Delay elements per biquad | Notes |
| --- | --- | --- |
| Direct Form I | 4 | Simple, safe with integer arithmetic (intermediate overflow wraps harmlessly in two's complement) |
| Direct Form II | 2 | Minimal state, but internal node can overflow or lose precision |
| Direct Form II Transposed | 2 | Common floating-point choice, good numerical behavior for many cases |

**Example**

```python
import numpy as np
from scipy import signal

fs = 1000.0

# 4th-order Butterworth low-pass as second-order sections (always prefer SOS over b,a)
sos = signal.butter(4, 40.0, btype="low", fs=fs, output="sos")

# Elliptic design for a defined spec: 40 Hz pass (1 dB), 60 Hz stop (60 dB)
n_ell, wn = signal.ellipord(wp=40.0, ws=60.0, gpass=1.0, gstop=60.0, fs=fs)
sos_ell = signal.ellip(n_ell, 1.0, 60.0, wn, btype="low", fs=fs, output="sos")
print("elliptic order:", n_ell, "sections:", sos_ell.shape[0])

# Streaming with state carried across blocks; initialize to avoid the start-up transient
x = np.random.randn(4096) + 5.0
zi = signal.sosfilt_zi(sos) * x[0]
y, zi = signal.sosfilt(sos, x, zi=zi)

# Offline zero-phase (non-causal, unusable in real-time loops)
y_zp = signal.sosfiltfilt(sos, x)
```

Each SOS row is `[b0, b1, b2, 1, a1, a2]`. The elliptic order is typically far lower than the equivalent FIR tap count [Inference: verify against the printed value for your spec].

**Example (C, Direct Form II Transposed biquad)**

```c
typedef struct {
    float b0, b1, b2, a1, a2;  /* a0 normalized to 1 */
    float z1, z2;              /* state              */
} biquad_t;

static inline float biquad_step(biquad_t *q, float x)
{
    float y = q->b0 * x + q->z1;
    q->z1   = q->b1 * x - q->a1 * y + q->z2;
    q->z2   = q->b2 * x - q->a2 * y;
    return y;
}
```

### FIR vs IIR Selection

| Criterion | FIR | IIR |
| --- | --- | --- |
| Stability | Always stable | Requires poles inside the unit circle |
| Phase | Exact linear phase possible | Nonlinear; all-pass equalization is possible but costly |
| Order for a given magnitude spec | High | Low |
| Latency | High for sharp filters ($M/2$ samples if linear-phase) | Low |
| Numerical sensitivity | Low | Higher, especially at low $f_c/f_s$ |
| Adaptive/time-varying coefficients | Straightforward (no transient state issues) | Requires care (state transients on coefficient change) |
| Typical robotics use | Fixed-delay measurement conditioning, matched filtering, offline analysis, differentiators | Real-time loop filters, notches, sensor low-pass, fusion |

```mermaid
flowchart TD
    A["Need to filter a signal"] --> B{"Is linear phase or constant delay required?"}
    B -- Yes --> C["FIR with symmetric taps"]
    B -- No --> D{"Tight latency or MCU budget?"}
    D -- Yes --> E["IIR biquad cascade"]
    D -- No --> F["Either; choose by specification"]
    E --> G{"Single narrowband interference?"}
    G -- Yes --> H["Add notch or comb filter"]
    G -- No --> I{"Fusing two sensors with complementary spectra?"}
    I -- Yes --> J["Complementary filter pair"]
    I -- No --> K["Standard low-pass, high-pass or band-pass"]
```

**Key Points**

- If the loop is latency-sensitive, choose IIR (or a low-order FIR) and design the cutoff against the phase-lag budget.
- If the phase relationship between channels matters (for example, aligning two sensor streams), apply the same filter to both. Identical filters give identical delay.
- At low $f_c/f_s$, consider decimating first (using a multi-stage or CIC-plus-FIR decimator) and filtering at the reduced rate. This avoids poles clustered near $z = 1$.

### Notch Filters

A notch filter attenuates a narrow band around $f_0$ and leaves other frequencies nearly unchanged. Its zeros sit on or near the unit circle at $e^{\pm j\omega_0}$, and its poles sit just inside, at the same angle, at radius $r < 1$:

$$H(z) = \frac{1 - 2\cos\omega_0\,z^{-1} + z^{-2}}{1 - 2r\cos\omega_0\,z^{-1} + r^2 z^{-2}}$$

The closer $r$ is to 1, the narrower the notch. A useful approximation is $r \approx 1 - \pi\,BW/f_s$ for a −3 dB bandwidth $BW$ much smaller than $f_s$.

#### Second-Order Design (Biquad)

With $\omega_0 = 2\pi f_0/f_s$, $Q = f_0/BW$ and $\alpha = \dfrac{\sin\omega_0}{2Q}$, the standard notch biquad (audio-EQ cookbook form) is:

$$b_0 = 1,\quad b_1 = -2\cos\omega_0,\quad b_2 = 1,\quad a_0 = 1+\alpha,\quad a_1 = -2\cos\omega_0,\quad a_2 = 1-\alpha$$

Divide all coefficients by $a_0$ before use. This form has exactly unity gain at DC and at Nyquist, and an infinitely deep null at $f_0$ (in exact arithmetic).

The analog prototype is $H(s) = \dfrac{s^2 + \omega_0^2}{s^2 + (\omega_0/Q)s + \omega_0^2}$, mapped through the bilinear transform with $\omega_0$ prewarped.

#### Finite-Depth (Generalized) Notch

An infinitely deep null is often unnecessary, and it costs more phase distortion nearby. A generalized notch separates zero damping $\zeta_z$ from pole damping $\zeta_p$:

$$H(s) = \frac{s^2 + 2\zeta_z\omega_0 s + \omega_0^2}{s^2 + 2\zeta_p\omega_0 s + \omega_0^2}, \qquad \text{gain at } \omega_0 = \frac{\zeta_z}{\zeta_p}$$

A ratio $\zeta_z/\zeta_p = 0.1$ gives $-20$ dB depth. Discretize with the bilinear transform, prewarping $\omega_0$.

**Numerical example.** Take $f_s = 1000$ Hz, $f_0 = 250$ Hz and $Q = 10$. Then $BW = 25$ Hz, $\omega_0 = \pi/2$, $\cos\omega_0 = 0$, $\alpha = 0.05$, $a_0 = 1.05$:

$$b = [0.952381,\ 0,\ 0.952381], \qquad a = [1,\ 0,\ 0.904762]$$

The DC gain is $\dfrac{2 \times 0.952381}{1 + 0.904762} = 1$, as expected.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" width="640" height="260" font-family="sans-serif" font-size="13">
<title>Notch Filter Magnitude Response (svg_diagram)</title>
<text x="320" y="22" text-anchor="middle" font-weight="bold" fill="currentColor">Notch Filter Magnitude Response (svg_diagram)</text>
<line x1="60" y1="40" x2="60" y2="200" stroke="currentColor" />
<line x1="60" y1="200" x2="600" y2="200" stroke="currentColor" />
<line x1="60" y1="70" x2="600" y2="70" stroke="currentColor" stroke-dasharray="4 4" opacity="0.5" />
<text x="54" y="74" text-anchor="end" fill="currentColor">0 dB</text>
<path d="M 60 70 L 230 70 C 280 70 300 190 320 190 C 340 190 360 70 410 70 L 600 70" fill="none" stroke="currentColor" stroke-width="2.5" />
<line x1="320" y1="190" x2="320" y2="206" stroke="currentColor" />
<text x="320" y="222" text-anchor="middle" fill="currentColor">f0</text>
<line x1="290" y1="112" x2="350" y2="112" stroke="currentColor" stroke-dasharray="3 3" />
<text x="360" y="116" fill="currentColor">BW = f0 / Q (-3 dB width)</text>
<text x="330" y="186" fill="currentColor">null depth</text>
<text x="330" y="245" text-anchor="middle" fill="currentColor">Frequency (schematic, not to scale)</text>
<text x="20" y="130" fill="currentColor" transform="rotate(-90 20 130)" text-anchor="middle">Magnitude (dB)</text>
</svg>

#### Comb and Harmonic Notches

A feed-forward comb $y[n] = x[n] + g\,x[n-D]$ has frequency response $1 + g e^{-j\omega D}$. For $g = 1$ the nulls fall at odd multiples of $f_s/(2D)$. For $g = -1$ they fall at multiples of $f_s/D$, including DC. For a periodic disturbance with harmonics (mains hum, a rotating imbalance) use one of:

- A **moving average** of length $N = f_s/f_{hum}$ (nulls at all harmonics, DC preserved).
- A **cascade of biquad notches** at $f_0, 2f_0, 3f_0, \dots$
- An **IIR comb** $H(z) = b\,\dfrac{1 - z^{-D}}{1 - r z^{-D}}$, with $D = f_s / f_0$ (an integer, or with fractional-delay interpolation), which also nulls DC.

#### Tracking (Adaptive) Notches

When the disturbance frequency moves, for example with motor RPM, the notch center must follow it.

- **RPM-tracked notch.** Compute $f_0 = \text{RPM}/60 \times k$ for harmonic $k$ from a telemetry source (ESC feedback, encoder). Recompute the biquad coefficients at a slower rate than the filter itself.
- **Estimate-driven notch.** Estimate the dominant frequency from a spectrum (FFT peak) or an adaptive algorithm (for example, an adaptive line enhancer or a phase-locked loop).
- Changing coefficients of a running biquad injects a state transient. Bound the coefficient step size, or crossfade between two filters. The precise transient depends on the realization form [Inference].

#### Robotics Applications

- **Gyroscope and accelerometer vibration.** Multirotor propeller and motor harmonics couple into IMU signals. Notches (often tracked to RPM) remove them before the derivative term of a rate controller.
- **Structural resonance.** A flexible link, belt or gearbox resonance limits servo loop bandwidth. A notch in the controller cancels the resonant peak. It adds phase lag below $f_0$ and phase lead above it, so evaluate the loop margin after inserting it.
- **Mains interference.** 50 Hz / 60 Hz pickup on force/torque sensors, load cells and analog inputs.
- **Encoder or resolver ripple.** Cogging and eccentricity produce disturbances at multiples of shaft frequency.

**Example**

```python
import numpy as np
from scipy import signal

fs = 1000.0
b, a = signal.iirnotch(w0=250.0, Q=10.0, fs=fs)   # SciPy's 2nd-order notch
print(np.round(b, 6), np.round(a, 6))

w, H = signal.freqz(b, a, worN=4096, fs=fs)
mag_db = 20 * np.log10(np.maximum(np.abs(H), 1e-12))
print("gain @ DC   :", mag_db[0])
print("gain @ 250Hz:", mag_db[np.argmin(np.abs(w - 250.0))])

# Cascade for a fundamental and its second harmonic
sos = np.vstack([np.hstack(signal.iirnotch(f0, 30.0, fs)[0:1] + (np.array([1.0]),)) if False else
                 signal.tf2sos(*signal.iirnotch(f0, 30.0, fs)) for f0 in (60.0, 120.0)])
```

**Output**

```text
[0.952381 0.       0.952381] [1.       0.       0.904762]
gain @ DC   : 0.0
gain @ 250Hz: (very large negative dB, limited by the frequency grid and float precision)
```

**Example (C, notch biquad initialization)**

```c
#include <math.h>

/* Requires 0 < f0 < fs/2. Reuses biquad_t / biquad_step from the IIR section. */
void biquad_notch_init(biquad_t *q, float f0, float Q, float fs)
{
    const float w0    = 2.0f * (float)M_PI * f0 / fs;
    const float c     = cosf(w0);
    const float alpha = sinf(w0) / (2.0f * Q);
    const float a0    = 1.0f + alpha;

    q->b0 =  1.0f / a0;
    q->b1 = -2.0f * c / a0;
    q->b2 =  1.0f / a0;
    q->a1 = -2.0f * c / a0;
    q->a2 = (1.0f - alpha) / a0;
    q->z1 = q->z2 = 0.0f;
}
```

**Key Points**

- Narrow notches ($Q$ large) have poles very close to the unit circle. In `float32`, rounding can shift the notch or reduce its depth, and the sensitivity grows as $f_0/f_s$ gets small. Verify the realized response, not only the designed one.
- A wide, shallow notch causes less phase lag in the passband than a narrow, deep one for the same suppression at $f_0$ only if the disturbance frequency is stable. If it wanders, a wider notch is more robust.

### Complementary Filters

#### Definition

A complementary filter pair satisfies:

$$H_L(z) + H_H(z) = 1$$

Fusing two measurements of the same quantity, one accurate at low frequency and one accurate at high frequency, through such a pair yields an estimate with unity gain and no distortion at every frequency, provided each measurement is unbiased in its own band.

The classic use is attitude estimation:

- **Accelerometer** tilt (from the gravity direction) is drift-free but noisy and corrupted by linear acceleration, so it is trustworthy at low frequency.
- **Gyroscope** rate, integrated, is smooth and responsive but drifts with bias, so it is trustworthy at high frequency.

$$\hat\theta(s) = H_L(s)\,\theta_{acc}(s) + H_H(s)\,\frac{\omega_{gyro}(s)}{s}$$

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 250" width="640" height="250" font-family="sans-serif" font-size="13">
<title>Complementary Filter Fusion (svg_diagram)</title>
<text x="320" y="22" text-anchor="middle" font-weight="bold" fill="currentColor">Complementary Filter Fusion (svg_diagram)</text>
<rect x="20" y="55" width="80" height="40" fill="none" stroke="currentColor" />
<text x="60" y="80" text-anchor="middle" fill="currentColor">Gyro ω</text>
<line x1="100" y1="75" x2="130" y2="75" stroke="currentColor" marker-end="url(#arrowhead)" />
<rect x="130" y="55" width="70" height="40" fill="none" stroke="currentColor" />
<text x="165" y="80" text-anchor="middle" fill="currentColor">∫ dt</text>
<line x1="200" y1="75" x2="230" y2="75" stroke="currentColor" marker-end="url(#arrowhead)" />
<rect x="230" y="55" width="150" height="40" fill="none" stroke="currentColor" />
<text x="305" y="80" text-anchor="middle" fill="currentColor">H_H = τs / (τs + 1)</text>
<polyline points="380,75 440,75 440,112" fill="none" stroke="currentColor" marker-end="url(#arrowhead)" />
<circle cx="440" cy="130" r="16" fill="none" stroke="currentColor" />
<text x="440" y="135" text-anchor="middle" fill="currentColor">Σ</text>
<rect x="20" y="165" width="110" height="40" fill="none" stroke="currentColor" />
<text x="75" y="190" text-anchor="middle" fill="currentColor">Accel θ_acc</text>
<line x1="130" y1="185" x2="230" y2="185" stroke="currentColor" marker-end="url(#arrowhead)" />
<rect x="230" y="165" width="150" height="40" fill="none" stroke="currentColor" />
<text x="305" y="190" text-anchor="middle" fill="currentColor">H_L = 1 / (τs + 1)</text>
<polyline points="380,185 440,185 440,148" fill="none" stroke="currentColor" marker-end="url(#arrowhead)" />
<line x1="456" y1="130" x2="540" y2="130" stroke="currentColor" marker-end="url(#arrowhead)" />
<text x="548" y="135" fill="currentColor">Estimate θ̂</text>
<text x="320" y="238" text-anchor="middle" fill="currentColor">H_L(s) + H_H(s) = 1</text>
</svg>

#### First-Order Complementary Filter

$$H_L(s) = \frac{1}{\tau s + 1}, \qquad H_H(s) = \frac{\tau s}{\tau s + 1}, \qquad f_c = \frac{1}{2\pi\tau}$$

The differential equation $\tau\dot{\hat\theta} + \hat\theta = \theta_{acc} + \tau\omega$, discretized with backward Euler, gives the standard update:

$$\hat\theta[n] = \alpha\big(\hat\theta[n-1] + \omega[n]\,T_s\big) + (1-\alpha)\,\theta_{acc}[n], \qquad \alpha = \frac{\tau}{\tau + T_s}$$

**Gyro bias.** A constant gyro bias $b$ produces a steady-state estimation error of exactly $\tau b$. With $\tau = 0.5$ s and $b = 0.5^\circ/\text{s}$, the error is $0.25^\circ$. A smaller $\tau$ reduces the drift error but passes more accelerometer noise and linear-acceleration disturbance, so $\tau$ is a trade-off.

**Numerical example.** For $f_s = 200$ Hz ($T_s = 5$ ms) and $\tau = 0.5$ s: $f_c = 0.318$ Hz and $\alpha = 0.5/0.505 = 0.9901$.

#### PI (Second-Order) Complementary Filter

Adding an integral term estimates the gyro bias online (the structure used by Mahony-style attitude filters):

$$\dot{\hat\theta} = \omega - \hat b + k_p\,e, \qquad \dot{\hat b} = -k_i\,e, \qquad e = \theta_{acc} - \hat\theta$$

The equivalent transfer functions are:

$$H_L(s) = \frac{k_p s + k_i}{s^2 + k_p s + k_i}, \qquad H_H(s) = \frac{s^2}{s^2 + k_p s + k_i}$$

These sum to one. Because $H_H$ has a double zero at DC, constant gyro bias is fully rejected in steady state. The poles set the damping and bandwidth (natural frequency $\sqrt{k_i}$, damping ratio $k_p / (2\sqrt{k_i})$).

#### Other Complementary Constructions

- **FIR complementary pair.** For a Type I linear-phase low-pass $h_L[n]$ of order $M$, form the high-pass as $h_H[n] = \delta[n - M/2] - h_L[n]$. The sum is then exactly a pure delay of $M/2$ samples. The high-pass path must be delay-matched in any fusion.
- **Power-complementary pairs and crossovers.** For splitting a signal into bands, a Linkwitz–Riley crossover (two cascaded Butterworth sections per branch) yields low- and high-pass outputs that sum to an all-pass response, with flat magnitude and a controlled phase relationship. Matching conditions depend on the order and polarity [Inference: confirm for the specific order used].
- **Third-order and higher.** Higher-order pairs give steeper crossover at the cost of more phase lag near $f_c$.

#### Extensions in Robotics

- **Position or velocity fusion.** Fuse accelerometer-integrated velocity (high-frequency) with GPS, visual odometry, or wheel encoders (low-frequency).
- **Heading.** Fuse gyro yaw rate with magnetometer or visual heading. Wrap angles to $[-\pi, \pi)$ before blending, or the filter will spin the wrong way across the discontinuity.
- **Accelerometer trust.** Under sustained acceleration the tilt measurement is unreliable. A common heuristic reduces $(1-\alpha)$ when the measured $\lVert a\rVert$ deviates from $g$ [Inference: gate thresholds are application-specific].
- **Latency-aligned fusion.** A slower sensor (camera, GPS) arrives late. Delay the fast path by the same amount, or timestamp and buffer, before applying the pair.

#### Complementary Filter vs Kalman Filter

| Aspect | Complementary | Kalman (EKF / error-state) |
| --- | --- | --- |
| Tuning | One or two gains ($\tau$ or $k_p, k_i$) | Process and measurement noise covariances |
| Cost | A few operations per axis | Matrix operations, larger state |
| Optimality | Not statistically optimal | Optimal for the assumed linear-Gaussian model |
| Handles varying noise | Only via gain scheduling | Adapts through covariance |
| Typical use | Small MCUs, inner-loop attitude | Multi-sensor navigation, state with cross-correlation |

**Example (C)**

```c
#include <math.h>

typedef struct {
    float angle;   /* rad */
    float tau;     /* s   */
} cf_t;

/* First-order complementary filter (backward-Euler discretization). */
static inline float cf_update(cf_t *f, float gyro_rate, float acc_angle, float dt)
{
    const float alpha = f->tau / (f->tau + dt);
    f->angle = alpha * (f->angle + gyro_rate * dt) + (1.0f - alpha) * acc_angle;
    return f->angle;
}

/* Roll from accelerometer (axis convention is sensor-frame dependent). */
static inline float roll_from_acc(float ay, float az) { return atan2f(ay, az); }

/* PI form with online gyro-bias estimate. */
typedef struct { float angle, bias, kp, ki; } cf_pi_t;

static inline float cf_pi_update(cf_pi_t *f, float gyro_rate, float acc_angle, float dt)
{
    const float e = acc_angle - f->angle;
    f->bias  -= f->ki * e * dt;                       /* b_dot = -ki * e            */
    f->angle += (gyro_rate - f->bias + f->kp * e) * dt;
    return f->angle;
}
```

Sign and axis conventions depend on the IMU mounting and coordinate frame. Verify them against a known static tilt and a known rotation direction before tuning gains.

**Key Points**

- The crossover frequency $f_c$ should sit where the gyro's low-frequency drift and the accelerometer's high-frequency disturbance are comparable, which is application-dependent.
- Update coefficient-derived quantities (such as $\alpha$) when $T_s$ varies. Use the measured $\Delta t$, not the nominal one, on a jittery scheduler.

### Real-Time Implementation

- **Deterministic sampling.** Trigger sampling from a hardware timer or a data-ready interrupt. Software-loop jitter modulates the effective filter response.
- **Start-up transients.** Initialize filter state to the first sample (`sosfilt_zi` scaling, or set the EMA state to `x[0]`) to avoid a large initial step response.
- **Latency budget.** Sum every delay in the path (sensor internal filter, transport, algorithmic delay $M/2$ for linear-phase FIR, IIR group delay) and check the resulting phase lag at the loop crossover frequency.
- **Numeric format.**
  - `float32` is adequate for most biquads, but poles very near $z=1$ (low $f_c/f_s$) lose precision. Use double precision, a transposed form, decimation, or state-space forms where needed.
  - In fixed-point, use scaled biquads with guard bits in the accumulator and saturate on overflow. Consider error-feedback quantization to reduce noise and limit cycles.
- **Denormals.** On some targets, subnormal floating-point values slow the FPU. A tiny DC offset or a flush-to-zero mode avoids this [Inference: platform-dependent].
- **Runtime coefficient updates.** Update coefficients atomically with respect to the filter step, and consider slew-limiting to reduce state transients.
- **Frame-based vs sample-based processing.** Block processing improves throughput but adds latency equal to the block length.
- **Nonlinear companions.** A median filter removes isolated spikes (bad I²C reads, encoder glitches) that would smear through a linear filter. Apply it before the linear stage.

```mermaid
flowchart LR
    S["IMU / Encoder / Current Sensor"] --> AA["Analog anti-alias filter"]
    AA --> ADC["ADC / Sensor DSP"]
    ADC --> DEC["Decimation (optional)"]
    DEC --> MED["Spike rejection (optional median)"]
    MED --> NB["Notch bank (motor, prop, mains)"]
    NB --> LP["Low-pass (IIR biquad or FIR)"]
    LP --> EST["Complementary filter / estimator"]
    EST --> CTRL["Controller (PID / MPC)"]
    CTRL --> ACT["Actuators"]
```

### Control-Loop Integration

**Filtered derivative in PID.** A pure derivative amplifies noise. The standard form adds a first-order low-pass with time constant $T_f$:

$$D(s) = \frac{K_d\,s}{1 + T_f s}$$

The backward-Euler discretization is:

$$d[n] = \frac{T_f}{T_f + T_s}\,d[n-1] + \frac{K_d}{T_f + T_s}\big(e[n] - e[n-1]\big)$$

**Where to filter.**

- Filtering the measurement inside the loop adds lag to the feedback path and lowers phase margin.
- Filtering the setpoint or feed-forward path does not affect loop stability, since it sits outside the feedback path.
- A derivative-on-measurement structure avoids differentiating setpoint steps.

**Checking the effect.** After inserting any filter, recompute the open-loop frequency response and confirm gain and phase margins. A notch or low-pass that looks harmless in isolation can push a loop toward instability through its phase lag near the crossover.

### Verification Workflow

1. Plot magnitude, phase, and group delay from the coefficients (`freqz`, `sosfreqz`, `group_delay`).
2. Check the pole-zero plot and the stability margin (minimum pole radius distance from 1, for IIR).
3. Simulate impulse and step responses, and inspect overshoot and settling.
4. Repeat with the exact numeric format of the target (quantized coefficients, `float32`, fixed-point) and compare against the double-precision reference.
5. Feed a swept sine and recorded real sensor data through the deployed implementation, and compare with an offline reference.
6. Measure end-to-end latency on the target, not only the analytic delay.

### Common Pitfalls

- Using `(b, a)` transfer-function form for orders above about 4 or for low $f_c/f_s$. Use SOS.
- Forgetting to prewarp the notch or cutoff frequency near $f_s/2$.
- Ignoring the delay of linear-phase FIR (`M/2` samples) in a feedback loop.
- Designing the notch at the wrong frequency because the sample rate used at design time differs from the runtime rate.
- Applying zero-phase `filtfilt` results as if they were causal. A real-time system cannot reproduce them.
- Blending angles without wrapping, or using nominal rather than measured $\Delta t$ in the complementary update.
- Trusting the accelerometer tilt during hard maneuvers.
- Cascading many notches without checking the accumulated phase lag.
- Treating a filter's simulated response as final without testing on quantized coefficients.

**Conclusion**

FIR filters offer unconditional stability and exact linear phase, at the price of length and latency. IIR filters meet magnitude specifications economically and with low delay, but require careful realization (second-order sections) and numerical attention. Notch filters remove narrowband disturbances surgically, and their center frequency, width and depth must be chosen against the phase lag they impose on the surrounding loop. Complementary filters exploit the fact that two imperfect sensors can be perfect in different bands: a matched low-pass and high-pass pair summing to one gives an unbiased, undistorted blend, with the crossover frequency and bias-handling structure as the design levers. In every case, the decisive check is the closed-loop effect of the added delay.

**Related Topics**

- Z-transform, pole-zero placement and root-locus analysis of discrete systems
- Multirate signal processing: decimation, interpolation, CIC filters
- Adaptive filtering: LMS, RLS, adaptive line enhancers
- State-space filters and observers (Luenberger, steady-state Kalman)
- Kalman filter, extended Kalman filter and error-state formulations for sensor fusion
- Quaternion-based attitude estimation (Mahony, Madgwick)
- Frequency-domain analysis: FFT, spectrograms, power spectral density for vibration identification
- Fixed-point DSP and quantization noise analysis
- Loop shaping, phase margin and delay compensation in servo control
- Fractional-delay filters and time-synchronization of multi-rate sensors