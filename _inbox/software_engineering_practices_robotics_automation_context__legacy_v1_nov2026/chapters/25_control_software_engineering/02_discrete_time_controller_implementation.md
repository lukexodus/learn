## Discrete Time Controller Implementation


Discrete-time controller implementation is the process of turning a continuous-time control design (or a controller designed directly in the discrete domain) into code that runs on a digital processor at a fixed sample period $T_s$. The code reads sampled measurements, computes a control law with finite-precision arithmetic, and holds the output constant between samples. Sampling, quantization, computational delay, and numerical representation all alter the behavior of the closed loop relative to the ideal continuous design, so each must be modeled and handled explicitly.

### Core Concepts

- **Sampling**: Measuring a continuous signal $y(t)$ at instants $t = kT_s$, giving the sequence $y_k = y(kT_s)$.
- **Zero-order hold (ZOH)**: A digital-to-analog stage that holds the command $u_k$ constant over $[kT_s, (k+1)T_s)$. A ZOH adds an effective delay of about $T_s/2$ to the continuous-time signal.
- **Sample rate**: $f_s = 1/T_s$. It must be high enough relative to the closed-loop bandwidth and plant dynamics.
- **Aliasing**: Frequency content above the Nyquist frequency $f_s/2$ folds into lower frequencies. It is prevented by an analog anti-aliasing filter ahead of the ADC, or by oversampling plus digital decimation.
- **Quantization**: The finite resolution of ADCs, DACs, PWM timers, and encoders, plus finite-word-length arithmetic in the controller.
- **Computational delay**: The time between sampling the input and updating the output. It adds phase lag, and a fixed one-sample delay is a common and deterministic design choice.
- **Jitter**: Variation in the actual sampling instant. It acts as noise and parameter uncertainty.
- **The $z$-domain**: The discrete analog of the Laplace domain. The variable $z = e^{sT_s}$ maps the left half of the $s$-plane to the inside of the unit circle.

### Discrete-Time Signals and the z-Transform

A discrete-time controller is a difference equation. Its transfer function is a ratio of polynomials in $z$:

$$C(z) = \frac{U(z)}{E(z)} = \frac{b_0 + b_1 z^{-1} + \dots + b_m z^{-m}}{1 + a_1 z^{-1} + \dots + a_n z^{-n}}$$

This corresponds to the difference equation:

$$u_k = -a_1 u_{k-1} - \dots - a_n u_{k-n} + b_0 e_k + b_1 e_{k-1} + \dots + b_m e_{k-m}$$

**Stability criterion**: A discrete-time linear system is asymptotically stable if all poles of its closed-loop transfer function lie strictly inside the unit circle, $|z_i| < 1$.

**Pole mapping**: A continuous pole $s_i$ maps to a discrete pole $z_i = e^{s_i T_s}$ under exact (ZOH step-invariant) discretization of the plant. Fast poles ($|s_i| T_s$ large) map close to the origin, and slow poles map close to $z = 1$.

### Discretization Methods

When a controller is designed in the continuous domain as $C(s)$, it must be converted to $C(z)$. The main methods:

| Method | Substitution | Properties |
| --- | --- | --- |
| Forward Euler | $s \approx \dfrac{z-1}{T_s}$ | Simple, but can map stable poles to unstable ones. Only acceptable for $T_s$ much smaller than the fastest time constant |
| Backward Euler | $s \approx \dfrac{z-1}{zT_s}$ | Always maps stable poles to stable poles. Adds some damping distortion |
| Tustin (bilinear) | $s \approx \dfrac{2}{T_s}\dfrac{z-1}{z+1}$ | Preserves stability, maps the entire left half-plane into the unit disk. Frequency warping occurs |
| Tustin with prewarping | Same, with $s \approx \dfrac{\omega_0}{\tan(\omega_0 T_s/2)}\dfrac{z-1}{z+1}$ | Matches the frequency response exactly at one chosen frequency $\omega_0$ |
| Zero-order hold (step invariant) | $C(z) = (1-z^{-1})\,\mathcal{Z}\!\left\{\dfrac{C(s)}{s}\right\}$ | Exact for piecewise-constant inputs |
| Pole-zero matching | Map poles and zeros by $z = e^{sT_s}$, then match DC gain | Good for lead/lag and notch filters, requires care with zeros at infinity |

**Frequency warping in Tustin**: The bilinear transform compresses the entire continuous frequency axis into $[0, \pi/T_s]$. The relationship between the continuous frequency $\omega_a$ and the discrete frequency $\omega_d$ is:

$$\omega_a = \frac{2}{T_s}\tan\!\left(\frac{\omega_d T_s}{2}\right)$$

For $\omega_d T_s \ll 1$, warping is negligible. Near Nyquist, it is severe, so prewarp critical frequencies such as notch centers.

**Example: first-order low-pass filter** $F(s) = \dfrac{\omega_c}{s + \omega_c}$.

- Backward Euler gives $y_k = \alpha y_{k-1} + (1-\alpha)x_k$ with $\alpha = \dfrac{1}{1 + \omega_c T_s}$.
- Exact ZOH gives $y_k = \alpha y_{k-1} + (1-\alpha)x_k$ with $\alpha = e^{-\omega_c T_s}$.
- Tustin gives $y_k = \dfrac{2-\omega_c T_s}{2+\omega_c T_s}y_{k-1} + \dfrac{\omega_c T_s}{2+\omega_c T_s}(x_k + x_{k-1})$.

(svg_diagram) Sampled-data control loop:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 880 250" width="880" height="250" role="img" fill="none" stroke="currentColor" stroke-width="1.5" font-family="sans-serif" font-size="13">
<title>Sampled-Data Control Loop (svg_diagram)</title>
<text x="20" y="26" fill="currentColor" stroke="none" font-size="15" font-weight="bold">Sampled-Data Control Loop (svg_diagram)</text>

<text x="6" y="94" fill="currentColor" stroke="none">r[k]</text>

<line x1="40" y1="100" x2="57" y2="100" marker-end="url(#arr2)" />

<circle cx="70" cy="100" r="12" />

<text x="52" y="96" fill="currentColor" stroke="none" font-size="11">+</text>

<text x="76" y="126" fill="currentColor" stroke="none" font-size="11">−</text>

<line x1="82" y1="100" x2="119" y2="100" marker-end="url(#arr2)" />

<text x="92" y="92" fill="currentColor" stroke="none" font-size="11">e[k]</text>

<rect x="120" y="70" width="140" height="60" rx="4" />
<text x="135" y="96" fill="currentColor" stroke="none">Digital Controller</text>
<text x="168" y="114" fill="currentColor" stroke="none" font-size="11">C(z)</text>
<line x1="260" y1="100" x2="299" y2="100" marker-end="url(#arr2)" />
<text x="266" y="92" fill="currentColor" stroke="none" font-size="11">u[k]</text>
<rect x="300" y="70" width="90" height="60" rx="4" />
<text x="326" y="96" fill="currentColor" stroke="none">DAC +</text>
<text x="330" y="114" fill="currentColor" stroke="none">ZOH</text>
<line x1="390" y1="100" x2="429" y2="100" marker-end="url(#arr2)" />
<text x="396" y="92" fill="currentColor" stroke="none" font-size="11">u(t)</text>
<rect x="430" y="70" width="110" height="60" rx="4" />
<text x="446" y="96" fill="currentColor" stroke="none">Actuator +</text>
<text x="458" y="114" fill="currentColor" stroke="none">Plant G(s)</text>
<line x1="540" y1="100" x2="800" y2="100" marker-end="url(#arr2)" />
<text x="806" y="104" fill="currentColor" stroke="none">y(t)</text>
<polyline points="640,100 640,190 480,190" marker-end="url(#arr2)" />
<rect x="340" y="165" width="140" height="50" rx="4" />
<text x="352" y="188" fill="currentColor" stroke="none">Anti-alias filter</text>
<text x="362" y="205" fill="currentColor" stroke="none" font-size="11">+ ADC (T_s)</text>
<polyline points="340,190 70,190 70,113" marker-end="url(#arr2)" />
<text x="170" y="182" fill="currentColor" stroke="none" font-size="11">y[k]</text>
</svg>

### Choosing the Sample Rate

Rules of thumb (verify against your own plant and delay budget):

- Sample at roughly 10 to 30 times the desired closed-loop bandwidth, so $f_s \approx 10\,f_{bw}$ to $30\,f_{bw}$. A common guideline is $T_s \approx 0.05$ to $0.15$ of the dominant closed-loop rise time or time constant.
- The sample-and-hold plus computation delay adds phase lag at the crossover frequency $\omega_c$ of approximately:

$$\Delta\phi \approx -\omega_c\left(\frac{T_s}{2} + T_{comp}\right)$$

- Budget this lag against the phase margin. For example, a loop with $\omega_c = 2\pi \cdot 100$ rad/s and $T_s = 1$ ms, with one full sample of compute delay, loses roughly $\omega_c \cdot 1.5\,T_s \approx 0.94$ rad $\approx 54^\circ$. That is a large fraction of a typical phase margin, so a faster rate or lower bandwidth may be needed.
- Faster is not always better. Higher rates amplify derivative noise, shrink the numerical difference between consecutive samples (hurting finite-precision integrators and differentiators), and raise CPU load.

### Delay Modeling

The loop includes several delay sources:

1. **ZOH delay**: effectively $T_s/2$.
2. **Computation delay**: $T_{comp}$, the time from sampling to the output update.
3. **Transport and bus delay**: sensor conversion, fieldbus cycle, communication latency.

A common deterministic design is to **sample at the start of tick $k$, compute during the tick, and apply the output at the start of tick $k+1$**. This is a fixed one-sample delay with no jitter, which can be modeled by an extra $z^{-1}$ in the loop:

$$L(z) = C(z)\,z^{-1}\,G_{zoh}(z)$$

A fixed delay is easier to compensate than a variable one, so prefer constant-delay architectures. Where this delay is too costly, designers shorten computation with optimized code, hardware-triggered ADC/PWM synchronization, or state-prediction (Smith-predictor-style) compensation.

### The Discrete PID Controller

The continuous PID with derivative filter is:

$$U(s) = K_p\left(1 + \frac{1}{T_i s} + \frac{T_d s}{1 + T_d s/N}\right)E(s)$$

Common discrete forms, written with $e_k = r_k - y_k$:

**Proportional term:** $P_k = K_p\, e_k$ (optionally with setpoint weighting $b$: $P_k = K_p(b\,r_k - y_k)$).

**Integral term (backward rectangular):**

$$I_k = I_{k-1} + \frac{K_p T_s}{T_i}\,e_k$$

**Integral term (trapezoidal / Tustin):**

$$I_k = I_{k-1} + \frac{K_p T_s}{2T_i}\,(e_k + e_{k-1})$$

**Derivative term on measurement with first-order filter (backward Euler):**

$$D_k = \frac{T_f}{T_f + T_s}D_{k-1} - \frac{K_p T_d}{T_f + T_s}\,(y_k - y_{k-1}), \qquad T_f = \frac{T_d}{N}$$

with $N$ typically between 5 and 20. The negative sign appears because the derivative acts on $-y$ (differentiating the measurement instead of the error avoids derivative kick on setpoint steps).

**Output:** $u_k = P_k + I_k + D_k$, then saturate to $[u_{min}, u_{max}]$.

**Position form vs. velocity (incremental) form.** The *position form* above computes $u_k$ directly. The *velocity form* computes the change $\Delta u_k = u_k - u_{k-1}$ and accumulates it. The velocity form naturally limits windup when the actuator saturates, because the accumulator is the actuator state itself, and it allows bumpless manual-to-auto transfer.

### Anti-Windup in Discrete Time

When the output saturates while the integrator keeps accumulating, the controller overshoots badly on recovery. Two standard discrete remedies:

**Conditional integration (clamping):** Skip the integrator update if the output is saturated and the error would drive it further into saturation.

**Back-calculation:** Feed the saturation excess back into the integrator:

$$I_k = I_{k-1} + \frac{K_p T_s}{T_i}e_k + \frac{T_s}{T_t}\,(u^{sat}_{k} - u^{raw}_{k})$$

where $T_t$ is the tracking time constant, often chosen between $\sqrt{T_i T_d}$ and $T_i$ (guidelines vary, tune empirically).

### State-Space Implementation

For a discrete-time plant model:

$$x_{k+1} = A_d x_k + B_d u_k, \qquad y_k = C_d x_k + D_d u_k$$

Exact discretization from continuous $(A, B)$ under ZOH is:

$$A_d = e^{AT_s}, \qquad B_d = \int_0^{T_s} e^{A\tau}\,d\tau\;B = A^{-1}(A_d - I)B \;\;\text{(if } A \text{ is invertible)}$$

A state-feedback controller with a Luenberger observer runs, each tick, as a *predict-then-correct* cycle:

$$\hat{x}_{k|k} = \hat{x}_{k|k-1} + L\,(y_k - C_d\hat{x}_{k|k-1})$$



$$u_k = -K\,\hat{x}_{k|k} + N_r\, r_k$$



$$\hat{x}_{k+1|k} = A_d\hat{x}_{k|k} + B_d u_k$$

This "current estimator" form uses the newest measurement $y_k$ before computing $u_k$, which minimizes lag compared with the "predictor" form (which uses only $y_{k-1}$). Because the measurement update happens before the control computation, the computational delay in the loop is at least the time to run the update and gain multiply.

**Key design facts:**

- Discrete observer error dynamics are $e_{k+1} = (A_d - L C_d)e_k$, so the poles of $A_d - LC_d$ must lie inside the unit circle.
- Placing observer poles around 2 to 5 times faster than the controller poles is a common starting guideline, but faster observers amplify measurement noise.
- For stochastic problems, the steady-state Kalman filter replaces $L$ with the optimal gain computed from the process and measurement noise covariances.

### Numerical Representation and Quantization

**Floating point vs. fixed point:**

| Aspect | Floating point (float32 / float64) | Fixed point (Q-format integers) |
| --- | --- | --- |
| Dynamic range | Very large | Limited, needs scaling analysis |
| Precision | Relative, varies with magnitude | Uniform absolute resolution |
| Hardware | Needs an FPU for speed (common on modern MCUs) | Works on any core, deterministic timing |
| Risk | Rounding error accumulation, loss of significance in $x_{k} - x_{k-1}$ | Overflow, truncation bias, limit cycles |
| Effort | Low | High (scaling, saturating arithmetic) |

**Fixed-point practices:**

- Use Q-format notation, where $Qm.n$ has $m$ integer bits and $n$ fractional bits. A multiply of two $Qm.n$ values yields a $Q2m.2n$ result that must be right-shifted by $n$.
- Use a wider accumulator (for example, 64-bit for 32-bit multiplies) to avoid intermediate overflow.
- Use **saturating arithmetic** instead of wraparound for control outputs and integrators.
- Round to nearest instead of truncating where possible, since truncation introduces a systematic bias.

**Limit cycles and dead bands**: Quantization in the feedback path and in the integrator can cause small sustained oscillations (limit cycles) or integrator stalls (when $K_i T_s e_k$ rounds to zero). Use sufficient integrator word length and scale the integral gain so that the smallest meaningful error update is representable.

**Floating-point pitfall for integrators**: In float32, adding a tiny increment to a large accumulator can lose the increment entirely, because float32 has about 7 decimal digits of precision. Use float64 for long-running integrators, or clamp the accumulator magnitude.

### Filter Realization Structures

How a transfer function is arranged in code affects numerical sensitivity.

- **Direct Form I / II**: Straightforward but sensitive to coefficient quantization for high-order or narrow-band filters, because small coefficient perturbations move poles significantly.
- **Cascaded second-order sections (biquads)**: Factor $C(z)$ into second-order sections. This is the standard remedy for high-order filters and controllers, as each section has low sensitivity.
- **Transposed Direct Form II**: Often preferred in floating point for good numerical behavior and fewer state variables.
- **State-space form**: Natural for MIMO and for observer-based controllers.
- **Delta operator form** [niche]: Represents $\delta = (z-1)/T_s$ and keeps coefficients well-conditioned at high sample rates, where poles cluster near $z = 1$.

**Example: biquad (Direct Form II Transposed)**

$$y_k = b_0 x_k + s_1,\qquad s_1 \leftarrow b_1 x_k - a_1 y_k + s_2,\qquad s_2 \leftarrow b_2 x_k - a_2 y_k$$

### Reference Implementation (Python)

The following module implements a discrete PID with a filtered derivative on measurement, setpoint weighting, back-calculation anti-windup, output slew limiting, and bumpless transfer. It is then exercised against a ZOH-discretized first-order-plus-integrator plant.

```python
import math
from dataclasses import dataclass


@dataclass
class DiscretePID:
    kp: float
    ti: float                 # integral time (s); use math.inf to disable I
    td: float                 # derivative time (s)
    ts: float                 # sample period (s)
    n: float = 10.0           # derivative filter ratio, Tf = Td / N
    b: float = 1.0            # setpoint weight on proportional term
    u_min: float = -math.inf
    u_max: float = math.inf
    tt: float = 0.0           # tracking time constant for anti-windup (0 -> use ti)
    slew: float = math.inf    # max |du| per second

    def __post_init__(self):
        self._i = 0.0
        self._d = 0.0
        self._y_prev = 0.0
        self._u_prev = 0.0
        self._first = True
        self._tf = self.td / self.n if self.td > 0 else 0.0
        if self.tt <= 0.0:
            self.tt = self.ti if math.isfinite(self.ti) else 1.0

    def reset(self, u_now: float, y_now: float, r_now: float) -> None:
        """Bumpless start: choose I so that output equals u_now."""
        p = self.kp * (self.b * r_now - y_now)
        self._i = u_now - p
        self._d = 0.0
        self._y_prev = y_now
        self._u_prev = u_now
        self._first = False

    def update(self, r: float, y: float) -> float:
        if self._first:
            self.reset(0.0, y, r)

        e = r - y
        p = self.kp * (self.b * r - y)

        # Derivative on measurement, backward-Euler filter
        if self.td > 0:
            denom = self._tf + self.ts
            self._d = (self._tf / denom) * self._d \
                      - (self.kp * self.td / denom) * (y - self._y_prev)
        self._y_prev = y

        u_raw = p + self._i + self._d
        u_sat = min(max(u_raw, self.u_min), self.u_max)

        # Slew-rate limit on the applied command
        max_step = self.slew * self.ts
        u = min(max(u_sat, self._u_prev - max_step), self._u_prev + max_step)

        # Integrator update with back-calculation (uses the final applied u)
        if math.isfinite(self.ti):
            self._i += (self.kp * self.ts / self.ti) * e \
                       + (self.ts / self.tt) * (u - u_raw)

        self._u_prev = u
        return u


def simulate(t_end: float = 5.0) -> None:
    ts = 0.01
    # Plant: G(s) = 2 / (0.5 s + 1) (first-order lag), ZOH-discretized exactly
    tau, gain = 0.5, 2.0
    a = math.exp(-ts / tau)
    b = gain * (1.0 - a)

    pid = DiscretePID(kp=1.2, ti=0.6, td=0.05, ts=ts, n=10.0, b=0.8,
                      u_min=-5.0, u_max=5.0, slew=50.0)

    y = 0.0
    n_steps = int(t_end / ts)
    for k in range(n_steps):
        t = k * ts
        r = 1.0 if t >= 0.5 else 0.0
        u = pid.update(r, y)
        # Plant update uses u_k held over the whole interval (ZOH)
        y = a * y + b * u
        if k % 50 == 0:
            print(f"t={t:4.2f}  r={r:3.1f}  y={y:6.3f}  u={u:6.3f}")


if __name__ == "__main__":
    simulate()
```

**Output**

Exact values depend on the parameters, so run the script to see them. The qualitative behavior is a step response that rises toward the reference of 1.0 after $t = 0.5$ s, with a moderate overshoot limited by the setpoint weight $b = 0.8$, and settles with zero steady-state error because of the integrator. The control output may briefly touch its limits during the initial transient.

### Reference Implementation (Embedded C++)

A portable controller core with explicit $dt$, no dynamic allocation, and no I/O, suitable for timer-interrupt or real-time-task execution:

```cpp
#include <algorithm>
#include <cmath>

struct PidConfig {
    float kp, ti, td, ts;   // gains and sample period
    float n  = 10.f;        // derivative filter ratio
    float b  = 1.f;         // setpoint weight
    float u_min = -1.f, u_max = 1.f;
    float tt = 0.f;         // tracking time const (0 -> ti)
};

class PidController {
public:
    explicit PidController(const PidConfig& c) : c_(c) {
        tf_ = (c.td > 0.f) ? c.td / c.n : 0.f;
        tt_ = (c.tt > 0.f) ? c.tt : c.ti;
    }

    void reset(float u_now, float r, float y) {
        i_ = u_now - c_.kp * (c_.b * r - y);
        d_ = 0.f;
        y_prev_ = y;
    }

    // Called once per sample, from a fixed-period context.
    float update(float r, float y) {
        const float e = r - y;
        const float p = c_.kp * (c_.b * r - y);

        if (c_.td > 0.f) {
            const float denom = tf_ + c_.ts;
            d_ = (tf_ / denom) * d_ - (c_.kp * c_.td / denom) * (y - y_prev_);
        }
        y_prev_ = y;

        const float u_raw = p + i_ + d_;
        const float u     = std::clamp(u_raw, c_.u_min, c_.u_max);

        // Back-calculation anti-windup
        i_ += (c_.kp * c_.ts / c_.ti) * e + (c_.ts / tt_) * (u - u_raw);
        return u;
    }

private:
    PidConfig c_;
    float tf_ = 0.f, tt_ = 1.f;
    float i_ = 0.f, d_ = 0.f, y_prev_ = 0.f;
};
```

**Implementation notes:**

- Precompute all coefficients (such as $K_p T_s / T_i$) at configuration time instead of every tick, and recompute them whenever $T_s$ or the gains change.
- Run `update` from a hardware timer interrupt or a periodic real-time task. Do not call it from a general-purpose loop with a variable period.
- Validate inputs. A NaN or infinity from a failed sensor must not reach the integrator, since a NaN once in a state variable persists forever.

### Scheduling the Control Task

```mermaid
sequenceDiagram
    participant T as Hardware Timer
    participant A as ADC
    participant C as Control Task
    participant P as PWM / DAC
    T->>A: Trigger conversion (tick k)
    A-->>C: y[k] ready (interrupt / DMA)
    C->>C: Compute u[k] (T_comp)
    Note over C,P: Output applied at start of tick k+1 (fixed one-sample delay)
    T->>P: Latch u[k] at tick k+1
    T->>A: Trigger conversion (tick k+1)
```

**Timing rules:**

- Drive the sampling instant from a **hardware timer** that also triggers the ADC, rather than from software delays, to minimize jitter.
- In a general-purpose OS context (for example, Linux with PREEMPT_RT), use a fixed-priority real-time thread with an absolute-time periodic sleep (such as `clock_nanosleep` with `TIMER_ABSTIME`), and advance the wakeup time by exactly $T_s$ each cycle so errors do not accumulate:

```cpp
#include <time.h>
#include <cstdint>

static inline void add_ns(timespec& t, int64_t ns) {
    t.tv_nsec += ns;
    while (t.tv_nsec >= 1000000000L) { t.tv_nsec -= 1000000000L; ++t.tv_sec; }
}

void control_thread(int64_t period_ns) {
    timespec next;
    clock_gettime(CLOCK_MONOTONIC, &next);
    for (;;) {
        add_ns(next, period_ns);
        clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, nullptr);
        // 1) read sensors  2) pid.update(...)  3) write actuators
        // 4) measure execution time and count overruns
    }
}
```

- Measure actual period and execution time every cycle, log the maximum, and define an **overrun policy** (hold the last command, ramp down, or enter a safe state).
- Avoid dynamic allocation, blocking calls, file or console I/O, and unbounded loops inside the control tick. [Version-dependent] The achievable jitter depends on kernel configuration, CPU isolation, and hardware, so measure it on the target system.

### Multi-Rate Systems

Real controllers combine loops at different rates (for example, fast current, medium velocity, slow position).

- Derive all rates from one base tick using integer dividers, so loops remain phase-locked.
- Execute slower, outer loops before faster, inner ones within a tick so that the inner loop receives a fresh reference.
- Stagger slow loops across different ticks to flatten worst-case execution time.
- Use a fixed, consistent method (hold or interpolation) for passing references from a slow loop to a fast one. A zero-order hold on the reference is simplest, and linear interpolation reduces the step-like disturbance seen by the inner loop.
- When downsampling a measurement to feed a slower loop, **low-pass filter before decimating** to prevent aliasing.

### Handling Sensors, Filtering, and Estimation

- **Velocity from encoder position**: Finite differencing $\omega_k \approx (\theta_k - \theta_{k-1})/T_s$ is noisy and quantized at low speeds. Alternatives include period (time-between-edges) measurement at low speed, a filtered differentiator, or an observer-based estimate (such as a tracking loop or Kalman filter).
- **Unwrapping**: Handle encoder rollover and angle wraparound explicitly (for example, wrap the error into $[-\pi, \pi]$ for rotary angles).
- **Time stamping**: Associate each sample with its acquisition time, particularly when sensors run asynchronously, and compensate for known latency.
- **Missed or stale samples**: Detect sensor timeouts via sequence counters or timestamps, and decide whether to extrapolate, hold, or fault.
- **Oversampling and decimation**: Sampling the ADC faster and averaging can increase effective resolution and relax the analog anti-alias filter requirements.

### Verifying Stability and Performance in Discrete Time

- **Pole check**: Compute the closed-loop poles of the discrete system, for example by finding eigenvalues of the closed-loop state matrix, and confirm all satisfy $|z| < 1$. Margin from the unit circle indicates robustness.
- **Delay-aware margins**: Include ZOH, computation delay, and filters in the loop transfer function when computing gain and phase margins.
- **Jury or Schur–Cohn test**: Algebraic tests for stability of a polynomial without computing roots.
- **Step and frequency tests**: Measure the closed-loop step response (rise time, overshoot, settling time) and, if possible, a swept-sine frequency response to compare against the model.
- **Co-simulation with implementation fidelity**: Simulate with the *same* arithmetic as the target, including fixed-point scaling, saturation, quantization, and delay, to catch implementation-induced problems before hardware.

### Testing Strategy

1. **Unit tests**: Pure controller function with known input sequences, covering saturation, anti-windup recovery, reset and bumpless transfer, NaN input handling, and coefficient correctness against a reference implementation (for example, a high-level simulation environment).
2. **Golden-vector regression**: Record input and output sequences from a validated model and require the embedded implementation to match within a tolerance.
3. **Software-in-the-loop**: Run the production controller code against a simulated plant that includes delay and noise.
4. **Hardware-in-the-loop**: Run on target hardware against a real-time plant simulator.
5. **Timing tests**: Verify worst-case execution time, jitter, and behavior under overload.
6. **On-hardware validation**: Step tests, disturbance injection, and safe-limit checks with low-risk initial gains.

### Common Pitfalls

- **Using the wrong $T_s$**: Gains computed for one period but run at another change the closed-loop behavior. Always pass or fix $T_s$ explicitly, and consider measuring the actual elapsed time if it varies.
- **Forward Euler with large steps**: Can destabilize an otherwise stable design. Prefer Tustin or exact ZOH discretization.
- **Ignoring delay**: Computation and ZOH delay reduce phase margin, and designs tuned in continuous time may be marginal when implemented.
- **Derivative kick and noise amplification**: Differentiating the error and omitting the filter produce spikes on setpoint steps and amplify quantization noise.
- **Integrator windup and stall**: Missing anti-windup, or an integrator increment that quantizes to zero.
- **Unprotected state**: A NaN, overflow, or stale sensor value corrupting persistent controller state. Validate inputs and bound states.
- **Variable-period execution**: Jitter from non-real-time scheduling, logging, or blocking calls inside the control path.
- **Aliasing**: Missing anti-alias filtering, or decimating without a low-pass filter.
- **High-order direct-form filters**: Coefficient sensitivity can shift poles, so use second-order sections instead.
- **Non-bumpless transitions**: Switching modes or re-enabling the controller without initializing integrator and filter states.
- **Unit mismatches**: Mixing seconds and milliseconds, or degrees and radians, between layers.

### Implementation Checklist

1. Select $T_s$ from the closed-loop bandwidth, the delay budget, and CPU headroom.
2. Add an anti-alias filter or oversampling strategy for each sensor.
3. Choose the discretization method (Tustin with prewarping or exact ZOH are good defaults) and verify with a pole check.
4. Decide the delay architecture (for example, fixed one-sample delay) and include it in the loop model.
5. Select the arithmetic type, and for fixed point, define scaling, accumulator width, and saturation behavior.
6. Realize filters and high-order controllers as second-order sections or state-space form.
7. Implement anti-windup, output limits, slew limits, and bumpless transfer.
8. Validate inputs, and bound or reset states on faults.
9. Drive timing from a hardware timer or a real-time scheduler, and monitor jitter and overruns.
10. Test at multiple levels, from unit tests to hardware, and compare with the design model.

**Key Points**

- A digital controller is a difference equation executed at a fixed period, and its closed-loop behavior includes ZOH, computation delay, quantization, and jitter.
- Discretize with Tustin (prewarped where needed) or exact ZOH, and avoid forward Euler unless $T_s$ is very small.
- Treat delay as part of the plant when checking phase margin.
- Anti-windup, derivative filtering, derivative on measurement, and bumpless transfer are standard for robust PID implementations.
- Numerical structure matters: use second-order sections for high-order filters, wider accumulators in fixed point, and appropriate precision for integrators.
- Deterministic timing, input validation, and thorough testing against a reference model are what make a controller dependable in production.

**Related Topics**

- Z-Transform and Discrete-Time System Analysis
- Control Loop Architecture and Cascaded Loops
- Digital Filter Design (IIR, FIR, Notch Filters)
- Fixed-Point Arithmetic and Q-Format Scaling
- Kalman Filtering and State Estimation
- Model Predictive Control Implementation
- Real-Time Linux (PREEMPT_RT) and RTOS Scheduling
- Fieldbus Synchronization (EtherCAT, CANopen) for Control Cycles
- System Identification and Frequency-Response Measurement
- Code Generation from Models (Simulink, Embedded Coder)
- Fault Detection and Safe-State Handling in Control Software