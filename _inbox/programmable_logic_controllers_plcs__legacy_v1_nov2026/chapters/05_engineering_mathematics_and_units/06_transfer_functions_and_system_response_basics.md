## Transfer Functions and System Response Basics


### Overview

A **transfer function** is a mathematical description of how a linear, time-invariant (LTI) system converts an input signal into an output signal. It is expressed in the Laplace domain as the ratio of the output transform to the input transform, assuming zero initial conditions:

$$G(s) = \frac{Y(s)}{U(s)}$$

where $s$ is the complex Laplace variable, $U(s)$ is the transform of the input (for example, valve position or heater power), and $Y(s)$ is the transform of the output (for example, flow or temperature).

For PLC work, transfer functions are the language of:

- **Process modeling**: describing how a tank, furnace, motor, or conveyor responds to a controller output.
- **Controller tuning**: PID tuning rules start from a few parameters (gain, time constant, dead time) read from a step response.
- **Simulation and commissioning**: testing control logic against a software model of the plant.
- **Filter design**: first-order lag filters on analog inputs are transfer functions.
- **Diagnostics**: comparing measured response against expected response reveals sticking valves, fouled sensors, and mechanical wear.

| Application | Transfer Function Use |
| --- | --- |
| Analog input filtering | First-order lag $\dfrac{1}{T_f s + 1}$ |
| Temperature loop tuning | First-order-plus-dead-time (FOPDT) model |
| Tank level control | Integrating process $\dfrac{K}{s}$ |
| Motor speed control | First-order or second-order electromechanical model |
| Pressure and flow loops | Fast first-order models with small dead time |
| Positioning axes | Double integrator plus damping |
| Soft-sensor and observer design | Model-based estimation |
| Digital simulation of a plant in a PLC | Discretized transfer function |

**Key Points**

- Transfer functions apply strictly to linear, time-invariant systems. Real plants are nonlinear (valve characteristics, saturation, friction, backlash), so a transfer function is a local approximation around an operating point. [Inference] Accuracy degrades as operation moves away from the point where the model was identified.
- The model parameters that matter most for tuning are **gain** ($K$), **time constant** ($\tau$), and **dead time** ($\theta$).
- A PLC runs in discrete time, so continuous transfer functions are converted to difference equations before implementation.

---

### Mathematical Foundations

#### The Laplace Transform

The Laplace transform converts a time-domain function $f(t)$ into a function of the complex variable $s = \sigma + j\omega$:

$$F(s) = \mathcal{L}\{f(t)\} = \int_0^{\infty} f(t)\,e^{-st}\,dt$$

Its key property for control work is that differentiation and integration become algebra:

| Time Domain | Laplace Domain (zero initial conditions) |
| --- | --- |
| $\dfrac{df}{dt}$ | $sF(s)$ |
| $\displaystyle\int_0^t f\,d\tau$ | $\dfrac{F(s)}{s}$ |
| $f(t - \theta)$ (delay) | $e^{-\theta s}F(s)$ |
| $a f_1 + b f_2$ | $aF_1(s) + bF_2(s)$ |

#### Common Transform Pairs

| $f(t)$, $t \ge 0$ | $F(s)$ |
| --- | --- |
| Unit impulse $\delta(t)$ | $1$ |
| Unit step $1(t)$ | $\dfrac{1}{s}$ |
| Unit ramp $t$ | $\dfrac{1}{s^2}$ |
| $e^{-at}$ | $\dfrac{1}{s + a}$ |
| $1 - e^{-at}$ | $\dfrac{a}{s(s+a)}$ |
| $\sin\omega t$ | $\dfrac{\omega}{s^2 + \omega^2}$ |
| $\cos\omega t$ | $\dfrac{s}{s^2 + \omega^2}$ |
| $t\,e^{-at}$ | $\dfrac{1}{(s+a)^2}$ |

#### From Differential Equation to Transfer Function

Consider a tank-heater whose temperature $T$ responds to heater power $P$:

$$\tau\,\frac{dT}{dt} + T = K\,P$$

Taking the Laplace transform with zero initial conditions:

$$\tau\,sT(s) + T(s) = K\,P(s)\quad\Rightarrow\quad G(s) = \frac{T(s)}{P(s)} = \frac{K}{\tau s + 1}$$

#### General Form: Poles, Zeros, and Order

A rational transfer function has the form:

$$G(s) = \frac{b_m s^m + b_{m-1}s^{m-1} + \dots + b_0}{a_n s^n + a_{n-1}s^{n-1} + \dots + a_0},\qquad m \le n$$

- **Zeros** are the roots of the numerator; they shape the response but do not set stability.
- **Poles** are the roots of the denominator (the **characteristic equation**); they determine stability and the natural modes of the response.
- The **order** $n$ is the highest power of $s$ in the denominator.
- **DC gain** (steady-state gain for a stable system) is $G(0)$.

Each real pole at $s = -a$ contributes a term $e^{-at}$ to the response: the farther left the pole, the faster the decay. A pole in the right half-plane gives a term that grows without bound.

---

### Standard Process Models

#### 1. Proportional (Pure Gain) Element

$$G(s) = K$$

The output follows the input instantly, scaled by $K$. Examples: a scaling block, an ideal amplifier.

#### 2. First-Order Lag

$$G(s) = \frac{K}{\tau s + 1}$$

Parameters: $K$ (steady-state gain, output units per input unit), $\tau$ (time constant, seconds). Examples: a heated tank, an RC filter, a motor speed response to voltage ignoring inductance, an analog input filter.

#### 3. Integrating Process

$$G(s) = \frac{K_i}{s}$$

The output is the running integral of the input and has no natural steady state under a constant nonzero input. Examples: tank level with a constant pump, position from a velocity command. Units of $K_i$: output units per (input unit·second).

#### 4. First-Order Plus Dead Time (FOPDT)

$$G(s) = \frac{K\,e^{-\theta s}}{\tau s + 1}$$

The workhorse model for tuning. Dead time $\theta$ (also called transport delay or lag) arises from pipe transport, sensor lag, analyzer cycles, and scan/communication delay.

#### 5. Integrating Plus Dead Time (IPDT)

$$G(s) = \frac{K_i\,e^{-\theta s}}{s}$$

Used for level loops and some batch systems.

#### 6. Second-Order System

$$G(s) = \frac{K\,\omega_n^2}{s^2 + 2\zeta\omega_n s + \omega_n^2}$$

Parameters: natural frequency $\omega_n$ (rad/s) and damping ratio $\zeta$. Examples: mass-spring-damper, pneumatic actuators, a motor with significant inductance, pressure control with a capacitive volume.

Pole locations:

$$s_{1,2} = -\zeta\omega_n \pm \omega_n\sqrt{\zeta^2 - 1}$$

| Damping Ratio | Pole Type | Behavior |
| --- | --- | --- |
| $\zeta = 0$ | Imaginary pair | Sustained oscillation |
| $0 < \zeta < 1$ | Complex pair | Underdamped: overshoot and ringing |
| $\zeta = 1$ | Repeated real pole | Critically damped: fastest response with no overshoot |
| $\zeta > 1$ | Two real poles | Overdamped: slow, no overshoot |

#### 7. Lead and Lag Compensators

$$G(s) = K\,\frac{T_1 s + 1}{T_2 s + 1}$$

If $T_1 > T_2$ the block acts as a lead (adds phase advance, boosts high frequencies); if $T_1 < T_2$ it acts as a lag. Used in feedforward dynamic compensation.

#### 8. Dead Time Approximations

The exponential $e^{-\theta s}$ is not rational. Where a rational form is needed, the Padé approximation is common:

$$e^{-\theta s} \approx \frac{1 - \theta s/2}{1 + \theta s/2}\quad\text{(first-order Padé)}$$

This introduces a right-half-plane zero at $s = 2/\theta$, which produces a small initial inverse response in simulation. [Inference] The approximation is adequate when $\theta$ is small relative to the dominant time constant; accuracy varies with $\theta/\tau$.

---

### Time-Domain Response

#### First-Order Step Response

For a step of size $\Delta u$ applied at $t = 0$:

$$y(t) = K\,\Delta u\,\big(1 - e^{-t/\tau}\big)$$

Characteristic values:

| Time | Fraction of Final Change |
| --- | --- |
| $t = \tau$ | $63.2\%$ |
| $t = 2\tau$ | $86.5\%$ |
| $t = 3\tau$ | $95.0\%$ |
| $t = 4\tau$ | $98.2\%$ |
| $t = 5\tau$ | $99.3\%$ |

Rules of thumb: the **2% settling time** is about $4\tau$, the **5% settling time** is about $3\tau$, and the **10–90% rise time** is $\tau\ln 9 \approx 2.2\tau$. The initial slope of the response is $K\Delta u/\tau$, so the tangent at $t = 0$ reaches the final value at $t = \tau$.

**Example 1: Furnace temperature.** $G(s) = \dfrac{1.8}{240s + 1}$ in °C per % power. A step of +10 % power from a steady state:

- Final change: $1.8 \times 10 = 18\ \text{°C}$
- At $t = 240$ s: $18 \times 0.632 = 11.4\ \text{°C}$ above start
- 98 % settling time: $4 \times 240 = 960$ s (16 minutes)
- Initial heating rate: $18/240 = 0.075\ \text{°C/s}$

**Output**

```text
Final change      = 18.0 °C
Change at 1*tau   = 11.4 °C
Settling (2 %)    = 960 s
Initial rate      = 0.075 °C/s
```

#### First-Order Response to a Ramp

For a ramp input $u = r\,t$, the output eventually tracks the ramp with a constant lag of $\tau$ seconds:

$$y(t) = K r\big[t - \tau(1 - e^{-t/\tau})\big]\quad\Rightarrow\quad y_{ss}(t) \to K r\,(t - \tau)$$

A first-order lag filter on a ramping signal therefore delays it by $\tau$. This matters when a filtered analog input drives alarms or interlocks.

#### Integrating Process Step Response

For $G(s) = K_i/s$ and a step $\Delta u$:

$$y(t) = K_i\,\Delta u\,t$$

The output is a ramp whose slope is $K_i\Delta u$.

**Example 2: Level in a tank.** A tank of area $A = 2\ \text{m}^2$ is fed by a pump delivering $Q$ (m³/s) with no outflow. Then $\dfrac{dh}{dt} = Q/A$, so $K_i = 1/A = 0.5\ \text{m}/(\text{m}^3)$ per second of flow, in the sense $h(t) = 0.5\,Q\,t$ for constant $Q$. With $Q = 0.004\ \text{m}^3/\text{s}$: the level rises at $0.002$ m/s, which is $7.2$ m/h.

#### FOPDT Step Response

$$y(t) = \begin{cases}0, & t < \theta\\[4pt] K\,\Delta u\,\big(1 - e^{-(t-\theta)/\tau}\big), & t \ge \theta\end{cases}$$

The response shows no change until $\theta$ seconds after the input step, then follows a first-order curve. The ratio $\theta/\tau$ is a key measure of control difficulty: loops with $\theta/\tau$ below about 0.1 are called lag-dominant, loops near 1 are balanced, and loops above 1 are dead-time-dominant and generally harder to control with simple PID. [Inference] These boundaries are conventional guidelines, not hard limits.

#### Second-Order Underdamped Step Response

For $0 < \zeta < 1$ and a unit step:

$$y(t) = K\left[1 - \frac{e^{-\zeta\omega_n t}}{\sqrt{1-\zeta^2}}\sin\!\big(\omega_d t + \phi\big)\right],\quad \omega_d = \omega_n\sqrt{1-\zeta^2},\ \ \phi = \arccos\zeta$$

Performance metrics:

$$\text{Percent overshoot: } \%OS = 100\,\exp\!\left(\frac{-\pi\zeta}{\sqrt{1-\zeta^2}}\right)$$



$$\text{Peak time: } t_p = \frac{\pi}{\omega_d}$$



$$\text{2\% settling time: } t_s \approx \frac{4}{\zeta\omega_n}$$

| $\zeta$ | Overshoot |
| --- | --- |
| 0.2 | 52.7 % |
| 0.4 | 25.4 % |
| 0.5 | 16.3 % |
| 0.6 | 9.5 % |
| 0.7 | 4.6 % |
| 0.8 | 1.5 % |

**Example 3: Pneumatic actuator.** $\omega_n = 8\ \text{rad/s}$, $\zeta = 0.5$:

- $\omega_d = 8\sqrt{0.75} = 6.93\ \text{rad/s}$
- Overshoot: $16.3\ \%$
- Peak time: $\pi/6.93 = 0.453$ s
- Settling time: $4/(0.5 \times 8) = 1.0$ s

**Output**

```text
Overshoot     = 16.3 %
Peak time     = 0.453 s
Settling time = 1.0 s
```

#### Impulse Response and Convolution

The **impulse response** $g(t)$ is the inverse Laplace transform of $G(s)$. For any input, the output is the convolution:

$$y(t) = \int_0^t g(\tau)\,u(t-\tau)\,d\tau$$

For a first-order system, $g(t) = \dfrac{K}{\tau}e^{-t/\tau}$.

---

### Stability

An LTI system is **bounded-input bounded-output (BIBO) stable** if all poles lie strictly in the left half of the complex plane (negative real parts).

| Pole Location | Time Behavior |
| --- | --- |
| Negative real | Exponential decay |
| Complex pair, negative real part | Decaying oscillation |
| Imaginary axis | Sustained oscillation (marginal) |
| Positive real part | Growing response (unstable) |
| At the origin ($s = 0$) | Integrator: marginal |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 300" width="560" height="300" fill="none" stroke="currentColor" stroke-width="2" font-family="sans-serif" font-size="13">
<text x="10" y="22" fill="currentColor" stroke="none" font-weight="bold">Pole Location and Stability in the s-Plane (svg_diagram)</text>
<line x1="40" y1="170" x2="340" y2="170" stroke-width="1.5" />
<line x1="190" y1="40" x2="190" y2="290" stroke-width="1.5" />
<text x="318" y="188" fill="currentColor" stroke="none">Real</text>
<text x="196" y="52" fill="currentColor" stroke="none">Imag (jω)</text>
<rect x="190" y="40" width="150" height="250" fill="currentColor" fill-opacity="0.08" stroke="none" />
<text x="235" y="80" fill="currentColor" stroke="none">Unstable</text>
<text x="235" y="96" fill="currentColor" stroke="none">(right half-plane)</text>
<text x="60" y="80" fill="currentColor" stroke="none">Stable</text>
<text x="60" y="96" fill="currentColor" stroke="none">(left half-plane)</text>
<path d="M100 130 L120 150 M120 130 L100 150" />
<path d="M100 190 L120 210 M120 190 L100 210" />
<path d="M150 160 L170 180 M170 160 L150 180" />
<path d="M250 150 L270 170 M270 150 L250 170" />
<text x="62" y="228" fill="currentColor" stroke="none">Decaying oscillation</text>
<text x="140" y="196" fill="currentColor" stroke="none">Fast decay</text>
<text x="228" y="144" fill="currentColor" stroke="none">Growth</text>
<text x="360" y="130" fill="currentColor" stroke="none">x = pole location</text>
<text x="360" y="152" fill="currentColor" stroke="none">Left of the axis: decays</text>
<text x="360" y="172" fill="currentColor" stroke="none">On the axis: sustained</text>
<text x="360" y="192" fill="currentColor" stroke="none">Right of the axis: grows</text>
</svg>

**Routh–Hurwitz criterion (necessary condition).** For a polynomial $a_n s^n + \dots + a_0$, all coefficients must be nonzero and of the same sign for all roots to be in the left half-plane. For a second-order polynomial $a_2 s^2 + a_1 s + a_0$, this condition is also sufficient.

**Example 4: Stability check.** $s^2 + 3s + 2 = (s+1)(s+2)$ has poles at $-1$ and $-2$ (stable). $s^2 - s + 2$ has a negative coefficient, so it cannot be stable.

---

### Closed-Loop Transfer Functions

#### Block Diagram Algebra

| Configuration | Equivalent Transfer Function |
| --- | --- |
| Series (cascade) | $G_1(s)\,G_2(s)$ |
| Parallel (summed) | $G_1(s) + G_2(s)$ |
| Negative feedback loop | $\dfrac{G(s)}{1 + G(s)H(s)}$ |

For a standard unity-feedback loop with controller $C(s)$ and plant $P(s)$:

$$T(s) = \frac{Y(s)}{R(s)} = \frac{C(s)P(s)}{1 + C(s)P(s)}$$



$$S(s) = \frac{E(s)}{R(s)} = \frac{1}{1 + C(s)P(s)}$$

The closed-loop poles are the roots of the **characteristic equation** $1 + C(s)P(s) = 0$. Tuning a PID controller moves these poles.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 220" width="640" height="220" fill="none" stroke="currentColor" stroke-width="2" font-family="sans-serif" font-size="13">
<text x="10" y="22" fill="currentColor" stroke="none" font-weight="bold">Unity-Feedback Control Loop (svg_diagram)</text>
<text x="20" y="98" fill="currentColor" stroke="none">R(s)</text>
<line x1="55" y1="93" x2="105" y2="93" />
<polygon points="105,93 97,89 97,97" fill="currentColor" />
<circle cx="120" cy="93" r="14" />
<text x="114" y="98" fill="currentColor" stroke="none">Σ</text>
<text x="104" y="76" fill="currentColor" stroke="none">+</text>
<text x="132" y="125" fill="currentColor" stroke="none">−</text>
<line x1="134" y1="93" x2="200" y2="93" />
<polygon points="200,93 192,89 192,97" fill="currentColor" />
<text x="152" y="86" fill="currentColor" stroke="none">E(s)</text>
<rect x="200" y="68" width="100" height="50" />
<text x="226" y="98" fill="currentColor" stroke="none">C(s) PID</text>
<line x1="300" y1="93" x2="360" y2="93" />
<polygon points="360,93 352,89 352,97" fill="currentColor" />
<text x="312" y="86" fill="currentColor" stroke="none">U(s)</text>
<rect x="360" y="68" width="100" height="50" />
<text x="386" y="98" fill="currentColor" stroke="none">P(s) Plant</text>
<line x1="460" y1="93" x2="560" y2="93" />
<polygon points="560,93 552,89 552,97" fill="currentColor" />
<text x="565" y="98" fill="currentColor" stroke="none">Y(s)</text>
<line x1="510" y1="93" x2="510" y2="170" />
<line x1="510" y1="170" x2="120" y2="170" />
<line x1="120" y1="170" x2="120" y2="107" />
<polygon points="120,107 116,115 124,115" fill="currentColor" />
<text x="250" y="188" fill="currentColor" stroke="none">Measurement (feedback)</text>
</svg>

**Example 5: Closed loop with a proportional controller.** Plant $P(s) = \dfrac{2}{10s+1}$, controller $C(s) = K_c = 4$:

$$T(s) = \frac{4\cdot 2/(10s+1)}{1 + 4\cdot 2/(10s+1)} = \frac{8}{10s + 9} = \frac{0.889}{1.111s + 1}$$

- Closed-loop time constant: $\tau_{cl} = 10/9 = 1.11$ s (down from 10 s, so the loop responds nine times faster)
- Closed-loop DC gain: $8/9 = 0.889$
- Steady-state error for a unit step: $1 - 0.889 = 0.111$ (11.1 %). Proportional-only control of a first-order process with finite gain leaves a steady-state offset. Adding integral action removes it.

**Output**

```text
Closed-loop tau  = 1.11 s
Closed-loop gain = 0.889
Steady-state err = 11.1 %
```

#### Steady-State Error and System Type

The **system type** is the number of free integrators in the open-loop transfer function $C(s)P(s)$.

| System Type | Step Input Error | Ramp Input Error |
| --- | --- | --- |
| 0 | $\dfrac{1}{1+K_p}$ (constant, nonzero) | $\infty$ |
| 1 | $0$ | $\dfrac{1}{K_v}$ (constant) |
| 2 | $0$ | $0$ |

This is why PI control (adding an integrator) is standard for eliminating offset, and why a level loop on an integrating tank may achieve zero step error even with a P controller (as the process supplies the integrator).

---

### Controllers as Transfer Functions

| Controller | Transfer Function |
| --- | --- |
| P | $K_p$ |
| PI | $K_p\left(1 + \dfrac{1}{T_i s}\right)$ |
| PID (ideal / ISA-style) | $K_p\left(1 + \dfrac{1}{T_i s} + T_d s\right)$ |
| PID with derivative filter | $K_p\left(1 + \dfrac{1}{T_i s} + \dfrac{T_d s}{\alpha T_d s + 1}\right)$ |

Parallel-form gains relate as $K_i = K_p/T_i$ and $K_d = K_p T_d$. Algorithm structure, units (gain vs. proportional band, seconds vs. minutes, repeats per minute), and filtering vary by vendor, so confirm the exact definitions before copying tuning values.

---

### Identifying a Model from a Step Test

A practical open-loop procedure to extract FOPDT parameters:

1. Put the loop in manual mode at a steady operating point, and wait for the process variable (PV) to settle.
2. Apply a step to the controller output (CO), typically 5–10 % of span, large enough to exceed noise and small enough to stay in the linear range.
3. Record PV and CO at a fast sample rate until PV settles.
4. Extract the parameters:

$$K = \frac{\Delta PV_{final}}{\Delta CO}\ \text{(in consistent units)}$$

Using the **two-point method** with times $t_{28}$ and $t_{63}$ at which the response reaches 28.3 % and 63.2 % of its final change:

$$\tau = 1.5\,(t_{63} - t_{28}),\qquad \theta = t_{63} - \tau$$

(The tangent method is an alternative but is more sensitive to noise.)

**Example 6: Step-test identification.** CO steps from 40 % to 50 % (Δ = 10 %). PV moves from 100.0 °C to 118.0 °C (Δ = 18 °C). Times measured from the step: $t_{28} = 38$ s, $t_{63} = 80$ s.

- $K = 18/10 = 1.8\ \text{°C/\%}$
- $\tau = 1.5 \times (80 - 38) = 63$ s
- $\theta = 80 - 63 = 17$ s
- $\theta/\tau = 0.27$, a mildly dead-time-influenced loop

**Output**

```text
K     = 1.80 °C/%
tau   = 63 s
theta = 17 s
```

**Tuning starting points.** Many published rules map $K$, $\tau$, $\theta$ to PID settings. One widely used example, the Lambda (IMC-based) rule for a PI controller on a FOPDT process:

$$K_p = \frac{\tau}{K\,(\lambda + \theta)},\qquad T_i = \tau$$

where $\lambda$ is the desired closed-loop time constant. For $\lambda = 2\tau_{}$ (a conservative choice) in Example 6, $\lambda = 126$ s:

- $K_p = 63/(1.8 \times (126 + 17)) = 0.245\ \%/\text{°C}$
- $T_i = 63$ s

[Inference] These are starting values only; final tuning should be confirmed on the actual process with attention to actuator limits, noise, and safe operating bounds.

**Key Points**

- Keep the test step inside the normal operating range and observe all safety limits and interlocks.
- Test in both directions (up and down) to reveal nonlinearity or valve stiction.
- Dead time identified from a sampled test includes the scan time and any communication delay, so measured $\theta$ already contains the PLC contribution.

---

### Frequency Response (Overview)

For a sinusoidal input at angular frequency $\omega$, a stable LTI system produces a sinusoidal output at the same frequency, with changed amplitude and phase. Substitute $s = j\omega$:

$$G(j\omega) = |G(j\omega)|\,e^{j\angle G(j\omega)}$$

For the first-order lag:

$$|G(j\omega)| = \frac{K}{\sqrt{1 + (\omega\tau)^2}},\qquad \angle G(j\omega) = -\arctan(\omega\tau)$$

Key points on the curve:

| Frequency | Magnitude Ratio | Phase |
| --- | --- | --- |
| $\omega \ll 1/\tau$ | $\approx K$ | $\approx 0°$ |
| $\omega = 1/\tau$ (corner) | $0.707\,K$ ($-3$ dB) | $-45°$ |
| $\omega \gg 1/\tau$ | Falls at $-20$ dB/decade | Approaches $-90°$ |

Dead time contributes no magnitude change but adds phase lag $-\omega\theta$ (radians), which grows linearly with frequency and erodes stability margins.

**Example 7: Analog input filter.** A first-order filter with $\tau = 0.2\ \text{s}$ has a corner frequency $f_c = \dfrac{1}{2\pi\tau} = 0.796$ Hz. Noise at 50 Hz is attenuated by a factor of about $\dfrac{1}{\sqrt{1 + (2\pi\cdot 50\cdot 0.2)^2}} = \dfrac{1}{62.8} \approx 0.016$ (−36 dB), while a slow process signal passes largely unchanged. The price is a 0.2 s lag on step changes.

**Stability margins.** The **gain margin** and **phase margin** measure how far the open-loop frequency response is from the critical point (magnitude 1 with −180° phase). Loops with larger margins tolerate more model error. [Inference] Typical design targets are a phase margin of 30–60° and a gain margin of 6 dB or more, though acceptable values depend on the application.

---

### Discrete-Time Implementation in a PLC

A PLC executes a transfer function as a **difference equation** evaluated every sample period $T_s$. Two common conversions from continuous time are shown for the first-order lag $G(s) = \dfrac{K}{\tau s + 1}$.

#### Backward Euler (Implicit)

Replace $\dfrac{dy}{dt}$ with $\dfrac{y_k - y_{k-1}}{T_s}$:

$$y_k = \frac{\tau}{\tau + T_s}\,y_{k-1} + \frac{K\,T_s}{\tau + T_s}\,u_k$$

This is stable for any positive $T_s$ and is simple to implement.

#### Exact (Zero-Order Hold) Discretization

Assuming the input is held constant between samples:

$$y_k = a\,y_{k-1} + K\,(1 - a)\,u_{k-1},\qquad a = e^{-T_s/\tau}$$

This is exact for a step-like input held over the sample period and is recommended for plant simulation.

#### Equivalent Filter Form

With $\alpha = \dfrac{T_s}{\tau + T_s}$ (backward Euler, $K = 1$):

$$y_k = y_{k-1} + \alpha\,(u_k - y_{k-1})$$

This single-line exponential filter is the standard analog input smoothing algorithm.

**Example 8: Filter coefficient.** $T_s = 50\ \text{ms}$, $\tau = 0.5\ \text{s}$:

- Backward Euler: $\alpha = 0.05/0.55 = 0.0909$
- Exact: $1 - e^{-0.1} = 0.0952$

The two are close when $T_s \ll \tau$ and diverge as $T_s$ approaches $\tau$.

#### Structured Text: First-Order Lag Function Block

```iecst
FUNCTION_BLOCK FB_FirstOrderLag
VAR_INPUT
    In      : REAL;       // input signal (e.g. controller output or raw PV)
    K       : REAL;       // steady-state gain
    Tau_s   : REAL;       // time constant, seconds
    Ts_s    : REAL;       // sample period, seconds
    Init    : BOOL;       // TRUE: force output to In*K (bumpless initialisation)
END_VAR
VAR_OUTPUT
    Out     : REAL;
END_VAR
VAR
    A       : REAL;
END_VAR

IF Init THEN
    Out := K * In;
ELSIF Tau_s <= 0.0 THEN
    Out := K * In;                         // no dynamics requested
ELSIF Ts_s > 0.0 THEN
    A   := EXP(-Ts_s / Tau_s);             // exact ZOH coefficient
    Out := A * Out + K * (1.0 - A) * In;
END_IF;
END_FUNCTION_BLOCK
```

**Key Points**

- Initialize the state so that the first scan does not produce a jump from zero to the signal value.
- The sample period must be the actual execution period of the block. If the task period differs from the value entered, the effective time constant is wrong by the same ratio.
- `EXP` is evaluated every call here; for a fixed $T_s$ and $\tau$, compute the coefficient once and reuse it to save execution time.

#### Structured Text: Dead Time Using a Circular Buffer

A pure delay of $\theta$ seconds is implemented with a buffer of $N = \text{round}(\theta/T_s)$ samples:

```iecst
FUNCTION_BLOCK FB_DeadTime
VAR_INPUT
    In      : REAL;
    N       : INT;             // delay in samples, 0 to 99
END_VAR
VAR_OUTPUT
    Out     : REAL;
END_VAR
VAR
    Buf     : ARRAY[0..99] OF REAL;
    Idx     : INT := 0;
    I       : INT;
    ReadIdx : INT;
END_VAR

IF N < 0 THEN N := 0; END_IF;
IF N > 99 THEN N := 99; END_IF;

Buf[Idx] := In;
ReadIdx  := Idx - N;
IF ReadIdx < 0 THEN ReadIdx := ReadIdx + 100; END_IF;
Out := Buf[ReadIdx];

Idx := Idx + 1;
IF Idx > 99 THEN Idx := 0; END_IF;
END_FUNCTION_BLOCK
```

The delay resolution is one sample period. [Inference] Fractional-sample delays can be approximated with linear interpolation between adjacent buffer entries.

#### Structured Text: Second-Order Plant Simulation

Using two cascaded first-order stages (each with time constant $\tau$) gives an overdamped second-order model with transfer function $\dfrac{K}{(\tau s+1)^2}$:

```iecst
Lag1(In := U, K := 1.0,  Tau_s := Tau, Ts_s := Ts, Init := FirstScan);
Lag2(In := Lag1.Out, K := Gain, Tau_s := Tau, Ts_s := Ts, Init := FirstScan);
Y := Lag2.Out;
```

Such simulated plants let control logic be tested offline, or in a PLC's simulation mode, before commissioning.

#### Choosing the Sample Period

A common guideline is to select $T_s$ no larger than about $\tau/10$ (for a first-order plant) or $\theta/4$ to $\theta/2$ for dead-time-dominant loops, and for tuning identification to sample at least 10 to 20 times over the rise time. [Inference] Conventional guidelines; suitable values depend on the process and controller.

---

### Analysis Workflow

```mermaid
flowchart TD
    A["Define input and output signals and units"] --> B["Choose operating point and safe test range"]
    B --> C["Run open-loop step test in manual mode"]
    C --> D["Record CO and PV at fast, uniform sample rate"]
    D --> E{"Response shape?"}
    E -- "Settles to a new value" --> F["Fit FOPDT: K, tau, theta"]
    E -- "Ramps without settling" --> G["Fit IPDT: Ki, theta"]
    E -- "Oscillates / overshoots" --> H["Fit second-order: wn, zeta"]
    F --> I["Compute initial PID tuning"]
    G --> I
    H --> I
    I --> J["Simulate closed loop offline"]
    J --> K["Commission with limits, anti-windup, alarms"]
    K --> L["Verify with setpoint and disturbance tests"]
    L --> M["Retune if the operating point or plant changes"]
```

---

### Practical Applications with Worked Examples

#### 1. Heater Loop Simulation for Logic Testing

A test rig uses a PLC-based simulated plant for a heater: $G(s) = \dfrac{1.8\,e^{-17s}}{63s + 1}$ at $T_s = 1$ s.

- Dead time: $N = 17$ samples
- Lag coefficient: $a = e^{-1/63} = 0.9843$
- Per-scan update: $y_k = 0.9843\,y_{k-1} + 1.8 \times 0.0157\,u_{k-17}$ (that is, $0.0283\,u_{k-17}$)

Feeding a 10 % step: after the 17 s delay, $y$ rises toward 18 °C, reaching about 11.4 °C at $t = 17 + 63 = 80$ s.

**Output**

```text
t = 16 s   y = 0.00 °C
t = 80 s   y = 11.4 °C
t = 260 s  y = 17.5 °C   (about 4*tau after the delay)
```

#### 2. Motor Speed Response and Acceleration Limits

A motor-drive combination is modeled as $G(s) = \dfrac{1}{0.4s + 1}$ (speed fraction per command fraction). A step command of 0 to 100 % gives:

- 63 % of final speed at 0.4 s
- 98 % at 1.6 s
- Initial acceleration: $1/0.4 = 2.5$ speed fractions per second

If the mechanical system can tolerate at most 1.5 fractions/s, a ramp limiter on the command (rate limit of 1.5 %/ms... that is 150 %/s is incorrect for this purpose; use 1.5 per second = 150 %/s) must clamp the commanded slope to 1.5 /s. Step commands then become ramps, limiting mechanical shock, at the cost of a 0.67 s ramp time to reach full command.

#### 3. Level Loop on an Integrating Process

A tank has $K_i = 0.02\ \%\text{/s per \%CO}$ and 8 s dead time. A P-only controller with gain $K_c$ gives the closed-loop characteristic equation (ignoring dead time):

$$s + K_c K_i = 0\quad\Rightarrow\quad \tau_{cl} = \frac{1}{K_c K_i}$$

For $K_c = 2$: $\tau_{cl} = 1/(0.04) = 25$ s, with zero steady-state error for step setpoint changes because the process contains an integrator. Dead time limits how high $K_c$ can be raised: [Inference] as a rough guide, keeping $K_c K_i\,\theta$ well below 1 (here $0.04 \times 8 = 0.32$) preserves adequate damping; larger products risk oscillation.

#### 4. Filter Selection for a Noisy Pressure Signal

A pressure transmitter has noise concentrated near 10 Hz and the process dynamics have a 5 s time constant. Choose a filter time constant $\tau_f$ much smaller than the process time constant but large enough to attenuate noise. With $\tau_f = 0.3$ s:

- Corner frequency: $1/(2\pi \times 0.3) = 0.53$ Hz
- Attenuation at 10 Hz: $1/\sqrt{1+(2\pi\times 10\times 0.3)^2} = 1/18.9 = 0.053$ (about −25.5 dB)
- Added lag: 0.3 s against a 5 s process, which is 6 % of the process time constant and has little effect on loop performance

---

### Numerical and Real-Time Considerations

**Sample Period and Scan Jitter**

- Transfer-function blocks assume a constant $T_s$. Place them in a periodic task, or compute coefficients from the measured elapsed time.
- If the block is called less often than assumed (for example, a conditional call), the dynamics slow down; if called more often, they speed up.

**Numerical Precision**

- Very long time constants relative to $T_s$ push the coefficient $a = e^{-T_s/\tau}$ close to 1. With 32-bit `REAL`, the term $(1-a)$ then loses significant digits. [Inference] For $\tau/T_s$ beyond roughly $10^3$ to $10^4$, use `LREAL` or restructure the update as $y_k = y_{k-1} + \alpha(u_k - y_{k-1})$.
- Stored filter state should be preserved or re-initialized consciously across mode changes and restarts.

**Nonlinear Effects Not Captured by Transfer Functions**

| Effect | Consequence |
| --- | --- |
| Actuator saturation | Linear model overestimates achievable response; integral windup |
| Valve stiction / backlash | Limit cycles, dead band |
| Gain varying with operating point | Tuning valid in only part of the range |
| Rate limits (slew) | Large steps give slower, ramp-like response |
| Quantization of I/O | Noise floor and resolution limits |

**Key Points**

- Always check that a model fitted at one operating point is verified at others, particularly for valves with nonlinear characteristics (equal-percentage, quick-opening).
- Confirm the time base and units of every gain and time parameter before simulation or tuning (seconds vs. minutes; percent vs. engineering units).

---

### Verification and Test Vectors

| Test | Setup | Expected Result |
| --- | --- | --- |
| First-order step | $K=2$, $\tau=10$ s, step = 1 | $y(10) = 1.264$, $y(\infty) = 2$ |
| 63.2 % point | Any first-order | $y(\tau) = 0.632\,K\Delta u$ |
| Integrator | $K_i = 0.5$, step = 2 | Slope $= 1.0$ per second |
| Dead time | $\theta = 5$ s | Zero output change for $t < 5$ s |
| Filter DC gain | Constant input $c$, `K = 1` | Output converges to $c$ |
| Filter initialization | `Init = TRUE` | Output $= K\cdot$ `In`, no startup jump |
| Second-order overshoot | $\zeta=0.5$ | $\%OS \approx 16.3$ |
| Closed loop (Example 5) | $P = 2/(10s+1)$, $K_c = 4$ | Settles at 0.889 with $\tau_{cl}=1.11$ s |
| Stability | Poles of $s^2+3s+2$ | $-1$, $-2$ |
| Task period change | Double $T_s$ without updating the block | Dynamics become twice as slow or fast than intended (confirm the block uses the true period) |

Recommended additional checks:

- Compare the PLC simulation against a spreadsheet or numerical tool using identical input data.
- Verify the discrete model against the analytic step response at several times ($\tau$, $2\tau$, $3\tau$).
- Test mode transitions (manual to auto) for bumpless behavior.
- Measure the real response of the plant against the model's prediction and update parameters if the discrepancy is significant.

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Applying a transfer function to a nonlinear process without noting the operating point | Model mismatch away from the test point | State the operating point; test at several points |
| Confusing time units (seconds vs. minutes) in $\tau$, $\theta$, $T_i$ | Tuning off by a factor of 60 | Normalize units at the start and document them |
| Using a nominal $T_s$ when the task period differs | Filter and plant dynamics scaled incorrectly | Use a periodic task or measured elapsed time |
| Omitting dead time from the model | Aggressive tuning, oscillation | Estimate $\theta$ from the step test, including scan and communication delay |
| Step test too small relative to noise | Poor parameter estimates | Use a larger step within safe limits; average repeated tests |
| Step test too large | Saturation or nonlinear region | Keep within linear range and actuator limits |
| Not allowing the process to settle before the test | Biased gain and time constant | Verify steady state first |
| Using P-only control and expecting zero offset on a self-regulating process | Persistent steady-state error | Add integral action |
| Over-filtering a signal used in a control loop | Added lag reduces stability margin | Keep $\tau_f$ small compared with the process time constant |
| Padé approximation with large $\theta/\tau$ | Misleading simulation | Use a buffer-based delay for the simulation |
| Ignoring actuator saturation | Windup, poor recovery | Add anti-windup and rate limits |
| Copying tuning values between vendors without checking the algorithm form | Wrong effective gains | Check units, proportional band vs. gain, and series vs. parallel structure |
| Initializing filter states to zero | Startup transient | Initialize to the current input value |

---

**Conclusion**

Transfer functions summarize how a process turns inputs into outputs using a few parameters: gain, time constant, dead time, and (for second-order behavior) natural frequency and damping. In PLC practice they drive step-test identification, PID tuning, filter design, and plant simulation. Reliable use depends on a known sample period, consistent units, a verified operating range, and awareness of nonlinearities that the linear model cannot capture. Specific block names, tuning-algorithm structures, and timing behavior vary by platform and firmware, so confirm them in the target controller's documentation.

**Related Topics**

- PID controller structures, tuning methods, and anti-windup
- Laplace and Z-transform techniques
- Discrete-time control and sample-period selection
- Frequency response, Bode plots, and stability margins
- Root locus analysis
- Smith predictor and dead-time compensation
- Feedforward and cascade control
- Process identification methods (relay test, least-squares fitting)
- State-space models and observers
- Valve characteristics and actuator nonlinearity
- Filtering techniques for analog inputs
- Model-based simulation and virtual commissioning