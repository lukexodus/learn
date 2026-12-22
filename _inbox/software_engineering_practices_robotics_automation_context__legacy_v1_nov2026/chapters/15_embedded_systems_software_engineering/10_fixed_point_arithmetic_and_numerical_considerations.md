## Fixed Point Arithmetic and Numerical Considerations


### Purpose and Scope

**Fixed-point arithmetic** represents real numbers as integers with an implied, constant scaling factor. Instead of storing $3.25$ as a floating-point value, a system stores the integer $52$ and remembers that every value is multiplied by $2^{-4}$. All arithmetic then runs on the integer ALU.

In robotics and automation, fixed-point matters because:

- Many control-loop MCUs (Cortex-M0/M0+/M3, low-cost DSPs, motor-control ASICs, FPGAs) have **no floating-point unit**. Software floating point on such parts can cost tens to hundreds of cycles per operation, [Inference] depending on the library and core.
- Current-loop, commutation, and encoder-processing code often runs at 10–100 kHz with hard deadlines; **deterministic, constant-time arithmetic** simplifies worst-case execution time (WCET) analysis.
- Fixed-point results are **bit-exact and reproducible** across compilers and runs, which helps with testing, hardware-in-the-loop comparison, and certification evidence.
- Sensors and actuators are already integers: ADC counts, encoder ticks, PWM compare values, DAC codes.

Fixed-point also carries real costs: the engineer manages range, precision, overflow, and scaling by hand. This reference covers the number formats, arithmetic rules, error analysis, and the design patterns used in embedded control code.

**Key Points**

- Fixed-point trades **dynamic range** for **speed, determinism, and hardware simplicity**.
- Every fixed-point variable has a **format** (word length, fractional bits, signedness). Every operation changes the format of its result; the programmer must track it.
- The dominant failure modes are **overflow**, **truncation bias**, **loss of precision in intermediate results**, and **limit cycles / integrator windup in feedback loops**.
- Behavior described here depends on the compiler, target ISA, and word size. Validate on your target with tests.

---

### Number Representation

#### Q-format notation

A **Qm.n** number (ARM style) uses $m$ integer bits and $n$ fractional bits, plus a sign bit for signed types. The common embedded notation used here is **Qm.n with total width $W = 1 + m + n$ for signed** values (some vendors omit the sign bit from $m$; state your convention explicitly in code comments).

The real value represented by a stored integer $X$ is:

$$x = X \cdot 2^{-n}$$

| Format (signed, 16-bit total) | Range | Resolution (LSB) | Typical use |
| --- | --- | --- | --- |
| Q0.15 (often called Q15) | $[-1,\ 1-2^{-15}]$ | $2^{-15} \approx 3.05\times10^{-5}$ | Normalized signals, filter coefficients, duty cycles |
| Q3.12 | $[-8,\ 8-2^{-12}]$ | $2^{-12} \approx 2.44\times10^{-4}$ | Per-unit currents, small gains |
| Q7.8 | $[-128,\ 128-2^{-8}]$ | $2^{-8} = 0.0039$ | Temperatures, coarse velocities |
| Q15.0 | $[-32768,\ 32767]$ | $1$ | Plain integers |

| Format (signed, 32-bit total) | Range | Resolution |
| --- | --- | --- |
| Q0.31 (Q31) | $[-1,\ 1-2^{-31}]$ | $4.66\times10^{-10}$ |
| Q15.16 | $[-32768,\ 32768-2^{-16}]$ | $1.53\times10^{-5}$ |
| Q7.24 | $[-128,\ 128-2^{-24}]$ | $5.96\times10^{-8}$ |

For a signed two's-complement word with $n$ fractional bits and $W$ total bits:

$$x_{min} = -2^{W-1-n}, \qquad x_{max} = 2^{W-1-n} - 2^{-n}, \qquad \Delta = 2^{-n}$$

#### Signed vs. unsigned and asymmetry

Two's complement is asymmetric: the most negative value $-1.0$ in Q15 (`0x8000`) has **no positive counterpart**. Negating or taking the absolute value of it overflows back to itself. Saturating negate/abs operations exist for this reason.

#### Choosing a format

The design procedure:

1. Determine the **physical range** of the variable (for example, phase current $\pm 20\ \mathrm{A}$).
2. Choose a **scale** (for example, full scale $= 32\ \mathrm{A}$, so $1.0 \leftrightarrow 32\ \mathrm{A}$ in Q15) with headroom above the expected peak.
3. Compute resolution: $\Delta = 32/2^{15} \approx 0.98\ \mathrm{mA}$. Check it against sensor noise and control requirements.
4. Confirm that intermediate results (sums, products, integrator states) fit, or plan wider accumulators.

Prefer **per-unit (p.u.) normalization** in motor control: all currents, voltages, and speeds are expressed as fractions of chosen base values so that formulas become scale-free and gains are dimensionless.

```mermaid
flowchart TD
    A["Identify variable and physical range"] --> B["Choose base value and headroom"]
    B --> C["Select word length W and fractional bits n"]
    C --> D{"Resolution adequate for noise and control accuracy?"}
    D -->|no| E["Increase W or reduce range (rescale)"]
    E --> C
    D -->|yes| F{"Intermediates and accumulators fit?"}
    F -->|no| G["Widen accumulators or add guard bits"]
    G --> F
    F -->|yes| H["Document format in code and unit tests"]
```

---

### Core Arithmetic Rules

Let $A$ be a Q$m_a$.$n_a$ integer and $B$ be a Q$m_b$.$n_b$ integer.

#### Conversion

```c
#include <stdint.h>
#include <math.h>

/* Convert float to Qn (round to nearest, saturating). Host-side or init-time use. */
static inline int32_t float_to_q(float x, int n, int32_t lo, int32_t hi)
{
    float scaled = x * (float)(1u << n);
    int32_t v = (int32_t)lrintf(scaled);
    if (v < lo) v = lo;
    if (v > hi) v = hi;
    return v;
}

#define Q15(x)  ((int16_t)((x) >= 0.999969482 ? 32767 : ((x) <= -1.0 ? -32768 : \
                 (int16_t)((x) * 32768.0 + ((x) >= 0 ? 0.5 : -0.5)))))
```

The `Q15()` macro is intended for compile-time constants with literal arguments; it rounds to nearest and saturates.

#### Addition and subtraction

Operands must share the same **binary point**. If $n_a \ne n_b$, shift the operand with fewer fractional bits left (or the other right, losing precision) before adding.

$$C = A + B \quad (n_a = n_b = n) \;\Rightarrow\; c = C \cdot 2^{-n}$$

The sum of two $W$-bit values needs $W+1$ bits. In a 16-bit type, this can overflow silently (wrap-around) unless a wider accumulator or saturation is used.

```c
static inline int16_t q15_add_sat(int16_t a, int16_t b)
{
    int32_t s = (int32_t)a + (int32_t)b;
    if (s >  32767) return  32767;
    if (s < -32768) return -32768;
    return (int16_t)s;
}
```

#### Multiplication

The product of Q$m_a$.$n_a$ and Q$m_b$.$n_b$ has $n_a + n_b$ fractional bits and needs roughly $W_a + W_b$ bits:

$$C = A \cdot B, \qquad c = C \cdot 2^{-(n_a + n_b)}$$

To return to a target format with $n_c$ fractional bits, shift right by $n_a + n_b - n_c$:

$$C_{out} = \frac{A \cdot B}{2^{\,n_a + n_b - n_c}}$$

```c
/* Q15 * Q15 -> Q15, with rounding and saturation. */
static inline int16_t q15_mul(int16_t a, int16_t b)
{
    int32_t p = (int32_t)a * (int32_t)b;     /* Q30 */
    p += (1 \<\< 14);                          /* round to nearest (half up) */
    p \>\>= 15;                                /* back to Q15 */
    if (p > 32767) p = 32767;                /* only (-1.0)*(-1.0) can overflow */
    return (int16_t)p;
}

/* Q15.16 * Q15.16 -> Q15.16 using a 64-bit intermediate. */
static inline int32_t q16_mul(int32_t a, int32_t b)
{
    int64_t p = (int64_t)a * (int64_t)b;     /* Q30.32 */
    p += (1LL \<\< 15);
    return (int32_t)(p \>\> 16);               /* no saturation shown; add if inputs can be large */
}
```

Note that right-shifting a negative signed integer is **implementation-defined in C** (it is an arithmetic shift on essentially all embedded compilers, but the standard does not guarantee it). Document the assumption or verify with a static assertion or a unit test.

#### Division

Division is the most expensive and error-prone operation. To compute $c = a / b$ with the result in Q$n$, **pre-scale the numerator**:

$$C = \frac{A \cdot 2^{n}}{B}$$

```c
static inline int32_t q16_div(int32_t a, int32_t b)   /* Q15.16 / Q15.16 -> Q15.16 */
{
    int64_t num = ((int64_t)a) \<\< 16;
    return (int32_t)(num / b);      /* guard b == 0 in real code */
}
```

Design guidance: avoid runtime division in fast loops. Multiply by a precomputed reciprocal, use a lookup table, or use Newton–Raphson iteration on a reciprocal estimate.

#### Shifts and scaling by powers of two

Multiplication or division by $2^k$ is a shift, and it is exact for left shifts (barring overflow). Choose scale factors that are powers of two wherever possible; this is the entire reason Q-formats exist.

---

### Rounding, Truncation, and Bias

Discarding low bits requires a policy. The error introduced by one quantization step of size $\Delta$:

| Method | Implementation (dropping $k$ bits) | Error range | Mean error (uniform input) |
| --- | --- | --- | --- |
| Truncation (floor) | `x \>\> k` | $(-\Delta, 0]$ | $-\Delta/2$ (**biased**) |
| Round half up | `(x + (1 \<\< (k-1))) \>\> k` | $[-\Delta/2, \Delta/2)$ | Approximately $0$ (tiny bias for exact ties) |
| Round half to even (convergent) | Round, then fix ties toward even | $[-\Delta/2, \Delta/2]$ | $0$ (unbiased) |
| Stochastic / dithered | Add random offset before truncation | Random | $0$ |

**Why bias matters:** floor truncation subtracts on average half an LSB from every product. In an IIR filter or an integrator, this becomes a **DC offset** or a slow drift. In a PI controller's integral term, a consistent one-sided error acts like a persistent disturbance. Use rounding on products, especially inside recursive structures.

```c
/* Round-half-to-even when dropping k bits (k >= 1). */
static inline int32_t round_shift_even(int32_t x, unsigned k)
{
    int32_t q    = x >> k;                        /* floor */
    int32_t rem  = x - (q << k);                  /* in [0, 2^k) */
    int32_t half = 1 << (k - 1);
    if (rem > half || (rem == half && (q & 1))) q += 1;
    return q;
}
```

#### Quantization noise model

Under the standard assumption that rounding error is uniformly distributed, white, and uncorrelated with the signal, a rounding step of size $\Delta$ adds noise with variance:

$$\sigma_q^2 = \frac{\Delta^2}{12}$$

For an ideal $B$-bit converter or fixed-point signal spanning full scale $\pm 1$ with $\Delta = 2^{-(B-1)}$, the signal-to-quantization-noise ratio for a full-scale sine is approximately:

$$\mathrm{SQNR} \approx 6.02\,B + 1.76\ \mathrm{dB}$$

[Inference] This model is a good approximation for busy, large-amplitude signals and a poor one for small signals, DC inputs, or limit-cycling recursive filters, where the error becomes correlated with the signal.

---

### Overflow: Detection and Management

Overflow in two's-complement arithmetic **wraps around**: a large positive sum becomes a large negative value. In a control loop this converts a small excess into a full-scale reversal, which can be catastrophic for an actuator.

Note that **signed integer overflow is undefined behavior in C**. The compiler may assume it never happens and optimize accordingly. Unsigned overflow is defined (modular). Use wider types, saturating intrinsics, or explicit checks rather than relying on wrap-around of signed types.

#### Strategies

| Strategy | Description | Cost | When to use |
| --- | --- | --- | --- |
| **Scaling / headroom** | Choose formats so overflow cannot occur by analysis | None at runtime | Preferred where bounds are provable |
| **Guard bits / wide accumulator** | Accumulate in 32 or 64 bits, narrow at the end | Register width | Dot products, FIR filters, integrators |
| **Saturation** | Clamp to min/max instead of wrapping | 1–3 instructions, or free with hardware saturating ops | Actuator commands, filter outputs |
| **Detection and fault** | Check and trap or flag | Branches | Safety-relevant paths |
| **Modular arithmetic by design** | Intentionally rely on wrap (unsigned) | None | Angle representation, timers, encoder counters |

#### Saturation

Hardware support: ARM Cortex-M3/M4/M7 provide `SSAT`/`USAT` (saturate to a bit width), and DSP-capable cores add `QADD`, `QSUB`, `QADD16`, `SMLAD`, and related saturating or dual-MAC instructions. Availability depends on the exact core; check the architecture reference manual.

```c
static inline int32_t sat32_from_i64(int64_t x)
{
    if (x > INT32_MAX) return INT32_MAX;
    if (x < INT32_MIN) return INT32_MIN;
    return (int32_t)x;
}

static inline int32_t clamp_i32(int32_t x, int32_t lo, int32_t hi)
{
    return x < lo ? lo : (x > hi ? hi : x);
}
```

#### Modular arithmetic for angles

Represent an angle in $[0, 2\pi)$ as an unsigned 16-bit or 32-bit integer where the full range maps to one revolution ("binary angular measurement", BAM). Overflow then implements wrap-around at $2\pi$ for free.

$$\theta_{rad} = \frac{2\pi}{2^{32}} \cdot \Theta_{u32}$$

The difference of two angles computed in unsigned arithmetic and reinterpreted as signed yields the **shortest signed angular error** automatically:

```c
static inline int32_t angle_error(uint32_t target, uint32_t measured)
{
    return (int32_t)(target - measured);   /* modular subtraction; result in [-pi, pi) scaled */
}
```

The cast of an out-of-range unsigned value to `int32_t` is implementation-defined in C (not undefined), and is a modular reinterpretation on all mainstream embedded compilers. Confirm on your toolchain.

---

### Multiply-Accumulate, Accumulators, and Guard Bits

Dot products (FIR filters, matrix-vector products, Clarke/Park transforms) sum many products. Accumulate at **full product width**, then round and narrow once. This reduces rounding error from $N$ roundings to one.

For $N$ products of Q15 $\times$ Q15 (each Q30, magnitude $\le 2^{30}$), the accumulator needs $\lceil \log_2 N \rceil$ **guard bits** above a 32-bit product:

$$W_{acc} \ge 2W_{in} + \lceil \log_2 N \rceil$$

DSP cores provide 40-bit accumulators (8 guard bits) for this reason; on Cortex-M, use `int64_t` accumulators (or the `SMLAL` family).

```c
/* FIR filter: Q15 coefficients and samples, 64-bit accumulate, single rounding. */
int16_t fir_q15(const int16_t *coef, const int16_t *hist, unsigned taps)
{
    int64_t acc = 0;
    for (unsigned i = 0; i < taps; i++) {
        acc += (int32_t)coef[i] * (int32_t)hist[i];   /* Q30 products */
    }
    acc += (1 \<\< 14);                                  /* round */
    acc \>\>= 15;                                        /* back to Q15 */
    if (acc >  32767) acc =  32767;
    if (acc < -32768) acc = -32768;
    return (int16_t)acc;
}
```

---

### Precision and Error Analysis

#### Error sources

1. **Input quantization:** ADC resolution, encoder counts.
2. **Coefficient quantization:** rounding the designed gains to $n$ fractional bits.
3. **Arithmetic rounding:** truncation or rounding after each multiply.
4. **Overflow effects:** wrap or saturation.
5. **Algorithmic approximation:** table interpolation, polynomial approximation of sin, sqrt, atan2.

#### Coefficient quantization in filters

Rounding filter coefficients moves poles and zeros. High-order **direct-form IIR** filters are especially sensitive: pole locations depend strongly on small coefficient changes, particularly for poles near the unit circle (low cutoff relative to sampling rate).

Mitigations:

- Implement high-order filters as **cascaded second-order sections (biquads)**.
- Use higher precision for coefficients than for signals (for example Q1.30 coefficients with Q15 data).
- Prefer structures with lower coefficient sensitivity for low-frequency filters (for example state-variable or lattice forms), or use error-feedback ("noise shaping") on the quantizer.
- Verify the quantized filter's frequency response and stability with a simulation, not only the ideal design.

#### Worked example: a 1-pole low-pass filter

The discrete filter $y[k] = y[k-1] + \alpha\,(x[k] - y[k-1])$ with small $\alpha$ (for example $\alpha = 2^{-8}$) exposes the classic fixed-point trap: when $|x - y| \cdot \alpha < 1\ \mathrm{LSB}$, the truncated update becomes $0$ and the output **stalls short of the input**.

The stall band width (dead zone) with floor-shift truncation is about $2^{s} - 1$ LSBs where $\alpha = 2^{-s}$. With $\alpha = 2^{-8}$ on a 16-bit output, the output can sit up to 255 LSBs from the input.

Fix: keep the **state in higher precision** than the output.

```c
/* Low-pass with shift-based alpha = 2^-SHIFT. State held with SHIFT extra fractional bits. */
#define LPF_SHIFT 8

typedef struct { int32_t state; } lpf_t;    /* state = y << LPF_SHIFT (Q15 with 8 extra frac bits) */

static inline int16_t lpf_update(lpf_t *f, int16_t x)
{
    int32_t x_ext = (int32_t)x << LPF_SHIFT;
    f->state += (x_ext - f->state) >> LPF_SHIFT;    /* arithmetic shift assumed */
    return (int16_t)(f->state >> LPF_SHIFT);
}
```

Because the state carries $8$ extra fractional bits, updates smaller than one output LSB accumulate rather than vanish. A small residual dead zone still exists at the extended-state resolution, but it is far below the output LSB. [Inference] For inputs near full scale, verify that `x_ext - f->state` does not overflow 32 bits; with 16-bit `x` and 8 extra bits the difference fits in 25 bits, which is safe.

#### Limit cycles

Recursive fixed-point filters and controllers can exhibit **limit cycles**: sustained oscillations caused by rounding or overflow nonlinearities, even when the ideal linear system is stable and the input is zero or constant.

- **Granular (rounding) limit cycles:** small-amplitude oscillations of a few LSBs. Reduced by more fractional bits in the state, by magnitude truncation (rounding toward zero) in the feedback path, or by dithering.
- **Overflow limit cycles:** large-amplitude oscillations from wrap-around. Eliminated by **saturation arithmetic** (with a suitable filter structure) or by scaling that prevents overflow.

In control terms, quantization in the loop introduces a dead band and can cause "hunting" around a setpoint. Encoder resolution, PWM resolution, and controller arithmetic resolution should be **balanced**; excess precision in one stage does not help if another stage is coarser.

---

### Fixed-Point PI Controller

A discrete PI controller with anti-windup is a standard robotics building block (current loops, velocity loops).

$$u[k] = K_p\,e[k] + I[k], \qquad I[k] = I[k-1] + K_i T_s\,e[k]$$

Design decisions in fixed point:

- Fold $T_s$ into the integral gain: use $K_{ii} = K_i T_s$ as one precomputed constant.
- Hold the integrator with **extra fractional bits** so small errors accumulate.
- **Clamp** the integrator (anti-windup) and the output to actuator limits.
- Use per-unit signals so gains are dimensionless and formats are uniform.

```c
#include <stdint.h>

typedef struct {
    int32_t kp_q;        /* Kp in Q4.12 (range about +/-8) */
    int32_t ki_q;        /* Ki*Ts in Q0.15 gain, applied to Q15 error, summed into Q15.16 integrator */
    int64_t integ;       /* integrator in Q15 with 16 extra fractional bits (Q.31) */
    int32_t out_min;     /* Q15 */
    int32_t out_max;     /* Q15 */
} pi_q15_t;

/* e: error in Q15 (per unit). Returns output in Q15, saturated. */
int16_t pi_q15_update(pi_q15_t *c, int16_t e)
{
    /* Proportional: Q4.12 * Q15 -> Q27 -> shift by 12 -> Q15 */
    int64_t p = ((int64_t)c->kp_q * (int64_t)e) >> 12;

    /* Integral: Q15 gain * Q15 error = Q30; store with 16 extra bits relative to Q15 => shift by (30-31) = left 1 */
    int64_t di = ((int64_t)c->ki_q * (int64_t)e) << 1;
    int64_t integ_next = c->integ + di;

    /* Output before clamp (align integrator back to Q15 by >> 16). */
    int64_t u = p + (integ_next >> 16);

    /* Clamp output; apply conditional integration (anti-windup): only accept the
       integrator update if it does not push a saturated output further into saturation. */
    if (u > c->out_max) {
        u = c->out_max;
        if (di < 0) c->integ = integ_next;         /* allow unwinding */
    } else if (u < c->out_min) {
        u = c->out_min;
        if (di > 0) c->integ = integ_next;
    } else {
        c->integ = integ_next;
    }
    return (int16_t)u;
}
```

**Notes**

- The Q-format bookkeeping in the comments is the important discipline; recompute it whenever a gain format changes.
- Conditional integration is one anti-windup method; back-calculation and integrator clamping are alternatives with different transient behavior.
- `int64_t` arithmetic on a 32-bit MCU compiles to several instructions. If cycle budgets are tight, restrict the integrator to 32 bits with carefully chosen scaling. [Unverified] Cycle counts depend on the core and compiler; measure on target.

---

### Lookup Tables, Interpolation, and Function Approximation

Transcendental functions (sin, cos, atan2, sqrt) are needed for coordinate transforms, kinematics, and trajectory generation. Fixed-point implementations use tables, polynomial or rational approximations, or iterative algorithms.

#### Sine/cosine via table with linear interpolation

Use a BAM angle (unsigned 32-bit). The high bits index the table; the low bits interpolate.

```c
#include <stdint.h>

#define SIN_TABLE_BITS 8                      /* 256 entries over 2*pi */
#define SIN_TABLE_SIZE (1u \<\< SIN_TABLE_BITS)

extern const int16_t sin_table[SIN_TABLE_SIZE + 1];   /* Q15 samples, table[N] = table[0] for wrap */

int16_t sin_q15(uint32_t theta)               /* theta: 0..2^32 maps to 0..2*pi */
{
    uint32_t idx  = theta \>\> (32 - SIN_TABLE_BITS);
    uint32_t frac = (theta \<\< SIN_TABLE_BITS) \>\> 16;      /* 16-bit fraction between samples */
    int32_t  a = sin_table[idx];
    int32_t  b = sin_table[idx + 1];
    return (int16_t)(a + (((b - a) * (int32_t)frac) >> 16));
}
```

The interpolation error for a table with $N$ points over one period is bounded approximately by:

$$|\epsilon| \le \frac{1}{8}\left(\frac{2\pi}{N}\right)^2 \max|f''|$$

For $\sin$, $\max|f''| = 1$; with $N = 256$, the bound is about $7.5\times10^{-5}$, which is a little above one Q15 LSB ($3.05\times10^{-5}$). Increase table size or use quadratic interpolation to reach one-LSB accuracy. Storing only a quarter wave and using symmetry reduces table memory by 4x.

#### CORDIC

**CORDIC** (COordinate Rotation DIgital Computer) computes sin, cos, atan, and vector magnitude using only shifts, adds, and a small table of $\arctan(2^{-i})$ constants. It suits FPGAs and small MCUs without multipliers.

Iteration (rotation mode), for $i = 0, 1, \dots, N-1$:

$$x_{i+1} = x_i - d_i\, y_i\, 2^{-i}, \quad y_{i+1} = y_i + d_i\, x_i\, 2^{-i}, \quad z_{i+1} = z_i - d_i \arctan(2^{-i})$$

where $d_i = \mathrm{sign}(z_i)$. Each iteration adds roughly one bit of accuracy. The vector gets scaled by a constant gain $K \approx 1.6468$ (asymptotically), which is compensated by pre-scaling the start vector with $1/K \approx 0.6073$.

```c
#include <stdint.h>

#define CORDIC_ITERS 16
/* atan(2^-i) in BAM units where 2^32 = 2*pi */
static const uint32_t cordic_atan[CORDIC_ITERS] = {
    0x20000000u, 0x12E4051Eu, 0x09FB385Bu, 0x051111D4u,
    0x028B0D43u, 0x0145D7E1u, 0x00A2F61Eu, 0x00517C55u,
    0x0028BE53u, 0x00145F2Fu, 0x000A2F98u, 0x000517CCu,
    0x00028BE6u, 0x000145F3u, 0x0000A2FAu, 0x0000517Du
};

/* Valid for |angle| <= ~99.9 degrees; reduce the angle by quadrant before calling for the full circle.
   z is a signed BAM angle (int32, 2^32 = 2*pi). Outputs in Q15 (approx). */
void cordic_sincos(int32_t z, int16_t *sin_out, int16_t *cos_out)
{
    int32_t x = 19898;   /* 0.60725 in Q15 (1/K) */
    int32_t y = 0;
    for (int i = 0; i < CORDIC_ITERS; i++) {
        int32_t xs = x >> i;
        int32_t ys = y >> i;
        if (z >= 0) { x -= ys; y += xs; z -= (int32_t)cordic_atan[i]; }
        else        { x += ys; y -= xs; z += (int32_t)cordic_atan[i]; }
    }
    *cos_out = (int16_t)x;
    *sin_out = (int16_t)y;
}
```

[Unverified] The constants above were derived for the stated BAM scaling; regenerate the table for your chosen angle format with a script and validate against a double-precision reference before use.

#### Integer square root

For vector magnitude ($\sqrt{x^2 + y^2}$) and RMS calculations, use an integer square root (bit-by-bit method or Newton's method):

```c
uint32_t isqrt_u32(uint32_t v)
{
    uint32_t res = 0;
    uint32_t bit = 1u << 30;             /* highest power of four <= 2^32 */
    while (bit > v) bit >>= 2;
    while (bit) {
        if (v >= res + bit) { v -= res + bit; res = (res >> 1) + bit; }
        else                { res >>= 1; }
        bit >>= 2;
    }
    return res;
}
```

For a Q-format input with $2n$ fractional bits, the square root has $n$ fractional bits, so a Q30 input yields a Q15 output.

---

### Application Patterns in Robotics

#### Motor control: Clarke and Park transforms

Field-oriented control (FOC) transforms three-phase currents into a rotating reference frame. In per-unit Q15:

$$I_\alpha = I_a, \qquad I_\beta = \frac{I_a + 2I_b}{\sqrt{3}}$$



$$I_d = I_\alpha\cos\theta + I_\beta\sin\theta, \qquad I_q = -I_\alpha\sin\theta + I_\beta\cos\theta$$

```c
/* Q15 constants: 1/sqrt(3) = 0.57735 */
#define INV_SQRT3_Q15  18919

typedef struct { int16_t alpha, beta; } ab_t;
typedef struct { int16_t d, q; } dq_t;

static inline ab_t clarke(int16_t ia, int16_t ib)
{
    ab_t o;
    o.alpha = ia;
    /* (ia + 2*ib) / sqrt(3): widen first to avoid overflow. */
    int32_t t = (int32_t)ia + 2 * (int32_t)ib;              /* up to 3x range */
    o.beta = (int16_t)(((int64_t)t * INV_SQRT3_Q15) >> 15); /* saturate in production code */
    return o;
}

static inline dq_t park(ab_t in, int16_t sin_t, int16_t cos_t)
{
    dq_t o;
    int32_t d = (int32_t)in.alpha * cos_t + (int32_t)in.beta * sin_t;    /* Q30 */
    int32_t q = -(int32_t)in.alpha * sin_t + (int32_t)in.beta * cos_t;   /* Q30 */
    o.d = (int16_t)((d + (1 \<\< 14)) \>\> 15);
    o.q = (int16_t)((q + (1 \<\< 14)) \>\> 15);
    return o;
}
```

Numerical points: the intermediate $I_a + 2I_b$ can reach 3x full scale, so widen before scaling; sum-of-two-products in Q30 can reach up to 2x its single-product range, so check for overflow when both inputs approach full scale (add saturation or a headroom bit).

#### Encoders and velocity estimation

- **Position** is an integer count; use modular arithmetic for wrap-around counters.
- **Velocity by differencing** ($\omega = \Delta\theta / T_s$) has poor resolution at low speed (quantized to one count per sample). **Period measurement** (timing between edges) has better low-speed resolution but coarse resolution at high speed; robot drives often combine both or use an observer/PLL.
- A fixed-point **PLL or Luenberger observer** on position gives smoother velocity, with integrator state widened to avoid stalling at low rates.

#### Kinematics and trajectory generation

- Use Q-formats with enough integer bits for joint ranges or Cartesian extents and enough fractional bits for the smallest commanded motion.
- Long-running integrators (odometry, position from velocity) **accumulate error without bound**; periodically correct them with absolute references, and keep position in a wider format than velocity.
- Trajectory profiles (trapezoidal velocity, S-curve) can be computed incrementally with integer accumulators, which avoids trigonometry in the inner loop.

#### Sensor fusion (IMU)

Complementary filters and simple attitude estimators run well in Q15/Q31. Full extended Kalman filters in fixed point are difficult because of covariance dynamic range and positive-definiteness requirements; many robots use a Cortex-M4F/M7 with a hardware FPU for that. [Inference] Whether fixed point is worthwhile for a given estimator depends on the available FPU and the required accuracy.

---

### Fixed-Point vs. Floating-Point

| Property | Fixed point | Single-precision float (IEEE 754 binary32) |
| --- | --- | --- |
| Dynamic range | Limited by word length | About $10^{-38}$ to $10^{38}$ |
| Precision | Constant absolute step $\Delta$ | Constant **relative** precision (24 significant bits) |
| Speed without FPU | Fast (integer ALU) | Slow (software emulation) |
| Speed with FPU | Comparable or slower if extra shifts and saturation are needed | Fast, often single-cycle throughput on Cortex-M4F/M7 [Unverified: core-specific] |
| Determinism | Bit-exact and simple to reason about | Deterministic per platform, but results may differ across compilers, optimization flags, FMA contraction, and hardware |
| Design effort | High (manual scaling, overflow analysis) | Low |
| Code size | Small | Larger if soft-float library is linked |
| Failure behavior | Overflow wraps or saturates | Overflow to infinity; NaN propagation; denormals |

**Float pitfalls that also matter:** a 24-bit mantissa loses small increments when added to a large accumulator (for example a running position or time counter); **catastrophic cancellation** when subtracting nearly equal values; denormal slowdowns on some hardware; and precision loss when accumulating over long runtimes.

**Practical guidance**

- Use **fixed point** on FPU-less parts, in hard-real-time inner loops with proven scaling, and for bit-exact requirements.
- Use **float** for outer loops, planning, estimation, and prototyping when an FPU is present.
- A common hybrid: prototype in floating point, validate against a fixed-point implementation in simulation, then deploy fixed point where required.
- Doubles on Cortex-M4F are software-emulated unless the FPU is double-precision capable (M7 variants with a double-precision FPU exist). An accidental `double` literal (`0.5` instead of `0.5f`) can silently pull in slow software routines. Use the compiler's `-Wdouble-promotion` where available.

---

### Implementation Techniques in C

#### Typed wrappers and static analysis

Plain `int16_t` variables hide their Q-format. Improve safety by:

- **Naming conventions:** `speed_q15`, `gain_q4_12`, `angle_bam32`.
- **`typedef` or single-member `struct` types** to prevent accidental mixing of formats; convert only through explicit functions.
- **Macros or `static inline` functions** for each operation, with the format documented.
- **Unit tests** comparing against a double-precision reference within a documented error bound.

```c
typedef struct { int16_t v; } q15_t;
typedef struct { int32_t v; } q16_16_t;

static inline q15_t   q15_from_raw(int16_t r)    { q15_t x = { r }; return x; }
static inline int16_t q15_raw(q15_t x)           { return x.v; }
static inline q16_16_t q16_16_from_q15(q15_t x)  { q16_16_t y = { (int32_t)x.v << 1 }; return y; } /* Q15 -> Q15.16: 15 -> 16 fractional bits */
```

#### Integer promotion and types

- In C, `int16_t * int16_t` is promoted to `int` before multiplying. On a 16-bit-`int` target (some 8/16-bit MCUs), the product **overflows**; cast operands to `int32_t` first.
- Mixing signed and unsigned operands triggers implicit conversions that change signs unexpectedly. Enable `-Wconversion` and `-Wsign-conversion` and treat them seriously.
- Use `<stdint.h>` fixed-width types and `static_assert` to document assumptions (`sizeof(int) == 4`, arithmetic right shift).

```c
#include <assert.h>
#include <limits.h>
static_assert((-1 >> 1) == -1, "Arithmetic right shift assumed for signed integers");
```

#### Libraries and hardware support

- **CMSIS-DSP** provides `q7_t`, `q15_t`, `q31_t` types with saturating basic math, FIR/IIR/biquad filters, FFT, matrix functions, and transforms (Clarke, Park, sin/cos) for Arm Cortex-M. Function names follow patterns like `arm_mult_q15`, `arm_biquad_cascade_df1_q31`, and `arm_sin_q15`. [Unverified] Check the exact API names and Q-format conventions in your CMSIS-DSP version.
- **Vendor motor-control libraries** (for example STM32 MCSDK, TI C2000 "IQmath" and Motor Control SDK, Microchip libraries) supply tested fixed-point transforms and controllers, and hardware accelerators such as CORDIC and FMAC on some STM32 parts. Availability depends on the specific device.
- **C++ fixed-point libraries** (for example templates parameterized by integer and fractional bits) exist as open-source projects. [Unverified] Evaluate maintenance status, embedded footprint, and behavior on your compiler before adopting.
- **ISO/IEC TR 18037** defined `_Fract` and `_Accum` fixed-point types as a C extension. [Unverified] Toolchain support is uneven (GCC has implemented parts of it for some targets); check your compiler before relying on it.

---

### Verification and Testing

A fixed-point implementation is verified against a higher-precision reference model.

**Test practices**

- **Golden model:** implement the algorithm in double precision (Python/NumPy, MATLAB, or C `double`) and compare outputs sample by sample.
- **Bounds:** assert maximum absolute and RMS error stay below a documented budget for a representative and a worst-case input set.
- **Corner cases:** full-scale positive and negative inputs, $-1.0 \times -1.0$, zero, minimum non-zero, alternating extremes (to provoke overflow), and DC inputs (to expose limit cycles and stalls).
- **Range analysis:** instrument accumulators and states in simulation to record actual peak magnitudes; confirm headroom.
- **Randomized/property tests:** random inputs with invariants (for example `q15_add_sat` never returns a value outside range; `mul` matches the reference within 1 LSB).
- **Closed-loop simulation:** run the plant model with the fixed-point controller and check stability, steady-state error, and behavior under saturation and noise.
- **Target testing:** run the same test vectors on the real MCU (or an instruction-set simulator) to catch compiler and ISA differences.

```python
import numpy as np

def q15(x):
    return np.clip(np.round(np.asarray(x) * 32768.0), -32768, 32767).astype(np.int16)

def q15_mul_ref(a_q, b_q):
    """Bit-exact model of the C q15_mul above (round half up, saturate)."""
    p = a_q.astype(np.int32) * b_q.astype(np.int32)
    p = (p + (1 \<\< 14)) \>\> 15
    return np.clip(p, -32768, 32767).astype(np.int16)

rng = np.random.default_rng(0)
a = q15(rng.uniform(-1, 1, 100000))
b = q15(rng.uniform(-1, 1, 100000))

ref = (a / 32768.0) * (b / 32768.0)
got = q15_mul_ref(a, b) / 32768.0
max_err = np.max(np.abs(ref - got))
print(f"max abs error: {max_err:.3e}  (1 LSB = {1/32768:.3e})")
assert max_err <= 0.5 / 32768 + 1e-12    # rounding error bound: half an LSB
```

**Output** (representative; exact digits depend on the random draw)

```text
max abs error: 1.525e-05  (1 LSB = 3.052e-05)
```

The maximum error sits at, and cannot exceed, half an LSB ($1.526\times10^{-5}$) because each product is rounded once.

---

### Common Pitfalls

- **Forgetting that a product doubles the fractional bits**, then using the result as if it were still Qn.
- **Truncating after every multiply** in a recursive filter or integrator, producing DC bias and stalls near the setpoint.
- **Signed overflow treated as wrap-around** (undefined behavior in C); compilers may optimize away checks that assume it cannot occur.
- **Negating or taking the absolute value of the most negative value** (`-32768`).
- **Integer promotion surprises** on targets where `int` is 16 bits.
- **Shifting by negative or too-large amounts** (undefined behavior); guard variable shift counts.
- **Right-shifting negative numbers** without confirming arithmetic-shift behavior; using division by a power of two instead rounds toward zero, which differs from shifting (floor).
- **Integrator windup** without anti-windup logic when the output saturates.
- **Mixing formats silently** (adding Q15 and Q12 values) because the types are identical.
- **Insufficient resolution for low-speed velocity or small errors**, causing hunting and audible noise in drives.
- **Overflow in intermediate sums** even when inputs and final outputs fit (for example the $I_a + 2I_b$ term).
- **Accidental `double` usage** on single-precision-FPU targets, causing large slowdowns.
- **Not testing full-scale and DC inputs**, which are precisely where fixed-point defects hide.
- **Unbounded long-term accumulators** (odometry, integrators) with no absolute correction.

---

**Conclusion**

Fixed-point arithmetic replaces real numbers with scaled integers, delivering speed, determinism, and small code on hardware without an FPU, at the cost of manual management of range, precision, and overflow. Reliable designs choose per-unit scaling with adequate headroom, accumulate in wide registers, round rather than truncate inside feedback paths, saturate at actuator boundaries, hold recursive state with extra fractional bits, and use modular arithmetic for angles. They verify every routine against a floating-point golden model, including full-scale, DC, and limit cases, and they measure behavior on the actual target because compiler and ISA details vary.

**Related Topics**

- IEEE 754 floating-point semantics, rounding modes, and denormals on embedded FPUs
- CMSIS-DSP fixed-point filters, FFT, and matrix operations
- Digital filter design and quantization effects (biquad structures, noise shaping)
- Field-oriented control implementation details (space-vector modulation, dead-time compensation)
- CORDIC and polynomial approximations for trigonometric and inverse functions
- Anti-windup strategies and discrete-time PID design
- Worst-case execution time analysis for control loops
- Hardware math accelerators (CORDIC, FMAC, DSP extensions, SIMD)
- MISRA C guidelines for integer arithmetic and undefined behavior
- Model-based design and automatic fixed-point code generation (fixed-point conversion tools)
- Numerical stability and conditioning in state estimation (Kalman filter square-root forms)