## Control Loop Stability and Tuning


### Overview

Control loop stability and tuning concerns how a closed-loop feedback controller — most commonly PID (Proportional-Integral-Derivative) — is analyzed for stable, well-behaved response and adjusted so an actuation system tracks a reference (position, velocity, force, or torque) accurately without oscillation, excessive overshoot, or instability. This item covers the mathematical basis for stability, the standard performance metrics used to judge a tuned loop, and the major tuning methodologies used in actuation and power transmission systems (motor drives, servo axes, hydraulic/pneumatic actuators).

### Feedback Control Loop Structure

A standard single-input single-output (SISO) closed loop consists of:

```mermaid
graph LR
    R["Reference r(t)"] --> E((Sum))
    E -->|error e(t)| C["Controller C(s)"]
    C -->|u(t)| P["Plant/Actuator G(s)"]
    P -->|y(t)| E
    P --> Y["Output y(t)"]
    Y -.feedback.-> E
```

- $r(t)$: reference/setpoint (e.g., commanded shaft angle)
- $e(t) = r(t) - y(t)$: error signal
- $C(s)$: controller transfer function (e.g., PID)
- $G(s)$: plant transfer function (motor + load dynamics)
- $y(t)$: measured output (encoder/tachometer feedback)

The closed-loop transfer function is:

$$T(s) = \frac{C(s)G(s)}{1 + C(s)G(s)}$$

### The PID Controller

$$u(t) = K_p e(t) + K_i \int_0^t e(\tau)\,d\tau + K_d \frac{de(t)}{dt}$$

In the Laplace domain:

$$C(s) = K_p + \frac{K_i}{s} + K_d s$$

**Key Points**

- $K_p$ (proportional gain) reduces rise time and steady-state error but increases overshoot and can destabilize the loop if too high.
- $K_i$ (integral gain) eliminates steady-state error to a step reference by accumulating past error, but adds phase lag and can cause integral windup and oscillation.
- $K_d$ (derivative gain) adds damping by reacting to the rate of change of error, reducing overshoot and improving transient response, but amplifies high-frequency measurement noise.
- In discrete digital implementations, the derivative term is often applied to the measured output rather than the error ("derivative on measurement") to avoid derivative kick from reference step changes.

### Stability Analysis

#### Pole Location (Time-Domain Criterion)

A linear time-invariant closed-loop system is stable if and only if all poles of $T(s)$ lie in the open left half of the complex $s$-plane (negative real part). Poles on the imaginary axis produce sustained oscillation (marginal stability); poles in the right half-plane produce unbounded growth (instability).

#### Routh-Hurwitz Criterion

For a closed-loop characteristic polynomial $a_n s^n + a_{n-1}s^{n-1} + \dots + a_0 = 0$, the Routh-Hurwitz array provides a necessary and sufficient algebraic test for left-half-plane pole location without explicitly solving for the roots. A sign change in the first column of the Routh array indicates the number of right-half-plane poles (i.e., instability).

#### Frequency-Domain Criteria: Gain and Phase Margin

Frequency-domain analysis uses the open-loop transfer function $L(s) = C(s)G(s)$ evaluated at $s = j\omega$, typically visualized on a **Bode plot**.

- **Gain margin (GM):** the factor by which open-loop gain can increase before the system becomes unstable, measured at the phase crossover frequency $\omega_{pc}$ (where phase = $-180°$):



  $$GM = \frac{1}{|L(j\omega_{pc})|} \quad \text{(often expressed in dB as } -20\log_{10}|L(j\omega_{pc})|\text{)}$$
- **Phase margin (PM):** the additional phase lag that can be added before instability, measured at the gain crossover frequency $\omega_{gc}$ (where $|L(j\omega_{gc})| = 1$, i.e., 0 dB):



  $$PM = 180° + \angle L(j\omega_{gc})$$

**Typical industrial targets:** phase margin of $45°$–$60°$ and gain margin of $6$–$10\text{ dB}$ are commonly cited as producing a well-damped response with adequate robustness to plant uncertainty. [Inference] Exact target values vary by application criticality and disturbance environment; safety-critical actuation systems often require larger margins.

#### Bode Plot Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" font-family="monospace" font-size="11">
<text x="180" y="18" font-size="13" font-weight="bold">Gain/Phase Margin on Bode Plot (svg_diagram)</text>
<line x1="50" y1="100" x2="600" y2="100" stroke="#333" stroke-width="1" />
<text x="10" y="104" fill="#333">0dB</text>
<path d="M50,40 Q300,60 380,100 T550,180" fill="none" stroke="#1a73e8" stroke-width="2" />
<line x1="380" y1="100" x2="380" y2="140" stroke="#aaa" stroke-dasharray="3,3" />
<text x="385" y="135" fill="#555" font-size="10">ω_gc</text>
<line x1="50" y1="220" x2="600" y2="220" stroke="#333" stroke-width="1" />
<text x="10" y="224" fill="#333">-180°</text>
<path d="M50,150 Q300,180 460,220 T550,240" fill="none" stroke="#d93025" stroke-width="2" />
<line x1="460" y1="150" x2="460" y2="220" stroke="#aaa" stroke-dasharray="3,3" />
<text x="465" y="165" fill="#555" font-size="10">ω_pc</text>
<line x1="380" y1="140" x2="380" y2="190" stroke="green" stroke-width="2" />
<text x="390" y="175" fill="green" font-size="10">PM</text>
<line x1="460" y1="100" x2="460" y2="150" stroke="purple" stroke-width="2" />
<text x="470" y="120" fill="purple" font-size="10">GM</text>
</svg>

### Time-Domain Performance Metrics

| Metric | Definition |
| --- | --- |
| Rise time ($t_r$) | Time to go from 10% to 90% (or 0% to 100%) of final value |
| Settling time ($t_s$) | Time for response to remain within a tolerance band (commonly ±2% or ±5%) of final value |
| Overshoot ($M_p$) | Peak deviation above final value, expressed as a percentage |
| Steady-state error ($e_{ss}$) | Residual error as $t \to \infty$ |
| Damping ratio ($\zeta$) | Governs oscillatory decay; $\zeta = 1$ is critically damped, $\zeta < 1$ is underdamped, $\zeta > 1$ is overdamped |
| Natural frequency ($\omega_n$) | Undamped oscillation frequency of the dominant pole pair |

For a canonical second-order system, overshoot relates to damping ratio by:

$$M_p = e^{-\pi\zeta/\sqrt{1-\zeta^2}}$$

### Tuning Methodologies

#### Ziegler-Nichols (Closed-Loop / Ultimate Gain Method)

1. Set $K_i = K_d = 0$.
2. Increase $K_p$ until the loop exhibits sustained, constant-amplitude oscillation. Record this gain as the **ultimate gain** $K_u$ and the oscillation period as the **ultimate period** $T_u$.
3. Apply the Ziegler-Nichols lookup table:

| Controller | $K_p$ | $K_i$ | $K_d$ |
| --- | --- | --- | --- |
| P | $0.5K_u$ | — | — |
| PI | $0.45K_u$ | $1.2K_p/T_u$ | — |
| PID | $0.6K_u$ | $2K_p/T_u$ | $K_p T_u/8$ |

[Inference] Ziegler-Nichols tuning is a well-documented heuristic starting point, not an optimality guarantee; it frequently produces an aggressive response with more overshoot than desired for precision actuation and is commonly followed by manual fine-tuning.

#### Ziegler-Nichols (Open-Loop / Process Reaction Curve Method)

Applied when sustained oscillation testing is impractical or unsafe. A step input is applied open-loop and the reaction curve is characterized by its **dead time** $L$ and **time constant** $\tau$ (or reaction rate), from which $K_p$, $K_i$, $K_d$ are derived via a similar lookup table. Better suited to slow thermal or process systems than fast electromechanical actuators.

#### Manual/Heuristic Tuning ("Tuning by Feel")

A widely used sequential procedure for servo and motor control loops:

1. Set $K_i = K_d = 0$. Increase $K_p$ until the system responds quickly but begins to show sustained oscillation or excessive overshoot; back off to ~50–70% of that value.
2. Increase $K_d$ to add damping and reduce overshoot, watching for high-frequency noise amplification in the actuator command signal.
3. Increase $K_i$ slowly to eliminate residual steady-state error, watching for growing oscillation (integral windup) or slow "hunting" behavior.
4. Iterate steps 1–3 as gains interact.

#### Relay Feedback (Åström-Hägglund) Auto-Tuning

Replaces the manual oscillation search of Ziegler-Nichols with an automated relay (bang-bang) controller inserted temporarily in the loop, which reliably induces a limit cycle from which $K_u$ and $T_u$ are extracted algorithmically. Common in commercial servo drive auto-tune features because it is safer and faster than manually pushing gain to the oscillation boundary.

#### Model-Based / Pole Placement Tuning

Given a known or identified plant model $G(s)$, gains can be chosen analytically to place closed-loop poles at desired locations (e.g., to achieve a target $\zeta$ and $\omega_n$), using techniques such as:

- **Direct pole placement / Ackermann's formula** (state-space)
- **Internal Model Control (IMC)** tuning rules, which derive PID gains from a first-order-plus-dead-time plant model and a single desired closed-loop time constant
- **Loop shaping**, adjusting $C(s)$ so the open-loop Bode plot achieves target crossover frequency and margins directly

#### Cascaded Control Loops (Common in Motor/Actuator Drives)

Industrial servo drives typically nest three loops, each tuned from the inside out:

```mermaid
graph LR
    PosRef["Position Reference"] --> PosLoop["Position Loop (outer, slowest)"]
    PosLoop --> VelRef["Velocity Reference"]
    VelRef --> VelLoop["Velocity Loop (middle)"]
    VelLoop --> CurRef["Current/Torque Reference"]
    CurRef --> CurLoop["Current Loop (inner, fastest)"]
    CurLoop --> Motor["Motor"]
```

- **Current (torque) loop:** highest bandwidth, typically tuned first, often 10–100x faster than the outer loops.
- **Velocity loop:** tuned second, must be sufficiently faster than the position loop to be treated as an ideal inner loop from the position loop's perspective.
- **Position loop:** outermost, slowest, typically pure P or PI since velocity feedback already provides damping.

**Key Points**

- Each outer loop's bandwidth should typically be set at roughly 1/3 to 1/10 of the inner loop's bandwidth to avoid destabilizing interaction between loops. [Inference] The specific ratio is a general rule-of-thumb rather than a fixed law and depends on the plant's mechanical resonances and sensor noise floor.
- Mechanical resonances (from belts, couplings, gear backlash) impose a hard upper bound on achievable loop bandwidth; exceeding it causes limit-cycle oscillation regardless of gain-tuning technique.

### Practical Issues Affecting Tuning

- **Integral windup:** occurs when the integrator continues accumulating error while the actuator is saturated (at its physical output limit), causing large overshoot when the actuator desaturates. Mitigated with **anti-windup** schemes such as clamping, back-calculation, or conditional integration.
- **Derivative kick:** a sudden spike in the derivative term caused by a step change in the reference; mitigated by computing the derivative on the measured output instead of the error.
- **Sensor noise amplification:** the derivative term differentiates noise, often requiring a low-pass filter on $K_d$ (a "filtered derivative," turning ideal PID into PID with a first-order roll-off, sometimes called PIDF).
- **Sampling rate effects:** digital PID implementations must sample fast enough relative to the desired closed-loop bandwidth (a common heuristic is a sample rate at least 10-20x the target closed-loop bandwidth); low sample rates introduce additional phase lag that erodes phase margin.

### Example: Second-Order System Gain Selection

Given a simplified DC motor position plant modeled as a second-order system with desired $\zeta = 0.7$ (a common target balancing fast response with limited overshoot) and desired $\omega_n = 10\text{ rad/s}$:

Predicted overshoot:

$$M_p = e^{-\pi(0.7)/\sqrt{1-0.7^2}} \approx e^{-3.13} \approx 4.3\%$$

Approximate settling time (2% criterion):

$$t_s \approx \frac{4}{\zeta \omega_n} = \frac{4}{0.7 \times 10} \approx 0.57\text{ s}$$

These target values inform the pole-placement gain selection for $K_p$ and $K_d$ in a state-feedback or PID design, iterated against the actual identified plant transfer function. [Inference] This example assumes a linear, second-order approximation of the motor-load system; real actuators often exhibit higher-order dynamics, nonlinear friction, and backlash that require the linear design to be validated and adjusted on the physical system.

**Related Topics**

- Anti-windup strategies for saturated actuators (clamping, back-calculation)
- System identification methods for deriving plant transfer functions (step response, frequency response/chirp testing)
- State-space control and observer design (Kalman filtering for noisy feedback)
- Cascaded loop bandwidth separation and tuning order for servo drives
- Notch filtering and resonance suppression in mechanically compliant drivetrains