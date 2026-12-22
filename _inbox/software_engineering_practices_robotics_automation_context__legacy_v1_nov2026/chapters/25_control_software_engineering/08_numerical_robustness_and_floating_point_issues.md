## Numerical Robustness and Floating Point Issues


### Overview

Control and robotics software performs continuous mathematics (integration, differentiation, matrix inversion, trigonometry, filtering) on finite-precision hardware. **Numerical robustness** is the property that an algorithm produces acceptably accurate results, and fails gracefully rather than catastrophically, despite rounding, truncation, overflow, underflow, and invalid inputs.

Floating-point arithmetic is an approximation of real arithmetic. Most of the time the approximation is invisible. In long-running, closed-loop, safety-relevant systems it becomes visible through drifting integrators, NaN propagation into actuator commands, ill-conditioned Jacobians near singularities, filters that lose stability when discretized, and timestamps that lose resolution after days of uptime.

```mermaid
flowchart TD
    A[Sensor data / Setpoints] --> B[Input validation: NaN, Inf, range]
    B --> C[Numerical core: kinematics, filters, estimators, control law]
    C --> D[Output sanitization: clamp, rate-limit, finite check]
    D --> E[Actuator command]
    C --> F[Error sources]
    F --> F1[Rounding]
    F --> F2[Cancellation]
    F --> F3[Ill-conditioning]
    F --> F4[Overflow / Underflow]
    F --> F5[Accumulated drift]
    D --> G[Fault handler: safe state]
    B --> G
```

**Key Points**

- Floating-point numbers are a finite, non-uniformly spaced subset of the reals; most decimal values (such as 0.1) cannot be represented exactly.
- Errors come from three sources: representation (rounding on input), operation (rounding on each result), and algorithm (truncation, discretization, conditioning).
- The same mathematical formula can be stable or unstable depending on how it is arranged.
- Closed-loop systems amplify, accumulate, or attenuate numerical error depending on loop structure; open-loop integrators accumulate it without bound.
- Every value crossing a trust boundary (sensor, network, file, user) should be validated, and every value leaving toward an actuator should be sanitized.

---

### IEEE 754 Fundamentals

#### Binary Formats

A normalized binary floating-point value is:

$$x = (-1)^s \times 1.m \times 2^{e - \text{bias}}$$

| Format | Total bits | Sign | Exponent | Significand (stored) | Approx. decimal digits | Machine epsilon $\varepsilon$ | Max finite | Min normal |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| binary16 (half) | 16 | 1 | 5 | 10 | ~3.3 | $2^{-10} \approx 9.8\times10^{-4}$ | 65504 | $6.1\times10^{-5}$ |
| binary32 (float) | 32 | 1 | 8 | 23 | ~7.2 | $2^{-23} \approx 1.19\times10^{-7}$ | $3.4\times10^{38}$ | $1.18\times10^{-38}$ |
| binary64 (double) | 64 | 1 | 11 | 52 | ~15.9 | $2^{-52} \approx 2.22\times10^{-16}$ | $1.8\times10^{308}$ | $2.2\times10^{-308}$ |

**Machine epsilon** $\varepsilon$ is the gap between 1.0 and the next representable number. The unit roundoff under round-to-nearest is $u = \varepsilon/2$.

The spacing between adjacent floats scales with magnitude:

$$\text{ulp}(x) \approx \varepsilon\cdot 2^{\lfloor \log_2 |x| \rfloor}$$

This means absolute precision degrades as magnitude grows, while relative precision stays roughly constant. A `float` has an absolute resolution of about 1 unit near $1.7\times10^{7}$, so integers above $2^{24} = 16{,}777{,}216$ cannot all be represented exactly.

#### Special Values

| Value | Created by | Behavior |
| --- | --- | --- |
| $+\infty$, $-\infty$ | Overflow, division of nonzero by zero | Propagates through arithmetic; $\infty - \infty$ yields NaN |
| NaN (quiet) | $0/0$, $\infty-\infty$, $\sqrt{-1}$, invalid conversions | Propagates; **all comparisons with NaN are false except `!=`** |
| Signaling NaN | Hardware/software convention | Intended to raise an invalid-operation exception when used |
| $+0$, $-0$ | Underflow, explicit sign | Compare equal, but $1/{+0}=+\infty$ and $1/{-0}=-\infty$; `atan2(±0, -1)` differs |
| Subnormal (denormal) | Results below min normal | Gradual underflow with reduced precision; can be very slow on some CPUs |

#### Rounding Modes and Exceptions

IEEE 754 defines five exception flags: invalid operation, division by zero, overflow, underflow, and inexact. The default rounding mode is round-to-nearest, ties-to-even. Directed modes (toward zero, toward $\pm\infty$) exist and are used in interval arithmetic.

#### The Standard Model of Floating-Point Arithmetic

Each basic operation $\circ \in \{+,-,\times,\div\}$ satisfies:

$$\text{fl}(a \circ b) = (a \circ b)(1 + \delta), \qquad |\delta| \le u$$

Everything in error analysis follows from this property, provided no overflow or underflow occurs. Note that floating-point addition and multiplication are **commutative but not associative**:

$$(a + b) + c \ne a + (b + c) \quad \text{in general}$$

[Inference] Compilers, vectorization, and multi-threaded reductions may reorder operations, so results may differ across builds, optimization levels, and platforms.

---

### Error Taxonomy

| Error type | Cause | Example |
| --- | --- | --- |
| Representation error | Value not exactly representable | `0.1 + 0.2 != 0.3` |
| Rounding error | Result of an operation rounded to nearest float | Every arithmetic result |
| Catastrophic cancellation | Subtraction of nearly equal numbers exposes earlier rounding error | $\sqrt{x+1}-\sqrt{x}$ for large $x$ |
| Absorption (swamping) | Adding a small number to a large one loses the small one | Accumulating $10^{-8}$ into $10^{8}$ |
| Overflow | Magnitude exceeds max finite | $e^{1000}$ in double |
| Underflow | Magnitude below min normal | Probability products in filters |
| Truncation error | Algorithm approximates a continuous process | Euler integration step |
| Conditioning error | Problem itself amplifies input perturbation | Near-singular matrix inversion |
| Accumulation / drift | Repeated operations compound small errors | Integrators, dead reckoning |

#### Forward Error, Backward Error, and Condition Number

- **Forward error:** $|\hat{y} - y|$, the difference between computed and true output.
- **Backward error:** the smallest perturbation $\Delta x$ such that the computed result is the exact answer for input $x+\Delta x$.
- **Backward stable algorithm:** the computed result is the exact result for a slightly perturbed input, with a perturbation on the order of $u$.

The **condition number** quantifies how sensitive the problem is to input perturbation, independent of algorithm:

$$\kappa_f(x) = \left|\frac{x\,f'(x)}{f(x)}\right|$$

The rule of thumb connecting these:

$$\text{forward error} \lesssim \kappa \times \text{backward error}$$

A backward-stable algorithm applied to an ill-conditioned problem still produces large forward error. Good algorithms cannot rescue ill-conditioned problems; only reformulation or additional information can.

For linear systems $A\mathbf{x}=\mathbf{b}$, with the 2-norm condition number:

$$\kappa(A) = \|A\|\,\|A^{-1}\| = \frac{\sigma_{max}(A)}{\sigma_{min}(A)}$$

A rule of thumb: solving $A\mathbf{x}=\mathbf{b}$ loses about $\log_{10}\kappa(A)$ decimal digits of accuracy. In double precision (about 16 digits), $\kappa \approx 10^{12}$ leaves roughly 4 correct digits.

---

### Classic Floating-Point Pitfalls

#### Equality Comparison

Never compare computed floats with `==`. Use a combined absolute and relative tolerance:

$$|a-b| \le \text{atol} + \text{rtol}\cdot\max(|a|,|b|)$$

A pure relative test fails near zero; a pure absolute test fails at large magnitude. Choose tolerances from the problem's physical scale (for example, 1 micron for position in meters), not from arbitrary constants.

#### Catastrophic Cancellation

Subtracting nearly equal values cancels the leading digits and leaves only the noisy trailing digits.

**Example**

```python
import math

x = 1e12
naive  = math.sqrt(x + 1) - math.sqrt(x)
stable = 1.0 / (math.sqrt(x + 1) + math.sqrt(x))   # algebraically identical

print(f"naive  = {naive:.15e}")
print(f"stable = {stable:.15e}")
```

**Output**

```text
naive  = 4.999982118606567e-07
stable = 4.999999999998750e-07
```

[Inference] Exact trailing digits of the naive result can vary slightly with platform and math library, but the naive form loses roughly five to six significant digits here while the rearranged form stays accurate to full precision.

Common robotics instances:

- **Quadratic formula:** use $q = -\tfrac{1}{2}\big(b + \text{sgn}(b)\sqrt{b^2-4ac}\big)$, then $x_1 = q/a$ and $x_2 = c/q$.
- **Small-angle quantities:** compute $1-\cos\theta$ as $2\sin^2(\theta/2)$; use `expm1(x)` and `log1p(x)` instead of `exp(x)-1` and `log(1+x)` for small $x$.
- **Variance:** $E[x^2]-E[x]^2$ cancels badly for data with large mean; use Welford's algorithm.
- **Angle between vectors:** `acos(dot)` loses accuracy near 0 and $\pi$; prefer `atan2(‖a×b‖, a·b)`.

#### Absorption and Summation

Adding a small term to a large accumulator discards the small term. For a sum of $n$ terms the naive worst-case error bound grows as $O(n\,u)$.

| Summation method | Error bound (relative, worst case) | Cost |
| --- | --- | --- |
| Naive recursive | $\approx (n-1)u$ | $n$ adds |
| Pairwise (tree) | $\approx \log_2(n)\,u$ | $n$ adds |
| Kahan compensated | $\approx 2u + O(nu^2)$ | ~4× flops |
| Neumaier / Klein | Similar or better than Kahan | ~4× flops |
| Higher-precision accumulator (e.g., `double` for `float` data) | Depends on accumulator format | Cheap |

**Kahan summation:**

```python
def kahan_sum(values):
    total = 0.0
    c = 0.0                     # running compensation for lost low-order bits
    for v in values:
        y = v - c
        t = total + y
        c = (t - total) - y     # recovers what was lost in total + y
        total = t
    return total
```

[Inference] Aggressive compiler flags (such as `-ffast-math`) permit algebraic reassociation, which can optimize away the compensation term entirely and make Kahan summation behave like naive summation. Verify per toolchain.

#### Integer Conversion and Overflow

- Converting an out-of-range or NaN float to an integer is undefined behavior in C and C++.
- Signed integer overflow is undefined behavior in C and C++; unsigned overflow wraps modulo $2^n$.
- Encoder counters, tick counters, and timestamps stored in 32 bits wrap in a predictable time. A 1 MHz tick in a `uint32_t` wraps after about 71.6 minutes.

Use wrap-safe differencing for unsigned counters:

```cpp
uint32_t delta = now - previous;   // correct across a single wrap
```

#### Timestamp Precision Loss

A `double` with an epoch-based timestamp of about $1.7\times10^{9}$ seconds has a resolution near 0.24 microseconds, which is adequate; a `float` at that magnitude has a resolution of roughly 128 seconds. Store absolute time as 64-bit integer nanoseconds and compute durations by integer subtraction, converting to float only for the (small) difference.

#### Negative Zero and Sign-Sensitive Functions

`atan2(y, x)` distinguishes `+0` from `-0`; `copysign`, `signbit`, and branch-cut behavior differ for signed zeros. A velocity of `-0.0` is harmless to arithmetic but may print as `-0` or flip a sign-based direction flag.

---

### Conditioning and Stability in Linear Algebra

#### Matrix Inversion Is Rarely the Right Tool

Prefer solving over inverting:

| Task | Avoid | Prefer |
| --- | --- | --- |
| Solve $A\mathbf{x}=\mathbf{b}$ | `inv(A) @ b` | LU with partial pivoting (`solve`) |
| Symmetric positive definite system | `inv(A)` | Cholesky |
| Least squares $\min\|A\mathbf{x}-\mathbf{b}\|$ | Normal equations $A^TA\mathbf{x}=A^T\mathbf{b}$ | QR or SVD |
| Rank-deficient or ill-conditioned | Any direct inverse | SVD / truncated SVD / damped least squares |

Forming the normal equations **squares the condition number**: $\kappa(A^TA)=\kappa(A)^2$. A problem with $\kappa(A)=10^{8}$ becomes $10^{16}$, which exhausts double precision.

#### Gaussian Elimination and Pivoting

Without pivoting, a small pivot produces huge multipliers and catastrophic error growth. Partial pivoting (row exchanges) is the standard stabilization; complete pivoting is more robust and rarely needed. Never write elimination without pivoting for general matrices.

#### Jacobian Singularities and Damped Least Squares

For velocity-level inverse kinematics $\dot{\mathbf{q}}=J^{-1}\dot{\mathbf{x}}$, the Jacobian becomes singular at kinematic singularities and $\|J^{-1}\|\to\infty$, so small task-space velocities demand huge joint velocities. Robust options:

**Damped least squares (Levenberg–Marquardt style):**

$$\dot{\mathbf{q}} = J^{T}\left(JJ^{T} + \lambda^{2} I\right)^{-1}\dot{\mathbf{x}}$$

**SVD-based form with damping per singular value:**

$$\dot{\mathbf{q}} = \sum_i \frac{\sigma_i}{\sigma_i^2+\lambda^2}\,\mathbf{v}_i\,\mathbf{u}_i^{T}\,\dot{\mathbf{x}}$$

The damping factor $\lambda$ trades tracking accuracy for bounded joint velocity; it is often scheduled to increase as $\sigma_{min}$ decreases. Monitor the **manipulability** $w=\sqrt{\det(JJ^T)}$ or $\sigma_{min}(J)$ to detect approach to singularity.

**Example**

```python
import numpy as np

def damped_pinv_step(J, xdot, sigma_thresh=1e-2, lam_max=0.1):
    U, S, Vt = np.linalg.svd(J, full_matrices=False)
    s_min = S[-1]
    # Smoothly increase damping as the smallest singular value shrinks
    if s_min >= sigma_thresh:
        lam2 = 0.0
    else:
        lam2 = (1.0 - (s_min / sigma_thresh) ** 2) * lam_max ** 2
    scale = S / (S**2 + lam2)
    return Vt.T @ (scale * (U.T @ xdot))
```

#### Covariance Matrices in Estimators

The Kalman filter covariance $P$ must stay symmetric and positive semi-definite. Floating-point error in the standard update $P \leftarrow (I-KH)P$ can destroy both properties over many iterations. Remedies:

| Technique | Description |
| --- | --- |
| Joseph form | $P^{+}=(I-KH)P(I-KH)^T+KRK^T$; preserves symmetry and positive semi-definiteness more reliably |
| Symmetrization | Periodically set $P \leftarrow \tfrac{1}{2}(P+P^T)$ |
| Square-root filtering | Propagate a Cholesky factor $S$ with $P=SS^T$ using QR updates; effectively doubles numerical precision for the covariance |
| UD factorization (Bierman–Thornton) | Propagate $U$ and $D$ factors of $P=UDU^T$ |
| Eigenvalue floor / diagonal inflation | Clamp minimum eigenvalues or add a small diagonal term |
| Avoid explicit inverse in gain | Compute $K = P H^T S^{-1}$ by solving a linear system, not by inverting $S$ |

---

### Rotations and Pose Representations

Rotation matrices and quaternions drift from their constraint manifolds under repeated multiplication or integration.

| Representation | Constraint | Drift symptom | Repair |
| --- | --- | --- | --- |
| Rotation matrix | $R^TR=I$, $\det R=+1$ | Non-orthogonal, scaled, or sheared frame | Re-orthonormalize via SVD ($R=UV^T$) or QR/Gram-Schmidt |
| Unit quaternion | $\|\mathbf{q}\|=1$ | Norm drifts away from 1 | Normalize every update |
| Euler angles | None, but singular | Gimbal lock at pitch $\pm 90^\circ$; angle wrapping discontinuities | Avoid for integration; use quaternions or rotation matrices |

**Nearest rotation via SVD** (Procrustes): for a drifted matrix $M = U\Sigma V^T$,

$$R = U\,\mathrm{diag}\big(1,1,\det(UV^T)\big)\,V^T$$

The determinant correction avoids returning a reflection.

**Angle handling pitfalls:**

- Wrap angle differences into $(-\pi,\pi]$ before using them as errors: `atan2(sin(d), cos(d))`. A setpoint step from $179^\circ$ to $-179^\circ$ should be a $2^\circ$ error, not $358^\circ$.
- `acos` and `asin` arguments computed numerically can fall slightly outside $[-1,1]$ (for example, 1.0000000000000002), producing NaN. Clamp the argument first.
- Extract axis-angle and logarithm maps with care near $\theta=0$ (use Taylor series for $\sin\theta/\theta$) and near $\theta=\pi$ (the axis becomes numerically ill-defined).

```python
import math

def safe_acos(x):
    return math.acos(max(-1.0, min(1.0, x)))

def wrap_to_pi(a):
    return math.atan2(math.sin(a), math.cos(a))

def sinc_safe(x):
    # sin(x)/x with a series fallback near zero
    if abs(x) < 1e-4:
        return 1.0 - x*x/6.0 + x**4/120.0
    return math.sin(x) / x
```

Quaternion interpolation (SLERP) divides by $\sin\theta$; fall back to normalized linear interpolation when $\theta$ is small, and negate one quaternion when $\mathbf{q}_0\cdot\mathbf{q}_1<0$ to take the short arc.

---

### Numerical Integration and Discretization

#### Integration Error and Step Size

| Method | Local error | Global error | Stability notes |
| --- | --- | --- | --- |
| Explicit (forward) Euler | $O(h^2)$ | $O(h)$ | Conditionally stable; can gain energy in oscillators |
| Semi-implicit (symplectic) Euler | $O(h^2)$ | $O(h)$ | Better energy behavior for mechanical systems |
| Trapezoidal / Tustin | $O(h^3)$ | $O(h^2)$ | A-stable; maps left half-plane to unit disk |
| Runge–Kutta 4 | $O(h^5)$ | $O(h^4)$ | Good accuracy for non-stiff systems |
| Backward (implicit) Euler | $O(h^2)$ | $O(h)$ | Unconditionally stable, numerically damping |

For stiff dynamics (very different time scales, such as contact or motor electrical dynamics), explicit methods require tiny steps; implicit or exponential integrators are preferred.

Total error is the sum of truncation error (decreasing with $h$) and rounding error (increasing as $h$ decreases, because there are more steps). There is an optimal step size; making $h$ arbitrarily small does not improve accuracy.

#### Controller Discretization

Discretizing a continuous controller can destroy stability or alter its frequency response.

| Method | Mapping | Notes |
| --- | --- | --- |
| Forward Euler | $s \approx (z-1)/T_s$ | Can map stable poles to unstable ones if $T_s$ is large |
| Backward Euler | $s \approx (z-1)/(zT_s)$ | Preserves stability; adds numerical damping |
| Tustin (bilinear) | $s \approx \tfrac{2}{T_s}\tfrac{z-1}{z+1}$ | Preserves stability; warps frequencies; use prewarping at a critical frequency |
| Matched pole-zero | Maps poles and zeros by $z=e^{sT_s}$ | Good match for low-order compensators |

**Digital filter implementation structure matters.** High-order transfer functions implemented in direct form have coefficients that are extremely sensitive to rounding, so poles can move outside the unit circle.

- Factor high-order filters into **second-order sections (biquads)** in cascade.
- Prefer **Direct Form II Transposed** for floating-point implementations.
- For narrow-band low-frequency filters at high sample rates, poles cluster near $z=1$ and coefficients like $1-a$ lose precision; use state-space or delta-operator forms, or higher precision.
- In single precision, a filter with a cutoff far below the sample rate (for example, 1 Hz at 10 kHz) is particularly vulnerable.

```python
# Prefer SOS (second-order sections) over (b, a) for high-order filters
from scipy import signal
sos = signal.butter(8, 0.01, output="sos")   # cascaded biquads, numerically robust
# y = signal.sosfilt(sos, x)
```

#### Numerical Differentiation

Differentiating a noisy or quantized signal amplifies noise: a finite difference $\dot{x}_k\approx (x_k-x_{k-1})/T_s$ has noise variance proportional to $\sigma_x^2/T_s^2$. Mitigations:

- Use a filtered derivative: $\dfrac{N s}{1+ s N / \,\omega_f}$-style structures with a bandwidth limit.
- Use a model-based observer or Kalman filter to estimate velocity.
- Have the drive or encoder interface supply velocity directly.
- For derivative action in PID, differentiate the **measurement**, not the error, to avoid derivative kick on setpoint steps.

The truncation-versus-rounding trade-off for a finite-difference derivative with step $h$ gives an optimal step near $h\approx\sqrt{\varepsilon}\,|x|$ for forward differences and $\varepsilon^{1/3}|x|$ for central differences.

#### Integrator Windup and Drift

Open-loop integration of biased measurements (gyro to angle, accelerometer to velocity) drifts without bound. A bias $b$ integrated over time $t$ yields error $bt$, and double integration yields $\tfrac{1}{2}bt^{2}$. Numerical error compounds this. Remedies include complementary or Kalman filtering with absolute references, leaky integrators, and zero-velocity updates.

Control-loop integrators also need **anti-windup** (conditional integration or back-calculation) so that the integrator state does not grow without bound while the actuator saturates. Bound all integrator states explicitly.

---

### Precision Selection: Float vs. Double

| Consideration | `float` (32-bit) | `double` (64-bit) |
| --- | --- | --- |
| Precision | ~7 digits | ~16 digits |
| Memory / bandwidth | Half | Full |
| SIMD throughput | 2× lanes per vector | Baseline |
| GPU throughput | Often much higher | Often much lower on consumer GPUs |
| Embedded MCU without double-precision FPU | Hardware-fast | Software-emulated (slow) |
| Safe for | Neural-network inference, image processing, local computations | Kinematics chains, estimators, global coordinates, long integrations |

Guidance:

- Use `double` by default for kinematics, dynamics, filters, and estimators unless measurement shows a real constraint.
- When `float` is required, use **local coordinates** (positions relative to a nearby origin) rather than large global coordinates. A float at 10 km from the origin has a resolution of roughly 1 mm.
- Accumulate in higher precision than the data (`float` data, `double` accumulator).
- Keep constants and intermediate computations of mixed expressions in consistent types; on C and C++, an unsuffixed literal like `0.1` is a `double` and silently promotes a `float` expression.
- Mixed precision (low-precision compute with high-precision correction, such as iterative refinement) can recover accuracy where the algorithm supports it.

[Inference] Whether single precision suffices for a given controller depends on bandwidth, sample rate, state magnitude, and conditioning; validate by comparing against a double-precision reference on representative data.

---

### Defensive Programming for Numerical Code

#### Validation at Boundaries

```cpp
#include <cmath>
#include <algorithm>

inline bool is_finite_vec(const double* v, int n) {
    for (int i = 0; i < n; ++i)
        if (!std::isfinite(v[i])) return false;
    return true;
}

inline double clamp(double x, double lo, double hi) {
    // NaN fails both comparisons; handle it explicitly rather than letting it pass
    if (std::isnan(x)) return 0.0;               // or trigger a fault, per safety policy
    return std::min(std::max(x, lo), hi);
}

// Output sanitization before sending to a drive
struct Command { double torque; };

bool sanitize(Command& c, double limit, double prev, double max_step) {
    if (!std::isfinite(c.torque)) return false;                 // report fault
    c.torque = std::clamp(c.torque, -limit, limit);
    c.torque = std::clamp(c.torque, prev - max_step, prev + max_step); // rate limit
    return true;
}
```

Important subtlety: `std::min`/`std::max` and chained comparisons have implementation-specific NaN behavior, so a NaN can sail through a clamp. Test explicitly with `isfinite`/`isnan` first.

#### NaN and Infinity Propagation

A single NaN contaminates every downstream value. In a feedback loop, a NaN state never recovers, because every future state depends on it. Strategies:

- **Fail fast in development:** enable floating-point traps (for example, `feenableexcept(FE_INVALID | FE_DIVBYZERO | FE_OVERFLOW)` on glibc) in tests and simulation to locate the first bad operation.
- **Fail safe in production:** check finiteness at module outputs; on violation, hold the last good value or transition to a safe state, and latch a fault.
- **Reset estimator state** when NaNs are detected rather than continuing with corrupt state.
- Do not rely on `if (x == x)` idioms under `-ffast-math`; the compiler may assume NaNs cannot occur.

#### Division and Normalization Guards

```python
def safe_normalize(v, eps=1e-12):
    n = (sum(c*c for c in v)) ** 0.5
    if n < eps:
        raise ValueError("degenerate vector")   # or return a defined default axis
    return [c / n for c in v]
```

Choose `eps` relative to the expected scale of the problem. For norms, a robust form is `hypot` (or scaling by the max element) to avoid overflow/underflow in intermediate squares: `hypot(x, y)` computes $\sqrt{x^2+y^2}$ without intermediate overflow.

#### Common Safe Replacements

| Unsafe | Safer |
| --- | --- |
| `sqrt(x*x + y*y)` | `hypot(x, y)` |
| `exp(x) - 1` | `expm1(x)` |
| `log(1 + x)` | `log1p(x)` |
| `acos(d)` (unclamped) | `acos(clamp(d, -1, 1))` |
| `a/b` | Guard `abs(b) < eps` per physical scale |
| `sum(x)/n` for large `n` | Pairwise/Kahan sum, or streaming mean |
| `x*y*z` of many terms (probabilities) | Sum of logs (log-domain) |
| `inv(A) @ b` | `solve(A, b)` |
| `sin(x)/x` | Series fallback near 0 |
| `(1 - cos(x))` small $x$ | `2*sin(x/2)**2` |

#### Log-Domain and Scaling

Products of many small probabilities (particle filters, HMMs, occupancy grids) underflow. Work with log-probabilities and use the **log-sum-exp** trick:

$$\log\sum_i e^{x_i} = m + \log\sum_i e^{x_i - m}, \qquad m=\max_i x_i$$

Similarly, non-dimensionalize or scale state variables so entries have comparable magnitudes (for example, avoid mixing meters and micro-radians in one covariance matrix without scaling), which improves conditioning of matrices built from them.

---

### Determinism, Reproducibility, and Platform Variation

Floating-point results can differ between runs or machines because of:

| Source | Effect |
| --- | --- |
| Compiler optimization / `-ffast-math` | Reassociation, reciprocal approximation, assumes no NaN/Inf; can change results and break checks |
| Fused multiply-add (FMA) contraction | Single rounding for `a*b+c` instead of two; results differ from non-FMA builds |
| x87 extended-precision registers (legacy 32-bit builds) | Intermediate values held at 80 bits; results depend on register spilling |
| SIMD vectorization of reductions | Different summation order |
| Multi-threaded reductions | Non-deterministic order of partial sums |
| Math library implementations | `sin`, `exp`, `pow` may differ in the last ulp across libm versions |
| Denormal handling (flush-to-zero / denormals-are-zero) | Tiny values become zero; changes behavior and speed |
| Different CPU architectures / GPU | Different rounding for transcendental functions |

Practices:

- Do not expect bit-for-bit equality across platforms; test with tolerances.
- If reproducibility is required (record and replay, distributed simulation lock-step, certification), fix the compiler, flags, FMA policy, and libm, avoid thread-order-dependent reductions, and consider deterministic reduction order.
- Avoid `-ffast-math` in control code unless every consequence is understood; prefer targeted flags (for example, `-fno-math-errno` or `-fno-trapping-math` with justification).
- Use fixed-step, fixed-order integration in the real-time loop and avoid data-dependent iteration counts where determinism matters.

#### Denormals and Real-Time Performance

Subnormal arithmetic can be much slower than normal arithmetic on many CPUs (cases of tens to hundreds of cycles per operation have been reported), which threatens real-time deadlines when filter states decay toward zero (IIR tails, exponentially decaying integrators). Mitigations: enable flush-to-zero and denormals-are-zero modes (for example, via `_MM_SET_FLUSH_ZERO_MODE` and `_MM_SET_DENORMALS_ZERO_MODE` on x86), or add a tiny DC offset or dither to filter state. [Inference] Magnitude of the slowdown depends on CPU microarchitecture; measure on target hardware.

---

### Fixed-Point Arithmetic

Microcontrollers without an FPU, FPGAs, and some high-rate current loops use fixed-point. A value in **Qm.n** format stores an integer scaled by $2^{n}$.

| Concern | Guidance |
| --- | --- |
| Range vs. resolution | Choose $m$ and $n$ from worst-case magnitude and required resolution |
| Multiplication | Product of two Q15 values is Q30; shift right to rescale, with rounding |
| Overflow | Use saturating arithmetic for control signals; wrapping overflow flips sign and can drive actuators the wrong way |
| Accumulators | Use a wider accumulator (for example, 32-bit for 16-bit MAC, 64-bit for 32-bit) |
| Rounding | Round-to-nearest rather than truncation to avoid a systematic bias of half an LSB per operation |
| Limit cycles | Quantization in recursive filters can produce persistent small oscillations (limit cycles) or dead bands |
| Scaling | Document the scale of every signal; mismatched Q-formats are a frequent source of bugs |

```c
#include <stdint.h>

// Q15 saturating multiply with rounding
static inline int16_t q15_mul_sat(int16_t a, int16_t b) {
    int32_t p = (int32_t)a * (int32_t)b;        // Q30
    p += (1 \<\< 14);                              // round to nearest
    p \>\>= 15;                                    // back to Q15
    if (p >  32767) p =  32767;
    if (p < -32768) p = -32768;
    return (int16_t)p;
}
```

Note that right-shifting negative signed integers is implementation-defined in C (arithmetic shift in practice on most compilers); document and test this assumption.

---

### Testing Numerical Code

| Technique | Purpose |
| --- | --- |
| Reference comparison | Compare against a higher-precision or symbolic reference (`mpmath`, long double, quad precision) |
| Tolerance-based assertions | Use relative + absolute tolerances (`pytest.approx`, `numpy.testing.assert_allclose`) |
| Property-based testing | Assert invariants over random inputs: `R^T R = I`, `‖q‖ = 1`, symmetry of $P$, round-trip `fk(ik(x)) ≈ x` |
| Edge-case suites | Zero, denormal, `±inf`, NaN, `±0`, max/min finite, near-singular, near-parallel, repeated values |
| Condition-number sweeps | Run across a range of conditioning to find where accuracy breaks down |
| Long-duration soak tests | Run integrators, filters, and estimators for hours or simulated days to expose drift |
| Float-precision shadow runs | Run the same code in `float` and `double` and bound the divergence |
| Sanitizer / trap builds | Enable FP exceptions in simulation to catch first-occurrence invalid operations |
| Monte-Carlo perturbation | Perturb inputs by a few ulps and measure output variation (empirical conditioning) |

```python
import numpy as np
import pytest

def random_rotation(rng):
    q = rng.normal(size=4)
    q /= np.linalg.norm(q)
    w, x, y, z = q
    return np.array([
        [1-2*(y*y+z*z), 2*(x*y-z*w),   2*(x*z+y*w)],
        [2*(x*y+z*w),   1-2*(x*x+z*z), 2*(y*z-x*w)],
        [2*(x*z-y*w),   2*(y*z+x*w),   1-2*(x*x+y*y)],
    ])

def test_rotation_drift_and_repair():
    rng = np.random.default_rng(0)
    R = np.eye(3)
    step = random_rotation(rng) @ np.eye(3)
    for _ in range(100_000):
        R = R @ step                     # repeated multiplication accumulates error
    drift = np.linalg.norm(R.T @ R - np.eye(3))
    U, _, Vt = np.linalg.svd(R)
    R_fixed = U @ np.diag([1, 1, np.linalg.det(U @ Vt)]) @ Vt
    fixed = np.linalg.norm(R_fixed.T @ R_fixed - np.eye(3))
    assert fixed < 1e-12
    assert np.isclose(np.linalg.det(R_fixed), 1.0, atol=1e-12)
    # drift may be small or large depending on the step; the repair must always work
    assert fixed <= drift + 1e-12
```

**Debugging workflow when results look wrong:**

```mermaid
flowchart TD
    A[Suspect numerical issue] --> B{NaN or Inf appears?}
    B -- Yes --> C[Enable FP traps; find first invalid operation]
    B -- No --> D{Result differs between float and double?}
    D -- Yes --> E[Precision-sensitive: check cancellation, conditioning, accumulation]
    D -- No --> F{Result differs across builds or platforms?}
    F -- Yes --> G[Check fast-math, FMA, reduction order, libm]
    F -- No --> H{Error grows with time?}
    H -- Yes --> I[Drift: integrator bias, unnormalized state, absorption]
    H -- No --> J[Check algorithm conditioning with condition number and perturbation test]
```

---

### Control-Software-Specific Practices

| Area | Practice |
| --- | --- |
| Time base | Use monotonic integer clocks; compute $\Delta t$ by integer subtraction; reject non-positive or implausibly large $\Delta t$ before dividing by it |
| Sensor input | Reject NaN/Inf, out-of-range, and stale data; apply plausibility checks against physical limits |
| Division by $\Delta t$ | Guard against $\Delta t\approx 0$ (duplicate timestamps) when computing velocity or derivative terms |
| State machines | Do not use float equality as a transition condition; use thresholds with hysteresis |
| Integrator state | Bound it explicitly; reset on mode changes |
| Setpoint wrap | Wrap angular errors; unwrap encoder angles into continuous multi-turn representation using 64-bit integers or unwrap logic |
| Output stage | Clamp and rate-limit all actuator commands; verify finiteness; define behavior on violation |
| Estimator health | Monitor covariance symmetry, eigenvalue floor, innovation magnitude, and normalized innovation squared |
| Logging | Log condition number or minimum singular value, covariance trace, and fault flags to diagnose numerical degradation offline |
| Units | Use SI units internally and consider type-safe unit libraries to prevent scale errors |
| Configuration | Treat tolerances (epsilons) as named, documented constants tied to physical meaning |

**Comparison with hysteresis, not equality:**

```cpp
// Instead of: if (position == target) { ... }
bool at_target(double pos, double target, double tol_enter, double tol_exit, bool was_at) {
    double err = std::fabs(pos - target);
    return was_at ? (err <= tol_exit) : (err <= tol_enter);   // tol_exit > tol_enter
}
```

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| `==` on floats | Intermittent logic failures | Tolerance-based comparison; hysteresis |
| Unguarded `acos`/`asin`/`sqrt` argument | NaN from rounding past $\pm1$ or below 0 | Clamp argument first |
| Normal equations for least squares | Squared condition number; lost accuracy | QR/SVD |
| Explicit matrix inverse | Slower and less accurate | Solve factorized systems |
| Unnormalized quaternions / drifting rotation matrices | Skewed or scaled frames | Normalize or re-orthonormalize |
| Euler angles for integration | Gimbal lock, wrap discontinuities | Quaternions/rotation matrices; wrap errors |
| Using `float` timestamps | Resolution collapse over uptime | 64-bit integer nanoseconds |
| High-order direct-form IIR filters | Pole drift, instability | Second-order sections |
| `-ffast-math` in control code | Silent NaN handling and reassociation changes | Avoid, or scope narrowly and test |
| Differentiating noisy measurements directly | Noise amplification | Filtered derivative or observer |
| Naive long summation | Absorption/accumulated error | Pairwise or compensated summation |
| Singular Jacobian inversion | Joint velocity spikes | Damped least squares; singularity monitoring |
| Covariance update $(I-KH)P$ | Loss of symmetry/positive definiteness | Joseph form, square-root filter |
| Clamp that lets NaN pass | NaN reaches the actuator | Check `isfinite` before clamping |
| Denormal values in IIR tails | Latency spikes | Flush-to-zero mode; dither |
| Implicit float-to-int casts | Undefined behavior on overflow/NaN | Range-check then cast |
| Unsigned counter differences written as signed | Wrong delta at wrap | Unsigned subtraction |
| Hard-coded epsilons ignoring scale | False positives or negatives | Scale-aware tolerances with physical units |
| Fixed-point wraparound on overflow | Sign flip to actuator | Saturating arithmetic |
| Assuming bitwise identical results across platforms | Flaky tests and replay mismatch | Tolerance-based tests; pinned toolchain when bitwise needed |

---

**Conclusion**

Numerical robustness is an engineering discipline, not an afterthought. Floating-point arithmetic is a precise but finite approximation of real arithmetic, and its errors behave predictably once you know the model: relative rounding error bounded by unit roundoff, cancellation exposing earlier errors, absorption discarding small terms, and conditioning amplifying perturbations. Robust control software chooses numerically stable formulations (QR over normal equations, solve over invert, second-order sections over direct-form filters, Joseph-form or square-root covariance updates), stabilizes constrained quantities (re-normalizing quaternions, re-orthonormalizing rotations), manages singularities with damping, and uses integer time bases. Defensive layers validate inputs, sanitize outputs, trap or latch NaN conditions, and bound integrators. Verification combines tolerance-based tests, property checks, precision shadow runs, edge-case suites, and long-duration soak tests, backed by awareness of compiler and platform effects on reproducibility.

---

**Related Topics**

- IEEE 754-2019 details: rounding modes, exception handling, and decimal formats
- Interval arithmetic and verified numerics
- Backward error analysis and condition number estimation (LAPACK `rcond`)
- Square-root and UD Kalman filtering implementations
- Lie group integration on $SO(3)$ and $SE(3)$ (exponential and logarithm maps)
- Singularity-robust inverse kinematics and null-space control
- Digital filter design: biquad cascades, delta-operator realizations, limit-cycle analysis
- Fixed-point controller design and quantization effects on stability
- Mixed-precision and iterative refinement methods
- Deterministic simulation and bitwise reproducible floating-point builds
- Floating-point exception handling and trap configuration in real-time systems
- Property-based testing and fuzzing for numerical libraries
- Numerical optimization conditioning (scaling, preconditioning, trust regions)