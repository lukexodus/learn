## Fixed-Point and Floating-Point Implementation


### Overview

A digital controller designed in the $z$-domain assumes arithmetic with infinite precision. Real controller hardware (microcontrollers, DSPs, FPGAs, PLCs, and edge processors in Cyber-Physical Systems) represents every signal and coefficient with a finite number of bits. The choice between **fixed-point** and **floating-point** arithmetic determines accuracy, dynamic range, execution time, code size, power consumption, and certification effort.

Finite word length introduces four distinct error mechanisms in a sampled-data loop:

1. **Coefficient quantization:** the controller's poles and zeros move because the stored coefficients are rounded.
2. **Signal (ADC/DAC) quantization:** the converters impose a resolution limit on measurements and commands.
3. **Arithmetic round-off:** products and sums are rounded or truncated when stored.
4. **Overflow:** a result exceeds the representable range, which can wrap around or saturate.

**Key Points**

- Fixed-point hardware is cheaper, faster on simple cores, and more power-efficient, but demands explicit scaling and overflow management.
- Floating-point hardware trades silicon area and energy for dynamic range and a much simpler development flow.
- The same transfer function can have very different numerical behavior depending on its realization structure (direct form, cascade of second-order sections, state space, delta operator).
- Quantization and overflow can cause limit cycles, noise floors, and in the worst case instability, so they must be analyzed and tested, not assumed negligible.
- Sampling rate interacts with word length: faster sampling clusters poles near $z=1$ and increases coefficient sensitivity.

### Number Representations

#### Fixed-Point Formats

A fixed-point number stores an integer and interprets it with an implied binary point. The **Qm.n** notation denotes $m$ integer bits (excluding the sign) and $n$ fractional bits, so a signed word has $1+m+n$ bits. The common **Q15** format is a signed 16-bit word with 15 fractional bits.

For a signed two's-complement Q$m.n$ number with stored integer $I$, the real value is:

$$x=I\cdot 2^{-n}$$

The representable range and resolution are:

$$-2^{m}\le x\le 2^{m}-2^{-n},\qquad q=2^{-n}$$

| Format | Total bits | Range | Resolution $q$ |
| --- | --- | --- | --- |
| Q7 (Q0.7) | 8 | $[-1,\ 1-2^{-7}]$ | $7.81\times10^{-3}$ |
| Q15 (Q0.15) | 16 | $[-1,\ 1-2^{-15}]$ | $3.05\times10^{-5}$ |
| Q31 (Q0.31) | 32 | $[-1,\ 1-2^{-31}]$ | $4.66\times10^{-10}$ |
| Q3.12 | 16 | $[-8,\ 8-2^{-12}]$ | $2.44\times10^{-4}$ |
| Q8.23 | 32 | $[-256,\ 256-2^{-23}]$ | $1.19\times10^{-7}$ |

The **asymmetry** of two's complement means $-1.0$ is representable in Q15 but $+1.0$ is not. Negating the most negative value overflows, a frequent source of bugs.

**Dynamic range** of a fixed-point word is approximately $20\log_{10}(2^{N-1})\approx 6.02\,(N-1)$ dB for an $N$-bit signed word.

#### Floating-Point Formats (IEEE 754)

A floating-point value is stored as sign, exponent, and mantissa (significand):

$$x=(-1)^s\cdot(1.f)\cdot 2^{\,e-\text{bias}}$$

| Format | Total bits | Exponent bits | Mantissa bits | Approx. decimal digits | Approx. max value |
| --- | --- | --- | --- | --- | --- |
| binary16 (half) | 16 | 5 | 10 | 3 | $6.55\times10^{4}$ |
| binary32 (single) | 32 | 8 | 23 | 7 | $3.4\times10^{38}$ |
| binary64 (double) | 64 | 11 | 52 | 15–16 | $1.8\times10^{308}$ |
| bfloat16 | 16 | 8 | 7 | 2–3 | $3.4\times10^{38}$ |

The key property is **constant relative precision**: the spacing between adjacent values grows with magnitude, and the **machine epsilon** $\varepsilon$ (spacing at 1.0) is $2^{-23}\approx1.19\times10^{-7}$ for single precision and $2^{-52}\approx2.22\times10^{-16}$ for double precision. Under round-to-nearest, each basic operation has relative error bounded by the unit round-off $u=\varepsilon/2$:

$$\mathrm{fl}(a\ \mathrm{op}\ b)=(a\ \mathrm{op}\ b)(1+\delta),\qquad |\delta|\le u$$

Special values (signed zero, infinities, NaN, and subnormals) require explicit handling in a control loop. A NaN that propagates through an integrator state can latch the controller permanently, so output sanitization and watchdog logic matter.

**Floating-point pitfalls specific to control:**

- **Absorption:** adding a very small increment to a large accumulator loses the increment. For an integrator $x_{k+1}=x_k+K_iTe_k$ in single precision, once $|x_k|$ is large enough that the increment is below half an ulp, the integrator stops accumulating.
- **Catastrophic cancellation:** subtracting nearly equal numbers (for example a differentiated high-rate signal) amplifies relative error.
- **Non-associativity:** $(a+b)+c\ne a+(b+c)$ in general, so compiler reordering (for example with fast-math options) can change results [behavior varies by compiler and flags].
- **Subnormal performance:** on some cores, subnormal operands incur large timing penalties, which affects determinism. Behavior depends on the processor and configuration.

#### Comparison Summary

| Criterion | Fixed-point | Floating-point (FPU) |
| --- | --- | --- |
| Hardware cost and power | Low | Higher (FPU area, energy) |
| Speed on cores without FPU | Fast | Slow if software-emulated |
| Dynamic range | Limited and designer-managed | Very large and automatic |
| Precision behavior | Uniform absolute error | Uniform relative error |
| Overflow risk | High; needs scaling | Low; but can reach Inf/NaN |
| Development effort | High (scaling, analysis) | Low |
| Determinism | Excellent | Good; depends on FPU and settings |
| Typical use | Current loops, low-cost MCUs, FPGAs, safety-critical legacy code | Complex observers, MPC, edge analytics, rapid prototyping |

### Quantization Error Modeling

#### Rounding and Truncation

For a quantizer with step $q$, the error $\epsilon=Q(x)-x$ is:

- **Rounding:** $\epsilon\in[-q/2,\ q/2]$, zero mean.
- **Truncation (two's complement):** $\epsilon\in(-q,\ 0]$, mean $-q/2$ (a bias that can accumulate in integrators).

Under the standard **white-noise model** (valid when the signal is busy relative to $q$, so error is approximately uniform, uncorrelated with the signal, and white), the rounding error variance is:

$$\sigma_\epsilon^2=\frac{q^2}{12}$$

For a full-scale sinusoid on an ideal $B$-bit converter, the signal-to-quantization-noise ratio is:

$$\mathrm{SQNR}\approx 6.02\,B+1.76\ \text{dB}$$

**Example**

A 12-bit ADC with a 3.3 V range has $q=3.3/4096\approx0.806$ mV. The rounding noise RMS is $q/\sqrt{12}\approx0.233$ mV, and the ideal SQNR for a full-scale sine is about $74$ dB. Real converters add thermal noise and nonlinearity, so the effective number of bits (ENOB) is lower; measure it on the target.

#### Noise Propagation Through the Controller

If a rounding error of variance $\sigma_\epsilon^2$ is injected at a node, the output noise variance is determined by the transfer function $H_{e}(z)$ from that node to the output:

$$\sigma_{y}^2=\sigma_\epsilon^2\sum_{k=0}^{\infty}h_e[k]^2=\sigma_\epsilon^2\cdot\frac{1}{2\pi j}\oint H_e(z)H_e(z^{-1})\frac{dz}{z}$$

Consequently, the noise gain depends on where the quantizers sit in the realization. A structure with a high-gain path from a rounding point to the output (for example a lightly damped pole near the unit circle) amplifies round-off noise greatly.

### Coefficient Quantization and Realization Structure

#### Pole Sensitivity

Consider a polynomial denominator $D(z)=\prod_{i}(z-p_i)$ of order $n$. A perturbation $\delta a_k$ in coefficient $a_k$ moves pole $p_i$ by:

$$\delta p_i\approx-\frac{p_i^{\,n-k}}{\prod_{j\ne i}(p_i-p_j)}\,\delta a_k$$

The denominator product shows the key insight: **closely spaced poles make direct-form coefficients extremely sensitive.** High-order direct-form filters with clustered poles near $z=1$ (typical of fast-sampled, low-frequency dynamics) can become unstable from rounding alone.

**Example**

A second-order section with poles at $z=0.99\,e^{\pm j0.05}$ (a lightly damped, slowly varying mode) has denominator $z^2-2r\cos\theta\,z+r^2$ with $2r\cos\theta\approx1.9775$ and $r^2=0.9801$. In Q15 the coefficient $1.9775$ cannot be stored directly because the range is $[-1,1)$, so scaling or a Q1.14 format is required. In Q1.14 the resolution is $2^{-14}\approx6.1\times10^{-5}$, which shifts the pole radius and angle by amounts comparable to the distance from the unit circle ($1-0.99=0.01$) when many coefficients are involved. Verify numerically with a pole-zero plot of the quantized coefficients.

#### Realization Choices

```mermaid
flowchart TD
    A["Designed controller C(z)"] --> B{"Order and pole clustering?"}
    B -->|"Low order, well-separated poles"| C["Direct Form I or II acceptable"]
    B -->|"High order or clustered poles"| D["Factor into second-order sections"]
    D --> E["Cascade or parallel SOS"]
    A --> F{"Fast sampling, poles near z = 1?"}
    F -->|"Yes"| G["Delta operator or incremental form"]
    F -->|"No"| H["Standard z-domain form"]
    A --> I{"State-space controller or observer?"}
    I -->|"Yes"| J["Balanced or scaled state-space realization"]
    C --> K["Check quantized poles, scaling, overflow"]
    E --> K
    G --> K
    H --> K
    J --> K
```

| Structure | Strength | Weakness |
| --- | --- | --- |
| Direct Form I | Single accumulator at the sum; overflow in intermediate sums tolerable with wrap-around arithmetic (two's complement property) | Higher state count; sensitive for high order |
| Direct Form II (canonical) | Minimal delays (order $n$ states) | Internal node can have large gain; more scaling effort |
| Transposed Direct Form II | Good for floating-point; fewer scaling issues in some cases | State scaling still needed for fixed-point |
| Cascade of second-order sections (SOS) | Poles and zeros grouped in pairs; drastically lower sensitivity | Section ordering and pairing affect noise and overflow |
| Parallel form | Sections independent; errors do not cascade multiplicatively | Requires partial-fraction expansion; zero placement less direct |
| Delta ($\delta$) operator | Coefficients scale with $T$; remains well-conditioned as $T\to0$ | Less common in toolchains; needs extra implementation care |
| Balanced state space | Good conditioning for MIMO controllers and observers | More multiplications |

**Delta operator.** Defining $\delta=(z-1)/T$ gives a representation whose coefficients converge to the continuous-time ones as $T\to0$, which avoids the bunching of $z$-plane coefficients near $\pm1$. This is an established technique for fast-sampled loops with fixed-point hardware.

**Incremental (velocity) PID form.** Computing $\Delta u_k$ and accumulating it improves resilience to integrator windup and bumpless transfer, and can also reduce the dynamic range needed in the integral state.

### Scaling and Overflow Management in Fixed-Point

#### Scaling Procedure

Scaling maps physical engineering units onto integer words. A systematic procedure:

1. **Determine the range of each signal** (physical limits, saturation levels, simulation bounds across the operating envelope).
2. **Assign each signal a scale factor** $S_x$ such that $x_{\text{fixed}}=\mathrm{round}(x_{\text{phys}}\cdot S_x)$.
3. **Choose a Q format** for each variable (it need not be identical across variables) leaving headroom for transients.
4. **Derive the format of each product and sum.** Multiplying Q$m_1.n_1$ by Q$m_2.n_2$ gives Q$(m_1+m_2).(n_1+n_2)$ (with the usual extra sign bit). Adding two numbers requires aligned binary points, and the sum can grow by one bit.
5. **Pick accumulator width.** A $N\times N$ multiply gives a $2N$-bit product, and accumulating $L$ products needs about $\log_2 L$ extra guard bits to avoid overflow.
6. **Shift back (renormalize)** when storing results, choosing rounding rather than truncation where possible.

**Scaling norms.** Rigorous scaling uses norms of the transfer function from the input to each internal node $H_i(z)$:

- **$L_1$ scaling** (guarantees no overflow for any bounded input): $\|h_i\|_1=\sum_k|h_i[k]|\le 1$
- **$L_2$ scaling** (no overflow for energy-bounded or band-limited inputs, typically less conservative): $\|H_i\|_2\le1$
- **$L_\infty$ scaling** (no overflow for sinusoidal inputs): $\|H_i\|_\infty\le1$

$L_1$ scaling is safe but wastes dynamic range and degrades SNR, so the common practice is to choose a scaling between $L_2$ and $L_1$ based on the actual input signal class, then confirm with extensive simulation.

#### Overflow Behavior

| Overflow strategy | Result | Consequence |
| --- | --- | --- |
| Two's-complement wrap-around | Value wraps from large positive to large negative | Large error pulses; can drive limit cycles ("overflow oscillations") |
| Saturation | Value clamps to max or min | Bounded error; usually preferred for control outputs and states |
| Wrap-around in intermediate sums of a final-safe sum | Correct final result if the true result fits | Property of modular arithmetic; useful but fragile |

Saturating arithmetic is available in hardware on many DSP instruction sets (for example saturating add or multiply-accumulate instructions); availability and exact semantics vary by architecture.

**Example**

*Q15 multiply with rounding and saturation (C):*

```c
#include <stdint.h>

typedef int16_t q15_t;
typedef int32_t q31_t;

static inline q15_t sat16(int32_t x)
{
    if (x >  32767) return  32767;
    if (x < -32768) return -32768;
    return (q15_t)x;
}

/* Q15 x Q15 -> Q15 with round-to-nearest and saturation */
static inline q15_t q15_mul(q15_t a, q15_t b)
{
    int32_t p = (int32_t)a * (int32_t)b;   /* Q30 */
    p += (1 \<\< 14);                        /* rounding offset */
    return sat16(p \>\> 15);                 /* back to Q15; saturates for (-1)*(-1) */
}

/* Q15 add with saturation */
static inline q15_t q15_add(q15_t a, q15_t b)
{
    return sat16((int32_t)a + (int32_t)b);
}
```

The case $(-1)\times(-1)=+1$ is not representable in Q15, so the saturation in `q15_mul` is essential rather than optional.

### Limit Cycles and Nonlinear Quantization Effects

Quantizers and overflow nonlinearities make the digital controller a nonlinear system, which can sustain oscillations even with zero input.

- **Granular (round-off) limit cycles:** small-amplitude oscillations caused by rounding in the feedback path. In a second-order section with poles near the unit circle, the amplitude of the limit cycle is bounded by a function of the quantization step and the distance of the poles from the circle. A commonly cited bound for a second-order section with rounding after the multiplication is:

$$|y|_{\max}\lesssim\frac{q/2}{1-|a_2|}\quad\text{(order of magnitude, structure-dependent)}$$

Treat this as a rough bound [Inference]; the exact expression depends on the realization and rounding point.

- **Overflow limit cycles:** large-amplitude oscillations produced by wrap-around. These are eliminated by saturation arithmetic combined with appropriate scaling, under conditions that hold for some structures (for example normal-form or state-space structures with suitable properties).
- **Integrator dead bands and stalling:** when the increment $K_iTe_k$ is smaller than the least significant bit of the integrator state, the integrator stops accumulating, causing steady-state error. Mitigations include wider accumulators (for example 32 or 48 bits for the integral state), error feedback (noise shaping), and dithering.
- **Quantization-induced steady-state error:** the limit of resolution in the measured output sets a floor on achievable regulation accuracy, so the control resolution $q_u$ and the plant DC gain determine the smallest effective setpoint step.

**Mitigations:**

1. Use higher-precision accumulators than the data path (for example a 32-bit integrator with 16-bit multiplicands).
2. Apply error feedback (noise-shaping) loops so that rounding error is shaped away from sensitive frequencies.
3. Use rounding rather than truncation to remove the DC bias.
4. Add small dither where limit cycles are objectionable, trading a slight noise increase for linearization.
5. Verify with long-duration simulations and zero-input / small-input tests.

### Fixed-Point Controller Implementation

#### Worked Example: Fixed-Point PI Controller

Consider a velocity-loop PI controller sampled at $T=1$ ms:

$$u_k=K_pe_k+I_k,\qquad I_{k+1}=I_k+K_iT\,e_k$$

with $K_p=0.8$, $K_i=40\ \text{s}^{-1}$ (per unit), error range $\pm1.0$ pu (per unit), and output saturation $\pm1.0$ pu.

Per-unit normalization: velocity is divided by the maximum speed so that $e\in[-1,1)$, making Q15 a natural choice for signals.

- $K_p=0.8\rightarrow$ Q15 value $\mathrm{round}(0.8\cdot32768)=26214$.
- $K_iT=40\cdot0.001=0.04\rightarrow$ Q15 value $\mathrm{round}(0.04\cdot32768)=1311$ (quantized value $1311/32768=0.040008$, a relative coefficient error of $0.02\%$).
- The integral state is held in a **Q31 accumulator** (or Q1.30) to prevent stalling: the smallest nonzero increment at $e=2^{-15}$ is $0.04\cdot2^{-15}\approx1.2\times10^{-6}$, below the Q15 resolution $3.05\times10^{-5}$, so a Q15 integrator would not accumulate small errors, but Q31 resolution ($4.66\times10^{-10}$) would.

```c
typedef struct {
    q15_t kp;        /* Q15 */
    q15_t ki_t;      /* Q15, = Ki*T */
    q31_t integ;     /* Q31 accumulator */
} pi_ctrl_t;

static inline q31_t sat32(int64_t x)
{
    if (x >  INT32_MAX) return INT32_MAX;
    if (x < INT32_MIN)  return INT32_MIN;
    return (q31_t)x;
}

q15_t pi_step(pi_ctrl_t *c, q15_t err)
{
    /* Proportional term: Q15 * Q15 -> Q30, shift to Q31 */
    int64_t p_term = ((int64_t)c->kp * err) << 1;                 /* Q31 */

    /* Candidate integral update: Q15 * Q15 -> Q30, shift to Q31 */
    int64_t i_inc  = ((int64_t)c->ki_t * err) << 1;               /* Q31 */
    q31_t   i_next = sat32((int64_t)c->integ + i_inc);

    /* Output: sum in Q31 with saturation, then round to Q15 */
    q31_t   u31 = sat32(p_term + (int64_t)c->integ);
    q15_t   u15 = sat16((u31 + (1 \<\< 15)) \>\> 16);

    /* Conditional integration (anti-windup): update only if not saturated
       or if the error drives the output back toward the linear region */
    int saturated = (u15 == 32767) || (u15 == -32768);
    int pushes_further = ((u15 > 0) && (err > 0)) || ((u15 < 0) && (err < 0));
    if (!(saturated && pushes_further)) {
        c->integ = i_next;
    }
    return u15;
}
```

Overflow-safe operation relies on 64-bit intermediate arithmetic, which is available on many 32-bit cores through multiply-accumulate-long instructions or compiler-supported `int64_t`. On 16-bit MCUs without a wide accumulator, this must be restructured; performance is hardware-dependent.

#### Worked Example: Coefficient Quantization of a Second-Order Section

Quantize an SOS with $a_1=-1.9775,\ a_2=0.9801$ to Q2.13 (16-bit, resolution $2^{-13}\approx1.22\times10^{-4}$):

```python
import numpy as np

def quantize(x, frac_bits):
    q = 2.0 ** (-frac_bits)
    return np.round(x / q) * q

a_ideal = np.array([1.0, -1.9775, 0.9801])
a_q = a_ideal.copy()
a_q[1:] = quantize(a_ideal[1:], 13)

p_ideal = np.roots(a_ideal)
p_q = np.roots(a_q)

print("ideal poles:", p_ideal, "|z| =", np.abs(p_ideal))
print("quant poles:", p_q,     "|z| =", np.abs(p_q))
print("max radius shift:", np.max(np.abs(np.abs(p_q) - np.abs(p_ideal))))
```

Running this on any NumPy installation prints the ideal and quantized pole locations and their radius shift; use the same script with fewer fractional bits (for example 10) to observe how quickly the lightly damped pole moves toward, or across, the unit circle.

### Floating-Point Implementation Considerations

#### Single Versus Double Precision

- Many MCUs (for example Arm Cortex-M4F/M7 class) include a **single-precision FPU only**. Using `double` there triggers slow software emulation, so keep literals suffixed (`0.8f`) and avoid implicit promotion to `double` (common sources are math library calls such as `sin()` versus `sinf()` and unsuffixed constants). Behavior and cycle counts vary by core and toolchain.
- Single precision gives about 7 decimal digits. This is ample for most proportional and lead-lag computations, but it is **insufficient** for integrators and long-horizon accumulators that must resolve small increments over many samples, and for fast-sampled loops with poles very near $z=1$.

**Example**

*Integrator absorption in single precision.* Suppose the integrator state reaches $x=1000$ and the per-sample increment is $10^{-5}$. The spacing of floats near 1000 is $2^{-14}\approx6.1\times10^{-5}$ (since $1000\in[512,1024)$ with exponent 9 and ulp $2^{9-23}=2^{-14}$). The increment is less than half an ulp ($3.05\times10^{-5}$), so `x += 1e-5f` leaves `x` unchanged indefinitely.

```c
#include <stdio.h>

int main(void)
{
    float x = 1000.0f;
    for (int i = 0; i < 1000000; ++i) {
        x += 1.0e-5f;
    }
    printf("%.6f\n", x);   /* prints 1000.000000: all increments were absorbed */
    return 0;
}
```

Mitigations: store the integrator in double precision (or Kahan compensated summation), re-center the integrator state around an operating point, use the incremental (velocity) form with a bounded accumulator, or work in per-unit variables so magnitudes stay near order 1.

**Kahan compensated summation:**

```c
typedef struct { float sum; float c; } kahan_t;

static inline void kahan_add(kahan_t *k, float x)
{
    float y = x - k->c;
    float t = k->sum + y;
    k->c = (t - k->sum) - y;
    k->sum = t;
}
```

Compiler options that enable aggressive floating-point reassociation (for example `-ffast-math` in GCC and Clang) can optimize away the compensation term, so Kahan summation must be compiled without such options.

#### Determinism and Reproducibility

- Results can differ across compilers, optimization levels, FPU versions, and use of **fused multiply-add (FMA)** instructions, because FMA rounds once rather than twice.
- For safety-relevant loops, fix the compiler version and flags, avoid fast-math, and test with bit-exact regression vectors on target hardware.
- Control the **rounding mode** and **flush-to-zero** behavior explicitly where the platform allows it.
- Standards such as MISRA C and certification regimes (for example IEC 61508 and ISO 26262 contexts) place constraints on floating-point use and require justification; the details depend on the applicable standard and safety integrity level.

### Choosing Between Fixed-Point and Floating-Point

```mermaid
flowchart TD
    A["Select arithmetic for controller"] --> B{"Hardware FPU available?"}
    B -->|"No, and cost or power limited"| C["Fixed-point"]
    B -->|"Yes"| D{"Loop rate very high or tight latency?"}
    D -->|"Yes: current loop, FPGA datapath"| E{"Dynamic range manageable with scaling?"}
    E -->|"Yes"| C
    E -->|"No"| F["Floating-point or block floating-point"]
    D -->|"No"| G{"Poles near z = 1 or long accumulators?"}
    G -->|"Yes"| H["Single precision plus double or compensated accumulator"]
    G -->|"No"| I["Single-precision floating-point"]
    C --> J["Scale, saturate, verify limit cycles"]
    F --> K["Verify NaN, Inf, determinism"]
    H --> K
    I --> K
```

| Scenario | Typical choice |
| --- | --- |
| Low-cost MCU without FPU, simple PID or current loop | Fixed-point (Q15 / Q31) |
| FPGA / ASIC controller datapath | Custom fixed-point word lengths per signal |
| Mid-range MCU with single-precision FPU, moderate-rate loops | Single-precision float |
| Observers, Kalman filters, MPC, large matrix operations | Single or double float; fixed-point only with careful analysis |
| Safety-critical loop requiring bit-exact reproducibility | Fixed-point or strictly controlled float |
| Edge or PLC-class controllers running higher-level logic | Float (double where numerics demand) |
| Rapid prototyping, then production port | Prototype in float, convert to fixed-point after range and sensitivity analysis |

### Verification and Validation Workflow

1. **Floating-point reference model:** simulate the controller and plant in double precision to establish the target behavior.
2. **Range analysis:** record min and max of every signal across the operating envelope, including faults and startup transients. Tools may use simulation-based or analytical interval and norm-based methods.
3. **Word-length assignment:** choose Q formats per signal to satisfy range plus precision targets.
4. **Bit-accurate simulation:** emulate quantization, rounding, and saturation exactly as the target will behave (for example with fixed-point toolboxes, or with a software model of the C integer operations).
5. **Compare against the reference:** quantify output deviation, closed-loop step response change, stability margin change, and noise floor.
6. **Stress tests:** zero-input limit-cycle test, large-step overflow test, saturation recovery, worst-case coefficient perturbation, and Monte Carlo over coefficient rounding.
7. **Processor-in-the-loop (PIL) and hardware-in-the-loop (HIL):** run the generated code on target hardware with the plant simulated, checking execution time (worst case), jitter, and numerical equivalence.
8. **Regression testing:** store golden input and output vectors, and re-run on every compiler or library change.

**Metrics to track:**

- Maximum absolute and RMS deviation from the reference output
- Signal-to-quantization-noise ratio at the control output
- Closed-loop pole displacement and phase-margin change
- Peak accumulator usage (headroom in bits)
- Worst-case execution time and cycle count per control step

### Interaction with Sampling Rate and Delay

Word length and sampling period are coupled design variables:

- As $T$ decreases, discrete poles move toward $z=1$ ($z=e^{sT}\approx1+sT$), so coefficients such as $1-aT$ require resolution finer than $aT$. A rough guideline is that coefficient resolution $q$ should be much smaller than the smallest pole-distance-from-1 to preserve dynamics, i.e. $q\ll\min_i|1-z_i|\approx\min_i|s_i|T$ [Inference].
- Higher rates also demand more compute per second, so the arithmetic choice affects the **computation delay** that enters the loop's phase budget. A faster implementation (for example fixed-point on a core without an FPU) reduces latency, but only if the lost precision does not degrade performance.
- The delta operator and incremental forms are the usual remedies when fast sampling would otherwise force wider words.

### Performance Optimization

- Use hardware multiply-accumulate (MAC) units, SIMD instructions (for example dual 16-bit MACs), and circular-buffer addressing where available on DSP-class cores.
- Keep coefficients and state in fast memory (tightly coupled memory or cache-locked regions) to bound the execution time.
- Unroll fixed-size filters and use compile-time constants; avoid division in the control loop (precompute reciprocals) because division is slow and its cost can be data-dependent on some cores.
- Prefer table lookup or low-order polynomial approximation over transcendental functions in the real-time path, and quantify approximation error.
- On FPGAs, size each datapath word individually (bit-width optimization) and pipeline multipliers, remembering that pipelining adds latency that belongs in the delay budget.
- Mixed precision: use narrow multiplicands with wide accumulators to cut multiplier cost while protecting accuracy.

### Common Pitfalls

- Designing in continuous time, discretizing in double precision, and assuming the embedded implementation behaves identically.
- Using direct-form realization for a high-order, clustered-pole controller in fixed-point.
- Using wrap-around arithmetic on controller outputs or states and relying on luck to avoid overflow.
- Truncating instead of rounding, producing a DC bias that accumulates in integrators.
- Implementing integrators in the same narrow word length as proportional paths, causing stalling at small errors.
- Silent promotion of `float` to `double` (or integer promotion surprises in C) that either slows execution or changes arithmetic behavior.
- Negating or taking the absolute value of the most negative fixed-point number.
- Not handling NaN/Inf propagation in floating-point controllers, so a single bad sensor reading latches the controller state.
- Enabling fast-math optimizations that invalidate error-compensation algorithms or break reproducibility.
- Testing only with typical signals and not with extremes, startup transients, and fault conditions.
- Ignoring that quantization of the ADC and DAC sets a floor on regulation precision regardless of internal arithmetic.

### Summary

| Topic | Fixed-point | Floating-point |
| --- | --- | --- |
| Error character | Uniform absolute quantization error $q^2/12$ | Relative error $\le u$ per operation |
| Main hazards | Overflow, scaling errors, limit cycles, integrator stalling | Absorption, cancellation, NaN/Inf, non-determinism across builds |
| Key design tools | Q formats, $L_p$ scaling, saturation, SOS or delta structures | Precision selection, compensated summation, per-unit normalization |
| Verification | Bit-accurate simulation, overflow and limit-cycle tests | Reference comparison, FMA / compiler reproducibility checks |

**Conclusion**

Fixed-point and floating-point implementation determine whether a controller that is stable on paper remains stable, accurate, and deterministic on real hardware. Fixed-point arithmetic provides efficiency and bit-exact behavior at the cost of explicit scaling, overflow control, and limit-cycle analysis. Floating-point arithmetic provides dynamic range and design convenience, but still requires care with precision, accumulators, special values, and compiler behavior. Robust practice combines a well-conditioned realization structure (cascaded second-order sections, delta or incremental forms), wide accumulators for integrators, saturation, and a verification workflow that moves from a double-precision reference through bit-accurate simulation to hardware-in-the-loop testing.

**Related Topics**

- Finite word-length effects in state-space controllers and observers
- Digital filter structures and noise-shaping (error feedback) techniques
- Delta operator control design for fast sampling
- Anti-windup design for saturating digital controllers
- Automatic code generation and fixed-point conversion tools for embedded controllers
- Floating-point error analysis and compensated algorithms
- FPGA-based controller design and custom word-length optimization
- Safety standards and numerical certification (MISRA C, IEC 61508, ISO 26262)
- Worst-case execution time analysis for control loops
- Block floating-point and posit-style number systems for embedded control