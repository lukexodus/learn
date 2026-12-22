## Timing Jitter and Its Effect on Control Performance


### Overview

A **sampled-data controller** is designed assuming that measurements are taken at exactly uniform instants $t_k = kT$, that the control law finishes in a known, constant time, and that the actuator updates at a fixed offset after each sample (a zero-order hold, ZOH, keeps the output constant between updates). Real implementations violate these assumptions. **Timing jitter** is the deviation of sampling, computation-completion, or actuation instants from their nominal values. It converts a clean linear time-invariant (LTI) design into a **time-varying (switched) system** whose stability margin, noise sensitivity, and tracking accuracy are all worse than the nominal design predicts.

Jitter matters most when the loop bandwidth is high relative to the sampling period, when the plant is open-loop unstable, or when phase margin is thin. In Cyber-Physical Systems (CPS) and Industry 4.0 deployments, jitter arises not only inside a single microcontroller but also across networks (fieldbus, Ethernet, wireless), virtualized or containerized soft-PLCs, and distributed clock domains.

### Taxonomy of Timing Variations

| Quantity | Definition | Typical Cause |
| --- | --- | --- |
| **Sampling jitter** | Deviation of the actual sampling instant from $kT$: $t_k = kT + \delta_k$ | Software-triggered ADC, timer interrupt latency, clock source noise |
| **Period (cycle-to-cycle) jitter** | Variation of the interval $h_k = t_{k+1}-t_k = T + \delta_{k+1}-\delta_k$ | Same as above; also scheduler tick granularity |
| **Input-output latency** | Time $\tau_k$ from sampling to actuator update | Variable computation time, preemption, queuing delay |
| **Latency jitter (delay jitter)** | Variation of $\tau_k$ around its mean | Data-dependent branches, cache misses, bus contention |
| **Release jitter** | Variation of the instant a periodic task becomes ready | Interrupt masking, tick-based scheduling |
| **Drift / wander** | Slow systematic deviation of the clock rate | Oscillator tolerance, temperature, unsynchronized clocks |
| **Dropouts / overruns** | A sample or output is skipped or delivered late by one or more periods | Overload, network packet loss |

**Absolute vs relative jitter:** *absolute* jitter is measured against an ideal reference clock (relevant to sampling-instant noise), while *relative* or *cycle-to-cycle* jitter is measured between consecutive events (relevant to numerical integration and differentiation inside the controller).

### Mathematical Models

#### Sampling-Instant Variation

With actual sampling times $t_k = kT + \delta_k$, and $\delta_k$ bounded by $|\delta_k| \le \Delta$, the interval between samples is $h_k = T + \delta_{k+1} - \delta_k$, so $h_k \in [T - 2\Delta,\; T + 2\Delta]$. For a linear plant $\dot{x} = Ax + Bu$ with ZOH, exact discretization over a variable interval gives

$$x_{k+1} = \Phi(h_k)\,x_k + \Gamma(h_k)\,u_k,\qquad \Phi(h) = e^{Ah},\quad \Gamma(h) = \int_0^{h} e^{As}\,ds\,B$$

The closed loop with state feedback $u_k = -Kx_k$ becomes

$$x_{k+1} = \big(\Phi(h_k) - \Gamma(h_k)K\big)\,x_k$$

which is a **switched / parameter-varying linear system**. Stability of each frozen-$h$ system does not by itself guarantee stability under arbitrary switching among them.

#### Delay Variation

If the control value computed from the sample at $t_k$ is applied at $t_k + \tau_k$ with $0 \le \tau_k \le h$, the plant sees two successive control values within one interval (the previous one for $\tau_k$ seconds, the new one for the remainder):

$$x_{k+1} = \Phi(h)\,x_k + \Gamma_0(\tau_k)\,u_k + \Gamma_1(\tau_k)\,u_{k-1}$$



$$\Gamma_0(\tau) = \int_0^{h-\tau} e^{As}\,ds\,B,\qquad \Gamma_1(\tau) = e^{A(h-\tau)}\int_0^{\tau} e^{As}\,ds\,B$$

Defining the augmented state $\tilde{x}_k = [x_k^\top\;\; u_{k-1}^\top]^\top$ yields a system whose matrices depend on $\tau_k$. Because $\tau_k$ is only known to lie in $[\tau_{min}, \tau_{max}]$, this is a **polytopic uncertain system** (the matrix set is often over-approximated by a convex hull of the extreme cases).

#### Sufficient Stability Tests

**Common quadratic Lyapunov function (CQLF).** If a matrix $P \succ 0$ exists such that

$$A_{cl}(\theta)^\top P\,A_{cl}(\theta) - P \prec 0\quad \text{for every } \theta \text{ in the timing set}$$

then the loop is stable under arbitrary switching within that set. This is a linear matrix inequality (LMI) problem, solvable with semidefinite-programming tools. It is **sufficient but conservative**: failing to find $P$ does not prove instability.

**Frequency-domain small-gain test.** An unknown extra delay $\eta \in [0, J]$ acts as multiplicative uncertainty with magnitude $|e^{-i\omega\eta} - 1| \le \min(\omega J,\, 2)$. If the nominal loop (with its mean delay) is stable and the complementary sensitivity $T(i\omega)$ satisfies

$$|T(i\omega)|\cdot \min(\omega J,\,2) < 1\quad \text{for all } \omega$$

then the loop tolerates delay uncertainty of up to $J$. This is a sufficient condition derived from standard robust-control theory; for rapidly time-varying delays, treat it as a design guide rather than a proof [Inference: strict guarantees for fast delay variation require time-varying analysis such as the LMI approach above].

#### Jitter as Equivalent Sampling Noise

If a signal $y(t)$ is sampled at $t_k + \delta_k$ instead of $t_k$, the first-order error is

$$e_k \approx \dot{y}(t_k)\,\delta_k$$

For a sinusoid of frequency $f$ and root-mean-square (RMS) jitter $\sigma_t$, the resulting signal-to-noise ratio is bounded by

$$\text{SNR}_{jitter} = -20\log_{10}\!\big(2\pi f\,\sigma_t\big)\ \text{dB}$$

**Example.** For $f = 1\ \text{kHz}$ and $\sigma_t = 1\ \mu\text{s}$:

$$\text{SNR}_{jitter} = -20\log_{10}(2\pi\cdot 10^{3}\cdot 10^{-6}) \approx 44\ \text{dB}$$

which corresponds to an effective resolution of about $(44 - 1.76)/6.02 \approx 7$ bits, regardless of the nominal ADC resolution. The error scales with the signal's slope, so fast-changing signals suffer most.

### Effects on Control Performance

#### 1. Phase Margin Erosion

A time delay $\tau$ contributes phase lag $-\omega\tau$. At the gain-crossover frequency $\omega_c$, the worst-case additional delay $J$ above the design value reduces the phase margin by approximately $\omega_c J$ radians.

**Example.** A loop with crossover at $100\ \text{Hz}$ ($\omega_c \approx 628\ \text{rad/s}$) designed for $0.3\ \text{ms}$ latency, but occasionally experiencing $1.0\ \text{ms}$, loses an extra $628 \times 0.0007 \approx 0.44\ \text{rad} \approx 25^\circ$ of phase margin in those samples.

**Jitter budget rule.** Given a phase budget $\Delta\varphi$ (rad) allocated to timing uncertainty, the tolerable worst-case jitter is

$$J_{max} \approx \frac{\Delta\varphi}{\omega_c}$$

For a $5^\circ$ budget ($0.0873$ rad):

| Crossover frequency | $\omega_c$ (rad/s) | $J_{max}$ for $5^\circ$ budget |
| --- | --- | --- |
| 1 Hz | 6.28 | ≈ 13.9 ms |
| 10 Hz | 62.8 | ≈ 1.39 ms |
| 100 Hz | 628 | ≈ 139 µs |
| 1 kHz | 6283 | ≈ 13.9 µs |
| 5 kHz | 31416 | ≈ 2.78 µs |

These values illustrate the scaling (jitter tolerance falls in proportion to bandwidth); the actual budget for a given design depends on the available phase margin and should be derived from it.

#### 2. Degraded Stability: Same Mean Period, Different Outcome

**Example.** Consider the unstable scalar plant $\dot{x} = x + u$ with sampled state feedback $u_k = -3x_k$. For sampling interval $h$, exact discretization gives the closed-loop gain

$$a(h) = e^{h} - 3\,(e^{h}-1) = 3 - 2e^{h}$$

| Sampling interval $h$ (s) | $a(h)$ | Behavior of a single step |
| --- | --- | --- |
| 0.2 | 0.557 | contracts |
| 0.5 | −0.297 | contracts |
| 0.6 | −0.644 | contracts |
| 0.8 | −1.451 | expands |
| 1.0 | −2.437 | expands strongly |

A single-step amplification factor above 1 appears once $h > \ln 2 \approx 0.693\ \text{s}$. Now compare patterns with the same mean interval:

| Pattern | Mean $h$ | Two-step factor | Result |
| --- | --- | --- | --- |
| Constant $h = 0.5$ | 0.5 | $(-0.297)^2 \approx 0.088$ | fast convergence |
| Alternating 0.2 / 0.8 | 0.5 | $0.557\times(-1.451)\approx -0.809$ | stable but much slower |
| Constant $h = 0.6$ | 0.6 | $(-0.644)^2 \approx 0.415$ | stable |
| Alternating 0.2 / 1.0 | 0.6 | $0.557\times(-2.437)\approx -1.358$ | **unstable** |

The same average rate produces anything from fast convergence to divergence depending on how the intervals vary. For this scalar case, the system is stable under random intervals when the long-run average of $\ln|a(h_k)|$ is negative, but worst-case sequences (and peak transients) are governed by the extreme intervals. The lesson: **specify jitter bounds, not just the mean period**.

#### 3. Numerical Errors Inside the Controller

A discrete PID controller whose coefficients assume a nominal period $T$ is silently wrong when the real interval is $h_k$:

- **Integral term:** the accumulation $K_i T\,e_k$ should be $K_i h_k e_k$; the relative error is $(h_k - T)/T$ each step.
- **Derivative term:** the implementation $K_d(e_k - e_{k-1})/T$ over-estimates the derivative by a factor $h_k/T$ when the real interval is longer, and the error is amplified for noisy signals.
- **Velocity estimates from position differences:** $\hat{v} = \Delta\theta/T$ carries a relative error of $\delta/T$. With $T = 1\ \text{ms}$ and $10\ \mu\text{s}$ of jitter, that is a 1% velocity error that appears as torque ripple in a velocity loop.
- **Digital filters and observers:** coefficients derived for a fixed $T$ shift their poles when the effective interval changes, altering bandwidth and damping.

#### 4. Noise and Spectral Effects

Random jitter spreads energy across the spectrum (noise floor rise), while periodic jitter (for example, interference from a periodic interrupt) produces discrete **spurious tones or sidebands**. In power electronics and motor drives, PWM-synchronized sampling jitter can show up as audible noise, current ripple, and subharmonic oscillation [Inference: the exact severity depends on topology, modulation scheme, and loop bandwidth].

#### 5. Performance Cost Increase

For a linear-quadratic cost $J = \mathbb{E}\!\left[\sum_k x_k^\top Q x_k + u_k^\top R u_k\right]$, the cost typically grows with jitter variance, and the growth accelerates as the loop approaches its stability boundary. Tools such as **Jitterbug** (a MATLAB-based toolbox from Lund University) and the **TrueTime** simulator compute or simulate this cost for given timing distributions; both are established research tools whose current maintenance status should be checked before adoption.

**Key Points**

- Jitter converts a design-time LTI loop into a time-varying system; the worst-case timing, not just the average, determines stability.
- The phase penalty scales with $\omega_c\,J$, so high-bandwidth loops need microsecond-level determinism.
- Constant latency can be modeled and compensated; **variable** latency cannot be compensated exactly.
- Hardware-triggered sampling removes most sampling jitter but not computation or actuation-latency jitter.
- Open-loop unstable plants and loops with low phase margin are the most jitter-sensitive.

### Sources of Jitter

```mermaid
flowchart LR
    subgraph Sources
        S1[Interrupt latency and masking]
        S2[Cache misses and flash wait states]
        S3[Bus and DMA contention]
        S4[Preemption and priority inversion]
        S5[Data-dependent execution paths]
        S6[Scheduler tick granularity]
        S7[PLC scan-time variation]
        S8[Network queuing and clock drift]
    end
    subgraph Timing_Effects
        T1[Sampling-instant jitter]
        T2[Computation-time variation]
        T3[Actuation-instant jitter]
    end
    subgraph Control_Effects
        C1[Phase margin loss]
        C2[Sampling noise]
        C3[Wrong integral and derivative scaling]
        C4[Instability under worst case]
    end
    subgraph Mitigations
        M1[Hardware-triggered ADC and PWM]
        M2[Fixed-latency output latching]
        M3[Timestamp-aware control law]
        M4[Jitter-robust design margins]
        M5[Deterministic RTOS and TSN]
    end
    S1 --> T1
    S6 --> T1
    S8 --> T1
    S2 --> T2
    S3 --> T2
    S5 --> T2
    S4 --> T2
    S7 --> T3
    S4 --> T3
    T1 --> C2
    T1 --> C3
    T2 --> C1
    T3 --> C1
    C1 --> C4
    C3 --> C4
    M1 -.reduces.-> T1
    M2 -.converts jitter to constant delay.-> T3
    M3 -.corrects.-> C3
    M4 -.tolerates.-> C4
    M5 -.reduces.-> S4
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 250" width="720" height="250" font-family="sans-serif" font-size="12">
<text x="360" y="20" text-anchor="middle" font-size="14" font-weight="bold">Nominal vs Jittered Sampling Instants (svg_diagram)</text>
<text x="20" y="75" font-size="12">Nominal</text>
<line x1="100" y1="70" x2="690" y2="70" stroke="#333" stroke-width="2" />
<g stroke="#1f5fa8" stroke-width="2">
<line x1="120" y1="55" x2="120" y2="85" />
<line x1="240" y1="55" x2="240" y2="85" />
<line x1="360" y1="55" x2="360" y2="85" />
<line x1="480" y1="55" x2="480" y2="85" />
<line x1="600" y1="55" x2="600" y2="85" />
</g>
<text x="120" y="48" text-anchor="middle">kT</text>
<text x="240" y="48" text-anchor="middle">(k+1)T</text>
<text x="360" y="48" text-anchor="middle">(k+2)T</text>
<text x="480" y="48" text-anchor="middle">(k+3)T</text>
<text x="600" y="48" text-anchor="middle">(k+4)T</text>
<text x="20" y="165" font-size="12">Actual</text>
<line x1="100" y1="160" x2="690" y2="160" stroke="#333" stroke-width="2" />
<g stroke="#b00020" stroke-width="2">
<line x1="126" y1="145" x2="126" y2="175" />
<line x1="228" y1="145" x2="228" y2="175" />
<line x1="381" y1="145" x2="381" y2="175" />
<line x1="470" y1="145" x2="470" y2="175" />
<line x1="612" y1="145" x2="612" y2="175" />
</g>
<g stroke="#999" stroke-dasharray="4,3">
<line x1="120" y1="85" x2="120" y2="145" />
<line x1="240" y1="85" x2="240" y2="145" />
<line x1="360" y1="85" x2="360" y2="145" />
<line x1="480" y1="85" x2="480" y2="145" />
<line x1="600" y1="85" x2="600" y2="145" />
</g>
<text x="140" y="125" fill="#b00020">δ</text>
<text x="170" y="125" fill="#b00020" font-size="10">(k)</text>
<line x1="126" y1="195" x2="228" y2="195" stroke="#b00020" />
<text x="177" y="212" text-anchor="middle" fill="#b00020">h(k) shorter than T</text>
<line x1="228" y1="225" x2="381" y2="225" stroke="#b00020" />
<text x="305" y="242" text-anchor="middle" fill="#b00020">h(k+1) longer than T</text>
<text x="560" y="205" fill="#333" font-size="11">h = T + δ(k+1) − δ(k)</text>
</svg>

| Source | Mechanism | Typical Mitigation |
| --- | --- | --- |
| **Interrupt latency** | Other ISRs, critical sections, or multi-cycle instructions delay entry | Priority assignment; minimize interrupt masking; short ISRs |
| **Flash wait states / caches** | Instruction fetch time varies with cache hits and misses | Run critical code from tightly coupled memory or RAM; lock cache lines; enable prefetch accelerators |
| **Bus and DMA contention** | Peripheral DMA transfers stall CPU memory access | Bus-matrix priority configuration; separate memory banks |
| **Data-dependent execution** | Branches, saturation paths, division or floating-point behavior vary cycle count | Constant-time code paths; bounded loops; WCET analysis |
| **RTOS scheduling** | Tick granularity, context-switch overhead, priority inversion | High-priority periodic task released by a hardware timer; priority inheritance; tickless or high-resolution timers |
| **General-purpose OS** | Kernel preemption, interrupts, power management | Real-time kernel configuration (for example, a fully preemptible RT kernel), CPU isolation, memory locking |
| **PLC scan cycle** | Scan time varies with program path and communication load | Run loops in a cyclic task or interrupt with a fixed period instead of the free-running scan |
| **Network** | Queuing, arbitration, switch buffering, retransmission | Scheduled traffic (TSN time-aware shaper), isochronous fieldbuses, dedicated control VLANs |
| **Clock** | Oscillator tolerance, PLL phase noise, unsynchronized nodes | Disciplined clocks (IEEE 1588 PTP, EtherCAT distributed clocks), temperature-compensated oscillators |
| **Virtualization / containers** | Hypervisor scheduling, noisy neighbors | Pinned cores, real-time hypervisor settings, resource reservation |

### Measuring Jitter

**Measure what matters.** Distinguish between (a) the *sampling-instant* jitter, which for a hardware-triggered ADC is determined by the timer and ADC trigger path (usually very small), and (b) the *ISR-entry latency* and *computation-completion* jitter, which determine when the output is written. A software measurement made at ISR entry captures only the latter.

#### Instrumentation Options

- **GPIO toggle + oscilloscope or logic analyzer:** set a pin at ISR entry and clear it at exit (or set it when the output is written); use the scope's persistence or histogram functions to see the distribution and extremes. This is the most trustworthy method because it is independent of the software under test.
- **Free-running cycle counter** (for example, the Data Watchpoint and Trace cycle counter on many ARM Cortex-M3/M4/M7 devices): timestamps with single-cycle resolution at negligible cost.
- **Timer-capture of ISR latency:** if the sampling timer counts from zero at each update event, reading its counter at ISR entry yields the latency since the trigger event directly.
- **PLC trace and diagnostics:** many PLCs expose cycle-time and task-jitter statistics; resolution and definitions vary by vendor.
- **Linux-class systems:** utilities such as `cyclictest` measure wake-up latency distributions under load.

#### Example: Online Jitter Statistics (C)

```c
#include <stdint.h>

typedef struct {
    uint32_t last;      /* previous timestamp [cycles] */
    uint32_t min, max;  /* extreme intervals [cycles]  */
    uint64_t sum;       /* for mean                    */
    uint64_t sumsq;     /* for variance                */
    uint32_t n;         /* number of intervals         */
    uint8_t  primed;    /* first call only stores time */
} jitter_stat_t;

static void jitter_init(jitter_stat_t *s)
{
    s->min = UINT32_MAX; s->max = 0;
    s->sum = 0; s->sumsq = 0; s->n = 0; s->primed = 0;
}

/* Call once per control period, as early as possible in the ISR.
   'now' comes from a free-running cycle counter. */
static inline void jitter_record(jitter_stat_t *s, uint32_t now)
{
    if (s->primed) {
        uint32_t dt = now - s->last;            /* wrap-safe unsigned subtraction */
        if (dt < s->min) s->min = dt;
        if (dt > s->max) s->max = dt;
        s->sum   += dt;
        s->sumsq += (uint64_t)dt * dt;
        s->n++;
    }
    s->last   = now;
    s->primed = 1;
}

/* Run in the background loop, not in the ISR:
   mean = sum/n; variance = sumsq/n - mean^2;
   peak-to-peak jitter = (max - min) / cpu_hz seconds. */
```

**Reporting guidelines:** report minimum, maximum, standard deviation, and high percentiles (for example, 99.99%) over a long run under realistic load (communication active, all peripherals running). Rare long-tail events, such as an occasional flash-erase stall or a network burst, dominate stability risk but are invisible in short captures. Distinguish worst-case execution time (WCET) from jitter: jitter is the *variation*, while a large but constant latency can be modeled and compensated.

### Simulation Example: Effect of Sampling Jitter (Python)

The following illustrative script simulates a closed loop whose sampling intervals are drawn from a uniform distribution around the nominal period, using exact ZOH discretization for each interval. Parameters are examples only; results depend on the plant, gain, and jitter distribution.

```python
import numpy as np
from scipy.linalg import expm

def zoh(A, B, h):
    """Exact ZOH discretization over an interval of length h."""
    n, m = B.shape
    M = np.zeros((n + m, n + m))
    M[:n, :n] = A
    M[:n, n:] = B
    E = expm(M * h)
    return E[:n, :n], E[:n, n:]

def mean_square_state(A, B, K, T, J, steps=400, trials=50, seed=0):
    """Average of x'x over time and trials; interval h = T + U(-J, J)."""
    rng = np.random.default_rng(seed)
    n = A.shape[0]
    total = 0.0
    for _ in range(trials):
        x = np.ones((n, 1))
        acc = 0.0
        for _ in range(steps):
            h = T + rng.uniform(-J, J)       # requires J < T so that h > 0
            Ad, Bd = zoh(A, B, h)
            u = -K @ x                       # control from the sampled state
            x = Ad @ x + Bd @ u
            acc += float(x.T @ x)
            if acc > 1e12:                   # treat as diverged
                return np.inf
        total += acc / steps
    return total / trials

# Example plant: unstable second-order system with state feedback
A = np.array([[0.0, 1.0], [1.0, 0.0]])
B = np.array([[0.0], [1.0]])
K = np.array([[3.0, 2.0]])
T = 0.05

for frac in [0.0, 0.2, 0.4, 0.6, 0.8]:       # jitter amplitude as a fraction of T
    J = frac * T
    print(f"jitter +/-{100*frac:.0f}% of T -> mean-square state: "
          f"{mean_square_state(A, B, K, T, J):.4f}")
```

The expected qualitative trend [Inference] is that the mean-square state grows (and eventually diverges) as the jitter fraction rises; the exact thresholds must be determined by running the simulation for the specific design.

### Mitigation Strategies

#### 1. Eliminate the Source (Hardware-Level Determinism)

- **Hardware-triggered sampling:** let a timer trigger the ADC directly, with the conversion complete interrupt or DMA transfer starting the control calculation. The sampling instant then does not depend on software latency.
- **Hardware-timed outputs:** update PWM compare registers or DAC values from timer events, not from instruction-level code timing. Use preloaded (shadowed) compare registers so that the new value takes effect at a defined point in the PWM cycle.
- **Dedicated priority:** the control ISR or task gets the highest priority; non-critical interrupts are lowered or deferred. Keep critical sections short.
- **Deterministic memory:** execute the control loop from tightly coupled RAM or a locked cache to avoid wait-state variation, and keep DMA traffic from the same bus segment low.

#### 2. Convert Jitter into Constant Delay (Fixed-Latency Output)

Compute the control action as early as possible, but **hold the result and write it to the actuator at a fixed instant** (for example, at the next timer event, or at a fixed offset after the sample). The output instant then becomes deterministic, and the delay $\tau$ becomes a known constant that the controller design can include. This idea is formalized in the **Logical Execution Time (LET)** paradigm, in which inputs are read and outputs are written at fixed logical instants regardless of when the computation physically finishes.

**Trade-off:** the constant delay equals at least the worst-case computation time, so latency increases even when computation was fast. This is usually better than a smaller but variable delay, particularly for high-bandwidth loops.

#### 3. Make the Control Law Timestamp-Aware

Use the measured interval $h_k$ (from a hardware timestamp) in the controller arithmetic:

$$I_{k+1} = I_k + K_i\,h_k\,e_k,\qquad D_k = \frac{T_f}{T_f + h_k}\,D_{k-1} - \frac{K_d}{T_f + h_k}\,(y_k - y_{k-1})$$

For model-based controllers, recompute (or interpolate from a lookup table) $\Phi(h_k)$ and $\Gamma(h_k)$, or use a Kalman filter with timestamped measurements and a variable-step prediction. This corrects the integral and derivative scaling errors but does **not** remove the phase lag caused by latency variation, and recomputation may itself add computation time.

```c
/* Variable-step PID update using the measured interval h [s] */
float pid_update_dt(pid_ctrl_t *c, float r, float y, float h)
{
    float e = r - y;
    float p = c->kp * e;
    float d = (c->tf / (c->tf + h)) * c->d_state
            - (c->kd / (c->tf + h)) * (y - c->y_prev);
    float u_unsat = p + c->i_state + d;
    float u = (u_unsat < c->u_min) ? c->u_min :
              (u_unsat > c->u_max) ? c->u_max : u_unsat;
    c->i_state += h * (c->ki * e + c->kaw * (u - u_unsat));
    c->d_state = d;
    c->y_prev  = y;
    return u;
}
```

#### 4. Design for Robustness

- **Reserve phase margin** for timing: allocate $\Delta\varphi \ge \omega_c J_{max}$ in the design requirements, and verify with the delay-uncertainty or LMI tests above.
- **Reduce bandwidth** if the platform cannot guarantee tighter timing; lowering $\omega_c$ directly increases the tolerable jitter.
- **Robust synthesis:** $H_\infty$ or $\mu$-synthesis with a delay-uncertainty weight, or gain scheduling on measured $h_k$.
- **Delay compensation:** observer-based prediction or a Smith-predictor structure compensates the *known* part of the latency, leaving only the residual jitter as uncertainty.
- **Higher sampling rate:** oversampling reduces the ratio of jitter to the sampling period and lowers the ZOH lag, subject to the computational budget and measurement-noise amplification in the derivative path.

#### 5. Address Distributed and Networked Cases

- **Synchronized clocks:** IEEE 1588 Precision Time Protocol (PTP) or EtherCAT distributed clocks align sampling and actuation instants across nodes.
- **Scheduled networking:** Time-Sensitive Networking (TSN) time-aware shaping and isochronous fieldbus modes (PROFINET IRT, EtherCAT, Sercos) provide bounded latency; achievable jitter depends on technology, topology, and configuration and must be verified on the installed system [Inference: published figures are typically best-case].
- **Timestamped data:** send the measurement timestamp with the value so that the receiver can correct for transport delay, and apply a delay-aware estimator.
- **Event-triggered and self-triggered control:** these alternatives vary the sampling instant on purpose, based on the system state, and their analysis explicitly includes the variable timing.

### PLC-Specific Considerations

- A free-running scan has variable cycle time; an algorithm with a hard-coded $T_s$ then applies wrong integral and derivative scaling. Place control logic in a **cyclic task or cyclic interrupt** with a configured period, and set the controller's $T_s$ to that same period.
- Input and output updates may not be aligned with the task execution: check whether the I/O image is updated synchronously (for example, at task start and end) or asynchronously, since asynchronous updates add jitter of up to one bus cycle.
- Monitor the task's execution-time and period-jitter diagnostics, and configure the task watchdog to flag overruns.
- When using fieldbus I/O, the end-to-end latency includes the bus cycle, module conversion time, and filter settings (many analog input modules apply configurable filtering that adds fixed delay). Exact behavior varies by vendor, module, and firmware.

### Design Workflow

1. **State the loop requirement:** crossover frequency $f_c$, available phase margin, plant stability properties.
2. **Allocate the timing budget:** $J_{max} \approx \Delta\varphi/\omega_c$, with additional allowance for known constant latency.
3. **Choose the architecture:** hardware-triggered sampling, fixed-latency outputs, the highest priority for the control task.
4. **Measure on the target:** collect long-run jitter statistics under full load, including the tails.
5. **Verify the design:** CQLF/LMI check or simulation (Monte Carlo with the measured distribution), then hardware-in-the-loop testing with fault injection (for example, artificially delayed outputs).
6. **Monitor in operation:** log cycle-time statistics and raise alarms when the tails exceed the budget; this supports predictive maintenance of the control platform itself.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Reporting only average cycle time | Hidden worst-case jitter causes sporadic instability | Report min, max, standard deviation, and high percentiles |
| Measuring jitter only in software at ISR entry | Misses hardware trigger error and output-write jitter | Use an external GPIO plus scope or logic analyzer |
| Software-timed ADC reads | Large sampling-instant jitter and aliasing | Timer-triggered ADC with DMA or end-of-conversion interrupt |
| Compensating a constant delay but ignoring its variation | Residual jitter still erodes phase margin | Fixed-latency output or explicit jitter budget |
| Fixed-$T$ coefficients with variable interval | Integral and derivative scaling errors | Timestamp-aware law or eliminate the variation |
| Testing under light load only | Jitter appears only when communication or logging is active | Test with full communication, diagnostics, and peak load |
| Assuming network latency is constant | Remote loops destabilize during congestion | Scheduled traffic, timestamps, delay-aware estimators |
| Designing with no phase margin reserve | Any timing disturbance becomes critical | Reserve $\Delta\varphi \ge \omega_c J_{max}$ |

**Conclusion**

Timing jitter transforms a sampled-data controller from the linear time-invariant system it was designed to be into a time-varying one whose behavior is set by the extremes of its timing, not by the average. The main effects are phase-margin erosion proportional to $\omega_c J$, sampling-instant noise proportional to the signal slope, mis-scaled integral and derivative terms, and, in the worst case, loss of stability even when the mean sampling period is acceptable. The practical remedies are layered: remove the jitter at its source with hardware-triggered sampling and prioritized, deterministic execution; convert unavoidable jitter into a constant, designable delay through fixed-latency outputs; make the control law aware of actual timing; and reserve phase margin for what remains. Quantitative claims about a specific platform must be established by long-duration measurement on the target hardware, since results vary with hardware, firmware, operating system, network configuration, and load.

**Related Topics**

- Delay compensation: Smith predictor and observer-based prediction
- Networked control systems: delay, packet loss, and co-design of control and scheduling
- Real-time scheduling and worst-case execution time (WCET) analysis
- Logical Execution Time (LET) and time-triggered architectures
- Switched-system stability and LMI-based analysis
- Time-Sensitive Networking (TSN) and IEEE 1588 time synchronization
- Event-triggered and self-triggered control
- Aliasing, anti-aliasing filters, and oversampling
- Jitterbug and TrueTime co-simulation of control and timing
- Hardware-in-the-loop testing with timing fault injection