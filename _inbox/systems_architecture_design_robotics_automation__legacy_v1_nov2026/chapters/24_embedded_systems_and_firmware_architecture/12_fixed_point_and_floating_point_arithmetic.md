## Fixed Point and Floating Point Arithmetic


### Scope and Motivation

Embedded firmware represents real-valued quantities (motor currents, joint angles, wheel velocities, temperatures, IMU readings) with finite-width binary words. The two dominant strategies are:

- **Fixed-point arithmetic**: integers interpreted with an implied binary point at a fixed position. The hardware performs ordinary integer operations, and the programmer manages scaling.
- **Floating-point arithmetic**: values stored as sign, exponent, and significand (IEEE 754), so the binary point "floats" and the hardware or a software library manages scaling.

In robotics and automation firmware the choice affects control-loop latency, jitter, determinism, code size, power consumption, numerical safety, and portability between host simulation and the target microcontroller.

**Note on code and platform claims:** compiler behavior, library implementations, core features, and cycle counts vary by toolchain version, device, and build flags. Validate on the actual target. Statements that are version- or device-dependent are labeled [Inference] where relevant.

**Key Points**

- Fixed-point gives constant *absolute* resolution; floating-point gives roughly constant *relative* resolution.
- Cores without an FPU (for example Cortex-M0/M0+/M3 and 8-bit AVR) pay a large cost for floating-point because it is emulated in software.
- Cores with a single-precision FPU (for example Cortex-M4F, and Cortex-M7 or M33 variants that include one) make `float` cheap, but implicit `double` usage can silently erase that benefit.
- Both representations require explicit error analysis; neither is "exact".

---

### Integer Foundations

#### Two's Complement

An $N$-bit signed integer in two's complement represents values in:

$$[-2^{N-1},\; 2^{N-1}-1]$$

Addition and subtraction use the same hardware for signed and unsigned operands. Signed overflow wraps modulo $2^N$ in hardware, but in C **signed integer overflow is undefined behavior**, while unsigned overflow is well-defined modular arithmetic. Left-shifting a negative signed value is also undefined in C, and right-shifting a negative signed value is implementation-defined (arithmetic shift on GCC, Clang, and Arm compilers; defined as arithmetic from C++20).

#### Fixed-Width Types

Use `<stdint.h>` types (`int16_t`, `int32_t`, `int64_t`, `uint16_t`, ...) for all fixed-point work. Plain `int` has a target-dependent width (16 bits on some 8/16-bit MCUs, 32 bits on Arm Cortex-M), which makes fixed-point code non-portable.

---

### Bit-Level Layouts

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 290" width="720" height="290" role="img" aria-label="Bit layouts of IEEE 754 binary32 and fixed-point Q formats">
<rect width="720" height="290" fill="#ffffff" />
<text x="360" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Bit Layouts: binary32 vs Q Formats (svg_diagram)</text>

<text x="70" y="52" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">IEEE 754 binary32 (32 bits)</text>

<rect x="70" y="60" width="18" height="36" fill="`#f8b4b4`" stroke="`#333333`" />

<rect x="88" y="60" width="144" height="36" fill="`#fde68a`" stroke="`#333333`" />

<rect x="232" y="60" width="414" height="36" fill="`#a7d8f0`" stroke="`#333333`" />

<text x="79" y="83" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">S</text>

<text x="160" y="83" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Exponent (8 bits)</text>

<text x="439" y="83" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Fraction (23 bits)</text>

<text x="79" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="`#444444`">bit 31</text>

<text x="160" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="`#444444`">bits 30-23</text>

<text x="439" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="`#444444`">bits 22-0</text>

<text x="70" y="140" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Fixed-point Q15.16 in int32_t (value = raw x 2^-16)</text>

<rect x="70" y="148" width="18" height="36" fill="`#f8b4b4`" stroke="`#333333`" />

<rect x="88" y="148" width="270" height="36" fill="`#c7e9c0`" stroke="`#333333`" />

<rect x="358" y="148" width="288" height="36" fill="`#a7d8f0`" stroke="`#333333`" />

<text x="79" y="171" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">S</text>

<text x="223" y="171" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Integer (15 bits)</text>

<text x="502" y="171" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Fraction (16 bits)</text>

<line x1="358" y1="144" x2="358" y2="190" stroke="`#c0392b`" stroke-width="2" stroke-dasharray="4 3" />

<text x="358" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="`#c0392b`">implied binary point</text>

<text x="70" y="228" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Fixed-point Q15 (Q0.15) in int16_t (value = raw x 2^-15)</text>

<rect x="70" y="236" width="18" height="36" fill="`#f8b4b4`" stroke="`#333333`" />

<rect x="88" y="236" width="270" height="36" fill="`#a7d8f0`" stroke="`#333333`" />

<text x="79" y="259" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">S</text>

<text x="223" y="259" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Fraction (15 bits)</text>

<text x="380" y="259" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">range [-1, 1 - 2^-15]</text>

</svg>

---

### Fixed-Point Arithmetic

#### Q-Format Notation

A Q format specifies how many bits lie on each side of the implied binary point. **Convention used here:** $Qm.n$ has $m$ integer bits (excluding the sign bit), $n$ fractional bits, and a signed container of $1+m+n$ bits. Under this convention "Q15" means $Q0.15$ in an `int16_t`.

Other documentation counts the sign bit in $m$. Arm CMSIS-DSP describes `q15_t` as "1.15" and the same 16-bit layout with one extra integer bit as "2.14". Always check which convention a library uses.

The relationship between a raw stored integer $r$ and the real value $x$:

$$x = \frac{r}{2^{n}} \qquad\qquad r = \operatorname{round}(x \cdot 2^{n})$$

The representable range and resolution of a signed $Qm.n$ format:

$$x \in [-2^{m},\; 2^{m} - 2^{-n}] \qquad \Delta = 2^{-n}$$

| Format | Container | Resolution $\Delta$ | Range |
| --- | --- | --- | --- |
| Q0.15 (Q15) | `int16_t` | $2^{-15} \approx 3.05\times10^{-5}$ | $[-1,\ 0.99997]$ |
| Q0.31 (Q31) | `int32_t` | $2^{-31} \approx 4.66\times10^{-10}$ | $[-1,\ 1-2^{-31}]$ |
| Q1.14 | `int16_t` | $2^{-14} \approx 6.10\times10^{-5}$ | $[-2,\ 1.99994]$ |
| Q7.8 | `int16_t` | $2^{-8} = 0.00390625$ | $[-128,\ 127.996]$ |
| Q15.16 | `int32_t` | $2^{-16} \approx 1.53\times10^{-5}$ | $[-32768,\ 32767.99998]$ |
| UQ16.16 | `uint32_t` | $2^{-16} \approx 1.53\times10^{-5}$ | $[0,\ 65535.99998]$ |
| Q31.32 | `int64_t` | $2^{-32} \approx 2.33\times10^{-10}$ | $[-2^{31},\ 2^{31}-2^{-32}]$ |

#### Core Operations

**Addition and subtraction** require operands in the same Q format; otherwise one operand must first be shifted to align binary points. The result can overflow, so the programmer must either guarantee headroom or saturate.

**Multiplication** of two operands with $n_1$ and $n_2$ fractional bits yields a raw product with $n_1+n_2$ fractional bits and a width of up to the sum of the operand widths. To return to $n_{out}$ fractional bits:

$$r_{out} = \frac{r_a \cdot r_b}{2^{\,n_1+n_2-n_{out}}}$$

For two Q15 operands this is a shift right by 15.

**Division** pre-scales the numerator so the quotient keeps its fractional bits:

$$r_{out} = \frac{r_a \cdot 2^{\,n_b + n_{out} - n_a}}{r_b}$$

For identical formats with $n$ fractional bits this reduces to $r_{out} = (r_a \cdot 2^{n}) / r_b$, computed in a wider type.

**Format conversion** between $n_1$ and $n_2$ fractional bits is a shift by $|n_1-n_2|$ (left to gain resolution, right, ideally with rounding, to reduce it).

```
(The diagram below is provided as raw text.)
```

```mermaid
flowchart LR
    A[a: Q15 int16] --> W1[Widen to int32]
    B[b: Q15 int16] --> W2[Widen to int32]
    W1 --> M[Multiply: Q30 product]
    W2 --> M
    M --> R[Add rounding constant 2^14]
    R --> S[Arithmetic shift right 15]
    S --> C{Fits in int16?}
    C -- Yes --> O[Result Q15]
    C -- No --> SAT[Saturate to INT16_MAX or INT16_MIN]
    SAT --> O
```

#### Rounding Modes

Shifting right discards bits, so the rounding policy determines the error statistics:

| Method | Implementation (shift by $k$) | Bias |
| --- | --- | --- |
| Truncation (floor) | `x >> k` | Average error of $-\tfrac12$ LSB; accumulates as DC offset in integrators and recursive filters |
| Round half up | `(x + (1 \<\< (k-1))) \>\> k` | Small positive bias on exact ties |
| Convergent (ties to even) | Round-half-up, then adjust ties to even | Approximately unbiased |
| Toward zero | Add sign-dependent offset before shifting | Symmetric about zero |

Truncation bias is a common cause of slow drift in fixed-point integrators and of DC offsets in IIR filter outputs.

#### Overflow: Wraparound vs Saturation

**Example**

In Q15, $0.75 + 0.5 = 1.25$ is out of range. With raw values $24576 + 16384 = 40960$:

- **Wraparound:** `(int16_t)40960` is $-24576$, i.e. $-0.75$. This is a sign flip, which in a control loop can drive an actuator in the wrong direction at full scale.
- **Saturation:** the result clamps to $32767 \approx 0.99997$, which is wrong but bounded and monotonic.

For control firmware, saturating arithmetic is almost always the safer failure mode. Arm cores with the DSP extension provide saturating instructions (for example `QADD`, `QSUB`, `SSAT`, `USAT`); on cores without them, saturate in software as shown below.

The only Q15 multiplication that overflows after renormalization is $(-1)\times(-1)$: raw $(-32768)^2 = 2^{30}$, shifted right by 15 gives $32768$, which does not fit in `int16_t`.

#### Guard Bits and Accumulators

Summing $N$ Q15 products (each a Q30 value with magnitude up to $2^{30}$) can require up to $\lceil \log_2 N \rceil$ extra bits. Use a 64-bit accumulator (Arm `SMLAL`, `SMLALD`) or a wide hardware accumulator, and shift and saturate once at the end. CMSIS-DSP dot-product and FIR routines for `q15_t` use wide internal accumulators for this reason.

#### Core Fixed-Point Library (C)

```c
#include <stdint.h>

typedef int16_t q15_t;      /* Q0.15  */
typedef int32_t q31_t;      /* Q0.31  */
typedef int32_t q16_16_t;   /* Q15.16 */

/* Compile-time conversion; no runtime floating point is generated.
   Q15(x) requires -1.0 <= x < 1.0 (Q15(1.0) would overflow). */
#define Q15(x)     ((q15_t)((x) * 32768.0 + ((x) >= 0 ? 0.5 : -0.5)))
#define Q16_16(x)  ((q16_16_t)((x) * 65536.0 + ((x) >= 0 ? 0.5 : -0.5)))

static inline int16_t sat16(int32_t v) {
    return (v > INT16_MAX) ? INT16_MAX : (v < INT16_MIN) ? INT16_MIN : (int16_t)v;
}
static inline int32_t sat32(int64_t v) {
    return (v > INT32_MAX) ? INT32_MAX : (v < INT32_MIN) ? INT32_MIN : (int32_t)v;
}

/* Saturating add */
static inline q15_t q15_add_sat(q15_t a, q15_t b) {
    return sat16((int32_t)a + (int32_t)b);
}

/* Rounded, saturating multiply: Q15 x Q15 -> Q15 */
static inline q15_t q15_mul(q15_t a, q15_t b) {
    int32_t p = (int32_t)a * (int32_t)b;   /* Q30 */
    p += (1 \<\< 14);                        /* round half up */
    return sat16(p \>\> 15);                 /* arithmetic shift assumed */
}

/* Q15 divide (|a| < |b| for an in-range result) */
static inline q15_t q15_div(q15_t a, q15_t b) {
    if (b == 0) return (a >= 0) ? INT16_MAX : INT16_MIN;
    int32_t n = (int32_t)a * 32768;        /* multiply, not shift: avoids UB on negatives */
    return sat16(n / b);                   /* truncates toward zero */
}

/* Q15.16 multiply and divide using 64-bit intermediates */
static inline q16_16_t q16_mul(q16_16_t a, q16_16_t b) {
    return sat32((((int64_t)a * (int64_t)b) + (1 \<\< 15)) \>\> 16);
}
static inline q16_16_t q16_div(q16_16_t a, q16_16_t b) {
    if (b == 0) return (a >= 0) ? INT32_MAX : INT32_MIN;
    return sat32(((int64_t)a * 65536) / b);
}

/* Runtime conversions (clamped) */
static inline q15_t float_to_q15(float x) {
    float s = x * 32768.0f;
    if (s >= 32767.0f)  return INT16_MAX;
    if (s <= -32768.0f) return INT16_MIN;
    return (q15_t)(s + (s >= 0.0f ? 0.5f : -0.5f));
}
static inline float q15_to_float(q15_t r) { return (float)r * (1.0f / 32768.0f); }
```

**Example**

Multiply $0.75 \times 0.5$ in Q15:

- $0.75 \to 24576$, $0.5 \to 16384$
- Product: $24576 \times 16384 = 402{,}653{,}184$ (Q30)
- Add $2^{14}$: $402{,}669{,}568$; shift right by 15: $12288$
- Real value: $12288 / 32768 = 0.375$

**Output**



```
q15_mul(24576, 16384)        -> 12288   (0.375)
q15_add_sat(24576, 16384)    -> 32767   (saturated, not wrapped)
```

#### Choosing a Format: Range and Resolution Analysis

1. **Bound each signal** from physical limits, datasheets, or simulation: $|x|_{max}$.
2. **Pick integer bits** $m = \lceil \log_2 |x|_{max} \rceil$, plus one bit of headroom for transients and estimator overshoot.
3. **Check resolution:** the LSB $2^{-n}$ must be well below the smallest meaningful change.
4. **Check intermediate results:** products, sums of products, and gains greater than 1.

**Example**

A speed loop spans $\pm 6000$ rpm and needs 0.1 rpm resolution. That is $12000/0.1 = 120{,}000$ levels, which needs 17 bits and does not fit in `int16_t`. Use an `int32_t` in Q15.16 (or a scaled integer in units of 0.1 rpm).

**Scaling styles**

- **Binary scaling (Q formats):** scale factors are powers of two, so renormalization is a cheap shift.
- **Decimal / engineering-unit scaling:** raw units are physical (for example millivolts, 0.01 degrees); easier to debug, but rescaling needs multiplies or divides.
- **Per-unit (normalized) systems:** quantities are expressed as a fraction of a base value (rated current, bus voltage). Common in motor control because full scale maps to Q15 $\pm1$.

#### Nonlinear Functions in Fixed Point

- **Lookup table with interpolation:** a table of $2^k$ entries plus linear interpolation of the low bits; fast and deterministic.
- **Polynomial approximation:** minimax polynomials evaluated with Horner's rule in fixed point.
- **CORDIC:** shift-and-add iterations computing sine, cosine, `atan2`, and vector magnitude with no multiplier; roughly one bit of accuracy per iteration.
- **Newton–Raphson:** reciprocal and inverse square root with multiplies only:

$$y_{k+1} = y_k\,(2 - d\,y_k) \qquad\text{(reciprocal of } d\text{)}$$



$$y_{k+1} = y_k\left(\tfrac{3}{2} - \tfrac{1}{2}\,x\,y_k^{2}\right) \qquad\text{(inverse square root of } x\text{)}$$

- **Integer square root:** bitwise method; for a Q16.16 input $r$, the output raw value is $\sqrt{r \cdot 2^{16}}$:

```c
static uint32_t isqrt_u64(uint64_t x) {
    uint64_t res = 0, bit = 1ULL << 62;
    while (bit > x) bit >>= 2;
    while (bit != 0) {
        if (x >= res + bit) { x -= res + bit; res = (res >> 1) + bit; }
        else                { res >>= 1; }
        bit >>= 2;
    }
    return (uint32_t)res;
}
/* Square root of an unsigned Q16.16 value, result in Q16.16 */
static inline uint32_t uq16_sqrt(uint32_t a) { return isqrt_u64((uint64_t)a \<\< 16); }
```

#### Angles as Binary Angle Measurement

Represent an angle as a `uint16_t` where $65536$ counts equal $2\pi$. Natural unsigned wraparound then implements angle wrapping for free, with no `fmodf` and no branch. A 256-entry full-circle sine table with linear interpolation:

```c
/* Generate offline, e.g. in Python:
   lut = [round(32767*math.sin(2*math.pi*i/256)) for i in range(257)]  */
extern const int16_t sin_lut[257];

static inline int16_t sin_q15(uint16_t angle) {
    uint8_t  idx  = (uint8_t)(angle \>\> 8);
    int32_t  frac = angle & 0xFF;
    int32_t  a = sin_lut[idx];
    int32_t  b = sin_lut[idx + 1];           /* idx + 1 promoted to int: max 256 */
    return (int16_t)(a + (((b - a) * frac) >> 8));
}
static inline int16_t cos_q15(uint16_t angle) { return sin_q15((uint16_t)(angle + 16384u)); }
```

#### Type-Safe C++ Wrapper

A small template prevents accidentally mixing formats (requires C++14; this minimal version does not saturate):

```cpp
#include <cstdint>

template <typename Raw, typename Wide, int N>
class Fixed {
public:
    constexpr Fixed() = default;
    static constexpr Fixed from_raw(Raw r) { Fixed f; f.raw_ = r; return f; }
    static constexpr Fixed from_double(double x) {
        return from_raw(static_cast<Raw>(x * static_cast<double>(Wide(1) << N)
                                         + (x >= 0 ? 0.5 : -0.5)));
    }
    constexpr double to_double() const {
        return static_cast<double>(raw_) / static_cast<double>(Wide(1) << N);
    }
    constexpr Raw raw() const { return raw_; }

    friend constexpr Fixed operator+(Fixed a, Fixed b) { return from_raw(static_cast<Raw>(a.raw_ + b.raw_)); }
    friend constexpr Fixed operator-(Fixed a, Fixed b) { return from_raw(static_cast<Raw>(a.raw_ - b.raw_)); }
    friend constexpr Fixed operator*(Fixed a, Fixed b) {
        return from_raw(static_cast<Raw>((Wide(a.raw_) * Wide(b.raw_) + (Wide(1) \<\< (N - 1))) \>\> N));
    }
    friend constexpr Fixed operator/(Fixed a, Fixed b) {
        return from_raw(static_cast<Raw>((Wide(a.raw_) * (Wide(1) << N)) / Wide(b.raw_)));
    }
private:
    Raw raw_ = 0;
};

using q15    = Fixed<int16_t, int32_t, 15>;
using q16_16 = Fixed<int32_t, int64_t, 16>;
```

#### Library and Language Support

- **CMSIS-DSP:** provides `q7_t`, `q15_t`, `q31_t` types and saturating vector and matrix functions (for example `arm_add_q15`, `arm_mult_q15`, `arm_float_to_q15`, `arm_q15_to_float`, `arm_biquad_cascade_df1_q15`).
- **ISO/IEC TR 18037:** defines `_Fract` and `_Accum` fixed-point types; GCC implements them for some targets only (target-dependent; verify with your compiler).
- **Third-party:** header-only C++ fixed-point libraries and C libraries such as libfixmath exist; evaluate licensing, saturation behavior, and maintenance status before adopting.

---

### Floating-Point Arithmetic

#### IEEE 754 Representation

A finite normal value is encoded as:

$$x = (-1)^{s} \cdot \left(1 + \frac{f}{2^{23}}\right) \cdot 2^{\,e - 127} \qquad\text{(binary32, } 1 \le e \le 254\text{)}$$

Subnormal values (exponent field zero) use $(-1)^s \cdot \tfrac{f}{2^{23}} \cdot 2^{-126}$, which fills the gap between zero and the smallest normal number with reduced precision.

| Format | Total bits | Sign | Exponent | Fraction | Bias |
| --- | --- | --- | --- | --- | --- |
| binary16 (half) | 16 | 1 | 5 | 10 | 15 |
| bfloat16 | 16 | 1 | 8 | 7 | 127 |
| binary32 (single) | 32 | 1 | 8 | 23 | 127 |
| binary64 (double) | 64 | 1 | 11 | 52 | 1023 |

| Format | Max finite | Min normal | Min subnormal | Machine epsilon |
| --- | --- | --- | --- | --- |
| binary16 | 65504 | $2^{-14} \approx 6.10\times10^{-5}$ | $2^{-24} \approx 5.96\times10^{-8}$ | $2^{-10} \approx 9.77\times10^{-4}$ |
| bfloat16 | $\approx 3.39\times10^{38}$ | $2^{-126} \approx 1.18\times10^{-38}$ | $2^{-133}$ (hardware-dependent support) | $2^{-7} = 7.8125\times10^{-3}$ |
| binary32 | $\approx 3.40\times10^{38}$ | $2^{-126} \approx 1.18\times10^{-38}$ | $2^{-149} \approx 1.40\times10^{-45}$ | $2^{-23} \approx 1.19\times10^{-7}$ |
| binary64 | $\approx 1.80\times10^{308}$ | $2^{-1022} \approx 2.23\times10^{-308}$ | $2^{-1074} \approx 4.94\times10^{-324}$ | $2^{-52} \approx 2.22\times10^{-16}$ |

Machine epsilon here is the spacing between 1.0 and the next larger representable number. binary32 carries about 7.2 significant decimal digits (6 digits survive decimal → float → decimal; 9 digits are needed for float → decimal → float round trips). All integers up to $2^{24} = 16{,}777{,}216$ are exactly representable in binary32 (up to $2^{53}$ in binary64).

#### Special Values

| Exponent field | Fraction field | Meaning |
| --- | --- | --- |
| all 0 | 0 | $\pm 0$ |
| all 0 | nonzero | Subnormal |
| all 1 | 0 | $\pm\infty$ |
| all 1 | nonzero | NaN (quiet when the top fraction bit is set) |

NaN compares unequal to everything, including itself, so `x != x` detects NaN (a reliable check unless `-ffast-math` or equivalent optimizations remove it).

**Example**

Decode `0x40490FDB` (binary32):

- Sign bit $= 0$ (positive)
- Exponent field $= 0x80 = 128$, so the unbiased exponent is $128 - 127 = 1$
- Fraction field $= 0x490FDB = 4{,}788{,}187$, so the significand is $1 + 4788187/2^{23} \approx 1.5707964$
- Value $\approx 1.5707964 \times 2^{1} = 3.1415927$ ($\pi$ rounded to single precision)

Similarly, `0.1f` is stored as `0x3DCCCCCD`, which is approximately $0.100000001490116$, not exactly $0.1$.

#### Rounding and the Error Model

IEEE 754 defines four rounding modes: round to nearest with ties to even (default), toward zero, toward $+\infty$, and toward $-\infty$. With round-to-nearest, every basic operation (add, subtract, multiply, divide, square root) returns the correctly rounded result, and the relative error obeys:

$$\left|\frac{\operatorname{fl}(x \circ y) - (x \circ y)}{x \circ y}\right| \le u = 2^{-24} \quad\text{(binary32, no overflow or underflow)}$$

The spacing between adjacent floats (the **ULP**) grows with magnitude: for $2^{k} \le |x| < 2^{k+1}$ in binary32, $\text{ULP} = 2^{k-23}$.

#### Characteristic Failure Modes

**Absorption.** Adding a small value to a large one can leave the large one unchanged:

```c
float a = 16777216.0f;      /* 2^24 */
float b = a + 1.0f;         /* exactly halfway between 2^24 and 2^24+2: ties-to-even -> 2^24 */
/* b == 16777216.0f */
```

**Catastrophic cancellation.** Subtracting nearly equal values wipes out significant digits. For small angles, $1-\cos\theta$ in binary32 returns $0$ for $\theta = 10^{-4}$ rad (because $\cos\theta$ rounds to exactly $1.0$), while the algebraically equivalent form $2\sin^{2}(\theta/2) \approx 5\times10^{-9}$ is accurate.

**Non-associativity.** $(a+b)+c \ne a+(b+c)$ in general, so reordering a sum (by a compiler, a vectorizer, or a refactor) can change results.

**Inexact decimal constants.** In binary64, `0.1 + 0.2` evaluates to `0.30000000000000004`, not `0.3`. In binary32, the same expression happens to round to the value of `0.3f`, so equality tests can pass on one precision and fail on another. Never test floating-point values for equality; use an absolute-plus-relative tolerance:

```c
#include <math.h>
static inline int nearly_equal(float a, float b, float abs_tol, float rel_tol) {
    float diff = fabsf(a - b);
    return diff <= abs_tol || diff <= rel_tol * fmaxf(fabsf(a), fabsf(b));
}
```

**Time and position accumulation.** Accumulating `t += 0.001f` each millisecond in binary32 suffers growing per-step rounding error as `t` grows, and the sum stops advancing entirely once it reaches $2^{15}$ s (about 9.1 hours), because the ULP there is $2^{-8} = 0.0039$ and a $0.001$ increment is less than half an ULP (round-to-nearest, ties-to-even). Keep time in an integer tick counter (`uint32_t` or `uint64_t` microseconds) and convert to float only for short intervals. The same principle applies to odometry: accumulate encoder counts as integers or in `double`, not in a long-running `float`.

**Compensated summation.** When a long running sum is unavoidable, Kahan summation recovers lost low-order bits:

```c
#include <stddef.h>
float kahan_sum(const float *x, size_t n) {
    float sum = 0.0f, c = 0.0f;
    for (size_t i = 0; i < n; ++i) {
        float y = x[i] - c;
        float t = sum + y;
        c = (t - sum) - y;
        sum = t;
    }
    return sum;
}
/* Note: -ffast-math (reassociation) can optimize the compensation away. */
```

**Float to integer conversion.** In C, converting a float to an integer type is undefined if the truncated value is not representable (including NaN and infinity). Clamp and NaN-check before casting; do not rely on the hardware's saturating convert instruction.

```c
static inline int16_t float_to_i16_safe(float x) {
    if (!(x == x))        return 0;          /* NaN */
    if (x >=  32767.0f)   return INT16_MAX;
    if (x <= -32768.0f)   return INT16_MIN;
    return (int16_t)x;
}
```

#### Floating Point on Microcontrollers

**Hardware availability** (verify against the exact device datasheet):

| Core / family | FPU status |
| --- | --- |
| Cortex-M0, M0+, M3 | None (software emulation) |
| Cortex-M4F | Optional single-precision (FPv4-SP-D16) |
| Cortex-M7 | Optional single- or double-precision (FPv5) |
| Cortex-M33 | Optional single-precision (FPv5-SP) |
| AVR (8-bit) | None; `double` is 32 bits on avr-gcc by default |
| ESP32 / ESP32-S3 | Single-precision FPU; some variants (for example RISC-V ESP32-C3) have none |

**Toolchain flags** (GCC for Arm; Cortex-M4F example):



```
# Hardware FPU, hard-float ABI (FPU registers used for argument passing)
-mcpu=cortex-m4 -mthumb -mfloat-abi=hard -mfpu=fpv4-sp-d16

# FPU instructions, but arguments passed in integer registers (softfp ABI)
-mfloat-abi=softfp -mfpu=fpv4-sp-d16

# No FPU instructions at all
-mfloat-abi=soft
```

All objects and libraries linked into one image must use a compatible float ABI, or the linker will report incompatibility errors.

**Implicit double promotion.** On a single-precision FPU, any `double` operation falls back to a slow software routine:

```c
float a = x * 0.5;     /* 0.5 is a double literal: may pull in double-precision soft-float */
float b = x * 0.5f;    /* single precision */
float c = sin(x);      /* double-precision sin() */
float d = sinf(x);     /* single-precision sinf() */
```

Mitigations: use the `f` suffix and `*f` math functions, enable `-Wdouble-promotion`, and consider `-fsingle-precision-constant`. Behavior varies by compiler and library.

**Interrupts and RTOS.** On Cortex-M4F/M7, when the FPU context is active an exception entry stacks an extended frame (26 words versus 8 for the basic frame); lazy stacking (configured through the FPCCR register) defers the cost until an ISR actually executes an FPU instruction. Keep ISRs integer-only where latency matters, and use an RTOS port that supports per-task FPU context saving (for example the Cortex-M4F/M7 ports in FreeRTOS).

**Printing floats.** Minimal C libraries such as newlib-nano exclude float formatting from `printf` by default; GNU Arm builds typically need the linker option `-u _printf_float` to enable it, at a code-size cost.

**Subnormals.** Some FPUs offer flush-to-zero mode (on Arm via the FZ bit in FPSCR) because subnormal handling can be slow or unsupported on some hardware. Flushing changes results near zero; decide deliberately.

**Reproducibility.** Results can differ between host simulation and target because of fused multiply-add contraction (`-ffp-contract`), differing `libm` implementations of `sinf`, `expf`, and similar functions, reassociation under `-ffast-math`, and (on 32-bit x86 x87 builds) extended-precision intermediates. For software-in-the-loop versus hardware-in-the-loop comparisons, compare with tolerances rather than bit-exactly.

**Other floating-point formats.** binary16 and bfloat16 are used mainly for neural-network inference and bandwidth reduction; many MCU FPUs only convert to and from half precision rather than doing arithmetic in it. Block floating point (a shared exponent for a vector of fixed-point mantissas) is a classic compromise for FFTs on integer-only DSPs.

---

### Comparison

| Criterion | Fixed-point | Floating-point |
| --- | --- | --- |
| Precision model | Constant absolute resolution ($2^{-n}$) | Roughly constant relative resolution (binary32 $\approx 2^{-24}$) |
| Dynamic range | Limited by word width and chosen format | Very large (binary32 about $10^{\pm38}$) |
| Overflow behavior | Wraparound or explicit saturation; must be designed in | Graceful: $\pm\infty$, NaN propagation |
| Speed without FPU | Fast (native integer operations) | Slow (software emulation) |
| Speed with FPU | Comparable; strong for MAC-heavy kernels | Fast, simple code |
| Determinism | Bit-exact when implemented identically | Usually per-toolchain; may vary across compilers and libraries |
| Development effort | High (scaling, headroom, overflow analysis) | Low |
| Debuggability | Raw integers need conversion | Physical values visible directly |
| Code size | Small | Larger when a soft-float library is linked |

#### Decision Flow

```mermaid
flowchart TD
    A[Start: numeric requirement] --> B{Target has hardware FPU?}
    B -- No --> C{Dynamic range bounded and known?}
    B -- Yes --> D{Single or double precision FPU?}
    C -- Yes --> E[Fixed-point Q format]
    C -- No --> F[Soft-float or scaled fixed-point with wide accumulators]
    D -- Single --> G{Need more than 7 digits or long accumulations?}
    D -- Double --> H[Use float or double as required]
    G -- No --> I[Use float32 with f-suffixed literals]
    G -- Yes --> J[Use int64 or double accumulators]
    E --> K{Bit-exact reproducibility required?}
    I --> K
    H --> K
    J --> K
    F --> K
    K -- Yes --> L[Prefer fixed-point or strict floating-point flags]
    K -- No --> M[Choose by profiling and maintainability]
```

#### Approximate Cost (Order of Magnitude)

| Operation | Cortex-M0+ (no FPU) | Cortex-M4F |
| --- | --- | --- |
| 32-bit integer add | 1 cycle | 1 cycle |
| 32-bit integer multiply | 1 cycle (fast multiplier option) or up to 32 | 1 cycle |
| 32×32→64 multiply (`SMULL`) | Library routine | 1 cycle |
| Integer divide | Library routine, tens of cycles | 2–12 cycles (`SDIV`/`UDIV`) |
| float32 add / multiply | Software: tens to low hundreds of cycles | About 1 cycle |
| float32 divide / square root | Software: hundreds of cycles | About 14 cycles |

[Inference] These figures are approximate and device-, memory-, and library-dependent. Consult the core's Technical Reference Manual and benchmark on target.

---

### Numerical Error Analysis

#### Fixed-Point Quantization Noise

Rounding to a step $\Delta = 2^{-n}$ produces an error modeled as uniform on $[-\Delta/2, \Delta/2]$, with variance:

$$\sigma_q^{2} = \frac{\Delta^{2}}{12}$$

For a full-scale sinusoid in a $b$-bit signed format, the signal-to-quantization-noise ratio is approximately:

$$\text{SQNR} \approx 6.02\,b + 1.76 \ \text{dB}$$

For $b = 16$ this is about 98 dB. Each added bit buys about 6 dB.

#### Recursive Filters

Fixed-point recursive (IIR) filters have two additional hazards:

- **Coefficient quantization:** poles move, and high-order or narrow-band filters can become unstable. Implement high-order filters as cascaded second-order sections (biquads) instead of one high-order polynomial.
- **Limit cycles and bias:** rounding inside the feedback path can sustain small oscillations or DC offsets. Mitigate with a wider accumulator, round-to-nearest instead of truncation, a wider state variable, or error-feedback noise shaping.

Because biquad coefficients routinely exceed magnitude 1 (a denominator coefficient can approach $\pm 2$), use a format such as Q1.14 for coefficients and Q15 for samples and states:

```c
typedef struct {
    int16_t b0, b1, b2, a1, a2;   /* Q1.14 coefficients (range [-2, 2)); y = ... - a1*y1 - a2*y2 */
    int16_t x1, x2, y1, y2;       /* Q15 state */
} biquad_q15_t;

static inline int16_t biquad_q15_step(biquad_q15_t *f, int16_t x) {
    int64_t acc = (int64_t)f->b0 * x + (int64_t)f->b1 * f->x1 + (int64_t)f->b2 * f->x2
                - (int64_t)f->a1 * f->y1 - (int64_t)f->a2 * f->y2;   /* 14 + 15 = 29 fractional bits */
    acc += (1 \<\< 13);                                                /* round */
    int16_t y = sat16((int32_t)(acc \>\> 14));                         /* back to Q15 */
    f->x2 = f->x1; f->x1 = x;
    f->y2 = f->y1; f->y1 = y;
    return y;
}
```

CMSIS-DSP uses direct form I for its `q15` and `q31` biquads (wide accumulator, single saturation point) and transposed direct form II for `f32`.

#### Floating-Point Accumulation

For $n$ additions, naive summation has a worst-case error bound proportional to $n\,u$, whereas pairwise or compensated summation reduces growth substantially. Choose algorithms by conditioning, not only by precision: a well-conditioned algorithm in binary32 can beat an ill-conditioned one in binary64.

---

### Applications in Robotics and Automation

#### Fixed-Point PID Controller (Q16.16)

Gains are pre-scaled so that `ki` already includes the sample period and `kd` includes $1/T_s$. The derivative acts on the measurement to avoid setpoint kick, and integration is conditionally stopped when the output saturates (anti-windup):

```c
typedef struct {
    q16_16_t kp, ki, kd;        /* Q16.16 */
    q16_16_t integ;             /* integrator state */
    q16_16_t prev_meas;
    q16_16_t out_min, out_max;  /* output limits */
} pid_q16_t;

q16_16_t pid_q16_step(pid_q16_t *p, q16_16_t setpoint, q16_16_t meas) {
    int64_t err_w = (int64_t)setpoint - (int64_t)meas;
    q16_16_t err  = sat32(err_w);

    int64_t pterm = ((int64_t)p->kp * err) >> 16;
    int64_t inew  = (int64_t)p->integ + (((int64_t)p->ki * err) >> 16);
    int64_t dterm = -((((int64_t)p->kd) * ((int64_t)meas - p->prev_meas)) >> 16);
    p->prev_meas  = meas;

    int64_t u = pterm + inew + dterm;
    if (u > p->out_max)      { u = p->out_max; if (err > 0) inew = p->integ; }
    else if (u < p->out_min) { u = p->out_min; if (err < 0) inew = p->integ; }

    p->integ = sat32(inew);
    return (q16_16_t)u;
}
```

#### Field-Oriented Motor Control (Q15)

Currents are normalized per-unit so that $\pm$ full-scale current maps to Q15 $\pm1$. The Clarke transform uses $1/\sqrt{3} \approx 0.57735 \to$ raw $18919$ in Q15; the Park transform rotates by the electrical angle held as a binary angle:

```c
#define Q15_1_OVER_SQRT3  ((int16_t)18919)

typedef struct { int16_t alpha, beta; } ab_t;
typedef struct { int16_t d, q; }        dq_t;

static inline ab_t clarke(int16_t ia, int16_t ib) {
    ab_t o;
    int32_t t = (int32_t)ia + 2 * (int32_t)ib;                     /* needs 32-bit: may exceed int16 */
    o.alpha = ia;
    o.beta  = sat16(((int32_t)Q15_1_OVER_SQRT3 * t + (1 \<\< 14)) \>\> 15);
    return o;
}

static inline dq_t park(ab_t in, uint16_t theta) {
    int32_t s = sin_q15(theta), c = cos_q15(theta);
    dq_t o;
    /* Two Q30 products summed stay below 2^31 for in-range Q15 inputs */
    o.d = sat16(((int32_t)in.alpha * c + (int32_t)in.beta * s + (1 \<\< 14)) \>\> 15);
    o.q = sat16(((int32_t)in.beta  * c - (int32_t)in.alpha * s + (1 \<\< 14)) \>\> 15);
    return o;
}
```

ADC samples (for example 12-bit) map naturally to Q15 by subtracting the offset and left-shifting by 3.

#### Floating-Point Sensor Fusion (Single-Precision FPU)

When an FPU is available, attitude estimation (complementary, Mahony, Madgwick, or Kalman filters) is typically written in `float` for clarity, with constants suffixed `f`:

```c
const float alpha = 0.98f;
angle_deg = alpha * (angle_deg + gyro_dps * dt) + (1.0f - alpha) * accel_angle_deg;
```

Quaternion normalization requires $1/\sqrt{q_0^2+q_1^2+q_2^2+q_3^2}$; use `1.0f / sqrtf(...)` (hardware `VSQRT` on FPv4/v5) or a Newton-refined inverse square root. Keep the quaternion in `float` but integrate long-term quantities (position, heading) with care for the absorption effects described above.

#### Interface Boundaries

Keep the inner control loop in whichever representation fits the target, and convert at boundaries: ADC and encoder counts come in as integers; CAN, SPI, and UART telemetry usually carries scaled integers; ROS and micro-ROS messages use `float32` or `float64`. Do the conversion once at each boundary instead of scattering conversions through the control code.

---

### Testing and Validation

1. **Golden-vector tests:** compare firmware routines against a high-precision reference (Python `float64` or `fractions.Fraction`) on fixed input sets.
2. **Boundary tests:** `INT_MIN`, `INT_MAX`, $(-1)\times(-1)$, zero divisors, NaN and infinity inputs, and values around saturation thresholds.
3. **Sanitizers on host:** build the portable arithmetic core for the PC with `-fsanitize=undefined` to catch signed overflow and invalid shifts that silently wrap on target.
4. **Error budgets:** record maximum absolute error, RMS error, and (for floats) ULP distance versus the reference for each function.
5. **Closed-loop regression:** run the same control scenario in floating-point and fixed-point models and compare tracking error and settling behavior, not only single-function accuracy.

Fixed-point simulation in Python:

```python
import numpy as np

def q15(x):
    return np.clip(np.round(np.asarray(x, dtype=np.float64) * 32768.0), -32768, 32767).astype(np.int32)

def q15_mul(a, b):
    p = (a.astype(np.int64) * b.astype(np.int64) + (1 \<\< 14)) \>\> 15
    return np.clip(p, -32768, 32767).astype(np.int32)

rng = np.random.default_rng(0)
x = rng.uniform(-1, 1, 100_000)
y = rng.uniform(-1, 1, 100_000)

ref = x * y
fx  = q15_mul(q15(x), q15(y)) / 32768.0
err = fx - ref
print("max abs error:", np.max(np.abs(err)))
print("RMS error    :", np.sqrt(np.mean(err ** 2)))
```

The multiplication rounding alone contributes at most half an LSB ($2^{-16}$). Including input quantization, the worst-case end-to-end error is bounded by roughly $3 \cdot 2^{-16} \approx 4.6\times10^{-5}$; the observed maximum is typically smaller [Inference].

---

### Common Pitfalls

- Mixing Q formats without aligning binary points or renormalizing products.
- Computing `(a * b) >> n` in a type too narrow to hold the product.
- Left-shifting negative signed integers (undefined behavior); multiply by a power of two instead.
- Using truncation in recursive filters and integrators, creating DC bias.
- Forgetting the $(-1)\times(-1)$ and `INT_MIN` negation / absolute-value overflow cases.
- Ignoring headroom when summing many products.
- Using `double` literals or math functions on single-precision FPUs.
- Linking objects built with mismatched float ABIs.
- Comparing floats with `==`.
- Accumulating time or position in long-running `float` variables.
- Using `-ffast-math` in code that relies on NaN checks, ordering of operations, or compensated summation.
- Casting out-of-range or NaN floats to integers.
- Calling FPU-using code in latency-critical ISRs without understanding the stacking cost.
- Assuming simulation results are bit-identical to the target.

**Conclusion**

Fixed-point arithmetic trades programmer effort for speed, determinism, and small footprint on integer-only cores; floating-point trades some resources and subtlety for large dynamic range and faster development. The right choice follows from the hardware (FPU presence and precision), the signal ranges and required resolution, reproducibility needs, and real-time deadlines. In either representation, correctness depends on explicit range analysis, a deliberate rounding and overflow policy, and testing against a high-precision reference.

**Related Topics**

- CORDIC algorithms for trigonometric and vector operations
- CMSIS-DSP fixed-point and floating-point kernels
- Digital filter design and second-order-section implementation
- Block floating point and FFT scaling
- Numerical conditioning and stability of estimators (Kalman filters)
- Cortex-M FPU configuration, lazy stacking, and RTOS context switching
- Lookup-table design and interpolation error bounds
- Fixed-point motor control (Clarke/Park transforms, space-vector modulation)
- Reduced-precision formats (half precision, bfloat16, INT8 quantization) for edge inference