## Sampling Rate Selection and Delay Effects


### Overview

In a Cyber-Physical System (CPS), a digital controller regulates a continuous physical process through sensors, analog-to-digital converters (ADC), computation, and actuators. The **sampling period** $T$ (or rate $f_s = 1/T$) is among the most consequential design parameters in such a loop. It sets:

- how much of the plant's dynamics the controller can observe and influence,
- how much phase lag the digital implementation adds,
- how much CPU, bus, and network capacity the loop consumes,
- how sensitive the loop is to quantization and measurement noise.

**Delays** (computation, communication, filtering, and the zero-order hold) erode phase margin and limit achievable bandwidth. In Industry 4.0 architectures, control loops increasingly cross fieldbuses, Time-Sensitive Networking (TSN) links, edge nodes, and sometimes the cloud, so delay and jitter are first-class design quantities rather than afterthoughts.

**Key Points**

- Sampling faster than the Nyquist limit is necessary but far from sufficient for good control.
- Too slow a rate causes aliasing, phase loss, inter-sample ripple, and poor disturbance rejection.
- Too fast a rate causes numerical ill-conditioning, noise amplification in derivative action, high CPU and network load, and coarse velocity estimates from quantized sensors.
- Every delay in the loop acts as additional phase lag $-\omega\tau$ at frequency $\omega$ and reduces the stability margin.
- Selection is a budgeting exercise: pick $T$ from bandwidth requirements, enumerate all delays, verify margins, then validate with simulation and hardware-in-the-loop (HIL) testing.

### Sampled-Data Fundamentals

**Sampling and the zero-order hold (ZOH).** A sampled-data loop measures the plant output at instants $t_k = kT$, computes a control value, and holds that value constant over the next interval. This holding device is the ZOH, with transfer function:

$$G_{ZOH}(s)=\frac{1-e^{-sT}}{s}$$

Its frequency response is:

$$G_{ZOH}(j\omega)=T\,\frac{\sin(\omega T/2)}{\omega T/2}\,e^{-j\omega T/2}$$

For frequencies well below the sampling frequency, the ZOH behaves like a pure delay of $T/2$:

$$G_{ZOH}(s)\approx T\,e^{-sT/2}$$

**Frequency definitions.**

- Sampling frequency: $\omega_s = 2\pi/T$
- Nyquist frequency: $\omega_N = \pi/T = \omega_s/2$

**s-plane to z-plane mapping.** A continuous pole $s_i$ maps to a discrete pole $z_i = e^{s_i T}$. A pole at $s=-\sigma\pm j\omega_d$ maps to radius $e^{-\sigma T}$ and angle $\pm\omega_d T$. The discrete system is stable when all poles satisfy $|z|<1$. The angle $\omega_d T$ is the phase advance per sample, so it determines how many samples are available per oscillation period: $2\pi/(\omega_d T)$.

**Nyquist–Shannon criterion.** A band-limited signal with highest frequency $\omega_{max}$ can be reconstructed only if $\omega_s > 2\,\omega_{max}$. In control, this is a lower bound on the information rate, not a design target.

### Sampling Rate Selection

#### Rules of Thumb

The following guidelines are widely used in textbooks and practice. They are heuristics, and appropriate values vary with plant, actuator, and performance goals.

| Criterion | Guideline |
| --- | --- |
| Closed-loop bandwidth $\omega_b$ | $\omega_s \approx 20$–$40\,\omega_b$ |
| Dominant closed-loop natural frequency $\omega_0$ | $\omega_0 T \approx 0.2$–$0.6$ |
| Step-response rise time $t_r$ | $t_r/T \approx 4$–$10$ samples per rise time |
| Gain crossover frequency $\omega_c$ | $\omega_c T \lesssim 0.17$–$0.35$ (limits ZOH phase loss to about $5^\circ$–$10^\circ$) |
| Oscillatory modes | at least 6–10 samples per period of the fastest mode to be controlled |

**Derivation of the phase-budget rule.** The ZOH contributes approximately $-\omega_c T/2$ radians of phase at crossover. Limiting this to $\Delta\phi$ gives:

$$\omega_c T \le 2\,\Delta\phi$$

For $\Delta\phi = 5^\circ = 0.0873$ rad, $\omega_c T \le 0.175$, so $\omega_s/\omega_c = 2\pi/(\omega_c T) \ge 36$. For $\Delta\phi=10^\circ$, $\omega_s/\omega_c\ge 18$. This is consistent with the 20–40 bandwidth rule.

#### Why Not Simply Sample as Fast as Possible?

Excessive sampling rates cause several problems:

1. **Pole clustering near $z=1$.** A continuous pole at $s=-a$ maps to $z=e^{-aT}\approx 1-aT$. As $T\to 0$, all slow poles bunch near $1$, and the controller coefficients become hypersensitive to word length.
2. **Derivative noise amplification.** A backward-difference derivative $(e_k-e_{k-1})/T$ has high-frequency gain up to $2/T$, so noise and quantization steps are amplified as $T$ shrinks.
3. **Coarse speed estimation from encoders.** Velocity from differenced position counts has resolution of one count per sample period.
4. **Resource load.** CPU utilization, bus bandwidth, and network traffic scale with $f_s$.
5. **Actuator limits.** Valves, relays, and heaters cannot respond to commands arriving faster than their dynamics permit, and wear increases.

**Example**

*Fixed-point precision.* Consider a pole at $a = 1$ rad/s sampled at $T=10\ \mu s$. Then $z = e^{-aT}\approx 0.99999$, so $1-z\approx 10^{-5}$. A Q15 fixed-point format has resolution $2^{-15}\approx 3.05\times10^{-5}$, so the coefficient rounds to exactly $1.0$ and the pole becomes an undamped integrator. This is why very fast loops need wider word lengths or reformulated (e.g., incremental or delta-operator) implementations.

*Encoder velocity resolution.* An incremental encoder with 4096 counts per revolution, differenced at $T = 1$ ms, gives a velocity quantum of:

$$\Delta\omega=\frac{2\pi/4096}{0.001}\approx 1.53\ \text{rad/s}\approx 14.7\ \text{rpm}$$

Halving $T$ doubles this quantum, so a faster rate worsens the estimate unless an observer, filtering, or a period-measurement (time-between-edges) method is used.

#### Indicative Sampling Periods in Industrial Loops

The following ranges are indicative and vary by hardware, vendor, and application [Inference].

| Loop | Typical sampling period |
| --- | --- |
| Motor current (torque) loop | 50–100 µs (often tied to PWM frequency) |
| Motor velocity loop | 0.2–1 ms |
| Motor or robot-joint position loop | 0.5–4 ms |
| Pressure and flow regulation | 10–100 ms |
| Temperature control (thermal processes) | 0.1–10 s |
| Tank level, slow chemical processes | 1–60 s |
| Fieldbus cycle (EtherCAT, PROFINET IRT) | tens of µs to several ms |

### Aliasing and Anti-Alias Filtering

**Aliasing** occurs when a frequency $f$ above $f_s/2$ is folded into the baseband. The apparent (alias) frequency is:

$$f_a=\left|f-f_s\,\mathrm{round}\!\left(\frac{f}{f_s}\right)\right|$$

**Example**

A 50 Hz mains interference sampled at $f_s = 60$ Hz: $\mathrm{round}(50/60)=1$, so $f_a=|50-60|=10$ Hz. The interference appears as a 10 Hz disturbance inside the control band and cannot be removed digitally after sampling.

**Anti-alias filter (AAF) design.**

- Place an analog low-pass filter before the ADC, since aliasing cannot be undone digitally.
- For an $n$-th order Butterworth filter with cutoff $f_c$, the magnitude is:

$$|H(jf)|=\frac{1}{\sqrt{1+(f/f_c)^{2n}}}$$

- The AAF adds phase lag. At low frequency, a first-order filter with corner $\omega_f$ contributes a delay of roughly $1/\omega_f$. A common compromise is to place the corner a few times above the loop crossover frequency, verifying that the resulting phase loss is acceptable. Bessel-type filters give more constant group delay at the cost of a gentler roll-off.
- The AAF corner and the sampling rate must be chosen together. A higher $f_s$ allows a gentler, lower-delay filter.

**Oversampling and decimation.** Sampling the ADC at $M\times$ the control rate, filtering digitally, and decimating relaxes the analog AAF requirement. For white, uncorrelated quantization noise, the SNR improves by about $10\log_{10}M$ dB, i.e., roughly 1 effective bit per factor-of-4 oversampling. The digital decimation filter adds its own delay, which must enter the delay budget.

### Discretization Method and Sampling Period

When a continuous controller $C(s)$ is converted to discrete form, the approximation quality depends strongly on $T$.

| Method | Mapping | Notes |
| --- | --- | --- |
| Forward Euler | $s=\dfrac{z-1}{T}$ | Can map stable poles outside the unit circle for large $T$ |
| Backward Euler | $s=\dfrac{z-1}{Tz}$ | Always stable but adds numerical damping |
| Tustin (bilinear) | $s=\dfrac{2}{T}\dfrac{z-1}{z+1}$ | Preserves stability; warps the frequency axis |
| ZOH equivalent | $z=e^{sT}$ for poles | Exact for piecewise-constant input |

Tustin warping relates the continuous frequency $\omega_a$ to the discrete frequency $\omega_d$:

$$\omega_a=\frac{2}{T}\tan\!\left(\frac{\omega_d T}{2}\right)$$

Prewarping at a critical frequency $\omega_0$ (for example a notch or crossover) uses:

$$s=\frac{\omega_0}{\tan(\omega_0T/2)}\cdot\frac{z-1}{z+1}$$

At low sampling rates, emulated designs deviate substantially from the continuous design, so direct discrete-time design (pole placement, LQR on the sampled model) is preferred.

### Sources of Delay

```mermaid
flowchart LR
    P["Physical Process"] --> S["Sensor"]
    S --> F["Anti-Alias Filter"]
    F --> ADC["ADC and Sample-Hold"]
    ADC -->|"tau_sc: bus or network"| C["Controller Computation"]
    C -->|"tau_ca: bus or network"| DAC["DAC or PWM with ZOH"]
    DAC --> ACT["Actuator Dynamics"]
    ACT --> P
```

| Delay source | Nature | Typical mitigation |
| --- | --- | --- |
| Sensor dynamics, AAF group delay | Approx. constant | Faster sensor, higher filter corner, higher $f_s$ |
| ADC conversion | Small, fixed | Hardware-triggered conversion |
| ZOH | Average $T/2$ | Higher $f_s$ |
| Computation (input-to-output latency) | Fixed or variable | Efficient code, fixed-point or FPU, deterministic scheduling |
| PWM or output update | Up to one PWM period (often $\approx T_{pwm}/2$ on average) | Synchronized update points |
| Fieldbus or network cycle | Fixed (deterministic bus) or variable (best-effort) | TSN, EtherCAT, time-triggered communication |
| Wireless, edge, or cloud link | Variable, packet loss possible | Keep fast loops local; use cloud for supervisory layers |
| Actuator lag, transport delay | Process-dependent | Model explicitly; predictor-based control |

In digital motor-drive current loops, the combined effect of one-sample computation delay plus a half-sample ZOH/PWM delay is commonly modeled as $1.5\,T$.

### Delay Effects on Stability and Performance

#### Frequency-Domain View

A pure delay $\tau$ has transfer function $e^{-s\tau}$ with unit magnitude and phase:

$$\angle e^{-j\omega\tau}=-\omega\tau$$

At the gain crossover $\omega_c$, the delay consumes $\omega_c\tau$ radians of phase margin $PM$. The **delay margin** (additional delay tolerated before instability, for a single crossover frequency) is:

$$\tau_{max}=\frac{PM\ [\text{rad}]}{\omega_c}$$

Total effective delay in a sampled loop is approximated by summing contributions:

$$\tau_{tot}\approx \tau_{sensor}+\tau_{AAF}+\frac{T}{2}+\tau_{comp}+\tau_{net}+\tau_{act}$$

This is a first-order budgeting tool. The $T/2$ ZOH approximation is accurate only for $\omega\ll\omega_s$ and becomes optimistic as $\omega T$ approaches 1.

#### Consequences

- **Reduced phase margin**, which causes overshoot, ringing, and eventually instability.
- **Limited bandwidth.** For a plant with dead time $\theta$, the achievable crossover is roughly bounded by $\omega_c\lesssim 1/\theta$ (a classical guideline from linear control limitations).
- **Degraded disturbance rejection**, because the controller reacts late.
- **Interaction with sampling.** A one-sample delay reduces the maximum stable proportional gain, as the worked example below shows.

#### Padé Approximation

To use rational-function tools on a continuous delay, a first-order Padé approximation is common:

$$e^{-s\tau}\approx\frac{1-s\tau/2}{1+s\tau/2}$$

It matches the phase well at low frequency but introduces a right-half-plane zero at $s=2/\tau$, which is a faithful reflection of delay-induced performance limits. A second-order Padé improves accuracy:

$$e^{-s\tau}\approx\frac{1-\frac{s\tau}{2}+\frac{(s\tau)^2}{12}}{1+\frac{s\tau}{2}+\frac{(s\tau)^2}{12}}$$

### Delay Modeling in Discrete Time

**Integer delay.** A delay of $d$ whole samples contributes a factor $z^{-d}$, i.e., $d$ poles at the origin. It can be implemented in state space by appending $d$ shift-register states.

**Fractional delay.** For a plant $\dot x = Ax+Bu$ with an input delay $0\le\tau\le T$, the sampled model with ZOH is:

$$x_{k+1}=\Phi x_k+\Gamma_0(\tau)\,u_k+\Gamma_1(\tau)\,u_{k-1}$$

where

$$\Phi=e^{AT},\qquad \Gamma_0(\tau)=\int_0^{T-\tau}e^{As}\,ds\,B,\qquad \Gamma_1(\tau)=e^{A(T-\tau)}\int_0^{\tau}e^{As}\,ds\,B$$

During the first $\tau$ seconds of each period the plant still sees the previous input $u_{k-1}$, then switches to $u_k$. Augmenting the state with $\xi_k=[x_k^\top\ u_{k-1}^\top]^\top$ gives a delay-free standard form:

$$\xi_{k+1}=\begin{bmatrix}\Phi&\Gamma_1\\0&0\end{bmatrix}\xi_k+\begin{bmatrix}\Gamma_0\\I\end{bmatrix}u_k$$

For $\tau>T$, write $\tau=(d-1)T+\tau'$ with $0<\tau'\le T$ and augment with additional past-input states.

### Worked Example: Integrator with Computation Delay

Consider the plant $G(s)=1/s$ under proportional gain $K$ with a ZOH. Its sampled model is:

$$G(z)=\frac{T}{z-1}$$

**Case 1: no computation delay.** The closed-loop characteristic equation is $z-1+KT=0$, giving $z=1-KT$. The loop is stable for $0<KT<2$.

**Case 2: one-sample computation delay** ($u_k$ is applied one period late). The loop gain becomes $\dfrac{KT}{z(z-1)}$ and the characteristic polynomial is:

$$z^2-z+KT=0$$

By the Jury criteria, the loop is stable for $0<KT<1$. A single sample of delay halves the maximum stable gain. The product of roots is $KT$, so for complex roots $|z|=\sqrt{KT}$, and the margin is lost at $KT=1$.

**Continuous-time check.** With total effective delay $\tau$, the loop $Ke^{-s\tau}/s$ has $\omega_c=K$ and $PM=\pi/2-K\tau$, so stability requires $K\tau<\pi/2$. Using $\tau\approx T/2+T=1.5T$ gives $KT<\pi/3\approx1.05$, close to the exact discrete bound of $1$. Using only the ZOH ($\tau=T/2$) gives $KT<\pi\approx3.14$, versus the exact bound of $2$. The delay approximation is therefore optimistic at high $\omega T$.

**Output** (pole radii from the code below)

| $KT$ | No delay: $\lvert z\rvert$ | One-sample delay: $\max\lvert z\rvert$ | Verdict (delay case) |
| --- | --- | --- | --- |
| 0.2 | 0.8000 | 0.7236 | Stable, well damped |
| 0.5 | 0.5000 | 0.7071 | Stable, oscillatory ($z=0.5\pm0.5j$) |
| 1.0 | 0.0000 | 1.0000 | Marginal ($z=0.5\pm0.866j$) |
| 1.5 | 0.5000 | 1.2247 | Unstable |
| 2.0 | 1.0000 | 1.4142 | Unstable |

```python
import numpy as np

def spectral_radius(KT: float, delay: int) -> float:
    """Closed-loop spectral radius for G(z)=T/(z-1) with proportional gain K."""
    if delay == 0:
        poly = [1.0, -1.0 + KT]        # z - 1 + KT
    else:
        poly = [1.0, -1.0, KT]         # z^2 - z + KT  (one-sample delay)
    return float(np.max(np.abs(np.roots(poly))))

print(f"{'KT':>5} {'no delay':>10} {'1-sample delay':>16}")
for KT in [0.2, 0.5, 1.0, 1.5, 2.0]:
    r0 = spectral_radius(KT, 0)
    r1 = spectral_radius(KT, 1)
    print(f"{KT:5.1f} {r0:10.4f} {r1:16.4f}")
```

### Delay Compensation Techniques

1. **Reduce the delay.** Use hardware-triggered sampling, faster computation, direct peripheral access, and shorter filters. This is always the first and cheapest remedy.
2. **Lower the bandwidth.** Reduce gain so that $\omega_c\tau_{tot}$ stays within the phase budget.
3. **Lead compensation.** Add phase lead near crossover, at the cost of higher noise gain.
4. **Discrete-time design on the augmented model.** Design state feedback or LQR on the delay-augmented state $\xi_k$, so the delay is accounted for exactly rather than approximated.
5. **State predictor for a known integer delay $d$.** If the input at step $j$ is $u_{j-d}$, then the state at $k+d$ can be predicted entirely from known past data:

$$\hat x_{k+d}=\Phi^d x_k+\sum_{i=0}^{d-1}\Phi^{d-1-i}\,\Gamma\,u_{k+i-d}$$

and the control law becomes $u_k=-K\hat x_{k+d}$. Performance depends on model accuracy.

6. **Smith predictor** for stable plants with dead time $\theta$. Writing the plant as $G(s)=G_0(s)e^{-s\theta}$, the equivalent controller is:

$$C_{eq}(s)=\frac{C(s)}{1+C(s)\hat G_0(s)\left(1-e^{-s\hat\theta}\right)}$$

With a perfect model, the delay is removed from the characteristic equation. It is sensitive to model mismatch, and plain Smith predictors are not suitable for integrating or unstable plants without modification.

7. **Delay equalization.** Buffer received samples and release them at a fixed delay (equal to the worst case), converting variable delay into a constant, compensable one.

### Jitter and Determinism

**Jitter** is variation in the sampling instant or in the input-to-output latency. It turns a constant-delay design problem into a time-varying one. Effects include effective noise injection (the signal is sampled at slightly wrong times) and possible instability if delay fluctuations exceed the delay margin.

**Practices to control jitter:**

- Drive sampling and output update from a hardware timer. Trigger ADC conversion and PWM updates from the same timer event.
- Execute the control law in a high-priority interrupt or a real-time task with bounded execution time. Avoid dynamic memory allocation, unbounded loops, and blocking calls in the loop.
- Apply the output at a fixed point (for example, the start of the next period) rather than "as soon as computed," trading a larger constant delay for zero latency variation.
- On networks, use time-aware mechanisms such as TSN scheduled traffic (IEEE 802.1Qbv) with synchronized clocks (IEEE 802.1AS / IEEE 1588), or distributed-clock fieldbuses.
- Time-stamp measurements so the controller can compensate for known but variable transport delay.

Actual jitter and latency behavior vary by MCU, RTOS, network stack, and configuration, so they should be measured on target hardware.

```mermaid
sequenceDiagram
    participant TMR as Hardware Timer
    participant ADC as ADC
    participant CPU as Control Task
    participant OUT as DAC or PWM
    TMR->>ADC: Trigger conversion at kT
    ADC->>CPU: Sample y(k) ready
    CPU->>CPU: Compute u(k) over tau_c
    TMR->>OUT: At (k+1)T apply u(k)
    Note over CPU,OUT: Fixed delay of one period, no jitter
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 290" width="720" height="290" font-family="sans-serif" font-size="12">
<title>Sampling, Computation, and Actuation Timing (svg_diagram)</title>
<text x="360" y="20" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Sampling, Computation, and Actuation Timing (svg_diagram)</text>
<line x1="100" y1="35" x2="100" y2="240" stroke="gray" stroke-dasharray="4,4" />
<line x1="340" y1="35" x2="340" y2="240" stroke="gray" stroke-dasharray="4,4" />
<line x1="580" y1="35" x2="580" y2="240" stroke="gray" stroke-dasharray="4,4" />
<text x="40" y="46" fill="currentColor">Case A: output applied at compute completion (delay = tau_c, may vary)</text>
<polyline points="40,100 170,100 170,80 410,80 410,60 690,60" fill="none" stroke="#d9534f" stroke-width="2" />
<text x="40" y="126" fill="currentColor">Case B: output applied at next tick (delay = T, constant)</text>
<polyline points="40,190 340,190 340,170 580,170 580,150 690,150" fill="none" stroke="#2e8b57" stroke-width="2" />
<rect x="100" y="205" width="70" height="24" fill="#3b82f6" fill-opacity="0.35" stroke="#3b82f6" />
<text x="135" y="222" text-anchor="middle" fill="currentColor">tau_c</text>
<rect x="340" y="205" width="70" height="24" fill="#3b82f6" fill-opacity="0.35" stroke="#3b82f6" />
<text x="375" y="222" text-anchor="middle" fill="currentColor">tau_c</text>
<line x1="40" y1="240" x2="700" y2="240" stroke="currentColor" stroke-width="2" />
<line x1="100" y1="234" x2="100" y2="246" stroke="currentColor" stroke-width="2" />
<line x1="340" y1="234" x2="340" y2="246" stroke="currentColor" stroke-width="2" />
<line x1="580" y1="234" x2="580" y2="246" stroke="currentColor" stroke-width="2" />
<text x="100" y="260" text-anchor="middle" fill="currentColor">kT (sample)</text>
<text x="340" y="260" text-anchor="middle" fill="currentColor">(k+1)T</text>
<text x="580" y="260" text-anchor="middle" fill="currentColor">(k+2)T</text>
<text x="360" y="281" text-anchor="middle" fill="currentColor">Staircase lines show the actuator input u(t) after each update; blue boxes show computation time.</text>
</svg>

### Multi-Rate and Networked Considerations

**Multi-rate control.** Cascaded structures use different periods per layer, for example a fast inner current loop, a slower velocity loop, and a slower still position loop. A common practice is to keep a time-scale separation of roughly 5–10× between nested loops so the outer loop sees the inner loop as nearly instantaneous. The sampling ratio should be an integer, with synchronized triggers, to avoid beat-frequency effects.

**Networked Control Systems (NCS).** When the loop closes over a network, the delay has two parts: sensor-to-controller $\tau_{sc}$ and controller-to-actuator $\tau_{ca}$, which together act as a loop delay $\tau_{sc}+\tau_{ca}$ (plus computation). Packet loss behaves like an occasional missed update. A classical analysis concept is the **maximum allowable transfer interval (MATI)**, the largest update interval for which stability is preserved. Stability analysis for time-varying delays commonly uses Lyapunov–Krasovskii functionals and linear matrix inequalities.

**Architectural guidance for Industry 4.0.**

- Keep fast, safety-relevant loops on the device or a local real-time controller, with deterministic fieldbus or TSN transport.
- Use edge nodes for medium-rate supervisory or model-predictive layers.
- Use cloud services for slow optimization, monitoring, and analytics, where tens to hundreds of milliseconds of latency and occasional loss are tolerable.
- Event-triggered and self-triggered sampling reduce network load by sampling only when needed, at the cost of more complex stability analysis.

### Selection Procedure

```mermaid
flowchart TD
    A["Define requirements: bandwidth, rise time, disturbance spectrum"] --> B["Initial period from rules: ws = 20 to 40 times wb"]
    B --> C["Identify noise spectrum and choose anti-alias filter"]
    C --> D["Build delay budget: sensor, filter, ZOH, compute, network, actuator"]
    D --> E{"Phase margin and delay margin acceptable?"}
    E -->|"No: delay too large"| F["Reduce delay, raise sampling rate, or lower bandwidth"]
    F --> D
    E -->|"Yes"| G{"CPU, bus, sensor resolution, actuator limits satisfied?"}
    G -->|"No: too fast"| H["Lower sampling rate or use multi-rate structure"]
    H --> D
    G -->|"Yes"| I["Simulate sampled-data model including inter-sample behavior"]
    I --> J["Validate with HIL and measure jitter on target"]
    J --> K["Freeze sampling period and document margins"]
```

**Step-by-step summary:**

1. Translate requirements into a target closed-loop bandwidth $\omega_b$ (or rise time).
2. Compute an initial $T$ from $\omega_s\approx20$–$40\,\omega_b$ and check the ZOH phase-loss budget $\omega_c T/2$.
3. Choose AAF and ADC settings consistent with the noise spectrum and $f_s$.
4. Tabulate every delay and compute $\tau_{tot}$; verify $\tau_{tot}<\tau_{max}$ with sufficient safety factor.
5. Check hardware constraints: CPU load at worst-case execution time, sensor resolution, bus capacity, actuator bandwidth.
6. Simulate the hybrid system (continuous plant, sampled controller, delays, quantization) and examine inter-sample ripple.
7. Validate on HIL or the real system, measuring actual latency and jitter.
8. Iterate, using multi-rate partitioning if different loops demand incompatible rates.

### Implementation Examples

**Deterministic fixed-delay control loop (C sketch).** Behavior depends on the MCU, peripheral configuration, and interrupt latencies.

```c
/* Timer ISR runs every T. ADC conversion is hardware-triggered by the same timer,
   so sampling instants have minimal jitter. */
static float u_next = 0.0f;   /* output computed in the previous period */
static float integ  = 0.0f;

void control_isr(void)
{
    /* 1. Apply the previously computed output: constant delay of exactly one period */
    pwm_set_duty(u_next);

    /* 2. Read the sample acquired at the timer trigger */
    float y = adc_read_result();

    /* 3. Compute PI control with output saturation and conditional integration */
    float e = r - y;
    float u = Kp * e + integ;
    float u_sat = clampf(u, U_MIN, U_MAX);
    if (u == u_sat) {                 /* simple anti-windup */
        integ += Ki * T_S * e;
    }
    u_next = u_sat;
}
```

Because the output is applied one period after sampling, the design model should include the delay $z^{-1}$ plus the ZOH. A designer who prefers lower latency can apply $u$ as soon as it is computed, at the price of delay variation tied to execution-time variation.

### Common Pitfalls

- Treating the Nyquist rate as the design rate instead of using bandwidth- and phase-margin-based criteria.
- Designing in continuous time and ignoring the $T/2$ ZOH delay and computation delay.
- Omitting the AAF, or adding one whose phase lag was never budgeted.
- Computing derivative action from raw differenced measurements at very high rates without filtering.
- Using forward-Euler discretization at low sampling rates, which can destabilize a stable design.
- Assuming network delay is constant when it is variable, then discovering jitter-induced instability only in the field.
- Verifying stability only at sample instants while ignoring inter-sample ripple of the continuous output.
- Sizing CPU budgets on average rather than worst-case execution time.

### Summary

| Aspect | Sampling too slow | Sampling too fast |
| --- | --- | --- |
| Phase margin | Reduced by ZOH lag $\omega T/2$ | Negligible ZOH lag |
| Aliasing | Likely | Unlikely |
| Disturbance rejection | Poor | Good |
| Numerical conditioning | Fine | Poles cluster near $z=1$; word-length sensitive |
| Noise (derivative action) | Moderate | Strongly amplified |
| Resource load | Low | High (CPU, bus, network) |
| Sensor-limited estimates | Better resolution per sample | Coarser (quantized velocity) |

**Conclusion**

Sampling rate selection is a trade-off governed by closed-loop bandwidth, the phase budget consumed by the ZOH and other delays, the noise environment, and hardware limits. A practical starting point is $\omega_s\approx20$–$40$ times the closed-loop bandwidth, followed by a complete delay budget and verification against the delay margin $\tau_{max}=PM/\omega_c$. Delay and jitter reduce stability margin and achievable performance, so they are best addressed by minimizing and making them deterministic first, then compensating with augmented-state design, predictors, or Smith-type structures where needed.

**Related Topics**

- Discrete-time state-space modeling and exact ZOH discretization
- Pole placement, LQR, and observer design for sampled-data systems
- Digital PID implementation (derivative filtering, anti-windup, velocity form)
- Multirate and cascade control design
- Time-Sensitive Networking (IEEE 802.1Qbv, 802.1AS) and deterministic fieldbuses
- Networked control: MATI, packet-loss models, Lyapunov–Krasovskii stability analysis
- Event-triggered and self-triggered control
- Fixed-point arithmetic and finite word-length effects in controllers
- Hardware-in-the-loop testing and timing analysis (worst-case execution time)
- Model predictive control with delay and computation-time constraints