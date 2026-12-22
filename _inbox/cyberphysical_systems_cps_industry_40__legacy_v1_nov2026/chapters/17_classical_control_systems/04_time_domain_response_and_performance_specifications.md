## Time Domain Response and Performance Specifications


### Purpose and Scope

The **time-domain response** of a control system is the output $y(t)$ produced by a given input $r(t)$ (and initial conditions), observed as a function of time. **Performance specifications** are quantitative measures extracted from that response (speed, accuracy, damping, and robustness to disturbances) that translate engineering requirements into numbers a designer can check, tune against, and verify.

In Cyber-Physical Systems (CPS) and Industry 4.0, these specifications are used to:

- Define acceptance criteria for drives, servo axes, temperature loops, flow loops, and process controllers
- Tune PID and lead-lag controllers against measurable targets (overshoot, settling time, steady-state error)
- Write commissioning and factory acceptance test (FAT/SAT) procedures
- Compare simulated (model-in-the-loop) and measured (hardware-in-the-loop, on-site) behavior
- Monitor degradation: changes in rise time, overshoot, or settling time over an asset's life can indicate wear, fouling, or parameter drift

**Key Points**

- The total response is the sum of a **transient response** (decays with time for stable systems) and a **steady-state response** (persists after transients vanish).
- Specifications are only meaningful with a stated input type, amplitude, operating point, and tolerance band.
- Formulas for second-order metrics are exact or approximate depending on the metric. Higher-order and nonlinear systems deviate from them, so verify by simulation or test.

### Standard Test Inputs

Standard inputs allow consistent comparison across systems.

| Input | Time domain ($t \ge 0$) | Laplace domain | Typical use |
| --- | --- | --- | --- |
| Impulse | $\delta(t)$ | $1$ | Characterizing the impulse response; approximating shocks |
| Step | $A\,u(t)$ | $A/s$ | Setpoint changes, load changes, most transient specs |
| Ramp | $A\,t$ | $A/s^2$ | Tracking a constant-velocity reference (conveyors, antennas) |
| Parabola | $\tfrac{1}{2}A\,t^2$ | $A/s^3$ | Tracking a constant-acceleration reference |
| Sinusoid | $A\sin(\omega t)$ | $A\omega/(s^2 + \omega^2)$ | Frequency-response testing, vibration, periodic disturbances |

The **step input** is the most common basis for transient specifications because it excites all system dynamics and is easy to apply physically (a setpoint jump, a valve opening, a voltage step).

### Total Response Decomposition

For an LTI system with transfer function $G(s)$ and input $U(s)$, partial-fraction expansion of $Y(s) = G(s)U(s)$ separates modes:

$$y(t) = \underbrace{y_{forced}(t)}_{\text{shaped by input poles}} + \underbrace{y_{natural}(t)}_{\text{shaped by system poles}}$$

- The **natural (free) response** depends on the system poles and initial conditions. For a stable system it decays to zero.
- The **forced response** has the form of the input (a constant for a step, a ramp for a ramp, a same-frequency sinusoid for a sinusoid) and persists.
- The **transient response** is the portion that decays. The **steady-state response** is what remains as $t \to \infty$.

### First-Order System Response

$$G(s) = \frac{K}{\tau s + 1}$$

**Unit step response** (input magnitude 1):

$$y(t) = K\left(1 - e^{-t/\tau}\right), \qquad t \ge 0$$

| Quantity | Value |
| --- | --- |
| Final value | $K$ |
| Value at $t = \tau$ | $0.632\,K$ |
| Value at $t = 2\tau$ | $0.865\,K$ |
| Value at $t = 3\tau$ | $0.950\,K$ |
| Value at $t = 4\tau$ | $0.982\,K$ |
| Rise time (10% to 90%) | $t_r = \tau\ln 9 \approx 2.2\,\tau$ |
| Settling time (2% band) | $t_s \approx 4\tau$ |
| Settling time (5% band) | $t_s \approx 3\tau$ |
| Overshoot | $0\%$ (never overshoots) |
| Initial slope | $K/\tau$ |

**Unit ramp response** (for $K = 1$):

$$y(t) = t - \tau + \tau e^{-t/\tau}$$

The output follows the ramp with a constant lag of $\tau$ seconds (steady-state tracking error equals $\tau$).

Examples of first-order behavior include RC filters, a lumped thermal mass, a single tank, and a DC motor speed loop with negligible armature inductance.

### Second-Order System Response

The canonical form is

$$G(s) = \frac{\omega_n^2}{s^2 + 2\zeta\omega_n s + \omega_n^2}$$

with **natural frequency** $\omega_n$ (rad/s) and **damping ratio** $\zeta$ (dimensionless). The poles are

$$s_{1,2} = -\zeta\omega_n \pm \omega_n\sqrt{\zeta^2 - 1}$$

**Damping regimes**

| Damping ratio | Pole location | Step response character |
| --- | --- | --- |
| $\zeta = 0$ | $\pm j\omega_n$ | Undamped; sustained oscillation |
| $0 < \zeta < 1$ | Complex conjugate pair, left half-plane | Underdamped; decaying oscillation with overshoot |
| $\zeta = 1$ | Repeated real pole at $-\omega_n$ | Critically damped; fastest response without overshoot |
| $\zeta > 1$ | Two distinct negative real poles | Overdamped; sluggish, no overshoot |
| $\zeta < 0$ | Right half-plane | Unstable; growing response |

**Underdamped unit step response** ($0 < \zeta < 1$):

$$y(t) = 1 - \frac{e^{-\zeta\omega_n t}}{\sqrt{1 - \zeta^2}}\sin\left(\omega_d t + \phi\right), \qquad \omega_d = \omega_n\sqrt{1 - \zeta^2}, \quad \phi = \cos^{-1}\zeta$$

Poles lie at $s = -\sigma \pm j\omega_d$ with $\sigma = \zeta\omega_n$. Geometrically, $\omega_n$ is the distance from the origin to a pole, and $\zeta = \cos\beta$ where $\beta$ is the angle between the negative real axis and the line from the origin to the pole.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 330" width="560" height="330" role="img" style="color:#444">
<title>Step Response Specifications (svg_diagram)</title>
<text x="10" y="20" font-size="14" font-family="sans-serif" fill="currentColor">Step Response Specifications (svg_diagram)</text>
<line x1="60" y1="280" x2="530" y2="280" stroke="currentColor" stroke-width="1.5" />
<line x1="60" y1="280" x2="60" y2="40" stroke="currentColor" stroke-width="1.5" />
<text x="500" y="298" font-size="12" font-family="sans-serif" fill="currentColor">t</text>
<text x="40" y="50" font-size="12" font-family="sans-serif" fill="currentColor">y</text>
<line x1="60" y1="120" x2="520" y2="120" stroke="currentColor" stroke-width="1" stroke-dasharray="5,4" />
<text x="12" y="124" font-size="11" font-family="sans-serif" fill="currentColor">y_ss</text>
<line x1="60" y1="100" x2="520" y2="100" stroke="currentColor" stroke-width="0.8" stroke-dasharray="2,3" opacity="0.6" />
<line x1="60" y1="140" x2="520" y2="140" stroke="currentColor" stroke-width="0.8" stroke-dasharray="2,3" opacity="0.6" />
<text x="440" y="94" font-size="10" font-family="sans-serif" fill="currentColor">+2% band</text>
<text x="440" y="154" font-size="10" font-family="sans-serif" fill="currentColor">-2% band</text>
<path d="M60,280 C90,278 110,240 135,185 C155,140 170,92 190,76 C205,66 220,72 240,98 C255,118 270,142 290,148 C305,150 320,132 340,116 C355,108 370,114 390,122 C405,125 420,120 440,119 C460,120 490,120 520,120" fill="none" stroke="currentColor" stroke-width="2.5" />
<line x1="190" y1="76" x2="190" y2="280" stroke="currentColor" stroke-width="1" stroke-dasharray="3,3" />
<text x="172" y="296" font-size="11" font-family="sans-serif" fill="currentColor">t_p</text>
<line x1="150" y1="156" x2="150" y2="280" stroke="currentColor" stroke-width="1" stroke-dasharray="3,3" />
<text x="143" y="296" font-size="11" font-family="sans-serif" fill="currentColor">t_r</text>
<line x1="390" y1="122" x2="390" y2="280" stroke="currentColor" stroke-width="1" stroke-dasharray="3,3" />
<text x="382" y="296" font-size="11" font-family="sans-serif" fill="currentColor">t_s</text>
<line x1="215" y1="76" x2="215" y2="120" stroke="currentColor" stroke-width="1.5" />
<text x="222" y="100" font-size="11" font-family="sans-serif" fill="currentColor">M_p (overshoot)</text>
<text x="70" y="318" font-size="12" font-family="sans-serif" fill="currentColor">t_r = rise time, t_p = peak time, t_s = settling time, M_p = peak overshoot (schematic, not to scale)</text>
</svg>

### Transient Performance Specifications

For an underdamped step response, the following metrics are standard.

| Metric | Definition |
| --- | --- |
| **Delay time** $t_d$ | Time to reach 50% of the final value |
| **Rise time** $t_r$ | Time to go from 10% to 90% of the final value (underdamped systems often use 0% to 100%) |
| **Peak time** $t_p$ | Time to reach the first peak |
| **Percent overshoot** $M_p$ | $\dfrac{y_{max} - y_{ss}}{y_{ss}} \times 100\%$ |
| **Settling time** $t_s$ | Time after which $y(t)$ stays within a tolerance band (commonly 2% or 5%) of $y_{ss}$ |
| **Undershoot** | Initial excursion opposite to the final direction (non-minimum-phase systems) |
| **Decay ratio** | Ratio of successive peak amplitudes (used in process control tuning) |

Always state the band used for settling time and the definition used for rise time, because both conventions vary between textbooks, vendors, and standards.

**Second-order formulas** ($0 < \zeta < 1$, standard form with no zeros):

$$t_p = \frac{\pi}{\omega_d} = \frac{\pi}{\omega_n\sqrt{1 - \zeta^2}}$$



$$M_p = 100\,\exp\!\left(\frac{-\pi\zeta}{\sqrt{1 - \zeta^2}}\right)\%$$



$$t_s \approx \frac{4}{\zeta\omega_n} \quad (2\%\text{ band}), \qquad t_s \approx \frac{3}{\zeta\omega_n} \quad (5\%\text{ band})$$

For rise time, a common empirical approximation for $0.3 \lesssim \zeta \lesssim 0.8$ is

$$t_r \approx \frac{1.8}{\omega_n} \quad (10\%\text{ to }90\%)$$

The settling time expressions are approximations of the envelope decay, and the rise time expression is a rough rule of thumb [Inference: accuracy degrades outside the stated $\zeta$ range].

**Overshoot versus damping ratio** (second-order, no zeros)

| $\zeta$ | $M_p$ (%) |
| --- | --- |
| 0.1 | 72.9 |
| 0.2 | 52.7 |
| 0.3 | 37.2 |
| 0.4 | 25.4 |
| 0.5 | 16.3 |
| 0.6 | 9.5 |
| 0.7 | 4.6 |
| 0.8 | 1.5 |
| 0.9 | 0.2 |

Overshoot depends only on $\zeta$, while speed metrics scale with $\omega_n$ (and $\zeta\omega_n$ for settling).

**Inverting the specifications.** Given a required $M_p$, the damping ratio is

$$\zeta = \frac{-\ln(M_p/100)}{\sqrt{\pi^2 + \ln^2(M_p/100)}}$$

### Mapping Specifications to the s-Plane

Specifications define allowed regions for the dominant closed-loop poles.

| Specification | Pole constraint | Region |
| --- | --- | --- |
| $M_p \le M_{p,max}$ | $\zeta \ge \zeta_{min}$ | Sector bounded by rays at angle $\beta = \cos^{-1}\zeta_{min}$ from the negative real axis |
| $t_s \le t_{s,max}$ (2%) | $\zeta\omega_n \ge 4/t_{s,max}$ | Left of the vertical line $\mathrm{Re}(s) = -4/t_{s,max}$ |
| $t_r \le t_{r,max}$ | $\omega_n \ge \approx 1.8/t_{r,max}$ | Outside a circle of radius $\omega_n$ (approximate) |
| $t_p \le t_{p,max}$ | $\omega_d \ge \pi/t_{p,max}$ | Above and below horizontal lines $\mathrm{Im}(s) = \pm\pi/t_{p,max}$ |

The intersection of these regions is the **admissible pole region**, and controller design (for example by root locus) places the dominant poles inside it.

```mermaid
flowchart TD
    A["Requirements: overshoot, settling time, rise time"] --> B["Convert to zeta_min and sigma_min"]
    B --> C["Define admissible region in s-plane"]
    C --> D["Choose controller structure and tune"]
    D --> E["Compute closed-loop poles"]
    E --> F{"Dominant poles inside region?"}
    F -- "No" --> D
    F -- "Yes" --> G["Simulate full model with nonlinearities"]
    G --> H{"Specs met in simulation?"}
    H -- "No" --> D
    H -- "Yes" --> I["Test on hardware and verify"]
```

### Effect of Additional Poles and Zeros

The standard formulas assume an ideal second-order system. Real loops have extra poles and zeros that modify the response.

- **Extra poles in the left half-plane** slow the response (longer rise and settling times) and reduce overshoot. If an extra real pole is at least about five to ten times farther left than the dominant pair, its effect is small (rule of thumb, validate by simulation).
- **Left-half-plane zeros** increase overshoot and speed up the rise, since the zero adds a derivative-like component. This is why a PI or PID controller's zero can raise overshoot even when the closed-loop poles are well damped.
- **Right-half-plane zeros** cause **non-minimum-phase** behavior with initial undershoot and limit achievable bandwidth. Examples include some aircraft and boiler drum-level dynamics.
- **Pure time delay** $e^{-sT_d}$ adds phase lag that reduces damping in closed loop and can cause instability at high gain.

**Dominant pole approximation.** When a pole or pair is much closer to the imaginary axis than the rest, the higher-order response is approximated by a first-order or second-order model. This is an approximation that should be validated.

### Steady-State Performance Specifications

**Steady-state error** $e_{ss} = \lim_{t\to\infty}\left(r(t) - y(t)\right)$ measures accuracy after transients die out. For a stable unity-feedback loop with open-loop transfer function $L(s)$, the final value theorem gives

$$e_{ss} = \lim_{s\to 0}\frac{sR(s)}{1 + L(s)}$$

The theorem is valid only if the closed loop is stable.

**System type and error constants.** Write

$$L(s) = \frac{K\prod_i(\tau_{z,i}s + 1)}{s^{N}\prod_j(\tau_{p,j}s + 1)}$$

where $N$ is the **system type** (number of integrators in the loop).

| Constant | Definition |
| --- | --- |
| Position error constant | $K_p = \lim_{s\to 0}L(s)$ |
| Velocity error constant | $K_v = \lim_{s\to 0}sL(s)$ |
| Acceleration error constant | $K_a = \lim_{s\to 0}s^2L(s)$ |

| System type | Step input $A/s$ | Ramp input $A/s^2$ | Parabolic input $A/s^3$ |
| --- | --- | --- | --- |
| 0 | $\dfrac{A}{1 + K_p}$ | $\infty$ | $\infty$ |
| 1 | $0$ | $\dfrac{A}{K_v}$ | $\infty$ |
| 2 | $0$ | $0$ | $\dfrac{A}{K_a}$ |

**Disturbance-induced steady-state error.** For a constant disturbance $D$ entering at the plant input, with plant $P(s)$ and controller $C(s)$ in unity feedback:

$$e_{ss} = -\lim_{s\to 0}\frac{P(s)}{1 + C(s)P(s)}\cdot\frac{D}{s}\cdot s$$

Eliminating this error requires an integrator in the **controller** (between the error and the point where the disturbance enters), not merely in the plant after the disturbance injection point.

**Key Points**

- Raising system type removes steady-state error for the corresponding input class but tends to reduce stability margin.
- Steady-state error from sensor offset, quantization, and deadband (backlash, stiction) is not captured by the linear formulas and often dominates in practice.

### Integral Performance Indices

When a single scalar measure of overall response quality is needed (for optimization or auto-tuning), integral criteria on the error $e(t)$ are used:

| Index | Definition | Characteristic |
| --- | --- | --- |
| IAE (integral absolute error) | $\displaystyle\int_0^{\infty}|e(t)|\,dt$ | Penalizes all errors proportionally |
| ISE (integral squared error) | $\displaystyle\int_0^{\infty}e^2(t)\,dt$ | Penalizes large errors heavily |
| ITAE (integral time-weighted absolute error) | $\displaystyle\int_0^{\infty}t\,|e(t)|\,dt$ | Penalizes errors that persist; tends to give less oscillatory responses |
| ITSE | $\displaystyle\int_0^{\infty}t\,e^2(t)\,dt$ | Time-weighted squared error |
| ISU / control effort | $\displaystyle\int_0^{\infty}u^2(t)\,dt$ | Measures actuator energy use |

In practice, integrals are evaluated over a finite window long enough for the response to settle. Optimizing tracking error alone can demand aggressive actuator action, so control effort is often added to the cost.

### Performance Under Disturbances and Noise

- **Disturbance rejection specs**: maximum deviation after a load step, recovery time to within a tolerance band, and integrated error (IAE) after a load change.
- **Noise sensitivity**: high-frequency measurement noise amplified by derivative action and high loop gain appears as actuator jitter. Specs often bound the standard deviation of the control signal or the actuator duty.
- **Tracking versus regulation**: a **servo problem** emphasizes reference tracking (overshoot, rise time), while a **regulator problem** emphasizes disturbance rejection and recovery. The same controller tuning usually cannot optimize both, which motivates two-degree-of-freedom structures.

### Practical Constraints on Time-Domain Specifications

| Constraint | Effect on achievable response |
| --- | --- |
| Actuator saturation | Limits peak control effort; large steps become rate-limited, increasing rise time and causing integrator windup |
| Actuator rate limits | Restrict how quickly control can change; distort the response for large steps |
| Sensor noise and quantization | Limit usable derivative action and bandwidth |
| Time delays (transport, network, computation) | Reduce achievable bandwidth and damping |
| Sampling period $T_s$ | Zero-order hold adds an effective delay of about $T_s/2$ |
| Friction, backlash, stiction | Cause limit cycles and steady-state offsets |
| Model uncertainty and operating-point variation | Metrics measured at one operating point may not hold elsewhere |

Typical specification example for a servo axis: overshoot below 5%, 2% settling time below 100 ms for a defined step size, and zero steady-state error to a step. These values are illustrative and set per application.

### Worked Example: Designing from Specifications

**Requirement**: a second-order position loop (standard form) with $M_p \le 10\%$ and $t_s \le 0.5\ \text{s}$ (2% band).

**Step 1 – Damping ratio.** With $M_p = 10\%$:

$$\zeta = \frac{-\ln(0.10)}{\sqrt{\pi^2 + \ln^2(0.10)}} = \frac{2.3026}{\sqrt{9.8696 + 5.3019}} = \frac{2.3026}{3.8951} \approx 0.591$$

So $\zeta \ge 0.59$.

**Step 2 – Decay rate.** From $t_s \approx 4/(\zeta\omega_n) \le 0.5$:

$$\zeta\omega_n \ge \frac{4}{0.5} = 8\ \text{rad/s}$$

**Step 3 – Natural frequency.** With $\zeta = 0.6$:

$$\omega_n \ge \frac{8}{0.6} \approx 13.3\ \text{rad/s}$$

**Step 4 – Target poles.** Choosing $\zeta = 0.6$ and $\omega_n = 14\ \text{rad/s}$:

$$s = -\zeta\omega_n \pm j\omega_n\sqrt{1 - \zeta^2} = -8.4 \pm j\,11.2$$

The desired characteristic polynomial is $s^2 + 16.8\,s + 196$. A controller is then designed so the closed-loop dominant poles land here, and the full model is simulated to confirm, since extra poles and zeros alter the real response.

### Computing Specifications Numerically

**Example: extracting step response metrics in Python**

```python
import numpy as np
from scipy import signal

# Second-order plant in standard form
wn, zeta = 14.0, 0.6
G = signal.TransferFunction([wn**2], [1.0, 2*zeta*wn, wn**2])

t = np.linspace(0, 1.5, 15001)
t, y = signal.step(G, T=t)
y_ss = y[-1]

# Peak overshoot and peak time
i_pk = np.argmax(y)
Mp = (y[i_pk] - y_ss) / y_ss * 100
tp = t[i_pk]

# Rise time (10% to 90%)
t10 = t[np.argmax(y >= 0.1*y_ss)]
t90 = t[np.argmax(y >= 0.9*y_ss)]
tr = t90 - t10

# Settling time (2% band): last time the output is outside the band
outside = np.where(np.abs(y - y_ss) > 0.02*y_ss)[0]
ts = t[outside[-1] + 1] if outside.size else 0.0

print(f"Mp = {Mp:.2f} %   (theory {100*np.exp(-np.pi*zeta/np.sqrt(1-zeta**2)):.2f} %)")
print(f"tp = {tp:.4f} s   (theory {np.pi/(wn*np.sqrt(1-zeta**2)):.4f} s)")
print(f"tr = {tr:.4f} s")
print(f"ts = {ts:.4f} s   (approx. theory {4/(zeta*wn):.4f} s)")
```

**Output** (approximate; exact digits vary with time grid and library version):



```
Mp = 9.48 %   (theory 9.48 %)
tp = 0.2805 s   (theory 0.2805 s)
tr = 0.1124 s
ts = 0.4196 s   (approx. theory 0.4762 s)
```

The measured settling time (0.42 s) is shorter than the $4/(\zeta\omega_n)$ estimate (0.48 s) because that formula is a conservative envelope approximation, which is why the formula is treated as approximate.

**Example: steady-state error with and without an integrator**

```python
import numpy as np
from scipy import signal

P_num, P_den = [2.0], [0.5, 1.0]            # plant: 2/(0.5s+1)

def closed_loop_step(C_num, C_den, t_end=6.0):
    L_num = np.polymul(C_num, P_num)
    L_den = np.polymul(C_den, P_den)
    T_den = np.polyadd(L_den, L_num)        # unity negative feedback
    t = np.linspace(0, t_end, 6001)
    return signal.step(signal.TransferFunction(L_num, T_den), T=t)

# P controller (type 0): C = 3
t, y_p = closed_loop_step([3.0], [1.0])
# PI controller (type 1): C = 3(1 + 1/(0.5 s)) = (1.5 s + 3)/(0.5 s)
t, y_pi = closed_loop_step([1.5, 3.0], [0.5, 0.0])

print(f"P  control: y_final = {y_p[-1]:.4f}, e_ss = {1 - y_p[-1]:.4f}  (theory 1/(1+Kp) = {1/(1+6):.4f})")
print(f"PI control: y_final = {y_pi[-1]:.4f}, e_ss = {1 - y_pi[-1]:.4f}")
```

**Output** (approximate):



```
P  control: y_final = 0.8571, e_ss = 0.1429  (theory 1/(1+Kp) = 0.1429)
PI control: y_final = 1.0000, e_ss = 0.0000
```

Here $K_p = 3 \times 2 = 6$ for the proportional case, so $e_{ss} = 1/(1+6) \approx 0.143$, which matches the simulation. The PI controller adds an integrator, producing a type-1 loop with zero step error.

### Specification Trade-Offs

- **Speed versus overshoot**: increasing loop gain raises $\omega_n$ (faster) but typically lowers $\zeta$ (more overshoot) in simple loops.
- **Speed versus control effort and noise**: faster responses require larger, more rapid actuator action and amplify measurement noise.
- **Accuracy versus stability margin**: integrators eliminate steady-state error but add phase lag.
- **Tracking versus disturbance rejection**: a single feedback gain cannot independently optimize both, motivating feedforward and setpoint filtering.
- **Nominal performance versus robustness**: tuning to the fastest response for an identified model can leave little margin for parameter variation.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Quoting settling time without the tolerance band | Ambiguous, non-comparable specs | Always state 2% or 5% and the step size |
| Applying second-order formulas to higher-order systems | Wrong overshoot and timing predictions | Check dominant-pole validity; simulate the full model |
| Using the final value theorem on an unstable or marginal loop | Meaningless steady-state value | Verify closed-loop stability first |
| Ignoring actuator saturation in step tests | Predicted rise time unachievable; windup | Simulate with saturation and anti-windup |
| Testing at a single step size or operating point | Missing nonlinear effects | Test multiple amplitudes and operating points |
| Specifying overshoot on a system with a left-half-plane zero | Overshoot exceeds the $\zeta$-based prediction | Include zeros in analysis or use a setpoint prefilter |
| Neglecting sampling and communication delay | Real response slower and less damped than simulated | Include $T_s/2$ and network delay in the model |
| Ignoring sensor noise when specifying fast responses | Actuator chatter, wear | Specify noise-related limits and filter the derivative term |

**Conclusion**

Time-domain analysis characterizes a control system by its response to standard inputs, with the step response providing the main transient metrics: rise time, peak time, percent overshoot, and settling time. For second-order systems these metrics map directly to damping ratio and natural frequency, which in turn map to regions of the s-plane where dominant closed-loop poles must lie. Steady-state accuracy follows from system type and error constants, and integral indices provide scalar measures for optimization. In CPS and Industry 4.0, these specifications form the contractual and diagnostic language for drive tuning, process loops, commissioning tests, and condition monitoring, subject to real-world limits from saturation, delays, noise, and nonlinearity.

**Related Topics**

- Stability Analysis (Routh-Hurwitz Criterion)
- Root Locus Design
- Frequency-Response Analysis (Bode and Nyquist)
- Gain Margin, Phase Margin, and Robustness
- PID Controller Design and Tuning Methods
- Lead, Lag, and Lead-Lag Compensation
- Anti-Windup and Actuator Saturation Handling
- Two-Degree-of-Freedom Control and Setpoint Prefiltering
- Sensitivity Functions and Disturbance Rejection
- Discrete-Time Response and Sampling Effects