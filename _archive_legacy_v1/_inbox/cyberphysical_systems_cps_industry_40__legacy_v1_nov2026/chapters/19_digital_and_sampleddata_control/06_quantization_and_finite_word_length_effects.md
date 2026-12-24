## Quantization and Finite Word Length Effects


### Overview

A digital controller designed in the $z$-domain assumes that every signal and coefficient is a real number with unlimited precision. In a Cyber-Physical System (CPS), the controller actually runs on a microcontroller, DSP, FPGA, or PLC, where converters and registers hold a finite number of bits. **Quantization** is the mapping of a continuous-amplitude (or high-resolution) value onto a finite set of levels. **Finite word length effects** are all the behavioral differences between the ideal infinite-precision controller and the one that runs on real hardware.

Five distinct effects occur in a sampled-data loop:

1. **Signal quantization** by the ADC (measurement) and the DAC or PWM stage (command).
2. **Coefficient quantization**: stored gains, poles, and zeros are rounded, so the implemented transfer function differs from the designed one.
3. **Arithmetic round-off**: products and sums are rounded or truncated when stored back to registers.
4. **Overflow**: a result exceeds the representable range and either wraps around or saturates.
5. **Nonlinear dynamic effects**: dead bands, integrator stalling, and limit cycles caused by the quantizer nonlinearities inside the feedback loop.

**Key Points**

- Quantization is a nonlinear, deterministic operation. It is often modeled as additive white noise, but that model fails near steady state, exactly where limit cycles and dead bands appear.
- Coefficient quantization is a deterministic perturbation of the controller (it moves poles and zeros). Arithmetic round-off is a dynamic noise-like perturbation of the signals.
- The realization structure (direct form, cascade of second-order sections, state space, delta operator) strongly changes sensitivity to both effects.
- Lightly damped poles and poles near $z=1$ amplify round-off noise and coefficient errors.
- Scaling trades overflow risk against signal-to-noise ratio, and saturation arithmetic is generally preferred to wrap-around on controller states and outputs.
- Verification requires bit-accurate simulation and hardware testing. A double-precision simulation cannot reveal these effects.

### Where Finite Word Length Enters a Control Loop

```mermaid
flowchart LR
    P["Plant"] --> S["Sensor and analog conditioning"]
    S --> ADC["ADC: amplitude quantization e_adc"]
    ADC --> ARITH["Controller arithmetic: coefficient quantization, product round-off e_rnd, overflow"]
    ARITH --> DAC["DAC or PWM: output quantization e_dac"]
    DAC --> ACT["Actuator"]
    ACT --> P
```

| Source | Location | Character | Primary effect | Typical mitigation |
| --- | --- | --- | --- | --- |
| ADC quantization | Measurement | Noise-like (if signal is busy) | Resolution floor, derivative noise | More bits, oversampling, filtering |
| DAC / PWM quantization | Command | Noise-like or limit-cycle forming | Output resolution floor, hunting | Higher PWM resolution, dithering |
| Coefficient quantization | Controller parameters | Deterministic | Pole/zero displacement, margin loss | SOS, delta operator, more bits |
| Product round-off | Controller arithmetic | Noise-like | Output noise floor | Wide accumulators, error feedback |
| Overflow | Controller states and sums | Strongly nonlinear | Large error pulses, oscillations | Scaling, saturation, guard bits |
| Truncation bias | Integrators | Deterministic bias | Drift, steady-state error | Rounding, wide integrator state |

### The Uniform Quantizer

A uniform **rounding quantizer** with step (least significant bit, LSB) $q$ maps an input $x$ to the nearest integer multiple of $q$:

$$Q(x)=q\cdot\mathrm{round}\!\left(\frac{x}{q}\right)$$

For a converter with full-scale range $\mathrm{FSR}$ and $B$ bits, the step is:

$$q=\frac{\mathrm{FSR}}{2^{B}}$$

The quantization error is $e=Q(x)-x$. Inside the range where the quantizer does not saturate, rounding gives $|e|\le q/2$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" font-family="sans-serif" font-size="12">
<title>Uniform Rounding Quantizer and Error (svg_diagram)</title>
<text x="360" y="20" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Uniform Rounding Quantizer and Error (svg_diagram)</text>
<line x1="60" y1="150" x2="340" y2="150" stroke="currentColor" />
<line x1="200" y1="40" x2="200" y2="270" stroke="currentColor" />
<line x1="80" y1="270" x2="320" y2="30" stroke="gray" stroke-dasharray="4,4" />
<polyline points="80,255 112.5,255 112.5,220 147.5,220 147.5,185 182.5,185 182.5,150 217.5,150 217.5,115 252.5,115 252.5,80 287.5,80 287.5,45 320,45" fill="none" stroke="#3b82f6" stroke-width="2" />
<line x1="330" y1="115" x2="330" y2="150" stroke="currentColor" />
<text x="338" y="136" fill="currentColor">q</text>
<text x="335" y="164" fill="currentColor">x</text>
<text x="208" y="52" fill="currentColor">Q(x)</text>
<text x="200" y="292" text-anchor="middle" fill="currentColor">Transfer characteristic Q(x), dashed line is ideal</text>
<line x1="400" y1="150" x2="680" y2="150" stroke="currentColor" />
<line x1="540" y1="90" x2="540" y2="210" stroke="currentColor" />
<line x1="410" y1="132.5" x2="670" y2="132.5" stroke="gray" stroke-dasharray="4,4" />
<line x1="410" y1="167.5" x2="670" y2="167.5" stroke="gray" stroke-dasharray="4,4" />
<line x1="417.5" y1="132.5" x2="452.5" y2="167.5" stroke="#d9534f" stroke-width="2" />
<line x1="452.5" y1="132.5" x2="487.5" y2="167.5" stroke="#d9534f" stroke-width="2" />
<line x1="487.5" y1="132.5" x2="522.5" y2="167.5" stroke="#d9534f" stroke-width="2" />
<line x1="522.5" y1="132.5" x2="557.5" y2="167.5" stroke="#d9534f" stroke-width="2" />
<line x1="557.5" y1="132.5" x2="592.5" y2="167.5" stroke="#d9534f" stroke-width="2" />
<line x1="592.5" y1="132.5" x2="627.5" y2="167.5" stroke="#d9534f" stroke-width="2" />
<line x1="627.5" y1="132.5" x2="662.5" y2="167.5" stroke="#d9534f" stroke-width="2" />
<text x="548" y="105" fill="currentColor">e</text>
<text x="675" y="165" fill="currentColor">x</text>
<text x="412" y="126" fill="currentColor">+q/2</text>
<text x="412" y="182" fill="currentColor">-q/2</text>
<text x="540" y="292" text-anchor="middle" fill="currentColor">Error e = Q(x) - x, bounded by q/2 in magnitude</text>
</svg>

#### Rounding Versus Truncation

| Scheme | Error range | Mean | Variance about the mean | Notes |
| --- | --- | --- | --- | --- |
| Rounding to nearest | $[-q/2,\ q/2]$ | $0$ | $q^2/12$ | Unbiased; costs one extra add |
| Truncation (two's-complement floor) | $(-q,\ 0]$ | $-q/2$ | $q^2/12$ | Biased; bias accumulates in integrators |
| Magnitude truncation (toward zero) | $(-q,\ q)$ | $0$ | $q^2/3$ | Sign-dependent; larger noise |

The tie-breaking rule for exact halves (round half up, half away from zero, half to even) changes the dead-band edges of feedback structures and can make them asymmetric. The convention must therefore be fixed and documented for bit-exact verification.

### The Additive White-Noise Model

The widely used statistical model replaces the quantizer with an additive source:

$$Q(x)=x+e$$

where $e$ is assumed to be (a) uniformly distributed on $[-q/2,q/2]$, (b) uncorrelated with the signal $x$, (c) white, and (d) uncorrelated with the errors of other quantizers. Its variance is:

$$\sigma_e^2=\frac{q^2}{12}$$

**Validity.** Widrow's quantization theorem states that if the characteristic function of the input amplitude distribution is band-limited to $|u|<\pi/q$, the moments of the error match those of a uniform distribution. In practice the model is reasonable when the signal spans many LSBs and is busy (broadband, not tied to the sampling frequency). It breaks down for constant or slowly varying signals, signals of only a few LSBs, and periodic signals commensurate with the sampling rate. These are the cases that occur in a settled control loop, so the noise model is a tool for estimating noise floors, not for proving stability or absence of limit cycles.

#### Signal-to-Quantization-Noise Ratio

For a signal of RMS value $\sigma_x$ and peak (full-scale) value $X_{max}$ quantized with $N$ total bits (including sign):

$$\mathrm{SQNR}=10\log_{10}\frac{\sigma_x^2}{q^2/12}\approx 6.02\,N+4.77-20\log_{10}\frac{X_{max}}{\sigma_x}\ \text{dB}$$

For a full-scale sinusoid, $X_{max}/\sigma_x=\sqrt2$, giving the familiar:

$$\mathrm{SQNR}\approx 6.02\,N+1.76\ \text{dB}$$

Each bit adds about 6 dB, and each 6 dB by which the signal sits below full scale costs one bit of effective resolution.

The **effective number of bits (ENOB)** of a real converter is derived from its measured signal-to-noise-and-distortion ratio:

$$\mathrm{ENOB}=\frac{\mathrm{SINAD}-1.76}{6.02}$$

**Example**

A 12-bit ADC with a 3.3 V range has $q=3.3/4096\approx0.806$ mV. The rounding-noise RMS is $q/\sqrt{12}\approx0.233$ mV, and the ideal SQNR for a full-scale sine is about 74 dB. If the datasheet or a measurement shows SINAD of 66 dB, then $\mathrm{ENOB}=(66-1.76)/6.02\approx10.7$ bits. Treat the 10.7-bit figure, not 12, as the usable resolution.

### Quantization in Converters

#### ADC

- **Resolution** sets $q$. Offset error, gain error, differential nonlinearity (DNL), integral nonlinearity (INL), and thermal noise reduce the effective resolution below the nominal bit count.
- **Oversampling and decimation.** Sampling at $M$ times the control rate and averaging with a digital low-pass filter improves SNR by about $10\log_{10}M$ dB (roughly half a bit per doubling of $M$), provided the converter noise is white and uncorrelated. The decimation filter adds delay that belongs in the loop's phase budget.
- **Noise shaping.** Sigma-delta converters use feedback to push quantization noise to high frequencies, where the decimation filter removes it (see the noise-shaping section).

#### DAC and PWM

For a PWM output driven by a timer with clock $f_{clk}$ and PWM frequency $f_{pwm}$, the number of distinct duty levels is approximately:

$$N_{levels}\approx\frac{f_{clk}}{f_{pwm}}\quad\text{(edge-aligned)},\qquad N_{levels}\approx\frac{f_{clk}}{2f_{pwm}}\quad\text{(center-aligned, up-down counter)}$$

**Example**

With $f_{clk}=120$ MHz and $f_{pwm}=20$ kHz, an edge-aligned PWM has about 6000 levels ($\approx12.55$ bits) and a center-aligned PWM about 3000 levels ($\approx11.55$ bits). Raising the PWM frequency to reduce current ripple directly reduces duty-cycle resolution. This trade-off is hardware-dependent.

#### Encoders and Speed Estimation

A position encoder with $N_c$ counts per revolution has a position step of $2\pi/N_c$ rad. A speed estimate formed by differencing positions over a sampling period $T$ has a resolution (velocity quantum) of:

$$\Delta\omega=\frac{2\pi/N_c}{T}$$

**Example**

With $N_c=4096$ and $T=1$ ms, $\Delta\omega\approx1.53$ rad/s ($\approx14.7$ rpm). Shortening $T$ makes the quantum worse. Observers, filtering, or period-measurement (time between edges) methods are used to recover resolution.

### Effects of Measurement and Actuation Quantization on Closed-Loop Behavior

**Resolution floor and dead band.** If the controller sees a quantized measurement, any true output within one LSB of the setpoint can produce zero apparent error. Regulation accuracy cannot be better than about $q_y/2$ at the sensor, referred to the plant output, regardless of internal precision.

**Hunting (limit cycling).** With an integrating controller and a quantized actuator command of step $q_u$, the integrator keeps pushing until the command changes by one LSB. The plant's response to that step can then overshoot the measurement dead band, causing a small persistent oscillation. Its amplitude scales with $q_u$ times the plant DC gain.

**Quantization as a bounded disturbance.** Because $|e|\le q/2$, a quantizer inside a stable closed loop acts as a bounded disturbance. If the error enters at a node and reaches the output through a stable transfer function with impulse response $h_e[k]$, then:

$$|y_{dev}[k]|\le\frac{q}{2}\sum_{k=0}^{\infty}|h_e[k]|\qquad\text{(worst-case peak)}$$



$$\sigma_{y}^2=\frac{q^2}{12}\sum_{k=0}^{\infty}h_e[k]^2\qquad\text{(white-noise model, RMS)}$$

The first expression is a guaranteed ultimate bound. The second is a statistical estimate that is typically much smaller.

**Derivative amplification.** For a discrete derivative $(e_k-e_{k-1})/T$ of a quantized signal with independent errors, the noise variance is $2\cdot(q^2/12)/T^2$, so the RMS noise is:

$$\sigma_d=\frac{q}{T\sqrt6}$$

**Example**

For the 12-bit ADC above ($q=0.806$ mV) and $T=1$ ms, $\sigma_d\approx0.329$ V/s before the derivative gain $K_d$ is applied. Halving $T$ doubles this noise. A derivative filter (or a measurement that is already filtered) is mandatory at high rates.

**Data-rate limits for networked control.** When the loop closes over a bandwidth-limited link, the quantizer's bit budget is a stability constraint. For a scalar unstable plant $x_{k+1}=a\,x_k+u_k$ with $|a|>1$, stabilization using quantized feedback is possible only if the information rate exceeds:

$$R>\log_2|a|\ \text{bits per sample}$$

For $a=1.5$, $R>0.585$ bits per sample. For vector plants, the bound is the sum of $\log_2|\lambda_i|$ over the unstable eigenvalues. Practical schemes include logarithmic quantizers (coarser at large amplitude) and dynamic "zoom-in/zoom-out" quantizers whose range adapts to the error.

### Coefficient Quantization

Coefficients such as $a_k$ and $b_k$ of a controller $C(z)=B(z)/A(z)$ must be stored as finite-precision numbers. The implemented controller is $\hat C(z)=\hat B(z)/\hat A(z)$, whose poles and zeros differ from the design. Unlike round-off noise, this error is **deterministic**. It is the same on every sample and does not average out.

#### Pole Sensitivity

For a monic denominator $D(z)=z^n+a_1z^{n-1}+\dots+a_n=\prod_i(z-p_i)$, a perturbation $\delta a_k$ moves pole $p_i$ by approximately:

$$\delta p_i\approx-\frac{p_i^{\,n-k}}{\prod_{j\ne i}(p_i-p_j)}\,\delta a_k$$

The product in the denominator is small when poles are close together, so high-order direct-form implementations of controllers with clustered poles are extremely sensitive. Fast sampling is a common cause of clustering, since continuous poles map to $z=e^{sT}\approx1+sT$ near $z=1$.

#### Second-Order Geometry

A second-order section with poles $re^{\pm j\theta}$ has denominator coefficients:

$$a_1=-2r\cos\theta,\qquad a_2=r^2$$

Small coefficient errors translate to pole errors as:

$$\delta r\approx\frac{\delta a_2}{2r},\qquad \delta\theta\approx\frac{\delta a_1}{2r\sin\theta}\approx\frac{\delta a_1}{2r\theta}$$

For small $\theta$, the angle error is inversely proportional to $\theta$. The set of realizable pole positions in direct form is a coarse lattice that becomes sparse near $z=\pm1$. A **coupled (normal) form** uses $r\cos\theta$ and $r\sin\theta$ as coefficients, which gives a uniform Cartesian grid of realizable poles in the $z$-plane at the cost of more multiplications.

**Example**

Consider a lightly damped mode with $r=0.99$ and $\theta=0.05$ rad/sample (for $T=1$ ms, about 7.96 Hz). The ideal coefficients are $a_1\approx-1.9775255$ and $a_2=0.9801$. Quantize both to 8 fractional bits (resolution $1/256$):

- $a_1\to-506/256=-1.9765625$
- $a_2\to251/256=0.98046875$

The quantized poles have radius $\sqrt{0.98046875}\approx0.9902$ (almost unchanged) but angle $\theta\approx0.0620$ rad, a shift of about 24% in resonant frequency (from roughly 7.96 Hz to 9.87 Hz). The values are an approximate hand calculation, so confirm them with the script below. Direct-form coefficients near $\pm2$ and $1$ have simply run out of resolution to place a low-frequency pole precisely.

```python
import numpy as np

def quantize(x, frac_bits):
    q = 2.0 ** (-frac_bits)
    return np.round(x / q) * q

r, theta, T = 0.99, 0.05, 1e-3
a_ideal = np.array([1.0, -2 * r * np.cos(theta), r ** 2])

for frac_bits in (6, 8, 10, 12, 14):
    a_q = a_ideal.copy()
    a_q[1:] = quantize(a_ideal[1:], frac_bits)
    p = np.roots(a_q)[0]
    f_ideal = theta / (2 * np.pi * T)
    f_q = abs(np.angle(p)) / (2 * np.pi * T)
    print(f"{frac_bits:2d} bits: |p|={abs(p):.5f}  f={f_q:6.3f} Hz (ideal {f_ideal:.3f} Hz)")
```

#### Special Cases That Must Be Exact

- **Integrator poles** at $z=1$ must be represented exactly. A pole stored as $0.99999$ is a very slow but stable pole, not an integrator, and a pole that rounds to slightly above 1 is unstable.
- **Notch and resonator zeros** on the unit circle lose depth when quantization moves them off it, and the center frequency shifts as in the example above.

#### Realization Structures

| Structure | Coefficient sensitivity | Round-off noise behavior | Notes |
| --- | --- | --- | --- |
| Direct form (high order) | Very high for clustered poles | Large noise gain | Avoid for order above two with close poles |
| Cascade of second-order sections | Low (each pole pair independent) | Depends on section ordering and pairing | Standard recommendation |
| Parallel second-order sections | Low | Errors do not multiply through cascade | Needs partial-fraction expansion |
| Coupled / normal form | Uniform pole grid | Noise gain grows only like $1/(1-r^2)$ | More multiplications |
| Delta operator | Coefficients approach continuous-time values as $T\to0$ | Well-conditioned at fast sampling | Requires toolchain support |
| State space (balanced / scaled) | Moderate; depends on conditioning | Good for MIMO controllers and observers | Dense matrices cost more arithmetic |

**Delta operator refresher.** Defining $\delta=(z-1)/T$ maps the unit circle neighborhood of $z=1$ onto a region that looks like the $s$-plane. A continuous pole at $-a$ maps to a $\delta$-domain pole near $-a$ rather than to $z\approx1-aT$, so the same word length resolves slow dynamics far better when $T$ is small. The exact benefit depends on how the implementation scales the $\delta$-domain states [Inference].

#### State-Space Controllers and Observers

For a state-space controller or observer with state matrix $A$, a perturbation $E$ from storing the matrix entries in finite precision moves the eigenvalues. For a diagonalizable $A=V\Lambda V^{-1}$, the Bauer–Fike theorem states that every eigenvalue $\mu$ of $A+E$ satisfies:

$$\min_i|\mu-\lambda_i|\le\kappa(V)\,\|E\|$$

where $\kappa(V)$ is the condition number of the eigenvector matrix. Realizations with well-conditioned eigenvectors (balanced or near-orthogonal forms) are less sensitive. The same reasoning applies to a quantized feedback gain $K$, where the closed-loop matrix $A-BK$ is perturbed through $B\,\delta K$.

### Arithmetic Round-off Noise

When two $B$-bit numbers are multiplied, the exact product needs $2B$ bits. Storing it back into a $B$-bit register introduces a rounding error, modeled as an additive white source of variance $q^2/12$ at that node. If a rounding error injected at node $i$ reaches the output through transfer function $H_i(z)$ with impulse response $h_i[k]$, the total output noise variance is:

$$\sigma_{out}^2=\frac{q^2}{12}\sum_i G_i,\qquad G_i=\sum_{k=0}^{\infty}h_i[k]^2=\|H_i\|_2^2$$

Here $G_i$ is the **noise gain** of node $i$. The number of rounding points depends on the implementation: rounding after each multiplication creates one source per multiplier, whereas accumulating products in a double-length register and rounding once creates a single source.

#### Noise Gain of Recursive Sections

For a first-order recursion $H(z)=1/(1-az^{-1})$:

$$G=\frac{1}{1-a^2}$$

For $a=0.99$, $G\approx50.3$, so the RMS noise is amplified by about 7.1.

For a second-order recursion $H(z)=1/(1+a_1z^{-1}+a_2z^{-2})$:

$$G=\frac{1+a_2}{(1-a_2)\left[(1+a_2)^2-a_1^2\right]}$$

With $a_1=-2r\cos\theta$ and $a_2=r^2$, the bracketed term equals $(1-r^2)^2+4r^2\sin^2\theta$.

**Example**

For $r=0.99$ and $\theta=0.05$ rad: $G\approx9.8\times10^{3}$, an RMS amplification of about 99 (roughly 40 dB). With a Q15 datapath ($q=2^{-15}$), a single rounding source inside the feedback loop gives an output noise RMS of:

$$\frac{q}{\sqrt{12}}\cdot\sqrt{G}\approx0.289\,q\cdot99\approx28.5\,q$$

That is about 28.5 LSB, or the loss of roughly $\log_2(28.5)\approx4.8$ bits of the 16-bit word. A normal-form implementation of the same poles has a noise gain on the order of $1/(1-r^2)\approx50$ [Inference: the exact value depends on the output vector and the number of rounding points], so the structure choice alone can recover most of those lost bits.

#### Error Feedback (Error Spectrum Shaping)

Rounding error can be re-injected through a small filter so that its effect at the output is shaped. If the quantizer input is $v[n]=w[n]+\sum_{k\ge1}c_k\,e[n-k]$ and the quantizer produces $y[n]=v[n]+e[n]$, then the error enters the output through the noise transfer function:

$$\mathrm{NTF}(z)=1+\sum_{k\ge1}c_kz^{-k}$$

Choosing $c_k=a_k$ makes the NTF equal to the denominator polynomial $A(z)$, which cancels the $1/A(z)$ amplification and leaves white noise with gain 1 at the output. The cost is additional multiplications, but those multiplications act on small error values and can use low precision.

### Scaling and Overflow

**Fixed-point refresher.** In a signed two's-complement **Q$m.n$** format with $m$ integer bits and $n$ fractional bits, a stored integer $I$ represents $x=I\cdot2^{-n}$, with range $[-2^m,\ 2^m-2^{-n}]$ and resolution $2^{-n}$. Adding or multiplying values can produce a result outside this range, which is overflow.

#### Scaling Norms

Scaling multiplies a node by a factor so that its worst-case value stays within the representable range. Three norms of the transfer function $H_i$ from the input to node $i$ are used:

| Norm | Definition | Guarantee |
| --- | --- | --- |
| $L_1$ | $\sum_k\lvert h_i[k]\rvert$ | No overflow for any bounded input (most conservative) |
| $L_\infty$ | $\max_\omega\lvert H_i(e^{j\omega})\rvert$ | No overflow for sinusoidal inputs |
| $L_2$ | $\left(\sum_k h_i[k]^2\right)^{1/2}$ | No overflow for energy-limited inputs (least conservative) |

The ordering is $\|H\|_2\le\|H\|_\infty\le\|h\|_1$. Scaling a node down by a factor of 2 costs about 6 dB (one bit) of relative precision for that node, so over-conservative scaling wastes dynamic range. A common practice is to choose a scaling between $L_2$ and $L_1$ based on the real input class, then confirm it with extensive bit-accurate simulation.

**Guard bits.** Accumulating $N$ products of normalized magnitude requires about $\lceil\log_2N\rceil$ extra bits in the accumulator to avoid overflow.

#### Overflow Behavior

| Strategy | Behavior | Consequence |
| --- | --- | --- |
| Wrap-around (two's complement) | Large positive result becomes large negative | Large error pulses; overflow oscillations possible |
| Saturation | Result clamps to the maximum or minimum | Bounded error; generally preferred for states and outputs |
| Wrap-around in intermediate sums | Final sum is correct if the true result fits | Modular-arithmetic property; useful but fragile |

For second-order direct-form sections, saturation arithmetic is known to eliminate overflow oscillations (a classical result). For other structures, freedom from overflow oscillations depends on structure-specific conditions and should be verified rather than assumed. Availability of hardware saturating instructions varies by architecture.

**Example**

A double-length-accumulator second-order section in direct form I (Q1.30 coefficients, Q15 data, one rounding at the end):

```c
#include <stdint.h>

typedef struct {
    int32_t b0, b1, b2, a1, a2;   /* Q1.30 coefficients, range [-2, 2) */
    int16_t x1, x2, y1, y2;       /* Q15 states */
} biquad_q15_t;

static inline int16_t sat16_64(int64_t v)
{
    if (v >  32767) return  32767;
    if (v < -32768) return -32768;
    return (int16_t)v;
}

/* y[n] = b0 x[n] + b1 x[n-1] + b2 x[n-2] - a1 y[n-1] - a2 y[n-2] */
int16_t biquad_step(biquad_q15_t *s, int16_t x)
{
    int64_t acc = (int64_t)s->b0 * x
                + (int64_t)s->b1 * s->x1
                + (int64_t)s->b2 * s->x2
                - (int64_t)s->a1 * s->y1
                - (int64_t)s->a2 * s->y2;          /* Q1.30 * Q15 = Q45 */

    acc += (int64_t)1 \<\< 29;                        /* round to nearest */
    acc \>\>= 30;                                     /* back to Q15 */
    int16_t y = sat16_64(acc);

    s->x2 = s->x1;  s->x1 = x;
    s->y2 = s->y1;  s->y1 = y;
    return y;
}
```

The right shift of a negative `int64_t` is implementation-defined in C, though most compilers use an arithmetic shift, so verify this on the target toolchain. This form rounds once per output sample, and that rounding error is inside the recursion, so it is filtered by $1/A(z)$ (the noise gain computed earlier).

### Limit Cycles and Dead Bands

Because a quantizer is a nonlinearity in a feedback path, a filter or controller that is asymptotically stable in theory can sustain oscillations or stall at nonzero values.

- **Granular (round-off) limit cycles** are small-amplitude oscillations caused by rounding inside a recursion, which occur with zero input. For a first-order recursion $y_k=Q(a\,y_{k-1})$ with rounding, a value $y$ is trapped whenever $Q(ay)=y$. This holds when $|y|(1-|a|)\le q/2$, giving the **dead band**:

$$|y|\le\frac{q/2}{1-|a|}$$

For second-order sections, a commonly cited bound has the same form with $|a_2|$ in place of $|a|$. Treat it as an approximate bound [Inference], since the exact value depends on the structure and the rounding point.

- **Overflow limit cycles** are large-amplitude oscillations produced by wrap-around. Saturation arithmetic combined with proper scaling prevents them in the cases noted above.
- **Integrator stalling** occurs when the per-sample increment is smaller than the integrator's LSB.
- **Quantization-induced steady-state error** arises from the measurement and command resolution floors described earlier.

**Example**

An integer recursion $y_k=\mathrm{round\_half\_up}(0.9\,y_{k-1})$ with $q=1$ should decay to zero. Its dead-band bound is $0.5/(1-0.9)=5$.

```python
def step(y):
    # exact integer form of floor(0.9 * y + 0.5)
    return (9 * y + 5) // 10

y = 10
seq = [y]
for _ in range(10):
    y = step(y)
    seq.append(y)
print(seq)
```

**Output**

```plaintext
[10, 9, 8, 7, 6, 5, 5, 5, 5, 5, 5]
```

The state freezes at 5, exactly the dead-band edge, instead of decaying to zero. With round-half-up, a negative start such as $-10$ freezes at $-4$, so the dead band is asymmetric, a direct consequence of the tie-breaking convention.

**Example**

*Integrator stalling with truncation.* Consider a PI integrator in Q15 with increment $K_iT=0.04$ (stored as 1311 in Q15), updated as `I += (ki_t * e) >> 15` using an arithmetic right shift (floor). For a positive error of 20 LSB, the product is 26220 and `26220 >> 15 = 0`, so the integrator does not move. For a negative error of $-20$ LSB, `-26220 >> 15 = -1`, so the integrator drifts. Positive errors are invisible until $e\ge25$ LSB (about 0.076% of full scale), while negative errors integrate, producing a bias. Rounding instead of truncating makes the threshold symmetric at about 13 LSB. Holding the integral state in a wider register (for example Q31) with the increment computed at full product precision removes the stall for practical errors.

**Mitigations**

1. Use wide accumulators and integrator states, with narrower multiplicands where useful.
2. Round to nearest instead of truncating to remove DC bias.
3. Use saturation arithmetic on states and outputs, with anti-windup logic on integrators.
4. Use error feedback or dither (below) when the application cannot tolerate limit cycles.
5. Test with zero input, very small inputs, and large steps for long durations.

### Dithering and Noise Shaping

**Dither** is a small, deliberately added random signal applied before a quantizer. It decorrelates the quantization error from the input, linearizes the average input-output characteristic, and can break limit cycles. In control it works well when the plant acts as a low-pass filter that averages the dither, for example temporal dithering of a PWM duty cycle to gain effective resolution.

- **Subtractive dither** removes the dither after quantization (requires synchronized generation at both ends).
- **Non-subtractive dither** is simpler. A triangular-PDF (TPDF) dither, formed by summing two independent uniform sources of width $q$, makes the first and second moments of the error independent of the input. The total error variance becomes $q^2/12+q^2/6=q^2/4$, so the improved behavior costs additional noise power.

**Noise shaping** uses feedback around the quantizer so the noise spectrum is not flat. A first-order shaper with $\mathrm{NTF}(z)=1-z^{-1}$ moves quantization noise toward high frequencies. Combined with oversampling by a factor $M$, the in-band noise power of this shaper is:

$$\sigma_{in\text{-}band}^2\approx\frac{q^2}{12}\cdot\frac{\pi^2}{3M^3}$$

This corresponds to about 9 dB improvement per doubling of $M$, versus 3 dB for plain oversampling. This is the principle behind sigma-delta converters and also behind high-resolution PWM generation.

### Interaction with the Sampling Period

Sampling period and word length are coupled design variables:

- As $T$ decreases, discrete poles cluster near $z=1$, so coefficients like $1-aT$ require resolution much finer than $aT$. A rough guideline is $q\ll\min_i|1-z_i|\approx\min_i|s_i|T$ [Inference].
- Derivative noise from quantized measurements grows as $1/T$.
- Speed estimates from differenced quantized positions get coarser as $T$ shrinks.
- Faster sampling raises computation load, which affects the computation delay in the loop.

Remedies are the delta operator or incremental forms, wider words for slow states, oversampled measurement with decimation, and observer-based speed estimation.

### Analysis Methods

| Method | What it captures | Limitation |
| --- | --- | --- |
| Additive white-noise model | Noise floors, SQNR, noise gain | Fails for small or constant signals; no limit cycles |
| Worst-case $\ell_1$ bounds | Guaranteed ultimate error bounds | Conservative |
| Pole/zero sensitivity | Deterministic coefficient errors | Linear analysis only |
| Describing function / nonlinear analysis | Existence of limit cycles | Approximate |
| Bit-accurate simulation with Monte Carlo | Realistic noise and quantizer behavior | Coverage depends on test design |
| Interval / affine arithmetic, formal verification | Range and overflow proofs | Tool effort; may be conservative |
| Hardware-in-the-loop (HIL) testing | Real timing, converters, and plant interaction | Needs test infrastructure |

### Word-Length Selection Procedure

```mermaid
flowchart TD
    A["Reference controller in double precision"] --> B["Range analysis of all signals over operating envelope and faults"]
    B --> C["Choose realization: SOS, delta, or balanced state space"]
    C --> D["Assign scaling and Q formats per signal and accumulator"]
    D --> E["Bit-accurate simulation with rounding and saturation"]
    E --> F{"Noise floor, margins, limit cycles, overflow acceptable?"}
    F -->|"No"| G["Increase word length, change structure, add error feedback or dither"]
    G --> D
    F -->|"Yes"| H["Processor-in-the-loop and hardware-in-the-loop tests"]
    H --> I["Measure worst-case execution time and verify against golden vectors"]
    I --> J["Freeze formats and document margins"]
```

**Word-length estimate.** A useful first estimate for the state word length is:

$$B_{state}\gtrsim B_{req}+\log_2\sqrt{G}+B_{guard}$$

where $B_{req}$ is the resolution the application needs at the output, $\sqrt{G}$ is the RMS noise gain of the worst rounding node, and $B_{guard}$ covers overflow headroom.

**Example**

Regulating a temperature to 0.05 °C over a 0 to 200 °C span needs 4000 distinct levels, so $B_{req}\approx12$ bits. If the controller's worst rounding node has an RMS noise gain of about 29 (as in the earlier second-order case), $\log_2 29\approx4.9$ bits are consumed, so a datapath of at least 17 bits plus guard bits is needed. A 24-bit or 32-bit state is therefore the natural choice, even though the sensor itself is only 12 bits.

**Metrics to track**

- Output deviation (maximum absolute and RMS) between the quantized and reference implementations
- Closed-loop pole displacement and phase-margin change
- Output noise floor in LSB at steady state
- Peak accumulator usage (headroom in bits)
- Presence or absence of limit cycles under zero and small inputs
- Worst-case execution time per control step

### Industry 4.0 and CPS Considerations

- **Edge and FPGA deployment.** FPGA datapaths allow a different word length per signal, which makes range and noise analysis a first-class design activity. Behavior of the generated hardware should be confirmed with bit-accurate simulation.
- **Fieldbus and network payloads.** Process data is often carried as 16-bit integers with a scaling convention, which imposes a quantization step on shared setpoints and measurements regardless of controller precision [Inference: encoding varies by protocol and device profile].
- **Quantized learned components.** Neural-network or learned controllers deployed at the edge are often quantized to 8-bit integer weights and activations. The same principles apply: range analysis, calibration, and closed-loop verification of the quantized model.
- **Digital twins.** A twin that runs in double precision may not reproduce limit cycles or dead bands of the deployed controller. Use bit-accurate models in the twin when the question is about steady-state behavior.
- **Safety and certification.** Safety standards such as IEC 61508 and ISO 26262 contexts expect documented numerical behavior and traceable test evidence. The exact requirements depend on the standard and safety integrity level.

### Common Pitfalls

- Treating the white-noise model as proof that no limit cycles or dead bands exist.
- Implementing a high-order controller with clustered poles in direct form.
- Truncating instead of rounding, producing DC bias in integrators and asymmetric dead bands.
- Storing integrators in the same narrow word length as proportional terms.
- Allowing wrap-around on controller states or outputs.
- Quantizing an integrator pole at $z=1$ or a notch zero on the unit circle without checking the result.
- Using aggressive sampling rates with fixed-point coefficients, so poles cluster near $z=1$ beyond the available resolution.
- Quoting converter resolution as the nominal bit count rather than the measured ENOB.
- Applying derivative action to raw quantized measurements at high rates.
- Validating only in double-precision simulation, or only with typical signals.
- Forgetting that the tie-breaking and shift conventions of the compiler and hardware determine bit-exact behavior.

### Summary

| Effect | Nature | Primary parameter | Main consequence | Primary remedy |
| --- | --- | --- | --- | --- |
| ADC / DAC quantization | Noise-like or nonlinear | LSB $q$, ENOB | Resolution floor, hunting | More bits, oversampling, dither |
| Coefficient quantization | Deterministic | Coefficient resolution, pole spacing | Pole/zero displacement | SOS, delta, balanced forms, more bits |
| Round-off noise | Noise-like | Noise gain $G=\lVert H\rVert_2^2$ | Noise floor, lost bits | Wide accumulators, error feedback |
| Overflow | Nonlinear | Scaling norm, headroom | Error pulses, oscillations | Scaling, saturation, guard bits |
| Limit cycles / dead bands | Nonlinear | $q/(1-\lvert a\rvert)$ | Persistent small oscillation | Rounding, wide states, dither |

**Conclusion**

Finite word length turns a linear controller into a nonlinear, slightly different one. Converter resolution sets a floor on achievable accuracy. Coefficient quantization displaces poles and zeros in a deterministic way that is worst for clustered or near-unit-circle dynamics. Round-off noise is amplified by the noise gain of the realization, and overflow and limit cycles arise from the nonlinearities in the feedback path. Robust practice combines a well-conditioned structure (cascaded second-order sections, normal, delta, or balanced forms), wide accumulators and integrator states, rounding with saturation, deliberate scaling, and a verification flow that moves from a double-precision reference to bit-accurate simulation and hardware-in-the-loop testing.

**Related Topics**

- Fixed-point and floating-point arithmetic formats for embedded controllers
- Digital filter realization structures and noise-shaping techniques
- Delta-operator control design for fast sampling
- Anti-windup design for saturating digital controllers
- Quantized and networked control, including data-rate theorems and dynamic quantizers
- Oversampling, sigma-delta conversion, and high-resolution PWM generation
- Limit-cycle analysis and describing-function methods for quantized feedback
- Range analysis, interval arithmetic, and formal verification of numerical code
- Quantization of learned controllers and edge inference models
- Hardware-in-the-loop testing and golden-vector regression for control firmware